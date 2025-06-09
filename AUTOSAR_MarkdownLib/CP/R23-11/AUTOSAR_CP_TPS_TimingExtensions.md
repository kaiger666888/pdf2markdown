Extensions for Classic Platform

• Change primitive type of

root in hierarchicalEOC

• Added SL-LET feature

[orderedElement](#page-117-1)

Platform Flexibility

captions

5

1 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

• Rework document structure

• Introduce Intra-LET paradigms

• Remove EOC.ignoreOrderAllowed

• Removed some obsolete elements

• Corrected description of the attribute [ExecutionOrderConstraint](#page-117-0)[.](#page-117-1)

• Corrected spelling errors and incorrect

• Added support for AUTOSAR Software Clusters and AUTOSAR Classic

maxSlots/maxCycles in repetitiveEOC

• Improve identification and constraints of

**Document Title** Specification of Timing

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 411

Platform

• Replaced the verb "must" by the verb "shall" according to TPS\_STDT\_00053.

• Corrected spelling errors, terminology,

[TDEventFrameEthernet](#page-68-0) to be consistent with changes applied to

• Revised section "Occurrence Expression Language for Timing Events" to improve

complex timing description event, as well

• Changed Document Status from Final to

[SynchronizationPointConstraint](#page-131-0)

• Removed constraint constr\_4535 from

• Editorial changes in chapter 6 and 7.

• Added support for conditional timing

• Added support for timing constraints for

• Added timing function to support mode

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

[BswCompositionTiming](#page-27-0)

Ethernet communications

• Added support for Logical Execution

and removed empty pages

ethernet communications.

• Corrected splitkey definition in

understanding of the purpose of

• Changed attributes of

[timingResource](#page-254-0).

as the timing functions.

published

• Added element

specification.

• Added element

dependency

5

2 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Time

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

Platform

• Minor corrections and editorial changes

• Added the capability in Execution Order Constraint to reference RTE and BSW

• Added description about how to specify

• Revised the entire contents of chapter

• Applied editorial changes to section "Repetitive Execution Order Constraint"

• Clarified the semantics of jitter and

• Added capability to specify logical successor relationships between

removed ambiguities in the description of the Periodic Event Triggering Constraint.

• Added AUTOSAR constraints in order to ensure specification of consistent Execution Order Constraints.

runnable entities and groups of runnable

• Changed the prefix of timing functions from "ARTE" to "TIMEX" in order to be consistent with the AUTOSAR standard

• Clarified the use of event types in the various timing views defined in the

• Minor corrections / clarifications / editorial changes; For details please

refer to the BWCStatement

"Application Notes"

• Added appendices C and D

Events

time sets

entities.

definitions.

specification.

5

3 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

Platform

• Applied editorial changes in order to

[TDEventTrigger](#page-57-0) and extended [TDEventSwcInternalBehav](#page-61-0)[iorTypeEnum](#page-61-0) to indicate variable

• Extended the capability of [Synchro](#page-91-0)[nizationTimingConstraint](#page-91-0) to reference timing description events

• Revised and extended the capabilities of [ExecutionOrderConstraint](#page-117-0) to specify hierarchical and repetitive

access of runnable entities

execution order constraints

• Added the capability to specify blueprints of [VfbTiming](#page-23-0)s

models, as well as AUTOSAR

[AgeConstraint](#page-114-0) and

and [SwcTiming](#page-24-0)

5

4 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

• Added new timing constraint types

[ExecutionTimeConstraint](#page-129-0)

• Added occurrence expression language for [TimingDescriptionEvent](#page-252-0)s

• Improved [TDEventModeDeclaration](#page-56-0), [BurstPatternEventTriggering](#page-108-0)

methodology

• Added capabilities to reference timing description events in existing timing models and to support reuse of timing

comprehensibility of the contents of the

improve readability and

• Added VFB event type

document

4

AUTOSAR Release Management

AUTOSAR Release Management

2013-03-15 4.1.1

2011-12-22 4.0.3

Platform

• Dropped InstanceRefs and replaced with [ComponentInCompositionIn-](#page-218-0)

[ExecutionOrderConstraint](#page-117-0) and

4

5 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[stanceRef](#page-218-0)

• Restricted the semantics of

the cycle repetition

• Initial Release

[OffsetTimingConstraint](#page-113-0)

• Parameterize the observable event 'FlexRayClusterCycleStart' by defining

AUTOSAR Release Management

AUTOSAR Release Management

2011-04-15 4.0.2

2009-12-18 4.0.1

Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Platform

[1 Introduction](#page-13-0) 14

[2 Fundamentals](#page-17-0) 18

[3 Modeling](#page-20-0) 21

[2.1 Formal specification of timing behavior](#page-18-0) . . . . . . . . . . . . . . . . . . 19

[3.1 TimingExtensions \(Timing Views\)](#page-20-1) . . . . . . . . . . . . . . . . . . . . . 21 [3.1.1 VfbTiming](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [3.1.2 SwcTiming](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [3.1.3 SystemTiming](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.1.4 BswModuleTiming and BswCompositionTiming](#page-26-0) . . . . . . . . 27 [3.1.4.1 BswModuleTiming](#page-26-1) . . . . . . . . . . . . . . . . . . . 27 [3.1.4.2 BswCompositionTiming](#page-27-1) . . . . . . . . . . . . . . . . 28 [3.1.5 EcuTiming](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [3.2 Timing Conditions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [3.3 TimingDescription](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.3.1 TimingDescriptionEventChain](#page-39-0) . . . . . . . . . . . . . . . . . 40 [3.3.1.1 Segments](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42 [3.3.1.2 Approach](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43

> [3.3.1.2.1 Decomposition](#page-42-1) . . . . . . . . . . . . . . . . . . 43 [3.3.1.2.2 Composition](#page-43-0) . . . . . . . . . . . . . . . . . . . 44

> [3.3.1.3.1 Sequence](#page-44-1) . . . . . . . . . . . . . . . . . . . . 45 [3.3.1.3.2 Fork](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46 [3.3.1.3.3 Join](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [3.3.1.3.4 Alternative](#page-46-1) . . . . . . . . . . . . . . . . . . . . 47 [3.3.1.3.5 Cycle](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48

> [3.3.2.1.1 TDEventVfbReference](#page-50-0) . . . . . . . . . . . . . 51 [3.3.2.1.2 TDEventVfbPort](#page-51-0) . . . . . . . . . . . . . . . . . 52 [3.3.2.1.2.1 TDEventVariableDataPrototype](#page-52-0) . . . . . 53 [3.3.2.1.2.2 TDEventOperation](#page-53-0) . . . . . . . . . . . . 54 [3.3.2.1.2.3 TDEventModeDeclaration](#page-55-0) . . . . . . . . 56 [3.3.2.1.2.4 TDEventTrigger](#page-57-1) . . . . . . . . . . . . . 58 [3.3.2.1.2.5 Blueprinting TDEventVfbPort](#page-58-0) . . . . . . 59

> [3.3.2.2.1 TDEventSwcInternalBehavior](#page-59-1) . . . . . . . . . 60

[3.3.2.3.1 TDEventISignal](#page-64-0) . . . . . . . . . . . . . . . . . 65

[3.3.1.3 Patterns](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . 45

[3.3.2 TimingDescriptionEvent](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [3.3.2.1 TDEventVfb](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50

[3.3.2.2 TDEventSwc](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . 60

[3.3.2.3 TDEventCom](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . 63

7 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[1.1 Overview](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.2 Template implications](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.3 Scope](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.4 Document Conventions](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

Platform

[3.3.2.3.2 TDEventIPdu](#page-65-0) . . . . . . . . . . . . . . . . . . . 66 [3.3.2.3.3 TDEventFrame](#page-66-0) . . . . . . . . . . . . . . . . . . 67 [3.3.2.3.4 TDEventComEthernet](#page-68-1) . . . . . . . . . . . . . . 69 [3.3.2.3.5 TDEventCycleStart](#page-70-0) . . . . . . . . . . . . . . . 71 [3.3.2.3.5.1 TDEventFrClusterCycleStart](#page-70-1) . . . . . . 71 [3.3.2.3.5.2 TDEventTTCanCycleStart](#page-71-0) . . . . . . . 72

[3.3.2.5.1 TDEventBswModule](#page-74-0) . . . . . . . . . . . . . . . 75 [3.3.2.5.2 TDEventBswModeDeclaration](#page-75-0) . . . . . . . . . 76

[3.3.2.7.1 TDEventSLLETPort](#page-78-0) . . . . . . . . . . . . . . . 79

[3.3.2.8.1 Specifying an Occurrence Expression](#page-79-1) . . . . . 80

[3.3.2.9.1 Interpreting an Occurrence Expression](#page-86-1) . . . . 87 [3.3.2.9.1.1 Interpreting a Content Filter](#page-87-0) . . . . . . . 88 [3.3.2.9.1.2 Interpreting a Complex Event](#page-87-1) . . . . . . 88

[3.4.2.2.1 PeriodicEventTriggering](#page-99-1) . . . . . . . . . . . . . 100 [3.4.2.2.2 SporadicEventTriggering](#page-104-0) . . . . . . . . . . . . 105 [3.4.2.2.3 ConcretePatternEventTriggering](#page-105-0) . . . . . . . . 106 [3.4.2.2.4 BurstPatternEventTriggering](#page-107-0) . . . . . . . . . . 108 [3.4.2.2.5 ArbitraryEventTriggering](#page-110-0) . . . . . . . . . . . . 111

[3.4.3.1.1 Ordinary Execution Order Constraint](#page-123-0) . . . . . 124 [3.4.3.1.2 Hierarchical Execution Order Constraint](#page-124-0) . . . . 125 [3.4.3.1.3 Repetitive Execution Order Constraint](#page-126-0) . . . . . 127

[3.4.2.3 OffsetTimingConstraint](#page-112-0) . . . . . . . . . . . . . . . . . 113 [3.4.2.4 AgeConstraint](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . 115 [3.4.3 TimingConstraints on ExecutableEntities](#page-115-0) . . . . . . . . . . . 116 [3.4.3.1 ExecutionOrderConstraint](#page-117-2) . . . . . . . . . . . . . . . 118

[3.4.3.2 ExecutionTimeConstraint](#page-129-1) . . . . . . . . . . . . . . . 130 [3.4.3.3 SynchronizationPointConstraint](#page-130-0) . . . . . . . . . . . . 131

[4 Application](#page-132-0) 133

8 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[4.1 Logical Execution Time](#page-132-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [4.1.1 LET Interval Definition](#page-132-2) . . . . . . . . . . . . . . . . . . . . . . 133 [4.1.2 Relation between LET Intervals](#page-134-0) . . . . . . . . . . . . . . . . 135

[3.3.2.4 TDEventBswInternalBehavior](#page-71-1) . . . . . . . . . . . . . 72 [3.3.2.5 TDEventBsw](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . 74

[3.3.2.6 TDEventComplex](#page-76-0) . . . . . . . . . . . . . . . . . . . . 77 [3.3.2.7 TDEventSLLET](#page-77-0) . . . . . . . . . . . . . . . . . . . . . 78

[3.3.2.8 Occurrence Expression Language for Timing Events](#page-79-0) 80

[3.3.2.9 Occurrence Expression Language Syntax](#page-86-0) . . . . . . 87

[3.3.2.10 Time Base Referencing for Timing Description Events](#page-89-0) 90

[3.4 TimingConstraint](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [3.4.1 TimingConstraints on TimingDescriptionEventChains](#page-90-1) . . . . 91 [3.4.1.1 SynchronizationTimingConstraint](#page-90-2) . . . . . . . . . . . 91 [3.4.1.2 LatencyTimingConstraint](#page-94-0) . . . . . . . . . . . . . . . 95 [3.4.2 TimingConstraints on TimingDescriptionEvents](#page-96-0) . . . . . . . . 97 [3.4.2.1 SynchronizationTimingConstraint](#page-98-0) . . . . . . . . . . . 99 [3.4.2.2 EventTriggeringConstraint](#page-99-0) . . . . . . . . . . . . . . . 100

Platform

[4.1.3 Executable Entity Cluster to LET Interval mapping](#page-139-0) . . . . . . 140 [4.1.4 Data flow within an LET Interval](#page-142-0) . . . . . . . . . . . . . . . . 143 [4.2 System Level Logical Execution Time](#page-144-0) . . . . . . . . . . . . . . . . . . . 145 [4.2.1 SL-LET Interval Definition](#page-144-1) . . . . . . . . . . . . . . . . . . . . 145 [4.2.1.1 Execution Order](#page-146-0) . . . . . . . . . . . . . . . . . . . . 147 [4.2.2 SL-LET Time Zones](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . 148 [4.2.2.1 SL-LET Zone Clocks](#page-148-0) . . . . . . . . . . . . . . . . . . 149 [4.2.2.2 SL-LET Zone Clock Accuracy](#page-149-0) . . . . . . . . . . . . . 150

[4.3 Classic Platform Software Clusters](#page-149-1) . . . . . . . . . . . . . . . . . . . . 150 [4.3.1 Specifying a Dispatcher](#page-151-0) . . . . . . . . . . . . . . . . . . . . . 152 [4.3.2 Specifying Timing Parameters of a Dispatcher](#page-153-0) . . . . . . . . 154 [4.3.3 Mapping Executable Entities to a Dispatcher](#page-154-0) . . . . . . . . . 155 [4.3.4 Mappings between Software Clusters](#page-154-1) . . . . . . . . . . . . . 155 [4.3.5 Example](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158

[A Reference Material](#page-160-0) 161

[B Test Cases](#page-165-0) 166

[B.1 Component integration](#page-165-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 166 [B.1.1 VFB view](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [B.1.2 ECU view](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 168 [B.2 Engine control](#page-167-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 168 [B.2.1 Overview](#page-167-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 168 [B.2.2 Timing Requirements](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . 169 [B.2.3 Formal description of timing constraints in VFB View](#page-169-0) . . . . . 170 [B.2.3.1 Requirement 1](#page-169-1) . . . . . . . . . . . . . . . . . . . . . 170 [B.2.3.2 Requirement 2](#page-170-0) . . . . . . . . . . . . . . . . . . . . . 171 [B.2.3.3 Requirement 3](#page-171-0) . . . . . . . . . . . . . . . . . . . . . 172 [B.2.4 Formal description of timing constraints in ECU View](#page-172-0) . . . . 173 [B.2.4.1 Requirement 4](#page-172-1) . . . . . . . . . . . . . . . . . . . . . 173 [B.2.5 Formal description of timing constraints in SW-C View](#page-173-0) . . . . 174 [B.2.5.1 Requirement 5](#page-173-1) . . . . . . . . . . . . . . . . . . . . . 174

[B.3 Describing and Constraining Sensor and Actuator Timing](#page-174-0) . . . . . . . 175 [B.3.1 External Event of a Sensor accessed via S/R](#page-175-0) . . . . . . . . . 176 [B.3.2 External Event of an Actuator accessed via S/R](#page-175-1) . . . . . . . 176 [B.3.3 External Event of a Sensor accessed via C/S](#page-175-2) . . . . . . . . . 176 [B.3.4 External Event of an Actuator accessed via C/S](#page-176-0) . . . . . . . 177 [B.3.5 Considering hardware I/O latency of EventChains at VFB-level](#page-176-1) 177 [B.3.5.1 Input latency](#page-176-2) . . . . . . . . . . . . . . . . . . . . . . 177 [B.3.5.2 Output latency](#page-176-3) . . . . . . . . . . . . . . . . . . . . . 177 [B.3.6 Constraining Input or Output Latency](#page-177-0) . . . . . . . . . . . . . 178

[C Examples](#page-178-0) 179

9 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[C.1 Variant Handling](#page-178-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 179

[A.1 Terms and Abbreviations](#page-160-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [A.2 Imposition Times of Constraints](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . 162 [A.3 Requirements Traceability](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . 164

Platform

[C.2 Logical Execution Time](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 182 [C.2.1 Logical Execution Time - Timing descriptions](#page-181-1) . . . . . . . . . 182 [C.2.2 Logical Execution Time - Timing constraints - Latency Timing](#page-181-2) 182 [C.2.3 Logical Execution Time - Timing constraints - Event Triggering](#page-181-3) 182

[C.2.4 Logical Execution Time - Timing constraints - Event Trigger-](#page-182-0)

[C.2.5 Logical Execution Time - Timing constraints - Offset Timing -](#page-182-1)

[C.2.6 Logical Execution Time - Timing constraints - Offset Timing -](#page-183-0)

[C.2.7 Logical Execution Time - Timing constraints - Offset Timing -](#page-183-1)

[C.2.8 Logical Execution Time - Timing constraints - Offset Timing -](#page-184-0)

[C.5.2 Timing Description Event Occurrence - Filter Expression in](#page-190-2)

[C.6.5 Application Notes - COM Frame Timing - Timing Description](#page-195-1)

[D Mentioned Class Tables](#page-202-0) 203

[E Splitable Elements in the Scope of this Document](#page-256-0) 257

[F Variation Points in the Scope of this Document](#page-257-0) 258

[G Change History](#page-258-0) 259

10 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[G.1 Change History of this document according to AUTOSAR Release R4.2.12](#page-258-1)59

[C.6.6 Application Notes - COM Frame Timing - Latency Constraint](#page-195-2) 196 [C.7 Application Notes - Engine Control](#page-195-3) . . . . . . . . . . . . . . . . . . . . 196 [C.7.1 Application Notes - Engine Control - Requirement 1](#page-195-4) . . . . . 196 [C.7.2 Application Notes - Engine Control - Requirement 2](#page-197-0) . . . . . 198 [C.7.3 Application Notes - Engine Control - Requirement 3](#page-198-0) . . . . . 199 [C.7.4 Application Notes - Engine Control - Requirement 4](#page-200-0) . . . . . 201 [C.7.5 Application Notes - Engine Control - Requirement 5](#page-201-0) . . . . . 202

[C.5.3 Timing Description Event Occurrence - Grammar](#page-191-0) . . . . . . 192 [C.6 Application Notes](#page-191-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 192 [C.6.1 Application Notes - VFB Elements](#page-191-2) . . . . . . . . . . . . . . . 192 [C.6.2 Application Notes - VFB Timing - Latency Constraints](#page-193-0) . . . . 194 [C.6.3 Application Notes - VFB Timing - Execution Order Constraints](#page-194-0) 195 [C.6.4 Application Notes - COM Frame Timing](#page-195-0) . . . . . . . . . . . . 196

[C.2.9 Logical Execution Time - Timing constraints - Execution Order](#page-184-1) 185 [C.3 Software Cluster](#page-184-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 185 [C.3.1 Software Cluster - Timing descriptions](#page-184-3) . . . . . . . . . . . . . 185 [C.4 System Level Logical Execution Time](#page-188-0) . . . . . . . . . . . . . . . . . . . 189 [C.4.1 System Level Logical Execution Time](#page-188-1) . . . . . . . . . . . . . 189 [C.5 Timing Description Event Occurrence](#page-190-0) . . . . . . . . . . . . . . . . . . . 191 [C.5.1 Timing Description Event Occurrence - Filter Expression](#page-190-1) . . 191

[ing - Gap](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 183

[Without](#page-182-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 183

[With](#page-183-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 184

[Arbitrary](#page-183-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 184

[Arbitrary Overlap](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . . . . 185

[ARXML](#page-190-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 191

[Event Chain](#page-195-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 196

Platform

[G.1.1 Added Specification Items in Release R4.2.1](#page-258-2) . . . . . . . . . 259 [G.1.2 Changed Specification Items in Release R4.2.1](#page-258-3) . . . . . . . 259 [G.1.3 Deleted Specification Items in Release R4.2.1](#page-258-4) . . . . . . . . 259 [G.1.4 Added Constraints in Release R4.2.1](#page-258-5) . . . . . . . . . . . . . 259 [G.1.5 Changed Constraints in Release R4.2.1](#page-259-0) . . . . . . . . . . . . 260 [G.1.6 Deleted Constraints in Release R4.2.1](#page-259-1) . . . . . . . . . . . . 260 [G.2 Change History of this document according to AUTOSAR Release R4.2.22](#page-259-2)60 [G.2.1 Added Specification Items in Release R4.2.2](#page-259-3) . . . . . . . . . 260 [G.2.2 Changed Specification Items in Release R4.2.2](#page-259-4) . . . . . . . 260 [G.2.3 Deleted Specification Items in Release R4.2.2](#page-259-5) . . . . . . . . 260 [G.2.4 Added Constraints in Release R4.2.2](#page-259-6) . . . . . . . . . . . . . 260 [G.2.5 Changed Constraints in Release R4.2.2](#page-260-0) . . . . . . . . . . . . 261 [G.2.6 Deleted Constraints in Release R4.2.2](#page-260-1) . . . . . . . . . . . . 261 [G.3 Change History of this document according to AUTOSAR Release R4.3.02](#page-260-2)61 [G.3.1 Added Specification Items in Release R4.3.0](#page-260-3) . . . . . . . . . 261 [G.3.2 Changed Specification Items in Release R4.3.0](#page-260-4) . . . . . . . 261 [G.3.3 Added Constraints in Release R4.3.0](#page-260-5) . . . . . . . . . . . . . 261 [G.3.4 Changed Constraints in Release R4.3.0](#page-260-6) . . . . . . . . . . . . 261 [G.3.5 Deleted Constraints in Release R4.3.0](#page-261-0) . . . . . . . . . . . . 262 [G.4 Change History of this document according to AUTOSAR Release R4.3.12](#page-261-1)62 [G.4.1 Added Specification Items in Release R4.3.1](#page-261-2) . . . . . . . . . 262 [G.4.2 Changed Specification Items in Release R4.3.1](#page-261-3) . . . . . . . 262 [G.4.3 Added Constraints in Release R4.3.1](#page-261-4) . . . . . . . . . . . . . 262 [G.4.4 Changed Constraints in Release R4.3.1](#page-261-5) . . . . . . . . . . . . 262 [G.4.5 Deleted Constraints in Release R4.3.1](#page-261-6) . . . . . . . . . . . . 262 [G.5 Change History of this document according to AUTOSAR Release R4.4.02](#page-261-7)62 [G.5.1 Added Specification Items in Release R4.4.0](#page-261-8) . . . . . . . . . 262 [G.5.2 Changed Specification Items in Release R4.4.0](#page-262-0) . . . . . . . 263 [G.5.3 Added Constraints in Release R4.4.0](#page-262-1) . . . . . . . . . . . . . 263 [G.5.4 Changed Constraints in Release R4.4.0](#page-262-2) . . . . . . . . . . . . 263 [G.5.5 Deleted Constraints in Release R4.4.0](#page-262-3) . . . . . . . . . . . . 263

[G.6 Change History of this document according to AUTOSAR Release](#page-262-4)

[G.7 Change History of this document according to AUTOSAR Release](#page-263-4)

11 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[R19-11](#page-262-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 263 [G.6.1 Added Specification Items in Release 19-11](#page-262-5) . . . . . . . . . 263 [G.6.2 Changed Specification Items in Release 19-11](#page-263-0) . . . . . . . . 264 [G.6.3 Added Constraints in Release 19-11](#page-263-1) . . . . . . . . . . . . . . 264 [G.6.4 Changed Constraints in Release 19-11](#page-263-2) . . . . . . . . . . . . 264 [G.6.5 Deleted Constraints in Release 19-11](#page-263-3) . . . . . . . . . . . . . 264

[R20-11](#page-263-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 264 [G.7.1 Added Specification Items in R20-11](#page-263-5) . . . . . . . . . . . . . . 264 [G.7.2 Changed Specification Items in R20-11](#page-263-6) . . . . . . . . . . . . 264 [G.7.3 Deleted Specification Items in R20-11](#page-263-7) . . . . . . . . . . . . . 264 [G.7.4 Added Constraints in R20-11](#page-264-0) . . . . . . . . . . . . . . . . . . 265 [G.7.5 Changed Constraints in R20-11](#page-264-1) . . . . . . . . . . . . . . . . 265 [G.7.6 Deleted Constraints in R20-11](#page-264-2) . . . . . . . . . . . . . . . . . 265

Platform

[G.8 Change History of this document according to AUTOSAR Release](#page-264-3)

[G.9 Change History of this document according to AUTOSAR Release](#page-269-2)

[G.10 Change History of this document according to AUTOSAR Release](#page-274-0)

12 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[R21-11](#page-264-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 265 [G.8.1 Added Specification Items in R21-11](#page-264-4) . . . . . . . . . . . . . . 265 [G.8.2 Changed Specification Items in R21-11](#page-266-0) . . . . . . . . . . . . 267 [G.8.3 Deleted Specification Items in R21-11](#page-266-1) . . . . . . . . . . . . . 267 [G.8.4 Added Constraints in R21-11](#page-267-0) . . . . . . . . . . . . . . . . . . 268 [G.8.5 Changed Constraints in R21-11](#page-269-0) . . . . . . . . . . . . . . . . 270 [G.8.6 Deleted Constraints in R21-11](#page-269-1) . . . . . . . . . . . . . . . . . 270

[R22-11](#page-269-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 270 [G.9.1 Added Specification Items in R22-11](#page-269-3) . . . . . . . . . . . . . . 270 [G.9.2 Changed Specification Items in R22-11](#page-270-0) . . . . . . . . . . . . 271 [G.9.3 Deleted Specification Items in R22-11](#page-270-1) . . . . . . . . . . . . . 271 [G.9.4 Added Constraints in R22-11](#page-271-0) . . . . . . . . . . . . . . . . . . 272 [G.9.5 Changed Constraints in R22-11](#page-273-0) . . . . . . . . . . . . . . . . 274 [G.9.6 Deleted Constraints in R22-11](#page-273-1) . . . . . . . . . . . . . . . . . 274

[R23-11](#page-274-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 275 [G.10.1 Added Specification Items in R23-11](#page-274-1) . . . . . . . . . . . . . . 275 [G.10.2 Changed Specification Items in R23-11](#page-274-2) . . . . . . . . . . . . 275 [G.10.3 Deleted Specification Items in R23-11](#page-274-3) . . . . . . . . . . . . . 275 [G.10.4 Added Constraints in R23-11](#page-275-0) . . . . . . . . . . . . . . . . . . 276 [G.10.5 Changed Constraints in R23-11](#page-275-1) . . . . . . . . . . . . . . . . 276 [G.10.6 Deleted Constraints in R23-11](#page-276-0) . . . . . . . . . . . . . . . . . 277

Platform

**References**

<span id="page-12-0"></span>[1] Meta Model

<span id="page-12-4"></span>[5] Glossary

<span id="page-12-9"></span>[10] System Template

AUTOSAR\_FO\_MMOD\_MetaModel

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

<span id="page-12-7"></span>[8] Basic Software Module Description Template

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_FO\_RS\_TimingExtensions

<span id="page-12-10"></span>[11] Requirements on Timing Extensions

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_CP\_TPS\_BSWModuleDescriptionTemplate

Paradigm for Distributed Real-time Automotive Software

<span id="page-12-8"></span>[9] System-level Logical Execution Time:Augmenting the Logical Execution Time

13 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-12-1"></span>[2] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<span id="page-12-2"></span>[3] Standardization Template

AUTOSAR\_CP\_EXP\_VFB

<span id="page-12-5"></span>[6] Generic Structure Template

<span id="page-12-6"></span>[7] Software Component Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-12-3"></span>[4] Virtual Functional Bus

Platform

This AUTOSAR document contains the specification of the AUTOSAR Timing Extensions and describes the elements of the AUTOSAR meta-model [\[1\]](#page-12-0) used for creating timing models for the respective AUTOSAR Platform. It is a supplement to the formal definition of the Timing Extensions by means of the AUTOSAR meta-model. In other words, this document in addition to the formal definition provides introductory description and rationale for the part of the AUTOSAR meta-model relevant for the creation of

All AUTOSAR templates use a common meta-model which is defined by using the Unified Modeling Language (UML). For the integration of timing information into the AUTOSAR meta-model we have to decide between two viable alternatives: on the one hand the extension of existing templates, and on the other hand the definition of a

Several discussions lead to the decision to explicitly NOT defining a separate timing template. The most valuable advantage of such an approach is addressed by the idea behind the current template composition. They are highly adapted to the AUTOSAR methodology (see [\[2\]](#page-12-1) for more details about the AUTOSAR methodology) and the several templates handle specific process steps in the methodology. Since it is not our scope to provide a proposal for a timing augmented development process, it is as well not in our scope to define an isolated, new process step (e.g. a timing process step). For this reason, our project result has an impact to some of the existing templates. Therefore, the augmentation of the existing templates instead of the creation of a new

timing template reduces dependencies in the meta-model among templates.

sis/validations of those systems once they have built up.

The primary purpose of the timing extensions is to support constructing embedded real-time systems that satisfy given timing requirements and to perform timing analy-

The AUTOSAR Timing Extensions provide a timing model as specification basis for a contract based development process, in which the development is carried out by different organizations in different locations and time frames. The constraints entered in the early phase of the project (when corresponding solutions are not developed yet) shall be seen as extra-functional requirements agreed between the development partners. In such way the timing specification supports a top-down design methodology. However, due to the fact that a pure top-down design is not feasible in most of the cases

14 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-13-0"></span>**1 Introduction**

<span id="page-13-1"></span>**1.1 Overview**

timing models.

<span id="page-13-3"></span>**1.3 Scope**

<span id="page-13-2"></span>**1.2 Template implications**

separate timing template.

Platform

(e.g. because of legacy code), the timing specification allows the bottom-up design

The resulting overall specification (AUTOSAR Model *and* Timing Extensions) shall enable the analysis of a system's timing behavior and the validation of the analysis results against timing constraints. Thus, timing properties required for the analysis shall be contained in the timing augmented system model. Example: the priority of a task, the activation behavior of an interrupt, the sender timing of a PDU and frame etc.). Such timing properties can be found all across AUTOSAR. For example the System Template provides means to configure and specify the timing behavior of the communication stack. Furthermore the execution time of executable entities can be specified. In addition, the overall specification shall provide means to describe timing constraints. A timing constraint defines a restriction for the timing behavior of the system (e.g. bounding the maximum latency from sensor sampling to actuator access). Timing constraints are added to the system model using the AUTOSAR Timing Extensions. Constraints, together with the result of timing analysis, are considered during the validation of a

system's timing behavior, when a nominal/actual value comparison is performed.

Note: The timing specification shall enable the analysis and validation of an AUTOSAR system's timing behavior. However, the specification of analysis and validation **results** (e.g. the maximum resource load of an ECU, etc.) is not addressed in this document.

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-235-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-235-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

15 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

be violated because an incomplete model will obviously show inconsistencies.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

methodology as well.

<span id="page-14-0"></span>**1.4 Document Conventions**

AUTOSAR XML Schema.

tool.

Platform

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-202-1) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

16 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

extract shall be applied when the Ecu configuration for the Com stack is created.

against misconfiguration.

the following meaning:

field.

ventions of the standard.

Traceability ([\[3\]](#page-12-2)).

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

17 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

([\[3\]](#page-12-2)).

Platform

The AUTOSAR Timing Extensions provide some basic means to describe and specify timing information: Timing descriptions, expressed by *events* and *event chains*, and *timing constraints* that are imposed on these events and event chains. Both means, timing descriptions and timing constraints, are organized in *timing views* for specific purposes. By and large, the purpose of the Timing Extensions are two fold: The first purpose is to provide timing requirements that guide the construction of systems which eventually shall satisfy those timing requirements. And the second purpose is to provide sufficient timing information to analyze and validate the temporal behavior of a

**Events:** Events refer to locations in systems at which the *occurrences* of events are observed. The AUTOSAR Specification of Timing Extensions defines a set of predefined event types for such *observable locations*. Those event types are used in different *timing views* and each of these timing views correspond to one of the AUTOSAR platform

• calling of services and receiving their responses (VFB, SW-C, System and ECU

• sending and receiving data via networks and through communication stacks (Sys-

• activating, starting and terminating executable entities (SW-C Timing and Basic

• calling basic software services and receiving their responses (ECU Timing and

**Event Chains:** Event chains specify a causal relationship between events and their temporal occurrences. The notion of event chain enables one to specify the relationship between two events, for example when an event A occurs then the event B occurs, or in other words, the event B occurs if and only if the event A occurred before. In the context of an event chain the event A plays the role of the *stimulus* and the event B plays the role of the *response*. Event chains can be composed of existing event chains and decomposed into further event chains — in both cases the event chains play the

18 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

views: *VFB Timing* and Virtual Functional Bus (VFB) View:

• *BSW Module Timing* and Basic Software Module View

• reading and writing of data from and to specific SWC ports

• *SW-C Timing* and Software Component View

• *System Timing* and System View

In particular, these events are used to specify:

• *ECU Timing* and ECU View.

tem and ECU Timing)

SW Module Timing)

role of *event chain segments*.

Basic SW Module Timing).

Timing)

<span id="page-17-0"></span>**2 Fundamentals**

system.

Platform

**Timing Constraints imposed on Events:** The notion of *Event* is used to describe that in a system, specific events occur and also at which locations in this system the occurrences are observed. In addition, an Event Triggering Constraint imposes a constraint on the occurrences of an event, which means that the event triggering constraint specifies the way an event occurs in the temporal space. The AUTOSAR Specification of Timing Extensions provides means to specify periodic and sporadic event occurrences, as well as event occurrences that follow a specific pattern (burst, concrete,

**Timing Constraints imposed on Event Chains:** Like event triggering constraints impose timing constraints on events and their occurrences; the latency and synchronization timing constraints impose constraints on event chains. In the former case, a constraint is used to specify a reaction and age, for example if a stimulus event occurs then the corresponding response event shall occur not later than a given amount of time. And in the latter case, the constraint is used to specify that stimuli or response events shall occur within a given time interval (tolerance) to be said to occur simulta-

**Additional Timing Constraints:** In addition to the timing constraints that are imposed on events and event chains, the AUTOSAR Timing Extensions provide timing constraints which are imposed on *Executable Entities*, namely the *Execution Order Con-*

These fundamental concepts sketch the representation in the meta-model and form

Compared to the specification of a system's functional behavior, the specification of its timing behavior requires additional information to be captured. Not only the eventual occurrence of events but also their exact timing or the concurrency of various events become important. Therefore, in the specification of timing extensions for AUTOSAR, the *event* is the basic entity. This event is used to refer to an observable behavior within a system at a certain point in time. Example: (e.g. the activation of a [RunnableEn-](#page-239-0)

Having to deal with different abstraction levels and views (see chapter [3.1\)](#page-20-1), and in order to avoid semantic confusion with existing concepts, a new abstract type [TimingDe](#page-252-0)[scriptionEvent](#page-252-0) (see section [3.3.2\)](#page-48-0) is introduced as a formal basis for the timing extensions. Depending on the model entity and the associated observable behavior,

For the analysis of a system's timing behavior usually not only single events but also the correlation of different events is of fundamental importance. To relate timing events to each other, a further concept called [TimingDescriptionEventChain](#page-39-1) (see section [3.3.1\)](#page-39-0) is introduced. Hereby, it is important to note that for the referenced events of an event chain a functional dependency is implicitly assumed. This means that an event

19 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

and arbitrary pattern).

neous and synchronous respectively.

*straint* and *Execution Time Constraint*.

[tity](#page-239-0), the transmission of a frame etc.)

the basis of the descriptions in the subsequent sections.

<span id="page-18-0"></span>**2.1 Formal specification of timing behavior**

specific timing events are defined and linked to the different views.

Platform

of a chain somehow causes subsequent chain events. An example for an end-to-end event chain with bus communication is depicted in Figure [3.5](#page-25-0) in chapter [3.1.](#page-20-1) This event chain describes the path from software component instance "SWC1" to software

Based on events and event chains, it is possible to express various specific timing constraints derived from the abstract type [TimingConstraint](#page-252-1). These timing constraints specify the expected timing behavior. As timing constraints shall be valid independently from implementation details, they are also expressed on a abstract level by referencing the above introduced formal basis of [TimingDescriptionEvent](#page-252-0)s and [TimingDe-](#page-39-1)

Thus, by means of events, event chains and timing constraints defined on top of these, a separate central timing specification can be provided, decoupling the expected timing behavior from the actually implemented behavior. This approach supports timing

20 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

contracts for AUTOSAR systems in a top-down as well as bottom-up approach.

component instance "SWC3".

[scriptionEventChain](#page-39-1)s.

Platform

This chapter shall walk through the meta-model representation of the timing extensions

An AUTOSAR Timing Extension model starts with the meta-class [TimingExtension](#page-253-0) or rather, one of the sub-classes of [TimingExtension](#page-253-0) as the top-level element. This is the owning element for all other related elements. The sub-classes of [TimingEx](#page-253-0)[tension](#page-253-0) define a set of timing views as shown in Figure [3.1](#page-21-1) and detailed in the next sub-sections. The chosen view depends on the availability of necessary information

• **VfbTiming**: timing information related to the interaction of [SwComponentType](#page-244-0)s

• **SwcTiming**: timing information related to the [SwcInternalBehavior](#page-245-0) of

• **SystemTiming**: timing information related to a [System](#page-248-0), utilizing information

• **BswModuleTiming**/**BswCompositionTiming**: respectively, timing information related to the [BswInternalBehavior](#page-207-0) of a single [BswModuleDescription](#page-211-0); timing information related to [BswInternalBehavior](#page-207-0) of more than one imple-

• **EcuTiming**: timing information related to the [EcucValueCollection](#page-221-0) covering the entire software on an ECU with application software and configured basic

<span id="page-20-2"></span>**[TPS\_TIMEX\_00009] Optionality of Timing Extensions** dTo maintain it's optional use in the AUTOSAR methodology, TIMEX always references "outwards" towards other external (i.e. in other template specifications) model elements.c*[\(RS\\_TIMEX\\_00003\)](#page-163-1)*

21 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

about topology, software deployment, and signal mapping [\(3.1.3\)](#page-24-1)

<span id="page-20-0"></span>**3 Modeling**

in the following sub-sections.

at VFB level [\(3.1.1\)](#page-21-0)

software [\(3.1.5\)](#page-28-0)

<span id="page-20-1"></span>**3.1 TimingExtensions (Timing Views)**

and the stage in the workflow. The timing views are:

[AtomicSwComponentType](#page-204-0)s [\(3.1.2\)](#page-23-1)

mentation of a [BswModuleDescription](#page-211-0) [\(3.1.4\)](#page-26-0)

Platform

BswCompositionTiming

+implementation 0..\*

Implementation BswImplementation

> +behavior 0..1

ARElement TimingExtension

> ARElement AtpBlueprint AtpBlueprintable AtpType

AtpBlueprint AtpBlueprintable VfbTiming

SystemTiming SwcTiming BswModuleTiming

<span id="page-21-1"></span>**Figure 3.1: Timing Extensions top-level view**

AUTOSAR defines the *Virtual Functional Bus* [\[4\]](#page-12-3) as a composition of [SwComponent-](#page-244-1)[Prototype](#page-244-1)s at a logical level, regardless of their physical distribution. On this logical level a special view can be applied for timing specification. This section describes what kind of timing specification can be applied at VFB level for a system or sub-system. Typically, end-to-end timing constraints, including (physical) sensors and actuators, shall

Neglecting the physical distribution means that the [VfbTiming](#page-23-0) view does not deal with the question, in which system context the prototype of a [CompositionSwCom](#page-218-1)[ponentType](#page-218-1) shall be implemented. An additional restriction of the [VfbTiming](#page-23-0) view is present due to the black box treatment of software components. The [SwcInternal-](#page-245-0)[Behavior](#page-245-0) of [AtomicSwComponentType](#page-204-0)s is not considered. For these mentioned [r](#page-252-2)estrictions (irrelevance of the physical distribution, black box view), [TimingDescrip-](#page-252-2)

22 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

be captured in this view, allowing an early formalization of those constraints.

InternalBehavior SwcInternalBehavior

+behavior 0..1

«atpVariation,atpSplitable» +timingClockSyncAccuracy

«atpVariation,atpSplitable»

SwComponentType

ARElement AtpStructureElement UploadableDesignElement System

<span id="page-21-0"></span>**3.1.1 VfbTiming**

EcuTiming

Identifiable

0..\*

+timingClock 0..\*

+timingResource 0..1 «atpSplitable»

Identifiable

Identifiable

+lower 0..1

TimingExtensionResource

TimingClock

+upper 0..1

TimingClockSyncAccuracy

ARElement EcucValueCollection

+system 0..1 +ecuConfiguration 0..1 +component 0..1

Platform

Identifiable Traceable TimingConstraint

Identifiable TimingDescription

Identifiable TimingCondition

InternalBehavior BswInternalBehavior

+behavior 0..1

AUTOSAR CP R23-11

+timingCondition 0..1

+timingCondition

+timingDescription «atpVariation,atpSplitable» 0..\*

+timingGuarantee «atpVariation,atpSplitable» 0..\*

+timingRequirement «atpVariation,atpSplitable» 0..\*

«atpVariation,atpSplitable» 0..\*

[tion](#page-252-2)s at VFB level should only refer to [SwComponentType](#page-244-0)s, [PortPrototype](#page-235-0)s and

SW-C 1 SW-C 2

**Figure 3.2: Example: Data flow in the scope of the VfbTiming view**

The [VfbTiming](#page-23-0) view is applicable for different system granularities. The smallest granularity is the investigation of a single [SwComponentType](#page-244-0) without any contextual embedding. Here, a timing description can only refer to relations between a compo-

SW-C

in out

<span id="page-22-0"></span>Provided/Required Sender-Receiver Port

**Figure 3.3: Example: Latency requirement**

As an example, consider the timing constraint illustrated in Figure [3.3:](#page-22-0) "From the point in time, where the value *in* is received by the SWC, until the point in time, where the newly calculated value *out* is sent, there shall be a maximum latency of 2 ms". This would be attached to the timing description that refers to an [AtomicSwComponent-](#page-204-0)

In case of a [CompositionSwComponentType](#page-218-1) that itself contains other [SwCom](#page-244-1)[ponentPrototype](#page-244-1)s, the timing interrelation between different components, e.g. from one component's [PPortPrototype](#page-233-0) to another component's [RPortPrototype](#page-236-0),

23 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Maximum Latency = 2ms

nent's [RPortPrototype](#page-236-0)s and the same component's [PPortPrototype](#page-233-0)s.

Required Port

Provided Port

their connections, but not the [InternalBehavior](#page-230-0).

Required Port

Required Port

[Type](#page-204-0) *SW-C*.

could be of interest.

Provided/Required Sender-Receiver Port

Required Port

Data flow of interest

Provided Port

Platform

AUTOSAR CP R23-11

Provided Port

timing descriptions and constraints shall be defined within

<span id="page-23-3"></span>**[TPS\_TIMEX\_00032] Purpose of [VfbTiming](#page-23-0)** dThe element [VfbTiming](#page-23-0) aggregates all timing information, timing descriptions and timing constraints related to the VFB

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-228-0)*, *Multilanguage*

<span id="page-23-2"></span>component [SwComponentType](#page-244-0) 0..1 ref This defines the scope of a VfbTiming. All corresponding

**Table 3.1: VfbTiming**

<span id="page-23-4"></span>**[constr\_6848] Existence of [VfbTiming](#page-23-0).[component](#page-23-2)** dFor each [VfbTiming](#page-23-0), the reference to [SwComponentType](#page-244-0) in the role [component](#page-23-2) shall exist **[at the time when](#page-162-0)**

In contrast to the [VfbTiming](#page-23-0) view, a specification engineer might especially be interested in the [SwcInternalBehavior](#page-245-0) of [AtomicSwComponentType](#page-204-0)s that are represented as black boxes at VFB level. The [SwcInternalBehavior](#page-245-0) specifies a component's behavioral decomposition into runnable entities, which are executed at runtime. Thus, in [SwcTiming](#page-24-0) view, a timing description is attached to the [SwcInternalBe](#page-245-0)[havior](#page-245-0) of a [SwComponentType](#page-244-0). It can refer to the activation, start, and termination

SW-C

**RE 2**

Read/Write Access

**Figure 3.4: Example: Data flow in the scope of the SW-C Timing view**

24 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Inter-runnable Communication

Provided Port

<span id="page-23-0"></span>TimingDescriptions aggregated by VfbTiming are restricted to event chains referring to events which are

this scope.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:** atp.recommendedPackage=TimingExtensions

derived from the class TDEventVfb.

*Attribute Type Mult. Kind Note*

**[the VFB Timing Description is complete](#page-162-0)**.c*()*

(see section [3.3.2.2.1\)](#page-59-1) of the execution of a [RunnableEntity](#page-239-0).

**RE 1**

**RE #** Runnable Entity

Required Port

Required Port

*Note* A model element used to define timing descriptions and constraints at VFB level.

*Referrable*, *PackageableElement*, *[Referrable](#page-237-0)*, *[TimingExtension](#page-253-0)*

View.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

<span id="page-23-1"></span>**3.1.2 SwcTiming**

*Class* **VfbTiming**

Platform

timing descriptions and constraints shall be defined within

Note! The reason for the cardinality of 0..1 is to ensure

<span id="page-24-2"></span>**[TPS\_TIMEX\_00033] Purpose of [SwcTiming](#page-24-0)** dThe element [SwcTiming](#page-24-0) aggregates all timing information, timing descriptions and timing constraints related to the Software

<span id="page-24-0"></span>TimingDescriptions aggregated by SwcTiming are restricted to event chains referring to events which are

this scope.

backward compatibility.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions *Note* The SwcTiming is used to describe the timing of an atomic software component.

**Tags:** atp.recommendedPackage=TimingExtensions

*Element*, *[Referrable](#page-237-0)*, *[TimingExtension](#page-253-0)*

*Attribute Type Mult. Kind Note*

derived from the classes TDEventVfb and TDEventSwcInternalBehavior.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *Packageable*

behavior [SwcInternalBehavior](#page-245-0) 0..1 ref This defines the scope of a SwcTiming. All corresponding

**Table 3.2: SwcTiming**

At system level a special prototype of a [CompositionSwComponentType](#page-218-1)—the [RootSwCompositionPrototype](#page-239-1)—is instantiated. This prototype, the chosen hardware topology and other artifacts are used as input to the task dealing with the deployment of software components onto ECUs in order to configure the system. The main configuration result is the mapping of software components to ECUs and in further steps the resulting communication matrix is created. This information is aggregated in

The [SystemTiming](#page-25-1) view is used to provide timing information at system level. As an extension, it can be attached to a [System](#page-248-0). As the [System](#page-248-0) description aggregates all the information about [SwComponentType](#page-244-0)s and their corresponding [SwcInternal-](#page-245-0)[Behavior](#page-245-0), it is possible to use the same concepts that are available in the views [VfbTiming](#page-23-0) and [SwcTiming](#page-24-0) also in this timing view. The difference is the specific system context that defines the validity of timing information at system level. Without knowledge of the mapping of software components to a target hardware respectively

25 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

ECU, only a generic platform independent description can be provided.

Component View.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

*Class* **SwcTiming**

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

<span id="page-24-1"></span>**3.1.3 SystemTiming**

the [System](#page-248-0) description.

Platform

SW-C 3 SW-C 4

Communication

Stack

RTE

ECU 1

Bus / Network

<span id="page-25-0"></span>Data flow of interest

and frames (communication driver and bus).

lated to the System View.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:** atp.recommendedPackage=TimingExtensions

*Element*, *[Referrable](#page-237-0)*, *[TimingExtension](#page-253-0)*

*Attribute Type Mult. Kind Note*

*Class* **SystemTiming**

Template.

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

SW-C 1 SW-C 2

Communication

Stack

**Figure 3.5: Example: Data flow in the scope of System Timing view**

In addition, a timing description in system view refers to the concrete communication of software components that only was represented as abstract connectors in [VfbTiming](#page-23-0) view. Due to the software mapping, now communication is either local communication over the RTE (both software components on same ECU) or remote communication over the RTE, through the communication stack of the BSW and a communication bus. A system-specific timing description thus can refer to signals (RTE), I-PDUs (COM)

<span id="page-25-2"></span>**[TPS\_TIMEX\_00034] Purpose of [SystemTiming](#page-25-1)** dThe element [SystemTiming](#page-25-1) aggregates all timing information, timing descriptions and timing constraints, that is re-

*Note* A model element used to refine timing descriptions and constraints (from a VfbTiming) at System level,

class TDEventVfb, TDEventSwcInternalBehavior and TDEventCom.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *Packageable*

5

26 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-25-1"></span>utilizing information about topology, software deployment, and signal mapping described in the System

TimingDescriptions aggregated by SystemTiming are restricted to events which are derived from the

Platform

AUTOSAR CP R23-11

RTE

ECU 2

corresponding timing descriptions and constraints shall

be defined within this scope.

4

**Table 3.3: SystemTiming**

<span id="page-26-4"></span>**[constr\_6849] Existence of [SystemTiming](#page-25-1).[system](#page-26-2)** dFor each [SystemTiming](#page-25-1), the reference to [System](#page-248-0) in the role [system](#page-26-2) shall exist **[at the time when the Sys-](#page-162-1)**

The Basic Software Timing consists of two perspectives, which are described in the

As part of the methodology, a [BswModuleDescription](#page-211-0) is generated for each BSW module as part of the ECU configuration phase. For every module its internals, the [BswInternalBehavior](#page-207-0), shall be defined, i.e. structuring any [BswModuleEntity](#page-214-0). Similar to the timing view on the [SwcInternalBehavior](#page-245-0) of an [AtomicSwCompo](#page-204-0)[nentType](#page-204-0) as described in section [3.1.2,](#page-23-1) the BSW module timing view focuses on the activation, start and end of the execution of any [BswModuleEntity](#page-214-0). The timing

BSW Module

Data Read/Write Access

**BSWME 2**

Inter-runnable Communication

description for each module can be attached to the [BswModuleDescription](#page-211-0).

**BSWME 1**

Data Data flow of interest

that is related to the Basic Software Module View.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

**Figure 3.6: Example: Data flow in scope of BSW Module Timing view**

<span id="page-26-3"></span>**[TPS\_TIMEX\_00035] Purpose of [BswModuleTiming](#page-27-2)** dThe element [BswModule-](#page-27-2)[Timing](#page-27-2) aggregates all timing information, timing descriptions and timing constraints,

27 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-26-2"></span>system [System](#page-248-0) 0..1 ref This defines the scope of a SystemTiming. All

*Class* **SystemTiming**

next sections.

<span id="page-26-1"></span>**3.1.4.1 BswModuleTiming**

**[tem Timing Description is complete](#page-162-1)**.c*()*

<span id="page-26-0"></span>**3.1.4 BswModuleTiming and BswCompositionTiming**

**BSWME #** BSW Module Entity

Platform

corresponding timing descriptions and constraints shall

be defined within this scope.

*Class* **BswModuleTiming**

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

<span id="page-27-1"></span>**3.1.4.2 BswCompositionTiming**

different cores shall be described.

*Class* **BswCompositionTiming**

involved.

*[00001\)](#page-163-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:** atp.recommendedPackage=TimingExtensions

*Element*, *[Referrable](#page-237-0)*, *[TimingExtension](#page-253-0)*

*Attribute Type Mult. Kind Note*

<span id="page-27-2"></span>which are derived from the class TDEventBswInternalBehavior.

*Note* A model element used to define timing descriptions and constraints for the BswInternalBehavior of one BSW Module. Thereby, for each BswInternalBehavior a separate timing can be specified. A constraint defined at this level holds true for all Implementations of that BswInternalBehavior. TimingDescriptions aggregated by BswModuleTiming are restricted to event chains referring to events

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-27-3"></span>behavior [BswInternalBehavior](#page-207-0) 0..1 ref This defines the scope of a BswModuleTiming. All

**Table 3.4: BswModuleTiming**

<span id="page-27-5"></span>**[constr\_6850] Existence of [BswModuleTiming](#page-27-2).[behavior](#page-27-3)** dFor each [BswModule-](#page-27-2)[Timing](#page-27-2), the reference to [BswInternalBehavior](#page-207-0) in the role [behavior](#page-27-3) shall exist

In contrast to the element [BswModuleTiming](#page-27-2), which describes the timing information of a single [BswInternalBehavior](#page-207-0), the [BswCompositionTiming](#page-27-0) describes the timing information for more than one implementation of a basic software module a *composition* of basic software modules. Typically, this is the case when the timing information of a basic software stack, consisting of several basic software modules, shall be described or the timing information of a basic software module that is deployed onto

<span id="page-27-4"></span>**[TPS\_TIMEX\_00053] Purpose of [BswCompositionTiming](#page-27-0)** dThe element [BswCom](#page-27-0)[positionTiming](#page-27-0) describes the timing information related to [BswInternalBehav](#page-207-0)[ior](#page-207-0) of more than one implementation of a [BswModuleDescription](#page-211-0).c*[\(RS\\_TIMEX\\_-](#page-163-2)*

*Note* A model element used to define timing descriptions and constraints for a set of BswImplementations

<span id="page-27-0"></span>representing a BSW composition. A constraint defined at this level holds true for all referenced Bsw Implementations. Note, that multiple implementations of the same basic software module could be

TimingDescriptions aggregated by BswCompositionTiming are restricted to event chains referring to

events which are derived from the class TDEventBswInternalBehavior and TDEventBsw.

5

28 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:** atp.recommendedPackage=TimingExtensions

**[at the time when the Bsw Timing Description is complete](#page-162-2)**.c*()*

Platform

corresponding timing descriptions and constraints shall

be defined within this scope.

4

implementation [BswImplementation](#page-206-0) \* ref This defines the scope of a BswCompositionTiming. All

**Table 3.5: BswCompositionTiming**

<span id="page-28-2"></span>**[constr\_6851] Existence of [BswCompositionTiming](#page-27-0).[implementation](#page-28-1)** dFor each [BswCompositionTiming](#page-27-0), the reference to [BswImplementation](#page-206-0) in the role [im](#page-28-1)[plementation](#page-28-1) shall exist at least once **[at the time when the Bsw Timing](#page-162-2)**

A result of the ECU configuration phase is the complete [EcucValueCollection](#page-221-0) representing the ECU's configuration description. During ECU configuration, this artifact

• the ECU Extract of System Configuration, where the needed part of the overall

• references to information about all BSW modules present on the ECU. Such BSW modules are described by [BswModuleDescription](#page-211-0)s, providing for instance in-

**BSWME 1**

Inter-runnable Communication **BSWME 2**

system description for the respective ECU is extracted.

RTE

BSWM

BSWM

BSWM

ECU

Access

**Figure 3.7: An example of data flow, whose timing behavior is in scope of ECU view**

29 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**BSWME #** Data Read/Write

Data Data flow of interest

formation about the interfaces that the modules offer or require.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *Packageable*

*Class* **BswCompositionTiming**

**[Description is complete](#page-162-2)**.c*()*

is filled amongst others with:

<span id="page-28-0"></span>**3.1.5 EcuTiming**

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

<span id="page-28-1"></span>*Element*, *[Referrable](#page-237-0)*, *[TimingExtension](#page-253-0)*

*Attribute Type Mult. Kind Note*

Platform

corresponding timing descriptions and constraints shall

be defined within this scope.

In this view, timing can reference all the ECU-relevant information: The deployed software component instances, the ECU related interactions including bus communication, Basic Software, etc. In other words, the [EcuTiming](#page-29-1) has the same expressivity as the System Timing view but only focusing on one specific ECU in the system's topology. In addition, the entire BSW can be considered during timing modeling, because the complete composition and internal structure of the BSW modules are known. The internals of BSW modules and the inter-relations between BS modules are of interest in

<span id="page-29-3"></span>**[TPS\_TIMEX\_00036] Purpose of [EcuTiming](#page-29-1)** dThe element [EcuTiming](#page-29-1) aggregates all timing information, timing descriptions and timing constraints, that is related to the

this timing view. The information is attached to the [EcucValueCollection](#page-221-0).

*Note* A model element used to define timing descriptions and constraints within the scope of one ECU

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-29-2"></span>[EcucValueCollection](#page-221-0) 0..1 ref This defines the scope of an EcuTiming. All

**Table 3.6: EcuTiming**

<span id="page-29-4"></span>**[constr\_6852] Existence of [EcuTiming](#page-29-1).[ecuConfiguration](#page-29-2)** dFor each [EcuTim](#page-29-1)[ing](#page-29-1), the reference to [EcucValueCollection](#page-221-0) in the role [ecuConfiguration](#page-29-2) shall exist at least once **[at the time when the Ecu Timing Description is](#page-162-3)**

In almost all cases, systems, and the application software executed in those systems, operate under various conditions, like normal condition, error condition, start-up condition, etc. During the operation of such systems the conditions may change at any

As a consequence timing constraints imposed on the system may vary depending on these conditions, too. TIMEX provides a means to support the description of timing constraints depending on such conditions by *Conditional Timing* as described in this

Almost all software management systems controlling an internal combustion engine shall maintain a constant temperature of the coolant to ensure the optimal operation

30 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

TimingDescriptions aggregated by EcuTiming are allowed to use all events derived from the class Timing

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:** atp.recommendedPackage=TimingExtensions

*Element*, *[Referrable](#page-237-0)*, *[TimingExtension](#page-253-0)*

*Attribute Type Mult. Kind Note*

ECU View.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

<span id="page-29-0"></span>**3.2 Timing Conditions**

ecu Configuration

time.

section.

**[complete](#page-162-3)**.c*()*

<span id="page-29-1"></span>configuration.

DescriptionEvent.

*Class* **EcuTiming**

Platform

under specific conditions. For example, critical thermal conditions may occur that may lead to severe damage of the engine's mechanical components. In order to prevent the engine's mechanical components from being damaged the software application shall respond faster than in the nominal case. Therefore, different timing constraints are

<span id="page-30-0"></span>**Figure 3.8: Rough sketch of an AUTOSAR software component (SW-C) controlling the coolant temperature (TCO) of an internal combustion engine. This SW-C shall consider various modes of operation as shown in the lower left corner of the components, namely the mode ports called "Ignition Key Position", "Engine Operating States", and "Engine**

As shown in Figure [3.8](#page-30-0) the SWC controlling the coolant temperature requires information on the current operating conditions of the internal combustion engine. Depending on these conditions different timing constraints are imposed on an event chain requiring

In one situation, the reaction time shall be much faster than in other situation. For example, the mode port called Engine Operating States indicates a specific condition respectively *mode* the internal combustion engine operates in. In this specific mode it may happen that the internal combustion engine faces a critical thermal condi-

In order to prevent the engine from being damaged the Electronically Controlled Thermostat (ETC) shall be actuated much faster (client port called ECT Actuator) than in other cases. This is accomplished by specifying a tighter reaction time for this con-

Besides this particular example, there are a lot more cases where the timing constraints imposed on given event chains change depending on the internal combustion engines

31 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

dition; and under any other condition the reaction time may be more relaxed.

imposed on a given event chain depending on a known condition.

**Start and Stop".**

tion.

mode.

different reaction time constraints.

Platform

In dependable systems an application is typically designed in a fault tolerant manner. It either operates under normal condition — normal mode — or under failure condition — failure mode. As sketched in the upper part of Figure [3.9](#page-31-0) in such an application a number of runnable entities process the values of three sensors. In a first step the sensor values are corrected by a runnable entity and are passed to another runnable entity of the application that utilizes a control algorithm to calculate an output. This output value is used to control an actuator or is processed by other runnable entities in the system. In the same application another runnable entity checks the plausibility of

The purpose of this runnable entity is to determine any unexpected and implausible deviation from the expected values of each sensor. If such an deviation is detected by the runnable entity checking the plausibility of the sensor values then a runnable entity correcting the sensor values is notified about this condition, namely indicating a failure of one of the sensors. The runnable entity correcting the sensor values is capable of deriving the value of the erroneous sensor based on the values of the other sensors

Thus, the application is operating under different conditions — normal and failure mode — and with regard to the software implementation this results in different worst case

<span id="page-31-0"></span>**Figure 3.9: Generic fault tolerant control application**

Assumed the application executing the three runnable entities is mapped to an ECU executing already runnable entities of another application. The runnable entities of these two applications are executed in the context of two tasks called Task Control and Task Application. The former task executes the runnable entities of the given fault tolerant application and the latter task executes the application already being mapped to the ECU and consisting of a number of runnable entities. Both tasks respectively

32 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

execution times of the runnable entity correcting the sensor values.

the values received from the sensors.

which monitor other physical properties.

Platform

Identifiable

applications are activated periodically every 9ms. The task Task Control has a

As mentioned above the first application operates under two different conditions: Under normal condition the execution time of the runnable entities does not exceed 5ms, and under failure condition the execution time of the runnable entities increases to 7ms due to the additional time required for executing the algorithm to derive the value of the

A rough sketch of the task schedule containing both tasks is given in the lower part of Figure [3.9.](#page-31-0) On the left hand side the fault tolerant application is operating under normal conditions and on the right hand side this application is operating under failure condition. In this case — failure condition — the execution time 3ms of the task ask Application leads to a violation of the schedule, which means that the two applications cannot be integrated onto the same ECU unless both applications are mapped onto a more powerful ECU — resulting in a decrease of execution times. Another possibility would be that the application executed by the task Task Application provides capabilities to operate under degraded conditions resulting in a shorter execution time,

However, in the cases described above timing constraints imposed on timing properties of SWCs and/or runnable entities depend on specific conditions a system shall operate

TIMEX is capable of specifying timing constraints for specific conditions as shown in Figure [3.10.](#page-32-0) Such a timing constraint is valid if and only if the given timing condition

**Figure 3.10: Conditional Timing Constraint**

Since a [TimingConstraint](#page-252-1) plays either the role of a timing requirement or timing guarantee the dependency on a condition can be specified on both types of timing

<span id="page-32-1"></span>**[TPS\_TIMEX\_00049] Purpose of [TimingCondition](#page-34-0)** dThe purpose of the [Tim](#page-34-0)[ingCondition](#page-34-0) is to describe a condition a timing constraint is depending on.c*[\(RS\\_-](#page-164-0)*

<span id="page-32-2"></span>**[TPS\_TIMEX\_00050] Purpose of [TimingConditionFormula](#page-34-1)** dThe purpose of the [TimingConditionFormula](#page-34-1) is to specify an expression describing a dependency on

<span id="page-32-3"></span>**[TPS\_TIMEX\_00051] Purpose of [TimingExtensionResource](#page-34-2)** dThe purpose of the [TimingExtensionResource](#page-34-2) is to subsume a number of re-usable elements, like instance references to various timing relevant elements, that are referenced from within a [TimingConditionFormula](#page-34-1). These elements of a [TimingExtensionResource](#page-34-2)

33 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-32-0"></span>TimingCondition +timingCondition

0..1

Identifiable Traceable

TimingConstraint

information, namely timing constraint and timing property.

a specific condition.c*[\(RS\\_TIMEX\\_00011\)](#page-164-0)*

deadline of 7ms and the task Task Application has a deadline of 4ms.

erroneous sensor.

for example 2ms.

properly.

holds.

*[TIMEX\\_00011\)](#page-164-0)*

Platform

are related to the context of the aggregating — *parent* — [TimingExtension](#page-253-0).c*[\(RS\\_-](#page-164-0)*

AtpInstanceRef

**Figure 3.11: Conditional Timing**

34 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Identifiable

ModeInBswInstanceRef

Identifiable

+timingVariable 0..\*

+timingArgument

0..\*

+timingMode 0..\*

«atpVariation,atpSplitable»

TimingDescription

0..1 «atpSplitable»

+timingResource

Identifiable

TimingModeInstance

ModeInSwcBswInstanceRef

+modeInstance 0..1

AutosarOperationArgumentInstance

AutosarVariableInstance

TimingDescriptionEvent

ModeInSwcInstanceRef

+timingArgument

+timingMode

+timingVariable

+timingEvent

0..1

0..1

0..1

0..1

*[TIMEX\\_00011\)](#page-164-0)*

+timingCondition

0..1

Identifiable

0..1+timingConditionFormula

0..\* +timingCondition

ARElement

FormulaExpression «atpMixedString» TimingConditionFormula

TimingCondition

«atpVariation,atpSplitable»

TimingExtension

Platform

Identifiable

«atpVariation,atpSplitable

TimingExtensionResource

«atpVariation,atpSplitable»

0..1 aggr This is the expression describing the dependency on a

0..1 ref This refers to an argument of an operation call.

condition.

0..1 ref This refers to a variable.

operation call.

**Tags:**

<span id="page-34-2"></span>**Table 3.8: TimingConditionFormula**

*Note* A TimingExtensionResource provides the capability to contain instance references referred from within a

5

35 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

expression describing the dependency on a specific

\* aggr This refers to an instance reference of an argument of an

**Stereotypes:** atpSplitable; atpVariation

Argument.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=timingArgument.shortName, timing

<span id="page-34-1"></span>specific condition.

*Class* **TimingCondition**

<span id="page-34-3"></span>timingCondition Formula

*Aggregated by [TimingExtension](#page-253-0)*[.timingCondition](#page-253-1)

*Base ARObject*, *[FormulaExpression](#page-222-0)*

timingArgument [AutosarOperation](#page-84-0)

timingVariable [AutosarVariable](#page-84-1)

[Instance](#page-84-1)

*Class* **TimingExtensionResource**

*Aggregated by [TimingExtension](#page-253-0)*[.timingResource](#page-254-0)

<span id="page-34-4"></span>[ArgumentInstance](#page-84-0)

timingArgument [AutosarOperation](#page-84-0)

timing condition formula.

*Aggregated by* [TimingCondition](#page-34-0)[.timingConditionFormula](#page-34-3)

[ArgumentInstance](#page-84-0)

*Attribute Type Mult. Kind Note*

[TimingCondition](#page-34-1) [Formula](#page-34-1)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

<span id="page-34-0"></span>which describes the timing condition dependency.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

timingEvent [TimingDescriptionEvent](#page-252-0) 0..1 ref This refers to a timing event. timingMode [TimingModeInstance](#page-36-0) 0..1 ref This refers to a mode declaration.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

*Class* <<atpMixedString>> **TimingConditionFormula**

*Note* A TimingCondition describes a dependency on a specific condition. The element owns an expression

**Table 3.7: TimingCondition**

*Note* A TimingConditionFormula describes a specific dependency. The expression shall be a boolean expression addressing modes, variables, arguments, and/or events.

timingCondition [TimingCondition](#page-34-0) 0..1 ref This refers to a timing condition that is part of an

Platform

**Stereotypes:** atpSplitable; atpVariation

Mode.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr This refers to an instance reference of a variable. **Stereotypes:** atpSplitable; atpVariation

> Variable.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=timingMode.shortName, timing

atp.Splitkey=timingVariable.shortName, timing

4

**Table 3.9: TimingExtensionResource**

+contextBswImplementation

declaration.

**Tags:**

**Tags:**

0..1

<span id="page-35-0"></span>timingMode [TimingModeInstance](#page-36-0) \* aggr This refers to an instance reference of a mode

*Class* **TimingExtensionResource**

<span id="page-35-1"></span>[Instance](#page-84-1)

ModeInSwcBswInstanceRef ModeInBswInstanceRef

> AtpStructureElement Identifiable

ModeDeclaration

0..1

+targetModeDeclaration

timingVariable [AutosarVariable](#page-84-1)

Platform

AUTOSAR CP R23-11

AtpPrototype

+providedModeGroup 0..\*

«atpVariation,atpSplitable»

InternalBehavior

Implementation

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

ARElement AtpBlueprint AtpBlueprintable AtpType

UploadableDesignElement

ModeDeclarationGroupPrototype

«isOfType»

0..1 {redefines atpType}

+type

BswModuleDescription

+ moduleId: PositiveInteger [0..1]

«atpVariation,atpSplitable»

+requiredModeGroup 0..\*

0..1

«atpVariation,atpSplitable»

**Figure 3.12: Instance Reference Mode for Basic Software Module**

Since the notion of "Type and Prototype" is not supported by the Basic Software Module Description Template, the element [ModeInBswInstanceRef](#page-37-0) is not a specialization of

36 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

+contextModeDeclarationGroupPrototype

+modeDeclaration

+initialMode 0..1

0..\*

BswInternalBehavior

«atpSplitable»

+behavior 0..1

+internalBehavior 0..\*

BswImplementation

+ arReleaseVersion: RevisionLabelString [0..1] + vendorApiInfix: Identifier [0..1]

ModeDeclarationGroup

Components::SwComponentType

Components::PortPrototype

«atpVariation,atpSplitable» +port 0..\*

Composition::SwComponentPrototype

ModeDeclaration:: ModeDeclarationGroupPrototype

«isOfType»

+type

ModeDeclaration::ModeDeclarationGroup

[AtpInstanceRef](#page-205-0). Therefore, the directed association playing the role of "base" is not

0..1 {subsets atpContextElement}

+contextModeDeclarationGroupPrototype 0..1 {subsets atpContextElement}

0..\* {subsets atpContextElement}

«atpVariation,atpSplitable»

**Figure 3.13: Instance Reference Mode for Software Component**

*Note* This class specifies the mode declaration to be checked in a specific instance of a mode declaration

**Table 3.10: TimingModeInstance**

37 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

group. This is used in a timing condition formula as an operand of the unary timing function TIMEX\_mode Active to check whether the mode declaration is active at the point in time this expression is evaluated.

context.

0..1 aggr This refers to a specific mode declaration in the given

+modeDeclaration

<span id="page-36-0"></span>0..\* +initialMode 0..1

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

*Aggregated by* [TDEventOccurrenceExpression](#page-83-0)[.mode,](#page-83-1) [TimingExtensionResource.](#page-34-2)[timingMode](#page-35-0)

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

+/base

0..1 {redefines atpBase}

+contextPort

+contextComponent

«atpDerived»

AtpInstanceRef ModeInSwcBswInstanceRef

> AtpStructureElement Identifiable

0..1 {redefines atpTarget}

ModeDeclaration::ModeDeclaration

+targetModeDeclaration

*Class* **TimingModeInstance**

modeInstance ModeInSwcBsw

<span id="page-36-1"></span>InstanceRef

ModeInSwcInstanceRef

present.

Platform

AUTOSAR CP R23-11

ARElement AtpBlueprint AtpBlueprintable AtpType

AtpBlueprintable AtpPrototype

AtpPrototype

AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

UploadableDesignElement

0..1 {redefines atpType}

*Class* **ModeInBswInstanceRef**

contextBsw Implementation

contextMode Declaration GroupPrototype

targetMode Declaration

context Component

contextMode Declaration GroupPrototype

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

<span id="page-37-0"></span>Prototype utilized in a BSW module.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *ModeInSwcBswInstanceRef Aggregated by* [TimingModeInstance.](#page-36-0)[modeInstance](#page-36-1)

[ModeDeclarationGroup](#page-232-0)

<span id="page-37-1"></span>[Prototype](#page-232-0)

**[scription is complete](#page-162-2)**.c*()*

*Class* **ModeInSwcInstanceRef**

<span id="page-37-3"></span>SW-C.

*Aggregated by* [TimingModeInstance.](#page-36-0)[modeInstance](#page-36-1)

[SwComponent](#page-244-1) [Prototype](#page-244-1)

<span id="page-37-4"></span>[Prototype](#page-232-0)

[ModeDeclarationGroup](#page-232-0)

**[Timing Description is complete](#page-162-2)**.c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

*Base ARObject*, *[AtpInstanceRef](#page-205-0)*, *ModeInSwcBswInstanceRef*

*Attribute Type Mult. Kind Note*

*Note* Instance reference to be capable of referencing a specific ModeDeclaration of a ModeDeclarationGroup

[BswImplementation](#page-206-0) 0..1 ref Specifies the BSW implementation that manifests the context.

<span id="page-37-2"></span>[ModeDeclaration](#page-232-1) 0..1 ref Specifies the specific mode declaration in the given context.

**Table 3.11: ModeInBswInstanceRef**

<span id="page-37-7"></span>**[constr\_6853] Existence of [ModeInBswInstanceRef](#page-37-0).[contextModeDeclara](#page-37-1)[tionGroupPrototype](#page-37-1)** dFor each [ModeInBswInstanceRef](#page-37-0), the reference to [Mod](#page-232-0)[eDeclarationGroupPrototype](#page-232-0) in the role [contextModeDeclarationGroup-](#page-37-1)[Prototype](#page-37-1) shall exist at least once **[at the time when the Bsw Timing De-](#page-162-2)**

<span id="page-37-8"></span>**[constr\_6854] Existence of [ModeInBswInstanceRef](#page-37-0).[targetModeDeclaration](#page-37-2)** dFor each [ModeInBswInstanceRef](#page-37-0), the reference to [ModeDeclaration](#page-232-1) in the role [targetModeDeclaration](#page-37-2) shall exist at least once **[at the time when the Bsw](#page-162-2)**

*Note* Instance reference to be capable of referencing a ModeDeclaration at a specific Mode Switch Port of a

<span id="page-37-6"></span>base [SwComponentType](#page-244-0) 0..1 ref Specifies the SW component representing the base of the

<span id="page-37-5"></span>contextPort [PortPrototype](#page-235-0) 0..1 ref Specifies the port prototype representing the context.

5

38 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

context.

context.

**Stereotypes:** atpDerived **Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

manifests the context.

0..1 ref Specifies the mode declaration group prototype that

\* ref Specifies the SW component prototype representing the

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

manifests the context.

0..1 ref Specifies the mode declaration group prototype that

Platform

4

**Table 3.12: ModeInSwcInstanceRef**

<span id="page-38-2"></span>**[constr\_6855] Existence of [ModeInSwcInstanceRef](#page-37-3).[contextModeDeclara](#page-37-4)[tionGroupPrototype](#page-37-4)** dFor each [ModeInSwcInstanceRef](#page-37-3), the reference to [Mod](#page-232-0)[eDeclarationGroupPrototype](#page-232-0) in the role [contextModeDeclarationGroup-](#page-37-4)[Prototype](#page-37-4) shall exist at least once **[at the time when the Swc Timing De-](#page-162-4)**

<span id="page-38-3"></span>**[constr\_6856] Existence of [ModeInSwcInstanceRef](#page-37-3).[contextPort](#page-37-5)** dFor each [ModeInSwcInstanceRef](#page-37-3), the reference to [PortPrototype](#page-235-0) in the role [con](#page-37-5)[textPort](#page-37-5) shall exist at least once **[at the time when the Swc Timing De-](#page-162-4)**

<span id="page-38-4"></span>**[constr\_6857] Existence of [ModeInSwcInstanceRef](#page-37-3).[targetModeDeclaration](#page-38-1)** dFor each [ModeInSwcInstanceRef](#page-37-3), the reference to [ModeDeclaration](#page-232-1) in the role [targetModeDeclaration](#page-38-1) shall exist at least once **[at the time when the Swc](#page-162-4)**

<span id="page-38-5"></span>**[constr\_6899] Existence of [ModeInSwcInstanceRef](#page-37-3).[base](#page-37-6)** dFor each [ModeIn-](#page-37-3)[SwcInstanceRef](#page-37-3), the reference to [SwComponentType](#page-244-0) in the role [base](#page-37-6) shall exist at least once **[at the time when the Swc Timing Description is com-](#page-162-4)**

The [TimingDescription](#page-252-2) is an abstract class which provides the base for the two abstract sub-classes [TimingDescriptionEventChain](#page-39-1) and [TimingDescription-](#page-252-0)[Event](#page-252-0) - which further provide the base for the respective concrete event types as

39 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

shown in Figure [3.14.](#page-39-2) These are detailed in the next sections.

<span id="page-38-1"></span>[ModeDeclaration](#page-232-1) 0..1 ref Specifies the specific mode declaration in the given context.

**Tags:** xml.sequenceOffset=50

*Class* **ModeInSwcInstanceRef**

**[scription is complete](#page-162-4)**.c*()*

**[scription is complete](#page-162-4)**.c*()*

<span id="page-38-0"></span>**3.3 TimingDescription**

**[Timing Description is complete](#page-162-4)**.c*()*

targetMode Declaration

**[plete](#page-162-4)**.c*()*

Platform

TimingDescriptionEvent

Identifiable

TimingDescription

<span id="page-39-2"></span>+response

**Figure 3.14: TimingDescription**

A [TimingDescriptionEventChain](#page-39-1) describes a causal order for a set of functionally dependent [TimingDescriptionEvent](#page-252-0)s. Each [TimingDescription-](#page-39-1)[EventChain](#page-39-1) defines at least the relationship between a [stimulus](#page-40-0) and a [response](#page-40-1). By means of an [TimingDescriptionEventChain](#page-39-1), the correlation between a stimulation of a system and its corresponding response can be explicitly described and used

<span id="page-39-5"></span>**[TPS\_TIMEX\_00002] Purpose of [TimingDescriptionEventChain](#page-39-1)** dThe element [TimingDescriptionEventChain](#page-39-1) is used to specify a causal relationship between timing description events and their occurrences during the runtime of a system.c*[\(RS\\_-](#page-163-2)*

<span id="page-39-3"></span>**[TPS\_TIMEX\_00111]**{DRAFT} **Semantics of [TimingDescriptionEventChain](#page-39-1)[.](#page-40-0) [stimulus](#page-40-0)** dA [stimulus](#page-40-0) represents the starting point (or initial [TimingDescrip-](#page-252-0)

<span id="page-39-4"></span>**[TPS\_TIMEX\_00114]**{DRAFT} **Semantics of [TimingDescriptionEventChain](#page-39-1)[.](#page-40-1) [response](#page-40-1)** dA [response](#page-40-1) represents the end point (or final [TimingDescription-](#page-252-0)

*Note* An event chain describes the causal order for a set of functionally dependent timing events. Each event

<span id="page-39-1"></span>5

40 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically decomposed into an arbitrary number of sub-chains, so called *event chain*

*[TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00004,](#page-163-3) [RS\\_TIMEX\\_00005,](#page-164-1) [RS\\_TIMEX\\_00009\)](#page-164-2)*

+stimulus

0..1

0..1

TimingDescriptionEventChain + isPipeliningPermitted: Boolean [0..1]

<span id="page-39-0"></span>**3.3.1 TimingDescriptionEventChain**

+segment 0..\*

as a formalized definition of the scope for [TimingConstraint](#page-252-1)s.

[tionEvent](#page-252-0)) of a [TimingDescriptionEventChain](#page-39-1)c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingDescription](#page-252-2)*

[Event](#page-252-0)) of a [TimingDescriptionEventChain](#page-39-1)c*()*

*Attribute Type Mult. Kind Note*

*Class* **TimingDescriptionEventChain**

*segments*.

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

Platform

shall use pipelined execution or not i.e. "permitted pipelining property" If TRUE, then the scheduled entities must implement pipelining. If FALSE or undefined, no

4

<span id="page-40-1"></span>response [TimingDescriptionEvent](#page-252-0) 0..1 ref The response event representing the point in time where

<span id="page-40-0"></span>stimulus [TimingDescriptionEvent](#page-252-0) 0..1 ref The stimulus event representing the point in time where

**Table 3.13: TimingDescriptionEventChain**

Depending on the value of the [category](#page-230-1)s of the [TimingDescriptionEventChain](#page-39-1),

<span id="page-40-5"></span>**[TPS\_TIMEX\_00110]**{DRAFT} **Standardized [category](#page-230-1)s of [TimingDescription-](#page-39-1)[EventChain](#page-39-1)** dAUTOSAR standardizes the following [category](#page-230-1)s of [TimingDe-](#page-39-1)

<span id="page-40-2"></span>• [STANDARD](#page-40-2): No specific semantics are imposed on the [TimingDescription-](#page-39-1)

<span id="page-40-3"></span>• [LET\\_INTERVAL](#page-40-3): The [TimingDescriptionEventChain](#page-39-1) represents an LET in-

<span id="page-40-4"></span>• [SL\\_LET\\_INTERVAL](#page-40-4): The [TimingDescriptionEventChain](#page-39-1) represents a SL-

<span id="page-40-7"></span>**[constr\_4515] Orthogonality of [stimulus](#page-40-0) and [response](#page-40-1) in a [TimingDescrip](#page-39-1)[tionEventChain](#page-39-1)** dThe reference [TimingDescriptionEventChain](#page-39-1).[stimulus](#page-40-0) and the reference [TimingDescriptionEventChain](#page-39-1).[response](#page-40-1) shall not reference

<span id="page-40-9"></span>**[constr\_6906]**{DRAFT} **Conformity of [stimulus](#page-40-0) and [response](#page-40-1) in a [TimingDescriptionEventChain](#page-39-1)** dThe [TimingDescriptionEvent](#page-252-0)s referenced in the roles [stimulus](#page-40-0) and [response](#page-40-1) shall be of the same sub-class (of [TimingDescriptionEvent](#page-252-0)) **[at the imposition time associated with](#page-162-5)**

41 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[Boolean](#page-205-1) 0..1 attr States whether the scheduled entities in an LET interval

pipelining applies. **Tags:** atp.Status=draft

of sub-chains.

the event chain is terminated. **Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

the event chain is activated. **Tags:** xml.sequenceOffset=10

\* ref A composed event chain consists of an arbitrary number

*Class* **TimingDescriptionEventChain**

<span id="page-40-6"></span>segment [TimingDescriptionEvent](#page-39-1) [Chain](#page-39-1)

it may be used in different use-cases.

[scriptionEventChain](#page-39-1) and their semantics:

[EventChain](#page-39-1). It indicates the standard behavior.

the same [TimingDescriptionEvent](#page-252-0).[shortName](#page-237-1).c*()*

**[the concrete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

• undefined: as per [STANDARD](#page-40-2)

terval

c*()*

LET interval

<span id="page-40-8"></span>isPipelining Permitted

Platform

<span id="page-41-2"></span>**[constr\_4560] Restriction of [TimingDescriptionEventChain](#page-39-1).[category](#page-230-1)** dAny [TimingDescriptionEventChain](#page-39-1).[category](#page-230-1) not in the list in [\[TPS\\_TIMEX\\_00110\]](#page-40-5)

<span id="page-41-4"></span>**[constr\_6895] Existence of [TimingDescriptionEventChain](#page-39-1).[response](#page-40-1)** dFor each [TimingDescriptionEventChain](#page-39-1), the reference in the role [response](#page-40-1) shall exist **[at the imposition time associated with the concrete](#page-162-5)**

<span id="page-41-5"></span>**[constr\_6896] Existence of [TimingDescriptionEventChain](#page-39-1).[stimulus](#page-40-0)** dFor each [TimingDescriptionEventChain](#page-39-1), the reference in the role [stimu](#page-40-0)[lus](#page-40-0) shall exist **[at the imposition time associated with the concrete](#page-162-5)**

<span id="page-41-6"></span>**[constr\_6897] Existence of [TimingDescriptionEventChain](#page-39-1).[segment](#page-40-6)** dFor each [TimingDescriptionEventChain](#page-39-1), the reference in the role [segment](#page-40-6) shall exist at least once **[at the imposition time associated with the concrete](#page-162-5)**

Figure [3.15](#page-41-1) shows an event chain "End-to-End Timing" describing the causal dependency between "Sensor" and "Actuator". The sequence of event chain segments shows

> Application SW-C **SW-C 1**

> Application SW-C

RTE

Intra-ECU Communication

Sensor Actuator SW-C **Actuator**

Actuator SW-C

RTE

Intra-ECU Communication

ECU Abstraction SW-C **Actuator**

**Actuator**

I/O

BSW

the details of "End-to-End Timing" according to the AUTOSAR timing views.

Inter-ECU Communication

ECU #1 ECU #2

BSW

RTE

End-to-End Timing

**Figure 3.15: Example of an end-to-end event chain between sensor sampling and actua-**

<span id="page-41-3"></span>**[constr\_4516] Specifying event chain [segment](#page-40-6)s** dIf a [TimingDescription-](#page-39-1)[EventChain](#page-39-1) consists of further event chain [segment](#page-40-6)s then at least one sequence of

42 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

shall be ignored.c*()*

ECU Abstraction SW-C **Sensor**

BSW

Event Chain

<span id="page-41-0"></span>**3.3.1.1 Segments**

Event Chain Segments

<span id="page-41-1"></span>BSW Basic Software RTE Runtime Environment SW-C Software Component

RTE

Intra-ECU Communication

**Sensor**

**tor access**

**[subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

**[subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

**[subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

Sensor Actuator SW-C **Sensor**

I/O CAN

Sensor

RTE

BSW

SW-C

Platform

event chain [segment](#page-40-6)s shall exist from the event chain's [stimulus](#page-40-0) to the [response](#page-40-1).c

<span id="page-42-2"></span>**[constr\_4517] Referencing no further event chain [segment](#page-40-6)s** dIf a [TimingDe](#page-39-1)[scriptionEventChain](#page-39-1) is not subdivided in further event chain [segment](#page-40-6)s, then the reference playing the role of [segment](#page-40-6) shall reference this [TimingDescription-](#page-39-1)[EventChain](#page-39-1). In other words, an event chain without any event chain [segment](#page-40-6)s shall

<span id="page-42-3"></span>**[constr\_4518] Specifying [stimulus](#page-40-0) event and [response](#page-40-1) event of first and last event chain segment** dThe [stimulus](#page-40-0) event of the first event chain segment and the [response](#page-40-1) event of the last event chain segment shall reference the [stimulus](#page-40-0) and [response](#page-40-1) of the parent event chain the event chain segments directly belong to.c*()*

The following subsections describe how to structure event chains for systems. Depending on the pre-conditions two different approaches can be distinguished: top-down

The decomposition respectively composition of event chains can be performed according to the software component hierarchy, but does not necessarily have to follow this hierarchy. The primary purpose is to increase respectively decrease granularity of the

Note that event chains are used in all AUTOSAR timing views and any composition and decomposition of event chains can be done across various AUTOSAR timing views.

In a first step the time critical path in the system is identified. This means that a causal relationship between a stimulus event and response event is described by an event chain. For this event chain a timing constraint is specified describing the time budget. The second step is to decompose this event chain into event chain segments which

Since event chain segments are event chains as well, these event chain segments can

Figure [3.16](#page-44-2) shows a time critical path between the event "requesting the brake pedal position" (*Stimulus*) and the event "making available the determined vehicle speed" (*Response*). This event chain (*EC*) is subject to a timing constraint, namely a [Laten](#page-94-1)[cyTimingConstraint](#page-94-1), and is budgeted accordingly. For example, the time budget

In subsequent steps of the development and with deeper knowledge about the system's dynamics, this event chain and its time budget can be split across the system's components. This results in the event chain segments *EC1*, *EC2* and *EC3* and their

43 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

implies that the given time budget gets split — decomposed —, too.

for the event chain *EC* is constrained by a maximum latency of 2 ms.

*()*

reference itself.c*()*

<span id="page-42-0"></span>**3.3.1.2 Approach**

timing descriptions.

<span id="page-42-1"></span>**3.3.1.2.1 Decomposition**

be subject to further decomposition.

(decomposition) and bottom-up (composition).

Platform

appropriate time budgets. The sum of these time budgets shall not exceed the given

In the first step the system is build up based on available software components including timing descriptions. In the second step available event chains are connected with each other. This results in a sequence of event chains where the response event of one event chain plays the role of the stimulus event of the subsequent event chain. In the third step, a high-level event chain is specified based on a sequence of available event chains which play the role of event chain *segments*. For this high-level event chain a time budget shall be specified. Finally, the aggregated time budget needs to be assessed if acceptable which means that the aggregated time budget shall be equal or

Figure [3.16](#page-44-2) shows the connected event chains EC1, EC2 and EC3. For each event chain a time budget, using a [LatencyTimingConstraint](#page-94-1), is specified: The time budget of event chain *EC1* is 0.5 ms, of event chain *EC2* is 0.6 ms and of event chain *EC3* is 0.7 ms. The high-level event chain *EC* is a composition of the event chains *EC1*, *EC2* and *EC3*. The stimulus event of the high-level event chain is the event "requesting the brake pedal position" (*Stimulus*) and the response event of the high-level event chain is the event "making available the determined vehicle speed" (*Response*). Eventually, a time budget is assigned to the high-level event chain using a [Latency-](#page-94-1)[TimingConstraint](#page-94-1), for example 2 ms. This value is consistent with the aggregated

time budget of the event chain segments (0.5 ms + 0.6 ms + 0.7 ms = 1.8 ms).

44 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

less than the time budget of the high-level event chain.

time budget of 2 ms.

<span id="page-43-0"></span>**3.3.1.2.2 Composition**

Platform

Brake Forces

Motion Brake Controller

Deceleration

Arbiter

Acceleration

Deceleration

EV EC1 EV EC2 EV

<span id="page-44-2"></span>**Figure 3.16: Example of a composed and decomposed event chain**

A sequence or hierarchy of event chains can form complex structures. However, if one of the aforementioned approaches is correctly followed then there is only a handful of patterns applicable. These patterns are introduced in the following with a simple

The most frequently used pattern is the sequence of events. Such a sequence de-

45 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

scribes a succession of causally related events without an alternative path.

EC3

Brake Pedal

Pedal Pressed

Pedal Position

Vehicle Speed Determination

Vehicle Speed

Vehicle Speed

Cruise Control

Disable

Stimulus

Acceleration

Cruising Speed

Wheel Speeds

EV

Virtual Function Bus

Observable Location of Event

Segment Relationship between Event Chains

EC

EV Event

Response

Legend:

EC Event Chain

<span id="page-44-0"></span>**3.3.1.3 Patterns**

<span id="page-44-1"></span>**3.3.1.3.1 Sequence**

example.

Platform

AUTOSAR CP R23-11

Engine

Brake Forces

Motion Brake Controller

Deceleration

Arbiter

Acceleration

Deceleration

EV EC1 EV EC2 EV

**Figure 3.17: Example of the "Sequence" pattern**

An example for this pattern is depicted in Figure [3.17.](#page-45-1) The event chains *EC1* through *EC3* define a causal relationship of events observed at a port of the SWC called *Brake*

The "Fork" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [3.18,](#page-46-2) which shows a path that forks because the SWC *Brake Controller* calculates the brake force value for each wheel (*EC5* through

46 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

EC3

<span id="page-45-1"></span>Observable Location of Event

Brake Pedal

Pedal Pressed

Pedal Position

EV

EV Event

Response

Legend:

EC Event Chain

<span id="page-45-0"></span>**3.3.1.3.2 Fork**

*EC8*).

Virtual Function Bus

Vehicle Speed Determination

Vehicle Speed

Vehicle Speed

Cruise Control

Disable

Acceleration

Stimulus

*Pedal* and a port of the SWC called *Vehicle Speed Determination*.

common stimulus event and different response events.

Cruising Speed

Wheel Speeds

Platform

AUTOSAR CP R23-11

Engine

Wheel Speed Rear Right

EV

Wheel Speed Front Left

EV

Brake Actuator Rear Left Engine

EC12

Fork Join

Wheel Speed Rear Left

EV

Brake Actuator Rear Right

EV

<span id="page-46-2"></span>**Figure 3.18: Example of the "Fork" and "Join" pattern**

The "Join" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [3.18](#page-46-2) which shows a path that joins because the SWC *Vehicle Speed Determination* aggregates the wheel speed values from individual

The "Alternative" pattern describes the constellation where more than one path between a stimulus and response event exists. This implies that at least one "Fork" is

The pattern is illustrated in Figure [3.19](#page-47-1) which shows that an event observed at a required port of the SWC *Motion Arbiter* leads to an occurrence of an event either at the port called *Deceleration* of the SWC *Brake Controller*, or at the port called *Acceleration* of the SW-C *Engine*. These alternative causal relationships are described by the event chains *EC2* and *EC4* in this figure. In either case, the deceleration or acceleration of the vehicle leads to the occurrence of an event at the provided port called *Vehicle Speed* of the SW-C *Vehicle Speed Determination* reporting the vehicle's speed. These alternative causal relationships are described by the event chains *EC3* and *EC5* which both reference the same response event. To fulfill the overall event chain, only one of

47 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Brake Actuator Front Left

EV

Brake Actuator Front Right

EV

Motion Brake Controller

Deceleration

EV

Brake Forces

EC5 EC6 EC7 EC8

EV

common response event and different stimulus events.

Arbiter

Acceleration

EC2

Deceleration

Brake Pedal

Cruise Control Vehicle Speed

Disable

Acceleration

Virtual Function Bus

<span id="page-46-0"></span>**3.3.1.3.3 Join**

Segment Relationship between Event Chains Observable Location of Event

wheels (*EC13* through *EC16*).

followed by at least one "Join".

the alternative paths shall have been occurred.

<span id="page-46-1"></span>**3.3.1.3.4 Alternative**

EV Event EC Event Chain

Legend:

EV

Stimulus

Cruising Speed

Pedal Pressed

EC1 EV

EV EC3 EV EC4

Pedal Position

Platform

Vehicle Speed

Response EV

Vehicle Speed Determination Wheel Speeds

AUTOSAR CP R23-11

Wheel Speed Front Right

EV

EC13 EC14 EC15 EC16

Engine

Acceleration

EC2 EV

Alternative #1

Alternative #2

<span id="page-47-1"></span>**Figure 3.19: Example of the "Alternative" pattern**

The "Cycle" pattern describes the constellation where a path from the response event

The pattern is illustrated in Figure [3.20](#page-48-1) which shows three event chains *EC8*, *EC12* and *EC17* forming a cycle. The stimulus event of event chain *EC8* is the response event of event chain *EC17*; and the response event of event chain *EC12* is the stimulus event of event chain *EC17*. Event chain *EC8* and *EC12* reference the same event in different roles, namely response event from event chain *EC8* perspective and stimulus event

Note that an event chain referencing the same event for its stimulus and its response is forbidden according to the constraint [\[constr\\_4515\]](#page-40-7). As a consequence a cycle con-

48 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

of an event chain leads to the stimulus of this event chain.

Brake Controller

Brake Forces

EC4 EV EC5

Motion Arbiter

Acceleration

Deceleration

Deceleration

EV EC1 EV

Virtual Function Bus

Observable Location of Event

from the event chain *EC12* perspective.

sists of at least two event chains.

Brake Pedal

Pedal Pressed

Pedal Position

Stimulus

EV Event

<span id="page-47-0"></span>**3.3.1.3.5 Cycle**

Legend:

EC Event Chain

Cruise Control

Disable

Acceleration

Cruising Speed

Vehicle Speed

Platform

Vehicle Speed

AUTOSAR CP R23-11

Vehicle Speed Determination

Wheel Speeds

EC3

Response

EV

Wheel Speed Rear Right

EV

Wheel Speed Front Left

EV

EV

Response

Brake Actuator Rear Left

EC17

Response Stimulus

Engine

EC9 EC10 EC11 EC12

Wheel Speed Rear Left

EV

Brake Actuator Rear Right

EV

<span id="page-48-1"></span>**Figure 3.20: Example of the "Cycle" pattern**

<span id="page-48-3"></span>**[TPS\_TIMEX\_00001] Purpose of [TimingDescriptionEvent](#page-252-0)** dThe element [Tim](#page-252-0)[ingDescriptionEvent](#page-252-0) and its specializations are used to describe the occurrences of an event which are observed at a specific location in a system during runtime re-

For example, this can be the start of a [RunnableEntity](#page-239-0) or storing a frame in the

An overview of the different event types is given in Figure [3.21.](#page-48-2) These are described

TimingDescription TimingDescriptionEvent

TDEventVfb TDEventCom TDEventBswInternalBehavior TDEventBsw

<span id="page-48-2"></span>**Figure 3.21: Overview of the different types of timing events**

Depending on the value of the [category](#page-230-1) of the [TimingDescriptionEvent](#page-252-0), it may

49 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Brake Actuator Front Left

EV

Brake Actuator Front Right

EV

Motion Brake Controller

Deceleration

EV

Stimulus

Brake Forces

EC5 EC6 EC7 EC8

EV

spectively the operation of the system.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

+occurrenceExpression

TDEventSLLET TDEventSwc TDEventComplex

hardware buffer of a communication controller.

0..1

in more detail in the following sub-sections.

TDEventOccurrenceExpression

be used in different use-cases.

Arbiter

Acceleration

EC2

Deceleration

Brake Pedal

Cruise Control Vehicle Speed

Disable

Acceleration

Virtual Function Bus

Segment Relationship between Event Chains Observable Location of Event

<span id="page-48-0"></span>**3.3.2 TimingDescriptionEvent**

EV Event EC Event Chain

Legend:

EV

Stimulus

Cruising Speed

Pedal Pressed

EC1 EV

EV EC3 EV EC4

Pedal Position

Platform

Vehicle Speed

Response EV

AUTOSAR CP R23-11

Vehicle Speed Determination Wheel Speeds

> EC13 EC14 EC15 EC16

Wheel Speed Front Right

<span id="page-49-6"></span>**[TPS\_TIMEX\_00056] Standardized [category](#page-230-1)s of [TimingDescriptionEvent](#page-252-0) in Classic Platform** dAUTOSAR standardizes the following [category](#page-230-1)s of [TimingDe-](#page-252-0)

<span id="page-49-1"></span>• [STANDARD](#page-49-1): No specific semantics are imposed on the [TimingDescription-](#page-252-0)

<span id="page-49-2"></span>• [LET\\_RELEASE](#page-49-2): The [TimingDescriptionEvent](#page-252-0) represents the release/start

<span id="page-49-3"></span>• [LET\\_TERMINATE](#page-49-3): The [TimingDescriptionEvent](#page-252-0) represents the termina-

<span id="page-49-4"></span>• [SL\\_LET\\_RELEASE](#page-49-4): The [TimingDescriptionEvent](#page-252-0) represents the release/s-

<span id="page-49-5"></span>• [SL\\_LET\\_TERMINATE](#page-49-5): The [TimingDescriptionEvent](#page-252-0) represents the termi-

• DISPATCH\_ENTRY\_POINT: The [TimingDescriptionEvent](#page-252-0) marks the *dispatcher entry point* of a timing description event chain describing a dispatcher

• DISPATCH\_EXIT\_POINT: The [TimingDescriptionEvent](#page-252-0) marks the *dispatcher exit point* of a timing description event chain describing a dispatcher

<span id="page-49-7"></span>**[constr\_4559] Restriction of [TimingDescriptionEvent](#page-252-0).[category](#page-230-1)** dAny [Tim](#page-252-0)[ingDescriptionEvent](#page-252-0).[category](#page-230-1) not in the list in [\[TPS\\_TIMEX\\_00056\]](#page-49-6) shall be

Also note that information regarding the occurrence of a [TimingDescriptionEvent](#page-252-0)

<span id="page-49-8"></span>**[TPS\_TIMEX\_00016] Purpose of [TDEventVfb](#page-50-1)** dThe element [TDEventVfb](#page-50-1) and its specializations are used to describe the occurrences of an event which are observed

50 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

at a specific location in the VFB view.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

Events related to the VFB can be used during the specification of:

[scriptionEvent](#page-252-0) and their semantics:

• undefined: as per [STANDARD](#page-49-1)

tion/end point of an LET interval

tart point of an SL-LET interval

nation/end point of an SL-LET interval

associated with a software cluster

associated with a software cluster

is described separately in [3.4.2.2.](#page-99-0)

<span id="page-49-0"></span>**3.3.2.1 TDEventVfb**

• [VfbTiming](#page-23-0) [3.1.1](#page-21-0)

• [SwcTiming](#page-24-0) [3.1.2](#page-23-1)

• [SystemTiming](#page-25-1) [3.1.3](#page-24-1)

c*()*

ignored.c*()*

point of an LET interval

[Event](#page-252-0). It indicates the standard behavior.

Platform

TimingDescriptionEvent TDEventVfb

TDEventVfbPort + isExternal: Boolean [0..1] TDEventVfbReference AtpBlueprintable

> +exitModeDeclaration 0..1

+operation 0..1 +trigger 0..1

TDEventVariableDataPrototype TDEventOperation TDEventModeDeclaration TDEventTrigger

AtpPrototype

0..1

**Figure 3.22: VFB events**

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingDescription](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

**Table 3.14: TDEventVfb**

<span id="page-50-2"></span>**[TPS\_TIMEX\_00043] Purpose of [TDEventVfbReference](#page-51-2)** dThe element [TDE](#page-51-2)[ventVfbReference](#page-51-2) is used to reference timing description events already specified

51 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

+modeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events at Virtual Functional Bus (VFB) level.

AtpStructureElement Identifiable

ClientServerOperation + diagArgIntegrity: Boolean [0..1]

+referencedTDEventVfb

0..1

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1]

• [EcuTiming](#page-29-1) [3.1.5](#page-28-0)

AutosarDataPrototype VariableDataPrototype

*Class TDEventVfb* (abstract)

component [SwComponent](#page-244-1)

<span id="page-50-3"></span>[Prototype](#page-244-1)

<span id="page-50-0"></span>**3.3.2.1.1 TDEventVfbReference**

<span id="page-50-1"></span>Events::TDEventVfb

*Subclasses [TDEventVfbPort](#page-51-1)*, [TDEventVfbReference](#page-51-2) *Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

*Attribute Type Mult. Kind Note*

+dataElement 0..1

Platform

AUTOSAR CP R23-11

AtpStructureElement Identifiable

Trigger + swImplPolicy: SwImplPolicyEnum [0..1]

AtpPrototype PortPrototype

+port 0..1

AtpStructureElement Identifiable

+entryModeDeclaration 0..1

ModeDeclaration + value: PositiveInteger [0..1]

0..1 iref The context for the scope of this timing event.

[CompositionInstanceRef](#page-218-0)

**InstanceRef implemented by:** [ComponentIn](#page-218-0)

in other timing views. In other words, it enables one to re-use existing timing models.c

*Note* This is used to reference timing description events related to the Virtual Functional Bus (VFB) view which

<span id="page-51-3"></span>[TDEventVfb](#page-50-1) 0..1 ref The referenced timing description event.

**Table 3.15: TDEventVfbReference**

<span id="page-51-9"></span>**[constr\_6886] Existence of [TDEventVfbReference](#page-51-2).[referencedTDEventVfb](#page-51-3)** dFor each [TDEventVfbReference](#page-51-2), the reference to [TDEventVfb](#page-50-1) in the role [refer](#page-51-3)[encedTDEventVfb](#page-51-3) shall exist **[at the time when the VFB Timing Descrip-](#page-162-0)**

<span id="page-51-7"></span>**[TPS\_TIMEX\_00042] Purpose of [TDEventVfbPort](#page-51-1)** dThe element [TDEventVfb-](#page-51-1)[Port](#page-51-1) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the VFB view.c*[\(RS\\_TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_-](#page-164-3)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe specific timing event types at Virtual Functional Bus (VFB)

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventVfb](#page-50-1)*, *[TimingDescription](#page-252-2)*, *[Timing](#page-252-0)*

<span id="page-51-4"></span>isExternal [Boolean](#page-205-1) 0..1 attr This attribute is used to refer to external events that are

**Table 3.16: TDEventVfbPort**

<span id="page-51-8"></span>**[constr\_6885] Existence of [TDEventVfbPort](#page-51-1).[isExternal](#page-51-4)** dFor each [TDE](#page-51-1)[ventVfbPort](#page-51-1), the attribute [isExternal](#page-51-4) shall exist **[at the time when the VFB](#page-162-0)**

52 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[PortPrototypeBlueprint](#page-236-1) 0..1 ref port on which the TimingEvent shall apply (in the context

of an AUTOSAR blueprint)

related to hardware I/O, like physical sensors and actuators, at Virtual Functional Bus (VFB) level.

*Subclasses* [TDEventModeDeclaration,](#page-56-0) [TDEventOperation,](#page-54-0) [TDEventTrigger,](#page-57-0) [TDEventVariableDataPrototype](#page-52-1)

<span id="page-51-6"></span>port [PortPrototype](#page-235-0) 0..1 ref port on which the TimingEvent shall apply

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventVfb](#page-50-1)*, *[TimingDescription](#page-252-2)*, *[Timing](#page-252-0)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*[\(RS\\_TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00019\)](#page-164-3)*

<span id="page-51-2"></span>Events::TDEventVfb

*[DescriptionEvent](#page-252-0) Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

are specified in other timing views.

*Attribute Type Mult. Kind Note*

*Class* **TDEventVfbReference**

**[tion is complete](#page-162-0)**.c*()*

<span id="page-51-0"></span>**3.3.2.1.2 TDEventVfbPort**

*Class TDEventVfbPort* (abstract)

level.

<span id="page-51-1"></span>Events::TDEventVfb

*[DescriptionEvent](#page-252-0)*

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

**[Timing Description is complete](#page-162-0)**.c*()*

*Attribute Type Mult. Kind Note*

referenced TDEventVfb

*[00019\)](#page-164-3)*

<span id="page-51-5"></span>portPrototype Blueprint

Platform

In order to support the description of timing events for hardware I/O already at VFBlevel (e.g. in order to refer to the point in time where data is generated by a physical sensor) without having the need to specify the concrete sensor hardware, it is neces-

If for a timing event of type [TDEventVfbPort](#page-51-1) the attribute is set to "TRUE", then the timing event refers to the point in time where the data is generated/processed by the

If the attribute is set to "FALSE", then the timing event refers to the point in time where

<span id="page-52-2"></span>**[TPS\_TIMEX\_00017] [TDEventVariableDataPrototype](#page-52-1) specifies events observable at sender/receiver ports** dThe element [TDEventVariableDataProto](#page-52-1)[type](#page-52-1) is used to specify events, namely the receipt and sending of variable data prototypes, observable at required and provided sender/receiver ports.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

> +port 0..1

<span id="page-52-1"></span>**Figure 3.23: Variable Data Prototype**

5

53 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to sender-receiver communication at VFB level. *Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventVfb](#page-50-1)*, *[TDEventVfbPort](#page-51-1)*, *[Timing](#page-252-2)*

the data enters or leaves the respective port of the component at VFB-level.

sary to specify the attribute [isExternal](#page-51-4).

<span id="page-52-0"></span>**3.3.2.1.2.1 TDEventVariableDataPrototype**

TDEventVariableDataPrototype + tdEventVariableDataPrototypeType: TDEventVariableDataPrototypeTypeEnum [0..1]

TDEventVfbPort + isExternal: Boolean [0..1]

> AutosarDataPrototype VariableDataPrototype

+dataElement 0..1

*Class* **TDEventVariableDataPrototype**

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

Events::TDEventVfb

*[Description](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

TimingDescriptionEvent TDEventVfb

corresponding hardware I/O.

Platform

AUTOSAR CP R23-11

«enumeration» TDEventVariableDataPrototypeTypeEnum

 variableDataPrototypeSent variableDataPrototypeReceived

AtpBlueprintable AtpPrototype PortPrototype

4

**Table 3.17: TDEventVariableDataPrototype**

<span id="page-53-6"></span>**[constr\_6887] Existence of [TDEventVariableDataPrototype](#page-52-1).[tdEventVari](#page-53-2)[ableDataPrototypeType](#page-53-2)** dFor each [TDEventVariableDataPrototype](#page-52-1), the attribute [tdEventVariableDataPrototypeType](#page-53-2) shall exist **[at the time when](#page-162-0)**

<span id="page-53-7"></span>**[constr\_6888] Existence of [TDEventVariableDataPrototype](#page-52-1).[dataElement](#page-53-3)** dFor each [TDEventVariableDataPrototype](#page-52-1), the reference to [VariableDat](#page-255-0)[aPrototype](#page-255-0) in the role [dataElement](#page-53-3) shall exist **[at the time when the VFB](#page-162-0)**

<span id="page-53-4"></span>available in the related communication buffer (of the RTE) for the receiving SWC.

**Table 3.18: TDEventVariableDataPrototypeTypeEnum**

<span id="page-53-5"></span>**[TPS\_TIMEX\_00018] [TDEventOperation](#page-54-0) specifies events observable at client/server ports.** dThe element [TDEventOperation](#page-54-0) is used to specify events, namely the invocation of operations and their completion, observable at required and provided

54 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventVariableDataPrototype

*Aggregated by* [TDEventVariableDataPrototype.](#page-52-1)[tdEventVariableDataPrototypeType](#page-53-2)

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

0..1 attr The specific type of this timing event.

A point in time where the referenced variable data prototype has been successfully transmitted and is

A point in time where the referenced variable data prototype has been successfully sent out by the sending SWC, so that it is available in the related communication buffer (of the RTE) for transmission.

dataElement [VariableDataPrototype](#page-255-0) 0..1 ref The referenced VariableDataPrototype

*Class* **TDEventVariableDataPrototype**

<span id="page-53-3"></span>[TDEventVariableData](#page-53-1) [PrototypeTypeEnum](#page-53-1)

**[Timing Description is complete](#page-162-0)**.c*()*

*Literal Description*

<span id="page-53-0"></span>**3.3.2.1.2.2 TDEventOperation**

client/server ports.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

variableData PrototypeReceived

variableData PrototypeSent

*Enumeration* **TDEventVariableDataPrototypeTypeEnum**

<span id="page-53-1"></span>Events::TDEventVfb

<span id="page-53-2"></span>tdEventVariable DataPrototype Type

*Attribute Type Mult. Kind Note*

**[the VFB Timing Description is complete](#page-162-0)**.c*()*

Platform

TimingDescriptionEvent TDEventVfb

TDEventOperation + tdEventOperationType: TDEventOperationTypeEnum [0..1]

TDEventVfbPort + isExternal: Boolean [0..1]

ClientServerOperation + diagArgIntegrity: Boolean [0..1]

+operation 0..1

Events::TDEventVfb

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

<span id="page-54-1"></span>[Enum](#page-55-1)

*[Description](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

<span id="page-54-2"></span>operation [ClientServerOperation](#page-217-0) 0..1 ref The referenced operation.

*Attribute Type Mult. Kind Note*

[TDEventOperationType](#page-55-1)

*Class* **TDEventOperation**

tdEvent OperationType

**[plete](#page-162-0)**.c*()*

AtpStructureElement

Identifiable

Platform

AUTOSAR CP R23-11

«enumeration» TDEventOperationTypeEnum

 operationCalled operationCallReceived operationCallResponseSent operationCallResponseReceived

AtpBlueprintable AtpPrototype PortPrototype

+port

<span id="page-54-0"></span>**Figure 3.24: Operation**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to client-server communication at VFB level.

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventVfb](#page-50-1)*, *[TDEventVfbPort](#page-51-1)*, *[Timing](#page-252-2)*

**Table 3.19: TDEventOperation**

<span id="page-54-3"></span>**[constr\_6889] Existence of [TDEventOperation](#page-54-0).[tdEventOperationType](#page-54-1)** dFor each [TDEventOperation](#page-54-0), the attribute [tdEventOperationType](#page-54-1) shall exist **[at](#page-162-0)**

<span id="page-54-4"></span>**[constr\_6890] Existence of [TDEventOperation](#page-54-0).[operation](#page-54-2)** dFor each [TDE](#page-54-0)[ventOperation](#page-54-0), the reference to [ClientServerOperation](#page-217-0) in the role [opera](#page-54-2)[tion](#page-54-2) shall exist **[at the time when the VFB Timing Description is com-](#page-162-0)**

55 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**[the time when the VFB Timing Description is complete](#page-162-0)**.c*()*

0..1 attr The specific type of this timing event.

0..1

*Enumeration* **TDEventOperationTypeEnum**

*Literal Description*

operationCall Received

operationCall ResponseReceived

operationCall ResponseSent <span id="page-55-1"></span>Events::TDEventVfb

*Aggregated by* [TDEventOperation.](#page-54-0)[tdEventOperationType](#page-54-1)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

A point in time where the call of the referenced operation is received by the server SWC.

**Table 3.20: TDEventOperationTypeEnum**

<span id="page-55-2"></span>**[TPS\_TIMEX\_00019] [TDEventModeDeclaration](#page-56-0) specifies events observable at mode ports.** dThe element [TDEventModeDeclaration](#page-56-0) is used to specify events, namely initiation and propagation of mode changes, observable at required and pro-

> TimingDescriptionEvent TDEventVfb

TDEventModeDeclaration + tdEventModeDeclarationType: TDEventModeDeclarationTypeEnum [0..1]

**Figure 3.25: Mode Declaration**

56 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

TDEventVfbPort + isExternal: Boolean [0..1]

AtpPrototype

ModeDeclarationGroupPrototype

+modeDeclaration 0..1

«enumeration» TDEventModeDeclarationTypeEnum modeDeclarationSwitchInitiated modeDeclarationSwitchCompleted

AtpBlueprintable AtpPrototype PortPrototype

+port

0..1

A point in time where the client SWC has received the response of the referenced operation call.

A point in time where the server SWC has terminated with the execution of the referenced operation,

*Note* This is used to describe the specific event type of a TDEventOperation.

operationCalled A point in time where the referenced operation is called by the client SWC.

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=3

and has sent out a response.

<span id="page-55-0"></span>**3.3.2.1.2.3 TDEventModeDeclaration**

vided mode ports.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

Platform

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the referenced ModeDeclaration.

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the referenced ModeDeclaration.

0..1 ref The referenced mode declaration group prototype.

0..1 attr The specific type of this timing event.

*Class* **TDEventModeDeclaration**

<span id="page-56-0"></span>Events::TDEventVfb

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

entryMode Declaration

exitMode Declaration

mode Declaration

tdEventMode DeclarationType

**[is complete](#page-162-0)**.c*()*

*Literal Description*

modeDeclaration SwitchCompleted

modeDeclaration SwitchInitiated

*[Description](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

*Attribute Type Mult. Kind Note*

[ModeDeclarationGroup](#page-232-0)

**[Timing Description is complete](#page-162-0)**.c*()*

*Enumeration* **TDEventModeDeclarationTypeEnum**

completed.

initiated.

<span id="page-56-1"></span>Events::TDEventVfb

*Aggregated by* [TDEventModeDeclaration](#page-56-0)[.tdEventModeDeclarationType](#page-56-2)

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

<span id="page-56-3"></span>[Prototype](#page-232-0)

<span id="page-56-2"></span>[TDEventMode](#page-56-1) [DeclarationTypeEnum](#page-56-1)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to mode switch communication at VFB level.

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventVfb](#page-50-1)*, *[TDEventVfbPort](#page-51-1)*, *[Timing](#page-252-2)*

[ModeDeclaration](#page-232-1) 0..1 ref Optional parameter which refines the scope of the

[ModeDeclaration](#page-232-1) 0..1 ref Optional parameter which refines the scope of the

**Table 3.21: TDEventModeDeclaration**

<span id="page-56-4"></span>**[constr\_6891] Existence of [TDEventModeDeclaration](#page-56-0).[tdEventModeDeclara](#page-56-2)[tionType](#page-56-2)** dFor each [TDEventModeDeclaration](#page-56-0), the attribute [tdEventModeDec](#page-56-2)[larationType](#page-56-2) shall exist **[at the time when the VFB Timing Description](#page-162-0)**

<span id="page-56-5"></span>**[constr\_6892] Existence of [TDEventModeDeclaration](#page-56-0).[modeDeclaration](#page-56-3)** dFor each [TDEventModeDeclaration](#page-56-0), the reference to [ModeDeclarationGroupPro](#page-232-0)[totype](#page-232-0) in the role [modeDeclaration](#page-56-3) shall exist **[at the time when the VFB](#page-162-0)**

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

**Table 3.22: TDEventModeDeclarationTypeEnum**

57 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventModeDeclaration

Platform

«enumeration» TDEventTriggerTypeEnum

 triggerReleased triggerActivated

AtpBlueprintable AtpPrototype PortPrototype

<span id="page-57-4"></span>**[TPS\_TIMEX\_00039] [TDEventTrigger](#page-57-0) specifies events observable at trigger ports** dThe element [TDEventTrigger](#page-57-0) is used to specify events, namely the activation and release of triggers, observable at required and provided trigger ports.c*[\(RS\\_-](#page-163-2)*

+port

0..1

<span id="page-57-0"></span>**Figure 3.26: Trigger**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventVfb](#page-50-1)*, *[TDEventVfbPort](#page-51-1)*, *[Timing](#page-252-2)*

<span id="page-57-3"></span>trigger [Trigger](#page-254-2) 0..1 ref The trigger which is provided (released) or required

**Table 3.23: TDEventTrigger**

<span id="page-57-5"></span>**[constr\_6893] Existence of [TDEventTrigger](#page-57-0).[tdEventTriggerType](#page-57-2)** dFor each [TDEventTrigger](#page-57-0), the attribute [tdEventTriggerType](#page-57-2) shall exist **[at the time](#page-162-0)**

58 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

0..1 attr The specific type of this timing event.

(activate) in the given context.

<span id="page-57-1"></span>**3.3.2.1.2.4 TDEventTrigger**

*Class* **TDEventTrigger**

<span id="page-57-2"></span>tdEventTrigger Type

Events::TDEventVfb

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

[Enum](#page-58-1)

[TDEventTriggerType](#page-58-1)

*[TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00018\)](#page-164-4)*

TDEventTrigger + tdEventTriggerType: TDEventTriggerTypeEnum [0..1]

TDEventVfbPort + isExternal: Boolean [0..1]

> AtpStructureElement Identifiable

*Note* This is used to describe timing events related to triggers at VFB level.

**[when the VFB Timing Description is complete](#page-162-0)**.c*()*

*[Description](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

*Attribute Type Mult. Kind Note*

Trigger

+trigger 0..1

TimingDescriptionEvent TDEventVfb

Platform

<span id="page-58-3"></span>**[constr\_6894] Existence of [TDEventTrigger](#page-57-0).[trigger](#page-57-3)** dFor each [TDEventTrig](#page-57-0)[ger](#page-57-0), the reference to [Trigger](#page-254-2) in the role [trigger](#page-57-3) shall exist **[at the time when](#page-162-0)**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

triggerActivated A point in time where the referenced trigger has been successfully released and is activating

triggerReleased A point in time where the referenced trigger has been successfully released by the emitting SW-C.

**Table 3.24: TDEventTriggerTypeEnum**

The primary purpose of blueprinting [VfbTiming](#page-23-0) is for use with a "AUTOSAR Application Interface" [\[5\]](#page-12-4). In a blueprint of an "AUTOSAR Application Interface", a [Timing-](#page-252-1)[Constraint](#page-252-1) can be applied to [TDEventVfb](#page-50-1) to annotate a high-level timing goal for an blueprinted [PortPrototype](#page-235-0). The reference [portPrototypeBlueprint](#page-51-5) refers to a [PortPrototypeBlueprint](#page-236-1) which effectively wraps a [PortPrototype](#page-235-0) used in the context of an AUTOSAR Blueprint, but, permits certain extra aspects over a

+portPrototypeBlueprint

0..1

+port 0..1

**Figure 3.27: [TDEventVfb](#page-50-1) Blueprint**

59 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

+component 0..1

> ARElement AtpBlueprint AtpStructureElement PortPrototypeBlueprint

ComponentInCompositionInstanceRef

AtpInstanceRef

AtpBlueprintable AtpPrototype

PortPrototype

**[the VFB Timing Description is complete](#page-162-0)**.c*()*

*Note* This is used to describe the specific event type of a TDEventTrigger.

<span id="page-58-2"></span>runnable entities of the receiving SW-C. **Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

[PortPrototype](#page-235-0) as explained in "Blueprinting PortPrototype" [\[3\]](#page-12-2).

<span id="page-58-1"></span>Events::TDEventVfb

*Aggregated by* [TDEventTrigger.](#page-57-0)[tdEventTriggerType](#page-57-2)

<span id="page-58-0"></span>**3.3.2.1.2.5 Blueprinting TDEventVfbPort**

TDEventVfb

TDEventVfbPort + isExternal: Boolean [0..1]

TimingDescription TimingDescriptionEvent

*Enumeration* **TDEventTriggerTypeEnum**

*Literal Description*

Platform

<span id="page-59-6"></span>**[constr\_4508] Existence of [TDEventVfbPort](#page-51-1).[portPrototypeBlueprint](#page-51-5)** dThe reference [TDEventVfbPort](#page-51-1).[portPrototypeBlueprint](#page-51-5) shall exist only if the immediate parent is [ARPackage](#page-202-2).[category](#page-230-1)==BLUEPRINT, **[at the time when the](#page-162-0)**

<span id="page-59-7"></span>**[constr\_6900]**{DRAFT} **Dual existence of [TDEventVfb](#page-50-1).[port](#page-51-6) and [TDEventVfb](#page-50-1)[.](#page-51-5) [portPrototypeBlueprint](#page-51-5)** dThe reference [TDEventVfbPort](#page-51-1).[port](#page-51-6) and [TDE](#page-51-1)[ventVfbPort](#page-51-1).[portPrototypeBlueprint](#page-51-5) shall not co-exist in a model, **[at the](#page-162-0)**

<span id="page-59-4"></span>**[TPS\_TIMEX\_00044] Purpose of [TDEventSwc](#page-59-2)** dThe element [TDEventSwc](#page-59-2) is used to specify events, namely the activation, start, termination of runnable entities, as well as variable accesses, which are observable in the Software Component view.c*[\(RS\\_-](#page-163-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events at Software Component (SW-C) level.

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingDescription](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

**Table 3.25: TDEventSwc**

<span id="page-59-3"></span>**[TPS\_TIMEX\_00020] [TDEventSwcInternalBehavior](#page-60-0) specifies observable events of runnable entities** dThe element [TDEventSwcInternalBehavior](#page-60-0) is used to specify events, namely the activation, start, termination of runnable entities, as well as variable accesses, which are observable in the Software Component view.c*[\(RS\\_-](#page-163-2)*

Events related to [SwcInternalBehavior](#page-245-0) can be used during the specification of:

60 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

0..1 iref The context for the scope of this timing event.

[CompositionInstanceRef](#page-218-0)

**InstanceRef implemented by:** [ComponentIn](#page-218-0)

**[time when the VFB Timing Description is complete](#page-162-0)**.c*()*

**[VFB Timing Description is complete](#page-162-0)**.c*()*

*[TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00019,](#page-164-3) [RS\\_TIMEX\\_00020\)](#page-164-5)*

<span id="page-59-2"></span>Events::TDEventSwcInternalBehavior

*Attribute Type Mult. Kind Note*

*Subclasses* [TDEventSwcInternalBehavior,](#page-60-0) [TDEventSwcInternalBehaviorReference](#page-62-1)

<span id="page-59-0"></span>**3.3.2.2 TDEventSwc**

*Class TDEventSwc* (abstract)

component [SwComponent](#page-244-1)

• [SwcTiming](#page-24-0) [3.1.2](#page-23-1)

• [EcuTiming](#page-29-1) [3.1.5](#page-28-0)

• [SystemTiming](#page-25-1) [3.1.3](#page-24-1)

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

<span id="page-59-1"></span>**3.3.2.2.1 TDEventSwcInternalBehavior**

*[TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00019,](#page-164-3) [RS\\_TIMEX\\_00020\)](#page-164-5)*

<span id="page-59-5"></span>[Prototype](#page-244-1)

Platform

TDEventSwcInternalBehavior + tdEventSwcInternalBehaviorType: TDEventSwcInternalBehaviorTypeEnum [0..1]

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-60-0"></span>«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +dataReceivePointByArgument

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +dataReceivePointByValue

+writtenLocalVariable

+readLocalVariable

+dataSendPoint

+dataWriteAccess

+dataReadAccess

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

ComponentInCompositionInstanceRef

AtpStructureElement ExecutableEntity RunnableEntity

**Figure 3.28: Event of type "SwcInternalBehavior"**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

<span id="page-60-1"></span>runnable [RunnableEntity](#page-239-0) 0..1 ref The scope of this timing event.

*Note* This is used to describe timing events related to the SwcInternalBehavior of an AtomicSwComponent

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventSwc](#page-59-2)*, *[TimingDescription](#page-252-2)*, *[Timing](#page-252-0)*

5

61 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

+component 0..1

+runnable 0..1

TimingDescription TimingDescriptionEvent

TDEventSwc

TDEventSwcInternalBehaviorReference

*Class* **TDEventSwcInternalBehavior**

*[DescriptionEvent](#page-252-0) Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

Type.

Events::TDEventSwcInternalBehavior

*Attribute Type Mult. Kind Note*

0..1

+referencedTDEventSwc

Platform

AUTOSAR CP R23-11

«enumeration» TDEventSwcInternalBehaviorTypeEnum

> AbstractAccessPoint AtpStructureElement Identifiable

VariableAccess

+variableAccess 0..1

 runnableEntityActivated runnableEntityStarted runnableEntityTerminated runnableEntityVariableAccess

AtpInstanceRef

4

**Table 3.26: TDEventSwcInternalBehavior**

<span id="page-61-8"></span>**[constr\_6882] Existence of [TDEventSwcInternalBehavior](#page-60-0).[tdEventSwcIn](#page-61-1)[ternalBehaviorType](#page-61-1)** dFor each [TDEventSwcInternalBehavior](#page-60-0), the attribute [tdEventSwcInternalBehaviorType](#page-61-1) shall exist **[at the time when the Swc](#page-162-4)**

<span id="page-61-9"></span>**[constr\_6883] Existence of [TDEventSwcInternalBehavior](#page-60-0).[runnable](#page-60-1)** dFor each [TDEventSwcInternalBehavior](#page-60-0), the reference to [RunnableEntity](#page-239-0) in the role [runnable](#page-60-1) shall exist **[at the time when the Swc Timing Description is](#page-162-4)**

A point in time where the associated RunnableEntity has been activated, which means that it has

A point in time where the associated RunnableEntity has entered the state "started" after its

A point in time where the associated RunnableEntity has terminated and entered the state

**Table 3.27: TDEventSwcInternalBehaviorTypeEnum**

<span id="page-61-6"></span>**[constr\_4510] Specifying references to [RunnableEntity](#page-239-0) and [VariableAccess](#page-255-1)** dA [RunnableEntity](#page-239-0) and [VariableAccess](#page-255-1) shall be referenced at the same time if and only if the value of [tdEventSwcInternalBehaviorType](#page-61-1)==[runnableEnti-](#page-61-2)

<span id="page-61-7"></span>**[constr\_4511] Validity of referencing [RunnableEntity](#page-239-0)** dA [RunnableEntity](#page-239-0) shall be referenced if and only if the value of [tdEventSwcInternalBehaviorType](#page-61-1) is

62 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventSwcInternalBehavior.

<span id="page-61-2"></span>A point in time where the associated variable is accessed.

[tyVariableAccess](#page-61-2). These two references are **not** mutual exclusive.c*()*

variableAccess [VariableAccess](#page-255-1) 0..1 ref The scope of this timing event.

0..1 attr The specific type of this timing event.

*Class* **TDEventSwcInternalBehavior**

<span id="page-61-1"></span>[TDEventSwcInternal](#page-61-0) [BehaviorTypeEnum](#page-61-0)

**[Timing Description is complete](#page-162-4)**.c*()*

*Enumeration* **TDEventSwcInternalBehaviorTypeEnum**

activation.

"suspended".

• [runnableEntityActivated](#page-61-3)

• [runnableEntityStarted](#page-61-4)

<span id="page-61-0"></span>Events::TDEventSwcInternalBehavior

*Aggregated by* [TDEventSwcInternalBehavior](#page-60-0)[.tdEventSwcInternalBehaviorType](#page-61-1)

entered the state "to be started". **Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=3

tdEventSwc Internal BehaviorType

**[complete](#page-162-4)**.c*()*

<span id="page-61-3"></span>runnableEntity Activated

<span id="page-61-4"></span>runnableEntity Started

<span id="page-61-5"></span>runnableEntity Terminated

runnableEntity VariableAccess

either:

*Literal Description*

Platform

• [runnableEntityTerminated](#page-61-5)

[runnableEntityVariableAccess](#page-61-2).c*()*

*Class* **TDEventSwcInternalBehaviorReference**

*[DescriptionEvent](#page-252-0) Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

<span id="page-62-1"></span>Events::TDEventSwcInternalBehavior

*Attribute Type Mult. Kind Note*

which are specified in other timing views.

c*()*

*[00019\)](#page-164-3)*

referenced TDEventSwc

<span id="page-62-0"></span>**3.3.2.3 TDEventCom**

tions.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

• [EcuTiming](#page-29-1) [3.1.5](#page-28-0)

• [SystemTiming](#page-25-1) [3.1.2](#page-23-1)

• [runnableEntityVariableAccess](#page-61-2)

<span id="page-62-5"></span>**[constr\_4512] Validity of referencing [VariableAccess](#page-255-1)** dA [VariableAccess](#page-255-1) shall be referenced if and only if the value of [tdEventSwcInternalBehaviorType](#page-61-1)=[=](#page-61-2)

<span id="page-62-4"></span>**[TPS\_TIMEX\_00045] Purpose of [TDEventSwcInternalBehaviorReference](#page-62-1)** dThe element [TDEventSwcInternalBehaviorReference](#page-62-1) is used to reference [TimingDescriptionEvent](#page-252-0)s already specified in other timing views. In other words, it enables one to re-use existing timing models.c*[\(RS\\_TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_-](#page-164-3)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to reference timing description events related to the Software Component (SW-C) view

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventSwc](#page-59-2)*, *[TimingDescription](#page-252-2)*, *[Timing](#page-252-0)*

<span id="page-62-2"></span>[TDEventSwc](#page-59-2) 0..1 ref The referenced timing description event.

**Table 3.28: TDEventSwcInternalBehaviorReference**

<span id="page-62-6"></span>**[constr\_6884] Existence of [TDEventSwcInternalBehaviorReference](#page-62-1).[refer](#page-62-2)[encedTDEventSwc](#page-62-2)** dFor each [TDEventSwcInternalBehaviorReference](#page-62-1), the reference to [TDEventSwc](#page-59-2) in the role [referencedTDEventSwc](#page-62-2) shall exist **[at the](#page-162-4)**

<span id="page-62-3"></span>**[TPS\_TIMEX\_00021] Purpose of [TDEventCom](#page-64-1)** dThe element [TDEventCom](#page-64-1) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the System view, in particular any event related to communica-

63 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**[time when the Swc Timing Description is complete](#page-162-4)**.c*()*

Events related to communication can be used during the specification of:

Platform

«enumeration» TDEventFrameTypeEnum frameQueuedForTransmission frameTransmittedOnBus frameReceivedByIf

Identifiable PduTriggering

0..\*

«atpVariation,atpSplitable» +pduTriggering

> +pduTriggering 0..\*

«atpVariation,atpSplitable»

**Figure 3.29: Events regarding communication**

64 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

PhysicalChannel

+physicalChannel 0..1

Pdu

TDEventCom

TDEventIPdu

TDEventIPduTypeEnum

IPdu

+iPdu 0..1

+ tdEventType:

«enumeration» TDEventIPduTypeEnum iPduSentToIf iPduReceivedByCOM

[0..1]

TimingDescription TimingDescriptionEvent

«enumeration» TDEventISignalTypeEnum iSignalSentToCOM iSignalAvailableForRTE

TDEventISignal + tdEventType: TDEventISignalTypeEnum [0..1]

FibexElement UploadableDesignElement ISignal

+iSignal 0..1

+iSignal 0..\*

+iSignalGroup 0..1

+iSignal 0..1

Identifiable

0..\*

«atpVariation,atpSplitable» +iSignalTriggering

> +physicalChannel 0..1

FibexElement UploadableDesignElement ISignalGroup

ISignalTriggering

+managedPhysicalChannel 0..\*

+iSignalTriggering 0..\*

«atpVariation,atpSplitable»

Identifiable FrameTriggering

Identifiable

+physicalChannel 0..1

CommunicationCluster FlexrayCluster

+frCluster 0..1

TDEventFrame

FibexElement Frame

+frame 0..1

+frame 0..1

+frameTriggering 0..\*

+tdPduTriggeringFilter

0..\*

«atpVariation,atpSplitable»

TDEventFrameTypeEnum

+ecuInstance 0..1

+ tdEventType:

[0..1]

Platform

AUTOSAR CP R23-11

FibexElement

TDEventFrameEthernet

TDEventFrClusterCycleStart

TDEventTTCanCycleStart

AbstractCanCluster TtcanCluster

+ttCanCluster 0..1

TDEventFrameEthernetTypeEnum

TDEventCycleStart + cycleRepetition: Integer [0..1]

+ tdEventType:

[0..1]

EcuInstance

optional, because the EcuInstance can not be defined for

events of type TDEventCycleStart.

*Class TDEventCom* (abstract)

layer.

<span id="page-64-0"></span>**3.3.2.3.1 TDEventISignal**

*Class* **TDEventISignal**

tdEventType [TDEventISignalType](#page-65-2) [Enum](#page-65-2)

<span id="page-64-2"></span>Events::TDEventCom

**[Timing Description is complete](#page-162-3)**.c*()*

**[the Ecu Timing Description is complete](#page-162-3)**.c*()*

*Attribute Type Mult. Kind Note*

*[DescriptionEvent](#page-252-0) Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

*[TIMEX\\_00001\)](#page-163-2)*

<span id="page-64-4"></span>physical Channel <span id="page-64-1"></span>Events::TDEventCom

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Subclasses [TDEventCycleStart](#page-70-2)*, [TDEventFrame,](#page-66-1) [TDEventFrameEthernet,](#page-68-0) [TDEventIPdu,](#page-65-1) [TDEventISignal](#page-64-2)

*Note* This is the abstract parent class to describe timing events related to communication including the physical

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingDescription](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

ecuInstance EcuInstance 0..1 ref The ECU context for a particular timing event. The link is

**Table 3.29: TDEventCom**

<span id="page-64-6"></span>**[TPS\_TIMEX\_00022] [TDEventISignal](#page-64-2) specifies events related to the exchange of I-Signals** dThe element [TDEventISignal](#page-64-2) is used to specify events, namely the exchange of I-Signals, observable between the RTE and the AUTOSAR Com.c*[\(RS\\_-](#page-163-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

<span id="page-64-3"></span>iSignal [ISignal](#page-226-0) 0..1 ref The scope of this timing event.

*Note* This is used to describe timing events related to the exchange of I-Signals between COM and RTE. *Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventCom](#page-64-1)*, *[TimingDescription](#page-252-2)*, *[Timing](#page-252-0)*

**Table 3.30: TDEventISignal**

<span id="page-64-9"></span>**[constr\_6915]**{DRAFT} **Affinity of [ISignal](#page-226-0) in [TDEventISignal](#page-64-2)** dThe referenced [ISignal](#page-226-0) in the role [TDEventISignal](#page-64-2).[iSignal](#page-64-3) shall exist also in the list of [iSig](#page-228-1)[nal](#page-228-1)s aggregated by [TDEventISignal](#page-64-2).[physicalChannel](#page-64-4).[iSignalTriggering](#page-235-1)

<span id="page-64-7"></span>**[constr\_6864] Existence of [TDEventISignal](#page-64-2).[tdEventType](#page-64-5)** dFor each [TDEven](#page-64-2)[tISignal](#page-64-2), the attribute [tdEventType](#page-64-5) shall exist **[at the time when the Ecu](#page-162-3)**

<span id="page-64-8"></span>**[constr\_6865] Existence of [TDEventISignal](#page-64-2).[iSignal](#page-64-3)** dFor each [TDEventISig](#page-64-2)[nal](#page-64-2), the reference to [ISignal](#page-226-0) in the role [iSignal](#page-64-3) shall exist **[at the time when](#page-162-3)**

65 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**[at the time when the Ecu Timing Description is complete](#page-162-3)**.c*()*

<span id="page-64-5"></span>[PhysicalChannel](#page-234-0) 0..1 ref The PhysicalChannel on which the ISignal is transmitted.

0..1 attr The specific type of this timing event.

Platform

<span id="page-65-7"></span>**[constr\_6866] Existence of [TDEventISignal](#page-64-2).[physicalChannel](#page-64-4)** dFor each [TDE](#page-64-2)[ventISignal](#page-64-2), the reference to [PhysicalChannel](#page-234-0) in the role [physicalChan](#page-64-4)[nel](#page-64-4) shall exist **[at the time when the Ecu Timing Description is com-](#page-162-3)**

A point in time, where the COM module makes the contained signal / signal group available for the

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

RTE and the corresponding Rx Indication callout is generated (if configured).

**Table 3.31: TDEventISignalTypeEnum**

<span id="page-65-6"></span>**[TPS\_TIMEX\_00023] [TDEventIPdu](#page-65-1) specifies events related to the exchange of I-PDUs** dThe element [TDEventIPdu](#page-65-1) is used to specify events, namely the exchange of I-PDUs, observable between the bus specific BSW modules (CAN, FlexRay, LIN)

*Note* This is used to describe timing events related to the exchange of I-PDUs between the bus specific (Flex

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventCom](#page-64-1)*, *[TimingDescription](#page-252-2)*, *[Timing](#page-252-0)*

**Table 3.32: TDEventIPdu**

<span id="page-65-8"></span>**[constr\_6917]**{DRAFT} **Affinity of [IPdu](#page-225-0) in [TDEventIPdu](#page-65-1)** dThe referenced [IPdu](#page-225-0) in the role [TDEventIPdu](#page-65-1).[iPdu](#page-65-3) shall exist also in the list of [iPdu](#page-233-1)s aggregated by [TDEventIPdu](#page-65-1).[physicalChannel](#page-65-4).[pduTriggering](#page-235-2) **[at the time when the](#page-162-3)**

66 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-65-5"></span>[PhysicalChannel](#page-234-0) 0..1 ref The PhysicalChannel on which the IPdu is transmitted.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

Ray / CAN / LIN) Interface BSW module and COM.

<span id="page-65-3"></span>iPdu [IPdu](#page-225-0) 0..1 ref The scope of this timing event.

tdEventType [TDEventIPduTypeEnum](#page-66-2) 0..1 attr The specific type of this timing event.

iSignalSentToCOM A point in time, where a transmission request call is issued by the RTE on a named COM signal / signal group and the new value is stored to the carrier COM I-PDU buffer.

**[plete](#page-162-3)**.c*()*

*Enumeration* **TDEventISignalTypeEnum**

*Aggregated by* [TDEventISignal.](#page-64-2)[tdEventType](#page-64-5)

*Literal Description*

<span id="page-65-0"></span>**3.3.2.3.2 TDEventIPdu**

*Class* **TDEventIPdu**

<span id="page-65-4"></span>physical Channel

iSignalAvailableFor

RTE

<span id="page-65-2"></span>Events::TDEventCom

and the AUTOSAR Com.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

<span id="page-65-1"></span>Events::TDEventCom

*[DescriptionEvent](#page-252-0) Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

*Attribute Type Mult. Kind Note*

**[Ecu Timing Description is complete](#page-162-3)**.c*()*

*Note* This is used to describe the specific event type of a TDEventISignal.

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

Platform

<span id="page-66-5"></span>**[constr\_6867] Existence of [TDEventIPdu](#page-65-1).[tdEventType](#page-65-5)** dFor each [TDEventIPdu](#page-65-1), the attribute [tdEventType](#page-65-5) shall exist **[at the time when the Ecu Timing De-](#page-162-3)**

<span id="page-66-6"></span>**[constr\_6868] Existence of [TDEventIPdu](#page-65-1).[iPdu](#page-65-3)** dFor each [TDEventIPdu](#page-65-1), the reference to [IPdu](#page-225-0) in the role [iPdu](#page-65-3) shall exist **[at the time when the Ecu Timing](#page-162-3)**

<span id="page-66-7"></span>**[constr\_6869] Existence of [TDEventIPdu](#page-65-1).[physicalChannel](#page-65-4)** dFor each [TDEven](#page-65-1)[tIPdu](#page-65-1), the reference to [PhysicalChannel](#page-234-0) in the role [physicalChannel](#page-65-4) shall exist

> A point in time where the received frame is processed by the corresponding (FlexRay / CAN / LIN) Interface BSW module, routed through the PDUR and the contained PDUs are pushed to the COM

**[at the time when the Ecu Timing Description is complete](#page-162-3)**.c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

iPduSentToIf A point in time where the carrier COM I-PDU is routed through the PDUR and is pushed to the bus

**Table 3.33: TDEventIPduTypeEnum**

<span id="page-66-4"></span>**[TPS\_TIMEX\_00024] [TDEventFrame](#page-66-1) specifies events related to the exchange of network frames** dThe element [TDEventFrame](#page-66-1) is used to specify events, namely the exchange of Frames, observable between the communication controller and the bus specific BSW modules (CAN, FlexRay, LIN) and observable at the physical layer.c*[\(RS\\_-](#page-163-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

<span id="page-66-3"></span>frame [Frame](#page-223-0) 0..1 ref The scope of this timing event.

*Note* This is used to describe timing events related to the exchange of frames between the communication controller and the bus specific (FlexRay / CAN / LIN) Interface BSW module. *Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventCom](#page-64-1)*, *[TimingDescription](#page-252-2)*, *[Timing](#page-252-0)*

5

67 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**[scription is complete](#page-162-3)**.c*()*

**[Description is complete](#page-162-3)**.c*()*

*Enumeration* **TDEventIPduTypeEnum**

*Aggregated by* [TDEventIPdu.](#page-65-1)[tdEventType](#page-65-5)

module.

*Literal Description*

<span id="page-66-0"></span>**3.3.2.3.3 TDEventFrame**

*Class* **TDEventFrame**

<span id="page-66-1"></span>Events::TDEventCom

*[DescriptionEvent](#page-252-0) Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

*Attribute Type Mult. Kind Note*

*[TIMEX\\_00001\)](#page-163-2)*

iPduReceivedBy

COM

<span id="page-66-2"></span>Events::TDEventCom

*Note* This is used to describe the specific event type of a TDEventIPdu.

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

specific (FlexRay / CAN / LIN) Interface BSW module.

Platform

4

**Table 3.34: TDEventFrame**

<span id="page-67-6"></span>**[constr\_6916]**{DRAFT} **Affinity of [Frame](#page-223-0) in [TDEventFrame](#page-66-1)** dThe referenced [Frame](#page-223-0) in the role [TDEventFrame](#page-66-1).[frame](#page-66-3) shall exist also in the list of [frame](#page-223-1)s aggregated by [TDEventFrame](#page-66-1).[physicalChannel](#page-67-1).[frameTriggering](#page-235-3) **[at the time](#page-162-3)**

<span id="page-67-3"></span>**[constr\_6870] Existence of [TDEventFrame](#page-66-1).[tdEventType](#page-67-2)** dFor each [TDEvent-](#page-66-1)[Frame](#page-66-1), the attribute [tdEventType](#page-67-2) shall exist **[at the time when the Ecu Tim-](#page-162-3)**

<span id="page-67-4"></span>**[constr\_6871] Existence of [TDEventFrame](#page-66-1).[frame](#page-66-3)** dFor each [TDEventFrame](#page-66-1), the reference to [Frame](#page-223-0) in the role [frame](#page-66-3) shall exist **[at the time when the Ecu](#page-162-3)**

<span id="page-67-5"></span>**[constr\_6872] Existence of [TDEventFrame](#page-66-1).[physicalChannel](#page-67-1)** dFor each [TDE](#page-66-1)[ventFrame](#page-66-1), the reference to [PhysicalChannel](#page-234-0) in the role [physicalChan](#page-67-1)[nel](#page-67-1) shall exist **[at the time when the Ecu Timing Description is com-](#page-162-3)**

A point in time where the frame containing the named signal / I-PDU is queued for transmission within

A point in time where the transmission of the frame completes successfully, and the subscriber's

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

frameReceivedByIf A point in time where the frame is pushed from the subscriber's communication controller to the

**Table 3.35: TDEventFrameTypeEnum**

68 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

corresponding (FlexRay / CAN / LIN) Interface BSW module.

communication controller receives the frame from the bus.

**[when the Ecu Timing Description is complete](#page-162-3)**.c*()*

<span id="page-67-2"></span>[PhysicalChannel](#page-234-0) 0..1 ref The PhysicalChannel on which the Frame is transmitted.

0..1 attr The specific type of this timing event.

*Class* **TDEventFrame**

tdEventType [TDEventFrameType](#page-67-0) [Enum](#page-67-0)

**[ing Description is complete](#page-162-3)**.c*()*

*Enumeration* **TDEventFrameTypeEnum**

*Aggregated by* [TDEventFrame.](#page-66-1)[tdEventType](#page-67-2)

*Literal Description*

**[Timing Description is complete](#page-162-3)**.c*()*

<span id="page-67-0"></span>Events::TDEventCom

*Note* This is used to describe the specific event type of a TDEventFrame.

the related Communication Driver. **Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

<span id="page-67-1"></span>physical Channel

**[plete](#page-162-3)**.c*()*

frameQueuedFor Transmission

frameTransmitted

OnBus

Platform

TDHeaderIdRange + maxHeaderId: Integer [0..1] + minHeaderId: Integer [0..1]

Physical Data Units (PDU) are transmitted or received

identifiers that if contained in the Ethernet frame let the

+tdHeaderIdFilter

**Figure 3.30: Events regarding Ethernet communication**

<span id="page-68-4"></span>**[TPS\_TIMEX\_00052] [TDEventFrameEthernet](#page-68-0) specifies events related to the exchange of Ethernet frames** dThe element [TDEventFrameEthernet](#page-68-0) is used to specify events, namely the exchange of Ethernet frames, observable between the Ethernet communication controller and the Ethernet specific BSW modules, as well as observ-

*Note* This is used to describe timing description events related to the exchange of Ethernet frames between an Ethernet communication controller and the BSW Ethernet interface and driver module. *Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventCom](#page-64-1)*, *[TimingDescription](#page-252-2)*, *[Timing](#page-252-0)*

tdHeaderIdFilter [TDHeaderIdRange](#page-69-1) \* aggr Specifies the header identifier or a range of header

**Table 3.36: TDEventFrameEthernet**

69 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-68-2"></span>StaticSocketConnection 0..1 ref Specifies the SocketConnection by the means of which

<span id="page-68-3"></span>[PduTriggering](#page-233-2) \* ref Specifies the PDU that if contained in the Ethernet frame

within an Ethernet Frame.

0..1 attr This is used to describe the specific event type of a TDEventFrameEthernet.

TDEventFrameEthernet occur.

let the TDEventFrameEthernet occur.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

+tdPduTriggeringFilter

+staticSocketConnection

0..\*

0..\*

0..1

PduTriggering

StaticSocketConnection + tcpConnectTimeout: TimeValue [0..1] + tcpRole: TcpRoleEnum [0..1]

<span id="page-68-1"></span>**3.3.2.3.4 TDEventComEthernet**

«enumeration» TDEventFrameEthernetTypeEnum

frameEthernetQueuedForTransmission

 frameEthernetSentOnBus frameEthernetReceivedOnBus frameEthernetReceivedByIf

TDEventFrameEthernet + tdEventType: TDEventFrameEthernetTypeEnum [0..1]

able at the physical layer.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

<span id="page-68-0"></span>Events::TDEventCom

*[DescriptionEvent](#page-252-0) Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

*Attribute Type Mult. Kind Note*

*Class* **TDEventFrameEthernet**

tdEventType [TDEventFrameEthernet](#page-69-0) [TypeEnum](#page-69-0)

staticSocket Connection

tdPduTriggering

Filter

TDEventCom

Platform

AUTOSAR CP R23-11

Identifiable

Identifiable

<span id="page-69-4"></span>**[constr\_6873] Existence of [TDEventFrameEthernet](#page-68-0).[tdEventType](#page-68-2)** dFor each [TDEventFrameEthernet](#page-68-0), the attribute [tdEventType](#page-68-2) shall exist **[at the time](#page-162-3)**

A point in time where the Ethernet frame containing the specified PDUs is queued for transmission

A point in time where the frame is pushed from the corresponding Ethernet communication controller

A point in time where the receipt of the Ethernet frame/packet completes successfully on the recipient's Ethernet communication controller. In other words, the Ethernet frame/packet has entered the recipient's Ethernet communication controller which means the last bit of the Ethernet frame/

A point in time where the transmission of the Ethernet frame/packet completes successfully on the physical Ethernet communication network. In other words, the Ethernet frame/packet has left the sender's Ethernet communication controller, which means that the last bit of the Ethernet frame/

identifier; and the maximum header identifier shall be greater than or equal the minimum header identifier.

identifiers.

identifiers.

words the upper bound of a range of PDU header

words the lower bound of a range of PDU header

<span id="page-69-1"></span>**Table 3.37: TDEventFrameEthernetTypeEnum**

*Note* Specifies a range of PDU header identifiers. This range is specified by a minimum and maximum header

<span id="page-69-2"></span>maxHeaderId Integer 0..1 attr Specifies the maximum PDU header identifier, in other

<span id="page-69-3"></span>minHeaderId Integer 0..1 attr Specifies the minimum PDU header identifier, in other

**Table 3.38: TDHeaderIdRange**

<span id="page-69-5"></span>**[constr\_6874] Existence of [TDHeaderIdRange](#page-69-1).[maxHeaderId](#page-69-2)** dFor each [TDHead](#page-69-1)[erIdRange](#page-69-1), the attribute [maxHeaderId](#page-69-2) shall exist **[at the time when the Ecu](#page-162-3)**

<span id="page-69-6"></span>**[constr\_6875] Existence of [TDHeaderIdRange](#page-69-1).[minHeaderId](#page-69-3)** dFor each [TDHead](#page-69-1)[erIdRange](#page-69-1), the attribute [minHeaderId](#page-69-3) shall exist **[at the time when the Ecu](#page-162-3)**

70 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventFrameEthernet.

within the corresponding Ethernet Communication Driver.

**[when the Ecu Timing Description is complete](#page-162-3)**.c*()*

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=3

packet has been received.

packet has been sent.

Events::TDEventCom

*Aggregated by* [TDEventFrameEthernet.](#page-68-0)[tdHeaderIdFilter](#page-68-3)

**[Timing Description is complete](#page-162-3)**.c*()*

**[Timing Description is complete](#page-162-3)**.c*()*

*Attribute Type Mult. Kind Note*

to the BSW Ethernet communication interface.

*Enumeration* **TDEventFrameEthernetTypeEnum**

*Aggregated by* [TDEventFrameEthernet.](#page-68-0)[tdEventType](#page-68-2)

*Literal Description*

*Class* **TDHeaderIdRange**

*Base ARObject*

frameEthernet QueuedFor Transmission

frameEthernet ReceivedByIf

frameEthernet ReceivedOnBus

frameEthernetSent

OnBus

<span id="page-69-0"></span>Events::TDEventCom

Platform

<span id="page-70-7"></span>**[constr\_6876] Existence of [TDEventCycleStart](#page-70-2).[cycleRepetition](#page-70-3)** dFor each [TDEventCycleStart](#page-70-2), the attribute [cycleRepetition](#page-70-3) shall exist **[at the time](#page-162-3)**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events related to a point in time where a

Via the attribute "cycleRepetition", a filtered view to the cycle start can be defined. *Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventCom](#page-64-1)*, *[TimingDescription](#page-252-2)*, *[Timing](#page-252-0)*

<span id="page-70-3"></span>cycleRepetition Integer 0..1 attr The start of every <cycleRepetition> cycle is targeted by

**Table 3.39: TDEventCycleStart**

<span id="page-70-6"></span>**[TPS\_TIMEX\_00025] [TDEventFrClusterCycleStart](#page-70-4) specifies the event related to the start of a FlexRay communication cycle** dThe element [TDEventFrCluster-](#page-70-4)[CycleStart](#page-70-4) is used to specify events, namely the start of a communication cycle,

*Note* This is used to describe the timing event related to a point in time where a communication cycle starts on

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventCom](#page-64-1)*, *[TDEventCycleStart](#page-70-2)*, *[Timing](#page-252-2)*

**Table 3.40: TDEventFrClusterCycleStart**

<span id="page-70-8"></span>**[constr\_6877] Existence of [TDEventFrClusterCycleStart](#page-70-4).[frCluster](#page-70-5)** dFor each [TDEventFrClusterCycleStart](#page-70-4), the attribute [frCluster](#page-70-5) shall exist **[at the](#page-162-3)**

71 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

observable at the physical layer of the FlexRay bus.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

<span id="page-70-5"></span>frCluster FlexrayCluster 0..1 ref The scope of this timing event.

**[time when the Ecu Timing Description is complete](#page-162-3)**.c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

this event.

**[when the Ecu Timing Description is complete](#page-162-3)**.c*()*

<span id="page-70-0"></span>**3.3.2.3.5 TDEventCycleStart**

*Class TDEventCycleStart* (abstract)

<span id="page-70-2"></span>Events::TDEventCom

*[DescriptionEvent](#page-252-0)*

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

<span id="page-70-1"></span>**3.3.2.3.5.1 TDEventFrClusterCycleStart**

<span id="page-70-4"></span>Events::TDEventCom

*[Description](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

*Attribute Type Mult. Kind Note*

a FlexRay cluster.

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

*Class* **TDEventFrClusterCycleStart**

communication cycle starts.

*Subclasses* [TDEventFrClusterCycleStart,](#page-70-4) [TDEventTTCanCycleStart](#page-71-2)

*Attribute Type Mult. Kind Note*

Platform

<span id="page-71-4"></span>**[TPS\_TIMEX\_00026] [TDEventTTCanCycleStart](#page-71-2) specifies the event related to the start of a TTCAN communication cycle** dThe element [TDEventTTCanCy](#page-71-2)[cleStart](#page-71-2) is used to specify events, namely the start of a communication cycle, ob-

*Note* This is used to describe the timing event related to a point in time where a communication cycle starts on

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventCom](#page-64-1)*, *[TDEventCycleStart](#page-70-2)*, *[Timing](#page-252-2)*

**Table 3.41: TDEventTTCanCycleStart**

<span id="page-71-6"></span>**[constr\_6878] Existence of [TDEventTTCanCycleStart](#page-71-2).[ttCanCluster](#page-71-3)** dFor each [TDEventTTCanCycleStart](#page-71-2), the attribute [ttCanCluster](#page-71-3) shall exist **[at the time](#page-162-3)**

<span id="page-71-5"></span>**[TPS\_TIMEX\_00028] [TDEventBswInternalBehavior](#page-72-0) specifies observable events of BSW module entities** dThe element [TDEventBswInternalBehavior](#page-72-0) is used to specify events, namely the activation, start and termination of BSW module entities, which are observable in the Basic Software Module view.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

72 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

servable at the physical layer of the TTCAN bus.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

<span id="page-71-3"></span>ttCanCluster TtcanCluster 0..1 ref The scope of this timing event.

**[when the Ecu Timing Description is complete](#page-162-3)**.c*()*

Events related to the BSW can be used during the specification of:

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

<span id="page-71-0"></span>**3.3.2.3.5.2 TDEventTTCanCycleStart**

*Class* **TDEventTTCanCycleStart**

<span id="page-71-2"></span>Events::TDEventCom

*[Description](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

*Attribute Type Mult. Kind Note*

a TTCAN cluster.

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

<span id="page-71-1"></span>**3.3.2.4 TDEventBswInternalBehavior**

• [BswModuleTiming](#page-27-2) [3.1.4.1](#page-26-1)

• [EcuTiming](#page-29-1) [3.1.5](#page-28-0)

Platform

«enumeration» TDEventBswInternalBehaviorTypeEnum

 bswModuleEntityActivated bswModuleEntityStarted bswModuleEntityTerminated

TDEventBswInternalBehavior + tdEventBswInternalBehaviorType: TDEventBswInternalBehaviorTypeEnum [0..1]

+bswModuleEntity 0..1

Events::TDEventBswInternalBehavior

*Attribute Type Mult. Kind Note*

*Class* **TDEventBswInternalBehavior**

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

<span id="page-72-1"></span>[TDEventBswInternal](#page-73-1) [BehaviorTypeEnum](#page-73-1)

**[Timing Description is complete](#page-162-2)**.c*()*

module instance would bring the same BSW module entities.

**[Description is complete](#page-162-2)**.c*()*

<span id="page-72-2"></span>bswModule Entity

tdEventBsw Internal BehaviorType TimingDescriptionEvent

TimingDescription

**Figure 3.31: Events related to the internal structure of a BSW module**

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingDescription](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

**Table 3.42: TDEventBswInternalBehavior**

<span id="page-72-3"></span>**[constr\_6858] Existence of [TDEventBswInternalBehavior](#page-72-0).[tdEventBswIn](#page-72-1)[ternalBehaviorType](#page-72-1)** dFor each [TDEventBswInternalBehavior](#page-72-0), the attribute [tdEventBswInternalBehaviorType](#page-72-1) shall exist **[at the time when the Bsw](#page-162-2)**

<span id="page-72-4"></span>**[constr\_6859] Existence of [TDEventBswInternalBehavior](#page-72-0).[bswModuleEntity](#page-72-2)** dFor each [TDEventBswInternalBehavior](#page-72-0), the reference to [BswModuleEntity](#page-214-0) in the role [bswModuleEntity](#page-72-2) shall exist **[at the time when the Bsw Timing](#page-162-2)**

Please note: For every [TDEventBswInternalBehavior](#page-72-0) its scope is defined by the *bswModuleEntity* reference. It points to the BSW module entity for which the event can be observed. This scope definition assumes that every BSW module exists only once on each ECU. Otherwise the scope would not be precise enough because every

73 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

0..1 attr The specific type of this timing event.

[BswModuleEntity](#page-214-0) 0..1 ref The scope of this timing event.

<span id="page-72-0"></span>ExecutableEntity BswModuleEntity

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to the BswInternalBehavior of a BSW module.

Platform

*Enumeration* **TDEventBswInternalBehaviorTypeEnum**

activation.

"suspended"

*Literal Description*

bswModuleEntity Activated

bswModuleEntity Started

bswModuleEntity Terminated

<span id="page-73-0"></span>**3.3.2.5 TDEventBsw**

ules.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

**[scription is complete](#page-162-2)**.c*()*

<span id="page-73-1"></span>Events::TDEventBswInternalBehavior

*Aggregated by* [TDEventBswInternalBehavior.](#page-72-0)[tdEventBswInternalBehaviorType](#page-72-1)

entered the state "to be started". **Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

A point in time where the associated BswModuleEntity has been activated, which means that it has

A point in time where the associated BswModuleEntity has entered the state "started" after its

A point in time where the associated BswModuleEntity has terminated and entered the state

**Table 3.43: TDEventBswInternalBehaviorTypeEnum**

<span id="page-73-2"></span>**[TPS\_TIMEX\_00029] Purpose of [TDEventBsw](#page-250-0)** dThe element [TDEventBsw](#page-250-0) is used to specify events which are observable in the Basic Software Module view, which means that the occurrences of such events are observable between the Basic Software Mod-

<span id="page-73-3"></span>**[constr\_6901]**{DRAFT} **Existence of [TDEventBsw](#page-250-0).[bswModuleDescription](#page-250-1)** dFor each [BswModuleTiming](#page-27-2), the reference to a [BswModuleDescription](#page-211-0) in the role [bswModuleDescription](#page-250-1) shall exist **[at the time when the Bsw Timing De-](#page-162-2)**

74 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Note* This is used to describe the specific event type of a TDEventBswInternalBehavior.

Platform

TDEventBswModeDeclaration + tdEventBswModeDeclarationType: TDEventBswModeDeclarationTypeEnum [0..1]

+entryModeDeclaration 0..1

Attributes

AtpPrototype

0..1 +modeDeclaration

TDEventBsw

+bswModuleDescription 0..1

«atpVariation,atpSplitable»

+providedModeGroup 0..\*

TimingDescriptionEvent

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

«atpVariation,atpSplitable»

TimingDescription

BswModuleDescription + moduleId: PositiveInteger [0..1]

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1]

**Figure 3.32: Events dealing with inter BSW module relations and mode communications**

<span id="page-74-4"></span>**[TPS\_TIMEX\_00030] [TDEventBswModule](#page-74-1) specifies observable events when basic software entries are called** dThe element [TDEventBswModule](#page-74-1) is used to specify events, namely the calling of and return from called basic software module entries, observable when such entries are called within the Basic Software.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventBsw](#page-250-0)*, *[TimingDescription](#page-252-2)*, *[Timing](#page-252-0)*

[BswModuleEntry](#page-215-0) 0..1 ref The scope of this timing event.

**Table 3.44: TDEventBswModule**

75 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

0..1 attr The specific type of this timing event.

*Note* This is used to describe timing events related to the interaction between BSW modules.

+requiredModeGroup 0..\*

«enumeration» TDEventBswModuleTypeEnum bswMEntryCalled bswMEntryCallReturned

ARElement AtpBlueprint AtpBlueprintable BswModuleEntry

+bswModuleEntry 0..1

**on BSW level**

<span id="page-74-3"></span>bswModule Entry

tdEventBsw ModuleType

TDEventBswModule + tdEventBswModuleType: TDEventBswModuleTypeEnum [0..1]

+implementedEntry

+expectedEntry

0..\*

0..\*

<span id="page-74-0"></span>**3.3.2.5.1 TDEventBswModule**

*Class* **TDEventBswModule**

<span id="page-74-1"></span>Events::TDEventBsw

*[DescriptionEvent](#page-252-0) Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

> <span id="page-74-2"></span>[TDEventBswModule](#page-75-1) [TypeEnum](#page-75-1)

*Attribute Type Mult. Kind Note*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

Platform

AUTOSAR CP R23-11

«enumeration» TDEventBswModeDeclarationTypeEnum

> AtpStructureElement Identifiable

+exitModeDeclaration 0..1

ModeDeclaration + value: PositiveInteger [0..1]

+ modeDeclarationRequested + modeDeclarationSwitchInitiated + modeDeclarationSwitchCompleted

<span id="page-75-5"></span>**[constr\_6860] Existence of [TDEventBswModule](#page-74-1).[tdEventBswModuleType](#page-74-2)** dFor each [TDEventBswModule](#page-74-1), the attribute [tdEventBswModuleType](#page-74-2) shall exist **[at](#page-162-2)**

<span id="page-75-6"></span>**[constr\_6861] Existence of [TDEventBswModule](#page-74-1).[bswModuleEntry](#page-74-3)** dFor each [TDEventBswModule](#page-74-1), the reference to [BswModuleEntry](#page-215-0) in the role [bswModuleEn](#page-74-3)[try](#page-74-3) shall exist **[at the time when the Bsw Timing Description is com-](#page-162-2)**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

A point in time where the call of the associated BswModuleEntry has returned.

**Table 3.45: TDEventBswModuleTypeEnum**

<span id="page-75-4"></span>**[TPS\_TIMEX\_00031] [TDEventBswModeDeclaration](#page-75-2) specifies observable events in case of BSW mode communication** dThe element [TDEventBswMod](#page-75-2)[eDeclaration](#page-75-2) is used to specify events that are observable when mode changes

are initiated and propagated in the Basic Software.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventBsw](#page-250-0)*, *[TimingDescription](#page-252-2)*, *[Timing](#page-252-0)*

[ModeDeclaration](#page-232-1) 0..1 ref Optional parameter which refines the scope of the

[ModeDeclaration](#page-232-1) 0..1 ref Optional parameter which refines the scope of the

5

76 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

0..1 ref The scope of this timing event.

TDEventBswModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the referenced ModeDeclaration.

TDEventBswModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the referenced ModeDeclaration.

*Note* This is used to describe timing events related to the mode communication on BSW level.

*Note* This is used to describe the specific event type of a TDEventBswModule.

bswMEntryCalled A point in time where the associated BswModuleEntry has been called.

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**[the time when the Bsw Timing Description is complete](#page-162-2)**.c*()*

**[plete](#page-162-2)**.c*()*

bswMEntryCall Returned

entryMode Declaration

exitMode Declaration

mode Declaration

*Enumeration* **TDEventBswModuleTypeEnum**

*Literal Description*

<span id="page-75-1"></span>Events::TDEventBsw

*Aggregated by* [TDEventBswModule.](#page-74-1)[tdEventBswModuleType](#page-74-2)

<span id="page-75-0"></span>**3.3.2.5.2 TDEventBswModeDeclaration**

*Class* **TDEventBswModeDeclaration**

<span id="page-75-2"></span>Events::TDEventBsw

*[DescriptionEvent](#page-252-0) Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

*Attribute Type Mult. Kind Note*

[ModeDeclarationGroup](#page-232-0)

<span id="page-75-3"></span>[Prototype](#page-232-0)

Platform

4

**Table 3.46: TDEventBswModeDeclaration**

<span id="page-76-4"></span>**[constr\_6862] Existence of [TDEventBswModeDeclaration](#page-75-2).[tdEventBswMod](#page-76-2)[eDeclarationType](#page-76-2)** dFor each [TDEventBswModeDeclaration](#page-75-2), the attribute [tdE](#page-76-2)[ventBswModeDeclarationType](#page-76-2) shall exist **[at the time when the Bsw Tim-](#page-162-2)**

<span id="page-76-5"></span>**[constr\_6863] Existence of [TDEventBswModeDeclaration](#page-75-2).[modeDeclaration](#page-75-3)** dFor each [TDEventBswModeDeclaration](#page-75-2), the reference to [ModeDeclara](#page-232-0)[tionGroupPrototype](#page-232-0) in the role [modeDeclaration](#page-75-3) shall exist **[at the time](#page-162-2)**

A point in time where the associated ModeDeclarationGroupPrototype has been requested.

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

**Table 3.47: TDEventBswModeDeclarationTypeEnum**

<span id="page-76-3"></span>**[TPS\_TIMEX\_00027] Purpose of [TDEventComplex](#page-77-1)** dThe element [TDEventCom](#page-77-1)[plex](#page-77-1) is used to specify relationships between occurrences of events.c*[\(RS\\_TIMEX\\_-](#page-163-2)*

77 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been initiated

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventBswModeDeclaration.

0..1 attr The specific type of this timing event.

*Class* **TDEventBswModeDeclaration**

<span id="page-76-2"></span>[TDEventBswMode](#page-76-1) [DeclarationTypeEnum](#page-76-1)

**[ing Description is complete](#page-162-2)**.c*()*

*Enumeration* **TDEventBswModeDeclarationTypeEnum**

<span id="page-76-1"></span>Events::TDEventBsw

completed.

by the BswM.

*Literal Description*

<span id="page-76-0"></span>**3.3.2.6 TDEventComplex**

• [VfbTiming](#page-23-0) [3.1.1](#page-21-0)

• [SwcTiming](#page-24-0) [3.1.2](#page-23-1)

• [SystemTiming](#page-25-1) [3.1.3](#page-24-1)

• [BswModuleTiming](#page-27-2) [3.1.4.1](#page-26-1)

modeDeclaration Requested

modeDeclaration SwitchCompleted

modeDeclaration SwitchInitiated

*[00001\)](#page-163-2)*

**[when the Bsw Timing Description is complete](#page-162-2)**.c*()*

*Aggregated by* [TDEventBswModeDeclaration](#page-75-2)[.tdEventBswModeDeclarationType](#page-76-2)

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

Complex timing events can be used during the specification of:

tdEventBsw Mode

DeclarationType

Platform

TDEventOccurrenceExpression

«atpMixedString» TDEventOccurrenceExpressionFormula

+formula 0..1

• [EcuTiming](#page-29-1) [3.1.5](#page-28-0)

TimingDescription TimingDescriptionEvent

+event 0..1

{subsets atpReference}

+occurrenceExpression

0..1

<span id="page-77-1"></span>**Figure 3.33: Complex timing event**

The context of a complex timing event either is described informally, e.g. using the documentation block,

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

or is described formally by the associated TDEventOccurrenceExpression.

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingDescription](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

**Table 3.48: TDEventComplex**

A complex timing event is a special observable event. In comparison to the "atomic" events described above a complex event does not contain information about the context it references, like [VariableDataPrototype](#page-255-0) in [TDEventVariableDataPro](#page-52-1)[totype](#page-52-1). Instead, a complex event uses the occurrence expression to specify the context with regard to occurrences of [TimingDescriptionEvent](#page-252-0)s as describe in

78 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

TDEventComplex

*Class* **TDEventComplex**

the following section.

<span id="page-77-0"></span>**3.3.2.7 TDEventSLLET**

• [VfbTiming](#page-23-0) [3.1.1](#page-21-0)

• [SwcTiming](#page-24-0) [3.1.2](#page-23-1)

• [SystemTiming](#page-25-1) [3.1.3](#page-24-1)

Events::TDEventComplex *Note* This is used to describe complex timing events.

*Attribute Type Mult. Kind Note* – – – – –

SL-LET timing events can be used during the specification of:

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

Platform

AUTOSAR CP R23-11

FormulaExpression

<span id="page-78-2"></span>**[TPS\_TIMEX\_00120]**{DRAFT} **Purpose of [TDEventSLLET](#page-250-2)** dThe meta-class [TDE](#page-250-2)[ventSLLET](#page-250-2) provides an abstract class for modelling types of SL-LET timing events.c

One sub-class of [TDEventSLLET](#page-250-2) shall be used to specify timing events on SWC ports

<span id="page-78-3"></span>**[TPS\_TIMEX\_00124]**{DRAFT} **Purpose of [TDEventSLLETPort](#page-78-1)** dThe meta-class [TDEventSLLETPort](#page-78-1) describes a SL-LET event originating from a referenced [Port-](#page-235-0)

TDEventSLLETPort AtpBlueprintable

<span id="page-78-1"></span>**Figure 3.34: SL-LET events**

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TDEventSLLET](#page-250-2)*, *[TimingDescription](#page-252-2)*, *[Timing](#page-252-0)*

**Table 3.49: TDEventSLLETPort**

79 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

port [PortPrototype](#page-235-0) 0..1 ref The originating port of the timing event

+port 0..1

AtpPrototype PortPrototype

TimingDescription TimingDescriptionEvent

TDEventSLLET

• [EcuTiming](#page-29-1) [3.1.5](#page-28-0)

<span id="page-78-0"></span>**3.3.2.7.1 TDEventSLLETPort**

within the context of [SL-LET](#page-144-2).

*Class* **TDEventSLLETPort**

Events::TDEventSLLET

**Tags:** atp.Status=draft

*Attribute Type Mult. Kind Note*

*[DescriptionEvent](#page-252-0) Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

*Note* Used to describe SL-LET timing events on the level of a SWC port.

[Prototype](#page-235-0).c*()*

*()*

Platform

<span id="page-79-0"></span>**3.3.2.8 Occurrence Expression Language for Timing Events**

means to overcome the limitations of atomic events.

[TimingDescriptionEvent](#page-252-0) for the following cases:

exchanged data or operation arguments.

ify a new [TimingDescriptionEvent](#page-252-0).

<span id="page-79-1"></span>**3.3.2.8.1 Specifying an Occurrence Expression**

0..1

+occurrenceExpression

TDEventOccurrenceExpression

TimingDescription TimingDescriptionEvent

> {subsets atpReference}

<span id="page-79-5"></span>• [TIMEX\\_value](#page-79-5):

**–** operand:

+event 0..1

The [TimingDescriptionEvent](#page-252-0)s mentioned in the previous sections allow to specify observable events with a well-defined context. However, sometimes the context information of the events is not sufficient, because additional conditions, like a value filter or additional stimuli, influence the occurrence. Thus, the occurrence expression provides

The occurrence expression provides the ability to refine the context specification of a

<span id="page-79-2"></span>• [Content Filter](#page-79-2): filters occurrences of an atomic event based on the *value* of

<span id="page-79-3"></span>• [Complex Event](#page-79-3): combines any number of atomic and complex events to spec-

+mode 0..\*

+formula 0..1

<span id="page-79-4"></span>**Figure 3.35: The occurrence expression**

As shown in Figure [3.35,](#page-79-4) each [TimingDescriptionEvent](#page-252-0) aggregates a [TDEven](#page-83-0)[tOccurrenceExpression](#page-83-0) as an optional parameter. A [TDEventOccurrenceEx](#page-83-0)[pression](#page-83-0) is a container for all information required to formulate the expression. The expression itself is defined via [TDEventOccurrenceExpressionFormula](#page-83-2) which is derived from [FormulaExpression](#page-222-0) (see Generic Structure Template [\[6\]](#page-12-5)). The [TDE](#page-83-2)[ventOccurrenceExpressionFormula](#page-83-2) uses the capabilities of the [FormulaEx-](#page-222-0)

80 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[pression](#page-222-0) and adds the following functions to the expression language:

+variable 0..\*

+argument 0..\* Platform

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

∗ a [AutosarVariableInstance](#page-84-1) or

**–** returns: [Numerical](#page-233-3) (see [\[constr\\_4551\]](#page-81-0)).

is evaluated, otherwise FALSE.

the point in time the expression is evaluated.

the point in time the expression is evaluated.

time the measurement of the event occurrences has been started.

<span id="page-80-2"></span>• [TIMEX\\_timeSinceLastOccurrence](#page-80-2):

<span id="page-80-3"></span>• [TIMEX\\_angleSinceLastOccurrence](#page-80-3):

<span id="page-80-0"></span>• [TIMEX\\_occurs](#page-80-0):

ated

ated

ated

ated

<span id="page-80-4"></span>• [TIMEX\\_modeActive](#page-80-4):

<span id="page-80-1"></span>• [TIMEX\\_hasOccurred](#page-80-1):

∗ a [AutosarOperationArgumentInstance](#page-84-0)

**–** operand: a [TimingDescriptionEvent](#page-252-0) whose occurrence shall be evalu-

**–** returns: [Boolean](#page-205-1), TRUE if the referenced [TimingDescriptionEvent](#page-252-0) occurs at the point in time the expression is evaluated, otherwise FALSE.

**–** operand: a [TimingDescriptionEvent](#page-252-0) whose occurrence shall be evalu-

**–** returns: [Boolean](#page-205-1), TRUE if the referenced [TimingDescriptionEvent](#page-252-0) has occurred *at least once* before or at the same point in time the expression

**–** operand: a [TimingDescriptionEvent](#page-252-0) whose occurrence shall be evalu-

**–** returns: [Float](#page-222-1) and the unit is seconds. It returns the time difference between the point in time of the last occurrence of the referenced event and

**–** operand: a [TimingDescriptionEvent](#page-252-0) whose occurrence shall be evalu-

**–** returns: [Float](#page-222-1) and the unit is degree. It returns the angle of the crank shaft between the point in time of the last occurrence of the referenced event and

**–** operand: a [TimingModeInstance](#page-36-0) whose occurrence shall be evaluated

**–** returns: [Boolean](#page-205-1), TRUE if the specified mode declaration is *active* at the

point in time the expression is evaluated, otherwise FALSE.

The starting point of the time interval considered by the TIMEX functions is the point in

All operands required by the functions are references to model elements. Thus, [TDEventOccurrenceExpressionFormula](#page-83-2) requires references to the respective elements of type [TimingDescriptionEvent](#page-252-0), [AutosarVariableInstance](#page-84-1), [Au](#page-84-0)[tosarOperationArgumentInstance](#page-84-0), and [TimingModeInstance](#page-36-0). Due to the

81 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Platform

atpMixedString nature of the [TDEventOccurrenceExpressionFormula](#page-83-2) several

<span id="page-81-2"></span>**[constr\_4500] Restricted usage of Occurence Expression functions** dThe func-

shall only be used for an [TDEventOccurrenceExpressionFormula](#page-83-2) applied to a

<span id="page-81-0"></span>**[constr\_4551] Use only Numericals in [TDEventOccurrenceExpression](#page-83-0)** dThe target data prototype of the instance references of [variable](#page-83-3) and [argument](#page-83-4) shall be

The [TDEventOccurrenceExpressionFormula](#page-83-2) is specified such that it describes an *event* rather than a state. As a consequence the [TDEventOccurrenceExpres](#page-83-2)[sionFormula](#page-83-2) shall ensure that a complex [TimingDescriptionEvent](#page-252-0) *could* only occur at the occurrence time of one of the referenced [TimingDescriptionEvent](#page-252-0)s.

<span id="page-81-3"></span>**[constr\_4502] Use references only as function operands** dThe references to model elements (e.g. the *timing event* reference targeting [TimingDescriptionEvent](#page-252-0)) do have specific semantics. The usage of these references within the expression is *only*

The example given below shows how to combine the functions introduced above in order to specify a [TDEventOccurrenceExpressionFormula](#page-83-2) for a complex event called *ECX*. This complex event expresses that the two [dataElement](#page-243-0)s *DE1* and *DE2* are becoming available at the required port *RequiredPort* of *Swc1* within an interval of maximum 0.5 ms *and* that the value of the [dataElement](#page-243-0) *DE3* is larger than three (3)

Figure [3.36](#page-82-0) sketches the AUTOSAR software component model of this example.

An SWC *Swc1* has a [RPortPrototype](#page-236-0) called *RequiredPort*, and a [PPortProto](#page-233-0)[type](#page-233-0) called *ProvidedPort*. Both ports are typed by a [SenderReceiverInterface](#page-243-1) called *SenderReceiverInterface1*, and consist of three [dataElement](#page-243-0)s: *DE1*, *DE2* and

<span id="page-81-1"></span><sup>1</sup>one could also instead define three discrete [RPortPrototype](#page-236-0)s typed by a [SenderReceiverIn-](#page-243-1)

82 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

references can be used within the occurrence expression.

allowed as operand of the functions mentioned above.c*()*

tions:

• *TIMEX\_occurs*,

• *TIMEX\_hasOccurred*,

• *TIMEX\_modeActive*

[TDEventComplex](#page-77-1).c*()*

[Numerical](#page-233-3).c*()*

at this point in time.

[terface](#page-243-1), each with a single [dataElement](#page-243-0)

*DE3* [1](#page-81-1) .

• *TIMEX\_timeSinceLastOccurrence*,

• *TIMEX\_angleSinceLastOccurrence*,

Platform

Provided Port

Swc1

Required Port

SenderReceiverInterface1

events related to the Virtual Functional Bus as described in section [3.3.2.1.](#page-49-0)

The complex event *ECX* occurs when the following conditions are fulfilled:

**Figure 3.36: The SWC used by the Occurrence Expression Example**

The corresponding timing model for the given example is shown in listing [C.14.](#page-190-3) Since the timing is described for a software component in the Virtual Functional Bus view, the [VfbTiming](#page-23-0) is used for specifying the corresponding timing model, namely the Virtual Functional Bus Timing View. This timing model shall only contain timing description

**Condition1** Either atomic timing event *E1* or *E2* shall occur. In this example, *E1* and

**Condition2** The value of the [VariableDataPrototype](#page-255-0) called *DE3* shall be greater

**Condition3** The [VariableDataPrototype](#page-255-0)s called *DE1* and *DE2* shall become

The complex event *ECX* would be described by the following occurrence expression in

Due to the first condition the complex event *ECX* can only occur when one of the atomic timing events *E1* or *E2* occurs at the point in time of evaluation and thus satisfies the principle that the occurence expresses the semantics of an event and not a state.

The corresponding AUTOSAR ARXML file fragment for the complex event *ECX* has

83 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

available at the *required* [PortPrototype](#page-235-0) called *RequiredPort* within a time in-

[PortPrototype](#page-235-0) called *Required Port* of the component called *Swc1*.

*E2* are atomic timing events [TDEventVariableDataPrototype](#page-52-1) which occur when the [VariableDataPrototype](#page-255-0)s called *DE1* and *DE2* are received on

«isOfType»

<span id="page-82-0"></span>DE1 : uint8 DE2 : uint8 DE3 : uint8

than 3.

the following appearance:

[C.5.1](#page-190-1)

terval of maximum 0.5 milliseconds.

Figure [3.39](#page-88-0) shows a measurement of the event occurrences.

Platform

*Class* **TDEventOccurrenceExpression**

*Base ARObject*

<span id="page-83-4"></span>argument [AutosarOperation](#page-84-0)

<span id="page-83-5"></span>formula [TDEventOccurrence](#page-83-2)

<span id="page-83-3"></span>variable [AutosarVariable](#page-84-1)

[Instance](#page-84-1)

**[TimingDescriptionEvent](#page-162-5)**.c*()*

*Base ARObject*, *[FormulaExpression](#page-222-0)*

argument [AutosarOperation](#page-84-0)

variable [AutosarVariable](#page-84-1)

[Instance](#page-84-1)

*Aggregated by* [TDEventOccurrenceExpression](#page-83-0)[.formula](#page-83-5)

[ArgumentInstance](#page-84-0)

*Class* <<atpMixedString>> **TDEventOccurrenceExpressionFormula**

Events::TDEventOccurrenceExpression

AUTOSAR Timing Extensions.

*Attribute Type Mult. Kind Note*

arbitrary timing events.

[ArgumentInstance](#page-84-0)

[ExpressionFormula](#page-83-2)

*Aggregated by [TimingDescriptionEvent](#page-252-0)*[.occurrenceExpression](#page-252-3) *Attribute Type Mult. Kind Note*

<span id="page-83-0"></span>Events::TDEventOccurrenceExpression

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to specify a filter on the occurrences of [TimingDescriptionEvent](#page-252-0)s by means of a

<span id="page-83-1"></span>mode [TimingModeInstance](#page-36-0) \* aggr An occurrence expression can reference an arbitrary

**Table 3.50: TDEventOccurrenceExpression**

<span id="page-83-6"></span>**[constr\_6879] Existence of [TDEventOccurrenceExpression](#page-83-0).[formula](#page-83-5)** dFor each [TDEventOccurrenceExpression](#page-83-0), the attribute [formula](#page-83-5) shall exist **[at](#page-162-5) [the imposition time associated with the concrete subclass of](#page-162-5)**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

timing event occurrences in correlation with specific variable and argument values.

event [TimingDescriptionEvent](#page-252-0) 0..1 ref This is one particular timing description event used in the

**Table 3.51: TDEventOccurrenceExpressionFormula**

84 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

mode [TimingModeInstance](#page-36-0) 0..1 ref This is one particular mode used in the expression

*Note* This is an extension of the FormulaExpression for the AUTOSAR Timing Extensions.

TDEventOccurrenceExpressionFormula. Filter criteria can be [variable](#page-83-3) and [argument](#page-83-4) values, i.e. the timing event only occurs for specific values, as well as the temporal characteristics of the occurrences of

\* aggr An occurrence expression can reference an arbitrary

be referenced in the expression.

the occurrence expression.

<span id="page-83-2"></span>expression.

A TDEventOccurrenceExpressionFormula provides the means to express the temporal characteristics of

0..1 ref This is one particular argument value used in the

0..1 ref This is one particular variable value used in the expression formula.

expression formula.

expression formula.

formula.

The formal definition of the extended functions (ExtUnaryFunctions) is described in detail in the

0..1 aggr This is the expression formula which is used to describe

\* aggr An occurrence expression can reference an arbitrary

number of OperationArgumentPrototypes in its expression. This association aggregates instance references to OperationArgumentPrototypes which can

number of TimingModeInstances in its expression. This association aggregates instance references to Mode Declaration which can be referenced in the expression.

number of VariableDataPrototypes in its expression. This association aggregates instance references to Variable DataPrototypes which can be referenced in the

Platform

**InstanceRef implemented by:** VariableInComponent

**InstanceRef implemented by:** OperationArgumentIn

*Class* **AutosarVariableInstance**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

<span id="page-84-2"></span>• an element inside of a composite variable provided via a PortPrototype

variableInstance DataPrototype 0..1 iref This is the reference to the instanceRef definition.

**Table 3.52: AutosarVariableInstance**

<span id="page-84-4"></span>**[constr\_6880] Existence of [AutosarVariableInstance](#page-84-1).[variableInstance](#page-84-2)** dFor each [AutosarVariableInstance](#page-84-1), the reference in the role [variable-](#page-84-2)[Instance](#page-84-2) shall exist **[at the imposition time associated with the con-](#page-162-5)**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Aggregated by* [TDEventOccurrenceExpression](#page-83-0)[.argument,](#page-83-4) [TimingExtensionResource](#page-34-2)[.timingArgument](#page-34-4)

*Note* This class represents a reference to an argument instance. This way it is possible to reference an

• a whole argument used in an operation of a PortPrototype with ClientServerInterface

**Table 3.53: AutosarOperationArgumentInstance**

<span id="page-84-5"></span>**[constr\_6881] Existence of [AutosarOperationArgumentInstance](#page-84-0).[opera](#page-84-3)[tionArgumentInstance](#page-84-3)** dFor each [AutosarOperationArgumentInstance](#page-84-0), the reference in the role [operationArgumentInstance](#page-84-3) shall exist **[at the](#page-162-5) [imposition time associated with the concrete subclass of Tim-](#page-162-5)**

85 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Aggregated by* [TDEventOccurrenceExpression](#page-83-0)[.variable,](#page-83-3) [TimingExtensionResource](#page-34-2)[.timingVariable](#page-35-1)

*Note* This class represents a reference to a variable instance within AUTOSAR. This way it is possible to

reference a variable instance in the occurrence expression formula. The variable instance can target to

<span id="page-84-0"></span>InstanceRef

argument instance in the occurrence expression formula. The argument instance can target to one of the

• an element inside of a composite argument used in an operation of a PortPrototype with ClientServer

DataPrototype 0..1 iref This is the reference to the instanceRef definition.

ComponentInstanceRef

<span id="page-84-1"></span>Events::TDEventOccurrenceExpression

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

**[crete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

Events::TDEventOccurrenceExpression

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

*Class* **AutosarOperationArgumentInstance**

following arguments:

Interface

**[ingDescriptionEvent](#page-162-5)**.c*()*

<span id="page-84-3"></span>operation Argument Instance

• a variable provided via a PortPrototype as whole

one of the following variables:

*Attribute Type Mult. Kind Note*

Platform

«atpDerived» +base 1 {redefines atpBase}

+contextPortPrototype

1 {subsets

«isOfType» +type

0..1 {redefines atpType}

Identifiable

VariableInComponentInstanceRef

AutosarDataPrototype ApplicationCompositeElementDataPrototype

AtpPrototype

DataPrototype

1 {redefines atpTarget}

+targetDataProtoype

**AUTOSAR.**

+variableInstance 0..1

AtpInstanceRef

{ordered, subsets atpContextElement}

+contextComponent 0..\*

0..\* {ordered, subsets atpContextElement}

+rootVariableDataPrototype

AtpPrototype SwComponentPrototype

VariableDataPrototype

**Figure 3.37: The required context information to reference a variable instance within**

86 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

0..1 {subsets atpContextElement}

atpContextElement} +contextDataPrototype

AutosarVariableInstance

Platform

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

AtpBlueprintable AtpPrototype PortPrototype

+port 0..\*

«atpVariation,atpSplitable»

+contextPortPrototype

0..\* {ordered}

«isOfType»

0..1 {redefines atpType}

+contextOperation 1 {subsets atpContextElement}

1 {subsets atpContextElement}

+type

Identifiable

OperationArgumentInComponentInstanceRef

AutosarDataPrototype ApplicationCompositeElementDataPrototype

+contextDataPrototype

<span id="page-86-0"></span>**3.3.2.9 Occurrence Expression Language Syntax**

<span id="page-86-1"></span>**3.3.2.9.1 Interpreting an Occurrence Expression**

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

0..\* {ordered, subsets atpContextElement}

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

**Figure 3.38: The required context information to reference an operation argument in-**

The occurrence expression language is based on the syntax of the formula language defined in the Generic Structure Template [\[6\]](#page-12-5). It extends the language by additional functions and additional references to model elements. In the following, the implications of the extensions to the syntax are presented based on the grammar definition.

Note: The grammar defined for the formula language is not part of the listing below. It presents only the timing specific extensions of the formula language and the enhanced

Based on the specification mechanism described in the previous sections it is possible to use the occurrence expression formula to refine the timing specification to the intended precision. This section describes how such an occurrence expression has to [b](#page-252-0)e interpreted. The duty of the interpreter is to determine the occurrences of the [Tim-](#page-252-0)

87 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

+ direction: ArgumentDirectionEnum [0..1]

Platform

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

AtpBlueprintable AtpPrototype PortPrototype

«atpVariation,atpSplitable» +port 0..\*

> AtpStructureElement Identifiable

ClientServerOperation + diagArgIntegrity: Boolean [0..1]

«atpVariation,atpSplitable» +argument

[ingDescriptionEvent](#page-252-0) for which the occurrence expression is defined. This is done in two ways, depending on whether the occurrence expression is used as a content

In this case, the occurrence expression is defined for an atomic event. Only the unary timing function *TIMEX\_value(<reference to argument or variable>)* is allowed to be used for the content filter. On each occurrence of the atomic event the interpreter checks whether the content filter defined by the expression is fulfilled. This is done by

**AutosarVariableInstance** the value of the referenced variable is evaluated at the point

**AutosarOperationArgumentInstance** the value of the referenced argument is evalu-

<span id="page-87-2"></span>**[constr\_4552] Restricted usage of [AutosarVariableInstance](#page-84-1) for Content Filter** dIf a content filter is defined for an atomic event then references to [Autosar-](#page-84-1)[VariableInstance](#page-84-1)s are only allowed if the atomic event is of type [TDEventVari](#page-52-1)[ableDataPrototype](#page-52-1). Only if such an atomic event occurs, the value of the variables can be evaluated. Thus, also the scope of the atomic event shall be the same as the [AutosarVariableInstance](#page-84-1), meaning that they shall point to the same [Variable-](#page-255-0)

<span id="page-87-3"></span>**[constr\_4503] Restricted usage of [AutosarOperationArgumentInstance](#page-84-0) for Content Filter** dIf a content filter is defined for an atomic event then references to [AutosarOperationArgumentInstance](#page-84-0)s are only allowed if the atomic event is of type [TDEventOperation](#page-54-0). Only if such an atomic event occurs, the value of the operation arguments can be evaluated. Thus, also the scope of the atomic event shall be the same as the [AutosarOperationArgumentInstance](#page-84-0), meaning that they shall point to the same [ClientServerOperation](#page-217-0). Finally, references to an [Autosar-](#page-84-0)[OperationArgumentInstance](#page-84-0) with argument direction "out" are only allowed, if the atomic event of type [TDEventOperation](#page-54-0) refers either to the point in time when the operation call response has been sent (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-SENT) or to the point in time when the operation call response has been received (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-

In this case, the occurrence expression is defined for a complex event. All features of the occurrence expression language can be used for this expression type. At a specific

88 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

evaluating the function *TIMEX\_value* based on its operand type:

ated at the point in time the atomic event occurs.

filter or as a complex event.

[DataPrototype](#page-255-0).c*()*

RECEIVED).c*()*

<span id="page-87-0"></span>**3.3.2.9.1.1 Interpreting a Content Filter**

in time the atomic event occurs.

<span id="page-87-1"></span>**3.3.2.9.1.2 Interpreting a Complex Event**

Platform

point in time *t*, the interpreter evaluates the expression to determine if the complex

Considering the occurrence expression defined for the example given in Section [3.3.2.8.1,](#page-79-1) the interpreter "implements" a function *ECX(t)* which returns TRUE, if the

&& abs( TIMEX\_timeSinceLastOccurrence( t, /Example/Expression/E1 ) -

then the complex event *ECX* can occur and the expression can return TRUE.

TIMEX\_timeSinceLastOccurrence( t, /Example/Expression/E2 ) ) <= 0.0005

The expression shall only be evaluated at occurrence times of *E1* or *E2*, because only

As shown in the sketched trace in Figure [3.39](#page-88-0) the timing description events called *E1* and *E2* occur at different times. On the left hand side of this figure the two events occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E2* occurs. The result of the occurrence expression at this point in time, tevaluate respectively tE2, is TRUE. On the right hand side of this figure the two events do not occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E1* occurs. The result of the occurrence expression at this point in time,

1.000 2.000 2.500 3.000

**Figure 3.39: Trace showing various occurrences of the timing description events** *E1* **and**

Based on the several functions provided by the occurrence expression language, the

• the value of a referenced [AutosarOperationArgumentInstance](#page-84-0) at time *t*.

89 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Variable Data Prototype DE3 = 55

event has occurred.

ECX(t) =

complex event ECX occurs at time *t*:

tevaluate respectively tE1, is FALSE.

Variable Data Prototype DE3 = 55

0

E1 E2

55

*tevaluate - tE1* < 0.5 ms

*tevaluate*

Determine time since last occurrence of E1 from this point in time: *tE1 to tevaluate*

interpreter requires the following information from the system:

<span id="page-88-0"></span>Event Occurrence E*#* Event # Occurrence

*E2***, as well as the value of the variable** *DE3***.**

( TIMEX\_occurs( t, /Example/Expression/E1 )

|| TIMEX\_occurs( t, /Example/Expression/E2 ) ) && TIMEX\_value( t, /Example/Expression/ECX/avi\_DE3 ) > 3 Platform

*time* [µs]

*tevaluate*

Determine time since last occurrence of E2 from this point in time: *tE2 to tevaluate*

E2 E1

55

0.5ms < *tevaluate - tE2*

• the value of a referenced [AutosarVariableInstance](#page-84-1) at time *t*.

There are different ways to gather the required information:

fore.

network.

minated.

*t*.

variable value at time *t*.

• the occurrences of a referenced [TimingDescriptionEvent](#page-252-0) at time *t* and be-

• Model analysis and simulation: In a deterministic system environment, occurrences of [TimingDescriptionEvent](#page-252-0)s can be determined offline, for example the point in time a frame will be transmitted in the static segment of a FlexRay

• Target trace: The required information can be gathered from a running system by recording the points in time a [TimingDescriptionEvent](#page-252-0) has occurred. For example, an ECU trace for [TDEventSwcInternalBehavior](#page-60-0) may contain a marker for each point in time a [RunnableEntity](#page-239-0) is activated, started or ter-

If the interpreter has the required information as input, the different functions provided

• TIMEX\_value(t, <reference to an [AutosarVariableInstance](#page-84-1)>) returns the

• TIMEX\_value(t, <reference to an [AutosarOperationArgumentInstance](#page-84-0)>)

• TIMEX\_occurs(t, <reference to a [TimingDescriptionEvent](#page-252-0)>) returns TRUE (or 1) if the referenced event has occurred at time *t*, else it returns FALSE (or 0).

• TIMEX\_hasOccurred(t, <reference to a [TimingDescriptionEvent](#page-252-0)>) returns TRUE (or 1) if the referenced event has occurred *at least once* before or at time

• TIMEX\_timeSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-252-0)[Event](#page-252-0)>) returns the time difference between *t* and the point in time of the last

• TIMEX\_angleSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-252-0)[Event](#page-252-0)>) returns the angle difference between *t* and the point in time of the last

• TIMEX\_modeActive(t, <reference to a [TimingModeInstance](#page-36-0)>) returns TRUE (or 1) if the referenced mode is active at time *t*, else it returns FALSE (or 0).

In certain use-cases, a [TimingDescriptionEvent](#page-252-0) may reference an optional [Tim](#page-252-0)[ingDescriptionEvent](#page-252-0).[clockReference](#page-252-4) to provide a relation to an *actual* time

90 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

occurrence of the referenced event. The unit of time is seconds.

occurrence of the referenced event. The unit of angle is degree.

<span id="page-89-0"></span>**3.3.2.10 Time Base Referencing for Timing Description Events**

base, this concept is explained in section [4.2.](#page-144-0)

by the occurrence expression language can be interpreted as follows:

returns the operation argument value at time *t*.

Platform

TIMEX [TimingConstraint](#page-252-1)s may be used as functional requirements and thus can be used as a basis for testing. Or, could be used as timing guarantees, for example, in

The application of [TimingConstraint](#page-252-1)s are contextual and are applied to constrain [TimingDescriptionEvent](#page-252-0)s, [TimingDescriptionEventChain](#page-39-1)s or [Exe-](#page-221-1)

In [3.40](#page-90-3) differing sub-classes of [TimingConstraint](#page-252-1)s on [TimingDescription-](#page-39-1)[EventChain](#page-39-1)s are shown. Generally a [TimingConstraint](#page-252-1), when applied to [Tim](#page-39-1)[ingDescriptionEventChain](#page-39-1), refers to a given scope/chain context with a temporal restriction, present in most sub-classes. The remaining attributes are context specific. As the [TimingDescriptionEventChain](#page-39-1) has a semantic of a directed acyclic graph, the direction is obvious, but it matters whether a single [TimingDescription-](#page-39-1)[EventChain](#page-39-1) or a group of [TimingDescriptionEventChain](#page-39-1) are constrained.

> LatencyTimingConstraint + latencyConstraintType: LatencyConstraintTypeEnum

SynchronizationTimingConstraint + eventOccurrenceKind: EventOccurrenceKindEnum

> «enumeration» EventOccurrenceKindEnum singleOccurrence multipleOccurrences

**Figure 3.40: [TimingConstraint](#page-252-1)s on [TimingDescriptionEventChain](#page-39-1)s**

The objective of synchronization in a distributed environment is to establish and maintain a consistent time base for the interaction between different subsystems, in order to obtain correct runtime order and avoid unexpected race conditions. While mechanisms to establish synchronization need to be provided at the implementation level, the

91 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

TimingConstraint

TimingConstraint

«enumeration» LatencyConstraintTypeEnum

+tolerance

+minimum

+maximum

+nominal

0..1

0..1

0..1

0..1

 reaction age

<span id="page-90-1"></span>**3.4.1 TimingConstraints on TimingDescriptionEventChains**

[0..1]

+scope 0..1

+scope 0..\*

[0..1]

<span id="page-90-3"></span>«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

<span id="page-90-2"></span>**3.4.1.1 SynchronizationTimingConstraint**

+ synchronizationConstraintType: SynchronizationTypeEnum [0..1]

<span id="page-90-0"></span>**3.4 TimingConstraint**

[cutableEntity](#page-221-1)s.

the context of a performance specification.

TimingDescription

TimingDescriptionEventChain + isPipeliningPermitted: Boolean [0..1]

> +segment 0..\*

Platform

AUTOSAR CP R23-11

MultidimensionalTime + cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

necessity for synchronization needs to be expressed at design level. For this purpose,

A [SynchronizationTimingConstraint](#page-91-0) imposes a synchronization restriction among either the [stimulus](#page-40-0) or [response](#page-40-1) event occurrences of two or more [TimingDescriptionEventChain](#page-39-1)s. In the former case (stimulus synchronization) the referenced [TimingDescriptionEventChain](#page-39-1)s shall have the same [response](#page-40-1) event (join), or in the latter case (response synchronization) they shall have the same

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

with regard to synchronization. Two scenarios are supported:

respect to a predefined tolerance.

predefined tolerance.

given time interval.

interval are permitted.

[EventOccurrenceKind](#page-92-2)

<span id="page-91-3"></span>[SynchronizationType](#page-92-3)

<span id="page-91-2"></span>[Enum](#page-92-2)

<span id="page-91-4"></span>scope [TimingDescriptionEvent](#page-39-1) [Chain](#page-39-1)

<span id="page-91-1"></span>[Enum](#page-92-3)

*Attribute Type Mult. Kind Note*

*Note* This constraint is used to restrict the timing behavior of different, but correlated events or event chains,

• If ([synchronizationConstraintType](#page-91-1)==[responseSynchronization](#page-92-0))

• If ([synchronizationConstraintType](#page-91-1)==[stimulusSynchronization](#page-92-1))

In case the constraint is imposed on events the following two scenarios are supported:

shall occur synchronously with respect to a predefined tolerance.

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingConstraint](#page-252-1)*, *Traceable*

scopeEvent [TimingDescriptionEvent](#page-252-0) \* ref The events that are in the scope of the constraint.

<span id="page-91-5"></span>tolerance MultidimensionalTime 0..1 aggr The maximum time interval, within which the

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

responses shall occur synchronously with respect to a predefined tolerance.

**–** [TimingDescriptionEvent](#page-252-0)s: An arbitrary number of correlated events which play the role of

**–** [TimingDescriptionEventChain](#page-39-1)s: An arbitrary number of correlated event chains with a common stimulus, but different responses, where the responses shall occur synchronously with

**–** [TimingDescriptionEventChain](#page-39-1)s: An arbitrary number of correlated event chains with a

• If ([eventOccurrenceKind](#page-91-2)==singleOccurrence): any of the events shall occur only once in the

• If ([eventOccurrenceKind](#page-91-2)==multipleOccurrences): any of the events may occur more than once in the given time interval. In other words multiple occurrences of an event within the given time

**–** [TimingDescriptionEvent](#page-252-0)s:An arbitrary number of correlated events which play the role of stimuli

common response, but different stimuli, where the stimuli shall occur synchronously with respect to a

0..1 attr Indicates whether the referenced events shall occur only

occurrences) in the given time interval.

\* ref The event chains that are in the scope of the constraint.

0..1 attr Indicates whether the associated events of the

stimulus or response.

occurs.

**Table 3.54: SynchronizationTimingConstraint**

92 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

once (single occurrence) or multiple times (multiple

Mutually exclusive to [scope](#page-91-4), see ([\[constr\\_4522\]](#page-93-0))

SynchronizationTimingConstraint have a common

Mutually exclusive to [scopeEvent](#page-91-3), see ([\[constr\\_4522\]](#page-93-0)).

synchronized events shall occur. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of the referenced events

synchronization constraints are used.

*Class* **SynchronizationTimingConstraint**

<span id="page-91-0"></span>Constraint

[stimulus](#page-40-0) event (fork).

event

OccurrenceKind

synchronization ConstraintType

Platform

*Enumeration* **SynchronizationTypeEnum**

*Enumeration* **EventOccurrenceKindEnum**

*Literal Description*

Constraint

*Literal Description*

response Synchronization

stimulus Synchronization

multiple Occurrences <span id="page-92-3"></span>Constraint

*Aggregated by* [SynchronizationTimingConstraint](#page-91-0)[.synchronizationConstraintType](#page-91-1)

available in the scope of the model. **Tags:** atp.EnumerationLiteralIndex=0

available in the scope of the model. **Tags:** atp.EnumerationLiteralIndex=1

*Aggregated by* [SynchronizationTimingConstraint](#page-91-0)[.eventOccurrenceKind](#page-91-2)

**Tags:** atp.EnumerationLiteralIndex=0 singleOccurrence The referenced event shall occur only once in a given time interval.

**Tags:** atp.EnumerationLiteralIndex=1

(multiple occurrences) in the given time interval.

The parameters are shown in use in Figure [3.41](#page-93-1) and Figure [3.42.](#page-93-2)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

associated event chains shall have the same stimulus event.

associated event chains shall have the same response event.

<span id="page-92-2"></span>**Table 3.55: SynchronizationTypeEnum**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

Specifies that an event may occur more than once in a given time interval.

**Table 3.56: EventOccurrenceKindEnum**

93 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Note* Specifies the [eventOccurrenceKind](#page-91-2) for a [SynchronizationTimingConstraint](#page-91-0).

*Note* Specifies the [synchronizationConstraintType](#page-91-1) for a [SynchronizationTimingConstraint](#page-91-0).

<span id="page-92-0"></span>In case that the Synchronization Timing Constraint is specified for event chains, the response events of the associated event chains shall occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events shall occur synchronously with respect to the specified tolerance. All associated events represent the response events of a common stimulus event, even such a stimulus event is not known yet or not

<span id="page-92-1"></span>In case that the Synchronization Timing Constraint is specified for event chains, the stimulus events of the associated event chains shall occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events shall occur synchronously with respect to the specified tolerance. All associated events represent the stimulus events of a common response event, even such a response event is not known yet or not

Indicates whether the referenced events shall occur only once (single occurrence) or multiple times

Platform

Tolerance

**Figure 3.41: [SynchronizationTimingConstraint](#page-91-0) imposed on [TimingDescription-](#page-39-1)**

**Figure 3.42: [SynchronizationTimingConstraint](#page-91-0) imposed on [TimingDescription-](#page-39-1)**

An example for synchronizing on *stimuli* of [TimingDescriptionEventChain](#page-39-1)s would be an adaptive cruise control that expects data from different sensors, which

An example for synchronizing on *responses* of [TimingDescriptionEventChain](#page-39-1)s would be the blinking of different indicator lights, which shall occur (quasi) simultane-

<span id="page-93-0"></span>**[constr\_4522] [SynchronizationTimingConstraint](#page-91-0) shall either reference events or event chains** dThe [SynchronizationTimingConstraint](#page-91-0) shall either reference [TimingDescriptionEvent](#page-252-0)s or [TimingDescriptionEventChain](#page-39-1)s,

<span id="page-93-3"></span>**[constr\_4514] [SynchronizationTimingConstraint](#page-91-0) shall reference at least two event chains** dIn the case, that the [SynchronizationTimingConstraint](#page-91-0) is

94 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

shall be sampled (quasi) simultaneously with respect to a predefined tolerance.

S R3 R4 R2 R1

Tolerance

S4 S2 S3 S1

<span id="page-93-1"></span>Event Occurrence

<span id="page-93-2"></span>Event Occurrence

ously with respect to a predefined tolerance.

but not both at the same time.c*()*

**[EventChain](#page-39-1).[response](#page-40-1)**

S Stimulus Event R# Response Event

**[EventChain](#page-39-1).[stimulus](#page-40-0)**

S# Stimulus Event R Response Event R

Platform

AUTOSAR CP R23-11

*time*

*time*

<span id="page-94-1"></span>is used to specify the amount of time

imposed on [TimingDescriptionEventChain](#page-39-1)s then at least two (2) [TimingDe-](#page-39-1)

<span id="page-94-9"></span>**[constr\_4521] Specifying attribute [synchronizationConstraintType](#page-91-1)** dThe attribute [synchronizationConstraintType](#page-91-1) shall be specified if the [Synchroniza](#page-91-0)[tionTimingConstraint](#page-91-0) is imposed on [TimingDescriptionEventChain](#page-39-1)s.c*()*

A [LatencyTimingConstraint](#page-94-1) specifies a [minimum](#page-94-2) and/or [maximum](#page-94-3) time duration between the occurrence of the [stimulus](#page-40-0) and the occurrence of the corresponding [response](#page-40-1) of that [TimingDescriptionEventChain](#page-39-1). For example, this could be the time it takes for a packet of data on a bus network to get from one designated point to

<span id="page-94-8"></span>**[TPS\_TIMEX\_00004] [LatencyTimingConstraint](#page-94-1) specifies latency constraints**

that elapses between the occurrence of any two [TimingDescriptionEvent](#page-252-0)s.c*[\(RS\\_-](#page-163-2)*

In contrast to scope, a causal dependency between the [stimulus](#page-40-0) and the corresponding [response](#page-40-1) of

0..1 attr The specific type of this latency constraint.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=30

0..1 ref The event chain that defines the scope of the constraint.

stimulus and the occurrence of the corresponding response of the associated event chain.

stimulus and the occurrence of the corresponding response of the associated event chain.

stimulus and the occurrence of the corresponding response of the associated event chain.

another, or the time it takes for a function/task to be executed on a processor.

*[TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_00012,](#page-164-6) [RS\\_TIMEX\\_00015\)](#page-164-7)*

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingConstraint](#page-252-1)*, *Traceable*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint *Note* Constrains the time duration between the occurrence of the [stimulus](#page-40-0) and the occurrence of the

<span id="page-94-3"></span>maximum MultidimensionalTime 0..1 aggr The maximum latency between the occurrence of the

<span id="page-94-2"></span>minimum MultidimensionalTime 0..1 aggr The minimum latency between the occurrence of the

<span id="page-94-7"></span>nominal MultidimensionalTime 0..1 aggr The nominal latency between the occurrence of the

**Table 3.57: LatencyTimingConstraint**

95 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[scriptionEventChain](#page-39-1)s shall be referenced.c*()*

<span id="page-94-0"></span>**3.4.1.2 LatencyTimingConstraint**

*Class* **LatencyTimingConstraint**

[Enum](#page-95-0)

<span id="page-94-5"></span>scope [TimingDescriptionEvent](#page-39-1) [Chain](#page-39-1)

<span id="page-94-4"></span><sup>2</sup>A synonym for delay

latency ConstraintType

dThe element [LatencyTimingConstraint](#page-94-1)[2](#page-94-4)

the [scope](#page-94-5) is required.

<span id="page-94-6"></span>[LatencyConstraintType](#page-95-0)

*Attribute Type Mult. Kind Note*

corresponding [response](#page-40-1) of that [scope](#page-94-5).

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

Platform

*Enumeration* **LatencyConstraintTypeEnum**

pling). This is depicted in figure [3.43.](#page-95-2)

semantics has to be specified.

Task executed Task preempted Task activation

<span id="page-95-2"></span>Same data is read multiple times

tions:

equal.

Task A

Task B

Task C

*Literal Description*

*Aggregated by* [LatencyTimingConstraint](#page-94-1)[.latencyConstraintType](#page-94-6)

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

latency of the [TimingDescriptionEventChain](#page-39-1) in the [scope](#page-94-5).

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint

age The [LatencyTimingConstraint](#page-94-1) is seen from the perspective of the [response](#page-40-1) event of the

<span id="page-95-3"></span>reaction The [LatencyTimingConstraint](#page-94-1) is seen from the perspective of the [stimulus](#page-40-0) event of the

**Table 3.58: LatencyConstraintTypeEnum**

The attributes [minimum](#page-94-2), [maximum](#page-94-3), and [nominal](#page-94-7) of a [LatencyTimingConstraint](#page-94-1) can be used to define a lower and upper bound, as well as a nominal value for the

<span id="page-95-1"></span>[Example](#page-95-1): In multi-rate networks, data can get lost or get duplicated because of potential different producer and consumer periods. Data loss occurs, if the consumer's period is greater than the producer's period (under-sampling). Accordingly, data duplication occurs, if the consumer's period is smaller than the producer's period (oversam-

The application of [LatencyTimingConstraint](#page-94-1)s leads to some interesting observa-

• In systems without over- and under-sampling, *age* and *reaction* are the same. But timing constraints are implementation-independent. Thus, at specification time when the implementation is not necessarily known, the correct latency constraint

• The minimum reaction and the minimum age latency of an event chain are always

1 2 3 4 5 6 7 8 9 10 11 12 13

1 2 3 4 5 6 7 8 9 10 11 12 13

**Figure 3.43: Loss and duplication of data due to under- and oversampling.**

96 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Data flow Data is overwritten before read

1 2 3 4 5 6

<span id="page-95-0"></span>[scope](#page-94-5). Given a certain [response](#page-40-1) event, the age interval of the latest [stimulus](#page-40-0) is constrained.

[scope](#page-94-5). Given a certain [stimulus](#page-40-0) event, the reaction interval of the first [response](#page-40-1) is constrained.

*Note* Specifies the [latencyConstraintType](#page-94-6) for a [LatencyTimingConstraint](#page-94-1).

Platform

Considering under- and oversampling, two end-to-end latency semantics are of interest for automotive systems and can thus be expressed with TIMEX. These are the *age* of

The *data age timing constraint* is mainly important in control engineering, but may appear in all domains. Here the focus is from the response perspective rather than from the stimulus perspective. In other words, the assumption is that last is best, i.e., it is accepted/tolerated that a value is overwritten along the path from stimulus to response. When for example an actuator value is periodically updated, it is of importance that the corresponding input values are not too old. In this case the constrained time of

The *reaction time constraint* is utilized when the first reaction to a stimulus is of importance. This is usually the case in body electronics, but may also be the case in other domains. One example is the time it takes from a button is pressed to the light is switched on. Another example, from the chassis domain, is the time from the brake pedal is pressed until the brakes are activated. In both cases the constrained time of importance is the delay from a given stimulus to the first corresponding response.

<span id="page-96-1"></span>**[constr\_6837] Existence of [LatencyTimingConstraint](#page-94-1).[latencyConstraint-](#page-94-6)[Type](#page-94-6)** dFor each [LatencyTimingConstraint](#page-94-1), the attribute [latencyConstraint-](#page-94-6)[Type](#page-94-6) shall exist **[at the imposition time associated with the concrete](#page-162-5)**

<span id="page-96-2"></span>**[constr\_6838] Existence of [LatencyTimingConstraint](#page-94-1).[maximum](#page-94-3)** dFor each [La](#page-94-1)[tencyTimingConstraint](#page-94-1), the attribute [maximum](#page-94-3) shall exist **[at the imposition](#page-162-5) [time associated with the concrete subclass of TimingDescrip-](#page-162-5)**

<span id="page-96-3"></span>**[constr\_6839] Existence of [LatencyTimingConstraint](#page-94-1).[minimum](#page-94-2)** dFor each [La](#page-94-1)[tencyTimingConstraint](#page-94-1), the attribute [minimum](#page-94-2) shall exist **[at the imposition](#page-162-5) [time associated with the concrete subclass of TimingDescrip-](#page-162-5)**

<span id="page-96-4"></span>**[constr\_6841] Existence of [LatencyTimingConstraint](#page-94-1).[scope](#page-94-5)** dFor each [LatencyTimingConstraint](#page-94-1), the reference in the role [scope](#page-94-5) shall exist at least once **[at the imposition time associated with the concrete](#page-162-5)**

In [3.44](#page-97-0) differing sub-classes of [TimingConstraint](#page-252-1)s on [TimingDescription-](#page-252-0)[Event](#page-252-0)s are shown. Generally a [TimingConstraint](#page-252-1), when applied to [TimingDe](#page-252-0)[scriptionEvent](#page-252-0), refers to a given scope/context with a temporal restriction, present

97 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

a certain response and the *reaction* to a certain stimulus.

**[subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

**[subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

<span id="page-96-0"></span>**3.4.2 TimingConstraints on TimingDescriptionEvents**

in most sub-classes. The remaining attributes are context specific.

**[tionEvent](#page-162-5)**.c*()*

**[tionEvent](#page-162-5)**.c*()*

importance is the delay from the latest stimulus to a given response.

Platform

+upperBound 0..1

+lowerBound 0..1

+maximumDistance 0..\*

+minimumDistance 0..\*

+offset 0..\*

+patternJitter 0..1

+patternLength 0..1

+patternPeriod 0..1

+patternJitter 0..1

+patternLength 0..1

+patternPeriod 0..1

+minimumInterArrivalTime 0..1

+minimumInterArrivalTime 0..1

TimingConstraint EventTriggeringConstraint

TimingDescription TimingDescriptionEvent

PeriodicEventTriggering

BurstPatternEventTriggering + maxNumberOfOccurrences: PositiveInteger [0..1] + minNumberOfOccurrences: PositiveInteger [0..1]

ConcretePatternEventTriggering

ArbitraryEventTriggering

ConfidenceInterval + propability: Float [0..1]

+confidenceInterval 0..\*

SporadicEventTriggering

SynchronizationTimingConstraint + eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum [0..1]

> «enumeration» EventOccurrenceKindEnum

 singleOccurrence multipleOccurrences

**Figure 3.44: [TimingConstraint](#page-252-1)s on [TimingDescriptionEvent](#page-252-0)s**

98 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

TimingConstraint OffsetTimingConstraint

+target 0..1

+scopeEvent 0..\*

+source 0..1

+scope 0..1

+event 0..1

> <span id="page-97-0"></span>«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

TimingConstraint AgeConstraint

TimingConstraint

+maximum 0..1

+tolerance 0..1

+maximum 0..1

+minimum 0..1

+minimum 0..1

+period 0..1

+jitter 0..1

+period 0..1

+jitter 0..1

+minimumInterArrivalTime 0..1

+maximumInterArrivalTime 0..1

Platform

AUTOSAR CP R23-11

MultidimensionalTime

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

<span id="page-98-0"></span>**3.4.2.1 SynchronizationTimingConstraint**

known yet, or not available in the scope of the model.

defined [SynchronizationTimingConstraint](#page-91-0) on events.

*[TIMEX\\_00007,](#page-164-8) [RS\\_TIMEX\\_00008,](#page-164-9) [RS\\_TIMEX\\_00017\)](#page-164-10)*

The parameters are shown in use in Figure [3.45.](#page-98-1)

<span id="page-98-1"></span>Event Occurrence

[tionTimingConstraint](#page-91-0) is imposed on events.c*()*

E# Event #

*()*

In some cases the complete event chains are not entirely known, or not available in the scope of the model, at the point in time the timing constraint shall be specified. For this purpose, TIMEX allows the specification of synchronization constraints on events. In this case, the events referenced by the constraint are related implicitly, because they have a common stimulus (in case of constraint type [responseSynchronization](#page-92-0) or a common response (in case of constraint type [stimulusSynchronization](#page-92-1) not

At a later stage during the development, when the refined software architecture exposes the complete event chains (e.g. because the common stimulus gets known), the respective event chains shall be specified and associated with a [Synchronization-](#page-91-0)[TimingConstraint](#page-91-0) on event chains (see [3.4.1.1\)](#page-90-2) in order to refine the previously

<span id="page-98-2"></span>**[TPS\_TIMEX\_00006] [SynchronizationTimingConstraint](#page-91-0) specifies synchronicity constraints** dThe element [SynchronizationTimingConstraint](#page-91-0) is used to specify a synchronization constraint among the occurrences of two or more [TimingDescriptionEvent](#page-252-0)s.c*[\(RS\\_TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_-](#page-164-8)*

Tolerance

E1 E3 E4 E2 E5

**Figure 3.45: Parameter characterizing the Synchronization Constraint**

<span id="page-98-3"></span>**[constr\_4513] [SynchronizationTimingConstraint](#page-91-0) shall reference at least two events** dIn the case, that the [SynchronizationTimingConstraint](#page-91-0) is imposed on events then at least two (2) timing description events shall be referenced.c

<span id="page-98-4"></span>**[constr\_4520] Specifying attribute [synchronizationConstraintType](#page-91-1)** dThe attribute [synchronizationConstraintType](#page-91-1) shall be specified if the [Synchroniza-](#page-91-0)

<span id="page-98-5"></span>**[constr\_6846] Existence of [SynchronizationTimingConstraint](#page-91-0).[synchro](#page-91-1)[nizationConstraintType](#page-91-1)** dFor each [SynchronizationTimingConstraint](#page-91-0),

99 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Platform

AUTOSAR CP R23-11

*time*

the attribute [synchronizationConstraintType](#page-91-1) shall exist **[at the imposition](#page-162-5) [time associated with the concrete subclass of TimingDescrip-](#page-162-5)**

<span id="page-99-7"></span>**[constr\_6847] Existence of [SynchronizationTimingConstraint](#page-91-0).[toler](#page-91-5)[ance](#page-91-5)** dFor each [SynchronizationTimingConstraint](#page-91-0), the attribute [toler](#page-91-5)[ance](#page-91-5) shall exist **[at the imposition time associated with the concrete](#page-162-5)**

The [EventTriggeringConstraint](#page-99-2) is an abstract base class representing a number sub-classes of concrete types (patterns) of event reporting. Regardless of the concrete meta-class, the [EventTriggeringConstraint](#page-99-2) needs an [event](#page-99-3) as it's

<span id="page-99-4"></span>**[TPS\_TIMEX\_00003] [EventTriggeringConstraint](#page-99-2) specifies occurrence behavior respectively model** dThe element [EventTriggeringConstraint](#page-99-2) is an abstract meta-class to specify the particular occurrences of a given [TimingDescriptionEvent](#page-252-0).c*[\(RS\\_TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_-](#page-164-11)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

modeler as an assumption or as a requirement about the occurrence of the event.

*Subclasses* [ArbitraryEventTriggering,](#page-110-1) [BurstPatternEventTriggering,](#page-108-0) [ConcretePatternEventTriggering,](#page-105-1) [PeriodicEvent](#page-100-0)

**Table 3.59: EventTriggeringConstraint**

<span id="page-99-6"></span>**[constr\_6818] Existence of [EventTriggeringConstraint](#page-99-2).[event](#page-99-3)** dFor each [EventTriggeringConstraint](#page-99-2), the reference in the role [event](#page-99-3) shall exist **[at the imposition time associated with the concrete subclass](#page-162-5)**

<span id="page-99-5"></span>**[TPS\_TIMEX\_00010] [PeriodicEventTriggering](#page-100-0) specifies periodic occurrences of events** dThe element [PeriodicEventTriggering](#page-100-0) is used to specify

100 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingConstraint](#page-252-1)*, *Traceable*

<span id="page-99-2"></span>The occurrence behavior can only be determined when a mapping from the timing events to the implementation can be obtained. However, such an occurrence behavior can also be described by the

**[tionEvent](#page-162-5)**.c*()*

scope.

**[subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

<span id="page-99-0"></span>**3.4.2.2 EventTriggeringConstraint**

*[00006,](#page-164-11) [RS\\_TIMEX\\_00008\)](#page-164-9)*

*Class EventTriggeringConstraint* (abstract)

*Note* Describes the occurrence behavior of the referenced timing event.

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

<span id="page-99-3"></span>event [TimingDescriptionEvent](#page-252-0) 0..1 ref The referenced timing event

[Triggering,](#page-100-0) [SporadicEventTriggering](#page-104-1)

*Attribute Type Mult. Kind Note*

**[of TimingDescriptionEvent](#page-162-5)**.c*()*

<span id="page-99-1"></span>**3.4.2.2.1 PeriodicEventTriggering**

Platform

the characteristics of a [TimingDescriptionEvent](#page-252-0) which occurs periodically.c*[\(RS\\_-](#page-163-2) [TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_00006,](#page-164-11) [RS\\_TIMEX\\_00008,](#page-164-9) [RS\\_-](#page-164-7)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* Describes the behavior of an event with a strict periodic occurrence pattern, given by [period](#page-100-1).

*Base ARObject*, *[EventTriggeringConstraint](#page-99-2)*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[Timing](#page-252-1)*

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter

AND ∀n : tn+1 − t<sup>n</sup> ≤ minimumInterArrivalT ime

<span id="page-100-0"></span>Additionally, it is possible to soften the strictness of the periodic occurrence behavior by specifying a

**Tags:** xml.sequenceOffset=20

properties of the constraint. **Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=30

of the event.

[period](#page-100-1) minus the [jitter](#page-100-2), then the

consecutive occurrences of the associated event. If the [minimumInterArrivalTime](#page-100-3) is less than the

[minimumInterArrivalTime](#page-100-3) has no effect on the

[jitter](#page-100-2), so that there can be a deviation from the [period](#page-100-1) up to the size of the [jitter](#page-100-2).

<span id="page-100-2"></span>jitter MultidimensionalTime 0..1 aggr The maximum deviation of the periodic event occurrence.

<span id="page-100-1"></span>period MultidimensionalTime 0..1 aggr The periodic distance between subsequent occurrences

**Table 3.60: PeriodicEventTriggering**

Let t<sup>n</sup> be the point-in-time of the n-th occurrence of the event. A [PeriodicEvent-](#page-100-0)[Triggering](#page-100-0) Constraint is satisfied if, and only if, at least one reference point-in-time treference exists such that for every occurrence of the event at t<sup>n</sup> the following holds true:

and for all of those event occurrences the minimum distance shall be less than or equal

Figure [3.46](#page-101-0) illustrates the parameters of the [PeriodicEventTriggering](#page-100-0). The upper part of this figure shows the case that the value of [jitter](#page-100-2) is less than the value of the parameter [period](#page-100-1); whereas the lower part of this figure shows the

101 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

∃treference | ∀n : treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter

<span id="page-100-3"></span>MultidimensionalTime 0..1 aggr The minimum time distance between subsequent

*[TIMEX\\_00015\)](#page-164-7)*

minimumInter ArrivalTime

*Class* **PeriodicEventTriggering**

to [minimumInterArrivalTime](#page-100-3).

[jitter](#page-100-2) ≥ [period](#page-100-1).

*[Constraint](#page-252-1)*, *Traceable*

*Attribute Type Mult. Kind Note*

Platform

Jitter

Period

Period

Jitter

*n + 1 n + 2*

*n + 1 n + 2*

Jitter

*n*

<span id="page-101-0"></span>Minimum Inter Arrival Time

**Figure 3.46: Parameters characterizing the [PeriodicEventTriggering](#page-100-0)**

<span id="page-101-1"></span>[Example](#page-101-1): A [PeriodicEventTriggering](#page-100-0) Constraint is specified with the following parameters: [period=](#page-100-1)6ms and [jitter=](#page-100-2)2ms. In other words, one imposes a timing constraint on an event to occur every 6ms and specifies that a deviation of 2ms is

In addition, it is assumed that the [minimumInterArrivalTime=](#page-100-3)1ms and therefore has no impact on the timing of the event's occurrences. This timing constraint is shown in Figure [3.47.](#page-101-2) The repeating gray-colored rectangles in this figure indicate the time intervals during which the event may occur; i.e. they demarcate the subsequent time

**Figure 3.47: Example of a [PeriodicEventTriggering](#page-100-0) Constraint**

The following figures show various event occurrences recorded during the observation of a system subject to analysis. The time interval for the observation is given by tend−observation − tstart−observation. In the given [example](#page-101-1), the system is observed for a

The subsequent event occurrences shown in Figure [3.48](#page-102-0) satisfy the given [Peri](#page-100-0)[odicEventTriggering](#page-100-0) constraint, because all occurrences of the event observed

102 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Event Occurrence

tolerable.

Jitter

*n*

Period

Period

intervals the event is expected to occur.

<span id="page-101-2"></span>Jitter

Period

period of 33.6ms.

Jitter

Minimum Inter Arrival Time

Platform

*time*

*time*

*time*

Jitter Period

during the observation time interval happen in their corresponding time interval given

*1 2 3 4 5 6 7*

*tstart observation tend observation*

**Figure 3.48: Event occurrences satisfying the given [PeriodicEventTriggering](#page-100-0) Con-**

The subsequent event occurrences shown in Figure [3.49](#page-102-1) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-100-1) and [jitter](#page-100-2). In contrast to the example shown in Figure [3.48](#page-102-0) the reference point-in-

*1 2 3 4 5 6 7*

*tstart observation tend observation*

**straint shown in the [example](#page-101-1), but with another reference point-in-time** treference**.**

**Figure 3.49: Event occurrences satisfying the given [PeriodicEventTriggering](#page-100-0) Con-**

The subsequent event occurrences shown in Figure [3.50](#page-103-0) violate the given [Peri](#page-100-0)[odicEventTriggering](#page-100-0) constraint, because the fifth occurrence of the event does not happen in its corresponding time interval given by [period](#page-100-1) and [jitter](#page-100-2). In other words, there does not exist a reference point-in-time that ensures that all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-100-1) and [jitter](#page-100-2). This results in a violation of the pa-

103 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-102-1"></span>Time Interval Observation Event Occurrence *n* 2 Time Units

<span id="page-102-0"></span>Time Interval Observation Event Occurrence *n* 2 Time Units

by [period](#page-100-1) and [jitter](#page-100-2).

Period

**straint shown in the [example](#page-101-1)**

time is another one.

Period

rameters [period](#page-100-1) and [jitter](#page-100-2).

Jitter

*treference*

Jitter

*treference*

Platform

*time*

*time*

*1 2 3 4 5 6*

*tstart observation tend observation*

**Figure 3.50: Event occurrences violating the given [PeriodicEventTriggering](#page-100-0) Con-**

The subsequent event occurrences shown in Figure [3.51](#page-103-1) violate the given periodic event triggering constraint, because the fourth occurrence of the event does not happen in its corresponding time interval given by [period](#page-100-1) and [jitter](#page-100-2). In other words, the fourth occurrence of the event happens in the time interval the fifth occurrence of

*1 2 3 4 5 6 7*

*tstart observation tend observation*

**Figure 3.51: Event occurrences satisfying the given [PeriodicEventTriggering](#page-100-0) Con-**

<span id="page-103-2"></span>**[constr\_4543] Maximum value of [minimumInterArrivalTime](#page-100-3)** dThe [minimu-](#page-100-3)

<span id="page-103-3"></span>**[constr\_6819] Existence of [PeriodicEventTriggering](#page-100-0).[jitter](#page-100-2)** dFor each [Pe](#page-100-0)[riodicEventTriggering](#page-100-0), the attribute [jitter](#page-100-2) shall exist **[at the imposition](#page-162-5) [time associated with the concrete subclass of TimingDescrip-](#page-162-5)**

<span id="page-103-4"></span>**[constr\_6820] Existence of [PeriodicEventTriggering](#page-100-0).[minimumInterAr](#page-100-3)[rivalTime](#page-100-3)** dFor each [PeriodicEventTriggering](#page-100-0), the attribute [minimumInter-](#page-100-3)[ArrivalTime](#page-100-3) shall exist **[at the imposition time associated with the](#page-162-5)**

104 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-103-0"></span>Time Interval Observation Event Occurrence *n* 2 Time Units

**straint shown in the example at the beginning of this subsection.**

the event happens and therefore violates the specified [jitter](#page-100-2).

<span id="page-103-1"></span>Time Interval Observation Event Occurrence *n* 2 Time Units

**[concrete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

[mInterArrivalTime](#page-100-3) shall be ≤ the [period](#page-100-1).c*()*

Jitter

*treference*

Period

Period

**straint shown in the [example](#page-101-1)**

Jitter

*treference*

**[tionEvent](#page-162-5)**.c*()*

Platform

*time*

*time*

AUTOSAR CP R23-11

*7*

<span id="page-104-5"></span>**[constr\_6821] Existence of [PeriodicEventTriggering](#page-100-0).[period](#page-100-1)** dFor each [Pe](#page-100-0)[riodicEventTriggering](#page-100-0), the attribute [period](#page-100-1) shall exist **[at the imposition](#page-162-5) [time associated with the concrete subclass of TimingDescrip-](#page-162-5)**

In contrast to a [PeriodicEventTriggering](#page-100-0), a [SporadicEventTriggering](#page-104-1) permits events which may not necessarily occur. It adds one additional parameter: the [maximumInterArrivalTime](#page-104-2) to specify the largest possible time distance between

<span id="page-104-4"></span>**[TPS\_TIMEX\_00011] [SporadicEventTriggering](#page-104-1) specifies sporadic occurrences of events** dThe element [SporadicEventTriggering](#page-104-1) is used to specify the characteristics of a [TimingDescriptionEvent](#page-252-0) which occurs sporadically.c*[\(RS\\_-](#page-163-2)*

*[TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_00006,](#page-164-11) [RS\\_TIMEX\\_00008\)](#page-164-9)*

*Note* Describes the behavior of an event which occurs occasionally or singularly.

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

jitter MultidimensionalTime 0..1 aggr The maximum devation of the sporadic event occurrence.

period MultidimensionalTime 0..1 aggr The periodic distance between subsequent occurrences

**Table 3.61: SporadicEventTriggering**

105 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-104-2"></span>MultidimensionalTime 0..1 aggr The maximum time distance between two consecutive

<span id="page-104-3"></span>MultidimensionalTime 0..1 aggr The minimum time distance between two consecutive

of the event.

Jitter=max |nthPeriod - standardPeriod|

(subsequent) occurrences of the associated event.

(subsequent) occurrences of the associated event.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=40

*Base ARObject*, *[EventTriggeringConstraint](#page-99-2)*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[Timing](#page-252-1)*

**[tionEvent](#page-162-5)**.c*()*

maximumInter ArrivalTime

minimumInter ArrivalTime

<span id="page-104-0"></span>**3.4.2.2.2 SporadicEventTriggering**

*Class* **SporadicEventTriggering**

<span id="page-104-1"></span>*[Constraint](#page-252-1)*, *Traceable*

*Attribute Type Mult. Kind Note*

two [TimingDescriptionEvent](#page-252-0) occurrences.

Platform

Period

*n+2*

Jitter

**Figure 3.52: Parameters characterizing the [SporadicEventTriggering](#page-104-1) Constraint**

<span id="page-105-3"></span>**[constr\_6822] Existence of [SporadicEventTriggering](#page-104-1).[maximumInterAr](#page-104-2)[rivalTime](#page-104-2)** dFor each [SporadicEventTriggering](#page-104-1), the attribute [maximumInter-](#page-104-2)[ArrivalTime](#page-104-2) shall exist **[at the imposition time associated with the](#page-162-5)**

<span id="page-105-4"></span>**[constr\_6823] Existence of [SporadicEventTriggering](#page-104-1).[minimumInterAr](#page-104-3)[rivalTime](#page-104-3)** dFor each [SporadicEventTriggering](#page-104-1), the attribute [minimumInter-](#page-104-3)[ArrivalTime](#page-104-3) shall exist **[at the imposition time associated with the](#page-162-5)**

<span id="page-105-2"></span>**[TPS\_TIMEX\_00012] [ConcretePatternEventTriggering](#page-105-1) specifies concrete pattern of occurrences of events** dThe element [ConcretePatternEventTrig](#page-105-1)[gering](#page-105-1) is used to specify the characteristics of a [TimingDescriptionEvent](#page-252-0) which occurs as a concrete pattern.c*[\(RS\\_TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_-](#page-164-11)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

<span id="page-105-1"></span>5

106 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Base ARObject*, *[EventTriggeringConstraint](#page-99-2)*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[Timing](#page-252-1)*

*Note* Describes the behavior of an event that occurs according to a precisely known pattern.

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

Min IAT

Max IAT

Event Occurrence

Min IAT

Max IAT

*n n+1 n+1*

Jitter

Period

Min IAT Minimum Inter-Arrival Time Max IAT Maximum Inter-Arrival Time

**[concrete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

**[concrete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

<span id="page-105-0"></span>**3.4.2.2.3 ConcretePatternEventTriggering**

*[00006,](#page-164-11) [RS\\_TIMEX\\_00008\)](#page-164-9)*

*Class* **ConcretePatternEventTriggering**

*[Constraint](#page-252-1)*, *Traceable*

*Attribute Type Mult. Kind Note*

Platform

*time*

specified time interval. A list of point-in-times in the time interval given by the parameter patternLength at which

point from the beginning of the given period. This parameter is only applicable in conjunction with the

repeatedly occurs. The event occurs at concrete points in

*time*

4

the event occurs.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=10 xml.typeElement=false

parameter [patternPeriod](#page-106-0).

time within the given time interval. **Tags:** xml.sequenceOffset=20

repetitions of the given concrete pattern.

**Tags:**

<span id="page-106-3"></span>offset MultidimensionalTime \* aggr The offset for each occurrence of the event in the

<span id="page-106-4"></span>patternJitter MultidimensionalTime 0..1 aggr The maximum deviation of the time interval's starting

<span id="page-106-2"></span>patternLength MultidimensionalTime 0..1 aggr The duration of the time interval within which the event

<span id="page-106-0"></span>patternPeriod MultidimensionalTime 0..1 aggr The time distance between the beginnings of subsequent

**Table 3.62: ConcretePatternEventTriggering**

Figure [3.53](#page-106-1) and Figure [3.54](#page-107-1) illustrate the parameters of the [ConcretePattern-](#page-105-1)

Pattern Length

**Figure 3.53: Parameters characterizing the [ConcretePatternEventTriggering](#page-105-1) Con-**

107 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Class* **ConcretePatternEventTriggering**

[EventTriggering](#page-105-1) in use.

Offset #1

Offset #2

Offset #3

Offset #4

Offset #5

Offset #*n-1*

Offset #*n*

**straint**

<span id="page-106-1"></span>Event Occurrence

Platform

Pattern Length

Pattern Length

<span id="page-107-1"></span>Pattern Jitter

**straint when periodically repeated**

**[of TimingDescriptionEvent](#page-162-5)**.c*()*

*[00006,](#page-164-11) [RS\\_TIMEX\\_00008\)](#page-164-9)*

<span id="page-107-0"></span>**3.4.2.2.4 BurstPatternEventTriggering**

[patternPeriod](#page-106-0).c*()*

Pattern Period

**Figure 3.54: Parameters characterizing the [ConcretePatternEventTriggering](#page-105-1) Con-**

<span id="page-107-4"></span>**[constr\_4519] Specifying [patternLength](#page-106-2)** dThe [patternLength](#page-106-2) shall be specified

<span id="page-107-3"></span>**[constr\_4544] Specifying [patternLength](#page-106-2), [patternJitter](#page-106-4) and [pattern-](#page-106-0)[Period](#page-106-0)** dThe [patternLength](#page-106-2), [patternJitter](#page-106-4) and [patternPeriod](#page-106-0) shall be specified such that the following holds: [patternLength](#page-106-2) + [patternJitter](#page-106-4) <

<span id="page-107-5"></span>**[constr\_6824] Existence of [ConcretePatternEventTriggering](#page-105-1).[pattern-](#page-106-2)[Length](#page-106-2)** dFor each [ConcretePatternEventTriggering](#page-105-1), the attribute [pattern-](#page-106-2)[Length](#page-106-2) shall exist **[at the imposition time associated with the con-](#page-162-5)**

<span id="page-107-6"></span>**[constr\_6898] Existence of [ConcretePatternEventTriggering](#page-105-1).[offset](#page-106-3)** dFor each [ConcretePatternEventTriggering](#page-105-1), the attribute [offset](#page-106-3) shall exist **[at the imposition time associated with the concrete subclass](#page-162-5)**

<span id="page-107-2"></span>**[TPS\_TIMEX\_00013] [BurstPatternEventTriggering](#page-108-0) specifies burst of occurrences of events** dThe element [BurstPatternEventTriggering](#page-108-0) is used to specify the characteristics of a burst of occurrences of one and the same [TimingDescriptionEvent](#page-252-0).c*[\(RS\\_TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_-](#page-164-11)*

108 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

such that the following holds: 0 ≤ max([offset](#page-106-3)) ≤ [patternLength](#page-106-2).c*()*

**[crete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

Offset #1 Offset #2 Offset #3 Offset #4 Offset #5 Offset #*n-1* Offset #*n*

Platform

*time*

AUTOSAR CP R23-11

Event Occurrence

given time interval. The event may never occur, or may

occurrences of the event within the given time interval.

point from the beginning of the given period. This parameter is only applicable in conjunction with the

repeatedly occurs. The event occurs at arbitrary points in

[maxNumberOfOccurrences](#page-108-1). If the parameter [minNumberOfOccurrences](#page-108-2) is specified then the event occurs at least the number of times specified by [minNumberOfOccurrences](#page-108-2) and at maximum by

*Class* **BurstPatternEventTriggering**

maxNumberOf Occurrences

minimumInter ArrivalTime

minNumberOf Occurrences

[Triggering](#page-108-0) in use.

*[Constraint](#page-252-1)*, *Traceable*

*Attribute Type Mult. Kind Note*

<span id="page-108-0"></span>to model a worst case activation scenario.

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* Describes the maximum number of occurrences of the same event in a given time interval. Typically used

*Base ARObject*, *[EventTriggeringConstraint](#page-99-2)*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[Timing](#page-252-1)*

<span id="page-108-1"></span>PositiveInteger 0..1 attr The maximum number of event occurrences within the

<span id="page-108-4"></span>MultidimensionalTime 0..1 aggr Specifies the minimum distance between subsequent

<span id="page-108-2"></span>PositiveInteger 0..1 attr The minimum number of event occurrences within the

<span id="page-108-6"></span>patternJitter MultidimensionalTime 0..1 aggr The maximum deviation of the time interval's starting

<span id="page-108-5"></span>patternLength MultidimensionalTime 0..1 aggr The duration of the time interval within which the event

<span id="page-108-3"></span>patternPeriod MultidimensionalTime 0..1 aggr The time distance between the beginnings of subsequent

**Table 3.63: BurstPatternEventTriggering**

Figure [3.55](#page-109-0) and Figure [3.56](#page-109-1) illustrate the parameters of the [BurstPatternEvent-](#page-108-0)

109 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

given time interval.

occur N times between 1 and

[maxNumberOfOccurrences](#page-108-1).

**Tags:** xml.sequenceOffset=10

parameter [patternPeriod](#page-108-3)

time within the given time interval.

repetitions of the given burst pattern.

Platform

<span id="page-109-0"></span>Event Occurrence

Pattern Length Pattern Period

> Minimum Inter Arrival Time

Maximum Number of Occurrences = 7

**straint**

<span id="page-109-1"></span>Event Occurrence

**straint when periodically repeated**

Pattern Jitter

Maximum Number of Occurrences = 7

Minimum Number of Occurrences = 5 (optional)

Pattern Length

Pattern Length

**Figure 3.55: Parameters characterizing the [BurstPatternEventTriggering](#page-108-0) Con-**

**Figure 3.56: Parameters characterizing the [BurstPatternEventTriggering](#page-108-0) Con-**

<span id="page-109-2"></span>**[constr\_4505] Specifying minimum and maximum number of occurrences** dThe minimum and maximum number of occurrences shall be specified such that the follow-

110 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

ing holds: 0 ≤ [minNumberOfOccurrences](#page-108-2) ≤ [maxNumberOfOccurrences](#page-108-1).c*()*

Minimum Inter Arrival Time

Minimum Inter Arrival Time

Minimum Number of Occurrences = 5

Pattern Length

Pattern Period

Platform

AUTOSAR CP R23-11

*time*

*time*

*time*

<span id="page-110-4"></span>**[constr\_4506] Specifying minimum inter-arrival time and pattern length** dThe [minimumInterArrivalTime](#page-108-4) and [patternLength](#page-108-5) shall be specified such that the

<span id="page-110-5"></span>**[constr\_4507] Specifying pattern length, pattern jitter and patter period** dThe [patternLength](#page-108-5), [patternJitter](#page-108-6) and [patternPeriod](#page-108-3) shall be specified such that the following holds: [patternLength](#page-108-5) + [patternJitter](#page-108-6) < [patternPeriod](#page-108-3).c*()*

<span id="page-110-6"></span>**[constr\_6825] Existence of [BurstPatternEventTriggering](#page-108-0).[maxNumberOfOc](#page-108-1)[currences](#page-108-1)** dFor each [BurstPatternEventTriggering](#page-108-0), the attribute [maxNum](#page-108-1)[berOfOccurrences](#page-108-1) shall exist **[at the imposition time associated with](#page-162-5)**

<span id="page-110-7"></span>**[constr\_6826] Existence of [BurstPatternEventTriggering](#page-108-0).[minimumInter-](#page-108-4)[ArrivalTime](#page-108-4)** dFor each [BurstPatternEventTriggering](#page-108-0), the attribute [minimu](#page-108-4)[mInterArrivalTime](#page-108-4) shall exist **[at the imposition time associated with](#page-162-5)**

<span id="page-110-8"></span>**[constr\_6827] Existence of [BurstPatternEventTriggering](#page-108-0).[patternLength](#page-108-5)** dFor each [BurstPatternEventTriggering](#page-108-0), the attribute [patternLength](#page-108-5) shall exist **[at the imposition time associated with the concrete](#page-162-5)**

In contrast to the [ConcretePatternEventTriggering](#page-105-1), this event triggering is not as strict to the occurrence of an event, but generally describes event occurrences.

<span id="page-110-3"></span>**[TPS\_TIMEX\_00014] [ArbitraryEventTriggering](#page-110-1) specifies arbitrary occurrences of an event** dThe element [ArbitraryEventTriggering](#page-110-1) is used to specify the characteristics of a [TimingDescriptionEvent](#page-252-0) which occurs arbitrarily.c*[\(RS\\_-](#page-163-2)*

*[TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_00006,](#page-164-11) [RS\\_TIMEX\\_00008\)](#page-164-9)*

*Note* Describes that an event occurs occasionally, singly, irregularly or randomly.

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

tools (background debugger, trace analyzer, etc.) during system runtime. *Base ARObject*, *[EventTriggeringConstraint](#page-99-2)*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[Timing](#page-252-1)*

[ConfidenceInterval](#page-111-0) \* aggr List of confidence intervals.

5

111 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-110-1"></span>The primary purpose of this event triggering is to abstract event occurrences captured by data acquisition

**Tags:** xml.sequenceOffset=30

following holds: 0 < [minimumInterArrivalTime](#page-108-4) ≤ [patternLength](#page-108-5).c*()*

**[the concrete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

**[the concrete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

**[subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

<span id="page-110-0"></span>**3.4.2.2.5 ArbitraryEventTriggering**

*Class* **ArbitraryEventTriggering**

<span id="page-110-2"></span>confidence Interval

*[Constraint](#page-252-1)*, *Traceable*

*Attribute Type Mult. Kind Note*

Platform

that can be observed for a sample of n+1 event

that can be observed for a sample of n+1 event

This is an array with an identical number of elements as

This is an array with an identical number of elements as

4

MultidimensionalTime \* aggr The nth array element describes the maximum distance

**Tags:**

MultidimensionalTime \* aggr The nth array element describes the minimum distance

**Tags:**

<span id="page-111-0"></span>**Table 3.64: ArbitraryEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* Additionally to the list of measured distances of event occurrences, a confidence interval can be specified for the expected distance of two consecutive event occurrences with a given probability.

<span id="page-111-3"></span>lowerBound MultidimensionalTime 0..1 aggr The lower bound of the expected distance of two

<span id="page-111-5"></span>upperBound MultidimensionalTime 0..1 aggr The upper bound of the expected distance of two

<span id="page-111-4"></span>propability [Float](#page-222-1) 0..1 attr The probability for the measured lower and upper bound

**Table 3.65: ConfidenceInterval**

Figure [3.57](#page-112-1) illustrates the parameters of the [ArbitraryEventTriggering](#page-110-1) in use.

112 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

occurrences.

occurrences.

for the minimumDistance.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=20 xml.typeElement=false

for the maximumDistance.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=10 xml.typeElement=false

consecutive event occurrences.

consecutive event occurrences.

of the confidence interval.

*Class* **ArbitraryEventTriggering**

*Class* **ConfidenceInterval**

*Aggregated by* [ArbitraryEventTriggering](#page-110-1)[.confidenceInterval](#page-110-2)

*Attribute Type Mult. Kind Note*

*Base ARObject*

<span id="page-111-2"></span>maximum Distance

<span id="page-111-1"></span>minimum Distance

Platform

max Δ 2 min Δ 2

max Δ 3 min Δ 3

max Δ 5 min Δ 5

Event Occurrence

**[tionEvent](#page-162-5)**.c*()*

**[tionEvent](#page-162-5)**.c*()*

**[tionEvent](#page-162-5)**.c*()*

and the target.

<span id="page-112-0"></span>**3.4.2.3 OffsetTimingConstraint**

the event E and n = {2, 3, 4, ...}

<span id="page-112-1"></span>the event E and n = {2, 3, 4, ...}

Least minimum inter-arrival time between *n* subsequent occurrences of

min Δ 4 max Δ 4 min Δ 4

Major maximum inter-arrival time between *n* subsequent occurrences of

**[the concrete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

**[the concrete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

**Figure 3.57: Parameters characterizing the [ArbitraryEventTriggering](#page-110-1) Constraint**

<span id="page-112-2"></span>**[constr\_6828] Existence of [ArbitraryEventTriggering](#page-110-1).[minimumDistance](#page-111-1)** dFor each [ArbitraryEventTriggering](#page-110-1), the reference in the role [minimumDis](#page-111-1)[tance](#page-111-1) shall exist at least once **[at the imposition time associated with](#page-162-5)**

<span id="page-112-3"></span>**[constr\_6829] Existence of [ArbitraryEventTriggering](#page-110-1).[maximumDistance](#page-111-2)** dFor each [ArbitraryEventTriggering](#page-110-1), the reference in the role [maximumDis](#page-111-2)[tance](#page-111-2) shall exist at least once **[at the imposition time associated with](#page-162-5)**

<span id="page-112-4"></span>**[constr\_6830] Existence of [ConfidenceInterval](#page-111-0).[lowerBound](#page-111-3)** dFor each [ConfidenceInterval](#page-111-0), the attribute [lowerBound](#page-111-3) shall exist **[at the imposition](#page-162-5) [time associated with the concrete subclass of TimingDescrip-](#page-162-5)**

<span id="page-112-5"></span>**[constr\_6831] Existence of [ConfidenceInterval](#page-111-0).[propability](#page-111-4)** dFor each [Con](#page-111-0)[fidenceInterval](#page-111-0), the attribute [propability](#page-111-4) shall exist **[at the imposition](#page-162-5) [time associated with the concrete subclass of TimingDescrip-](#page-162-5)**

<span id="page-112-6"></span>**[constr\_6832] Existence of [ConfidenceInterval](#page-111-0).[upperBound](#page-111-5)** dFor each [ConfidenceInterval](#page-111-0), the attribute [upperBound](#page-111-5) shall exist **[at the imposition](#page-162-5) [time associated with the concrete subclass of TimingDescrip-](#page-162-5)**

An [OffsetTimingConstraint](#page-113-0) bounds the time offset between the occurrence of two timing events, without requiring a direct functional dependency between the source

113 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

min ∆*n*

max ∆*n*

Platform

*time*

This constraint type is frequently used in combination with the timing event [TDE](#page-70-2)[ventCycleStart](#page-70-2) as source. In this case, the target event (e.g. the start of a [RunnableEntity](#page-239-0)) is in most of the cases functional independent from the the source

<span id="page-113-5"></span>**[TPS\_TIMEX\_00015] [OffsetTimingConstraint](#page-113-0) specifies offset between occurrences of events** dThe element [OffsetTimingConstraint](#page-113-0) is used to specify an offset between the occurrences of two [TimingDescriptionEvent](#page-252-0)s.c*[\(RS\\_TIMEX\\_-](#page-163-2)*

*Note* Bounds the time offset between the occurrence of two timing events, without requiring a direct functional

If the [target](#page-113-2) event occurs, it is expected to occur earliest with the [minimum](#page-113-3), and latest with the

after the occurrence of the source event.

**Tags:** xml.sequenceOffset=20

synchronized with.

the source event.

the occurrence of the source event. **Tags:** xml.sequenceOffset=10

Note: not every [source](#page-113-1) event occurrence shall be followed by a [target](#page-113-2) event occurrence. In contrast to [LatencyTimingConstraint](#page-94-1), there shall not necessarily be a causal dependency

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::OffsetConstraint

[maximum](#page-113-4) offset relatively after the occurrence of the [source](#page-113-1) event.

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingConstraint](#page-252-1)*, *Traceable*

<span id="page-113-4"></span>maximum MultidimensionalTime 0..1 aggr The maximum offset the target event occurs relatively

<span id="page-113-3"></span>minimum MultidimensionalTime 0..1 aggr The mimum offset the target event occurs relatively after

<span id="page-113-2"></span>target [TimingDescriptionEvent](#page-252-0) 0..1 ref The timing event which is expected to occur timely after

**Table 3.66: OffsetTimingConstraint**

<span id="page-113-6"></span>**[constr\_6842] Existence of [OffsetTimingConstraint](#page-113-0).[maximum](#page-113-4)** dFor each [Off](#page-113-0)[setTimingConstraint](#page-113-0), the attribute [maximum](#page-113-4) shall exist **[at the imposition](#page-162-5) [time associated with the concrete subclass of TimingDescrip-](#page-162-5)**

<span id="page-113-7"></span>**[constr\_6843] Existence of [OffsetTimingConstraint](#page-113-0).[minimum](#page-113-3)** dFor each [Off](#page-113-0)[setTimingConstraint](#page-113-0), the attribute [minimum](#page-113-3) shall exist **[at the imposition](#page-162-5) [time associated with the concrete subclass of TimingDescrip-](#page-162-5)**

<span id="page-113-8"></span>**[constr\_6844] Existence of [OffsetTimingConstraint](#page-113-0).[source](#page-113-1)** dFor each [OffsetTimingConstraint](#page-113-0), the reference in the role [source](#page-113-1) shall exist at least once **[at the imposition time associated with the concrete](#page-162-5)**

<span id="page-113-9"></span>**[constr\_6845] Existence of [OffsetTimingConstraint](#page-113-0).[target](#page-113-2)** dFor each [OffsetTimingConstraint](#page-113-0), the reference in the role [target](#page-113-2) shall exist

114 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-113-1"></span>source [TimingDescriptionEvent](#page-252-0) 0..1 ref The timing event that the target event is to be

<span id="page-113-0"></span>dependency between the [source](#page-113-1) and the [target](#page-113-2).

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

between the [source](#page-113-1) and [target](#page-113-2) event.

*Attribute Type Mult. Kind Note*

**[subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

*[00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_00008\)](#page-164-9)*

*Class* **OffsetTimingConstraint**

event.

**[tionEvent](#page-162-5)**.c*()*

**[tionEvent](#page-162-5)**.c*()*

Platform

at least once **[at the imposition time associated with the concrete](#page-162-5)**

Sometimes it is necessary to specify the age of data, when it arrives at a SWC on its required port with [SenderReceiverInterface](#page-243-1). If the sender of the data is known, a [TimingDescriptionEventChain](#page-39-1) can be defined from the sender to the receiver port and a [LatencyTimingConstraint](#page-94-1) with *age* semantics represents the specification of the data age. However, the actual sender of the data may not be known, in which case the definition of a [TimingDescriptionEventChain](#page-39-1) is not possible.

Typically, the [AgeConstraint](#page-114-0) restricts the time interval between the physical creation of data by the corresponding sender and the availability of the data in the receiver. The scope of an [AgeConstraint](#page-114-0) is a [TDEventVariableDataPrototype](#page-52-1). Every time the scoped event occurs, the [VariableDataPrototype](#page-255-0) shall have the specified data

At a later stage during the development, when the refined software architecture exposes the relation between the actual sender of the data and the receiver, an event chain between the sending and receiving point in time shall be defined and associated with a [LatencyTimingConstraint](#page-94-1) (see [3.4.1.2\)](#page-94-0) in order to refine the previous

<span id="page-114-5"></span>**[TPS\_TIMEX\_00005] Semantics of an [AgeConstraint](#page-114-0)** d[AgeConstraint](#page-114-0) is used to specify a lower (minimum) and upper (maximum) bounded tolerance for a received [VariableDataPrototype](#page-255-0) or [Trigger](#page-254-2).c*[\(RS\\_TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00009\)](#page-164-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::AgeConstraint

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingConstraint](#page-252-1)*, *Traceable*

<span id="page-114-4"></span>maximum MultidimensionalTime 0..1 aggr The received event referenced by [scope](#page-114-2) should not

<span id="page-114-3"></span>minimum MultidimensionalTime 0..1 aggr The received event referenced by [scope](#page-114-2) should not

**Table 3.67: AgeConstraint**

<span id="page-114-6"></span>**[constr\_4504] Restriction of the [scope](#page-114-2) of an [AgeConstraint](#page-114-0)** dAn [AgeCon-](#page-114-0)

• [TDEventVariableDataPrototype](#page-52-1).[tdEventVariableDataPrototype-](#page-53-2)

115 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-114-2"></span>scope [TimingDescriptionEvent](#page-252-0) 0..1 ref [TimingDescriptionEvent](#page-252-0) to be constrained.

• [TDEventTrigger](#page-57-0).[tdEventTriggerType](#page-57-2)==[triggerActivated](#page-58-2)

exceed this upper bound.

precede this lower bound.

*Note* Constrains the [scope](#page-114-2) by a [minimum](#page-114-3) and [maximum](#page-114-4) time boundary.

[Type](#page-53-2)==[variableDataPrototypeReceived](#page-53-4)

*Attribute Type Mult. Kind Note*

[straint](#page-114-0) may only reference either a:

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

**[subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

<span id="page-114-1"></span>**3.4.2.4 AgeConstraint**

defined age constraint.

<span id="page-114-0"></span>*Class* **AgeConstraint**

age.

Platform

in the role [scope](#page-114-2), **[at the imposition time associated with the con-](#page-162-5)**

Since an [AgeConstraint](#page-114-0) is intended to be used only in those scenarios without a sending context it is prudent to restrict it to the receiving side context of the intended sub-class of [TimingDescriptionEvent](#page-252-0) and further constrain the referenced port

<span id="page-115-1"></span>**[constr\_6914]**{DRAFT} **Restriction of the [port](#page-51-6) context of an [AgeCon](#page-114-0)[straint](#page-114-0)** dAn [AgeConstraint](#page-114-0).[scope](#page-114-2).[port](#page-51-6) shall reference only sub-classes of [AbstractRequiredPortPrototype](#page-203-0) **[at the imposition time associated](#page-162-5)**

TIMEX provides the means to specify constraints on [ExecutableEntity](#page-221-1)s around execution order or an execution time etc. In contrast to the constraints on single events or event chains, the approach is a little different and is tied together with the use-cases e.g. [4.1,](#page-132-1) where several types of constraints are applied depending on the configuration.

116 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**[with the concrete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

**[crete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

context to receiver side [PortPrototype](#page-235-0)s.

<span id="page-115-0"></span>**3.4.3 TimingConstraints on ExecutableEntities**

In this chapter, the general modeling is explained.

Platform

TimingDescriptionEventChain

+base 0..1 {redefines atpBase}

+segment 0..\*

«atpDerived»

TimingConstraint

EOCExecutableEntityRefAbstract

+directSuccessor 0..\*

EOCExecutableEntityRefGroup + letDataExchangeParadigm: LetDataExchangeParadigmEnum

+nestedElement 0..\* {ordered}

[0..1] + maxCycleRepetitions: PositiveInteger [0..1] + maxCycles: Integer [0..1] + maxSlots: Integer [0..1] + maxSlotsPerCycle: PositiveInteger

EOCExecutableEntityRef EOCEventRef

[0..1]

 intraLetEOC interLetOnly

> «enumeration» ExecutionTimeTypeEnum

«enumeration» LetDataExchangeParadigmEnum

«enumeration» ExecutionOrderConstraintTypeEnum

ComponentInCompositionInstanceRef

 net gross

+component 0..1

**Figure 3.58: [TimingConstraint](#page-252-1)s on [ExecutableEntity](#page-221-1)s**

117 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

 ordinaryEOC hierarchicalEOC repetitiveEOC

SwComponentType CompositionSwComponentType

ExecutionOrderConstraint + executionOrderConstraintType: ExecutionOrderConstraintTypeEnum [0..1] + ignoreOrderAllowed: Boolean [0..1] + isEvent: Boolean [0..1]

0..1

+baseComposition

+ isPipeliningPermitted: Boolean [0..1]

+ permitMultipleReferencesToEE: Boolean

+successor 0..\*

[0..1]

+orderedElement 0..\*

> +successor 0..\*

Identifiable

+executable

0..1

ExecutableEntity + minimumStartInterval: TimeValue [0..1] + reentrancyLevel: ReentrancyLevelEnum [0..1]

TimingConstraint

AtpStructureElement RunnableEntity

+targetEec 0..\*

+sourceEec

0..\*

AtpStructureElement RTEEvent

+startOnEvent 0..1

SynchronizationPointConstraint

TimingConstraint ExecutionTimeConstraint + executionTimeType: ExecutionTimeTypeEnum

+executable

0..1

MultidimensionalTime + cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

+minimum 0..1

+maximum 0..1 BswModuleEntity

BswEvent

+startsOnEvent 0..1

> Identifiable AbstractEvent

+targetEvent 0..\*

+sourceEvent

0..\*

+event 0..1

[0..1]

Platform

TimingDescription

+letInterval 0..\*

AUTOSAR CP R23-11

Identifiable

+successor 0..\*

AtpInstanceRef

+component 0..1

+component 0..1

An [ExecutionOrderConstraint](#page-117-0) can be used in any TIMEX view, as long as the [ExecutableEntity](#page-221-1)s and/or the [AbstractEvent](#page-203-1)s to be referenced are available in

<span id="page-117-6"></span>**[TPS\_TIMEX\_00007] [ExecutionOrderConstraint](#page-117-0) constrains the ordering of sequences of [ExecutableEntity](#page-221-1)s** dThe element [ExecutionOrderConstraint](#page-117-0) is used to specify the order of execution of a number of [ExecutableEntity](#page-221-1)s.c*[\(RS\\_-](#page-163-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint *Note* This constraint is used to restrict the order of execution for a set of [ExecutableEntity](#page-221-1)s. The

events activating respectively starting them (RteEvent and BswEvent).

composition hierarchy of the system referenced by the SystemTiming.

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingConstraint](#page-252-1)*, *Traceable*

BswInternalBehavior referenced by the BswModuleTiming.

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

The various scopes for ExecutionOrderConstraint are described below. Generally, each ExecutionOrder Constraint has a scope of software components and can reference all [ExecutableEntity](#page-221-1)s available in the corresponding internal behavior (RunnableEntity and BswModuleEntity) either directly or by the

On VFB level an ExecutionOrderConstraint can be specified for RunnableEntities part of the composition

On SW-C level an ExecutionOrderConstraint can be specified for RunnableEntities part of the Internal

On BSW Module level, an ExectionOrderConstraint can be specified for BswModuleEntities part of an

On ECU level an ExecutionOrderConstraint can be specified for all [ExecutableEntity](#page-221-1)s and Events available via the EcucValueCollection, covering ECU Extract and BSW Module Configuration, referenced

[Boolean](#page-205-1) 0..1 attr Controls whether the order of execution specified by this

[Boolean](#page-205-1) 0..1 attr Indicates that the ExecutionOrderConstraints permits that

<span id="page-117-4"></span>isEvent [Boolean](#page-205-1) 0..1 attr Indicates whether the ExecutionOrderConstraint is only

**Table 3.68: ExecutionOrderConstraint**

118 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

respected (FALSE). **Tags:** atp.Status=obsolete

and/or BSW Events (TRUE).

\* aggr This aggregation represents an unordered collection of

or only once (FALSE) in the constraint.

0..1 ref Specifies the composition SW-C type playing the role of a

scope of the Execution Order Constraint.

0..1 attr Specifies the specific type of ExecutionOrderConstraint.

SW-C containing further SW-Cs and represents the

constraint can be intentionally ignored (TRUE), or shall be

referring to Executable Entities (FALSE) or only to RTE

references to RunnableEntities which shall be considered in the ExecutionOrderConstraint. The role does not imply that the collection of references itself shall be ordered.

an Executable Entity is referenced multiple times (TRUE)

On System level an ExecutionOrderConstraint can be specified for RunnableEntities part of the

<span id="page-117-0"></span>ExecutionOrderConstraint can be used in any timing view.

<span id="page-117-2"></span>**3.4.3.1 ExecutionOrderConstraint**

*Class* **ExecutionOrderConstraint**

other AUTOSAR models, namely the [\[7\]](#page-12-6) and [\[8\]](#page-12-7).

*[TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_00014\)](#page-164-12)*

hierarchy referenced by the VfbTiming.

Behavior referenced by the SwcTiming.

by the EcuTiming.

[CompositionSw](#page-218-1) [ComponentType](#page-218-1)

<span id="page-117-3"></span>[ExecutionOrder](#page-118-0) [ConstraintTypeEnum](#page-118-0)

orderedElement [EOCExecutableEntity](#page-118-1)

<span id="page-117-1"></span>[RefAbstract](#page-118-1)

base Composition

executionOrder ConstraintType

<span id="page-117-7"></span>ignoreOrder Allowed

permitMultiple ReferencesTo

<span id="page-117-5"></span>EE

*Attribute Type Mult. Kind Note*

Platform

<span id="page-118-2"></span>\* ref The direct successor of an executable entity or a group of

executable entities.

0..1 attr Specifies the data exchange paradigm between

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[ExecutableEntity](#page-221-1)s within a LET interval.

Chain that plays the role of a LET interval the executable

The number of repetitions (cycles) of the event in the

\* ref This association references the TimingDescriptionEvent

entities in the group are assigned to.

Repetitive Execution Order Constraint.

*Enumeration* **ExecutionOrderConstraintTypeEnum**

*Literal Description*

*Note* Specifies the type of the [executionOrderConstraintType](#page-117-3) for a

[ExecutionOrderConstraint](#page-117-0). *Aggregated by* [ExecutionOrderConstraint.](#page-117-0)[executionOrderConstraintType](#page-117-3)

<span id="page-118-4"></span><span id="page-118-3"></span><span id="page-118-0"></span>**Tags:** atp.EnumerationLiteralIndex=0

<span id="page-118-5"></span>**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Subclasses* [EOCEventRef,](#page-119-0) [EOCExecutableEntityRef,](#page-119-1) [EOCExecutableEntityRefGroup](#page-118-2)

*Class EOCExecutableEntityRefAbstract* (abstract)

*Aggregated by* [ExecutionOrderConstraint](#page-117-0)[.orderedElement](#page-117-1)

directSuccessor [EOCExecutableEntity](#page-118-1)

<span id="page-118-6"></span>[RefAbstract](#page-118-1)

*Class* **EOCExecutableEntityRefGroup**

(composite).

<span id="page-118-9"></span>letData Exchange Paradigm

maxCycle Repetitions

*Aggregated by* [ExecutionOrderConstraint](#page-117-0)[.orderedElement](#page-117-1)

[LetDataExchange](#page-142-1) [ParadigmEnum](#page-142-1)

<span id="page-118-8"></span>letInterval [TimingDescriptionEvent](#page-39-1) [Chain](#page-39-1)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint

hierarchicalEOC Specifies that the Execution Order Constraint specifies a hierarchical execution order constraint.

ordinaryEOC Specifies that the Execution Order Constraint specifies an ordinary execution order constraint.

repetitiveEOC Specifies that the Execution Order Constraint specifies a repetitive execution order constraint.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint *Note* This is the abstractions for Execution Order Constraint Executable Entity References (leaves) and Execution Order Constraint Executable Entity Reference Groups (composites).

<span id="page-118-1"></span>**Table 3.69: ExecutionOrderConstraintTypeEnum**

**Table 3.70: EOCExecutableEntityRefAbstract**

References (leaves) and/or further Execution Order Constraint Executable Entity Reference Groups

<span id="page-118-7"></span>PositiveInteger 0..1 attr **Repetitive Execution Order Constraint only:**

5

119 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint *Note* This is used to specify a group (composite) consisting of Execution Order Constraint Executable Entity

*Base ARObject*, *[EOCExecutableEntityRefAbstract](#page-118-1)*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

Platform

attribute specifies the number of cycles the Execution

attribute specifies the number of slots every cycle of the

The number of [ExecutableEntity](#page-221-1)s (slots) that are executed in a given order within a cycle, for the Repetitive

association references the timing description event

Execution Order Constraint is consisting of.

Order Constraint is considering. **Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

Execution Order Constraint. **Tags:** atp.Status=draft

of executable entities.

triggering every cycle.

\* ref This association is used to establish hierarchies of EOCEER Groups and References.

\* ref The logical successor of an executable entity or a group

4

<span id="page-119-5"></span>maxCycles Integer 0..1 attr In case of a Repetitive Execution Order Constraint this

<span id="page-119-6"></span>maxSlots Integer 0..1 attr In case of a Repetitive Execution Order Constraint this

triggeringEvent [TimingDescriptionEvent](#page-252-0) 0..1 ref In case of a Repetitive Execution Order Constraint this

<span id="page-119-1"></span>**Table 3.71: EOCExecutableEntityRefGroup**

If the ExecutionOrderConstraint is defined on VFB, System or ECU level, a reference to the Sw ComponentPrototype, via the ComponentInCompositionInstanceRef, the referenced ExecutableEntity

[BswImplementation](#page-206-0) 0..1 ref Specifies the BSW module instance the BSW module

entity belongs to.

SW-C prototype.

by the contraint.

[CompositionInstanceRef](#page-218-0)

of executable entities.

0..1 iref This association references the specific instance of the

\* ref The logical successor of an executable entity or a group

**InstanceRef implemented by:** [ComponentIn](#page-218-0)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint

*Base ARObject*, *[EOCExecutableEntityRefAbstract](#page-118-1)*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

executable [ExecutableEntity](#page-221-1) 0..1 ref The ExecutableEntity whose execution order is restricted

<span id="page-119-0"></span>**Table 3.72: EOCExecutableEntityRef**

5

120 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint

*Base ARObject*, *[EOCExecutableEntityRefAbstract](#page-118-1)*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

PositiveInteger 0..1 attr **Repetitive Execution Order Constraint only:**

*Class* **EOCExecutableEntityRefGroup**

<span id="page-119-3"></span>[EOCExecutableEntity](#page-118-1) [RefAbstract](#page-118-1)

*Note* This is used to define a reference to an ExecutableEntity

*Aggregated by* [ExecutionOrderConstraint](#page-117-0)[.orderedElement](#page-117-1)

*Attribute Type Mult. Kind Note*

*Note* This is used to define a reference to an RTE or BSW Event.

belongs to, shall be provided as context information.

<span id="page-119-2"></span>successor [EOCExecutableEntity](#page-118-1)

<span id="page-119-7"></span>[RefAbstract](#page-118-1)

*Class* **EOCExecutableEntityRef**

<span id="page-119-4"></span>maxSlotsPer Cycle

nestedElement (ordered)

bswModule Instance

component [SwComponent](#page-244-1)

successor [EOCExecutableEntity](#page-118-1)

*Class* **EOCEventRef**

<span id="page-119-8"></span>[Prototype](#page-244-1)

[RefAbstract](#page-118-1)

Platform

0..1 iref This association references the specific instance of the

\* ref The logical successor of an executable entity or a group

**InstanceRef implemented by:** [ComponentIn](#page-218-0)

4

<span id="page-120-1"></span>event [AbstractEvent](#page-203-1) 0..1 ref The AbstractEvent (event) whose execution order is

**Table 3.73: EOCEventRef**

<span id="page-120-0"></span>**[TPS\_TIMEX\_00038] Purpose of [EOCExecutableEntityRefAbstract](#page-118-1)** dThe element [EOCExecutableEntityRefAbstract](#page-118-1) is an abstract class that represents:

and uses these to create structures representing part-whole hierarchies.c*[\(RS\\_-](#page-163-2)*

<span id="page-120-4"></span>**[TPS\_TIMEX\_00047] Purpose of [ExecutionOrderConstraintTypeEnum](#page-118-0)** dThe element [ExecutionOrderConstraintTypeEnum](#page-118-0) specifies whether the structure in

<span id="page-120-2"></span>**[TPS\_TIMEX\_00041] Purpose of [EOCExecutableEntityRefGroup](#page-118-2)** dThe element

<span id="page-120-3"></span>**[TPS\_TIMEX\_00046] Purpose of [EOCExecutableEntityRef](#page-119-1)** dThe element [EO-](#page-119-1)[CExecutableEntityRef](#page-119-1) is used to reference [ExecutableEntity](#page-221-1)s which shall be executed in a specific order.c*[\(RS\\_TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_-](#page-164-12)*

121 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[BswImplementation](#page-206-0) 0..1 ref Specifies the BSW module instance the BSW event is related to.

SW-C prototype.

[CompositionInstanceRef](#page-218-0)

restricted by the contraint.

of executable entities.

*Class* **EOCEventRef**

component [SwComponent](#page-244-1)

successor [EOCExecutableEntity](#page-118-1)

• [EOCEventRef](#page-119-0) (atomic)

[\[TPS\\_TIMEX\\_00038\]](#page-120-0) represents a:

• [ordinaryEOC](#page-118-3)

• [hierarchicalEOC](#page-118-4)

• [repetitiveEOC](#page-118-5)

• [EOCEventRef](#page-119-0)s

*[00014\)](#page-164-12)*

<span id="page-120-5"></span>[Prototype](#page-244-1)

[RefAbstract](#page-118-1)

bswModule Instance

*Aggregated by* [ExecutionOrderConstraint](#page-117-0)[.orderedElement](#page-117-1)

*Attribute Type Mult. Kind Note*

• [EOCExecutableEntityRefGroup](#page-118-2) (composite)

*[TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_00014\)](#page-164-12)*

c*[\(RS\\_TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_00014\)](#page-164-12)*

c*[\(RS\\_TIMEX\\_00001,](#page-163-2) [RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_00014\)](#page-164-12)*

• [EOCExecutableEntityRefGroup](#page-118-2)s

• [EOCExecutableEntityRef](#page-119-1)s

[EOCExecutableEntityRefGroup](#page-118-2) is used to define composites of:

• [EOCExecutableEntityRef](#page-119-1) (atomic)

Platform

<span id="page-121-0"></span>**[TPS\_TIMEX\_00048]Purpose of [EOCEventRef](#page-119-0)** dThe element [EOCEventRef](#page-119-0) is used

in order to specify an execution order of [ExecutableEntity](#page-221-1)s.c*[\(RS\\_TIMEX\\_00001,](#page-163-2)*

The elements described above can be used for creating different patterns of [Execu](#page-117-0)[tionOrderConstraint](#page-117-0)s for various purposes. These patterns are described in the following subsections. The constraints listed below applied to all of these patterns.

<span id="page-121-3"></span>**[constr\_4525] Precedence of successor relationships [successor](#page-119-2) and [direct-](#page-118-6)[Successor](#page-118-6)** dThe successor relationships [successor](#page-119-2) and [directSuccessor](#page-118-6) take always precedence over the ordered multiplicity of the association [nestedEle-](#page-119-3)

<span id="page-121-4"></span>**[constr\_4532] Successor relationship is not self-referencing** dThe target and source of the successor relationships [successor](#page-119-2) and [directSuccessor](#page-118-6) shall not be the same. In other words an [EOCExecutableEntityRef](#page-119-1) and [EOCExe](#page-118-2)[cutableEntityRefGroup](#page-118-2) shall not reference itself as its logical or direct successor.c

<span id="page-121-1"></span>**[constr\_4533] Maximum number of successor relationships** dThe maximum num-

• between an [EOCExecutableEntityRef](#page-119-1) and an [EOCExecutableEntityRe-](#page-118-2)

• between an [EOCEventRef](#page-119-0) and an [EOCExecutableEntityRefGroup](#page-118-2)

<span id="page-121-2"></span>**[constr\_4534] Maximum number of [directSuccessor](#page-118-6) relationships** dThe number

shall not exceed the number of independent execution units available in a system.c*()*

122 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

ber of successor relationships, namely [successor](#page-119-2) or [directSuccessor](#page-118-6):

• between two [EOCExecutableEntityRef](#page-119-1)s

• between two [EOCExecutableEntityRefGroup](#page-118-2)s

• between two [EOCEventRef](#page-119-0)s

of [directSuccessor](#page-118-6) relationships of a:

• [EOCExecutableEntityRefGroup](#page-118-2)

• [EOCExecutableEntityRef](#page-119-1)

[fGroup](#page-118-2)

• [EOCEventRef](#page-119-0)

is one (1).c*()*

to reference:

[ment](#page-119-3).c*()*

*()*

• [RTEEvent](#page-237-2)s

• [BswEvent](#page-205-2)s

*[RS\\_TIMEX\\_00002,](#page-163-4) [RS\\_TIMEX\\_00014\)](#page-164-12)*

Platform

<span id="page-122-4"></span>**[constr\_4536] Compatible recurrence of any [ExecutableEntity](#page-221-1)** dIn an [Exe](#page-117-0)[cutionOrderConstraint](#page-117-0) the [ExecutableEntity](#page-221-1)s, referenced by all [EOCExe](#page-119-1)[cutableEntityRef](#page-119-1)s respectively all [EOCEventRef](#page-119-0)s, shall be compatible with re-

<span id="page-122-3"></span>**[constr\_4537] References among elements in an [ExecutionOrderCon](#page-117-0)[straint](#page-117-0)** dAn [EOCExecutableEntityRef](#page-119-1) respectively [EOCEventRef](#page-119-0) or an [EO-](#page-118-2)[CExecutableEntityRefGroup](#page-118-2) shall reference only [EOCExecutableEntityRef](#page-119-1)s, respectively all [EOCEventRef](#page-119-0)s, or [EOCExecutableEntityRefGroup](#page-118-2)s which are

<span id="page-122-0"></span>**[constr\_4545] Referring either [ExecutableEntity](#page-221-1)s or [AbstractEvent](#page-203-1)s** dAn [ExecutionOrderConstraint](#page-117-0) shall contain either only [EOCExecutableEnti](#page-119-1)[tyRef](#page-119-1) or only [EOCEventRef](#page-119-0), but not both. In the former case [ExecutableEntity](#page-221-1)s

<span id="page-122-1"></span>**[constr\_4546] Setting the attribute [isEvent](#page-117-4)** dThe value of the attribute [isEvent](#page-117-4)

• TRUE: when the [ExecutionOrderConstraint](#page-117-0) refers only to [Ab-](#page-203-1)

• FALSE: when the [ExecutionOrderConstraint](#page-117-0) refers only to [Exe-](#page-221-1)

<span id="page-122-2"></span>**[constr\_4547] Restriction of [ExecutionOrderConstraint](#page-117-0).[permitMulti](#page-117-5)[pleReferencesToEE](#page-117-5)** dThe attribute [permitMultipleReferencesToEE](#page-117-5) shall exist only if [ExecutionOrderConstraint](#page-117-0).[isEvent=](#page-117-4)=FALSE as per [\[constr\\_4546\]](#page-122-1) **[at](#page-162-4)**

Rationale for [\[constr\\_4547\]](#page-122-2): The same [ExecutableEntity](#page-221-1) may only be referenced more than once in case the [ExecutionOrderConstraint](#page-117-0) shall solely refer to [Exe-](#page-221-1)

<span id="page-122-5"></span>**[constr\_6833] Existence of [ExecutionOrderConstraint](#page-117-0).[orderedElement](#page-117-1)** dFor each [ExecutionOrderConstraint](#page-117-0), the attribute [orderedElement](#page-117-1) shall exist at least once **[at the imposition time associated with the concrete](#page-162-5)**

<span id="page-122-6"></span>**[constr\_6834] Existence of [EOCExecutableEntityRefGroup](#page-118-2).[nestedElement](#page-119-3)** dFor each [EOCExecutableEntityRefGroup](#page-118-2), the reference in the role [nestedEle](#page-119-3)[ment](#page-119-3) shall exist at least once **[at the imposition time associated with](#page-162-5)**

123 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**[the time when the Swc Timing Description is complete](#page-162-4)**.c*()*

**[the concrete subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

[cutableEntity](#page-221-1)s (and not also [AbstractEvent](#page-203-1)s).

**[subclass of TimingDescriptionEvent](#page-162-5)**.c*()*

are referenced and in the latter case [AbstractEvent](#page-203-1)s are referenced.c*()*

gard to their recurrence.c*()*

shall be set to:

[stractEvent](#page-203-1)s

[cutableEntity](#page-221-1)s

as per [\[constr\\_4545\]](#page-122-0)c*()*

part of the same [ExecutionOrderConstraint](#page-117-0).c*()*

Platform

Legend:

Legend:

<span id="page-123-0"></span>**3.4.3.1.1 Ordinary Execution Order Constraint**

EOC

posed on.

EOC

<span id="page-123-2"></span>RTE Event or BSW Event

**encing [RTEEvent](#page-237-2)s/[BswEvent](#page-205-2)s**

A [ExecutionOrderConstraint](#page-117-0).[executionOrderConstraintType](#page-117-3)==[ordi-](#page-118-3)

As shown in Figure [3.59](#page-123-1) the [ExecutionOrderConstraint](#page-117-0) contains a number of [EOCExecutableEntityRef](#page-119-1)s which reference the [ExecutableEntity](#page-221-1)s the execution order is imposed on. The associations successor and [directSuccessor](#page-118-6) are used to specify the type of successor relationship and enforce the order of execution.

EOCEER EOCEER EOCEER EOCEER

successor successor successor

Executable Entity Executable Entity Executable Entity

**Figure 3.59: Example of an [ExecutionOrderConstraint](#page-117-0) of type [ordinaryEOC](#page-118-3)**

In Figure [3.60,](#page-123-2) the [ExecutionOrderConstraint](#page-117-0) contains a number of [event](#page-120-1) references which refer to the specific [RTEEvent](#page-237-2)s/[BswEvent](#page-205-2)s the execution order is im-

EOCEventRef EOCEER EOCEventRef EOCEventRef

**Figure 3.60: Example of an [ExecutionOrderConstraint](#page-117-0) of type [ordinaryEOC](#page-118-3) refer-**

124 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

successor successor successor

RTE Event or BSW Event

<span id="page-123-1"></span>Executable Entity

EOCEventRef

RTE Event or BSW Event

[naryEOC](#page-118-3) is used to specify an order of execution of [ExecutableEntity](#page-221-1)s.

Platform

AUTOSAR CP R23-11

EOC Execution Order Constraint EER Executable Entity Reference

EOC Execution Order Constraint

RTE Event or BSW Event

<span id="page-124-3"></span>**[constr\_4541] [EOCExecutableEntityRef](#page-119-1) shall reference [ExecutableEntity](#page-221-1) in an [ExecutionOrderConstraint](#page-117-0) of type [ordinaryEOC](#page-118-3)** dIn an [Execu](#page-117-0)[tionOrderConstraint](#page-117-0).[executionOrderConstraintType](#page-117-3)==[ordinaryEOC](#page-118-3) all

<span id="page-124-2"></span>**[constr\_4548] [EOCEventRef](#page-119-0) shall reference [AbstractEvent](#page-203-1) in an [Execu](#page-117-0)[tionOrderConstraint](#page-117-0) of type [ordinaryEOC](#page-118-3)** dIn an [ExecutionOrderCon](#page-117-0)[straint](#page-117-0).[executionOrderConstraintType](#page-117-3)==[ordinaryEOC](#page-118-3) all [EOCEventRef](#page-119-0)s

A [ExecutionOrderConstraint](#page-117-0).[executionOrderConstraintType](#page-117-3)==[hierar](#page-118-4)[chicalEOC](#page-118-4) specifies an order of execution of [ExecutableEntity](#page-221-1)s using the capability of creating groups of [ExecutableEntity](#page-221-1)s. In other words, it enables to specify tree-like structures of [EOCExecutableEntityRefGroup](#page-118-2)s, [EOCExecutableEnti-](#page-119-1)

As shown in Figure [3.61](#page-124-1) the [ExecutionOrderConstraint](#page-117-0) contains a number of [EOCExecutableEntityRef](#page-119-1)s and one [EOCExecutableEntityRefGroup](#page-118-2), which in turn reference a number of [EOCExecutableEntityRef](#page-119-1)s. The associations successor and [directSuccessor](#page-118-6) between these [EOCExecutableEntityRef](#page-119-1)s and the [EOCExecutableEntityRefGroup](#page-118-2) are used to specify the type of successor re-

EOCEER EOCEER EOCEER EOCEER

successor successor successor

EOCEERGroup

EOCEER EOCEER EOCEER

successor successor

nested Element nested Element nested Element

Executable Entity Executable Entity Executable Entity

Legend:

EOC Execution Order Constraint EER Executable Entity Reference

> The three EOCEERs shown on the left hand side are also aggregated by the Execution Order Constraint shown at the top

in this figure.

Executable Entity Executable Entity Executable Entity

<span id="page-124-1"></span>**Figure 3.61: Example of a [ExecutionOrderConstraint](#page-117-0) of type [hierarchicalEOC](#page-118-4)**

125 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[EOCExecutableEntityRef](#page-119-1)s shall reference an [ExecutableEntity](#page-221-1).c*()*

shall reference an [AbstractEvent](#page-203-1).c*()*

[tyRef](#page-119-1)s and [EOCEventRef](#page-119-0)s.

EOC

<span id="page-124-0"></span>**3.4.3.1.2 Hierarchical Execution Order Constraint**

lationship and enforce the order of execution.

Platform

<span id="page-125-3"></span>**[constr\_4523] Restriction of [maxCycleRepetitions](#page-118-7) and [maxSlotsPerCycle](#page-119-4) to**

shall exist only if *that* [EOCExecutableEntityRefGroup](#page-118-2) is aggregated by an [ExecutionOrderConstraint](#page-117-0).[executionOrderConstraintType](#page-117-3)==[repet](#page-118-5)[itiveEOC](#page-118-5) in the role [orderedElement](#page-117-1) **[at the time when the Swc Timing](#page-162-4)**

<span id="page-125-4"></span>**[constr\_4538] Hierarchical Execution Order Constraint: [EOCExecutableEnti](#page-119-1)[tyRef](#page-119-1), [EOCEventRef](#page-119-0), and [EOCExecutableEntityRefGroup](#page-118-2) shall be target or source of a successor relationship** dIn a [ExecutionOrderConstraint](#page-117-0).[execu-](#page-117-3)

which is not part of an [EOCExecutableEntityRefGroup](#page-118-2) shall be target or source

<span id="page-125-5"></span>**[constr\_4542] [EOCExecutableEntityRef](#page-119-1) shall reference [ExecutableEn](#page-221-1)[tity](#page-221-1) in Hierarchical Execution Order Constraint** dIn a [ExecutionOrderCon](#page-117-0)[straint](#page-117-0).[executionOrderConstraintType](#page-117-3)==[hierarchicalEOC](#page-118-4) all [EOCExe-](#page-119-1)

<span id="page-125-1"></span>**[constr\_4549] [EOCEventRef](#page-119-0) shall reference [AbstractEvent](#page-203-1) in Hierarchical Execution Order Constraint** dIn a [ExecutionOrderConstraint](#page-117-0).[executionOrder-](#page-117-3)[ConstraintType](#page-117-3)==[hierarchicalEOC](#page-118-4) all [EOCEventRef](#page-119-0)s shall reference an [Ab-](#page-203-1)

<span id="page-125-2"></span>**[constr\_4550] A Hierarchical Execution Order Constraint shall have an unambiguous root [EOCExecutableEntityRefGroup](#page-118-2)** dA [ExecutionOrderCon](#page-117-0)[straint](#page-117-0).[executionOrderConstraintType](#page-117-3)==[hierarchicalEOC](#page-118-4) may contain multiple [orderedElement](#page-117-1)s, which may be any combination of any number of [EOCEx](#page-119-1)[ecutableEntityRef](#page-119-1)s respectively [EOCEventRef](#page-119-0)s and [EOCExecutableEnti](#page-118-2)[tyRefGroup](#page-118-2)s. Amongst these, there needs to be exactly one [EOCExecutableEn](#page-118-2)[tityRefGroup](#page-118-2) being neither target nor source of any successor or [directSuc](#page-118-6)[cessor](#page-118-6) relationship. This [EOCExecutableEntityRefGroup](#page-118-2) is the *root* of the Hier-

<span id="page-125-6"></span>**[TPS\_TIMEX\_00129]**{DRAFT} **Representation of the root in a Hierarchical Execution Order Constraint** dIn a [ExecutionOrderConstraint](#page-117-0).[executionOrder-](#page-117-3)[ConstraintType](#page-117-3)==[hierarchicalEOC](#page-118-4) the root in the hierarchy shall be the [EO-](#page-118-2)

126 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

• [EOCExecutableEntityRefGroup](#page-118-2).[maxCycleRepetitions](#page-118-7)

• [EOCExecutableEntityRefGroup](#page-118-2).[maxSlotsPerCycle](#page-119-4)

[tionOrderConstraintType](#page-117-3)==[hierarchicalEOC](#page-118-4), each:

[cutableEntityRef](#page-119-1)s shall reference an [ExecutableEntity](#page-221-1).c*()*

<span id="page-125-0"></span>[CExecutableEntityRefGroup](#page-118-2).[category](#page-230-1)==[ROOT\\_GROUP](#page-125-0).c*()*

• [EOCExecutableEntityRefGroup](#page-118-2)

• [EOCExecutableEntityRef](#page-119-1)

of at least one successor relationship.c*()*

archical Execution Order Constraint.c*()*

• [EOCEventRef](#page-119-0)

[stractEvent](#page-203-1).c*()*

**Repetitive Execution Order Constraint** dThe attributes

**[Description is complete](#page-162-4)**.c*()*

Platform

<span id="page-126-1"></span>**[constr\_6909]**{DRAFT} **Singleton [ROOT\\_GROUP](#page-125-0) in a Hierarchical Execution Order Constraint** dIn a [ExecutionOrderConstraint](#page-117-0).[executionOrderConstraint-](#page-117-3)[Type](#page-117-3)==[hierarchicalEOC](#page-118-4), in the tree of [orderedElement](#page-117-1)s, there shall be only **one** [EOCExecutableEntityRefGroup](#page-118-2).[category](#page-230-1)==[ROOT\\_GROUP](#page-125-0) **[at the time](#page-162-4)**

<span id="page-126-2"></span>**[constr\_6910]**{DRAFT} **Referencing from a [ROOT\\_GROUP](#page-125-0) in a Hierarchical Execution Order Constraint** dIn a [ExecutionOrderConstraint](#page-117-0).[executionOrder-](#page-117-3)[ConstraintType](#page-117-3)==[hierarchicalEOC](#page-118-4), in the tree of [orderedElement](#page-117-1)s, in the

**[at the time when the Swc Timing Description is complete](#page-162-4)**.c*()*

• [directSuccessor](#page-118-6) by another [EOCExecutableEntityRefGroup](#page-118-2)

**[at the time when the Swc Timing Description is complete](#page-162-4)**.c*()*

Note: [\[constr\\_4537\]](#page-122-3) forbids that the same subclass of [EOCExecutableEntityRe-](#page-118-1)

The [ExecutionOrderConstraint](#page-117-0).[executionOrderConstraintType](#page-117-3)=[=](#page-118-5) [repetitiveEOC](#page-118-5) is used to specify *varying* [ExecutionOrderConstraint](#page-117-0)s depending on subsequent occurrences of a specific event. This enables one to specify that specific [ExecutionOrderConstraint](#page-117-0)s are imposed on a given number of [ExecutableEntity](#page-221-1)s whenever the particular [TimingDescriptionEvent](#page-252-0) occurs.

**–** the 1st time; the [ExecutableEntity](#page-221-1)s: one (1), two (2) and three (3)

**–** the 2nd time; the [ExecutableEntity](#page-221-1)s: one (1), four (4) and five (5)

**–** the 3rd time; the [ExecutableEntity](#page-221-1)s: one (1), two (2) and three (3)

127 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

• [nestedElement](#page-119-3) by another [EOCExecutableEntityRefGroup](#page-118-2)

• [successor](#page-119-2) by another [EOCExecutableEntityRefGroup](#page-118-2)

[fAbstract](#page-118-1) is used in multiple [ExecutionOrderConstraint](#page-117-0)s.

<span id="page-126-0"></span>**3.4.3.1.3 Repetitive Execution Order Constraint**

<span id="page-126-3"></span>**[constr\_6911]**{DRAFT} **Referencing to a [ROOT\\_GROUP](#page-125-0) in a Hierarchical Execution Order Constraint** dIn a [ExecutionOrderConstraint](#page-117-0).[executionOrderCon](#page-117-3)[straintType](#page-117-3)==[hierarchicalEOC](#page-118-4), in the tree of [orderedElement](#page-117-1)s, the singularly identifiable [ROOT\\_GROUP](#page-125-0) (according to [\[constr\\_6909\]](#page-126-1)) shall not be referenced in

**[when the Swc Timing Description is complete](#page-162-4)**.c*()*

singularly identifiable [ROOT\\_GROUP](#page-125-0) (according to [\[constr\\_6909\]](#page-126-1)):

• the [successor](#page-119-2) shall not exist

the role:

For example:

• if the event A occurs:

• the [directSuccessor](#page-118-6) shall not exist

Platform

Legend:

picture.

EOC Execution Order Constraint EER Executable Entity Reference

All elements with the prefix EOC shown in this figure are aggregated by the Execution Order Constraint shown at the top of this

TD Timing Description

**–** the 4th time; the [ExecutableEntity](#page-221-1)s: one (1), four (4) and five (5)

The occurrences of the specified event are called *cycles* and the order of the [Exe-](#page-221-1)

As shown in Figure [3.62](#page-127-0) the Repetitive Execution Order Constraints follows a specific

EOCEERGroup EOCEERGroup EOCEERGroup EOCEERGroup

nested Element nested Element nested Element nested Element

nested Element nested Element nested Element nested Element

which references only other groups of executable entity references.

maximum number of slots [maxSlots](#page-119-6).

*TDEvent*

Cycle 1 Cycle 2 Cycle 3 Cycle 4

Slot 1..3 Slot 1..3 Slot 1..3 Slot 1..3

EOCEER EOCEER EOCEER EOCEER

Executable Entity Executable Entity Executable Entity Executable Entity

<span id="page-127-0"></span>**Figure 3.62: Example of a Repetitive Execution Order Constraint**

The [executionOrderConstraintType](#page-117-3)==[repetitiveEOC](#page-118-5) follows the pattern of the Hierarchical Execution Order Constraint, but some restrictions apply to the use and structure of groups of executable entity references. The [ExecutionOrderCon](#page-117-0)[straint](#page-117-0) consists of one group of executable entity references, called the *root* group,

These groups in turn reference executable entity references respectively event references which eventually reference the specific [ExecutableEntity](#page-221-1)s respectively events. The *root* group specifies the maximum number of cycles [maxCycles](#page-119-5) and the

The [maxCycles](#page-119-5) specifies the number of subsequent event occurrences after which the execution order constraint repeats, hence the name Repetitive Execution Order

128 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**–** ...

EOC

EOCEERGroup maxCycles = 4 maxSlots = 3

pattern.

• ...shall be executed in this given order

[cutableEntity](#page-221-1)s within a cycle is arranged by *slots*.

triggeringEvent

Platform

Constraint; the [maxSlots](#page-119-6) specifies the number of [ExecutableEntity](#page-221-1)s that are ex-

Note: [maxCycles](#page-119-5), respectively *cycle*, is a synonym for the term *maxRepetitions*, re-

The table below presents the repetitive execution order constraint shown in Figure [3.62](#page-127-0)

**Table 3.74: Example Repetitive Execution Order Constraint**

The following constraints shall be considered when creating Repetitive Execution Order

<span id="page-128-2"></span>**[constr\_4526] Specifying [maxCycles](#page-119-5) and [maxSlots](#page-119-6) in a Repetitive Execution Order Constraint** dThe attributes [maxCycles](#page-119-5) and [maxSlots](#page-119-6) shall be specified only by the *root* group of executable entity references [EOCExecutableEntityRefGroup](#page-118-2).c*()*

<span id="page-128-6"></span>**[constr\_4540] [maxCycles](#page-119-5) and [maxSlots](#page-119-6) shall not be zero** dIf the attributes [max-](#page-119-5)[Cycles](#page-119-5) and [maxSlots](#page-119-6) are used, then the values of the attributes [maxCycles](#page-119-5) and

<span id="page-128-3"></span>**[constr\_4527] Referencing [TimingDescriptionEvent](#page-252-0) in a Repetitive Execution Order Constraint** dThe [TimingDescriptionEvent](#page-252-0) shall be specified only by the *root* group of executable entity references [EOCExecutableEntityRefGroup](#page-118-2).c*()*

<span id="page-128-0"></span>**[constr\_4528] The** *root* **[EOCExecutableEntityRefGroup](#page-118-2) shall reference only [EOCExecutableEntityRefGroup](#page-118-2)s** dThe *root* [EOCExecutableEntityRefGroup](#page-118-2) shall reference only groups of executable entity references respectively event refer-

<span id="page-128-4"></span>**[constr\_4529] Number of nested elements referenced by the** *root* **[EOCExe](#page-118-2)[cutableEntityRefGroup](#page-118-2)** dThe number of nested elements referenced by the *root* [EOCExecutableEntityRefGroup](#page-118-2) shall be exactly the number given by the attribute

<span id="page-128-1"></span>**[constr\_4530] An [EOCExecutableEntityRefGroup](#page-118-2) representing a cycle shall reference only [EOCExecutableEntityRef](#page-119-1)s respectively [EOCEventRef](#page-119-0)s** dThe [EOCExecutableEntityRefGroup](#page-118-2) representing a cycle shall reference only [EOCEx-](#page-119-1)

<span id="page-128-5"></span>**[constr\_4531] Number of nested elements referenced by [EOCExecutableEnti](#page-118-2)[tyRefGroup](#page-118-2) representing a cycle** dThe number of nested elements referenced by a [EOCExecutableEntityRefGroup](#page-118-2) representing a cycle shall be exactly the number

129 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

ences grouped by the element [EOCExecutableEntityRefGroup](#page-118-2)s.c*()*

[ecutableEntityRef](#page-119-1)s, respectively [EOCEventRef](#page-119-0)s.c*()*

given by the attribute [maxSlots](#page-119-6).c*()*

**Cycle Slot 1 Slot 2 Slot 3** Cycle1 RE1 RE2 RE3 Cycle2 RE1 RE4 RE5 Cycle3 RE7 RE8 RE9 Cycle4 RE1 RE8 RE6

ecuted in a given order within a cycle.

[maxSlots](#page-119-6) shall be greater than zero (0).c*()*

spectively *repetition*.

in a tabular way.

Constraints:

[maxCycles](#page-119-5).c*()*

Platform

<span id="page-129-8"></span>**[constr\_4539] The successor relationships successor and [directSuccessor](#page-118-6) shall not be used** dThe successor relationships successor and [directSuccessor](#page-118-6) shall not be used in a [executionOrderConstraintType](#page-117-3)==[repetitiveEOC](#page-118-5).c*()*

<span id="page-129-9"></span>**[constr\_6907]**{DRAFT} **Restriction of [EOCExecutableEntityRefGroup](#page-118-2)[.](#page-119-7) [triggeringEvent](#page-119-7)** dThe [TimingDescriptionEvent](#page-252-0) referenced in the role [EOCExecutableEntityRefGroup](#page-118-2).[triggeringEvent](#page-119-7) shall exist only if the [EOCExecutableEntityRefGroup](#page-118-2) is transitively aggregated by an [Execu](#page-117-0)[tionOrderConstraint](#page-117-0).[executionOrderConstraintType](#page-117-3)==[repetitiveEOC](#page-118-5) in the role [orderedElement](#page-117-1) **[at the imposition time associated with](#page-163-5)**

An AUTOSAR [ResourceConsumption](#page-237-3).[executionTime](#page-238-0) can be used to describe the execution time of an [ExecutableEntity](#page-221-1). The concept is described in [\[8\]](#page-12-7). This execution time description represents a timing property of a [ExecutableEntity](#page-221-1).

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionTimeConstraint *Note* Constrains the execution time of the referenced [executable](#page-129-2) in [component](#page-129-3) between a [minimum](#page-129-4) and

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingConstraint](#page-252-1)*, *Traceable*

<span id="page-129-2"></span>executable [ExecutableEntity](#page-221-1) 0..1 ref The referenced ExecutableEntity for the ExecutionTime

<span id="page-129-6"></span>**Table 3.75: ExecutionTimeConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionTimeConstraint

5

130 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Note* Specifies the type of the [executionTimeType](#page-129-7) for a [ExecutionTimeConstraint](#page-129-0).

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

<span id="page-129-5"></span><span id="page-129-4"></span>maximum MultidimensionalTime 0..1 aggr The maximum execution time. minimum MultidimensionalTime 0..1 aggr The minimum execution time.

*Attribute Type Mult. Kind Note*

The time to execute the [executable](#page-129-2) including interruptions by other entities and including external calls is commonly called "response time". The TimingExtensions provide the concept of event chains and latency constraints for that purpose. An event chain from the start of the entity to the termination of the entity with according latency constraint represents a response time constraint for that executable entity.

0..1 iref The component that containts the referenced Executable

0..1 attr Specifies the type of the execution time constrained by

[CompositionInstanceRef](#page-218-0)

ExecutionTimeConstraint,

Constraint.

**InstanceRef implemented by:** [ComponentIn](#page-218-0)

Entity for the ExecutionTimeConstraint. If the entity is in a basic software module no component shall be provided.

**[the concrete subclass of TimingExtension](#page-163-5)**.c*()*

<span id="page-129-1"></span>**3.4.3.2 ExecutionTimeConstraint**

*Class* **ExecutionTimeConstraint**

component [SwComponent](#page-244-1)

<span id="page-129-7"></span>executionTime Type

<span id="page-129-3"></span>[Prototype](#page-244-1)

[Enum](#page-129-6)

*Enumeration* **ExecutionTimeTypeEnum**

*Aggregated by* [ExecutionTimeConstraint.](#page-129-0)[executionTimeType](#page-129-7)

[ExecutionTimeType](#page-129-6)

<span id="page-129-0"></span>[maximum](#page-129-5) interval.

Platform

4

gross Indicates that the given execution time is the time used to execute the [executable](#page-129-2) WITHOUT any

net Indicates that the given execution time is the time used to execute the [executable](#page-129-2) WITHOUT any

**Table 3.76: ExecutionTimeTypeEnum**

<span id="page-130-1"></span>**[TPS\_TIMEX\_00008] [ExecutionTimeConstraint](#page-129-0) to specify execution time constraints** dThe element [ExecutionTimeConstraint](#page-129-0) is used to specify minimum and maximum execution time constraints of [ExecutableEntity](#page-221-1)s.c*[\(RS\\_TIMEX\\_00001,](#page-163-2)*

An [ExecutionTimeConstraint](#page-129-0) references the [ExecutableEntity](#page-221-1), whose execution time shall be constrained. The [ComponentInCompositionInstanceRef](#page-218-0) referenced by *component* defines the component instance, which contains the [RunnableEntity](#page-239-0) (in case of a BSW [ExecutableEntity](#page-221-1), the *component* reference

<span id="page-130-2"></span>**[constr\_6835] Existence of [ExecutionTimeConstraint](#page-129-0).[executionTimeType](#page-129-7)** dFor each [ExecutionTimeConstraint](#page-129-0), the attribute [executionTimeType](#page-129-7) shall exist **[at the time when the Swc Timing Description is complete](#page-162-4)**.c*()*

<span id="page-130-3"></span>**[constr\_6836] Existence of [ExecutionTimeConstraint](#page-129-0).[executable](#page-129-2)** dFor each [ExecutionTimeConstraint](#page-129-0), the reference to [ExecutableEntity](#page-221-1) in the role [ex](#page-129-2)[ecutable](#page-129-2) shall exist **[at the time when the Swc Timing Description is](#page-162-4)**

The capabilities of an [ExecutionOrderConstraint](#page-117-0) are not sufficient to *explicitly* express that the execution of one or more [ExecutableEntity](#page-221-1)s shall be started if and only if one or more other [ExecutableEntity](#page-221-1)s have finished execution. In other words, one or more [ExecutableEntity](#page-221-1)s shall succeed the execution of one or more other [ExecutableEntity](#page-221-1)s when those [ExecutableEntity](#page-221-1)s have all finished their execution. In order to specify this behavior the [SynchronizationPointCon](#page-131-0)[straint](#page-131-0) is used which specifies synchronization points between [ExecutableEn](#page-221-1)[tity](#page-221-1)s, referenced by their corresponding [RTEEvent](#page-237-2)s or [BswEvent](#page-205-2)s, or [EOCExe-](#page-118-2)

Note that the element [SynchronizationTimingConstraint](#page-91-0) is also related to synchronization, but this element imposes *temporal* constraints on the occurrence of events, like the occurrence of activation, start and termination of an executable entity. For example, a number of [ExecutableEntity](#page-221-1)s shall terminate and a number

131 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Enumeration* **ExecutionTimeTypeEnum**

interruption and WITH external calls. **Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

interruption and WITHOUT any external calls.

*Literal Description*

*[RS\\_TIMEX\\_00013\)](#page-164-13)*

is omitted).

**[complete](#page-162-4)**.c*()*

<span id="page-130-0"></span>**3.4.3.3 SynchronizationPointConstraint**

[cutableEntityRefGroup](#page-118-2)s.

Platform

<span id="page-131-0"></span>\* ref The source executable entities cluster containing the

\* ref The target executable entities cluster containing the

synchronization point.

synchronization point.

executable entities that shall finish execution before the

that shall finish execution before the synchronization

executable entities that shall start execution after the

that shall start execution after the synchronization point.

of executable entities shall start within a given time interval. But it is not possible to specify that the [ExecutableEntity](#page-221-1)s shall terminate in this time interval *before* the [ExecutableEntity](#page-221-1)s start in this time interval. Therefore, this capability is not suffi-

Indeed, it is possible to combine the two constraints, [SynchronizationPointCon](#page-131-0)[straint](#page-131-0) and [SynchronizationTimingConstraint](#page-91-0) in order to specify that a synchronization point between a number of [ExecutableEntity](#page-221-1)s is mandatory and these

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationPointConstraint

sourceEvent [AbstractEvent](#page-203-1) \* ref The executable entities — referenced by their events —

targetEvent [AbstractEvent](#page-203-1) \* ref The executable entities — referenced by their events —

**Table 3.77: SynchronizationPointConstraint**

<span id="page-131-1"></span>**[TPS\_TIMEX\_00054] [SynchronizationPointConstraint](#page-131-0) explicitly specifies a synchronization point between executable entities** dThe element [Synchroniza](#page-131-0)[tionPointConstraint](#page-131-0) is used to specify synchronization points between [Exe-](#page-221-1)

132 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

point.

[ExecutableEntity](#page-221-1)s shall terminate and start within a given time interval.

*Note* Specifies a synchronization point either between groups of [ExecutableEntity](#page-221-1)s or individual [ExecutableEntity](#page-221-1)s referenced via their corresponding RTE or BSW events.

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingConstraint](#page-252-1)*, *Traceable*

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

*Attribute Type Mult. Kind Note*

cient to express a synchronization point.

*Class* **SynchronizationPointConstraint**

sourceEec [EOCExecutableEntity](#page-118-2) [RefGroup](#page-118-2)

targetEec [EOCExecutableEntity](#page-118-2) [RefGroup](#page-118-2)

[cutableEntity](#page-221-1)s.c*[\(RS\\_TIMEX\\_00023\)](#page-164-14)*

Platform

This chapter presents how aspects in [3](#page-20-0) are combined to achieve particular higher-level

<span id="page-132-4"></span><span id="page-132-3"></span>[Logical Execution Time](#page-132-3) ([LET](#page-132-4)) is a real-time programming *abstraction*. It abstracts from actual (*physical*) execution time of a real-time program. LET determines the time it takes from reading program input to writing program output regardless of the time it takes to execute the program which processes the input and writes output. LET is motivated by the observation that the relevant behavior of real-time programs is determined by when input is read and output is written and not when programs just

This *logical* notion is shown in the upper part of Figure [4.1.](#page-132-5) At the *release* point input is read and at the *terminate* point output is written. Between these two points — the logical execution time — the program is executed, and writing output is delayed until the logical execution time elapsed even if the program completes execution before the logical execution time elapsed. This is sketched in the lower part of Figure [4.1](#page-132-5) and

<span id="page-132-5"></span>**Figure 4.1: LET Interval**

Modeling of LET starts with a categorized [TimingDescriptionEventChain](#page-39-1). The [TimingDescriptionEventChain](#page-39-1).[category](#page-230-1)==[LET\\_INTERVAL](#page-40-3) to represent the LET interval span. This [TimingDescriptionEventChain](#page-39-1) shall reference two [TDE](#page-77-1)[ventComplex](#page-77-1)s to represent the [stimulus](#page-40-0) (see [\[TPS\\_TIMEX\\_00111\]](#page-39-3)) and the [re-](#page-40-1)

133 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-132-0"></span>**4 Application**

application of timing.

execute any code.

<span id="page-132-1"></span>**4.1 Logical Execution Time**

shows the actual *physical* execution of a program.

<span id="page-132-2"></span>**4.1.1 LET Interval Definition**

[sponse](#page-40-1) (see [\[TPS\\_TIMEX\\_00114\]](#page-39-4)) points.

Platform

The [TDEventComplex](#page-77-1) is used because both the [stimulus](#page-40-0) and [response](#page-40-1) are not referencing an *observable* location, like the other types of [TimingDescription-](#page-252-0)[Event](#page-252-0)s. A [TDEventOccurrenceExpression](#page-83-0) on the [TDEventComplex](#page-77-1) is used to specify the particular [TimingDescriptionEvent](#page-252-0) supposed to occur in case of the

<span id="page-133-1"></span>**[TPS\_TIMEX\_00057] Representation of an LET interval in a [TimingDescrip](#page-39-1)[tionEventChain](#page-39-1)** dAn LET Interval shall be described by a [TimingDescription-](#page-39-1)

<span id="page-133-2"></span>**[TPS\_TIMEX\_00112]**{DRAFT} **Representation of an LET interval release** dAn LET Interval release shall be described by [stimulus](#page-40-0) referencing a [TDEventComplex](#page-77-1)[.](#page-230-1)

<span id="page-133-3"></span>**[TPS\_TIMEX\_00113]**{DRAFT} **Representation of an LET interval terminate** dAn LET Interval terminate shall be described by [response](#page-40-1) referencing a [TDEventCom-](#page-77-1)

After defining the [stimulus](#page-40-0) and [response](#page-40-1) events, the timing related parameters of the an LET interval are specified using [TimingConstraint](#page-252-1)s. A [LatencyTiming-](#page-94-1)[Constraint](#page-94-1) specifies the **duration** and a [PeriodicEventTriggering](#page-100-0) specifies

<span id="page-133-0"></span>**[TPS\_TIMEX\_00121]**{DRAFT} **Representation of the duration of an LET interval** dThe **duration** of an LET interval shall be described by a [LatencyTimingCon-](#page-94-1)

<span id="page-133-5"></span>**[TPS\_TIMEX\_00117]**{DRAFT} **Representation of the recurrence of an LET interval** dThe **recurrence** of an LET interval shall be described by a [PeriodicEventTrig-](#page-100-0)

In the context of [\[TPS\\_TIMEX\\_00121\]](#page-133-0), the attribute [minimum](#page-94-2) has no meaning and

<span id="page-133-4"></span>**[TPS\_TIMEX\_00102]**{DRAFT} **Optionality of [LatencyTimingConstraint](#page-94-1).[mini](#page-94-2)[mum](#page-94-2) used in an LET interval** dFor a [LatencyTimingConstraint](#page-94-1).[latencyCon](#page-94-6)[straintType](#page-94-6)==[reaction](#page-95-3) the attribute [minimum](#page-94-2) shall be ignored if specified.c*()*

It is only necessary to have a This [PeriodicEventTriggering](#page-100-0) constraint shall be imposed on the [stimulus](#page-40-0) event (the release point of the LET interval) of the timing

<span id="page-133-6"></span>**[TPS\_TIMEX\_00122]**{DRAFT} **Application of a [PeriodicEventTriggering](#page-100-0) constraint used to specify the** *recurrence* **of an LET interval** dFor a [PeriodicEvent-](#page-100-0)[Triggering](#page-100-0) constraint used to configure the *recurrence* semantics of an LET interval,

134 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[gering](#page-100-0) referencing a [TimingDescriptionEvent](#page-252-0) in the role [event](#page-99-3).c*()*

[EventChain](#page-39-1).[category](#page-230-1)==[LET\\_INTERVAL](#page-40-3)c*[\(RS\\_TIMEX\\_00022\)](#page-164-15)*

release and terminate point respectively.

the **recurrence** of an LET interval.

[straint](#page-94-1) where:

shall be ignored.

c*()*

[category](#page-230-1)==[LET\\_RELEASE](#page-49-2)c*[\(RS\\_TIMEX\\_00022\)](#page-164-15)*

• [latencyConstraintType](#page-94-6)==[reaction](#page-95-3)

description event chain representing a LET interval.

• [maximum](#page-94-3) shall specify the **duration** semantics.

[plex](#page-77-1).[category](#page-230-1)==[LET\\_TERMINATE](#page-49-3)c*[\(RS\\_TIMEX\\_00022\)](#page-164-15)*

Platform

ltcA: LatencyTimingConstraint latencyConstraintTyp = reaction maximum.cseCode = 3 maximum.cseCodeFactor = 10


-

the reference [event](#page-99-3) shall refer to the [TDEventComplex](#page-77-1) used in the role [TimingDe-](#page-39-1)

<span id="page-134-2"></span>**[constr\_6912]**{DRAFT} **Mandatory specification of LET interval recurrence** dFor a [TDEventComplex](#page-77-1).[category](#page-230-1)==[LET\\_RELEASE](#page-49-2), there shall exist a [Peri](#page-100-0)[odicEventTriggering](#page-100-0) referencing that [TDEventComplex](#page-77-1).[category](#page-230-1)==[LET\\_RE-](#page-49-2)[LEASE](#page-49-2) in the role [event](#page-99-3) **[at the time when the Swc Timing Description](#page-162-4)**

> tdeB: TDEventComplex category = LET\_TERMINATE

scope

- - 

<span id="page-134-1"></span>**Figure 4.2: LET Interval Model**

This section describes the most prominent cases for describing LET intervals and possible relationships among them. These cases are frequently occurring in developing systems. The section describes various ways to use the AUTOSAR elements [Peri](#page-100-0)[odicEventTriggering](#page-100-0) and [OffsetTimingConstraint](#page-113-0) to specify the duration of LET intervals and offsets between LET intervals. Offsets between LET intervals result in overlapping LET intervals or LET intervals in subsequent order with and without gaps

In Figure [4.3](#page-135-0) a periodic LET interval is specified. The LET interval is periodically re-

135 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

peated and the value of the LET interval is the same as the period.

Figure [4.2](#page-134-1) shows an example LET model with ARXML listings [C.2,](#page-181-4) [C.3,](#page-181-5) [C.4.](#page-181-6)

response

chainA: TimingDescriptionEventChain category = LET\_INTERVAL

stimulus

tdeA: TDEventComplex category = LET\_RELEASE

event

petcA: PeriodicEventTriggering

minimumInterArrivalTime.cseCode = 3 minimumInterArrivalTime.cseCodefactor = 10

jitter.cseCode = 3 period.cseCode = 3

<span id="page-134-0"></span>**4.1.2 Relation between LET Intervals**

between each other.

jitter.cseCodeFactor = 0 period.cseCodeFactor = 10

[scriptionEventChain](#page-39-1).[stimulus](#page-40-0).c*()*

**[is complete](#page-162-4)**.c*()*

Platform

<span id="page-135-0"></span>**Figure 4.3: Specifying Periodic LET Interval**

The corresponding ARXML fragments that describe this pattern are shown in listing [C.2,](#page-181-4) [C.3](#page-181-5) and [C.4.](#page-181-6) The first listing presents an ARXML fragment that specifies the LET interval; the second listing presents an ARXML fragment that specifies the duration of the LET interval; and the third listing presents an ARXML fragment that specifies the

In Figure [4.4](#page-135-1) a periodic LET interval is specified, but the value of the period is larger than the LET interval. This results in a gap between the *terminate* point of the LET interval and the next *release* point of the LET interval. The corresponding ARXML fragment is shown in listing [C.5.](#page-182-2) The first part of the ARXML fragments specifies the duration of the LET interval which is 6ms by using the latency timing constraint [LatencyTiming-](#page-94-1)[Constraint](#page-94-1). The second part specifies the recurrence of the LET interval which is 10ms by using the periodic event triggering constraint [PeriodicEventTriggering](#page-100-0).

<span id="page-135-1"></span>**Figure 4.4: Specifying Periodic LET Interval with Gap**

In Figure [4.5](#page-136-0) three LET intervals are specified. The duration of the first LET interval 1 is 2.5ms, the duration of the second LET interval 2 is 5ms, and the duration of the third LET interval 3 is 10ms. The very first release of each LET interval takes place at the same point in time and then each of the LET intervals is repeated periodically. This case is modeled using the Offset Timing Constraint [OffsetTimingConstraint](#page-113-0) and the offset between the *release* points of those LET intervals is 0ms, namely no offset.

136 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

recurrence of the LET interval.

Platform

<span id="page-136-0"></span>**Figure 4.5: Specifying Relationship between Periodic LET Intervals**

The listing [C.6](#page-182-3) shows an ARXML fragment which specifies two offset timing constraints between the *release* point of LET interval 1 and the two *release* points of the LET interval 2 and LET interval 3. In both cases the offset is zero (0ms) specifying that all

In Figure [4.6](#page-136-1) three LET intervals are specified. The duration of the first LET interval 1 is 2.5ms, the duration of the second LET interval 2 is 5ms, and the duration of the third LET interval 3 is 10ms. The very first release of each LET interval takes place at different points in time and then each LET interval is repeated periodically . This case is modeled using the Offset Timing Constraint [OffsetTimingConstraint](#page-113-0). The offset between the *release* points of the first LET interval 1 and second LET interval 2 is 2.5ms; and the offset between the *release* points of the first LET interval 1 and third

<span id="page-136-1"></span>**Figure 4.6: Specifying Relationship between Periodic LET Intervals With Offsets**

The listing [C.7](#page-183-2) shows an ARXML fragment which specifies two offset timing constraints between the *release* point of LET interval 1 and the two *release* points of the LET

137 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

LET intervals are released at the same point in time.

LET interval 3 is 7.5ms.

Platform

interval 2 and LET interval 3. In the first case the offset between the *release* points of LET interval 1 and LET interval 2 is 2.5ms; and in the second case the offset between

In Figure [4.7](#page-137-0) four LET intervals are specified. The first LET interval 1 terminates before the second LET interval 2 is released; the second LET interval 2 terminates before the third LET interval 3 is released; and the third LET interval 3 terminates before the fourth LET interval is released. After the last, the fourth LET interval 4 terminates, the same sequence of LET intervals is repeated. This case is modeled using the Offset Timing Constraint [OffsetTimingConstraint](#page-113-0) to specify the offsets between the *release* point of the first LET interval 1 and the *release* points of each LET interval 2 through 4. The duration of each LET interval is listed in Table [4.1](#page-137-1) along with the corresponding

The periodic event triggering constraint [PeriodicEventTriggering](#page-100-0) is used to

<span id="page-137-0"></span>**Figure 4.7: Specifying Arbitrary LET Intervals**

Table [4.1](#page-137-1) below summarizes the duration of the LET intervals and the offsets between the release point of the LET interval 1 and the release points of the LET intervals 2

**Table 4.1: Specifying Arbitrary LET Intervals**

The listing [C.8](#page-183-3) shows an ARXML fragment which specifies the three offsets between the *release* point of the first LET interval 1 and the *release* points of the three LET

138 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-137-1"></span>**LET Interval Length Offset** 1 2ms No offset 2 6ms 2ms 3 1ms 8ms 4 9ms 9ms

the *release* points of LET interval 1 and LET interval 3 is 7.5ms.

offsets between the *release* points of the LET intervals.

specify that the period of the sequence is 32ms.

through 4 as shown in Figure [4.7.](#page-137-0)

intervals 2 through 4.

Platform

In Figure [4.8](#page-138-0) a similar case as described in Figure [4.7](#page-137-0) is shown but the offset between some LET intervals and the duration of some LET intervals are different which result in some gaps between LET intervals. The duration of each LET interval and the offsets between the LET intervals of this case are listed in Table [4.2](#page-138-1) along with the

Like in the previous example the periodic event triggering constraint [PeriodicEvent-](#page-100-0)

<span id="page-138-0"></span>**Figure 4.8: Specifying Arbitrary LET Intervals with Gaps**

Table [4.2](#page-138-1) below summarizes the duration of the LET intervals and the offsets between the release point of the LET interval 1 and the release points of the LET intervals 2

**Table 4.2: Specifying Arbitrary LET Intervals with Gaps**

The ARXML fragment of this example is the same as shown in listing [C.8](#page-183-3) except the values of the offset timing constraints, and the latency timing constraints, which specify

Considering the development of systems consisting of several electronic control units, each of them most likely equipped with multiple processors, as well as processors containing several independent execution units, also know as *cores*, there is the necessity to be able specify LET intervals supporting the parallel execution of executable entities.

139 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-138-1"></span>**LET Interval Length Offset** 1 2ms No offset 2 4ms 3ms 3 1ms 8ms 4 7ms 9ms

through 4 as shown in Figure [4.8.](#page-138-0)

the duration of the four LET intervals.

corresponding offsets between the *release* points of the LET intervals.

[Triggering](#page-100-0) is used to specify that the period of the sequence is 32ms.

Platform

In Figure [4.9](#page-139-1) four LET intervals are specified which overlap. The LET interval 3 and LET interval 4 are overlapping each other and overlapping LET interval 1 and LET

<span id="page-139-1"></span>**Figure 4.9: Specifying Arbitrary LET Intervals with Overlap**

Table [4.3](#page-139-2) below summarizes the duration of the LET intervals and the offsets between the release point of the LET interval 1 and the release points of the LET intervals 2

**Table 4.3: Specifying Arbitrary LET Intervals with Overlap**

The periodic event triggering constraint [PeriodicEventTriggering](#page-100-0) is used to

The listing [C.9](#page-184-4) shows an ARXML fragment which specifies three offset timing constraints between the *release* point of LET interval 1 and the three *release* points of the LET interval 2 through LET interval 4. The values of the offsets are selected such that LET interval 3 and LET interval 4 are overlapping the LET interval 1 and LET interval 2. The offset between the *release* points of LET interval 1 and LET interval 2 is 13ms; the offset between the *release* point of LET interval 1 and LET interval 3 is 4ms; and

the offset between the *release* point of LET interval 1 and LET interval 4 is 3ms.

During the development of distributed real-time systems there is frequently the case to be capable of grouping executable entities for various purposes, like scheduling,

140 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-139-0"></span>**4.1.3 Executable Entity Cluster to LET Interval mapping**

<span id="page-139-2"></span>**LET Interval Length Offset** 1 8ms No offset 2 6ms 13ms 3 12ms 4ms 4 14ms 3ms

specify that the period of the sequence is 19ms.

interval 2, too.

through 4 as shown in Figure [4.9.](#page-139-1)

Platform

mapping a number of executable entities to LET intervals, or specifying other constraint

The capability of the execution order constraint [ExecutionOrderConstraint](#page-117-0) to group executable entities — references to the RTE or BSW events of those executable entities — is used to specify clusters of executable entities. In particular, an execution order constraint executable entity reference group [EOCExecutableEntityRef-](#page-118-2)[Group](#page-118-2) (EOCEERG) is used to references all RTE and/or BSW events of the executable entities that are part of an *executable entities cluster*. And in turn an execution order constraint executable entity reference group can reference other groups of executable

The term *Executable Entities Cluster* is a synonym for [EOCExecutableEntityRef-](#page-118-2)[Group](#page-118-2) — also known as *group of executable entities*. An executable entities cluster is

As an example, assume there are 8 x [AtomicSwComponentType](#page-204-0)s: Swc01 .. Swc08. Each of these SWCs has an [internalBehavior](#page-204-1) ib\_Swc0# where the number sign indicates one of the SWCs Swc01 .. Swc08. Each SWC has 1 x [RunnableEntity](#page-239-0) called re\_re01\_Swc0# and a Timing Event called te\_re01\_Swc0# is specified and ref-

The [RunnableEntity](#page-239-0)s have data read and data write access points which read data from the ports of the particular SWC and write data to the provided ports of the particular SWC. The data dependency graph among the [RunnableEntity](#page-239-0)s is shown in Figure [4.10.](#page-141-0) For this example three executable entities clusters are defined: The first executable entities cluster consists of the runnable entities re\_re01\_Swc01, re\_re01\_Swc02 and re\_re01\_Swc04; the second one consists of the runnable entities re\_re01\_Swc03 and re\_re01\_Swc07; and the third executable entities cluster consists of the runnable entities re\_re01\_Swc05, re\_re01\_Swc06 and re\_re01\_Swc08. Three LET intervals are defined in the example and are called LET interval1, LET interval2 and LET interval3. The first executable entities cluster is mapped to the first LET interval using the association called [letInterval](#page-118-8) between the element [EOCExecutableEntityRefGroup](#page-118-2)

<span id="page-140-0"></span><sup>1</sup>The term "executable entity" is used to refer to both, AUTOSAR *Runnable Entity* and *Basic Software Module Entity*. Indeed, the AUTOSAR element [ExecutableEntity](#page-221-1) is an abstract class and

141 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

.

that are imposed on a group of executable entities[1](#page-140-0)

entities to form a hierarchy of executable entities clusters.

mapped to a LET interval using the attribute [letInterval](#page-118-8).

erences the corresponding [RunnableEntity](#page-239-0) in the SWC.

and the element [TimingDescriptionEventChain](#page-39-1).

[RunnableEntity](#page-239-0) and [BswModuleEntity](#page-214-0) are specializations of this class.

Platform

<span id="page-141-0"></span>**Figure 4.10: Data Dependencies among Executable Entities**

The listing [C.10](#page-184-5) shows an ARXML fragment which specifies that an executable entities

An executable entities cluster is mapped to a LET interval by letting the [EOCExe](#page-118-2)[cutableEntityRefGroup](#page-118-2) reference the timing description event chain that plays

<span id="page-141-1"></span>**[TPS\_TIMEX\_00055] Purpose of the attribute [letInterval](#page-118-8)** dThe association [let-](#page-118-8)[Interval](#page-118-8) is used to map executable entities contained in a group of executable enti-

<span id="page-141-2"></span>**[constr\_4554] Restriction of the referenced [TimingDescriptionEventChain](#page-39-1) for a [letInterval](#page-118-8)** dThe element [EOCExecutableEntityRefGroup](#page-118-2).[letInter](#page-118-8)[val](#page-118-8) shall be present only in a [ROOT\\_GROUP](#page-125-0) (according to [\[constr\\_6909\]](#page-126-1)) **[at the](#page-162-4)**

<span id="page-141-3"></span>**[constr\_6913]**{DRAFT} **Restriction on [RTEEvent](#page-237-2)s used in an LET interval** dAn [EOCExecutableEntityRefGroup](#page-118-2) which references a [TimingDescription-](#page-39-1)[EventChain](#page-39-1).[category](#page-230-1)==[LET\\_INTERVAL](#page-40-3) in the role [letInterval](#page-118-8) **and** transitively

142 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**[time when the Swc Timing Description is complete](#page-162-4)**.c*()*

cluster and that it is mapped to the LET interval1.

ties to a LET interval.c*[\(RS\\_TIMEX\\_00022\)](#page-164-15)*

the role of a LET interval.

Platform

references an [EOCEventRef](#page-119-0) in the role [successor](#page-119-2) **or** references an [EOCEventRef](#page-119-0)

The [release](#page-49-2) and [terminate](#page-49-3) event of a [letInterval](#page-118-8) define when input data is expected to be read and output data to be written. This provides a unique data flow for data exchange between [ExecutableEntity](#page-221-1)s that are part of [EOCExecutableEn-](#page-118-2)

For all [ExecutableEntity](#page-221-1)s in [EOCExecutableEntityRefGroup](#page-118-2)s that relate to a single [letInterval](#page-118-8), two paradigms are possible of how data is exchanged **within** an

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint *Note* Specifies the data exchange paradigm between [ExecutableEntity](#page-221-1)s within a LET interval.

interLetOnly All [ExecutableEntity](#page-221-1)s mapped to this LET interval exchange data ONLY at the release and

intraLetEOC The [ExecutableEntity](#page-221-1)s that belong to the same [EOCExecutableEntityRefGroup](#page-118-2) and are mapped to this LET interval are executed in the order defined by the

**Table 4.4: LetDataExchangeParadigmEnum**

<span id="page-142-3"></span>**[TPS\_TIMEX\_00128]**{DRAFT} **Default [letDataExchangeParadigm](#page-118-9)** dThe default

143 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Entity}s within the LET interval does not affect the data flow.

Only at the borders of the LET interval or between independent

This allows for a straightforward translation of the required label buffering but results in longer end-to-end latencies (multiple of the period). The execution order of \ARMetaClass{Executable

[EOCExecutableEntityRefGroup](#page-118-2) and exchange data directly within this LET interval according to

[EOCExecutableEntityRefGroup](#page-118-2)s, is data propagated according to the LET paradigm.

in the role [nestedElement](#page-119-3), those [EOCEventRef](#page-119-0)s shall reference either:

**[at the time when the Swc Timing Description is complete](#page-162-4)**.c*()*

• [TimingEvent](#page-253-2) in the role [event](#page-120-1) or

• [BswTimingEvent](#page-216-0) in the role [event](#page-120-1)

<span id="page-142-0"></span>**4.1.4 Data flow within an LET Interval**

[letInterval](#page-118-8) are possible - in Figure [4.11.](#page-143-0)

<span id="page-142-1"></span>**Tags:** atp.Status=draft

*Aggregated by* [EOCExecutableEntityRefGroup](#page-118-2)[.letDataExchangeParadigm](#page-118-9)

terminate event of the LET interval.

atp.EnumerationLiteralIndex=0

atp.EnumerationLiteralIndex=1

[letDataExchangeParadigm](#page-118-9)=[intraLetEOC](#page-142-2).c*()*

*Enumeration* **LetDataExchangeParadigmEnum**

**Tags:**

**Tags:**

<span id="page-142-2"></span>atp.Status=draft

implicit semantics.

atp.Status=draft

*Literal Description*

[tityRefGroup](#page-118-2)s which reference different LET intervals.

Platform

LET Interval

A' RE C' <sup>1</sup> B' RE<sup>2</sup>

**A to C latency**

B''

B' C' RE<sup>1</sup> RE<sup>2</sup>

A'

LET Interval

B' C' RE<sup>1</sup> RE<sup>2</sup>

A' RE C' <sup>1</sup> B' RE<sup>2</sup>

**INTER\_LET\_ONLY**

<span id="page-143-0"></span>**INTRA\_LET\_EOC**

B''

**A to C latency**

**[time when the Swc Timing Description is complete](#page-162-4)**.c*()*

A B C

Period

A B C

**Figure 4.11: Data exchange paradigms within an LET interval**

The [letDataExchangeParadigm](#page-118-9) shall only apply to [EOCExecutableEntityRe](#page-118-2)[fGroup](#page-118-2)s used in the context of an LET interval and shall therefore be constrained to

<span id="page-143-1"></span>**[constr\_6908]**{DRAFT} **Restriction of [EOCExecutableEntityRefGroup](#page-118-2).[let-](#page-118-9)[DataExchangeParadigm](#page-118-9)** dThe attribute [letDataExchangeParadigm](#page-118-9) shall exist only if the [letInterval](#page-118-8) in the same same [EOCExecutableEntityRefGroup](#page-118-2) references a [TimingDescriptionEventChain](#page-39-1).[category](#page-230-1)==[LET\\_INTERVAL](#page-40-3) **[at the](#page-162-4)**

144 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

A'

A B C

A B C

reflect that.

A RE<sup>1</sup> B RE<sup>2</sup> C

ExecutableEntitiesCluster #1

Platform

AUTOSAR CP R23-11

A B C

A B C

**t**

RunnableEntity Label

Shadow Copy

<span id="page-144-0"></span>**4.2 System Level Logical Execution Time**

(heterogenous) CP ECUs and/or AP Machines [\[9\]](#page-12-8).

than the period,

development process.

<span id="page-144-1"></span>**4.2.1 SL-LET Interval Definition**

and the [response](#page-40-1) (see [\[TPS\\_TIMEX\\_00114\]](#page-39-4)).

[LET](#page-250-2).[category](#page-230-1)==[SL\\_LET\\_RELEASE](#page-49-4)c*[\(RS\\_TIMEX\\_00022\)](#page-164-15)*

[ventSLLET](#page-250-2).[category](#page-230-1)==[SL\\_LET\\_TERMINATE](#page-49-5)c*[\(RS\\_TIMEX\\_00022\)](#page-164-15)*

*[TIMEX\\_00026\)](#page-164-16)*

runnable entities (and therefore CP only) on a local ECU, SL-LET:

LET must preserve the data flow semantics of the SL-LET model.

tributed clocks that have a bounded synchronization accuracy,

<span id="page-144-3"></span>[System Level Logical Execution Time](#page-144-3) ([SL-LET](#page-144-2)) builds upon the concept of [Logical Execution Time](#page-132-3) but targets a system-level view, e.g. between ports on

While the scope of [LET](#page-132-4) in AUTOSAR is to specify a time interval for the execution of

• addresses the data flow on arbitrary ports (e.g., ports of functional blocks, SWCs, services) and allows to specify latencies (resp. SL-LET interval durations) larger

• allows to incorporate distributed communication by explicitly addressing dis-

• can be applied already on the functional level and decomposed throughout the

The assumption of instantaneous SL-LET events for read and write actions implies that those actions take place in logically zero time. A correct implementation of SL-

Modeling of SL-LET starts with a categorized [TimingDescriptionEventChain](#page-39-1).

<span id="page-144-6"></span>**[TPS\_TIMEX\_00125]**{DRAFT} **Representation of an SL-LET interval in a [TimingDescriptionEventChain](#page-39-1)** dAn SL-LET Interval shall be described by a [TimingDescriptionEventChain](#page-39-1).[category](#page-230-1)==[SL\\_LET\\_INTERVAL](#page-40-4)c*[\(RS\\_-](#page-164-16)*

The [TimingDescriptionEventChain](#page-39-1).[category](#page-230-1)==[SL\\_LET\\_INTERVAL](#page-40-4) shall reference two [TDEventSLLET](#page-250-2)s to represent the [stimulus](#page-40-0) (see [\[TPS\\_TIMEX\\_00111\]](#page-39-3))

<span id="page-144-4"></span>**[TPS\_TIMEX\_00115]**{DRAFT} **Representation of an SL-LET interval release** dAn SL-LET Interval release shall be described by [stimulus](#page-40-0) referencing a [TDEventSL-](#page-250-2)

<span id="page-144-5"></span>**[TPS\_TIMEX\_00116]**{DRAFT} **Representation of an SL-LET interval terminate** dAn SL-LET Interval terminate shall be described by [response](#page-40-1) referencing a [TDE-](#page-250-2)

145 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-144-2"></span>Platform

MultidimensionalTime + cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

+accuracy 0..1

+accuracyExt 0..1

TDLETZoneClock

+accuracyInt 0..1

Identifiable

+lower 0..1

Identifiable

TimingClockSyncAccuracy

**Figure 4.12: TDLETZoneClock and TimingClockSyncAccuracy**

The attribute [TimingDescriptionEventChain](#page-39-1).[isPipeliningPermitted](#page-40-8) is provided to specify whether the [TimingDescriptionEventChain](#page-39-1).[category](#page-230-1)==[SL\\_-](#page-40-4)

<span id="page-145-1"></span>**[constr\_6816]**{DRAFT} **Restricted usage of [TimingDescriptionEventChain](#page-39-1)[.](#page-40-8) [isPipeliningPermitted](#page-40-8) in [TimingDescriptionEventChain](#page-39-1)** dThe attribute [isPipeliningPermitted](#page-40-8) shall only exist if the [TimingDescription-](#page-39-1)

A [TimingDescriptionEvent](#page-252-0) used in this context may reference an optional [Tim](#page-252-0)[ingDescriptionEvent](#page-252-0).[clockReference](#page-252-4) [\(4.2.2\)](#page-147-0) but shall be locked out for other

<span id="page-145-2"></span>**[constr\_6817]**{DRAFT} **Restricted usage of [TimingDescriptionEvent](#page-252-0).[clock-](#page-252-4)[Reference](#page-252-4)** dThe reference [TimingDescriptionEvent](#page-252-0).[clockReference](#page-252-4) shall

The listing in [C.12](#page-188-2) shows an ARXML which specifies the timing description event chain and timing description events. Pictorially, figure [4.13](#page-146-1) shows a simplified model of an

146 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

+upper 0..1

TimingDescription TimingDescriptionEvent

«atpVariation,atpSplitable» +platformTimeBase 0..1

+clockReference 0..1

TimingClock

+globalTimeSubDomain 0..\*

GlobalTimeDomain

[LET\\_INTERVAL](#page-40-4) **must** use a pipelined execution or not [\[9\]](#page-12-8).

exist if (and only if), the [TimingDescriptionEvent](#page-252-0) has a:

[EventChain](#page-39-1).[category](#page-230-1)==[SL\\_LET\\_INTERVAL](#page-40-4).c*()*

• [category](#page-230-1)==[SL\\_LET\\_RELEASE](#page-49-4) or

• [category](#page-230-1)==[SL\\_LET\\_TERMINATE](#page-49-5)

contexts other than SL-LET.

c*()*

SL-LET interval.

+ debounceTime: TimeValue [0..1] + domainId: PositiveInteger [0..1] + syncLossTimeout: TimeValue [0..1]

<span id="page-145-0"></span>+offsetTimeDomain 0..1

FibexElement UploadableDesignElement

«atpVariation,atpSplitable»

Platform

tdeB: TDEventSLLET category = SLLET\_TERMINATE

> apPortX: PPortPrototype

<span id="page-146-1"></span>apClockRefX: TDLETZoneClock

chainA: TimingDescriptionEventChain isPipeliningPermitted = false category = SLLET\_INTERVAL

stimulus response

port port

--

 

clockReference clockReference

**Figure 4.13: SL-LET Interval Model**

The timing parameters of an SL-LET interval are specified in the same fashion as an LET interval and shall be specified according to the explanation in [4.1.1.](#page-132-2) Example

Figure [4.14](#page-146-2) shows an example regarding *execution order*. The release and terminate event of the SL-LET interval SLLET<sup>1</sup> is related to the required port of Swc01 and the provided port of Swc02. This implies the execution order R<sup>1</sup> → R<sup>2</sup> → R<sup>3</sup> for the

<span id="page-146-2"></span>Swc01 Swc02

**Figure 4.14: Execution order with SL-LET events related to TDEventSLLET**

147 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

SL-LET<sup>1</sup>

R3

R2

tdeA: TDEventSLLET category = SLLET\_RELEASE

> cpClockRefA: TDLETZoneClock

ARXMLs are shown in [C.12](#page-188-2) (duration) and [C.12](#page-188-2) (recurrence).

R1

runnable entities. The example is platform agnostic.

cpPortA: RPortPrototype

<span id="page-146-0"></span>**4.2.1.1 Execution Order**

Platform

<span id="page-147-1"></span>([LET Zone](#page-147-1)s) are an extension within the domain of [SL-LET](#page-144-2). The background is that timing description events in a timing event chain *may* have actual different physical time bases ([LET Zone Clock](#page-147-2)s) and therefore need to reference those [LET Zone](#page-147-2)

In a deployment view [LET Zone Clock](#page-147-2)s may be structured in a tree-based hierarchy. As the tree is descended from a high-level to a low-level view, thus the time bases [\(](#page-147-2) [LET Zone Clock](#page-147-2))s move from a logical high-level e.g. vehicle-level to a e.g. logical

Figure [4.15](#page-147-3) shows a graphical example of these concepts. In this example 3 LETzones are used to represent the hierarchy, in principal any number of LET Zones could be possible but the synchronization accuracy is always between the upper and lower

A LET-zone called T Z<sup>A</sup> is represented by a [TDLETZoneClock](#page-251-0). By referencing the corresponding [TimingClock](#page-251-1)s within the [TimingDescriptionEvent](#page-252-0)s, a SL-LET interval can either be specified between the LET zones T Z<sup>1</sup> and T Z<sup>2</sup> or on a higher

The LET-zone T Z<sup>B</sup> is a lower LET-zone of T ZA, if there exists a [TimingClockSyn](#page-251-2)[cAccuracy](#page-251-2).[upper](#page-251-3) referring to a [TDLETZoneClock](#page-251-0) A and a [lower](#page-251-4) pointing to [TDLETZoneClock](#page-251-0) B. This definition can be applied recursively, so if T Z<sup>C</sup> is a lower LET-zone of T Z<sup>B</sup> and T Z<sup>B</sup> is a lower LET-zone of T ZA, then T Z<sup>C</sup> is also a lower LET-

The internal synchronization accuracy requirement 0,int (attribute [accuracyInt](#page-251-5) of [TDLETZoneClock](#page-251-0)) is therefore used as a wrapper to abstract lower LET-zones of

Different LET zone clocks (which can be specified by [TDLETZoneClock](#page-251-0)) are synchronized in a hierarchical manner. This relation can be specified by the element [TimingClockSyncAccuracy](#page-251-2). Figure [4.12](#page-145-0) shows the relation between the elements.

<span id="page-147-3"></span>**Figure 4.15: Exemplary definition of three LET Zones within a vehicle**

In Figure [4.15,](#page-147-3) the internal synchronization accuracy requirement of 0,int = 30µs, which is given as an attribute of [TDLETZoneClock](#page-251-0), is fulfilled, since the worst-case between

148 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

The corresponding ARXML specification is shown in listing [C.12.](#page-188-2)

<span id="page-147-2"></span>[Clock](#page-147-2)s discretely to determine synchronization accuracy for a SL-LET interval.

<span id="page-147-0"></span>**4.2.2 SL-LET Time Zones**

low-level sensor/actuator-level.

zone of T ZA.

T Z0.

LET zones (timing description event end points).

hierarchical level with respect to LET zone T Z0.

Platform

any two lower LET-zones of T Z<sup>0</sup> is 1,ext + 0,<sup>1</sup> + 0,<sup>2</sup> + 2,ext = 0µs + 10µs + 5µs + 0µs =

Figure [4.16](#page-148-1) shows an example when the LET zone T Z<sup>2</sup> shall include further lower LET zones. At the end, the SL-LET interval SL-LET-1 will reference the zone clock ZC<sup>1</sup> and the - not yet defined - zone clock ZCx. Such a hierarchical concretization can be constrained in advance, by specifying the attributes [accuracyExt](#page-251-6) and [accuracyInt](#page-251-5)

Without knowledge of the specific lower LET zones, a SL-LET interval SL-LET-1 can be specified with respect to ZC2. If both, the release as well as the terminate event of the SL-LET interval relate to ZC2, the internal synchronization accuracy [accuracyInt](#page-251-5) of ZC<sup>2</sup> has to be considered. This abstracts the synchronization between any two lower LET-zones of T Z2. If only one of the two events relates to ZC<sup>2</sup> and the other one for example relates to ZC1, the external synchronization accuracy [accuracyExt](#page-251-6) of ZC<sup>2</sup> has to be considered. This abstracts the synchronization accuracy between a lower

<span id="page-148-1"></span>**Figure 4.16: Exemplary definition of hierarchical LET Zones**

<span id="page-148-3"></span>**[TPS\_TIMEX\_00123]**{DRAFT} **Purpose of [TimingClock](#page-251-1)** dThe meta-class [Timing-](#page-251-1)[Clock](#page-251-1) provides and abstract model of a timing extensions time base.c*[\(RS\\_TIMEX\\_-](#page-163-2)*

<span id="page-148-4"></span>**[TPS\_TIMEX\_00119]**{DRAFT} **Purpose of [TDLETZoneClock](#page-251-0)** dThe meta-class [TDLETZoneClock](#page-251-0) is a specialization of [TimingClock](#page-251-1) and represents a [LET Zone](#page-147-2)

<span id="page-148-2"></span>**[TPS\_TIMEX\_00118]**{DRAFT} **Usage of [TimingClock](#page-251-1).[platformTimeBase](#page-251-7)** dThe reference [TimingClock](#page-251-1).[platformTimeBase](#page-251-7) refers to an actual time base [Glob-](#page-224-0)

149 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[alTimeDomain](#page-224-0) on CP/AP platform level.c*[\(RS\\_TIMEX\\_00001\)](#page-163-2)*

15µs ≤ 30µs.

of [TDLETZoneClock](#page-251-0).

LET-zone of T Z<sup>2</sup> and any foreign LET-zone.

<span id="page-148-0"></span>**4.2.2.1 SL-LET Zone Clocks**

[Clock](#page-147-2).c*[\(RS\\_TIMEX\\_00026\)](#page-164-16)*

*[00001\)](#page-163-2)*

This section details the [TimingClock](#page-251-1).

Platform

<span id="page-149-2"></span>**[TPS\_TIMEX\_00100]**{DRAFT} **Optionality of [accuracyInt](#page-251-5)** dIf the attribute [accu](#page-251-5)[racyInt](#page-251-5) is unspecified, it shall be treated as zero. This is the case, if a LET-zone has

<span id="page-149-3"></span>**[TPS\_TIMEX\_00101]**{DRAFT} **Semantics of [accuracyInt](#page-251-5)** dThe attribute [accu](#page-251-5)[racyInt](#page-251-5) constrains an upper-bounds for any combination of two [accuracy](#page-251-8)s of referenced [TimingClockSyncAccuracy](#page-251-2)s plus the [accuracyExt](#page-251-6)s of the [TDLET-](#page-251-0)[ZoneClock](#page-251-0)s, that are referenced by those [TimingClockSyncAccuracy](#page-251-2)s.c*[\(RS\\_-](#page-164-16)*

<span id="page-149-4"></span>**[TPS\_TIMEX\_00103]**{DRAFT} **Optionality of [accuracyExt](#page-251-6)** dIf the attribute [accu](#page-251-6)[racyExt](#page-251-6) is unspecified, it shall be treated as zero. This is the case, if a LET-zone has

<span id="page-149-5"></span>**[TPS\_TIMEX\_00104]**{DRAFT} **Semantics of [accuracyExt](#page-251-6)** dThe attribute [accura](#page-251-6)[cyExt](#page-251-6) constrains an upper-bounds for any [TimingClockSyncAccuracy](#page-251-2).[accuracy](#page-251-8) plus the [accuracyExt](#page-251-6) of the [TDLETZoneClock](#page-251-0), that is referenced by the [Timing-](#page-251-2)

<span id="page-149-6"></span>**[TPS\_TIMEX\_00105]**{DRAFT} **Purpose of [TimingClockSyncAccuracy](#page-251-2)** dA [Tim](#page-251-2)[ingClockSyncAccuracy](#page-251-2) is used to describe the synchronization accuracy between

<span id="page-149-7"></span>**[TPS\_TIMEX\_00106]**{DRAFT} **Purpose of [TimingClockSyncAccuracy](#page-251-2).[upper](#page-251-3)** dThe reference [upper](#page-251-3) is used to refer to a higher level [TimingClock](#page-251-1), from which

<span id="page-149-8"></span>**[TPS\_TIMEX\_00107]**{DRAFT} **Purpose of [TimingClockSyncAccuracy](#page-251-2).[lower](#page-251-4)** dThe reference [lower](#page-251-4) is used to refer a lower level [TimingClock](#page-251-1), which is derived

<span id="page-149-9"></span>**[TPS\_TIMEX\_00108]**{DRAFT} **Usage of the attribute [accuracy](#page-251-8) of [Timing-](#page-251-2)[ClockSyncAccuracy](#page-251-2)** dThe attribute [accuracy](#page-251-8) of [TimingClockSyncAccuracy](#page-251-2) specifies the synchronization accuracy between the higher level [TDLETZoneClock](#page-251-0), which is referenced by the [upper](#page-251-3) attribute and a lower level [TDLETZoneClock](#page-251-0), which

<span id="page-149-10"></span>**[TPS\_TIMEX\_00109]**{DRAFT} **Optionality of [accuracy](#page-251-8)** dIf the attribute [accuracy](#page-251-8)

This section describes the support for specifying timing models for *software clusters*. The notion of software cluster and its purpose are described in more detail in [\[10\]](#page-12-9).

150 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

no lower LET-zones.c*[\(RS\\_TIMEX\\_00026\)](#page-164-16)*

no lower LET-zones.c*[\(RS\\_TIMEX\\_00026\)](#page-164-16)*

[ClockSyncAccuracy](#page-251-2).c*[\(RS\\_TIMEX\\_00026\)](#page-164-16)*

<span id="page-149-0"></span>**4.2.2.2 SL-LET Zone Clock Accuracy**

two [TimingClock](#page-251-1)s.c*[\(RS\\_TIMEX\\_00026\)](#page-164-16)*

a lower level [TimingClock](#page-251-1) is derived.c*[\(RS\\_TIMEX\\_00026\)](#page-164-16)*

from a higher level [TimingClock](#page-251-1).c*[\(RS\\_TIMEX\\_00026\)](#page-164-16)*

is referenced by the [lower](#page-251-4) attribute.c*[\(RS\\_TIMEX\\_00026\)](#page-164-16)*

<span id="page-149-1"></span>**4.3 Classic Platform Software Clusters**

is not specified, it shall be treated as zero.c*[\(RS\\_TIMEX\\_00026\)](#page-164-16)*

*[TIMEX\\_00026\)](#page-164-16)*

Platform

During system design *software clusters* are defined. Software clusters consist of an arbitrary number of software components as sketched in Figure [4.17.](#page-150-0) The internal structure of those software clusters, like further composition software components and atomic software components, are not known at system design time. Typically, those internals, especially the internal behaviors of the atomic software components along with runnable entities, are the result of further steps taken during the development of the software components. Eventually, the runnable entities need to be assigned to appropriate operating system tasks to ensure the proper execution and therefore a correct provision of the expected functionality realized by the runnable entities. Or, in other words, the operating system being used must provide the needed execution contexts for the runnable entities of a software cluster, if the software cluster is supposed to

ARElement

«atpVariation,atpSplitable»

**Figure 4.17: Software Cluster Overview**

In order to provide a frame at the beginning and during the system design, the elements available in TIMEX are used for describing the temporal and dynamic requirements and characteristics imposed on the execution environment that is needed for proper execution of the software cluster's runnable entities. The notion behind the described approach is that the execution contexts needed by possible runnable entities of a software cluster are abstracted using the elements [TimingDescriptionEvent](#page-252-0),

151 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

--- 

-

«atpVariation,atpSplitable»

+rootSoftwareComposition «atpVariation,atpSplitable» 0..1

> -

<span id="page-150-0"></span>SwComponentPrototypeAssignment

 -

+swComposition

 -

+softwareComposition

0..\*

ARElement AtpStructureElement UploadableDesignElement

CpSoftwareCluster + softwareClusterId: PositiveInteger [0..1]

+swComponentAssignment 0..\*

«atpSplitable,atpVariation» +swCluster 0..\*

provide such temporal and dynamic resources.

System + containerIPduHeaderByteOrder: ByteOrderEnum [0..1] + ecuExtractVersion: RevisionLabelString [0..1] + pncVectorLength: PositiveInteger [0..1] + pncVectorOffset: PositiveInteger [0..1] + systemVersion: RevisionLabelString [0..1]

--- 

-

-

 -

 -

Platform

AUTOSAR CP R23-11

SwComponentType

0..1 {redefines atpType}

AtpPrototype Identifiable

AtpPrototype

CompositionSwComponentType

«isOfType»

RootSwCompositionPrototype

SwComponentPrototype

«instanceRef»

«atpVariation,atpSplitable»

+component 0..\*

+swComponent 0..1

ARElement

ARElement

AtpStructureElement UploadableDesignElement System

CpSoftwareCluster + softwareClusterId: PositiveInteger [0..1]

+swCluster 0..\*

«atpSplitable,atpVariation»

[TimingDescriptionEventChain](#page-39-1), and [TimingConstraint](#page-252-1) to specify the temporal parameters of such execution contexts. The execution context is called *dispatcher* as an abstraction for a system event that occurs to activate the execution of a set of

The way the AUTOSAR elements are utilized is described in the remaining part of this

Since software clusters are defined during system design respectively on the AUTOSAR software system level, the system timing view ([SystemTiming](#page-25-1)) is used

+system

0..1

<span id="page-151-1"></span>**Figure 4.18: System timing used to specify the timing for one or more software clusters**

A system timing describing the timing model for a software cluster or a group of software clusters references a system that in turn references one or more software clusters. In the latter case, the scope of the timing model is the set of referenced software clusters. Primarily, the timing model of a system timing for a software cluster contains the definition of the execution context – dispatchers – required for the proper execution

<span id="page-151-4"></span>**[TPS\_TIMEX\_00127]**{DRAFT} **[SystemTiming](#page-25-1) of classic platform software clusters** dA [SystemTiming](#page-25-1) which references a [System](#page-248-0).[category](#page-230-1)== SW\_CLUSTER\_SYSTEM\_DESCRIPTION ([TPS\_SYST\_01003]) is intended to observe

<span id="page-151-2"></span>The value of the attribute [category](#page-230-1) of a [TimingDescriptionEvent](#page-252-0) indicates if the timing description represents the entry point or the exit point point of a dispatcher. The value [DISPATCH\\_ENTRY\\_POINT](#page-151-2) indicates the point in time the dispatcher is entered. And the value [DISPATCH\\_EXIT\\_POINT](#page-151-3) indicates the point in time the dispatcher is

152 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

of the runnable entities that are later defined in the development.

the timing of Classic Platform software clusters.c*()*

<span id="page-151-0"></span>**4.3.1 Specifying a Dispatcher**

<span id="page-151-3"></span>exited.

for creating the corresponding timing models. This is shown in the Figure [4.18.](#page-151-1)

runnable entities in the target system.

TimingExtension

SystemTiming

section.

Platform

<span id="page-152-1"></span>**[constr\_4561] Usage of the category value [DISPATCH\\_ENTRY\\_POINT](#page-151-2) in [Tim](#page-252-0)[ingDescriptionEvent](#page-252-0)** dThe value [DISPATCH\\_ENTRY\\_POINT](#page-151-2) of the attribute [cat](#page-230-1)[egory](#page-230-1) of a [TimingDescriptionEvent](#page-252-0) shall be set if and only if the timing description event plays the role of a stimulus event and the corresponding timing description event chain, referencing this timing description event, represents a dispatcher in the

<span id="page-152-2"></span>**[constr\_4562] Usage of the category value [DISPATCH\\_EXIT\\_POINT](#page-151-3) in [Tim](#page-252-0)[ingDescriptionEvent](#page-252-0)** dThe value [DISPATCH\\_EXIT\\_POINT](#page-151-3) of the attribute [cate](#page-230-1)[gory](#page-230-1) of a [TimingDescriptionEvent](#page-252-0) shall be set if and only if the timing description event plays the role of a response event and the corresponding timing description event chain, referencing this timing description event, represents a dispatcher in the context

As sketched in Figure [4.19](#page-152-0) a dispatcher for a software cluster is specified by a timing description event chain [TimingDescriptionEventChain](#page-39-1). The timing description event chain references two timing description events [TimingDescriptionEvent](#page-252-0)s representing the dispatcher's entry point (stimulus event of the timing description event chain) and the dispatcher's exit point (response event of the timing description event chain). The value of the first element's attribute [category](#page-230-1) is [DISPATCH\\_ENTRY\\_-](#page-151-2) [POINT](#page-151-2); and the value of the latter element's attribute [category](#page-230-1) is [DISPATCH\\_EXIT\\_-](#page-151-3) [POINT](#page-151-3). The complex timing event [TDEventComplex](#page-77-1) is used for the purpose to indicate the event that occurs when the dispatcher is entered and exited. The complex timing event is used because both timing description events are not referencing an *observable* location, like the other types of timing description events. The event occurrence expression of the complex timing event may be used to specify the particular

Dispatch Entry Point Dispatch Exit Point

Timing Description Event Chain Stimulus Response

category = DISPATCH\_ENTRY\_POINT category = DISPATCH\_EXIT\_POINT

**Figure 4.19: Specifying a Dispatcher for a Software Cluster**

The listing [C.11](#page-185-0) shows an ARXML fragment that matches what is shown in Figure [4.19.](#page-152-0) It specifies a timing description event chain, and two timing description events representing the entry and exit point of this dispatcher. The former timing description event

153 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

event supposed to occur in case of entering and exiting the dispatcher.

context of describing timing of a software cluster.c*()*

of describing timing of a software cluster.c*()*

Timing Description Event Complex

Dispatcher

<span id="page-152-0"></span>Execution Suspended

Platform

AUTOSAR CP R23-11

Timing Description Event Complex

plays the role *stimulus* and the latter timing description event plays the role *response*

The attribute [category](#page-230-1) of a [TimingDescriptionEvent](#page-252-0) indicates the use of this element in the context of timing models for software clusters respectively dispatchers.

The value of the attribute [category](#page-230-1) of a [TimingDescriptionEvent](#page-252-0) indicates if the timing description event represents the dispatch entry point of a dispatcher belonging to a software cluster or the dispatch exit point of a dispatcher belonging to a software cluster. The value [DISPATCH\\_ENTRY\\_POINT](#page-151-2) indicates the point in time the dispatcher is entered respectively activated. And the value [DISPATCH\\_EXIT\\_POINT](#page-151-3) indicates the point in time the dispatcher is exited respectively terminated. For more details refer to section [3.3.2](#page-48-0) and in particular constraints [\[constr\\_4559\]](#page-49-7), [\[constr\\_4561\]](#page-152-1) and

The timing parameters of a dispatcher are specified in the same fashion as an LET interval and shall be specified according to the explanation in [4.1](#page-132-1) particularly the *max-*

A latency timing constraint is imposed on a timing description event chain representing a dispatcher and the attribute [maximum](#page-94-3) specifies the maximum execution time of the dispatcher, as shown in Figure [4.20.](#page-153-1) The value of the attribute [minimum](#page-94-2) shall be set to zero (0) because it is not expected that a dispatcher *must* execute for a minimum

**1 2 3**

<span id="page-153-1"></span>**Figure 4.20: Maximum execution time of a dispatcher**

As depicted in Figure [4.20](#page-153-1) the timing parameters of a dispatcher are specified by a latency timing constraint and periodic event triggering constraint. The latency timing constraint specifies the maximum execution time of a dispatcher within the given period

The listing [C.11](#page-185-0) shows an ARXML fragment which defines a latency timing constraint of 500µs that is imposed on the timing description event chain — dispatcher — defined in

154 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Dispatch Entry Point

Dispatch Exit Point

of the timing description event chain representing the dispatcher.

<span id="page-153-0"></span>**4.3.2 Specifying Timing Parameters of a Dispatcher**

*imum execution time* (*duration*) of a dispatcher.

Period

Maximum Execution Time of Dispatcher

specified by the periodic event triggering constraint.

Jitter

Dispatch Entry Point

[\[constr\\_4562\]](#page-152-2).

period of time.

Platform

AUTOSAR CP R23-11

*time*

Activation/Start of dispatcher Dispatch Entry Point #

> Execution Suspended

Dispatch Exit Point

listing [C.11.](#page-185-0) In essence, this latency timing constraint specifies the maximum execution

The recurrence of a dispatcher is specified using the periodic event triggering constraint [PeriodicEventTriggering](#page-100-0). This timing constraint is imposed on the stimulus event — the entry point of the dispatcher — of the timing description event chain representing a dispatcher. The listing [C.11](#page-185-0) shows an ARXML fragment which defines a periodic event triggering constraint that specifies a recurrence of 10ms; in other words the dispatcher is entered every 10ms. Note that the execution of a dispatcher is sup-

Eventually, the executable entities belonging to the internal behavior of atomic software components within the software clusters shall be assigned to temporal and dynamic resources that are provided by the available *host* software cluster. Since the temporal resource is either a dispatcher or a LET interval, the executable entities need to be

In both cases the capabilities of the element [ExecutionOrderConstraint](#page-117-0) are used for this purpose. To assign executable entities to LET intervals is described in section

An [ExecutionOrderConstraint](#page-117-0) is specified consisting of [EOCEventRef](#page-119-0)s which reference the RTE events of the executable entities that shall be assigned to the dispatcher. These [EOCEventRef](#page-119-0)s are specified as nested elements in an [EOCEx](#page-118-2)[ecutableEntityRefGroup](#page-118-2). The [triggeringEvent](#page-119-7) of the [EOCExecutableEn](#page-118-2)[tityRefGroup](#page-118-2) references the [TDEventComplex](#page-77-1) that plays the role of a dispatch

The listing [C.11](#page-185-0) shows an ARXML fragment which specifies that the runnable entity one (1) of application software component five (5), runnable entity one (1) of application software component two (2), runnable entity two (2) of application software component 15, runnable entity two (2) of application software component eight (8), runnable entity one (1) of application software component 13, and runnable entity three (3) of application software component nine (9) are executed in the context of the dispatcher called "Dispatcher10ms". Those runnable entities are all part of application software components that are part of the application software cluster called "SoftwareClusterA".

An important step during the development of AUTOSAR software systems is to specify contracts between various parties that are involved in the development. To specify provided and needed temporal and dynamic resources the *software cluster mappings* are used. The purpose of these mappings are firstly to unequivocally identify a temporal and dynamic resource, and secondly to specify the software cluster providing such

155 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

posed to be completed before the dispatcher is started — entered — again.

<span id="page-154-0"></span>**4.3.3 Mapping Executable Entities to a Dispatcher**

time of the dispatcher to be 500µs.

assigned to either of them.

entry point respectively dispatcher.

<span id="page-154-1"></span>**4.3.4 Mappings between Software Clusters**

[4.1.3](#page-139-0) in detail.

Platform

Identifiable

0..\* +tdCpSoftwareClusterResourceToTdMapping

ARElement

TDCpSoftwareClusterResourceMapping

«atpVariation,atpSplitable»

Identifiable

<span id="page-155-1"></span>\* aggr Maps a CP software cluster resource to a temporal

Mapping.variationPoint.shortLabel vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=tdCpSoftwareClusterResourceToTd Mapping.shortName, tdCpSoftwareClusterResourceToTd

resource.

**Tags:**

5

156 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

resources and specify the software clusters that request such resources. The Figure

Identifiable

**Figure 4.21: TimingCpSoftwareClusterMapping**

<span id="page-155-3"></span>**[TPS\_TIMEX\_00066] Purpose of [TDCpSoftwareClusterMappingSet](#page-155-1)** dThe element [TDCpSoftwareClusterMappingSet](#page-155-1) is used to gather a number of software

TDCpSoftwareClusterMapping

«atpVariation,atpSplitable»

0..\*

<span id="page-155-0"></span>TimingDescription

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCpSoftwareCluster

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *Packageable*

*Note* This is used to gather of classic platform software cluster mappings. **Tags:** atp.recommendedPackage=TimingExtensions

TDCpSoftwareClusterMappingSet

+timingDescription 0..1 +resource 0..1

+timingDescription 0..1

[4.21](#page-155-0) shows these mapping elements and their relationships.

ARElement

+requestor

+provider 0..1

+tdCpSoftwareClusterToTdMapping

0..\*

cluster mappings.c*[\(RS\\_TIMEX\\_00025\)](#page-164-17)*

*Class* **TDCpSoftwareClusterMappingSet**

*Element*, *[Referrable](#page-237-0)*

[TDCpSoftwareCluster](#page-157-1) [ResourceMapping](#page-157-1)

*Attribute Type Mult. Kind Note*

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

<span id="page-155-2"></span>tdCpSoftware Cluster ResourceToTd Mapping

CpSoftwareCluster + softwareClusterId: PositiveInteger [0..1] Platform

AUTOSAR CP R23-11

Identifiable

CpSoftwareClusterResource

providing CP software cluster and requesting CP software

atp.Splitkey=tdCpSoftwareClusterToTdMapping.short Name, tdCpSoftwareClusterToTdMapping.variation

\* aggr Maps a temporal resource to a mapping between a

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation

4

**Table 4.5: TDCpSoftwareClusterMappingSet**

<span id="page-156-4"></span>**[TPS\_TIMEX\_00067] Purpose of [TDCpSoftwareClusterMapping](#page-156-0)** dThe element [TDCpSoftwareClusterMapping](#page-156-0) is used to specify a mapping between a software cluster that provides a temporal and dynamic resources and the software clusters that

*Note* This is used to specify a mapping between a software cluster that provides temporal and dynamic

<span id="page-156-2"></span>provider [CpSoftwareCluster](#page-220-0) 0..1 ref This is the software cluster that provides the temporal and

**Table 4.6: TDCpSoftwareClusterMapping**

<span id="page-156-5"></span>**[constr\_4563] [TDCpSoftwareClusterMapping](#page-156-0) shall reference only dispatchers or LET intervals** dThe element [TDCpSoftwareClusterMapping](#page-156-0) shall reference as

<span id="page-156-6"></span>**[constr\_4567] Reference [provider](#page-156-2) of [TDCpSoftwareClusterMapping](#page-156-0)** dThe reference [provider](#page-156-2) of [TDCpSoftwareClusterMapping](#page-156-0) shall refer to a [CpSoft-](#page-220-0)

<span id="page-156-7"></span>**[constr\_4568] Reference [requestor](#page-156-3) of [TDCpSoftwareClusterMapping](#page-156-0)** dThe reference [requestor](#page-156-3) of [TDCpSoftwareClusterMapping](#page-156-0) shall refer to a [CpSoft-](#page-220-0)

157 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

• [TDEventComplex](#page-77-1).[category](#page-230-1)==[DISPATCH\\_ENTRY\\_POINT](#page-151-2), or

[wareCluster](#page-220-0) which represents a host software cluster.c*()*

[wareCluster](#page-220-0) which represents an application software cluster.c*()*

• [TimingDescriptionEventChain](#page-39-1).[category](#page-230-1)==[LET\\_INTERVAL](#page-40-3).

<span id="page-156-3"></span>requestor [CpSoftwareCluster](#page-220-0) \* ref This is the software cluster that requests the temporal

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCpSoftwareCluster

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

*Aggregated by* [TDCpSoftwareClusterMappingSet.](#page-155-1)[tdCpSoftwareClusterToTdMapping](#page-156-1)

resources and the software clusters that need these resources.

clusters.

**Tags:**

Point.shortLabel

<span id="page-156-0"></span>dynamic resource.

dynamic resource.

[TimingDescription](#page-252-2) 0..1 ref The timing description representing the temporal and

and dynamic resource.

*Class* **TDCpSoftwareClusterMappingSet**

need this resource.c*[\(RS\\_TIMEX\\_00025\)](#page-164-17)*

*Class* **TDCpSoftwareClusterMapping**

[Mapping](#page-156-0)

[TDCpSoftwareCluster](#page-156-0)

<span id="page-156-1"></span>tdCpSoftware ClusterToTd Mapping

timing Description

c*()*

timing description either a:

Platform

<span id="page-157-1"></span>0..1 ref The specific resource identification assigned to the temporal and dynamic resource.

<span id="page-157-2"></span>**[TPS\_TIMEX\_00068] Purpose of [TDCpSoftwareClusterResourceMapping](#page-157-1)** dThe element [TDCpSoftwareClusterResourceMapping](#page-157-1) is used to assign an unequivocal global resource identification to a temporal and dynamic resource.c*[\(RS\\_TIMEX\\_-](#page-164-17)*

*Note* This is used to assign an unequivocal global resource identification to a temporal and dynamic resource.

**Table 4.7: TDCpSoftwareClusterResourceMapping**

<span id="page-157-3"></span>**[constr\_4564] [TDCpSoftwareClusterResourceMapping](#page-157-1) shall reference only dispatchers or LET intervals** dThe element [TDCpSoftwareClusterRe-](#page-157-1)

<span id="page-157-4"></span>**[constr\_4565] Consistency of [TDCpSoftwareClusterMapping](#page-156-0) and [TDCpSoft](#page-157-1)[wareClusterResourceMapping](#page-157-1)** dThe timing descriptions referenced by the element [TDCpSoftwareClusterMapping](#page-156-0) and the element [TDCpSoftwareCluster-](#page-157-1)

The listing [C.11](#page-185-0) shows an ARXML fragment which describes that the *application* software cluster called "SoftwareClusterA" requires two temporal resources provided by the *host* software cluster called "SoftwareClusterHost". The two required temporal resources are the dispatcher called "Dispatcher10ms" and the logical execution time

In the given example, an AUTOSAR software system consists of eleven (11) composition software components. The composition software component *type* called "CSWCT01" plays the role of the root software composition software prototype of this system. The composition software component type contains two composition software component *prototypes* called "cSwcPt02" and "cSwcPt03". The composition software component type "CSWCPT02" contains two composition software component

158 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[TimingDescription](#page-252-2) 0..1 ref The timing description representing the temporal and

dynamic resource.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCpSoftwareCluster

*Aggregated by* [TDCpSoftwareClusterMappingSet.](#page-155-1)[tdCpSoftwareClusterResourceToTdMapping](#page-155-2)

*[00025\)](#page-164-17)*

timing Description

c*()*

*Class* **TDCpSoftwareClusterResourceMapping**

resource CpSoftwareCluster

Resource

[ResourceMapping](#page-157-1) shall be consistent.c*()*

interval called "Let5msInterval".

<span id="page-157-0"></span>**4.3.5 Example**

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

[sourceMapping](#page-157-1) shall reference as timing description either:

• [TDEventComplex](#page-77-1).[category](#page-230-1)==[DISPATCH\\_ENTRY\\_POINT](#page-151-2), or

• [TimingDescriptionEventChain](#page-39-1).[category](#page-230-1)==[LET\\_INTERVAL](#page-40-3).

*Attribute Type Mult. Kind Note*

Platform

cSwcPt03 CSWCT03

RootSwCompositionPrototype

cSwcPt10 CSWCT10

aSwcPt13 ASWCT13

prototypes called "cSwcPt04" and "cSwcPt09"; and the composition software component type called "CSWCT03" contains the composition software component prototypes called "cSwcPt05 and cSwcPt06". The composition software component type called "CSWCT04" contains two composition software component prototypes called "cSwcPt07" and "cSwcPt08". And last but not least, the composition software component type called "CSWCT06" contains two composition software component prototypes called "cSwcPt10" and "cSwcPt11". The composition hierarchy of the software compo-

System

cSwcPt01 CSWCT01

<span id="page-158-0"></span>**Figure 4.22: Example Software Cluster**

Each of the composition software component types called "CSWCT05", "CSWCT07", "CSWCT08", "CSWCT09", "CSWCT10" and "CSWCT11" contain three atomic software component prototypes. The names of these atomic software component prototypes are following the rule "aSwcPt##". The placeholder "##", representing a two digit number with leading zero, ranges from 01 to 18. For example, the composition software component type "CSWCT05" contains the three atomic software component prototypes called "aSwcPt01", "aSwcPt02" and "aSwcPt03". Any of the atomic software component types have an internal behavior and each of those internal behaviors consists of three runnable entities named "re#ASWCT##"; for example, the name "re1ASWCT05" denotes the first runnable entity of the atomic software component type five (5). An RTE Event — Timing Event — is specified for each of the runnable entities, and is

159 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

cSwcPt09 CSWCT09

aSwcPt10 ASWCT10

cSwcPt05 CSWCT05

aSwcPt01 ASWCT01

nents is shown in Figure [4.22.](#page-158-0)

cSwcPt04 CSWCT04

cSwcPt07 CSWCT07

aSwcPt01 ASWCT04

Legend:

cSwcPt02 CSWCT02

cSwcPt08 CSWCT08

aSwcPt07 ASWCT07

cSwcPt# Composition SW Component Prototype CSWCT# Composition SW Component Type aSwcPt# Atomic SW Component Prototype ASWCT# Atomic SW Component Type

named as follows: "teRe#ASWCT##".

Platform

AUTOSAR CP R23-11

cSwcPt6 CSWCT6

> cSwcPt11 CSWCT11

aSwcPt16 ASWCT16

cSwcPt06 CSWCT06

cSwcPt03 CSWCT03

RootSwCompositionPrototype

cSwcPt10 CSWCT10

aSwcPt13 ASWCT13

The described software system consists of two software clusters called "Software Cluster A" and "Software Cluster B". This is shown in the Figure [4.23.](#page-159-0) The software cluster A consists of the composition software components "cSwcPt04", "cSwcPt05", "cSwcPt07", "cSwcPt08" and "cSwcPt10". And the software cluster B consists of the

System

cSwcPt01 CSWCT01

<span id="page-159-0"></span>**Figure 4.23: System consisting of two Software Clusters**

The assumption is that the temporal resources, needed by the software cluster A and software cluster B, are provided by a third software cluster representing the *host* soft-

160 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

cSwcPt05 CSWCT05

aSwcPt01 ASWCT01

Software Cluster A

composition software components "cSwcPt09" and "cSwcPt11".

cSwcPt09 CSWCT09

aSwcPt10 ASWCT10

cSwcPt02 CSWCT02

cSwcPt08 CSWCT08

cSwcPt# Composition SW Component Prototype CSWCT# Composition SW Component Type aSwcPt# Atomic SW Component Prototype ASWCT# Atomic SW Component Type

> aSwcPt07 ASWCT07

cSwcPt04 CSWCT04

cSwcPt07 CSWCT07

Legend:

aSwcPt01 ASWCT04

ware cluster.

Platform

AUTOSAR CP R23-11

cSwcPt6 CSWCT6

cSwcPt06 CSWCT06

Software Cluster B

cSwcPt11 CSWCT11

aSwcPt16 ASWCT16

the maximum variation of its period with respect to a

between the occurrence of the stimulus and the occurrence of

consecutive event occurrences. In the more general case, this attribute is an array of the maximum latency between two,

event occurrences. In the more general case, this attribute is an array of the minimum latency between two, three, four, ...

events. Synchronization of timing events means that they shall occur simultaneously within a certain tolerance interval.

of the system. This includes consideration of timing relevant system behavior like task preemptions, interrupt handling,

alternatives. On the one hand, it may define a restriction for the timing behavior of the system (e.g. minimum (maximum) latency bound for a certain event sequence). In this case, a timing constraint is a requirement which the system shall fulfill. On the other hand, a timing constraint may define a guarantee for the timing behavior of the system. In this case, the system developer guarantees that the system has a certain behavior with respect to timing (e.g. a timing event is guaranteed to occur periodically with a certain maximum variation).

component consists of events and event chains. The former one describes events that can be observed and the latter one

event occurrences, neglecting variation (jitter).

predefined standard period.

the corresponding response.

three, four, ... event occurrences.

event occurrences.

resource blocking, etc.

describe their causal relationship.

<span id="page-160-0"></span>**A Reference Material**

<span id="page-160-1"></span>**A.1 Terms and Abbreviations**

Abbreviation Meaning

Term Meaning

EOC Execution Order Constraint TD Timing Description

Response End point of an event chain.

Stimulus Start point of an event chain.

The main list of terms and abbreviations are defined in [\[5\]](#page-12-4). The following table contains the list of terms and abbreviations used in the scope of this document which are not already defined in [\[5\]](#page-12-4) along with the spelled-out meaning of each of the abbreviations.

**Table A.1: Abbreviations used in the scope of this Document**

Jitter For a periodically occurring timing event, the jitter is defined as

Latency The latency of a timing event chain describes the time duration

Minimum interarrival time Describes the minimum time interval between two consecutive

Period Describes the expected time interval between two consecutive

Synchronization Synchronization focuses on the occurrence of different timing

<span id="page-160-3"></span>Timing analysis Timing analysis is a method of determining the timing behavior

<span id="page-160-2"></span>Timing constraint A timing constraint may have two different interpretation

Timing description The timing description of a system, subsystem or software

5

161 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Maximum interarrival time Describes the maximum time interval between two

Platform

system behavior – that can be observed at runtime – in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on the system, and the level of abstraction different

functionally dependent timing events. Each event chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically

decomposed into an arbitrary number of sub-chains, so called

behavior – represented by the timing event – can be observed.

computation activities of the system, whose timing behavior shall be examined. Timing paths can be expressed by event

aspect within the system. Thus, a property does not represent a constraint for the system, but a somehow gathered (e.g. measured, estimated or determined) or defined attribute of the

be fulfilled to ensure proper operation of the system. Timing requirements can be expressed by using timing constraints.

[analysis](#page-160-3) with the expected behavior defined by See

types of events are defined.

"event chain segments".

constraints.

chains.

system.

[Timing constraint](#page-160-2)s.

Timing property A timing property defines the state or value of a timing relevant

Timing requirement A timing requirement defines a restriction on timing that shall

**Table A.2: Terms used in the scope of this Document**

The constraints formulated in this document have different *actual* imposition times which denote the steps in the workflow when the respective constraint has to be im-

Some imposition times "include" other imposition times, an example for this relation is

The imposition times that are considered applicable in the scope of this document[1](#page-161-1) are

Please note that the imposition times are intentionally rendered as technical terms such that it is possible to link back from each constraint to the definition of the affected

<span id="page-161-1"></span><sup>1</sup>Different imposition times may be defined in the context of other AUTOSAR standard documents

162 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Timing validation Timing validation compares the result of See [Timing](#page-160-3)

4

Timing event A timing event is the abstract representation of a specific

Timing event chain A timing event chain describes the causal order for a set of

Timing event occurrence A timing event is said to "occur", when a specific system

Timing information Superordinate concept for timing properties and timing

Timing path A timing path defines a sequence of communication or

Timing guarantee See [Timing constraint](#page-160-2).

Term Meaning

<span id="page-161-0"></span>**A.2 Imposition Times of Constraints**

posed.

discussed in the table [A.3.](#page-162-6)

imposition time in Table [A.3.](#page-162-6)

listed in Table [A.3.](#page-162-6)

Platform

This imposition time is aimed at the time when a

This imposition time is aimed at the time when a

This imposition time is aimed at the time when a

This means that the imposition time of the constraint cannot be unambiguously defined on the level of the abstract meta-class [TimingDescriptionEvent](#page-252-0).

<span id="page-162-5"></span>Sub-classes of [TimingDescriptionEvent](#page-252-0) have imposition times associated with them (by means of constraints that refer to the subclasses) and the constraints that apply in the context of the definition of [TimingDescriptionEvent](#page-252-0) shall therefore not contain a concrete imposition time but take over the

imposition time from the applicable subclass.

**[Timing Description is complete](#page-162-0)**.

5

163 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Example: subclass [TDEventVfb](#page-50-1) is associated with the imposition time **[at the time when the VFB](#page-162-0)**

This imposition time is aimed at the time when a Swc

This imposition time is aimed at the time when a Bsw Timing is complete. This applies for both the Bsw Module Timing and the Bsw Composition Timing.

Some constraints, however, *may* also be meaningful in the context of other imposition

VFB Timing is complete.

System Timing is complete.

Ecu-wide Timing is complete.

Timing is complete.

times, applicable for other *AUTOSAR platforms*.

<span id="page-162-6"></span>Imposition Time Description

**at the time when the VFB Timing Description is**

**at the time when the Swc Timing Description is**

**System Timing Description**

**at the time when the Bsw Timing Description is**

**at the time when the Ecu Timing Description is**

**at the imposition time associated with the concrete subclass of TimingDescriptionEvent**

**at the time when the**

<span id="page-162-0"></span>**complete**

<span id="page-162-4"></span>**complete**

<span id="page-162-2"></span>**complete**

<span id="page-162-3"></span>**complete**

<span id="page-162-1"></span>**is complete**

Platform

This means that the imposition time is relative to the concrete subclass of [TimingExtension](#page-253-0) (Timing

• [at the time when the VFB Timing](#page-162-0)

• [at the time when the Swc Timing](#page-162-4)

• [at the time when the Bsw Timing](#page-162-2)

• [at the time when the Ecu Timing](#page-162-3)

[\[TPS\\_TIMEX\\_00004\]](#page-94-8) [\[TPS\\_TIMEX\\_00005\]](#page-114-5) [\[TPS\\_TIMEX\\_00006\]](#page-98-2) [\[TPS\\_TIMEX\\_00007\]](#page-117-6) [\[TPS\\_TIMEX\\_00008\]](#page-130-1) [\[TPS\\_TIMEX\\_00010\]](#page-99-5) [\[TPS\\_TIMEX\\_00011\]](#page-104-4) [\[TPS\\_TIMEX\\_00012\]](#page-105-2) [\[TPS\\_TIMEX\\_00013\]](#page-107-2) [\[TPS\\_TIMEX\\_00014\]](#page-110-3) [\[TPS\\_TIMEX\\_00015\]](#page-113-5) [\[TPS\\_TIMEX\\_00016\]](#page-49-8) [\[TPS\\_TIMEX\\_00017\]](#page-52-2) [\[TPS\\_TIMEX\\_00018\]](#page-53-5) [\[TPS\\_TIMEX\\_00019\]](#page-55-2) [\[TPS\\_TIMEX\\_00020\]](#page-59-3) [\[TPS\\_TIMEX\\_00021\]](#page-62-3) [\[TPS\\_TIMEX\\_00022\]](#page-64-6) [\[TPS\\_TIMEX\\_00023\]](#page-65-6) [\[TPS\\_TIMEX\\_00024\]](#page-66-4) [\[TPS\\_TIMEX\\_00025\]](#page-70-6) [\[TPS\\_TIMEX\\_00026\]](#page-71-4) [\[TPS\\_TIMEX\\_00027\]](#page-76-3) [\[TPS\\_TIMEX\\_00028\]](#page-71-5) [\[TPS\\_TIMEX\\_00029\]](#page-73-2) [\[TPS\\_TIMEX\\_00030\]](#page-74-4) [\[TPS\\_TIMEX\\_00031\]](#page-75-4) [\[TPS\\_TIMEX\\_00032\]](#page-23-3) [\[TPS\\_TIMEX\\_00033\]](#page-24-2) [\[TPS\\_TIMEX\\_00034\]](#page-25-2) [\[TPS\\_TIMEX\\_00035\]](#page-26-3) [\[TPS\\_TIMEX\\_00036\]](#page-29-3) [\[TPS\\_TIMEX\\_00038\]](#page-120-0) [\[TPS\\_TIMEX\\_00039\]](#page-57-4) [\[TPS\\_TIMEX\\_00041\]](#page-120-2) [\[TPS\\_TIMEX\\_00042\]](#page-51-7) [\[TPS\\_TIMEX\\_00043\]](#page-50-2) [\[TPS\\_TIMEX\\_00044\]](#page-59-4) [\[TPS\\_TIMEX\\_00045\]](#page-62-4) [\[TPS\\_TIMEX\\_00046\]](#page-120-3) [\[TPS\\_TIMEX\\_00047\]](#page-120-4) [\[TPS\\_TIMEX\\_00048\]](#page-121-0) [\[TPS\\_TIMEX\\_00052\]](#page-68-4) [\[TPS\\_TIMEX\\_00053\]](#page-27-4) [\[TPS\\_TIMEX\\_00118\]](#page-148-2)

[\[TPS\\_TIMEX\\_00007\]](#page-117-6) [\[TPS\\_TIMEX\\_00010\]](#page-99-5) [\[TPS\\_TIMEX\\_00011\]](#page-104-4) [\[TPS\\_TIMEX\\_00012\]](#page-105-2) [\[TPS\\_TIMEX\\_00013\]](#page-107-2) [\[TPS\\_TIMEX\\_00014\]](#page-110-3) [\[TPS\\_TIMEX\\_00015\]](#page-113-5) [\[TPS\\_TIMEX\\_00038\]](#page-120-0) [\[TPS\\_TIMEX\\_00041\]](#page-120-2) [\[TPS\\_TIMEX\\_00046\]](#page-120-3) [\[TPS\\_TIMEX\\_00047\]](#page-120-4) [\[TPS\\_TIMEX\\_00048\]](#page-121-0)

• [at the time when the System Timing](#page-162-1)

[Description is complete](#page-162-0)

[Description is complete](#page-162-4)

[Description is complete](#page-162-1)

[Description is complete](#page-162-2)

[Description is complete](#page-162-3)

4

**Table A.3: Imposition Times considered in the scope of this document**

The following table references the requirements specified in AUTOSAR RS Timing

<span id="page-163-2"></span>**[RS\_TIMEX\_00001]** Timing properties [\[TPS\\_TIMEX\\_00001\]](#page-48-3) [\[TPS\\_TIMEX\\_00002\]](#page-39-5) [\[TPS\\_TIMEX\\_00003\]](#page-99-4)

[\[TPS\\_TIMEX\\_00123\]](#page-148-3)

<span id="page-163-4"></span>**[RS\_TIMEX\_00002]** Timing constraints [\[TPS\\_TIMEX\\_00003\]](#page-99-4) [\[TPS\\_TIMEX\\_00004\]](#page-94-8) [\[TPS\\_TIMEX\\_00006\]](#page-98-2)

5

164 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Extensions [\[11\]](#page-12-10) and denotes how each of them are satisfied by the meta-model.

<span id="page-163-5"></span>View) in use, namely:

**at the imposition time associated with the concrete subclass of**

<span id="page-163-0"></span>**A.3 Requirements Traceability**

**Requirement Description Satisfied by**

<span id="page-163-3"></span><span id="page-163-1"></span>**[RS\_TIMEX\_00003]** Optionality of timing constraints [\[TPS\\_TIMEX\\_00009\]](#page-20-2) **[RS\_TIMEX\_00004]** Event chains [\[TPS\\_TIMEX\\_00002\]](#page-39-5)

**TimingExtension**

Platform

[\[TPS\\_TIMEX\\_00003\]](#page-99-4) [\[TPS\\_TIMEX\\_00010\]](#page-99-5) [\[TPS\\_TIMEX\\_00011\]](#page-104-4) [\[TPS\\_TIMEX\\_00012\]](#page-105-2) [\[TPS\\_TIMEX\\_00013\]](#page-107-2) [\[TPS\\_TIMEX\\_00014\]](#page-110-3)

[\[TPS\\_TIMEX\\_00003\]](#page-99-4) [\[TPS\\_TIMEX\\_00006\]](#page-98-2) [\[TPS\\_TIMEX\\_00010\]](#page-99-5) [\[TPS\\_TIMEX\\_00011\]](#page-104-4) [\[TPS\\_TIMEX\\_00012\]](#page-105-2) [\[TPS\\_TIMEX\\_00013\]](#page-107-2)

[\[TPS\\_TIMEX\\_00007\]](#page-117-6) [\[TPS\\_TIMEX\\_00038\]](#page-120-0) [\[TPS\\_TIMEX\\_00041\]](#page-120-2) [\[TPS\\_TIMEX\\_00046\]](#page-120-3) [\[TPS\\_TIMEX\\_00047\]](#page-120-4) [\[TPS\\_TIMEX\\_00048\]](#page-121-0)

[\[TPS\\_TIMEX\\_00020\]](#page-59-3) [\[TPS\\_TIMEX\\_00042\]](#page-51-7) [\[TPS\\_TIMEX\\_00043\]](#page-50-2)

[\[TPS\\_TIMEX\\_00055\]](#page-141-1) [\[TPS\\_TIMEX\\_00057\]](#page-133-1) [\[TPS\\_TIMEX\\_00112\]](#page-133-2) [\[TPS\\_TIMEX\\_00113\]](#page-133-3) [\[TPS\\_TIMEX\\_00115\]](#page-144-4) [\[TPS\\_TIMEX\\_00116\]](#page-144-5)

[\[TPS\\_TIMEX\\_00100\]](#page-149-2) [\[TPS\\_TIMEX\\_00101\]](#page-149-3) [\[TPS\\_TIMEX\\_00103\]](#page-149-4) [\[TPS\\_TIMEX\\_00104\]](#page-149-5) [\[TPS\\_TIMEX\\_00105\]](#page-149-6) [\[TPS\\_TIMEX\\_00106\]](#page-149-7) [\[TPS\\_TIMEX\\_00107\]](#page-149-8) [\[TPS\\_TIMEX\\_00108\]](#page-149-9) [\[TPS\\_TIMEX\\_00109\]](#page-149-10)

[\[TPS\\_TIMEX\\_00014\]](#page-110-3) [\[TPS\\_TIMEX\\_00015\]](#page-113-5)

[\[TPS\\_TIMEX\\_00002\]](#page-39-5) [\[TPS\\_TIMEX\\_00005\]](#page-114-5)

[\[TPS\\_TIMEX\\_00004\]](#page-94-8) [\[TPS\\_TIMEX\\_00010\]](#page-99-5)

[\[TPS\\_TIMEX\\_00044\]](#page-59-4) [\[TPS\\_TIMEX\\_00045\]](#page-62-4)

[\[TPS\\_TIMEX\\_00020\]](#page-59-3) [\[TPS\\_TIMEX\\_00044\]](#page-59-4)

[\[TPS\\_TIMEX\\_00119\]](#page-148-4) [\[TPS\\_TIMEX\\_00125\]](#page-144-6)

4

<span id="page-164-0"></span>**[RS\_TIMEX\_00011]** Mode dependency [\[TPS\\_TIMEX\\_00049\]](#page-32-1) [\[TPS\\_TIMEX\\_00050\]](#page-32-2) [\[TPS\\_TIMEX\\_00051\]](#page-32-3)

[\[TPS\\_TIMEX\\_00006\]](#page-98-2)

[\[TPS\\_TIMEX\\_00008\]](#page-130-1)

[\[TPS\\_TIMEX\\_00006\]](#page-98-2)

[\[TPS\\_TIMEX\\_00039\]](#page-57-4)

[\[TPS\\_TIMEX\\_00054\]](#page-131-1)

<span id="page-164-17"></span>**[RS\_TIMEX\_00025]** Support for Software Cluster [\[TPS\\_TIMEX\\_00066\]](#page-155-3) [\[TPS\\_TIMEX\\_00067\]](#page-156-4) [\[TPS\\_TIMEX\\_00068\]](#page-157-2)

**Table A.4: RequirementsTracing**

165 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**Requirement Description Satisfied by**

<span id="page-164-11"></span>**[RS\_TIMEX\_00006]** Triggering behavior of event chains

<span id="page-164-8"></span>**[RS\_TIMEX\_00007]** Synchronization of event chains

<span id="page-164-2"></span>**[RS\_TIMEX\_00009]** Loop-back signal flow in

<span id="page-164-13"></span>**[RS\_TIMEX\_00013]** Specification of timing

<span id="page-164-12"></span>**[RS\_TIMEX\_00014]** Sequence of execution of

<span id="page-164-7"></span>**[RS\_TIMEX\_00015]** Timing-requirements of

<span id="page-164-10"></span>**[RS\_TIMEX\_00017]** Synchronization constraint on events

<span id="page-164-4"></span>**[RS\_TIMEX\_00018]** Predefined events for port

<span id="page-164-3"></span>**[RS\_TIMEX\_00019]** AUTOSAR Methodology support

<span id="page-164-14"></span>**[RS\_TIMEX\_00023]** Support for Specifying

<span id="page-164-16"></span>**[RS\_TIMEX\_00026]** Support for System Level

<span id="page-164-5"></span>**[RS\_TIMEX\_00020]** Support for events indicating

<span id="page-164-15"></span>**[RS\_TIMEX\_00022]** Support for Logical Execution Time

sender-receiver communication

resources for software-component description

runnable entities

SW-Components

interfaces at VFB level

variable accesses

Synchronization

Logical Execution Time

<span id="page-164-9"></span>**[RS\_TIMEX\_00008]** Multiple asynchronous time bases

<span id="page-164-1"></span>**[RS\_TIMEX\_00005]** Structure of event chains [\[TPS\\_TIMEX\\_00002\]](#page-39-5)

<span id="page-164-6"></span>**[RS\_TIMEX\_00012]** Sensor/actuator delay [\[TPS\\_TIMEX\\_00004\]](#page-94-8)

Platform

This chapter outlines two test case examples describing a potential approach to use TIMEX in a practical way. Furthermore, chapter [B.3](#page-174-0) describes the use of external VFB

One of the main concerns for the usage of the AUTOSAR development methodology and AUTOSAR exchange formats is the need of OEMs and suppliers to exchange specification data in a machine-readable, reliable and straightforward way in order for example to integrate components in systems. The primary purpose of the "Specification of Timing Extensions" is to facilitate requesting a specific timing behavior of such components. And this topic is described in this section in more detail based on an

Integrating a software component instance delivered by an external party requires the provision of timing information related to this component. As this information can be attached to specific [SwComponentType](#page-244-0), with regards to its communication partners, the according view [VfbTiming](#page-23-0) (see [3.1.1\)](#page-21-0) is used. Additionally, specific timing constraints

> OEM SW-C

Conditioning Runnable

Tier One Output SW-C

> **Application SW-C**

FlexRay Bus

Output Runnable

**Application SW-C**

Basic Software

<span id="page-165-2"></span>**Figure B.1: A Sensor ECU connected with a FlexRay Network and three software com-**

166 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

for implementing this software component are given, too.

Tier One Sensor SW-C

Sensor ECU

**Sensor SW-C**

Sensor Runnable

Runtime Environment

<span id="page-165-0"></span>**B Test Cases**

events in more detail.

integration scenario.

**ponents**

<span id="page-165-1"></span>**B.1 Component integration**

Platform

Figure [B.1](#page-165-2) outlines the scenario in a demonstrative way. The shown ECU holds three software components: the first one, called "Sensor SW-C", reads data from a hardware sensor; the second one, called "Conditioning SW-C", performs signal data conditioning like filtering and averaging. And last but not least, the third one, called '"Output SW-C", converts internal data representations (like 32bit Float) to ready-to-send data representations (like UInt16). As certain requirements for sensor data conditioning as an input for several other functions within the vehicle exist, the software component "Conditioning SW-C" may be delivered by the OEM, directly. A partial description of

In addition to this, receiving the sensor data by other ECUs, which are not shown in the figure, requires this data to fulfill certain timing requirements regarding their maximum age, for example. Mapped to the figure this means that the blue data path drawn shall has a specific temporal length. This requirement is the other hand side of the actual

The software component "Conditioning SW-C" is delivered by the OEM for the sake of implementing special filtering or averaging algorithms applied on the measured sensor data. Thus, the mapping of software component to this ECU is fixed, already. To fulfill certain non-functional requirements, the implementing [RunnableEntity](#page-239-0) of software component "Conditioning" needs to be executed straight away after [RunnableEntity](#page-239-0) of component "Sensor SW-C" and right before [RunnableEntity](#page-239-0) of component "Output SW-C". In addition, the Tier-1 needs information about the execution times of the runnable entity he has to expect when integrating the software component "Conditioning SW-C". Specifying this can be done by describing the measured (or simulated, estimated, etc.) execution times of the [RunnableEntity](#page-239-0). The following subsections give a brief idea how this can be accomplished by utilizing the capabilities of the AUTOSAR

At first, timing descriptions and constraints on VFB level are defined. The component "Conditioning SW-C" receives data via its required port "UnprocessedSensorData" at a specific point in time. This point is denoted by the event "ConditioningReceived", whereas the event "ConditioningSent" denotes the point in time data is sent via the provided port "ProcessedSensorData". To prescribe a "maximum age" for the reading input the [LatencyTimingConstraint](#page-94-1) is used. For this, the *external* event "Sensor-DataProduced" is defined. Based on this, an event chain between this external event "SensorDataProduced" and the "ConditioningReceived" event is specified — the event "SensorDataProduced" plays the role of the stimulus event and the event "ConditioningReceived" is playing the role of the response event with regard to the specified event chain. The latency timing constraint is pointing to this event chain. The representation of the events, event chain and the corresponding timing constraint is shown in listing

167 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

these components, ports, and interfaces is shown in listing [C.16.](#page-191-3)

scenario.

Specification of Timing Extensions.

<span id="page-166-0"></span>**B.1.1 VFB view**

[C.17.](#page-193-1)

Platform

After generating the ECU extract, implementation related details of the ECU are available and execution order constraints for the mapped software components — more precise, their runnable entities — exist. For the sake of easiness, each software component implements one [RunnableEntity](#page-239-0). Constraining their execution order using

Another typical constraint describes the maximum time to be elapsed for sending data on the bus. Therefore, an event "DataTransmitted" representing the point in time the data is sent on the bus is specified using the event type [TDEventFrame](#page-66-1) (listing [C.19\)](#page-195-5). Additionally a [TimingDescriptionEventChain](#page-39-1) is specified having "ConditioningSent" as stimulus event and "DataTransmitted" as response event (see listing

The constraint prescribing the maximum latency between the point in time the stimulus event occurs and the point in time the response event occurs is shown in listing [C.21.](#page-195-7)

This example illustrates an example for the definition of timing constraints in an engine management system. Although the system is simplified to be included within this

The example system is an air mass controlled gasoline internal combustion engine control system. Roughly, the functionality of software components can be categorized

**Sensors** Three [SensorActuatorSwComponentType](#page-243-2)s called "MassAirFlowSen-

**Application Based Calculation** Most [ApplicationSwComponentType](#page-204-2)s calculate

**Actuators** The control of the actuators is encapsulated by the [SensorActuator-](#page-243-2)

**Engine Mode and Control** The engine can be operated in different operation modes.

168 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

sor", "AcceleratorPedalSensor", and "ThrottleSensor" are responsible for reading

the new control factors for the engine. In summary these components are "AcceleratorPedalVoter", "ThrottleController", "ThrottleChange", "BaseFuelMass",

[SwComponentType](#page-243-2)s "ThrottleActuator", "InjectionActuator", and "IgnitionActua-

The [AtomicSwComponentType](#page-204-0) "OperatingMode" includes a state machine

the [ExecutionOrderConstraint](#page-117-0) is shown in listing [C.18.](#page-194-1)

chapter it is based on a real world example in its basic concepts.

"TransientFuelMass", "Ignition", and "TotalFuelMass".

<span id="page-167-0"></span>**B.1.2 ECU view**

[C.20\)](#page-195-6).

<span id="page-167-1"></span>**B.2 Engine control**

as described in the following:

in the most important control factors.

<span id="page-167-2"></span>**B.2.1 Overview**

tor".

Platform

which decides what setting for the application based calculation is used depending on the current mode, for example normal drive, idle speed, etc. Similar values are delivered by the "IdleSpeedControl" which determines important inputs

vides the input from the battery voltage sensor. The [AtomicSwComponent-](#page-204-0)[Type](#page-204-0)"CylNumObserver" is checking whether a change in the cylinder number is sensed and afterwards schedules the application based calculation. In this example application it is assumed that the cylinder number is provided externally

**Miscellaneous** The [AtomicSwComponentType](#page-204-0) "InjBatVoltCorrectionSensor" pro-

Since giving a complete overview of the system would result in an highly connected graph, Figure [B.2](#page-168-1) shows a simplified sketch of the [System](#page-248-0) because a detailed presentation of such a system would go far beyond the scope of this section. The blue colored lines show important signal paths that are considered to be important for timing

> Application SW-C

> Application SW-C

> Application SW-C

Throttle Actuator

Camshaft Synchronous Actuator Control

Injection Actuator

Ignition Actuator

analysis and are typically subject to be constrained by timing requirements.

Application SW-C

Application SW-C

Application Software

**Figure B.2: Rough sketch of an internal combustion engine control system including**

Assumed the following timing requirements are stated and imposed on the sketched

169 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

for application calculation during idle speed.

within a rate of 2.5ms.

Accelerator Pedal Sensor

Mass Airflow Sensor

> Throttle Sensor

Sensor Reading

<span id="page-168-1"></span>Runnable Entity

**important signal flow paths.**

<span id="page-168-0"></span>**B.2.2 Timing Requirements**

engine control application:

Platform

1. When the position of the accelerator pedal changes then the throttle shall be

2. The maximum age of the throttle position value tolerated by the application soft-

3. The calculation of ignition timing shall be completed latest 50ms after the a

4. The calculation of the ignition timing shall be completed 3ms after the [BswIn](#page-211-1)[terruptEntity](#page-211-1) of the Basic Software Module called "Camshaft" has been ac-

5. For each cylinder the calculation of the corresponding injection mass shall be activated every 20ms (50Hz) and shall be completed not later than 20ms after its

The listed requirements above need to be transformed into timing requirements captured by the capabilities of the AUTOSAR Specification of Timing Extensions. The following subsections present how the timing models look alike for every of those re-

It should be understood that the requirements from section [B.2.2](#page-168-0) can be mapped to timing constraints that reference different parts of the system. Since a comprehensive and detailed overview of the whole system would go beyond the scope of this section only the important parts of the system and its timing are given to convey the idea behind using the AUTOSAR Specification of Timing Extensions for each presented

The requirements 1 to 3 are expressed in the VFB view respectively VFB Timing [\(](#page-23-0)

Figure [B.3](#page-170-1) shows the simplified signal flow and involved components. It has been identified that the critical path of execution has an effect on four software components. The sensor software component "AcceleratorPedal" is responsible for reading in the signal and passes it to the application software component "AcceleratorPedalVoter". Afterwards the processed signal is further processed in the application software component "ThrottleController" until it is finally sent to the actuator via the actuator software component "ThrottleActuator". For specification of the timing constraint a timing description event chain shall be defined along with the appropriate timing description events. These timing descriptions and timing constraints are presented in listing [C.22](#page-195-8)

170 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-169-0"></span>**B.2.3 Formal description of timing constraints in VFB View**

and cover the whole path from the sensor to the actuator.

change of the position of the accelerator pedal has been detected.

actuated within 30ms.

tivated.

activation.

timing requirement.

<span id="page-169-1"></span>**B.2.3.1 Requirement 1**

[VfbTiming](#page-23-0)).

quirements.

ware shall not exceed 10ms.

Platform

Accelerator Pedal

Accelerator Pedal Voter

> **Application Software Component**

> > Virtual Functional Bus

<span id="page-170-1"></span>**Figure B.3: Involved components for signal flow from "AcceleratorPedal" to "Throttle-**

Since a timing constraint is imposed on the "sensor to actuator" communication the chosen constraint is a [LatencyTimingConstraint](#page-94-1) and its type is "Reaction". Also note that the overall timing event chain references all event chain segments the event

Requirement 2 specifies a typical timing constraint concerning the age of data provided by a sensor. For calculation in the [AtomicSwComponentType](#page-204-0) called "BaseFuelMass" — which is here chosen as an example of the application software — a maximum age of input data concerning the throttle angle shall be guaranteed. The sensor value is determined in the [SensorActuatorSwComponentType](#page-243-2) called "ThrottleSensor" and is passed to the application software. Figure [B.4](#page-171-1) shows all involved software compo-

171 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Throttle Controller

**Application Software Component**

**Sensor Software Component**

**Actuator" for timing requirement 1.**

chain consists of.

nents.

<span id="page-170-0"></span>**B.2.3.2 Requirement 2**

Platform

AUTOSAR CP R23-11

Throttle Actuator

**Actuator Software Component**

...

Throttle Sensor

Base Fuel Mass

**Application Software Component**

**Figure B.4: Involved components for signal flow from "ThrottleSensor" to application**

Please note that even if the signal flow continuous to other parts of the system, it is possible to specify only this aspect of the desired timing behavior as shown in listing

In requirement 3 a more complex timing description event chain is constrained. The first part of the event chain is already defined in the context of requirement 1. Thus, one can reference the set of defined events as well as the already specified timing description event chains. The second part of the event chain captures the feedback in the system that observes the sensor, in particular "ThrottleSensor". Please note that all events shall have a functional dependency, so it is important to understand that the [SensorActuatorSwComponentType](#page-243-2) "ThrottleSensor" shall utilize up-to-date information of the [SensorActuatorSwComponentType](#page-243-2) "ThrottleActuator". Figure [B.5](#page-172-2) shows the entire signal path and listing [C.24](#page-198-1) presents the entire timing information

172 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**Sensor Software Component**

<span id="page-171-1"></span>Virtual Functional Bus

<span id="page-171-0"></span>**B.2.3.3 Requirement 3**

[C.23.](#page-197-1)

**component "BaseFuelMass" for timing requirement 2.**

consisting of timing descriptions and timing constraints.

Platform

AUTOSAR CP R23-11

…

Throttle Actuator

**Actuator Software Component**

Throttle Sensor

**Sensor Software Component**

Accelerator Pedal

Accelerator Pedal Voter

> **Application Software Component**

Ignition

**Application Software Component**

<span id="page-172-0"></span>**B.2.4 Formal description of timing constraints in ECU View**

Virtual Functional Bus

Throttle Controller

**Application Software Component**

Base Fuel Mass

**Application Software Component**

**Figure B.5: Involved components for signal flow from sensor software component "AcceleratorPedal" to actuator software component "IgnitionActuator" for timing require-**

Since requirement 4 references to events that are related to basic software modules, namely the interrupt system, the events shall be defined in the scope of the ECU View

The stimulus event of the timing description event chain for this requirements is the start of the [BswInterruptEntity](#page-211-1) of the basic software module called "Camshaft". And as a result the runnable entity of the software component "IgnitionActuator" is activated. The response event of the timing description event chain is the termination of the [RunnableEntity](#page-239-0) belonging to the software component "IgnitionActuator" as

173 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**Sensor Software Component**

Ignition Actuator

<span id="page-172-2"></span>**Actuator Software Component**

respectively ECU Timing ([EcuTiming](#page-29-1)).

<span id="page-172-1"></span>**B.2.4.1 Requirement 4**

shown in Figure [B.6.](#page-173-2)

**ment 3.**

Platform

AUTOSAR CP R23-11

Functional Dependency

Ignition Actuator

**Actuator Software Component**

RE

Ignition

RE

**Complex Device Driver**

Runtime Environment

Legend:

[C.25.](#page-200-1)

RE Runnable Entity BSWME BSW Module Entity (ISR) ISR Interrupt Service Routine

Camshaft

Activate

BSWME ISR

**Basic Software Module**

<span id="page-173-0"></span>**B.2.5 Formal description of timing constraints in SW-C View**

Software Component (SW-C) Timing ([SwcTiming](#page-24-0)).

<span id="page-173-1"></span>**B.2.5.1 Requirement 5**

periodically activated every 20 ms.

<span id="page-173-2"></span>**Figure B.6: Involved components and control flow for timing requirement 4.**

The timing description events and event chains for this case are presented in listing

Requirement 5 refers to execution behavior of a software component's [RunnableEn](#page-239-0)[tity](#page-239-0) and therefore the scope is the Software Component (SW-C) View respectively

The SW-C timing references the internal behavior of [RunnableEntity](#page-239-0) of SW-Cs. Here one reference the [RunnableEntity](#page-239-0) of the software component "Ignition" which is a [ComplexDeviceDriverSwComponentType](#page-217-1). In essence, the stated timing requirement requires firstly that the delay between activation and termination of the [RunnableEntity](#page-239-0) is less than or equal 20 ms and secondly that the [RunnableEn](#page-239-0)[tity](#page-239-0) is triggered at a frequency of 50 Hz which means that the runnable entity is

174 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Platform

**Application Software Component**

RE

Legend:

[TimingConstraint](#page-252-1)s.

[SwComponentType](#page-221-2).

RE Runnable Entity

Triggering constraint for starting runnable

entity Ignition

**Figure B.7: Involved component and control flow for timing requirement 5.**

Chapter [3.3.2.1](#page-49-0) describes the specification of VFB timing description events and introduces the attribute [isExternal](#page-51-4) of such events. If the attribute is set to TRUE, then the event is considered to be *external*, which means that the event is supposed to occur on the physical sensor and/or actuator a [SensorActuatorSwCompo](#page-243-2)[nentType](#page-243-2), a [ComplexDeviceDriverSwComponentType](#page-217-1) and [EcuAbstraction-](#page-221-2)[SwComponentType](#page-221-2) is dealing with. This chapter describes how this attribute is used to describe events for sensor and actuator timing, how the different events of such kind relate to each other in event chains, and how the timing can be constrained using

One of the important purposes of the Timing Extensions is to specify end-to-end timing constraints already in early development phases. However, in the VFB view there does not exist such elements like physical sensors, physical actuators, or other hardware related elements to attach events to. Therefore, timing description events related to the VFB View can be used to declare "external" events. For sensor and actuator timing four cases can be distinguished: external events can be observed between a [SensorAc](#page-243-2)[tuatorSwComponentType](#page-243-2) and a [ComplexDeviceDriverSwComponentType](#page-217-1), as well as between a [SensorActuatorSwComponentType](#page-243-2) and an [EcuAbstraction-](#page-221-2)

175 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-174-0"></span>**B.3 Describing and Constraining Sensor and Actuator Timing**

Platform

<span id="page-175-0"></span>**B.3.1 External Event of a Sensor accessed via S/R**

attribute of the other event is set to FALSE.

the other event is set to FALSE.

tion call.

In this case the [SensorActuatorSwComponentType](#page-243-2) receives data from the [EcuAbstractionSwComponentType](#page-221-2) or [ComplexDeviceDriverSwComponent-](#page-217-1)[Type](#page-217-1) through a sender-receiver interface via its required port. Two events [TDEvent-](#page-52-1)[VariableDataPrototype](#page-52-1), indicating the receipt of data, are specified and both referencing the same required port and pointing to the the same [VariableDataProto](#page-255-0)[type](#page-255-0). The attribute [isExternal](#page-51-4) of one of those events is set to TRUE and the same

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-243-2). And the notion is that the

In this case the [SensorActuatorSwComponentType](#page-243-2) sends data to the [EcuAbstractionSwComponentType](#page-221-2) or [ComplexDeviceDriverSwComponent-](#page-217-1)[Type](#page-217-1) through a S/R interface via its provided port. Two events [TDEventVariable-](#page-52-1)[DataPrototype](#page-52-1), indicating the sending of data, are specified and both referencing the same provided port and pointing to the the same [VariableDataPrototype](#page-255-0). The attribute [isExternal](#page-51-4) of one of those events is set to TRUE and the same attribute of

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the sending of the data via the corresponding provided port of the [SensorActuatorSwComponentType](#page-243-2). And the notion is that the

In this case the [SensorActuatorSwComponentType](#page-243-2) receives data from the [EcuAbstractionSwComponentType](#page-221-2) or [ComplexDeviceDriverSwComponent-](#page-217-1)[Type](#page-217-1) through a C/S interface on its required port. Two events [TDEventOperation](#page-54-0), indicating the receipt of the results of such an operation call, are specified and both referencing the same required port and pointing to the the same [ClientServerOp](#page-217-0)[eration](#page-217-0). The attribute [isExternal](#page-51-4) of one of those events is set to TRUE and the

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-243-2). And the notion is that the external event occurs before the event indicating the receipt of the result of the opera-

176 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

external event occurs before the event indicating the receipt of data.

event indicating the sending of data occurs before the external event.

<span id="page-175-2"></span>**B.3.3 External Event of a Sensor accessed via C/S**

same attribute of the other event is set to FALSE.

<span id="page-175-1"></span>**B.3.2 External Event of an Actuator accessed via S/R**

Platform

<span id="page-176-0"></span>**B.3.4 External Event of an Actuator accessed via C/S**

[Type](#page-217-1) through a C/S interface on its required port.

the "Output Latency".

<span id="page-176-2"></span>**B.3.5.1 Input latency**

<span id="page-176-3"></span>**B.3.5.2 Output latency**

In this case the [SensorActuatorSwComponentType](#page-243-2) sends data to the [EcuAbstractionSwComponentType](#page-221-2) or [ComplexDeviceDriverSwComponent-](#page-217-1)

Two events [TDEventOperation](#page-54-0), indicating the invocation of the such an operation call, are specified and both referencing the same required port and pointing to the the same [ClientServerOperation](#page-217-0). The attribute [isExternal](#page-51-4) of one of those events

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-243-2). And the notion is that the

To express an end-to-end sensor or actuator timing description event chain that also comprises hardware related latencies, already at VFB level, it is necessary to set the attribute [isExternal](#page-51-4) of the stimulus and/or response accordingly. The overall endto-end timing description event chain thus also comprises the "Input Latency" and/or

The input latency is defined as the time latency between the point in time where the data is generated by a hardware I/O (e.g. a physical sensor) and the point in time where it is available for the application component, e.g. a [SensorActuatorSwCom](#page-243-2)[ponentType](#page-243-2). The input latency is the time between the two events described in [B.3.1](#page-175-0)

The output latency is defined as the time latency between the point in time where the data is sent by the application component, e.g. a [SensorActuatorSwComponent-](#page-243-2)[Type](#page-243-2), and the point in time where it is consumed by a hardware I/O (e.g. a physical actuator). The output latency is the time between the two events described in [B.3.2](#page-175-1)

177 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

and [B.3.3,](#page-175-2) respectively, depending on the communication type.

and [B.3.4,](#page-176-0) respectively, depending on the communication type.

event indicating the invocation of the operation occurs before the external event.

<span id="page-176-1"></span>**B.3.5 Considering hardware I/O latency of EventChains at VFB-level**

is set to TRUE and the same attribute of the other event is set to FALSE.

Platform

<span id="page-177-0"></span>**B.3.6 Constraining Input or Output Latency**

The input or output latency can, for example, be modeled as event chain playing the role of a segment of the overall end-to-end chain. The overall end-to-end chain and also the input and output event chain segments can have attached timing constraints. This way either the overall end-to-end timing behavior or only the input and output

178 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

behavior including hardware delay can be constrained already at VFB-level.

Platform

*time*

RunnableEntityOne

Latency Timing Constraint Minimum … Maximum

RunnableEntityOneStarted RunnableEntitiyOneTerminated

Sometimes it is necessary to specify that there are several alternatives with regard to timing requirements. For example, quite often it is reasonable to specify that a runnable entity shall be periodically activated either at 1ms, 2ms, 5ms, 8ms, or 10ms. In other words, it is perfectly fine to decide that the runnable entity is activated every 8ms. Indeed, it is allowed to activate the runnable entity either at: 1ms, 2ms, 5ms, 8ms, or 10ms. Hence, there should be a means to specify such time sets which contain all

For the purpose of specifying time sets the timing extensions utilize the Variant

As shown in Figure [C.1](#page-178-2) a SWC called PlainVanillaSwc consists of one runnable entity named RunnableEntityOne. This runnable entity calculates the value of the variable DataElementTwo based on the value of the variable DataElementOne.

The latter variable is received via the required port called rPortOne and the former one is written to the provided port named pPortOne. In the example three alternatives for activating the runnable entity are specified and shown in the table on the right hand

Alternative Periodic

Event Triggering Constraint

1 1 ms 0.490 … 0.510 ms 2 5 ms 1.1 … 1.3 ms 3 10 ms 2.0 … 2.5 ms

RunnableEntityOneActivated

**Figure C.1: Example of a set of timings specified for a Runnable Entity.**

In listing [C.1,](#page-179-0) the [SwcTiming](#page-24-0) called swctPlainVanillaSwc specifies the timing descriptions and timing requirements. The timing descriptions describe the events that are related to the runnable entity of a SWC PlainVanillaSwc, in particular the activation event RunnableEntityOneActivated, start event RunnableEntityOneStarted and termination event RunnableEntityOneTerminated of the runnable

179 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

allowed timings, like in case of activating a runnable entity at {1, 2, 5, 8, 10} ms.

Handling capabilities specified and described in [\[6\]](#page-12-5) chapter "Variant Handling".

<span id="page-178-0"></span>**C Examples**

side in Figure [C.1.](#page-178-2)

Software Component Plain Vanilla Swc

rPortOne pPortOne Runnable Entity One

> <span id="page-178-2"></span>Runnable Entity

Suspended Ready Waiting Running

> Read/Write Access Event

Execution State

<span id="page-178-1"></span>**C.1 Variant Handling**

Platform

entity RunnableEntityOne. In addition, a timing description event chain CalculateValueOfDataElementTwo is specified that describes the causal relationship between the events RunnableEntityOneActivated and RunnableEntityOneTer-

The timing requirements specify three variants of the periodic event triggering constraint named PeriodicActivationRunnableEntityOne describing the *periodic* activation of the runnable entity RunnableEntityOne. The following alternatives are specified: 1ms, 5ms and 10ms. In addition, three alternatives for latency timing constraints, named ResponseTimeForCalculatingDataElementTwo, are specified that are imposed on the response time of the runnable entity. Technically, the scope of this timing constraint is the event chain CalculateValueOfDataElementTwo men-

The system constant called ScTimingRunnableEntityOne that eventually is used to select the specific variant of the required timing - the activation frequency and response time of the runnable entity. The selected variant is specified by the system constant's value in the [SwSystemconstantValueSet](#page-245-1). In the given example the first

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/TimeSetExample/PlainVanillaSwc/InternalBehaviorPlainVanillaSwc/

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-ACTIVATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/TimeSetExample/PlainVanillaSwc/InternalBehaviorPlainVanillaSwc/

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-TERMINATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<STIMULUS-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/TimingExtensions/swctPlainVanillaSwc/

**<RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/TimingExtensions/swctPlainVanillaSwc/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingExtensions/swctPlainVanillaSwc/

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

180 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<EVENT-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/TimingExtensions/swctPlainVanillaSwc/

**<EVENT-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/TimingExtensions/swctPlainVanillaSwc/

minated.

tioned before.

<span id="page-179-0"></span>**<AR-PACKAGE>**

**<ELEMENTS> <SWC-TIMING>**

variant Timing1 is selected.

**<TIMING-DESCRIPTIONS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS> <PERIODIC-EVENT-TRIGGERING>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <PERIODIC-EVENT-TRIGGERING>**

**<CSE-CODE>**3**</CSE-CODE>**

**<PERIOD>**

**</PERIOD>**

**<PERIOD>**

**</PERIOD>**

**<SHORT-NAME>**TimingExtensions**</SHORT-NAME>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>**swctPlainVanillaSwc**</SHORT-NAME>**

RunnableEntityOne**</RUNNABLE-REF>**

RunnableEntityOne**</RUNNABLE-REF>**

**<SHORT-NAME>**RunnableEntityOneActivated**</SHORT-NAME>**

**<SHORT-NAME>**RunnableEntityOneTerminated**</SHORT-NAME>**

**<SHORT-NAME>**CalculateValueOfDataElementTwo**</SHORT-NAME>**

CalculateValueOfDataElementTwo**</SEGMENT-REF>**

**<SHORT-NAME>**PeriodicActivationRunnableEntityOne**</SHORT-NAME>**

**<SHORT-NAME>**PeriodicActivationRunnableEntityOne**</SHORT-NAME>**

ScTimingRunnableEntityOne**</SYSC-REF>**==2)**</SW-SYSCOND>**

ScTimingRunnableEntityOne**</SYSC-REF>**==1)**</SW-SYSCOND>**

RunnableEntityOneActivated**</STIMULUS-REF>**

RunnableEntityOneTerminated**</RESPONSE-REF>**

**<SHORT-LABEL>**VpPetTiming1**</SHORT-LABEL>**

RunnableEntityOneActivated**</EVENT-REF>**

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpPetTiming2**</SHORT-LABEL>**

RunnableEntityOneActivated**</EVENT-REF>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

Platform

**</PERIODIC-EVENT-TRIGGERING> <PERIODIC-EVENT-TRIGGERING>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> </TIMING-REQUIREMENTS>**

**<SHORT-NAME>**SystemConstants**</SHORT-NAME>**

**<SHORT-NAME>**Variants**</SHORT-NAME>**

**<SW-SYSTEMCONSTANT-VALUE-SET>**

**<SW-SYSTEMCONSTANT-VALUES> <SW-SYSTEMCONST-VALUE>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<PERIOD>**

**</PERIOD>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**-REF> </SWC-TIMING> </ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**</SW-SYSTEMCONST> </ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS> <SW-SYSTEMCONST>**

**<ELEMENTS>**

**<SHORT-NAME>**PeriodicActivationRunnableEntityOne**</SHORT-NAME>**

ScTimingRunnableEntityOne**</SYSC-REF>**==3)**</SW-SYSCOND>**

**<SHORT-NAME>**ResponseTimeForCalculatingDataElementTwo**</SHORT-NAME>**

ScTimingRunnableEntityOne**</SYSC-REF>**==1)**</SW-SYSCOND>**

**<SHORT-NAME>**ResponseTimeForCalculatingDataElementTwo**</SHORT-NAME>**

ScTimingRunnableEntityOne**</SYSC-REF>**==2)**</SW-SYSCOND>**

**<SHORT-NAME>**ResponseTimeForCalculatingDataElementTwo**</SHORT-NAME>**

ScTimingRunnableEntityOne**</SYSC-REF>**==3)**</SW-SYSCOND>**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/TimeSetExample/PlainVanillaSwc/InternalBehaviorPlainVanillaSwc**</BEHAVIOR**

**<SW-SYSTEMCONST-REF DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/ScTimingRunnableEntityOne**</SW-SYSTEMCONST-REF>**

181 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<EVENT-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/TimingExtensions/swctPlainVanillaSwc/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingExtensions/swctPlainVanillaSwc/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingExtensions/swctPlainVanillaSwc/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingExtensions/swctPlainVanillaSwc/

**<SHORT-LABEL>**VpPetTiming3**</SHORT-LABEL>**

RunnableEntityOneActivated**</EVENT-REF>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpLtcTiming1**</SHORT-LABEL>**

**<CSE-CODE-FACTOR>**490**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**510**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpLtcTiming2**</SHORT-LABEL>**

**<CSE-CODE-FACTOR>**1100**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**1300**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpLtcTiming3**</SHORT-LABEL>**

**<CSE-CODE-FACTOR>**2000**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**2500**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**ScTimingRunnableEntityOne**</SHORT-NAME>**

**<SHORT-NAME>**TIMEX\_EXP\_Time\_Set\_VariantValues**</SHORT-NAME>**

**<!-- The values of the system constant ScTimingRunnableEntityOne may range from 1 to 3. -->**

CalculateValueOfDataElementTwo**</SCOPE-REF>**

CalculateValueOfDataElementTwo**</SCOPE-REF>**

CalculateValueOfDataElementTwo**</SCOPE-REF>**

Platform

**<VALUE>**1**</VALUE> </SW-SYSTEMCONST-VALUE> </SW-SYSTEMCONSTANT-VALUES> </SW-SYSTEMCONSTANT-VALUE-SET> <POST-BUILD-VARIANT-CRITERION-VALUE-SET>**

**<PREDEFINED-VARIANT>**

**</PREDEFINED-VARIANT>**

**</ELEMENTS> </AR-PACKAGE>**

**</POST-BUILD-VARIANT-CRITERION-VALUE-SET>**

**<SW-SYSTEMCONSTANT-VALUE-SET-REFS>**

<span id="page-181-0"></span>**C.2 Logical Execution Time**

**<TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX> <TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SHORT-NAME>**TIMEX\_EXP\_Time\_Set\_Variant**</SHORT-NAME> <POST-BUILD-VARIANT-CRITERION-VALUE-SET-REFS>**

**</POST-BUILD-VARIANT-CRITERION-VALUE-SET-REFS>**

**-SYSTEMCONSTANT-VALUE-SET-REF> </SW-SYSTEMCONSTANT-VALUE-SET-REFS>**

**<SHORT-NAME>**TIMEX\_EXP\_Time\_Set\_VariantPostBuildValues**</SHORT-NAME>**

<span id="page-181-4"></span><span id="page-181-1"></span>**C.2.1 Logical Execution Time - Timing descriptions**

**<SHORT-NAME>**LetIntervalRelease**</SHORT-NAME>**

**<SHORT-NAME>**LetIntervalTerminate**</SHORT-NAME>**

**<SHORT-NAME>**tdecLetInterval**</SHORT-NAME> <CATEGORY>**LET\_INTERVAL**</CATEGORY>**

LetIntervalRelease**</STIMULUS-REF>**

**<SHORT-NAME>**ltcLetInterval**</SHORT-NAME> <CATEGORY>**LET\_INTERVAL**</CATEGORY>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**petcLetIntervalRecurrence**</SHORT-NAME>**

LetIntervalRelease**</EVENT-REF> <MINIMUM-INTER-ARRIVAL-TIME>**

LetIntervalTerminate**</RESPONSE-REF>**

LogicalExecutionTime02/tdecLetInterval**</SEGMENT-REF>**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

LogicalExecutionTime02/tdecLetInterval**</SCOPE-REF>**

<span id="page-181-5"></span><span id="page-181-2"></span>**C.2.2 Logical Execution Time - Timing constraints - Latency Timing**

**<CATEGORY>**LET\_RELEASE**</CATEGORY>**

**<CATEGORY>**LET\_TERMINATE**</CATEGORY>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**<PERIODIC-EVENT-TRIGGERING>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET-REF DEST=**"POST-BUILD-VARIANT-CRITERION-VALUE-SET"**>**/Variants/ TIMEX\_EXP\_Time\_Set\_VariantPostBuildValues**</POST-BUILD-VARIANT-CRITERION-VALUE-SET-REF>**

**Listing C.1: ARXML for Figure [C.1](#page-178-2)**

**<SW-SYSTEMCONSTANT-VALUE-SET-REF DEST=**"SW-SYSTEMCONSTANT-VALUE-SET"**>**/Variants/TIMEX\_EXP\_Time\_Set\_VariantValues**</SW**

**<STIMULUS-REF DEST=**"TD-EVENT-COMPLEX"**>**/LogicalExecutionTime/TimingExtensions/LogicalExecutionTime02/

**<RESPONSE-REF DEST=**"TD-EVENT-COMPLEX"**>**/LogicalExecutionTime/TimingExtensions/LogicalExecutionTime02/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/LogicalExecutionTime/TimingExtensions/

**Listing C.2: Specifying LET Interval**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/LogicalExecutionTime/TimingExtensions/

**Listing C.3: Specifying LET Interval Timing**

**<EVENT-REF DEST=**"TD-EVENT-COMPLEX"**>**/LogicalExecutionTime/TimingExtensions/LogicalExecutionTime02/

182 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-181-6"></span><span id="page-181-3"></span>**C.2.3 Logical Execution Time - Timing constraints - Event Triggering**

Platform

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING>**

**<SHORT-NAME>**ltcLetInterval\_1**</SHORT-NAME> <CATEGORY>**LET\_INTERVAL**</CATEGORY>**

**<CSE-CODE-FACTOR>**6**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**6**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**petcLetInterval\_1**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_3**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <PERIODIC-EVENT-TRIGGERING>**

**<MINIMUM-INTER-ARRIVAL-TIME> <CSE-CODE>**3**</CSE-CODE>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING>**

**<OFFSET-TIMING-CONSTRAINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**Listing C.4: Specifying Recurrence of a LET Interval**

**Listing C.5: Periodic LET Interval with Gap**

<span id="page-182-3"></span><span id="page-182-1"></span>**C.2.5 Logical Execution Time - Timing constraints - Offset Timing - Without**

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/LetIntervalRelease\_1**</SOURCE-REF>**

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/LetIntervalRelease\_2**</TARGET-REF>**

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/LetIntervalRelease\_1**</SOURCE-REF>**

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/LetIntervalRelease\_3**</TARGET-REF>**

**Listing C.6: Periodic LET Intervals with no Offset**

183 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingPeriodicLetIntervalsWithNoOffset/

**<TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingPeriodicLetIntervalsWithNoOffset/

**<SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingPeriodicLetIntervalsWithNoOffset/

**<TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingPeriodicLetIntervalsWithNoOffset/

<span id="page-182-2"></span><span id="page-182-0"></span>**C.2.4 Logical Execution Time - Timing constraints - Event Triggering - Gap**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/SpecifyingPeriodicLetIntervalWithGap/ sysTiming\_SpecifyingPeriodicLetIntervalWithGap/tdecLetInterval\_1**</SCOPE-REF>**

Platform

<span id="page-183-2"></span><span id="page-183-0"></span>**C.2.6 Logical Execution Time - Timing constraints - Offset Timing - With**

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/LetIntervalRelease\_1**</SOURCE-REF>**

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/LetIntervalRelease\_2**</TARGET-REF>**

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/LetIntervalRelease\_1**</SOURCE-REF>**

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/LetIntervalRelease\_3**</TARGET-REF>**

**Listing C.7: Periodic LET Intervals with Offset**

**<SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingArbitraryLetIntervals/sysTiming\_SpecifyingArbitraryLetIntervals/

**<TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingArbitraryLetIntervals/sysTiming\_SpecifyingArbitraryLetIntervals/

**<SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingArbitraryLetIntervals/sysTiming\_SpecifyingArbitraryLetIntervals/

**<TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingArbitraryLetIntervals/sysTiming\_SpecifyingArbitraryLetIntervals/

**<SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingArbitraryLetIntervals/sysTiming\_SpecifyingArbitraryLetIntervals/

**<TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingArbitraryLetIntervals/sysTiming\_SpecifyingArbitraryLetIntervals/

**Listing C.8: Arbitrary LET Intervals**

184 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-183-3"></span><span id="page-183-1"></span>**C.2.7 Logical Execution Time - Timing constraints - Offset Timing - Arbitrary**

**<SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingPeriodicLetIntervalsWithOffset/

**<TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingPeriodicLetIntervalsWithOffset/

**<SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingPeriodicLetIntervalsWithOffset/

**<TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingPeriodicLetIntervalsWithOffset/

**<OFFSET-TIMING-CONSTRAINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT>**

**<OFFSET-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**25**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**25**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_3**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**75**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**75**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME>**

LetIntervalRelease\_1**</SOURCE-REF>**

LetIntervalRelease\_2**</TARGET-REF>**

**<CSE-CODE-FACTOR>**2**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**2**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_3**</SHORT-NAME>**

LetIntervalRelease\_1**</SOURCE-REF>**

LetIntervalRelease\_3**</TARGET-REF>**

**<CSE-CODE-FACTOR>**8**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**8**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_4**</SHORT-NAME>**

LetIntervalRelease\_1**</SOURCE-REF>**

LetIntervalRelease\_4**</TARGET-REF>**

**<CSE-CODE-FACTOR>**9**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**9**</CSE-CODE-FACTOR>**

Platform

<span id="page-184-4"></span><span id="page-184-0"></span>**C.2.8 Logical Execution Time - Timing constraints - Offset Timing - Arbitrary**

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/LetIntervalRelease\_1**</SOURCE-REF>**

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/LetIntervalRelease\_2**</TARGET-REF>**

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/LetIntervalRelease\_1**</SOURCE-REF>**

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/LetIntervalRelease\_3**</TARGET-REF>**

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/LetIntervalRelease\_1**</SOURCE-REF>**

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/LetIntervalRelease\_4**</TARGET-REF>**

**Listing C.9: Arbitrary LET Intervals with Overlap**

**<LET-INTERVAL-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/MappingEecToLetInterval/ sysTiming\_MappingEecToLetInterval/tdecLetInterval\_1**</LET-INTERVAL-REF>**

eoc\_DefiningAndMappingEecs/eocERef\_te\_re01\_Swc01\_1ms**</NESTED-ELEMENT-REF>**

eoc\_DefiningAndMappingEecs/eocERef\_te\_re01\_Swc02\_1ms**</NESTED-ELEMENT-REF>**

eoc\_DefiningAndMappingEecs/eocERef\_te\_re01\_Swc04\_1ms**</NESTED-ELEMENT-REF>**

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF-GROUP"**>**/MappingEecToLetInterval/

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF-GROUP"**>**/MappingEecToLetInterval/

**Listing C.10: Mapping Executable Entities Cluster to LET Intervals**

185 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/MappingEecToLetInterval/sysTiming\_MappingEecToLetInterval/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/MappingEecToLetInterval/sysTiming\_MappingEecToLetInterval/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/MappingEecToLetInterval/sysTiming\_MappingEecToLetInterval/

sysTiming\_MappingEecToLetInterval/eoc\_DefiningAndMappingEecs/eocEerg\_ExecutableEntitiesCluster\_02**</**

sysTiming\_MappingEecToLetInterval/eoc\_DefiningAndMappingEecs/eocEerg\_ExecutableEntitiesCluster\_03**</**

**<SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingArbitraryLetIntervalsWithOverlap/

**<TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingArbitraryLetIntervalsWithOverlap/

**<SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingArbitraryLetIntervalsWithOverlap/

**<TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingArbitraryLetIntervalsWithOverlap/

**<SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingArbitraryLetIntervalsWithOverlap/

**<TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/SpecifyingArbitraryLetIntervalsWithOverlap/

<span id="page-184-5"></span><span id="page-184-1"></span>**C.2.9 Logical Execution Time - Timing constraints - Execution Order**

**<SHORT-NAME>**eocEerg\_ExecutableEntitiesCluster\_01**</SHORT-NAME>**

**Overlap**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<OFFSET-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**13**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**13**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_3**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**4**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**4**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_4**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**3**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**3**</CSE-CODE-FACTOR>**

**<EOC-EXECUTABLE-ENTITY-REF-GROUP>**

**<LET-INTERVAL-REFS>**

**</LET-INTERVAL-REFS> <NESTED-ELEMENT-REFS>**

**</NESTED-ELEMENT-REFS> <SUCCESSOR-REFS>**

**SUCCESSOR-REF>**

**SUCCESSOR-REF> </SUCCESSOR-REFS>**

<span id="page-184-3"></span>**C.3.1 Software Cluster - Timing descriptions**

<span id="page-184-2"></span>**C.3 Software Cluster**

Platform

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance" **xsi:schemaLocation=**"

**<CP-SOFTWARE-CLUSTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/SoftwareClusters/SoftwareClusterA**</CP-SOFTWARE-CLUSTER-REF>**

**<CP-SOFTWARE-CLUSTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/SoftwareClusters/SoftwareClusterB**</CP-SOFTWARE-CLUSTER-REF>**

**<CP-SOFTWARE-CLUSTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/SoftwareClusters/SoftwareClusterHost**</CP-SOFTWARE-CLUSTER-**

**<SOFTWARE-COMPOSITION-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SwComponents/CSWCT01**</SOFTWARE-COMPOSITION-TREF**

**<COMPOSITION-SW-COMPONENT-TYPE-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SwComponents/CSWCT04**</COMPOSITION-SW-**

**<COMPOSITION-SW-COMPONENT-TYPE-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SwComponents/CSWCT05**</COMPOSITION-SW-**

**<COMPOSITION-SW-COMPONENT-TYPE-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SwComponents/CSWCT10**</COMPOSITION-SW-**

**<COMPOSITION-SW-COMPONENT-TYPE-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SwComponents/CSWCT09**</COMPOSITION-SW-**

**<COMPOSITION-SW-COMPONENT-TYPE-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SwComponents/CSWCT11**</COMPOSITION-SW-**

186 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-185-0"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

**<SW-CLUSTERS>**

**</SW-CLUSTERS> </SYSTEM> <SYSTEM S=**""**>**

**<SW-CLUSTERS>**

**</SW-CLUSTERS> </SYSTEM> <SYSTEM S=**""**>**

**<SW-CLUSTERS>**

**</SW-CLUSTERS> </SYSTEM> <SYSTEM>**

**>**

**<CP-SOFTWARE-CLUSTER>**

**<SW-COMPOSITIONS>**

**</SW-COMPOSITIONS> </CP-SOFTWARE-CLUSTER> <CP-SOFTWARE-CLUSTER>**

**<SW-COMPOSITIONS>**

**</SW-COMPOSITIONS> </CP-SOFTWARE-CLUSTER> <CP-SOFTWARE-CLUSTER>**

**<SW-COMPOSITIONS/> </CP-SOFTWARE-CLUSTER>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**</SYSTEM> </ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**REF>**

**<SHORT-NAME>**System**</SHORT-NAME>**

**<AR-PACKAGES>**

**<ELEMENTS> <SYSTEM S=**""**>**

http://autosar.org/schema/r4.0 AUTOSAR\_00052.xsd"**>**

**<AR-PACKAGE UUID=**"bdbade53-5890-4e1c-aac0-91d3e71b2e19"**>**

**<SHORT-NAME>**SoftwareClusterA**</SHORT-NAME> <CATEGORY>**SW\_CLUSTER\_SYSTEM\_DESCRIPTION**</CATEGORY>**

**<CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**</CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**<SHORT-NAME>**SoftwareClusterB**</SHORT-NAME> <CATEGORY>**SW\_CLUSTER\_SYSTEM\_DESCRIPTION**</CATEGORY>**

**<CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**</CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**<SHORT-NAME>**SoftwareClusterHost**</SHORT-NAME> <CATEGORY>**SW\_CLUSTER\_SYSTEM\_DESCRIPTION**</CATEGORY>**

**<CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**</CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**<SHORT-NAME>**System**</SHORT-NAME> <CATEGORY>**SYSTEM\_DESCRIPTION**</CATEGORY>**

**</ROOT-SW-COMPOSITION-PROTOTYPE> </ROOT-SOFTWARE-COMPOSITIONS>**

**<SHORT-NAME>**SoftwareClusters**</SHORT-NAME>**

**COMPONENT-TYPE-REF>**

**COMPONENT-TYPE-REF>**

**COMPONENT-TYPE-REF>**

**COMPONENT-TYPE-REF>**

**COMPONENT-TYPE-REF>**

**<SHORT-NAME>**SoftwareClusterB**</SHORT-NAME> <CATEGORY>**APPLICATION\_SOFTWARE\_CLUSTER**</CATEGORY>**

**<SHORT-NAME>**SoftwareClusterA**</SHORT-NAME> <CATEGORY>**APPLICATION\_SOFTWARE\_CLUSTER**</CATEGORY>**

**<COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**</COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL> <COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**</COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL> <COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**</COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**<COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**</COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL> <COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**</COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**<SHORT-NAME>**SoftwareClusterHost**</SHORT-NAME> <CATEGORY>**HOST\_SOFTWARE\_CLUSTER**</CATEGORY>**

**<SHORT-NAME>**SoftwareClusterMappings**</SHORT-NAME>**

**<SHORT-NAME>**AtoHost**</SHORT-NAME>**

**<ROOT-SOFTWARE-COMPOSITIONS> <ROOT-SW-COMPOSITION-PROTOTYPE> <SHORT-NAME>**rscp\_System**</SHORT-NAME>** Platform

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**</AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

> **<ELEMENTS> <SYSTEM-TIMING>**

**<TD-CP-SOFTWARE-CLUSTER-MAPPING-SET> <SHORT-NAME>**AtoHostMappingSet**</SHORT-NAME> <TD-CP-SOFTWARE-CLUSTER-TO-TD-MAPPINGS> <TD-CP-SOFTWARE-CLUSTER-MAPPING>**

**</TD-CP-SOFTWARE-CLUSTER-MAPPING> <TD-CP-SOFTWARE-CLUSTER-MAPPING>**

**</TD-CP-SOFTWARE-CLUSTER-MAPPING> </TD-CP-SOFTWARE-CLUSTER-TO-TD-MAPPINGS> </TD-CP-SOFTWARE-CLUSTER-MAPPING-SET>**

**<AR-PACKAGE UUID=**"0fddb17c-de73-447d-a0a6-85b85f5d2449"**>**

**<SHORT-NAME>**SoftwareClusterATiming**</SHORT-NAME>**

**<EOC-EXECUTABLE-ENTITY-REF-GROUP>**

**<SHORT-NAME>**eocDispatcher10ms**</SHORT-NAME> <IGNORE-ORDER-ALLOWED>**false**</IGNORE-ORDER-ALLOWED>**

**<SHORT-NAME>**eoceergDispatcher10ms**</SHORT-NAME>**

eocerRe1ASWCT05**</NESTED-ELEMENT-REF>**

eocerRe1ASWCT02**</NESTED-ELEMENT-REF>**

eocerRe2ASWCT15**</NESTED-ELEMENT-REF>**

eocerRe2ASWCT08**</NESTED-ELEMENT-REF>**

eocerRe1ASWCT13**</NESTED-ELEMENT-REF>**

eocerRe3ASWCT09**</NESTED-ELEMENT-REF>**

Dispatcher10msEntry**</TRIGGERING-EVENT-REF>**

**<SHORT-NAME>**eocerRe1ASWCT13**</SHORT-NAME>**

**<SHORT-NAME>**eocerRe1ASWCT02**</SHORT-NAME>**

**<SHORT-NAME>**eocerRe1ASWCT05**</SHORT-NAME>**

**<SHORT-NAME>**eocerRe2ASWCT08**</SHORT-NAME>**

**<SHORT-NAME>**eocerRe2ASWCT15**</SHORT-NAME>**

**<SHORT-NAME>**eocerRe3ASWCT09**</SHORT-NAME>**

**<IGNORE-ORDER-ALLOWED>**false**</IGNORE-ORDER-ALLOWED>**

**<REQUESTOR-REFS>**

**</REQUESTOR-REFS>**

**<REQUESTOR-REFS>**

**</REQUESTOR-REFS>**

**<SHORT-NAME>**BtoHost**</SHORT-NAME>**

**<SHORT-NAME>**TimingExtensions**</SHORT-NAME>**

**<EXECUTION-ORDER-CONSTRAINT>**

**<IS-EVENT>**true**</IS-EVENT> <ORDERED-ELEMENTS>**

**<NESTED-ELEMENT-REFS>**

**</NESTED-ELEMENT-REFS>**

**<EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> </ORDERED-ELEMENTS> </EXECUTION-ORDER-CONSTRAINT> <EXECUTION-ORDER-CONSTRAINT> <SHORT-NAME>**eocLet5ms**</SHORT-NAME>**

**<IS-EVENT>**true**</IS-EVENT> <ORDERED-ELEMENTS>**

**<LET-INTERVAL-REFS>**

**<EOC-EXECUTABLE-ENTITY-REF-GROUP> <SHORT-NAME>**eoceergLet5ms**</SHORT-NAME>**

**</EOC-EXECUTABLE-ENTITY-REF-GROUP>**

**<TIMING-REQUIREMENTS>**

**<SHORT-NAME>**AToDispatcher10msMapping**</SHORT-NAME>**

Dispatcher10msEntry**</TIMING-DESCRIPTION-REF>**

**<SHORT-NAME>**AToLet5msMapping**</SHORT-NAME>**

Let5msInterval**</TIMING-DESCRIPTION-REF>**

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/SoftwareClusters/SoftwareClusterHost**</PROVIDER-REF>**

**<TIMING-DESCRIPTION-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/SoftwareClusterHostTiming/

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/SoftwareClusters/SoftwareClusterHost**</PROVIDER-REF>**

**<REQUESTOR-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/SoftwareClusters/SoftwareClusterA**</REQUESTOR-REF>**

**<TIMING-DESCRIPTION-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingExtensions/SoftwareClusterHostTiming/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/TimingExtensions/SoftwareClusterATiming/eocDispatcher10ms/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/TimingExtensions/SoftwareClusterATiming/eocDispatcher10ms/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/TimingExtensions/SoftwareClusterATiming/eocDispatcher10ms/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/TimingExtensions/SoftwareClusterATiming/eocDispatcher10ms/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/TimingExtensions/SoftwareClusterATiming/eocDispatcher10ms/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/TimingExtensions/SoftwareClusterATiming/eocDispatcher10ms/

**<TRIGGERING-EVENT-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/SoftwareClusterHostTiming/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT13/ibASWCT13/teRe1ASWCT13**</EVENT-REF>**

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT02/ibASWCT02/teRe1ASWCT02**</EVENT-REF>**

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT05/ibASWCT05/teRe1ASWCT05**</EVENT-REF>**

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT08/ibASWCT08/teRe2ASWCT08**</EVENT-REF>**

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT15/ibASWCT15/teRe2ASWCT15**</EVENT-REF>**

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT09/ibASWCT09/teRe3ASWCT09**</EVENT-REF>**

187 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<REQUESTOR-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/SoftwareClusters/SoftwareClusterA**</REQUESTOR-REF>**

Platform

**<LET-INTERVAL-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingExtensions/SoftwareClusterHostTiming/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/TimingExtensions/SoftwareClusterATiming/eocLet5ms/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/TimingExtensions/SoftwareClusterATiming/eocLet5ms/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/TimingExtensions/SoftwareClusterATiming/eocLet5ms/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/TimingExtensions/SoftwareClusterATiming/eocLet5ms/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT14/ibASWCT14/teRe1ASWCT14**</EVENT-REF>**

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT03/ibASWCT03/teRe2ASWCT03**</EVENT-REF>**

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT05/ibASWCT05/teRe2ASWCT05**</EVENT-REF>**

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT06/ibASWCT06/teRe3ASWCT06**</EVENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/SoftwareClusterHostTiming/Dispatcher10msEntry**</STIMULUS-**

**<RESPONSE-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/SoftwareClusterHostTiming/Dispatcher10msExit**</RESPONSE-**

**<STIMULUS-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/SoftwareClusterHostTiming/Let5msRelease**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/SoftwareClusterHostTiming/Let5msTerminate**</RESPONSE-REF>**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingExtensions/SoftwareClusterHostTiming/Dispatcher10ms**</**

188 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingExtensions/SoftwareClusterHostTiming/Let5msInterval**<**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingExtensions/SoftwareClusterHostTiming/Dispatcher10ms**<**

**<PERMIT-MULTIPLE-REFERENCES-TO-EE>**false**</PERMIT-MULTIPLE-REFERENCES-TO-EE>**

Let5msInterval**</LET-INTERVAL-REF>**

eocerRe1ASWCT14**</NESTED-ELEMENT-REF>**

eocerRe2ASWCT05**</NESTED-ELEMENT-REF>**

eocerRe2ASWCT03**</NESTED-ELEMENT-REF>**

eocerRe3ASWCT06**</NESTED-ELEMENT-REF>**

**<SHORT-NAME>**eocerRe1ASWCT14**</SHORT-NAME>**

**<SHORT-NAME>**eocerRe2ASWCT03**</SHORT-NAME>**

**<SHORT-NAME>**eocerRe2ASWCT05**</SHORT-NAME>**

**<SHORT-NAME>**eocerRe3ASWCT06**</SHORT-NAME>**

**<SHORT-NAME>**SoftwareClusterBTiming**</SHORT-NAME>**

**<SHORT-NAME>**SoftwareClusterHostTiming**</SHORT-NAME>**

**<SHORT-NAME>**Dispatcher10msEntry**</SHORT-NAME> <CATEGORY>**DISPATCH\_ENTRY\_POINT**</CATEGORY>**

**<SHORT-NAME>**Dispatcher10msExit**</SHORT-NAME> <CATEGORY>**DISPATCH\_EXIT\_POINT**</CATEGORY>**

**<SHORT-NAME>**Let5msInterval**</SHORT-NAME> <CATEGORY>**LET\_INTERVAL**</CATEGORY>**

**<SHORT-NAME>**Let5msRelease**</SHORT-NAME> <CATEGORY>**LET\_RELEASE**</CATEGORY>**

**<SHORT-NAME>**Let5msTerminate**</SHORT-NAME> <CATEGORY>**LET\_TERMINATE**</CATEGORY>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**Dispatcher10msMaxExecutionTime**</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<SHORT-NAME>**Dispatcher10ms**</SHORT-NAME>**

**<SYSTEM-REF DEST=**"SYSTEM"**>**/System/SoftwareClusterA**</SYSTEM-REF>**

**<SYSTEM-REF DEST=**"SYSTEM"**>**/System/SoftwareClusterB**</SYSTEM-REF>**

**</LET-INTERVAL-REFS> <NESTED-ELEMENT-REFS>**

**</NESTED-ELEMENT-REFS> </EOC-EXECUTABLE-ENTITY-REF-GROUP>**

**<EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> </ORDERED-ELEMENTS>**

**</TIMING-REQUIREMENTS>**

**<TIMING-DESCRIPTIONS>**

**REF>**

**REF> <SEGMENT-REFS>**

**<TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX> <TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX>**

**<SEGMENT-REFS>**

**<TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX> <TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX> </TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS> <LATENCY-TIMING-CONSTRAINT>**

> **SCOPE-REF> <MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</SYSTEM-TIMING> <SYSTEM-TIMING S=**""**>**

**</SYSTEM-TIMING> <SYSTEM-TIMING UUID=**""**>**

**</EXECUTION-ORDER-CONSTRAINT>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**/SEGMENT-REF> </SEGMENT-REFS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**/SEGMENT-REF> </SEGMENT-REFS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

Platform

**<EVENT-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/SoftwareClusterHostTiming/Dispatcher10msEntry**</EVENT-REF>**

**<EVENT-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/SoftwareClusterHostTiming/Let5msRelease**</EVENT-REF>**

**Listing C.11: Timing Extensions - Software Cluster Dispatcher Logical Execution Time**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance" **xsi:schemaLocation=**"

189 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**</LATENCY-TIMING-CONSTRAINT> <PERIODIC-EVENT-TRIGGERING>**

**<MINIMUM-INTER-ARRIVAL-TIME> <CSE-CODE>**3**</CSE-CODE>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <PERIODIC-EVENT-TRIGGERING>**

**<MINIMUM-INTER-ARRIVAL-TIME> <CSE-CODE>**3**</CSE-CODE>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> </TIMING-REQUIREMENTS>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

<span id="page-188-2"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

**Author: B.R.**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<AR-PACKAGES> <AR-PACKAGE>**

**Date: First version 2020-August**

http://autosar.org/schema/r4.0 AUTOSAR\_00052.xsd"**>**

**<SHORT-NAME>**Interfaces**</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**Components**</SHORT-NAME>**

**<APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**Component1**</SHORT-NAME>**

**<SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS> </SENDER-RECEIVER-INTERFACE>**

**<!--**

**-->**

**</SYSTEM-TIMING> </ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AUTOSAR>**

**<SHORT-NAME>**Dispatcher10msPetc**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**Let5msLatency**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<SYSTEM-REF DEST=**"SYSTEM"**>**/System/SoftwareClusterHost**</SYSTEM-REF>**

<span id="page-188-0"></span>**C.4 System Level Logical Execution Time**

**Purpose: Example ARXML listings for use in TPS\_AbstractPlatformDescription**

<span id="page-188-1"></span>**C.4.1 System Level Logical Execution Time**

**<SHORT-NAME>**SystemLevelLogicalExecutionTime**</SHORT-NAME>**

**<SHORT-NAME>**DataElement1**</SHORT-NAME>**

**<SHORT-NAME>**Interface1**</SHORT-NAME>**

**<SHORT-NAME>**Let5msPetc**</SHORT-NAME>**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

Platform

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/SystemLevelLogicalExecutionTime/Interfaces/

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/SystemLevelLogicalExecutionTime/Interfaces/

**<LOWER-REF DEST=**"TDLET-ZONE-CLOCK"**>**/SystemLevelLogicalExecutionTime/TimingExtensions/SystemTiming/ZoneClock1

**<UPPER-REF DEST=**"TDLET-ZONE-CLOCK"**>**/SystemLevelLogicalExecutionTime/TimingExtensions/SystemTiming/ZoneClock0

**<LOWER-REF DEST=**"TDLET-ZONE-CLOCK"**>**/SystemLevelLogicalExecutionTime/TimingExtensions/SystemTiming/ZoneClock2

**<UPPER-REF DEST=**"TDLET-ZONE-CLOCK"**>**/SystemLevelLogicalExecutionTime/TimingExtensions/SystemTiming/ZoneClock0

**<STIMULUS-REF DEST=**"TD-EVENT-SLLET"**>**/SystemLevelLogicalExecutionTime/TimingExtensions/SystemTiming/

**<RESPONSE-REF DEST=**"TD-EVENT-SLLET"**>**/SystemLevelLogicalExecutionTime/TimingExtensions/SystemTiming/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/SystemLevelLogicalExecutionTime/TimingExtensions/

**<CLOCK-REFERENCE-REF DEST=**"TDLET-ZONE-CLOCK"**>**/SystemLevelLogicalExecutionTime/TimingExtensions/SystemTiming/

**<CLOCK-REFERENCE-REF DEST=**"TDLET-ZONE-CLOCK"**>**/SystemLevelLogicalExecutionTime/TimingExtensions/SystemTiming/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/SystemLevelLogicalExecutionTime/Components/Component1/PPort1**</PORT-REF>**

**<EVENT-REF DEST=**"TD-EVENT-SLLET"**>**/SystemLevelLogicalExecutionTime/TimingExtensions/SystemTiming/

190 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/SystemLevelLogicalExecutionTime/Components/Component1/RPort1**</PORT-REF>**

**<PORTS>**

**</PORTS>**

**<TIMING-CLOCKS> <TDLET-ZONE-CLOCK>**

**<ACCURACY-INT>**

**</ACCURACY-INT> </TDLET-ZONE-CLOCK> <TDLET-ZONE-CLOCK>**

**</TDLET-ZONE-CLOCK> <TDLET-ZONE-CLOCK>**

**</TDLET-ZONE-CLOCK> </TIMING-CLOCKS>**

**<ACCURACY>**

**</ACCURACY>**

**<ACCURACY>**

**</ACCURACY>**

**<TIMING-DESCRIPTIONS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<TD-EVENT-SLLET-PORT>**

**</TD-EVENT-SLLET-PORT> <TD-EVENT-SLLET-PORT>**

**</TD-EVENT-SLLET-PORT> </TIMING-DESCRIPTIONS>**

**<TIMING-REQUIREMENTS> <PERIODIC-EVENT-TRIGGERING>**

**<TIMING-CLOCK-SYNC-ACCURACYS> <TIMING-CLOCK-SYNC-ACCURACY>**

**</LOWER-REF>**

**</UPPER-REF> </TIMING-CLOCK-SYNC-ACCURACY> <TIMING-CLOCK-SYNC-ACCURACY>**

**</LOWER-REF>**

**</UPPER-REF> </TIMING-CLOCK-SYNC-ACCURACY> </TIMING-CLOCK-SYNC-ACCURACYS>**

**<CSE-CODE>**0**</CSE-CODE>**

**<CSE-CODE>**0**</CSE-CODE>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <SYSTEM-TIMING>**

**<P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE> <R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

**</APPLICATION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>**TimingExtensions**</SHORT-NAME>**

**<SHORT-NAME>**SystemTiming**</SHORT-NAME>**

**<CSE-CODE>**0**</CSE-CODE>**

**<SHORT-NAME>**ZoneClock0**</SHORT-NAME>**

**<SHORT-NAME>**ZoneClock1**</SHORT-NAME>**

**<SHORT-NAME>**ZoneClock2**</SHORT-NAME>**

**<SHORT-NAME>**SyncAccuracy1**</SHORT-NAME>**

**<SHORT-NAME>**SyncAccuracy2**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<!-- start example sllet tds - line 48 -->**

**<CATEGORY>**SL\_LET\_INTERVAL**</CATEGORY>**

RPort1\_Release**</STIMULUS-REF>**

PPort1\_Terminate**</RESPONSE-REF>**

**<SHORT-NAME>**RPort1\_Release**</SHORT-NAME> <CATEGORY>**SL\_LET\_RELEASE**</CATEGORY>**

ZoneClock0**</CLOCK-REFERENCE-REF>**

**<SHORT-NAME>**PPort1\_Terminate**</SHORT-NAME> <CATEGORY>**SL\_LET\_TERMINATE**</CATEGORY>**

**<!-- start example sllet duration/recurrence - line 73 -->**

ZoneClock1**</CLOCK-REFERENCE-REF>**

**<!-- end example sllet tds - line 72 -->**

RPort1\_Release**</EVENT-REF>**

**<SHORT-NAME>**TimingDescriptionChainSlLet1**</SHORT-NAME>**

SystemTiming/TimingDescriptionChainSlLet1**</SEGMENT-REF>**

**<SHORT-NAME>**PeriodicEventTriggeringConstraintSlLetRecurrence1**</SHORT-NAME>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**30**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**PPort1**</SHORT-NAME>**

**<SHORT-NAME>**RPort1**</SHORT-NAME>**

Interface1**</PROVIDED-INTERFACE-TREF>**

Interface1**</REQUIRED-INTERFACE-TREF>**

Platform

**<MINIMUM-INTER-ARRIVAL-TIME> <CSE-CODE>**3**</CSE-CODE>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> </TIMING-REQUIREMENTS>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<MAXIMUM>**

**</MAXIMUM>**

**</SYSTEM-TIMING> </ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AUTOSAR>**

1 // Condition 1

4 // Condition 2

6 // Condition 3

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS> <VFB-TIMING>**

<span id="page-190-3"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

**<SHORT-NAME>**Example**</SHORT-NAME>**

**<SHORT-NAME-PATTERN /> <TIMING-DESCRIPTIONS>**

**<TD-EVENT-COMPLEX>**

http://autosar.org/schema/r4.0 AUTOSAR\_00052.xsd"**>**

**<SHORT-NAME>**Expression**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E1**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E2**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E3**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**ECX**</SHORT-NAME> <OCCURRENCE-EXPRESSION>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**400**</CSE-CODE-FACTOR>**

**<!-- end example sllet duration/recurrence - line 101 -->**

<span id="page-190-0"></span>**C.5 Timing Description Event Occurrence**

<span id="page-190-1"></span>**C.5.1 Timing Description Event Occurrence - Filter Expression**

2 TIMEX\_occurs( reference( "TD-EVENT-VARIABLE-DATA-PROTOTYPE:/Example/Expression/E1" ) ) 3 || TIMEX\_occurs( reference( "TD-EVENT-VARIABLE-DATA-PROTOTYPE:/Example/Expression/E2" ) )

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Example/Swc1/RequiredPort**</PORT-REF>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Example/Swc1/RequiredPort**</PORT-REF>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Example/Swc1/RequiredPort**</PORT-REF>**

5 && TIMEX\_value( reference( "AUTOSAR-VARIABLE-INSTANCE:/Example/Expression/ECX/avi\_DE3" ) ) > 3

**<SHORT-NAME>**LatencyTimingConstraintSlLetDuration1**</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

SystemTiming/TimingDescriptionChainSlLet1**</SCOPE-REF>**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/SystemLevelLogicalExecutionTime/TimingExtensions/

**Listing C.12: Timing Extensions - System Level Logical Execution Time**

7 && abs( TIMEX\_timeSinceLastOccurrence( reference( "TD-EVENT-VARIABLE-DATA-PROTOTYPE:/Example/Expression/E1" ) ) - 8 TIMEX\_timeSinceLastOccurrence( reference( "TD-EVENT-VARIABLE-DATA-PROTOTYPE:/Example/Expression/E2" ) ) ) <= 0.0005

**Listing C.13: Event Occurrence Filter**

<span id="page-190-2"></span>**C.5.2 Timing Description Event Occurrence - Filter Expression in ARXML**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance" **xsi:schemaLocation=**"

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Example/SenderReceiverInterface1/DE1**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Example/SenderReceiverInterface1/DE2**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Example/SenderReceiverInterface1/DE3**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

191 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Platform

((TIMEX\_occurs(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">/Example/Expression/E1</EVENT-

|| TIMEX\_occurs(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">/Example/Expression/E2</EVENT-

**<CONTEXT-PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**/Example/Swc1/ProvidedPort**</CONTEXT-PORT-PROTOTYPE**

**<TARGET-DATA-PROTOYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Example/SenderReceiverInterface1/DE3**</TARGET**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/Example/SenderReceiverInterface1**</REQUIRED-INTERFACE-**

**Listing C.14: AUTOSAR ARXML representation of the occurrence expression for the**

**Listing C.15: AUTOSAR Timing Extensions Occurrence Expression Language**

192 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

TIMEX\_value(<VARIABLE-REF DEST="AUTOSAR-VARIABLE-INSTANCE">/Example/Expression/ECX/avi\_DE3 </

abs(TIMEX\_timeSinceLastOccurrence(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">

- TIMEX\_timeSinceLastOccurrence(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">

**<COMPONENT-REF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/Example/Swc1**</COMPONENT-REF>**

**<FORMULA>**

VARIABLE-REF>) > 3

**<AUTOSAR-VARIABLE-INSTANCE>**

**<VARIABLE-INSTANCE-IREF>**

**</VARIABLE-INSTANCE-IREF> </AUTOSAR-VARIABLE-INSTANCE>**

**</OCCURRENCE-EXPRESSION> </TD-EVENT-COMPLEX> </TIMING-DESCRIPTIONS>**

**</VARIABLES>**

**<SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**DE1**</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**DE2**</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**DE3**</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE>**

**</VFB-TIMING>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS> </SENDER-RECEIVER-INTERFACE> <APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**Swc1**</SHORT-NAME>**

**<P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE> <R-PORT-PROTOTYPE>**

**</APPLICATION-SW-COMPONENT-TYPE>**

**TREF> </R-PORT-PROTOTYPE>**

**<PORTS>**

**</PORTS>**

**complex event "ECX"**

**ExtUnaryFuncName** : 'TIMEX\_value' |

;

<span id="page-191-1"></span>**C.6 Application Notes**

**<SHORT-NAME>**Interfaces**</SHORT-NAME>**

<span id="page-191-3"></span>**<AR-PACKAGE>**

'TIMEX\_occurs' | 'TIMEX\_hasOccurred' |

'TIMEX\_modeActive'

<span id="page-191-2"></span>**C.6.1 Application Notes - VFB Elements**

'TIMEX\_timeSinceLastOccurrence' | 'TIMEX\_angleSinceLastOccurrence' |

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AUTOSAR>**

**-REF>**

/Example/Expression/E1</EVENT-REF>)

/Example/Expression/E2<EVENT-REF>))

**<SHORT-NAME>**avi\_DE3**</SHORT-NAME>**

**-DATA-PROTOYPE-REF>**

**<SHORT-NAME>**SenderReceiverInterface1**</SHORT-NAME>**

**<SHORT-NAME>**ProvidedPort**</SHORT-NAME>**

**<SHORT-NAME>**RequiredPort**</SHORT-NAME>**

<span id="page-191-0"></span>**C.5.3 Timing Description Event Occurrence - Grammar**

REF>)

REF>)) &&

&&

<= 0.0005) **</FORMULA> <VARIABLES>**

Platform

**<ELEMENTS>**

**<SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**SensorPackage**</SHORT-NAME>**

**<SENSOR-ACTUATOR-SW-COMPONENT-TYPE> <SHORT-NAME>**SensorComponent**</SHORT-NAME>**

**</RUNNABLE-ENTITY> </RUNNABLES> </SWC-INTERNAL-BEHAVIOR> </INTERNAL-BEHAVIORS>**

**</SENSOR-ACTUATOR-SW-COMPONENT-TYPE> <APPLICATION-SW-COMPONENT-TYPE>**

**<P-PORT-PROTOTYPE>**

**TREF> </P-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS> <SWC-INTERNAL-BEHAVIOR>**

> **<RUNNABLES> <RUNNABLE-ENTITY>**

**<R-PORT-PROTOTYPE>**

**TREF> </R-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**TREF> </P-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS> <SWC-INTERNAL-BEHAVIOR>**

> **<RUNNABLES> <RUNNABLE-ENTITY>**

**<R-PORT-PROTOTYPE>**

**TREF> </R-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**</RUNNABLE-ENTITY> </RUNNABLES> </SWC-INTERNAL-BEHAVIOR> </INTERNAL-BEHAVIORS> </APPLICATION-SW-COMPONENT-TYPE> <APPLICATION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>**OutputComponent**</SHORT-NAME>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS> </SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS> </SENDER-RECEIVER-INTERFACE>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<PORTS>**

**</PORTS>**

**<PORTS>**

**</PORTS>**

**<PORTS>**

**<SHORT-NAME>**InternalSensorData**</SHORT-NAME>**

**<SHORT-NAME>**internValueX**</SHORT-NAME>**

**<SHORT-NAME>**internValueY**</SHORT-NAME>**

**<SHORT-NAME>**internValueZ**</SHORT-NAME>**

**<SHORT-NAME>**OutputSensorData**</SHORT-NAME>**

**<SHORT-NAME>**outValueX**</SHORT-NAME>**

**<SHORT-NAME>**outValueY**</SHORT-NAME>**

**<SHORT-NAME>**outValueZ**</SHORT-NAME>**

**<SHORT-NAME>**InternalSensorData**</SHORT-NAME>**

**<SHORT-NAME>**SensorBehavior**</SHORT-NAME>**

**<SHORT-NAME>**ConditioningComponent**</SHORT-NAME>**

**<SHORT-NAME>**SensorRunnable**</SHORT-NAME>**

**<SHORT-NAME>**UnprocessedSensorData**</SHORT-NAME>**

**<SHORT-NAME>**ProcessedSensorData**</SHORT-NAME>**

**<SHORT-NAME>**ConditioningBehavior**</SHORT-NAME>**

**<SHORT-NAME>**UnprocessedSensorData**</SHORT-NAME>**

**<SHORT-NAME>**ProcessedSensorData**</SHORT-NAME>**

**<SHORT-NAME>**ConditioningRunnable**</SHORT-NAME>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/Datatypes/Float**</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/Datatypes/Float**</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/Datatypes/Float**</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/Datatypes/UInt16**</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/Datatypes/UInt16**</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/Datatypes/UInt16**</TYPE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/Interfaces/InternalSensorData**</PROVIDED-INTERFACE-**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/Interfaces/InternalSensorData**</REQUIRED-INTERFACE-**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/Interfaces/InternalSensorData**</PROVIDED-INTERFACE-**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/Interfaces/InternalSensorData**</REQUIRED-INTERFACE-**

193 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Platform

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/Interfaces/OutputSensorData**</PROVIDED-INTERFACE-TREF>**

**<TYPE-TREF DEST=**"SENSOR-ACTUATOR-SW-COMPONENT-TYPE"**>**/SensorPackage/SensorComponent**</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/SensorPackage/ConditioningComponent**</TYPE-TREF>**

**Listing C.16: SWC Descriptions and Interface Definitions**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/SensorPackage/ConditioningComponent/UnprocessedSensorData**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/InternalSensorData/internValueX**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/SensorPackage/ConditioningComponent/ProcessedSensorData**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/InternalSensorData/internValueX**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/SensorPackage/ConditioningComponent/UnprocessedSensorData**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/InternalSensorData/internValueX**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/TimingPackage/SensorVfbTiming/SensorDataProduced**</**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingPackage/SensorVfbTiming/InputVfbChain**</SCOPE-REF>**

194 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/TimingPackage/SensorVfbTiming/ConditioningReceived**</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingPackage/SensorVfbTiming/InputVfbChain**</SEGMENT-REF>**

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/SensorPackage/OutputComponent**</TYPE-TREF>**

<span id="page-193-1"></span><span id="page-193-0"></span>**C.6.2 Application Notes - VFB Timing - Latency Constraints**

**</P-PORT-PROTOTYPE>**

**</RUNNABLE-ENTITY> </RUNNABLES> </SWC-INTERNAL-BEHAVIOR> </INTERNAL-BEHAVIORS> </APPLICATION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE>**

**<SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE>**

**<TIMING-DESCRIPTIONS>**

**<SHORT-NAME>**OutputBehavior**</SHORT-NAME>**

**<SHORT-NAME>**TopLevelComposition**</SHORT-NAME>**

**<SHORT-NAME>**sensorComponent**</SHORT-NAME>**

**<SHORT-NAME>**outputComponent**</SHORT-NAME>**

**<SHORT-NAME>**SensorVfbTiming**</SHORT-NAME>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**true**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN> <SHORT-NAME>**InputVfbChain**</SHORT-NAME>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<CSE-CODE>**1**</CSE-CODE>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <EXECUTION-ORDER-CONSTRAINT> <SHORT-NAME>**EOC1**</SHORT-NAME>**

**<EOC-EXECUTABLE-ENTITY-REF>**

**<ORDERED-ELEMENTS>**

**<SHORT-NAME>**InputVfbLatency**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**40**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**50**</CSE-CODE-FACTOR>**

**<LATENCY-CONSTRAINT-TYPE>**AGE**</LATENCY-CONSTRAINT-TYPE>**

**STIMULUS-REF>**

**RESPONSE-REF> <SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS> <LATENCY-TIMING-CONSTRAINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<SHORT-NAME>**ConditioningReceived**</SHORT-NAME>**

**<SHORT-NAME>**ConditioningSent**</SHORT-NAME> <IS-EXTERNAL>**false**</IS-EXTERNAL>**

**<SHORT-NAME>**SensorDataProduced**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**conditioningComponent**</SHORT-NAME>**

**<SHORT-NAME>**OutputRunnable**</SHORT-NAME>**

**<INTERNAL-BEHAVIORS> <SWC-INTERNAL-BEHAVIOR>**

> **<RUNNABLES> <RUNNABLE-ENTITY>**

**<COMPONENTS>**

**</COMPONENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**</PORTS>**

Platform

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/SensorPackage/TopLevelComposition/sensorComponent**</**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/SensorPackage/SensorComponent/SensorBehavior/SensorRunnable**</**

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/TimingPackage/SensorVfbTiming/EOC1/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/SensorPackage/TopLevelComposition/

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/SensorPackage/ConditioningComponent/ConditioningBehavior/

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/TimingPackage/SensorVfbTiming/EOC1/OutputRunnableRef**</**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/SensorPackage/TopLevelComposition/outputComponent**</**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/SensorPackage/TopLevelComposition/sensorComponent**</**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/SensorPackage/SensorComponent/SensorBehavior/SensorRunnable**</**

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/TimingPackage/SensorVfbTiming/EOC1/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/SensorPackage/TopLevelComposition/

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/SensorPackage/ConditioningComponent/ConditioningBehavior/

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/TimingPackage/SensorVfbTiming/EOC1/OutputRunnableRef**</**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/SensorPackage/TopLevelComposition/outputComponent**</**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/SensorPackage/OutputComponent/OutputBehavior/OutputRunnable**</**

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SensorPackage/TopLevelComposition**</COMPONENT-REF> Listing C.18: Execution Order Constraint for Three Runnable Entities**

195 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/SensorPackage/OutputComponent/OutputBehavior/OutputRunnable**</**

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SensorPackage/TopLevelComposition**</COMPONENT-REF>**

<span id="page-194-1"></span><span id="page-194-0"></span>**C.6.3 Application Notes - VFB Timing - Execution Order Constraints**

**Listing C.17: LatencyConstraint and related events on VfbTiming view**

**<SHORT-NAME>**SensorRunnableRef**</SHORT-NAME>**

ConditioningRunnableRef**</SUCCESSOR-REF>**

**<SHORT-NAME>**ConditioningRunnableRef**</SHORT-NAME>**

ConditioningRunnable**</EXECUTABLE-REF>**

**<SHORT-NAME>**OutputRunnableRef**</SHORT-NAME>**

conditioningComponent**</TARGET-COMPONENT-REF>**

**TARGET-COMPONENT-REF>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**</SUCCESSOR-REFS> </EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**<SUCCESSOR-REFS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**</ORDERED-ELEMENTS> </EXECUTION-ORDER-CONSTRAINT>**

**<ORDERED-ELEMENTS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**</SUCCESSOR-REFS> </EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**<SUCCESSOR-REFS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**</ORDERED-ELEMENTS> </EXECUTION-ORDER-CONSTRAINT>**

**</TIMING-REQUIREMENTS>**

**EXECUTABLE-REF> </EOC-EXECUTABLE-ENTITY-REF>**

**SUCCESSOR-REF> </SUCCESSOR-REFS> </EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**TARGET-COMPONENT-REF>**

**EXECUTABLE-REF> <SUCCESSOR-REFS>**

**</TIMING-REQUIREMENTS>**

**</VFB-TIMING> <ECU-TIMING>**

**EXECUTABLE-REF> </EOC-EXECUTABLE-ENTITY-REF>**

**<SHORT-NAME>**SensorEcuTiming**</SHORT-NAME>**

**<EOC-EXECUTABLE-ENTITY-REF>**

**TARGET-COMPONENT-REF>**

**<SHORT-NAME>**SensorRunnableRef**</SHORT-NAME>**

ConditioningRunnableRef**</SUCCESSOR-REF>**

**<SHORT-NAME>**ConditioningRunnableRef**</SHORT-NAME>**

ConditioningRunnable**</EXECUTABLE-REF>**

**<SHORT-NAME>**OutputRunnableRef**</SHORT-NAME>**

conditioningComponent**</TARGET-COMPONENT-REF>**

**SUCCESSOR-REF> </SUCCESSOR-REFS> </EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**TARGET-COMPONENT-REF>**

**EXECUTABLE-REF> <SUCCESSOR-REFS>**

Platform

<span id="page-195-5"></span><span id="page-195-0"></span>**C.6.4 Application Notes - COM Frame Timing**

**<TD-EVENT-TYPE>**FRAME-TRANSMITTED-ON-BUS**</TD-EVENT-TYPE>**

**</PHYSICAL-CHANNEL-REF>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> </TIMING-REQUIREMENTS>**

**<SHORT-NAME>**SensorEcuLatency**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**400**</CSE-CODE-FACTOR>**

<span id="page-195-3"></span>**C.7 Application Notes - Engine Control**

**<SHORT-NAME>**EngineControlVfbTiming1**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**/DATA-ELEMENT-REF>**

**/DATA-ELEMENT-REF>**

<span id="page-195-8"></span><span id="page-195-4"></span>**C.7.1 Application Notes - Engine Control - Requirement 1**

**<SHORT-NAME>**RAcceleratorPedalPositionSensorReceived**</SHORT-NAME>**

AcceleratorPedalPositionSensor**</DATA-ELEMENT-REF>**

**<SHORT-NAME>**PAcceleratorPedalPositionSent**</SHORT-NAME>**

**<SHORT-NAME>**RAcceleratorPedalPositionReceived**</SHORT-NAME>**

**<SHORT-NAME>**PVotedPedalPositionSent**</SHORT-NAME>**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<SHORT-NAME>**SensorEcuChain**</SHORT-NAME>**

**</TD-EVENT-FRAME>**

**REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<MAXIMUM>**

**</MAXIMUM>**

**</ECU-TIMING> </ELEMENTS>**

**<VFB-TIMING>**

**<TIMING-DESCRIPTIONS>**

**the ECU**

**<FRAME-REF DEST=**"FLEXRAY-FRAME"**>**/SystemDescriptionPackage/SensorFrame**</FRAME-REF>**

**<PHYSICAL-CHANNEL-REF DEST=**"FLEXRAY-PHYSICAL-CHANNEL"**>**/SystemDescriptionPackage/SampleFrCluster/FrChannel110MBit

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/TimingPackage/SensorVfbTiming/ConditioningSent**</STIMULUS-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingPackage/SensorEcuTiming/SensorEcuChain**</SEGMENT-REF>**

**Listing C.19: Event describing the point in time where data is sent on the bus**

<span id="page-195-6"></span><span id="page-195-1"></span>**C.6.5 Application Notes - COM Frame Timing - Timing Description Event Chain**

**<RESPONSE-REF DEST=**"TD-EVENT-FRAME"**>**/TimingPackage/SensorEcuTiming/DataTransmitted**</RESPONSE-REF>**

**Listing C.20: Event chain describing the sending path of data**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingPackage/SensorEcuTiming/SensorEcuChain**</SCOPE-REF>**

**Listing C.21: Latency constraint prescribing the maximum latency of sending path within**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/AcceleratorPedal/RAcceleratorPedalPositionSensor**</PORT-REF>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IAcceleratorPedalPosition/AcceleratorPedalPosition**<**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/AcceleratorPedalVoter/RAcceleratorPedalPosition**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IAcceleratorPedalPosition/AcceleratorPedalPosition**<**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/AcceleratorPedalVoter/PVotedPedalPosition**</PORT-REF>**

196 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IAcceleratorPedalPositionSensor/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/AcceleratorPedal/PAcceleratorPedalPosition**</PORT-REF>**

<span id="page-195-7"></span><span id="page-195-2"></span>**C.6.6 Application Notes - COM Frame Timing - Latency Constraint**

Platform

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IVotedPedalPosition/VotedPedalPosition**</DATA-**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IVotedPedalPosition/VotedPedalPosition**</DATA-**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/ThrottleController/PUnlimitedThrottlePosition**</PORT-REF>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/ThrottleActuator/RUnlimitedThrottlePosition**</PORT-REF>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/ThrottleActuator/PUnlimitedThrottlePositionActuator**</PORT-REF>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg0**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg1**</SEGMENT-**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/PVotedPedalPositionSent**</**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/PVotedPedalPositionSent**</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg2**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg2\_1**</SEGMENT**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg1\_1**</SEGMENT**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/ThrottleController/RVotedPedalPosition**</PORT-REF>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IUnlimitedThrottlePosition/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IUnlimitedThrottlePosition/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IUnlimitedThrottlePosition/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

197 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**ELEMENT-REF>**

**ELEMENT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SEGMENT-REFS>**

**REF> </SEGMENT-REFS>**

**<SEGMENT-REFS>**

**REF> </SEGMENT-REFS>**

**RESPONSE-REF> <SEGMENT-REFS>**

**STIMULUS-REF>**

**<SEGMENT-REFS>**

**REF> </SEGMENT-REFS>**

**<SEGMENT-REFS>**

**-REF> </SEGMENT-REFS>**

**-REF> </SEGMENT-REFS>**

**<SHORT-NAME>**TimingChain1Seg0**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain1Seg1**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain1Seg1\_1**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain1Seg2**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain1Seg2\_1**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain1Seg3**</SHORT-NAME>**

RVotedPedalPositionReceived**</RESPONSE-REF>**

RVotedPedalPositionReceived**</STIMULUS-REF>**

PUnlimitedThrottlePositionSent**</RESPONSE-REF>**

PUnlimitedThrottlePositionSent**</STIMULUS-REF>**

**<SHORT-NAME>**RVotedPedalPositionReceived**</SHORT-NAME>**

**<SHORT-NAME>**PUnlimitedThrottlePositionSent**</SHORT-NAME>**

**<SHORT-NAME>**RUnlimitedThrottlePositionReceived**</SHORT-NAME>**

**<SHORT-NAME>**PUnlimitedThrottlePositionActuatorSent**</SHORT-NAME>**

RAcceleratorPedalPositionSensorReceived**</STIMULUS-REF>**

UnlimitedThrottlePosition**</DATA-ELEMENT-REF>**

UnlimitedThrottlePosition**</DATA-ELEMENT-REF>**

UnlimitedThrottlePosition**</DATA-ELEMENT-REF>**

PAcceleratorPedalPositionSent**</RESPONSE-REF>**

PAcceleratorPedalPositionSent**</STIMULUS-REF>**

RAcceleratorPedalPositionReceived**</RESPONSE-REF>**

RAcceleratorPedalPositionReceived**</STIMULUS-REF>**

Platform

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/Components/EngineControl**</COMPONENT-REF>**

<span id="page-197-1"></span><span id="page-197-0"></span>**C.7.2 Application Notes - Engine Control - Requirement 2**

**<SHORT-NAME>**RThrottlePositionSensorReceived**</SHORT-NAME>**

**Listing C.22: Event Definitions and Constraints for Requirement 1**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/ThrottleSensor/RThrottlePositionSensor**</PORT-REF>**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/ThrottleSensor/PThrottlePosition**</PORT-REF>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/BaseFuelMass/RThrottlePosition**</PORT-REF>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IThrottlePositionSensor/ThrottlePositionSensor**</**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IThrottlePosition/ThrottlePosition**</DATA-ELEMENT-**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IThrottlePosition/ThrottlePosition**</DATA-ELEMENT-**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

198 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg3**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg4**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg0**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg1**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg1\_1**</SEGMENT**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg2**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg2\_1**</SEGMENT**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg3**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1Seg4**</SEGMENT-**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1AllSeg**</SCOPE-REF>**

RUnlimitedThrottlePositionReceived**</RESPONSE-REF>**

RUnlimitedThrottlePositionReceived**</STIMULUS-REF>**

PUnlimitedThrottlePositionActuatorSent**</RESPONSE-REF>**

RAcceleratorPedalPositionSensorReceived**</STIMULUS-REF>**

PUnlimitedThrottlePositionActuatorSent**</RESPONSE-REF>**

**<SEGMENT-REFS>**

**REF> </SEGMENT-REFS>**

**<SEGMENT-REFS>**

**REF> </SEGMENT-REFS>**

**<SEGMENT-REFS>**

**REF>**

**REF>**

**-REF>**

**REF>**

**-REF>**

**REF>**

**REF> </SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS> <LATENCY-TIMING-CONSTRAINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**</VFB-TIMING>**

**<VFB-TIMING>**

**<TIMING-DESCRIPTIONS>**

**REF>**

**REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<CSE-CODE>**1**</CSE-CODE>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> </TIMING-REQUIREMENTS>**

**<SHORT-NAME>**TimingChain1AllSegLatency**</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<CSE-CODE-FACTOR>**28**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**30**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**EngineControlVfbTiming2**</SHORT-NAME>**

**<SHORT-NAME>**PThrottlePositionSent**</SHORT-NAME>**

**<SHORT-NAME>**RThrottlePositionReceived**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**DATA-ELEMENT-REF>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>**TimingChain1Seg4**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain1AllSeg**</SHORT-NAME>**

Platform

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> </TIMING-REQUIREMENTS>**

**RESPONSE-REF> <SEGMENT-REFS>**

**STIMULUS-REF>**

**/RESPONSE-REF> <SEGMENT-REFS>**

**/RESPONSE-REF> <SEGMENT-REFS>**

**REF>**

**REF> </SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS> <LATENCY-TIMING-CONSTRAINT>**

**<MAXIMUM>**

**</MAXIMUM>**

**</VFB-TIMING>**

**<VFB-TIMING>**

**<TIMING-DESCRIPTIONS>**

**REF> </SEGMENT-REFS>**

**REF> </SEGMENT-REFS>**

**<SHORT-NAME>**TimingChain2Seg0**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain2Seg1**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain2AllSeg**</SHORT-NAME>**

RThrottlePositionSensorReceived**</STIMULUS-REF>**

**<SHORT-NAME>**TimingChain2AllSegLatency**</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>**AGE**</LATENCY-CONSTRAINT-TYPE>**

<span id="page-198-1"></span><span id="page-198-0"></span>**C.7.3 Application Notes - Engine Control - Requirement 3**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/BaseFuelMass/PMafRateOut**</PORT-REF>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/Ignition/RMafRateOut**</PORT-REF>**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/Ignition/PIgnitionTiming**</PORT-REF>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/IngnitionActuator/RIgnitionTiming**</PORT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**EngineControlVfbTiming3**</SHORT-NAME>**

**<SHORT-NAME>**RMafRateOutReceived**</SHORT-NAME>**

**<SHORT-NAME>**PIgnitionTimingSent**</SHORT-NAME>**

**<SHORT-NAME>**RIgnitionTimingReceived**</SHORT-NAME>**

RUnlimitedThrottlePositionReceived**</STIMULUS-REF>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**PMafRateOutSent**</SHORT-NAME> <IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**REF> <SEGMENT-REFS>**

**<SHORT-NAME>**TimingChain3Seg0**</SHORT-NAME>**

RThrottlePositionSensorReceived**</STIMULUS-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming2/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming2/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming2/PThrottlePositionSent**</**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming2/PThrottlePositionSent**</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming2/RThrottlePositionReceived**<**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming2/TimingChain2Seg1**</SEGMENT-**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming2/RThrottlePositionReceived**<**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming2/TimingChain2Seg0**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming2/TimingChain2Seg1**</SEGMENT-**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming2/TimingChain2Seg1**</SCOPE-REF>**

**Listing C.23: Event Definitions and Constraints for Requirement 2**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IMafRateOut/MafRateOut**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IMafRateOut/MafRateOut**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IIgnitionTiming/IgnitionTiming**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/IIgnitionTiming/IgnitionTiming**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming3/PMafRateOutSent**</RESPONSE-**

199 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming2/TimingChain2Seg0**</SEGMENT-**

Platform

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming3/TimingChain3Seg0**</SEGMENT-**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming3/PMafRateOutSent**</STIMULUS-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming3/TimingChain3Seg1\_1**</SEGMENT**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming3/TimingChain3Seg1\_1**</SEGMENT**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming3/RMafRateOutReceived**</**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming3/RMafRateOutReceived**</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming3/PIgnitionTimingSent**</**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming3/PIgnitionTimingSent**</**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<SOURCE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming1/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming3/RIgnitionTimingReceived**</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming3/TimingChain3Seg2**</SEGMENT-**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming3/RIgnitionTimingReceived**</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming1/TimingChain1AllSeg**</SEGMENT**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming2/TimingChain2Seg0**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming2/TimingChain2Seg1**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming3/TimingChain3Seg0**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming3/TimingChain3Seg1**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming3/TimingChain3Seg1\_1**</SEGMENT**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming3/TimingChain3Seg2**</SEGMENT-**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming3/TimingChain3AllSeg**</SCOPE-REF>**

**<TARGET-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/EngineControlVfbTiming2/RThrottlePositionReceived**</**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlVfbTiming3/TimingChain3AllSeg**</SCOPE-REF>**

200 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**REF> </SEGMENT-REFS>**

**REF>**

**RESPONSE-REF> <SEGMENT-REFS>**

**STIMULUS-REF>**

**RESPONSE-REF> <SEGMENT-REFS>**

**STIMULUS-REF>**

**RESPONSE-REF> <SEGMENT-REFS>**

**RESPONSE-REF> <SEGMENT-REFS>**

**-REF>**

**REF>**

**REF>**

**REF>**

**REF>**

**-REF>**

**REF> </SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-GUARANTEES>**

**<MAXIMUM>**

**</MAXIMUM>**

**</MAXIMUM>**

**<MAXIMUM>**

**</MAXIMUM>**

**</TIMING-GUARANTEES> <TIMING-REQUIREMENTS> <OFFSET-TIMING-CONSTRAINT> <SHORT-NAME>**Otc**</SHORT-NAME>**

> **TARGET-REF> <MAXIMUM>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>**TimingChain3AllSegLatency1**</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

PUnlimitedThrottlePositionActuatorSent**</SOURCE-REF>**

**<SHORT-NAME>**TimingChain3AllSegLatency2**</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<CSE-CODE-FACTOR>**50**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**50**</CSE-CODE-FACTOR>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> </TIMING-REQUIREMENTS>**

**</OFFSET-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**REF> </SEGMENT-REFS>**

**-REF> </SEGMENT-REFS>**

**-REF> </SEGMENT-REFS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>**TimingChain3Seg1**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain3Seg1\_1**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain3Seg2**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain3AllSeg**</SHORT-NAME>**

RAcceleratorPedalPositionSensorReceived**</STIMULUS-REF>**

Platform

**Listing C.24: Event Definitions and Constraints for Requirement 3**

**<BSW-MODULE-ENTITY-REF DEST=**"BSW-INTERRUPT-ENTITY"**>**/Modules/CamShaft/CamShaftBehavior/CamShaftISR**</BSW-MODULE-**

**<BSW-MODULE-ENTITY-REF DEST=**"BSW-INTERRUPT-ENTITY"**>**/Modules/CamShaft/CamShaftBehavior/CamShaftISR**</BSW-MODULE-**

**<BSW-MODULE-ENTITY-REF DEST=**"BSW-INTERRUPT-ENTITY"**>**/Modules/CamShaft/CamShaftBehavior/CamShaftISR**</BSW-MODULE-**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**BSW-MODULE-ENTITY-ACTIVATED**</TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**BSW-MODULE-ENTITY-STARTED**</TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**BSW-MODULE-ENTITY-TERMINATED**</TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-ACTIVATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-STARTED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-TERMINATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<STIMULUS-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/Timing/EngineControlEcuTiming/CamShaftISRStarted**</STIMULUS-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlEcuTiming/TimingChain4Seg1**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlEcuTiming/TimingChain4Seg2**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlEcuTiming/TimingChain4Seg3**</SEGMENT-**

**<STIMULUS-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/Timing/EngineControlEcuTiming/CamShaftISRStarted**</STIMULUS-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlEcuTiming/TimingChain4Seg1**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlEcuTiming/TimingChain4Seg2**</SEGMENT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlEcuTiming/TimingChain4Seg3**</SEGMENT-**

201 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**<RESPONSE-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/Timing/EngineControlEcuTiming/CamShaftIsrTerminated**</**

**<STIMULUS-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/Timing/EngineControlEcuTiming/CamShaftIsrTerminated**</**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/Components/IngnitionActuator/IgnitionActuatorBehavior/

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/Components/IngnitionActuator/IgnitionActuatorBehavior/

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/Components/IngnitionActuator/IgnitionActuatorBehavior/

**<RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/Timing/EngineControlEcuTiming/

**<STIMULUS-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/Timing/EngineControlEcuTiming/

**<RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/Timing/EngineControlEcuTiming/

**<RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/Timing/EngineControlEcuTiming/

<span id="page-200-1"></span><span id="page-200-0"></span>**C.7.4 Application Notes - Engine Control - Requirement 4**

**<SHORT-NAME>**EngineControlEcuTiming**</SHORT-NAME>**

**<SHORT-NAME>**CamShaftISRActivated**</SHORT-NAME>**

**<SHORT-NAME>**CamShaftISRStarted**</SHORT-NAME>**

**<SHORT-NAME>**CamShaftIsrTerminated**</SHORT-NAME>**

IngnitionActuatorCalculation**</RUNNABLE-REF>**

IngnitionActuatorCalculation**</RUNNABLE-REF>**

IngnitionActuatorCalculation**</RUNNABLE-REF>**

**<SHORT-NAME>**TimingChain4Seg1**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain4Seg2**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain4Seg3**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain4AllSeg**</SHORT-NAME>**

IgnitionActuatorCalculationStarted**</RESPONSE-REF>**

IgnitionActuatorCalculationStarted**</STIMULUS-REF>**

IgnitionActuatorCalculationTerminated**</RESPONSE-REF>**

IgnitionActuatorCalculationTerminated**</RESPONSE-REF>**

**<SHORT-NAME>**IgnitionActuatorCalculationActivated**</SHORT-NAME>**

**<SHORT-NAME>**IgnitionActuatorCalculationStarted**</SHORT-NAME>**

**<SHORT-NAME>**IgnitionActuatorCalculationTerminated**</SHORT-NAME>**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR>**

**</TD-EVENT-BSW-INTERNAL-BEHAVIOR> <TD-EVENT-BSW-INTERNAL-BEHAVIOR>**

**</TD-EVENT-BSW-INTERNAL-BEHAVIOR> <TD-EVENT-BSW-INTERNAL-BEHAVIOR>**

**</TD-EVENT-BSW-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**REF>**

**RESPONSE-REF> <SEGMENT-REFS>**

**STIMULUS-REF>**

**REF> </SEGMENT-REFS>**

**<SEGMENT-REFS>**

**REF> </SEGMENT-REFS>**

**<SEGMENT-REFS>**

**REF> </SEGMENT-REFS>**

**REF>**

**<SEGMENT-REFS>**

**REF>**

**REF>**

**REF>**

**</VFB-TIMING>**

**<ECU-TIMING>**

**<TIMING-DESCRIPTIONS>**

**ENTITY-REF>**

**ENTITY-REF>**

**ENTITY-REF>**

Platform

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlEcuTiming/TimingChain4AllSeg**</SCOPE-REF>**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/Components/Ignition/IngnitionBehavior/IgnitionTimingCalculation**</RUNNABLE-**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/Components/Ignition/IngnitionBehavior/IgnitionTimingCalculation**</RUNNABLE-**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/Components/Ignition/IngnitionBehavior/IgnitionTimingCalculation**</RUNNABLE-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlSwcTimingIgnition/TimingChain5**</**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/EngineControlSwcTimingIgnition/TimingChain5**</SCOPE-REF>**

**Listing C.25: Event Definitions and Constraints for Requirement 4**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-ACTIVATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-STARTED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-TERMINATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<STIMULUS-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/Timing/EngineControlSwcTimingIgnition/

**<RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/Timing/EngineControlSwcTimingIgnition/

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/Components/Ignition/IngnitionBehavior**</BEHAVIOR-REF>**

**Listing C.26: Event Definitions and Constraints for Requirement 5**

202 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS> <LATENCY-TIMING-CONSTRAINT>**

**<MAXIMUM>**

**</MAXIMUM>**

**</ECU-TIMING>**

**<SWC-TIMING>**

**<TIMING-DESCRIPTIONS>**

**REF>**

**REF>**

**REF>**

**<SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS> <PERIODIC-EVENT-TRIGGERING>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<MAXIMUM>**

**</MAXIMUM>**

**</SWC-TIMING> </ELEMENTS>**

**SEGMENT-REF> </SEGMENT-REFS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> </TIMING-REQUIREMENTS>**

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**TimingChain5Latency**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TIMING-DESCRIPTION-EVENT-CHAIN> <SHORT-NAME>**TimingChain5**</SHORT-NAME>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> </TIMING-REQUIREMENTS>**

**<SHORT-NAME>**TimingChain4AllSegLatency**</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<SHORT-NAME>**EngineControlSwcTimingIgnition**</SHORT-NAME>**

<span id="page-201-0"></span>**C.7.5 Application Notes - Engine Control - Requirement 5**

**<SHORT-NAME>**IgnitionTimingCalculationActivated**</SHORT-NAME>**

**<SHORT-NAME>**IgnitionTimingCalculationStarted**</SHORT-NAME>**

**<SHORT-NAME>**IgnitionTimingCalculationTerminated**</SHORT-NAME>**

IgnitionTimingCalculationActivated**</STIMULUS-REF>**

IgnitionTimingCalculationTerminated**</RESPONSE-REF>**

**<SHORT-NAME>**CalculateIgnitionTimingTriggeringConstraint**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**3**</CSE-CODE-FACTOR>**

Platform

thus allowing for an unlimited package hierarchy.

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=element.shortName, element.variation

the basis for all relative references within the package. The base needs to be selected according to the base

atp.Splitkey=arPackage.shortName, arPackage.variation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

<span id="page-202-0"></span>**D Mentioned Class Tables**

*Class* **ARPackage**

*Class* **AUTOSAR**

*Base ARObject*

*[Referrable](#page-237-0)*

*Aggregated by* [ARPackage](#page-202-2)[.arPackage,](#page-202-4) [AUTOSAR](#page-202-1)[.arPackage](#page-203-2) *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-202-1"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

<span id="page-202-3"></span>element PackageableElement \* aggr Elements that are part of this package

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*,

<span id="page-202-4"></span>arPackage [ARPackage](#page-202-2) \* aggr This represents a sub package within an ARPackage,

<span id="page-202-2"></span>ARPackages are open sets. This means that in a file based description system multiple files can be used

**Tags:**

**Tags:**

**Tags:**

referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

**Table D.1: ARPackage**

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

5

203 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=10

attribute within the references. **Stereotypes:** atpSplitable

atp.Splitkey=referenceBase.shortLabel

Platform

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

intended for example to represent disclaimers and legal

atp.Splitkey=adminData xml.sequenceOffset=10

4

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

<span id="page-203-2"></span>arPackage [ARPackage](#page-202-2) \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

<span id="page-203-1"></span>**Table D.2: AUTOSAR**

<span id="page-203-0"></span>**Table D.3: AbstractEvent**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Port](#page-235-0)*

5

204 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Note* This meta-class represents the abstract ability to model an event that can be taken to implement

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

0..1 ref If the activationReasonRepresentation is referenced from

ExecutableEntityActivationReason.

the enclosing AbstractEvent this shall be taken as an indication that the latter contributes to the activating vector of this ExecutableEntity that owns the referenced

*Class* **AUTOSAR**

*Class AbstractEvent* (abstract)

*Subclasses [BswEvent](#page-205-2)*, *[RTEEvent](#page-237-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* This abstract class provides the ability to become a required PortPrototype.

*Attribute Type Mult. Kind Note*

ExecutableEntity ActivationReason

*Class AbstractRequiredPortPrototype* (abstract)

*[Prototype](#page-235-0)*, *[Referrable](#page-237-0) Subclasses* PRPortPrototype, [RPortPrototype](#page-236-0)

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-244-0)*[.port](#page-244-2) *Attribute Type Mult. Kind Note*

application software or basic software in AUTOSAR.

fileInfo Comment

activation Reason Representation Platform

4

**Table D.4: AbstractRequiredPortPrototype**

*Base ARElement*, *ARObject*, *[AtomicSwComponentType](#page-204-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-204-0"></span>**Table D.5: ApplicationSwComponentType**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior [SwcInternalBehavior](#page-245-0) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

**Table D.6: AtomicSwComponentType**

205 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-237-0)*, *[SwComponentType](#page-244-0) Subclasses* [ApplicationSwComponentType,](#page-204-2) [ComplexDeviceDriverSwComponentType,](#page-217-1) [EcuAbstractionSwComponent](#page-221-2)

[Type,](#page-221-2) NvBlockSwComponentType, [SensorActuatorSwComponentType,](#page-243-2) ServiceProxySwComponent

**Tags:**

ComponentType.

**Stereotypes:** atpSplitable

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:** atp.Splitkey=symbolProps.shortName

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Type*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-237-0)*, *[Sw](#page-244-0)*

RPortComSpec \* aggr Required communication attributes, one for each

interface element.

**Stereotypes:** atpSplitable

<span id="page-204-2"></span>**Tags:** atp.Splitkey=requiredComSpec

*Class AbstractRequiredPortPrototype* (abstract)

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-244-0)*

*Class AtomicSwComponentType* (abstract)

*Attribute Type Mult. Kind Note* – – – – –

distributed across multiple ECUs.

<span id="page-204-1"></span>Type, ServiceSwComponentType

*Attribute Type Mult. Kind Note*

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:** atp.recommendedPackage=SwComponentTypes

requiredCom Spec

Platform

**Stereotypes:** atpAbstract; atpDerived

the terminal of the navigation path.

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

*Class AtpInstanceRef* (abstract)

InstanceRef

*Attribute Type Mult. Kind Note*

xml.xsd.customType=BOOLEAN xml.xsd.pattern=0|1|true|false

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[AbstractEvent](#page-203-1)*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0) Subclasses* BswInterruptEvent, BswOperationInvokedEvent, *BswScheduleEvent*

xml.xsd.type=string

*Base ARObject*

atpContext Element (ordered)

*Primitive* **Boolean**

<span id="page-205-1"></span>"false" **Tags:**

*Class BswEvent* (abstract)

*Aggregated by* [BswInternalBehavior.](#page-207-0)[event](#page-208-0)

*Package* M2::AUTOSARTemplates::GenericStructure::AbstractStructure

a leaf (which is an instance of the target).

*Note* An M0 instance of a classifier may be represented as a tree rooted at that instance, where under each node come the sub-trees representing the instances which act as features under that node.

*Subclasses* AnyInstanceRef, ApplicationCompositeElementInPortInterfaceInstanceRef, [ComponentInComposition](#page-218-0)

atpBase AtpClassifier 1 ref This is the base from which the navigaion path starts.

atpTarget AtpFeature 1 ref This is the target of the instance ref. In other words it is

**Table D.7: AtpInstanceRef**

*Note* A Boolean value denotes a logical condition that is either 'true' or 'false'. It can be one of "0", "1", "true",

**Table D.8: Boolean**

*Note* Base class of various kinds of events which are used to trigger a BswModuleEntity of this BSW module or

5

206 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

intended as an input to configure the required API of the BSW Scheduler.

<span id="page-205-2"></span>cluster. The event is local to the BSW module or cluster. The short name of the meta-class instance is

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

AtpPrototype \* ref This is one particular step in the navigation path.

<span id="page-205-0"></span>An instance ref specifies a navigation path from any M0 tree-instance of the base (which is a classifier) to

[InstanceRef,](#page-218-0) ComponentInSystemInstanceRef, *DataPrototypeInPortInterfaceInstanceRef*, Data PrototypeInSystemInstanceRef, InnerDataPrototypeGroupInCompositionInstanceRef, InnerPortGroupIn CompositionInstanceRef, InnerRunnableEntityGroupInCompositionInstanceRef, InstanceEventIn CompositionInstanceRef, ModeDeclarationGroupPrototypeInSystemInstanceRef, *ModeGroupInAtomic SwcInstanceRef*, ModeInBswModuleDescriptionInstanceRef, [ModeInSwcInstanceRef,](#page-37-3) Operation ArgumentInComponentInstanceRef, *OperationInAtomicSwcInstanceRef*, OperationInSystemInstance Ref, PModeInSystemInstanceRef, ParameterDataPrototypeInSystemInstanceRef, ParameterInAtomicS WCTypeInstanceRef, PortGroupInSystemInstanceRef, *PortInCompositionTypeInstanceRef*, RModeIn AtomicSwcInstanceRef, RteEventInCompositionInstanceRef, RteEventInEcuInstanceRef, RteEventIn SystemInstanceRef, RunnableEntityInCompositionInstanceRef, SwcServiceDependencyInSystem InstanceRef, *TriggerInAtomicSwcInstanceRef*, TriggerInSystemInstanceRef, VariableAccessInEcu InstanceRef, VariableDataPrototypeInCompositionInstanceRef, VariableDataPrototypeInSystemInstance Ref, VariableInAtomicSWCTypeInstanceRef, *VariableInAtomicSwcInstanceRef*, VariableInComponent

Platform

\* ref The existence of this reference indicates that the usage of

DistinguishedPartitions.

**Stereotypes:** atpSplitable

DescriptionInstanceRef

the event is limited to the context of the referred Bsw

**Tags:** atp.Splitkey=disabledInMode.contextMode DeclarationGroup, disabledInMode.targetMode **InstanceRef implemented by:** ModeInBswModule

implementation is based. The numbering contains three levels (major, minor, revision) which are defined by

This relation is made as an association because

configuration values for this BswImplementation. If the BswImplementation represents a cluster of several modules, more than one EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at most one such element can be referred.

configuration values for this module or module cluster.

• since ARElement cannot be splitted, but we want supply the implementation later, the Bsw Implementation is not aggregated in BswBehavior

• it follows the pattern of the SWCT

\* ref Reference to the set of preconfigured (i.e. fixed)

**Tags:** xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

4

<span id="page-206-0"></span>**Table D.9: BswEvent**

*Note* Contains the implementation specific information in addition to the generic specification (BswModule

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-228-0)*, *Implementation*, *MultilanguageReferrable*,

Description and BswBehavior). It is possible to have several different BswImplementations referring to

RevisionLabelString 0..1 attr Version of the AUTOSAR Release on which this

5

207 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

AUTOSAR.

disabledInMode [ModeDeclaration](#page-232-1) \* iref The modes, in which this event is disabled.

startsOnEvent [BswModuleEntity](#page-214-0) 0..1 ref The entity which is started by the event.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation

**Tags:** atp.recommendedPackage=BswImplementations

behavior [BswInternalBehavior](#page-207-0) 0..1 ref The behavior of this implementation.

*Class BswEvent* (abstract)

*Class* **BswImplementation**

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

EcucModule ConfigurationValues

EcucModule ConfigurationValues

arRelease Version

preconfigured Configuration

recommended Configuration

the same BswBehavior.

*PackageableElement*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

BswDistinguished Partition

context Limitation Platform

on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a vendor specific name. This parameter is used to specify the vendor specific name. In total, the implementation specific API name is generated as follows: <Module Name>\_<vendorId>\_ <vendorApiInfix>\_<API name from

E.g. assuming that the vendorId of the implementer is 123 and the implementer chose a vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS

This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for modules with

• the vendor specific EcucModuleDef used in this Bsw Implementation if it represents a single module • several EcucModuleDefs used in this Bsw

Implementation if it represents a cluster of modules

• one or no EcucModuleDefs used in this Bsw Implementation if it represents a library **Tags:** xml.roleWrapperElement=true

be available for each instance of the Basic Software Module. The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the Basic Software Module's

implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

will translate to Can\_123\_v11r456\_Write.

4

vendorApiInfix Identifier 0..1 attr In driver modules which can be instantiated several times

<span id="page-207-0"></span>**Table D.10: BswImplementation**

*Note* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-228-0)*, *[InternalBehavior](#page-230-0)*, *Multilanguage*

Scheduler. It is possible to have several different BswInternalBehaviors referring to the same BswModule

[VariableDataPrototype](#page-255-0) \* aggr Defines an AUTOSAR typed memory-block that needs to

objects.

**Tags:**

5

208 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

EcucModuleDef \* ref Reference to

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Aggregated by AtpClassifier*.atpFeature, [BswModuleDescription](#page-211-0)[.internalBehavior](#page-212-0)

SWS>.

upper multiplicity =1.

See also SWS\_BSW\_00102.

*Class* **BswImplementation**

*Class* **BswInternalBehavior**

Description.

*Referrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

vendorSpecific ModuleDef

<span id="page-207-1"></span>arTypedPer Instance Memory

Platform

selects the options of the Schedule Manager API

atp.Splitkey=bswPerInstanceMemoryPolicy, bswPer InstanceMemoryPolicy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

the options of the Schedule Manager API generation.

atp.Splitkey=clientPolicy, clientPolicy.variationPoint.short

atp.Splitkey=entity.shortName, entity.variationPoint.short

atp.Splitkey=event.shortName, event.variationPoint.short

The policy selects the options of the Schedule Manager

**Tags:** atp.Splitkey=includedModeDeclarationGroupSet

\* aggr Policy for a arTypedPerInstanceMemory The policy

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Policy for an ExclusiveArea in this BswInternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=includedDataTypeSet

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

module for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

enclosing BswModuleEntity can be executed. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=distinguishedPartition.shortName, distinguishedPartition.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Indicates an abstract partition context in which the

xml.sequenceOffset=60

xml.sequenceOffset=5

xml.sequenceOffset=10

API generation.

generation.

**Tags:**

**Tags:**

Label

**Tags:**

**Tags:**

Label

**Tags:**

Label

**Tags:**

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a basic software

5

209 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

4

clientPolicy BswClientPolicy \* aggr Policy for a requiredClientServerEntry. The policy selects

<span id="page-208-1"></span>entity [BswModuleEntity](#page-214-0) \* aggr A code entity for which the behavior is described

<span id="page-208-0"></span>event [BswEvent](#page-205-2) \* aggr An event required by this module behavior.

*Class* **BswInternalBehavior**

BswPerInstance MemoryPolicy

BswDistinguished Partition

BswExclusiveArea

IncludedMode DeclarationGroupSet

Policy

bswPerInstance MemoryPolicy

distinguished Partition

exclusiveArea Policy

includedData TypeSet

includedMode Declaration GroupSet

Platform

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Policy for an internalTriggeringPoint in this BswInternal

**Stereotypes:** atpSplitable; atpVariation

\* aggr Implementation policy for the reception of mode switches. **Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

software emulation of calibration data.

to support implementation variants. **Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=45

\* aggr Describes a read only memory object containing

atp.Splitkey=modeSenderPolicy, modeSender

Behavior. The policy selects the options of the Schedule

atp.Splitkey=parameterPolicy, parameterPolicy.variation

In contrast to constantMemory, this object is not allocated locally by the module's code, but by the BSW Scheduler and it is accessed from the BSW module via the BSW Scheduler API. The main use case is the support of

The aggregation is subject to variability with the purpose

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

characteristic value(s) needed by this BswInternal Behavior. The role name perInstanceParameter is chosen in analogy to the similar role in the context of SwcInternal

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=25

xml.sequenceOffset=20

Manager API generation.

atp.Splitkey=internalTriggeringPoint.shortName, internal

Behavior.. The policy selects the options of the Schedule

atp.Splitkey=internalTriggeringPointPolicy, internal TriggeringPointPolicy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=modeReceiverPolicy, modeReceiver

4

\* aggr An internal triggering point.

xml.sequenceOffset=2

Manager API generation.

**Tags:**

**Tags:**

**Tags:**

BswModeSenderPolicy \* aggr Implementation policy for providing a mode group.

parameterPolicy BswParameterPolicy \* aggr Policy for a perInstanceParameter in this BswInternal

**Tags:**

**Tags:**

Behavior.

**Tags:**

5

210 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Point.shortLabel

*Class* **BswInternalBehavior**

Point

BswInternalTriggering

BswInternalTriggering

BswModeReceiver

ParameterData Prototype

Policy

PointPolicy

internal TriggeringPoint

internal TriggeringPoint Policy

modeReceiver Policy

modeSender Policy

perInstance Parameter

Platform

\* aggr Data reception policy for inter-partition and/or inter-core

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Optional definition of one or more prefixes to be used for

**Stereotypes:** atpSplitable; atpVariation

NamePrefix.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of the Schedule Manager API generation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies a trigger to be directly implemented via OS

**Stereotypes:** atpSplitable; atpVariation

Implementation.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=40

xml.sequenceOffset=15

**Stereotypes:** atpSplitable

atp.Splitkey=serviceDependency.ident.shortName, serviceDependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=triggerDirectImplementation, triggerDirect

**Tags:** atp.Splitkey=variationPointProxy.shortName

\* aggr Policy for a releasedTrigger. The policy selects the

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=receptionPolicy, receptionPolicy.variation

options of the Schedule Manager API generation.

atp.Splitkey=releasedTriggerPolicy, releasedTrigger

atp.Splitkey=schedulerNamePrefix.shortName, scheduler

atp.Splitkey=sendPolicy, sendPolicy.variationPoint.short

The aggregation is subject to variability with the purpose to support the conditional existence of ServiceNeeds. The aggregation is splitable in order to support that ServiceNeeds might be provided in later development

communication.

Point.shortLabel

the BswScheduler.

xml.sequenceOffset=50

xml.sequenceOffset=55

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Label

steps.

**Tags:**

calls.

**Tags:**

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

**Table D.11: BswInternalBehavior**

211 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

particular item.

sendPolicy BswDataSendPolicy \* aggr Policy for a providedData. The policy selects the options

4

*Class* **BswInternalBehavior** receptionPolicy BswDataReception Policy

Policy

Prefix

BswService Dependency

BswTriggerDirect Implementation

BswReleasedTrigger

BswSchedulerName

releasedTrigger Policy

schedulerName

Prefix

service Dependency

triggerDirect Implementation

variationPoint Proxy

Platform

*Class* **BswInterruptEntity**

interrupt Category

bswModule Dependency

bswModule Documentation

implemented Entry

*Aggregated by* [BswInternalBehavior.](#page-207-0)[entity](#page-208-1)

*Class* **BswModuleDescription**

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* BSW module entity, which is designed to be triggered by an interrupt.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

*Aggregated by* [ARPackage](#page-202-2)[.element,](#page-202-3) *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> SwComponent Documentation

**Tags:** atp.recommendedPackage=BswModuleDescriptions

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[BswModuleEntity](#page-214-0)*, *[ExecutableEntity](#page-221-1)*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

interruptSource String 0..1 attr Allows a textual documentation of the intended interrupt

<span id="page-211-0"></span>**Table D.12: BswInterruptEntity**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it describes a BSW module, the short name of this element equals the name of the BSW module.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-237-0)*

BswModuleDependency \* aggr Describes the dependency to another BSW module.

**Tags:**

**Tags:**

**Tags:**

[BswModuleEntry](#page-215-0) \* ref Specifies an entry provided by this module which can be

**Tags:**

5

212 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

expectedEntry [BswModuleEntry](#page-215-0) \* ref Indicates an entry which is required by this module.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Documentation.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Entry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

providedEntry / expectedCallback. **Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=20

xml.sequenceOffset=6

0..1 aggr This adds a documentation to the BSW module.

atp.Splitkey=bswModuleDependency.shortName, bsw ModuleDependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=bswModuleDocumentation, bswModule

Replacement of outgoingCallback / requiredEntry.

atp.Splitkey=expectedEntry.bswModuleEntry, expected

called by other modules. This includes "main" functions, interrupt routines, and callbacks. Replacement of

atp.Splitkey=implementedEntry.bswModuleEntry, implementedEntry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

source.

<span id="page-211-1"></span>BswInterruptCategory 0..1 attr Category of the interrupt

Platform

ModuleDescription can be distributed over several physical files. Therefore the aggregation is <<atp

AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally chosen.

which can be called from another partition or core.This entry is declared locally to this context and will be connected to the requiredClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=providedClientServerEntry.shortName, providedClientServerEntry.variationPoint.shortLabel

order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData of another or the same module via the configuration of the BSW Scheduler.

atp.Splitkey=providedData.shortName, provided

module or cluster. It can be connected to the required ModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via ports by an associated ServiceSwComponentType, EcuAbstraction SwComponentType or ComplexDeviceDriverSw

atp.Splitkey=providedModeGroup.shortName, provided

atp.Splitkey=internalBehavior.shortName

\* aggr Specifies that this module provides a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr A set of modes which is owned and provided by this

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=55

ComponentType.

xml.sequenceOffset=25

**Tags:**

5

213 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

xml.sequenceOffset=45

4

<span id="page-212-0"></span>internalBehavior [BswInternalBehavior](#page-207-0) \* aggr The various BswInternalBehaviors associated with a Bsw

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by the

<span id="page-212-2"></span>providedData [VariableDataPrototype](#page-255-0) \* aggr Specifies a data prototype provided by this module in

Splitable>>.

Scheduler.

**Tags:**

**Tags:**

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=65

**Tags:** xml.sequenceOffset=5

*Class* **BswModuleDescription**

Entry

BswModuleClientServer

[ModeDeclarationGroup](#page-232-0)

[Prototype](#page-232-0)

providedClient ServerEntry

<span id="page-212-1"></span>providedMode Group

Platform

connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated ServiceSwComponentType, Ecu AbstractionSwComponentType or ComplexDeviceDriver

SwComponentType.

**Tags:**

Scheduler.

**Tags:**

**Tags:**

<span id="page-213-3"></span>requiredData [VariableDataPrototype](#page-255-0) \* aggr Specifies a data prototype required by this module in oder

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module requires a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module or cluster depends on a certain

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=40

atp.Splitkey=requiredTrigger.shortName, required

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=60

xml.sequenceOffset=30

BswScheduler.

BswScheduler.

**Tags:**

**Tags:**

<span id="page-213-2"></span>requiredTrigger [Trigger](#page-254-2) \* aggr Specifies that this module or cluster reacts upon an

**Table D.13: BswModuleDescription**

214 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

atp.Splitkey=requiredData.shortName, required

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

atp.Splitkey=requiredModeGroup.shortName, required

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=35

xml.sequenceOffset=50

atp.Splitkey=releasedTrigger.shortName, released

which can be implemented on another partition or core.This entry is declared locally to this context and will be connected to the providedClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=requiredClientServerEntry.shortName, requiredClientServerEntry.variationPoint.shortLabel

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

4

<span id="page-213-1"></span>releasedTrigger [Trigger](#page-254-2) \* aggr A Trigger released by this module or cluster. It can be

*Class* **BswModuleDescription**

Entry

BswModuleClientServer

[ModeDeclarationGroup](#page-232-0)

[Prototype](#page-232-0)

requiredClient ServerEntry

<span id="page-213-0"></span>requiredMode Group

Platform

\* ref A mode group which is accessed via API call by this

required by this module or cluster. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref Activation point used by the module entity to activate one

**Stereotypes:** atpSplitable; atpVariation

activationPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=dataSendPoint.shortName, dataSend

It shall be a BswTrigger released (i.e. owned) by this

atp.Splitkey=issuedTrigger.trigger, issuedTrigger.variation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:**

**Tags:**

doesn't.

**Tags:**

**Tags:**

**Tags:**

[BswModuleEntry](#page-215-0) 0..1 ref The entry which is implemented by this module entity.

**Tags:**

module or cluster.

Point.shortLabel

issuedTrigger [Trigger](#page-254-2) \* ref A trigger issued by this entity via BSW Scheduler API call.

5

215 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

BswVariableAccess \* aggr The data is received via the BSW Scheduler.

Point.shortLabel

Point.shortLabel

or more internal triggers.

entity. It shall be a ModeDeclarationGroupPrototype

atp.Splitkey=accessedModeGroup.modeDeclaration GroupPrototype, accessedModeGroup.variation

atp.Splitkey=activationPoint.bswInternalTriggeringPoint,

The variability of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which

atp.Splitkey=callPoint.shortName, callPoint.variation

atp.Splitkey=dataReceivePoint.shortName, dataReceive

*Class BswModuleEntity* (abstract)

<span id="page-214-0"></span>AUTOSAR.

*Aggregated by* [BswInternalBehavior.](#page-207-0)[entity](#page-208-1)

[Prototype](#page-232-0)

activationPoint BswInternalTriggering Point

accessedMode Group

dataReceive Point

implemented Entry

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Subclasses* BswCalledEntity, [BswInterruptEntity,](#page-211-1) BswSchedulableEntity

*Attribute Type Mult. Kind Note*

[ModeDeclarationGroup](#page-232-0)

*Base ARObject*, *[ExecutableEntity](#page-221-1)*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Note* Specifies the smallest code fragment which can be described for a BSW module or cluster within

callPoint BswModuleCallPoint \* aggr A call point used in the code of this entity.

dataSendPoint BswVariableAccess \* aggr The data is sent via the BSW Scheduler.

Platform

a ModeDeclarationGroupPrototype provided by this

atp.Splitkey=managedModeGroup.modeDeclaration GroupPrototype, managedModeGroup.variation

ModuleScheduler in the context of this BswModuleEntity, for example entry point prototypes, macros for dealing

The prefix supersedes default rules for the prefix of those

\* ref A mode group which is managed by this entity. It shall be

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

with exclusive areas, header file names. Details are defined in the SWS RTE.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

vh.latestBindingTime=blueprintDerivationTime

If the attribute is missing the entry is considered as

of entries into this module) or guaranteed (in case of entries called from this module) for this service.

prototypes. If set to "RTE", the RTE generates the function prototypes in the Module Interlink Header File.

0..1 ref A prefix to be used in generated names for the Bsw

module or cluster.

Point.shortLabel

**Tags:**

names.

The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules for "infixes" apply, see description of class

SwServiceArg \* aggr An argument belonging to this BswModuleEntry.

**Tags:**

concrete.

BswExecutionContext 0..1 attr Specifies the execution context which is required (in case

NameToken 0..1 attr This attribute is used to control the generation of function

Point.shortLabel

xml.sequenceOffset=45

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=30

<span id="page-215-0"></span>**Table D.14: BswModuleEntity**

*Note* This class represents a single API entry (C-function prototype) into the BSW module or cluster.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-228-0)*, *Multilanguage*

bswEntryKind BswEntryKindEnum 0..1 attr This describes whether the entry is concrete or abstract.

5

216 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

callType BswCallType 0..1 attr The type of call associated with this service.

4

*Class BswModuleEntity* (abstract)

[Prototype](#page-232-0)

Prefix

*Class* **BswModuleEntry**

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

[ModeDeclarationGroup](#page-232-0)

BswSchedulerName

BswImplementation.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.recommendedPackage=BswModuleEntrys

*Referrable*, *PackageableElement*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

managedMode Group

schedulerName

Prefix

argument (ordered)

execution Context

function Prototype Emitter

Platform

• true: Enables the service to be invoked again, before

• false: It is prohibited to invoke the service again before

• true: This calls a synchronous service, i.e. the service

• false: The service (on semantical level) may not be

be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one instance).

non-standardized interfaces, it can optionally be used for

call, inline function or macro. This has to be specified on interface level because it determines the signature of the

the service has finished.

**Tags:** xml.sequenceOffset=15

is completed when the call returns.

complete when the call returns. **Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=35

this event is triggered.

proprietary identification. **Tags:** xml.sequenceOffset=5

call.

<span id="page-216-0"></span>**Table D.15: BswModuleEntry**

*Base ARObject*, *[AbstractEvent](#page-203-1)*, *[BswEvent](#page-205-2)*, *BswScheduleEvent*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*,

period TimeValue 0..1 attr Requirement for the time period (in seconds) by which

**Table D.16: BswTimingEvent**

217 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Interfaces of AUTOSAR basic software. For

0..1 attr Denotes the implementation policy as a standard function

is has finished.

4

isReentrant [Boolean](#page-205-1) 0..1 attr Reentrancy from the viewpoint of function callers:

isSynchronous [Boolean](#page-205-1) 0..1 attr Synchronicity from the viewpoint of function callers:

returnType SwServiceArg 0..1 aggr The return type belonging to this bswModuleEntry.

serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

role Identifier 0..1 attr Specifies the role of the entry in the given context. It shall

*Class* **BswModuleEntry**

swServiceImpl Policy

SwServiceImplPolicy

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* A recurring BswEvent driven by a time period.

*Attribute Type Mult. Kind Note*

*[Referrable](#page-237-0) Aggregated by* [BswInternalBehavior.](#page-207-0)[event](#page-208-0)

Enum

*Class* **BswTimingEvent**

Platform

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

diagnostic routines to support the case where input and output arguments are allocated in a shared buffer and might unintentionally overwrite input arguments by tentative write operations to output arguments.

This situation can happen during sliced execution or while output parameters are arrays (call by reference). The value true means that the ClientServerOperation is aware of the usage of a shared buffer and takes precautions to avoid unintentional overwrite of input arguments. If the attribute does not exist or is set to false the Client ServerOperation does not have to consider the usage of a

vh.latestBindingTime=blueprintDerivationTime

*Class* **ClientServerOperation**

argument (ordered)

<span id="page-217-0"></span>*[Referrable](#page-237-0)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

*Class* **ComplexDeviceDriverSwComponentType**

*[ComponentType](#page-244-0)*

*Attribute Type Mult. Kind Note*

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

hardware Element

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*,

*Aggregated by* ApplicationInterface.command, *AtpClassifier*.atpFeature, ClientServerInterface.operation, Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, ServiceInterface.method

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

diagArgIntegrity [Boolean](#page-205-1) 0..1 attr This attribute shall only be used in the implementation of

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

**Table D.17: ClientServerOperation**

*Note* The ComplexDeviceDriverSwComponentType is a special AtomicSwComponentType that has direct

*Base ARElement*, *ARObject*, *[AtomicSwComponentType](#page-204-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

**Table D.18: ComplexDeviceDriverSwComponentType**

218 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

ComplexDeviceDriverSwComponentType introduces the possibility to link from the software representation to its hardware description provided by the ECU Resource Template.

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

**Tags:**

Point.shortLabel

shared buffer.

<span id="page-217-1"></span>operation.

access to hardware on an ECU and which is therefore linked to a specific ECU or specific hardware. The

*Type*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-237-0)*, *[Sw](#page-244-0)*

HwDescriptionEntity \* ref Reference from the ComplexDeviceDriverSwComponent

Type to the description of the used HwElements.

Platform

*Class* **ComponentInCompositionInstanceRef**

*Base ARObject*, *[AtpInstanceRef](#page-205-0)*

base [CompositionSw](#page-218-1)

context Component (ordered)

target Component [component](#page-50-3)

[ComponentType](#page-218-1)

[SwComponent](#page-244-1) [Prototype](#page-244-1)

[SwComponent](#page-244-1) [Prototype](#page-244-1)

*Class* **CompositionSwComponentType**

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

<span id="page-218-2"></span>[Prototype](#page-244-1)

component [SwComponent](#page-244-1)

CompositionSwComponentType.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Attribute Type Mult. Kind Note*

hierarchical structures of software-components can be created. **Tags:** atp.recommendedPackage=SwComponentTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition::InstanceRefs

*Note* The ComponentInCompositionInstanceRef points to a concrete SwComponentPrototype within a

*Aggregated by* DiagnosticJ1939SwMapping.swComponentPrototype, [EOCEventRef.](#page-119-0)[component,](#page-120-5) [EOCExecutableEntity](#page-119-1)

**Table D.19: ComponentInCompositionInstanceRef**

*Note* A CompositionSwComponentType aggregates [SwComponentPrototype](#page-244-1)s (that in turn are typed by

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-237-0)*, *[SwComponentType](#page-244-0)*

[Ref](#page-119-1)[.component,](#page-119-8) [ExecutionTimeConstraint.](#page-129-0)[component,](#page-129-3) *[TDEventSwc](#page-59-2)*[.component,](#page-59-5) *[TDEventVfb](#page-50-1)*[.](#page-50-3)

<span id="page-218-0"></span>0..1 ref **Stereotypes:** atpDerived

<span id="page-218-1"></span>0..1 ref **Tags:** xml.sequenceOffset=30

SwComponentTypes) as well as SwConnectors for primarily connecting [SwComponentPrototype](#page-244-1)s among each others and towards the surface of the CompositionSwComponentType. By this means, a

**Tags:** xml.sequenceOffset=10

\* aggr The instantiated components that are part of this composition. The aggregation of

resolved post-build, the deselected

extract during the ECU integration.

supplier for filling the internal structure. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

not scheduled by the RTE.

**Tags:**

5

219 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Point.shortLabel

[SwComponentPrototype](#page-244-1) is subject to variability with the purpose to support the conditional existence of a [SwComponentPrototype](#page-244-1). Please be aware: if the conditional existence of [SwComponentPrototype](#page-244-1)s is

[SwComponentPrototype](#page-244-1)s are still contained in the ECUs build but the instances are inactive in that they are

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

The use case for having 0 components owned by the [CompositionSwComponentType](#page-218-1) could be to deliver an empty [CompositionSwComponentType](#page-218-1) to e.g. a

atp.Splitkey=component.shortName, component.variation

\* ref The context for the scope of this timing event. **Tags:** xml.sequenceOffset=20

Platform

connection among [PortPrototype](#page-235-0)s. They can have

[CompositionSwComponentType](#page-218-1). Details are refined

atp.Splitkey=connector.shortName, connector.variation

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of [CompositionSwComponentType](#page-218-1)s. In this case it would be reasonable to be able to also provide the intended mapping to the ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementors mainly because

The aggregation of SwConnectors is subject to variability with the purpose to support variant data flow. The aggregation is marked as atpSplitable in order to

allow the extension of the ECU extract with AssemblySwConnectors between [ApplicationSwComponentType](#page-204-2)s and ServiceSwComponentTypes during the ECU

**Stereotypes:** atpSplitable; atpVariation

\* ref Reference to the ConstantSpecificationMapping to be applied for initValues of PPortComSpecs and

**Tags:** atp.Splitkey=constantValueMapping

for the used ApplicationDataTypes in

the RTE generator is not concerned about the [CompositionSwComponentType](#page-218-1)s.

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner [PortPrototype](#page-235-0) matches then the mapping to ImplementationDataTypes is not

RTE Events, in particular for instance specific scheduling.

atp.Splitkey=instantiationRTEEventProps.shortLabel, instantiationRTEEventProps.variationPoint.shortLabel

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

many roles in the context of a

by subclasses.

integration.

Point.shortLabel

RPortComSpec.

PortInterfaces.

impacting compatibility. **Stereotypes:** atpSplitable

**Tags:**

5

220 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**Tags:** atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

DataTypeMappingSet \* ref Reference to the DataTypeMappingSet to be applied

**Tags:**

4

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

*Class* **CompositionSwComponentType**

ConstantSpecification MappingSet

InstantiationRTEEvent

Props

constantValue Mapping

dataType Mapping

instantiation RTEEventProps Platform

PhysicalDimensionMappingSet that is applicable in

4

<span id="page-220-0"></span>**Table D.20: CompositionSwComponentType**

*Note* This meta class provides the ability to define a CP Software Cluster. Each CP Software Cluster can be

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *Packageable*

integrated and build individually. It defines the sub-set of hierarchical tree(s) of Software Components belonging to this CP Software Cluster. Resources required or provided by this CP Software Cluster are

PositiveInteger 0..1 attr This attribute represents the value of the id of the

Assignments

**Tags:**

Cluster.

**Tags:**

**Table D.21: CpSoftwareCluster**

221 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

0..1 ref This reference identifies the

the context of the enclosing

[CompositionSwComponentType](#page-218-1). The PhysicalDimensionMappings contained in the PhysicalDimensionMappingSet shall be taken into account for the assessment of the compatibility of PhysicalDimensions in the context of creation of a PortInterfaceMapping in the scope of the

[CompositionSwComponentType](#page-218-1).

corresponding CP software cluster.

**Stereotypes:** atpSplitable; atpVariation

Assignment.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* ref Software Components in the context of a CompositionSw

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=swComponentAssignment, swComponent

ComponentType belonging to this CP Software Cluster. This reference can be used to describe the belonging SWCs when the CP Software Cluster is described out of the context of a System, e.g. reusable CP Software

atp.Splitkey=swComposition.compositionSwComponent Type, swComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

\* aggr This is the collection of SwComponentPrototype

*Class* **CompositionSwComponentType**

*Class* **CpSoftwareCluster**

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

swComposition [CompositionSw](#page-218-1)

softwareCluster

swComponent Assignment

Id

PhysicalDimension MappingSet

*Package* M2::AUTOSARTemplates::SystemTemplate::SoftwareCluster

**Tags:** atp.recommendedPackage=CpSoftwareClusters

given in the according mappings.

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-237-0)*

SwComponent PrototypeAssignment

[ComponentType](#page-218-1)

physical Dimension Mapping

Platform

*Class* **EcuAbstractionSwComponentType**

*[ComponentType](#page-244-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-237-0)*

ConfigurationValues

*Class ExecutableEntity* (abstract)

*Note* Abstraction of executable code.

*Subclasses [BswModuleEntity](#page-214-0)*, [RunnableEntity](#page-239-0)

ExecutableEntity ActivationReason

*Note* This represents the anchor point of the ECU configuration description. **Tags:** atp.recommendedPackage=EcucValueCollections

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

*Class* **EcucValueCollection**

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

ecucValue EcucModule

hardware Element

activation Reason

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

description provided by the ECU Resource Template. **Tags:** atp.recommendedPackage=SwComponentTypes

*Note* The ECUAbstraction is a special AtomicSwComponentType that resides between a software-component

*Base ARElement*, *ARObject*, *[AtomicSwComponentType](#page-204-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-221-0"></span>**Table D.22: EcuAbstractionSwComponentType**

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-221-2"></span>that wants to access ECU periphery and the Microcontroller Abstraction. The EcuAbstractionSw ComponentType introduces the possibility to link from the software representation to its hardware

*Type*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-237-0)*, *[Sw](#page-244-0)*

HwDescriptionEntity \* ref Reference from the EcuAbstractionComponentType to the

**Tags:**

ecuExtract [System](#page-248-0) 0..1 ref Represents the extract of the System Configuration that is

<span id="page-221-1"></span>**Table D.23: EcucValueCollection**

5

222 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

description of the used HwElements.

\* ref References to the configuration of individual software modules that are present on this ECU. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpSplitable; atpVariation

> ecucValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr If the ExecutableEntity provides at least one activation

executable entity execution.

disabled for this ExecutableEntity.

Reason element the RTE resp. BSW Scheduler shall provide means to read the activation vector of this

If no activationReason element is provided the feature of being able to determine the activating RTEEvent is

Configuration Description.

relevant for the ECU configured with that ECU

atp.Splitkey=ecucValue.ecucModuleConfigurationValues,

Platform

referenced exclusive area through explicit API calls.

starts of an ExecutableEntity are guaranteed to be

documentation of the enumeration type ReentrancyLevel

Please note that nonReentrant interfaces can have also reentrant or multicoreReentrant implementations, and reentrant interfaces can also have multicoreReentrant

atp.Splitkey=canEnter.exclusiveArea, canEnter.variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref This represents the set of ExclusiveAreaNestingOrders recognized by this ExecutableEntity.

4

canEnter ExclusiveArea \* ref This means that the executable entity can enter/leave the

reentrancyLevel ReentrancyLevelEnum 0..1 attr The reentrancy level of this ExecutableEntity. See the

runsInside ExclusiveArea \* ref The executable entity runs completely inside the

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this code entity. Via an

**Table D.24: ExecutableEntity**

<span id="page-222-0"></span>**Table D.25: Float**

*Note* This class represents the syntax of the formula language. The class is modeled as an abstract class in

*Subclasses* CompuGenericMath, EcucConditionFormula, EcucParameterDerivationFormula, *FMFormulaByFeatures*

5

223 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

order to be specialized into particular use cases. For each use case the referable objects might be

*AndAttributes*, *SwSystemconstDependentFormula*, [TDEventOccurrenceExpressionFormula,](#page-83-2) [Timing](#page-34-1)

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Note* An instance of Float is an element from the set of real numbers.

*Package* M2::AUTOSARTemplates::GenericStructure::FormulaLanguage

xml.xsd.customType=FLOAT xml.xsd.type=double

*Class* <<atpMixedString>> *FormulaExpression* (abstract)

specified in the specialization.

[ConditionFormula](#page-34-1)

**Tags:**

TimeValue 0..1 attr Specifies the time in seconds by which two consecutive

separated.

Enum for details.

implementations.

**Tags:**

itself.

referenced exclusive area.

Inside.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=runsInside.exclusiveArea, runs

association to the same SwAddrMethod, it can be specified that several code entities (even of different modules or components) shall be located in the same memory without already specifying the memory section

Point.shortLabel

*Class ExecutableEntity* (abstract)

Order

ExclusiveAreaNesting

exclusiveArea NestingOrder

minimumStart Interval

*Primitive* **Float**

*Base ARObject*

<span id="page-222-1"></span>**Tags:**

Platform

Should not be confused with a static byte length reserved for each frame by some platforms (e.g. FlexRay). The frameLength of zero bytes is allowed. Please consider also TPS\_SYST\_02255.

atpVariation: The content of a frame can be variable.

atp.Splitkey=pduToFrameMapping.shortName, pduTo

different channels. If a frame has no frame triggering, it won't be sent at all. A frame triggering has assigned

exactly one frame, which it triggers.

**Stereotypes:** atpSplitable; atpVariation

FrameMapping.variationPoint.shortLabel vh.latestBindingTime=postBuild

4

atpReference [Referrable](#page-237-0) \* ref The referable object shall yield a numerical / boolean

value.

[Referrable](#page-237-0) \* ref The referable object shall yield a string value.

**Table D.26: FormulaExpression**

*Note* Data frame which is sent over a communication medium. This element describes the pure Layout of a

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *Packageable*

frameLength Integer 0..1 attr The used length (in bytes) of the referencing frame.

PduToFrameMapping \* aggr A frames layout as a sequence of Pdus.

<span id="page-223-2"></span>**Table D.27: Frame**

*Note* The FrameTriggering describes the instance of a frame sent on a channel and defines the manner of

*Subclasses* CanFrameTriggering, EthernetFrameTriggering, FlexrayFrameTriggering, LinFrameTriggering

<span id="page-223-1"></span>frame [Frame](#page-223-0) 0..1 ref One frame can be triggered several times, e.g. on

5

224 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

triggering (timing information) and identification of a frame on the channel, on which it is sent.

For the same frame, if FrameTriggerings exist on more than one channel of the same cluster the fan-out/

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

**Tags:**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

*Class* <<atpMixedString>> *FormulaExpression* (abstract) *Attribute Type Mult. Kind Note*

<span id="page-223-0"></span>frame sent on a channel.

*Subclasses AbstractEthernetFrame*, CanFrame, FlexrayFrame, *LinFrame*

*Attribute Type Mult. Kind Note*

in is handled by the Bus interface. *Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-237-0)*

atpString Reference

pduToFrame Mapping

*Class Frame* (abstract)

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

*Class FrameTriggering* (abstract)

*Aggregated by [PhysicalChannel](#page-234-0)*[.frameTriggering](#page-235-3)

Platform

References for both the sender and the receiver side shall be included when the system is completely defined.

Triggerings that are implemented by the FrameTriggering. The reference is optional since no PduTriggering can be

which sends and/or receives the frame.

defined for NmPdus and XCP Pdus. **Stereotypes:** atpSplitable; atpVariation

Triggering.variationPoint.shortLabel vh.latestBindingTime=postBuild

sync messages are transmitted.

management.

Point.shortLabel

another.

**Tags:**

**Tags:**

5

225 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

the network messages sent on behalf of global time

GlobalTimeDomain to actively update the global time information as it is routed from one GlobalTimeDomain to

atp.Splitkey=gateway.shortName, gateway.variation

atp.Splitkey=globalTimeDomainProperty, globalTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

DomainProperty.variationPoint.shortLabel

vh.latestBindingTime=postBuild

0..1 aggr Defintion of attributes for rate and offset correction.

0..1 aggr Additional properties of the GlobalTimeDomain.

vh.latestBindingTime=postBuild

atp.Splitkey=pduTriggering.pduTriggering, pdu

4

framePort FramePort \* ref References to the FramePort on every ECU of the system

<span id="page-224-0"></span>**Table D.28: FrameTriggering**

*Base ARElement*, *ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*,

debounceTime TimeValue 0..1 attr Defines the minimum amount of time between two time

domainId PositiveInteger 0..1 attr This represents the ID of the GlobalTimeDomain used in

gateway GlobalTimeGateway \* aggr A GlobalTimeGateway may exist in the context of a

*PackageableElement*, *[Referrable](#page-237-0)*, *UploadableDesignElement*, *UploadablePackageElement*

**Tags:**

pduTriggering [PduTriggering](#page-233-2) \* ref This reference provides the relationship to the Pdu

*Class FrameTriggering* (abstract)

*Class* **GlobalTimeDomain**

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

globalTime CorrectionProps

globalTime Domain Property

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the ability to define a global time domain.

*Attribute Type Mult. Kind Note*

GlobalTimeCorrection

AbstractGlobalTime DomainProps

Props

**Tags:** atp.recommendedPackage=GlobalTimeDomains

Platform

Domain. A GlobalTimeDomain may have no GlobalTime Domain.master, e.g. when it gets its time from a GPS

atp.Splitkey=globalTimeMaster.shortName, globalTime

Domains where one global time domain can declare one or more other global time domains as its subDomains.

atp.Splitkey=globalTimeSubDomain.globalTimeDomain, globalTimeSubDomain.variationPoint.shortLabel

domain is based on. The reference source is the offset time domain. The reference target is the synchronized

time information from a GlobalTimeMaster to a the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

0..1 aggr Defines the numerical identification of a GlobalTime sub

Master.variationPoint.shortLabel vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

associated GlobalTimeSlaves.

directly to sub domains.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

Triggering.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=pduTriggering.pduTriggering, pdu

TimeDomain. A GlobalTimeDomain may have no Global TimeDomain.slaves, e.g. when it propagates its time

atp.Splitkey=slave.shortName, slave.variationPoint.short

the time synchronization gets lost in the scope of the time

4

GlobalTimeMaster 0..1 aggr This represents the single master of a GlobalTime

receiver.

**Tags:**

[GlobalTimeDomain](#page-224-0) \* ref By this means it is possible to create a hierarchy of sub

**Tags:**

domain.

**Tags:**

**Tags:**

Label

TimeValue 0..1 attr This attribute describes the timeout for the situation that

domain.

**Table D.29: GlobalTimeDomain**

*Note* The IPdu (Interaction Layer Protocol Data Unit) element is used to sum up all Pdus that are routed by the

*PackageableElement*, *Pdu*, *[Referrable](#page-237-0)*, *UploadableDesignElement*, *UploadablePackageElement*

*Base ARElement*, *ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*,

*Subclasses* ContainerIPdu, DcmIPdu, GeneralPurposeIPdu, ISignalIPdu, J1939DcmIPdu, MultiplexedIPdu, NPdu,

5

226 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

pduTriggering [PduTriggering](#page-233-2) 0..1 ref This PduTriggering will be taken to transmit the global

slave GlobalTimeSlave \* aggr This represents the collections of slaves of the Global

[GlobalTimeDomain](#page-224-0) 0..1 ref Reference to a synchronized time domain this offset time

time domain.

*Class* **GlobalTimeDomain**

NetworkSegment Identification

globalTime Master

globalTimeSub Domain

network SegmentId

offsetTime Domain

syncLoss Timeout

*Class IPdu* (abstract)

<span id="page-225-0"></span>PduR.

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

SecuredIPdu, UserDefinedIPdu

Platform

represents the transformer chain that is used to transform

the data that shall be placed inside this ISignal. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dataTransformation.dataTransformation, dataTransformation.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

specifies how it is represented on the network. This representation follows a particular policy. Note that this causes some redundancy which is intended and can be used to support flexible development methodology as well

If the policy "networkRepresentationFromComSpec" is chosen the network representation from the ComSpec that is aggregated by the PortPrototype shall be used. If the "override" policy is chosen the requirements specified in the PortInterface and in the ComSpec are not fulfilled by the networkRepresentationProps. In case the System Description doesn't use a complete Software Component Description (VFB View) the "legacy" policy can be

as subsequent integrity checks.

4

**Table D.30: IPdu**

*Note* Signal of the Interaction Layer. The RTE supports a "signal fan-out" where the same System Signal is

*Base ARElement*, *ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*,

dataTypePolicy DataTypePolicyEnum 0..1 attr With the aggregation of SwDataDefProps an ISignal

*PackageableElement*, *[Referrable](#page-237-0)*, *UploadableDesignElement*, *UploadablePackageElement*

DataTransformation 0..1 ref Optional reference to a DataTransformation which

**Tags:**

chosen.

5

227 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-226-0"></span>sent in different SignalIPdus to multiple receivers.

**Tags:** atp.recommendedPackage=ISignals

*Attribute Type Mult. Kind Note*

configured Com Stack (see ECUC Parameter Mapping).

ContainedIPduProps 0..1 aggr Defines whether this IPdu may be collected inside a

To support the RTE "signal fan-out" each SignalIPdu contains ISignals. If the same System Signal is to be mapped into several SignalIPdus there is one ISignal needed for each ISignalToIPduMapping. ISignals describe the Interface between the Precompile configured RTE and the potentially Postbuild

In case of the SystemSignalGroup an ISignal shall be created for each SystemSignal contained in the

ContainerIPdu.

*Class IPdu* (abstract)

*Class* **ISignal**

containedIPdu Props

data

Transformation

*Attribute Type Mult. Kind Note*

SystemSignalGroup.

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

Platform

System Description doesn't use a complete Software Component Description (VFB View). This supports the

This value can be used to configure the Signal's "Init

If a full DataMapping exist for the SystemSignal this information may be available from a configured Sender ComSpec and ReceiverComSpec. In this case the initvalues in SenderComSpec and/or ReceiverComSpec override this optional value specification. Further restrictions apply from the RTE specification.

results in a UINT8\_N / UINT8\_DYN ComSignalType in the

from the mapped VariableDataPrototype according to the mapping of primitive DataTypes to BaseTypes as used in the RTE. Indicates maximum size for dynamic length

usage of SwDataDefProps for this purpose is restricted to the attributes compuMethod and baseType. The optional baseType attributes "memAllignment" and "byteOrder"

The attribute "dataTypePolicy" in the SystemTemplate element defines whether this network representation shall be ignored and the information shall be taken over from

the network representation of the ComSpec. If "override" is chosen by the system integrator the network representation can violate against the requirements defined in the PortInterface and in the

network representation of the ComSpec.

Value" and the Data Semantics. **Stereotypes:** atpSplitable

transmitted in the ISignal.

ValueSpecification 0..1 aggr Defines and enables the ComTimeoutSubstituition for this ISignal.

In case that the System Description doesn't use a complete Software Component Description (VFB View) this element is used to configure "ComSignalDataInvalid

**Tags:** atp.Splitkey=networkRepresentationProps

inclusion of legacy system signals.

4

Value".

in different files.

signals.

SwDataDefProps 0..1 aggr Specification of the actual network representation. The

shall not be used.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=iSignalProps

COM configuration or a primitive type.

The ISignal length of zero bits is allowed.

initValue ValueSpecification 0..1 aggr Optional definition of a ISignal's initValue in case the

iSignalProps ISignalProps 0..1 aggr Additional optional ISignal properties that may be stored

iSignalType ISignalTypeEnum 0..1 attr This attribute defines whether this iSignal is an array that

length UnlimitedInteger 0..1 attr Size of the signal in bits. The size needs to be derived

systemSignal SystemSignal 0..1 ref Reference to the System Signal that is supposed to be

5

228 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Class* **ISignal**

network Representation Props

timeout Substitution Value

Platform

transformers. The ISignal specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignals are described in the TransformationTechnology class.

**Tags:** atp.Splitkey=transformationISignalProps

on the PhysicalChannel. This reference forms an XOR relationship with the ISignalTriggering-ISignalGroup

transported on the PhysicalChannel. This reference forms an XOR relationship with the ISignal

system which sends and/or receives the ISignal. References for both the sender and the receiver side shall be included when the system is completely defined.

\* aggr A transformer chain consists of an ordered list of

**Stereotypes:** atpSplitable

4

<span id="page-228-2"></span>**Table D.31: ISignal**

<span id="page-228-1"></span>iSignal [ISignal](#page-226-0) 0..1 ref This reference shall be used if an ISignal is transported

iSignalGroup ISignalGroup 0..1 ref This reference shall be used if an ISignalGroup is

iSignalPort ISignalPort \* ref References to the ISignalPort on every ECU of the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

<span id="page-228-0"></span>**Table D.32: ISignalTriggering**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

229 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

reference.

Triggering-ISignal reference.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Note* A ISignalTriggering allows an assignment of ISignals to physical channels.

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

*Class* **ISignal**

TransformationISignal

Props

*Class* **ISignalTriggering**

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Aggregated by [PhysicalChannel](#page-234-0)*[.iSignalTriggering](#page-235-1)

transformation ISignalProps

Platform

4

*Subclasses* [ARPackage,](#page-202-2) *AbstractDoIpLogicAddressProps*, *[AbstractEvent](#page-203-1)*, *AbstractImplementationDataTypeElement*,

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, AppOsTask ProxyToEcuTaskProxyMapping, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartition Mapping, AppliedStandard, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, [AutosarOperationArgumentInstance,](#page-84-0) [AutosarVariableInstance,](#page-84-1) *BinaryManifest AddressableObject*, BinaryManifestItemDefinition, *BinaryManifestResource*, BinaryManifestResource Definition, BlockState, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, Build ActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContentConditional, ClientIdDefinition, [ClientServerOperation,](#page-217-0) Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, *CouplingElementAbstractDetails*, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, *CpSoftwareClusterResource*, CpSoftwareClusterResourceToApplication PartitionMapping, CpSoftwareClusterToApplicationPartitionMapping, CpSoftwareClusterToEcuInstance Mapping, CpSoftwareClusterToResourceMapping, *CryptoServiceMapping*, DataPrototypeGroup, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnected Indicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibit Source, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, Dlt LogChannel, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, ECUMapping, *[EOC](#page-118-1)*

*[ExecutableEntityRefAbstract](#page-118-1)*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, Ecuc DestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, EndToEnd Protection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *[ExecutableEntity](#page-221-1)*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *[FrameTriggering](#page-223-2)*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttribute Def, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBusPart*, IPSec Rule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, [ISignalTriggering,](#page-228-2) *IdentCaption*, ImpositionTime, InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, Lin ScheduleTable, LinTpNode, Linker, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, [ModeDeclaration,](#page-232-1) ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *Nm Cluster*, NmEcu, *NmNode*, NvBlockDescriptor, *PackageableElement*, ParameterAccess, PduActivation RoutingGroup, PduToFrameMapping, [PduTriggering,](#page-233-2) PerInstanceMemory, *[PhysicalChannel](#page-234-0)*, Port ElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, [ResourceConsumption,](#page-237-3) [RootSwCompositionPrototype,](#page-239-1) RptComponent, RptContainer, RptExecutable Entity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RteEventIn CompositionSeparation, RteEventInCompositionToOsTaskProxyMapping, RteEventInSystemSeparation, RteEventInSystemToOsTaskProxyMapping, RunnableEntityGroup, *SdgAttribute*, SdgClass, Secure CommunicationAuthenticationProps, SecureCommunicationFreshnessProps, SecurityEventContext Props, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslationElementProps, SignalServiceTranslation

EventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElement*

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

5

230 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

Proxy, ViewMap, VlanConfig, WaitPoint *Attribute Type Mult. Kind Note*

*Reference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, SwService Arg, SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImpl Mapping, SwitchAsynchronousTrafficShaperGroupEntry, SwitchFlowMeteringEntry, SwitchStreamFilter ActionDestPortModification, SwitchStreamFilterEntry, SwitchStreamFilterRule, SwitchStreamGateEntry, SwitchStreamIdentification, SystemMapping, SystemSignalGroupToCommunicationResourceMapping, SystemSignalToCommunicationResourceMapping, [TDCpSoftwareClusterMapping,](#page-156-0) [TDCpSoftware](#page-157-1) [ClusterResourceMapping,](#page-157-1) TcpOptionFilterList, *[TimingClock](#page-251-1)*, [TimingClockSyncAccuracy,](#page-251-2) [Timing](#page-34-0) [Condition,](#page-34-0) *[TimingConstraint](#page-252-1)*, *[TimingDescription](#page-252-2)*, [TimingExtensionResource,](#page-34-2) [TimingModeInstance,](#page-36-0) Tls CryptoCipherSuite, TlsCryptoCipherSuiteProps, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, [Trigger,](#page-254-2) [VariableAccess,](#page-255-1) VariationPoint

*Class Identifiable* (abstract)

Platform

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

0..1 aggr This represents a general but brief (one paragraph)

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-230-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-230-0"></span>**Table D.33: Identifiable**

*Note* Common base class (abstract) for the internal behavior of both software components and basic software

5

231 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*,

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class InternalBehavior* (abstract)

*[Referrable](#page-237-0)*

*Aggregated by AtpClassifier*.atpFeature

modules/clusters.

*Subclasses* [BswInternalBehavior,](#page-207-0) [SwcInternalBehavior](#page-245-0)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

Platform

characteristic value(s) implemented by this Internal

The shortName of ParameterDataPrototype has to be equal to the "C' identifier of the described constant. The characteristic value(s) might be shared between Sw ComponentPrototypes of the same SwComponentType. The aggregation of constantMemory is subject to variability with the purpose to support variability in the software component or module implementations. Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=constantMemory.shortName, constant

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable

particular InternalBehavior **Stereotypes:** atpSplitable

BswModuleEntities.

**Tags:**

**Tags:**

5

232 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

\* ref Reference to the ConstantSpecificationMapping to be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=dataTypeMapping

**Stereotypes:** atpSplitable; atpVariation

\* aggr This represents the set of ExclusiveAreaNestingOrder owned by the InternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Area.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

The exclusiveArea is local to the component resp. module. The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or

atp.Splitkey=exclusiveArea.shortName, exclusive

atp.Splitkey=exclusiveAreaNestingOrder.shortName, exclusiveAreaNestingOrder.variationPoint.shortLabel

**Tags:** atp.Splitkey=constantValueMapping

\* aggr Describes a read only memory object containing

4

Behavior.

**Tags:**

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

exclusiveArea ExclusiveArea \* aggr This specifies an ExclusiveArea for this InternalBehavior.

*Class InternalBehavior* (abstract)

ParameterData Prototype

ConstantSpecification MappingSet

ExclusiveAreaNesting

Order

constant Memory

constantValue Mapping

dataType Mapping

exclusiveArea NestingOrder

Platform

representing measurerment variables implemented by this software component. The term "static" is used in the meaning of "non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if supportsMultipleInstantiation is FALSE. The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described variable. The aggregation of staticMemory is subject to variability with the purpose to support variability in the software

Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

generating the source code representation of this Mode

atp.Splitkey=staticMemory.shortName, static

component's implementations.

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:**

Declaration.

[ModeGroup,](#page-213-0) FirewallStateSwitchInterface.firewallStateMachine, FunctionGroupSet.functionGroup, Mode SwitchInterface.modeGroup, Process.processStateMachine, StateManagementStateNotification.state

run-time.

0..1 attr This allows for specifying whether or not the enclosing

Group) supported by a component

**Stereotypes:** isOfType

ModeDeclarationGroupPrototype can be measured at

<span id="page-232-1"></span>**Table D.34: InternalBehavior**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*,

<span id="page-232-0"></span>**Table D.35: ModeDeclaration**

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

*Note* The ModeDeclarationGroupPrototype specifies a set of Modes (ModeDeclarationGroup) which is

*Aggregated by AtpClassifier*.atpFeature, [BswModuleDescription](#page-211-0)[.providedModeGroup,](#page-212-1) [BswModuleDescription](#page-211-0)[.required](#page-213-0)

type ModeDeclarationGroup 0..1 tref The "collection of ModeDeclarations" ( = ModeDeclaration

**Table D.36: ModeDeclarationGroupPrototype**

233 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

4

<span id="page-232-2"></span>staticMemory [VariableDataPrototype](#page-255-0) \* aggr Describes a read and writeable static memory object

*Class InternalBehavior* (abstract)

*Class* **ModeDeclaration**

*[Referrable](#page-237-0)*

*Class* **ModeDeclarationGroupPrototype**

Machine

Enum

swCalibration Access

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by AtpClassifier*.atpFeature, ModeDeclarationGroup.modeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

provided or required in the given context.

*Attribute Type Mult. Kind Note*

SwCalibrationAccess

*Attribute Type Mult. Kind Note*

Platform

*Primitive* **Numerical**

**Tags:**

*Class* **PPortPrototype**

*Class* **PduTriggering**

*Aggregated by [PhysicalChannel](#page-234-0)*[.pduTriggering](#page-235-2)

provided Interface xml.xsd.type=string

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

<span id="page-233-3"></span>Hexadecimal, Float. See the xsd pattern for details.

expressed in decimal or float notation.

xml.xsd.customType=NUMERICAL-VALUE

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-235-0)*, *[Referrable](#page-237-0)*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

whether a fan-out is handled by the Pdu router or the Bus Interface.

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-244-0)*[.port](#page-244-2) *Attribute Type Mult. Kind Note*

only allowed for subclasses of IPdu.

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

*Note* This primitive specifies a numerical value. It can be denoted in different formats such as Decimal, Octal,

<span id="page-233-0"></span>**Table D.37: Numerical**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-228-0)*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-233-2"></span>**Table D.38: PPortPrototype**

*Note* The PduTriggering describes on which channel the IPdu is transmitted. The Pdu routing by the PduR is

<span id="page-233-1"></span>iPdu Pdu 0..1 ref Reference to the Pdu for which the PduTriggering is

iPduPort IPduPort \* ref References to the IPduPort on every ECU of the system

5

234 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Depending on its relation to entities such channels and clusters it can be unambiguously deduced

If the fan-out is specified between different clusters it shall be handled by the Pdu Router. If the fan-out is specified between different channels of the same cluster it shall be handled by the Bus Interface.

Ports.

defined. One I-Pdu can be triggered on different channels (PduR fan-out). The Pdu routing by the PduR is only

Nevertheless is the reference to the Pdu element necessary since the PduTriggering element is also used to specify the sending and receiving connections to Ecu

References for both the sender and the receiver side shall be included when the system is completely defined.

which sends and/or receives the I-PDU.

allowed for subclasses of IPdu.

**Stereotypes:** isOfType

The value can be expressed in octal, hexadecimal, binary representation. Negative numbers can only be

Platform

Triggerings that are implemented by the PduTriggering. The reference is optional since no ISignalTriggering can

atp.Splitkey=iSignalTriggering.iSignalTriggering, iSignal

the usage (send, receive) of the also referenced Secured

Obviously, this reference is only applicable if the Pdutriggering also references a SecuredIPdu in the role i

call. Only if all defined TriggerIPduSendConditions evaluate to true (AND associated) the Com\_Trigger

be defined for DCM and Multiplexed Pdus. **Stereotypes:** atpSplitable; atpVariation

Triggering.variationPoint.shortLabel vh.latestBindingTime=postBuild

0..1 ref This reference identifies the crypto profile applicable to

\* aggr Defines the trigger for the Com\_TriggerIPDUSend API

\* ref Reference to the ECUInstance via a Communication Connector to which the channel is connected.

**Stereotypes:** atpSplitable; atpVariation

commConnector.variationPoint.shortLabel

vh.latestBindingTime=postBuild

atpVariation: Variable assignment of Physical Channels to different CommunicationConnectors is expressed with

atp.Splitkey=commConnector.communicationConnector,

IPDUSend API shall be called.

4

[ISignalTriggering](#page-228-2) \* ref This reference provides the relationship to the ISignal

**Tags:**

IPdu.

Pdu.

communicating ECUs. Each CommunicationCluster has at least one physical channel. Bus systems like CAN and LIN only have exactly one PhysicalChannel. A FlexRay cluster may have more than one

An ECU is part of a cluster if it contains at least one controller that is connected to at least one channel of

this variation.

**Tags:**

5

235 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-234-0"></span>**Table D.39: PduTriggering**

*Note* A physical channel is the transmission medium that is used to send and receive information between

*Subclasses AbstractCanPhysicalChannel*, EthernetPhysicalChannel, FlexrayPhysicalChannel, LinPhysicalChannel,

PhysicalChannels that may be used in parallel for redundant communication.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

UserDefinedPhysicalChannel

*Attribute Type Mult. Kind Note*

*Aggregated by CommunicationCluster*.physicalChannel

Communication Connector

*Class* **PduTriggering**

SecOcCryptoService

TriggerIPduSend Condition

Mapping

*Class PhysicalChannel* (abstract)

the cluster.#

iSignal Triggering

secOcCrypto Mapping

triggerIPduSend Condition

comm Connector Platform

Channels may have assigned an arbitrary number of

atpVariation: If signals/PDUs/frames are variable, the corresponding triggerings shall be variable, too. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=frameTriggering.shortName, frame

Channels may have assigned an arbitrary number of

atpVariation: If signals/PDUs/frames are variable, the corresponding triggerings shall be variable, too. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=iSignalTriggering.shortName, iSignal

channel and a channel with role managed channel.

Channels may have assigned an arbitrary number of

atpVariation: If signals/PDUs/frames are variable, the corresponding triggerings shall be variable, too. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=pduTriggering.shortName, pdu Triggering.variationPoint.shortLabel vh.latestBindingTime=postBuild

Triggering.variationPoint.shortLabel vh.latestBindingTime=postBuild

Triggering.variationPoint.shortLabel vh.latestBindingTime=postBuild

4

<span id="page-235-3"></span>frameTriggering [FrameTriggering](#page-223-2) \* aggr One frame triggering is defined for exactly one channel.

frame triggerings.

**Tags:**

[ISignalTriggering](#page-228-2) \* aggr One ISignalTriggering is defined for exactly one channel.

**Tags:**

<span id="page-235-2"></span>[PhysicalChannel](#page-234-0) \* ref Reference between a channel with role managing

**Tags:**

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 aggr Annotations on this delegated port.

pduTriggering [PduTriggering](#page-233-2) \* aggr One PduTriggering is defined for exactly one channel.

<span id="page-235-0"></span>**Table D.40: PhysicalChannel**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

ModePortAnnotation \* aggr Annotations on this mode port.

5

236 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

ISignaltriggerings.

I-Pdu triggerings.

*Class PhysicalChannel* (abstract)

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

Annotation

IoHwAbstractionServer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *[AbstractRequiredPortPrototype](#page-203-0)*

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-244-0)*[.port](#page-244-2) *Attribute Type Mult. Kind Note*

<span id="page-235-1"></span>iSignal Triggering

managed Physical Channel

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation Platform

4

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Port

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Collectable Element*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-237-0)*

interface PortInterface 1 ref This is the interface for which the blueprint is defined. It

<span id="page-236-0"></span>**Table D.42: PortPrototypeBlueprint**

*Base ARObject*, *[AbstractRequiredPortPrototype](#page-203-0)*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-228-0)*,

PortInterface 0..1 tref The interface that this port requires.

**Table D.43: RPortPrototype**

237 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**Tags:** atp.recommendedPackage=PortPrototypeBlueprints

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-235-0)*, *[Referrable](#page-237-0)*

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-244-0)*[.port](#page-244-2) *Attribute Type Mult. Kind Note*

<span id="page-236-1"></span>**Table D.41: PortPrototype**

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by referring to a particular

PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized Port

PPortComSpec \* aggr Provided communication attributes per interface element

interface element.

RPortComSpec \* aggr Required communication attributes, one for each

[Boolean](#page-205-1) 0..1 attr If set to true, this attribute indicates that the enclosing

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

\* aggr Annotations on this parameter port.

communication.

\* aggr Collection of annotations of this ports sender/receiver

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

(data element or operation).

may be a blueprint itself or a standardized PortInterface

RPortPrototype may be left unconnected and that this

aspect has explicitly been considered in the

software-component's design.

**Stereotypes:** isOfType

*Class PortPrototype* (abstract)

*Class* **PortPrototypeBlueprint**

ParameterPort Annotation

SenderReceiver Annotation

ProtoypeBlueprint

*Aggregated by* [ARPackage](#page-202-2)[.element,](#page-202-3) *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

Interfaces.

initValue PortPrototypeBlueprint InitValue

*Class* **RPortPrototype**

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

providedCom Spec

requiredCom Spec

mayBe Unconnected

required Interface Platform

**Tags:** atp.Splitkey=disabledMode.contextPort, disabled Mode.contextModeDeclarationGroupPrototype, disabled

**InstanceRef implemented by:** RModeInAtomicSwc

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Class RTEEvent* (abstract)

*Class Referrable* (abstract)

*Class* **ResourceConsumption**

*Base ARObject*

shortName Fragment

*Note* Abstract base class for all RTE-related events

*Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-245-0)[event](#page-245-2) *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Description of consumed resources by one implementation of a software.

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

<span id="page-237-2"></span>*Referrable*, *[Referrable](#page-237-0)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

*Base ARObject*, *[AbstractEvent](#page-203-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-228-0)*, *Multilanguage*

*Subclasses* AsynchronousServerCallReturnsEvent, BackgroundEvent, DataReceiveErrorEvent, DataReceivedEvent,

disabledMode [ModeDeclaration](#page-232-1) \* iref Reference to the Modes that disable the Event.

startOnEvent [RunnableEntity](#page-239-0) 0..1 ref The referenced RunnableEntity starts when the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-237-0"></span>**Table D.44: RTEEvent**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

DataSendCompletedEvent, DataWriteCompletedEvent, ExternalTriggerOccurredEvent, InitEvent, InternalTriggerOccurredEvent, ModeSwitchedAckEvent, OperationInvokedEvent, OsTaskExecutionEvent, SwcModeManagerErrorEvent, SwcModeSwitchEvent, [TimingEvent,](#page-253-2) TransformerHardErrorEvent

**Stereotypes:** atpSplitable

Mode.targetModeDeclaration

corresponding RTEEvent is raised.

InstanceRef

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-237-3"></span>**Table D.45: Referrable**

*Aggregated by* EcuResourceEstimation.bswResourceEstimation, EcuResourceEstimation.rteResourceEstimation,

5

238 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Implementation*.resourceConsumption, StateDependentStartupConfig.resourceConsumption

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-237-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

Platform

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

conditional existence of runnable entities. **Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

NamePrefix.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=memorySection.shortName, memory

atp.Splitkey=sectionNamePrefix.shortName, section

entity of this implementation. The aggregation of Stack Usage is subject to variability with the purpose to support

the conditional existence of runnable entities. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=stackUsage.shortName, stack

Usage.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=heapUsage.shortName, heap

Time.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Usage.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Section.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=accessCountSet, accessCountSet.variation

implementation. The aggregation of executionTime is subject to variability with the purpose to support the

atp.Splitkey=executionTime.shortName, execution

4

**Tags:**

**Tags:**

**Tags:**

**Tags:**

SectionNamePrefix \* aggr A prefix to be used for the memory section symbol in the code.

**Tags:**

**Tags:**

stackUsage StackUsage \* aggr Collection of the stack memory usage for each runnable

**Table D.46: ResourceConsumption**

239 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Point.shortLabel

implementation.

Implementation.

AccessCountSet \* aggr Set of access count values

<span id="page-238-0"></span>executionTime ExecutionTime \* aggr Collection of the execution time descriptions for this

heapUsage HeapUsage \* aggr Collection of the heap memory allocated by this

memorySection MemorySection \* aggr An abstract memory section required by this

*Class* **ResourceConsumption**

accessCount Set

sectionName Prefix

Platform

*Class* **RootSwCompositionPrototype**

<span id="page-239-1"></span>given System.

calibration ParameterValue

software Composition

argument (ordered)

Set

*Package* M2::AUTOSARTemplates::SystemTemplate

interconnected using SwConnectorPrototypes.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Aggregated by AtpClassifier*.atpFeature, [System.](#page-248-0)[rootSoftwareComposition](#page-250-3) *Attribute Type Mult. Kind Note*

CalibrationParameter

[CompositionSw](#page-218-1) [ComponentType](#page-218-1)

*Referrable*, *[Referrable](#page-237-0)*

RunnableEntity Argument

*Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-245-0)[runnable](#page-247-0) *Attribute Type Mult. Kind Note*

*Class* **RunnableEntity**

ValueSet

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

flatMap FlatMap 0..1 ref The FlatMap used in the scope of this RootSw

<span id="page-239-0"></span>**Table D.47: RootSwCompositionPrototype**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[ExecutableEntity](#page-221-1)*, *[Identifiable](#page-228-0)*, *Multilanguage*

5

240 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within a

According to the use case of the System, this may for example be a more or less complete VFB description, the software of a System Extract or the software of a flat ECU Extract with only atomic SWCs. Therefore the RootSwComposition will only occasionally contain all atomic software components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level

software composition will often contain empty compositions which represent subsystems.

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port Prototypes, PortInterfaces, VariableDataPrototypes, SwcInternalBehavior etc.), and their ports are

> \* ref Used CalibrationParameterValueSet for instance specific initialization of calibration parameters.

0..1 tref We assume that there is exactly one top-level composition

\* aggr This represents the formal definition of a an argument to

**Tags:** atp.Splitkey=calibrationParameterValueSet

that includes all Component instances of the system.

**Stereotypes:** atpSplitable

CompositionPrototype. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=flatMap

**Stereotypes:** isOfType

Platform

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

atp.Splitkey=asynchronousServerCallResultPoint.short Name, asynchronousServerCallResultPoint.variation

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataReadAccess.shortName, dataRead

PortPrototype. The result is passed back to the application by means of an argument in the function

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

atp.Splitkey=dataReceivePointByArgument.shortName, dataReceivePointByArgument.variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

implementation.

Point.shortLabel

form of concurrency.

**Tags:**

[Boolean](#page-205-1) 0..1 attr If the value of this attribute is set to "true" the enclosing

[VariableAccess](#page-255-1) \* aggr RunnableEntity has implicit read access to dataElement

**Tags:**

[VariableAccess](#page-255-1) \* aggr RunnableEntity has explicit read access to dataElement

signature.

**Tags:**

5

241 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

implementation.

PortPrototype.

4

*Class* **RunnableEntity**

AsynchronousServer CallResultPoint

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

<span id="page-240-0"></span>dataRead Access

<span id="page-240-1"></span>dataReceive PointBy Argument

Platform

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointBy Value is subject to variability with the purpose to support the conditional existence of sender receiver ports or the

atp.Splitkey=dataReceivePointByValue.shortName, data ReceivePointByValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

atp.Splitkey=dataSendPoint.shortName, dataSend

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataWriteAccess.shortName, dataWrite

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

atp.Splitkey=externalTriggeringPoint.ident.shortName, externalTriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalTriggeringPoint.shortName, internal

variability with the purpose to support the variant existence of internal triggering points in the

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

variant existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

<span id="page-241-0"></span>[VariableAccess](#page-255-1) \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

PortPrototype.

**Tags:**

**Tags:**

[VariableAccess](#page-255-1) \* aggr RunnableEntity has implicit write access to dataElement

**Tags:**

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

**Tags:**

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

**Tags:**

5

242 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

implementation.

PortPrototype.

<span id="page-241-1"></span>dataSendPoint [VariableAccess](#page-255-1) \* aggr RunnableEntity has explicit write access to dataElement

*Class* **RunnableEntity**

dataReceive PointByValue

<span id="page-241-2"></span>dataWrite Access

external TriggeringPoint

internal TriggeringPoint Platform

of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode access points in

atp.Splitkey=modeAccessPoint.ident.shortName, mode

of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode switch points in the

atp.Splitkey=modeSwitchPoint.shortName, modeSwitch

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

atp.Splitkey=parameterAccess.shortName, parameter

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=readLocalVariable.shortName, readLocal

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of server

atp.Splitkey=serverCallPoint.shortName, serverCall

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

Variable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

AccessPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

ModeAccessPoint \* aggr The runnable has a mode access point. The aggregation

**Tags:**

ModeSwitchPoint \* aggr The runnable has a mode switch point. The aggregation

**Tags:**

ParameterAccess \* aggr The presence of a ParameterAccess implies that a

Prototype.

**Tags:**

[VariableAccess](#page-255-1) \* aggr The presence of a readLocalVariable implies that a

**Tags:**

**Tags:**

5

243 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

implementation.

the implementation.

*Class* **RunnableEntity**

modeAccess Point

modeSwitch Point

parameter Access

<span id="page-242-0"></span>readLocal Variable

Platform

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

atp.Splitkey=writtenLocalVariable.shortName, written

associated with dataElements of the enclosing Sender

Type to the description of the actual hardware.

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

LocalVariable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

required during the RTE contract phase.

explicitInterRunnableVariable.

4

symbol CIdentifier 0..1 attr The symbol describing this RunnableEntity's entry point.

[VariableAccess](#page-255-1) \* aggr The presence of a writtenLocalVariable implies that a

**Tags:**

*DataInterface*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-237-0)*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

*Type*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-237-0)*, *[Sw](#page-244-0)*

<span id="page-243-2"></span>ReceiverInterface

<span id="page-243-0"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

**Table D.49: SenderReceiverInterface**

*Note* The SensorActuatorSwComponentType introduces the possibility to link from the software representation of a sensor/actuator to its hardware description provided by the ECU Resource Template.

*Base ARElement*, *ARObject*, *[AtomicSwComponentType](#page-204-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

sensorActuator HwDescriptionEntity 0..1 ref Reference from the Sensor Actuator Software Component

**Table D.50: SensorActuatorSwComponentType**

244 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-243-1"></span>**Table D.48: RunnableEntity**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-255-0) \* aggr The data elements of this SenderReceiverInterface.

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

*Class* **SenderReceiverInterface**

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

invalidation Policy

Set

metaDataItem

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

*Attribute Type Mult. Kind Note*

*Class* **SensorActuatorSwComponentType**

*[ComponentType](#page-244-0)*

*Attribute Type Mult. Kind Note*

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

**Tags:** atp.recommendedPackage=PortInterfaces

<span id="page-243-3"></span>writtenLocal Variable

Platform

**Stereotypes:** isOfType

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref Reference to constraints that are valid for this Sw

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=-10

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

relevant in the context of referencing SwComponentType.

Type can communicate.

PortPrototypes.

atp.Splitkey=consistencyNeeds.shortName, consistency

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

atp.Splitkey=portGroup.shortName, portGroup.variation

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

consistency Needs

swcMapping Constraint

swComponent Documentation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-218-1)[component](#page-218-2)

type [SwComponentType](#page-244-0) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

<span id="page-244-1"></span><span id="page-244-0"></span>**Table D.51: SwComponentPrototype**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-237-0) Subclasses [AtomicSwComponentType](#page-204-0)*, [CompositionSwComponentType,](#page-218-1) ParameterSwComponentType

<span id="page-244-2"></span>port [PortPrototype](#page-235-0) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

**Tags:**

Label

**Tags:**

**Tags:**

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

**Table D.52: SwComponentType**

245 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Point.shortLabel

ComponentType.

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

SwComponentMapping

Constraints

SwComponent Documentation Platform

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

atp.Splitkey=event.shortName, event.variationPoint.short

*Class* **SwSystemconstantValueSet**

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

*Class* **SwcInternalBehavior**

to.

*Referrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

sw

Value

Systemconstant

<span id="page-245-3"></span>arTypedPer Instance Memory

<span id="page-245-1"></span>*Element*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Note* This meta-class represents the ability to specify a set of system constant values. **Tags:** atp.recommendedPackage=SwSystemconstantValueSets

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

*Aggregated by [AtomicSwComponentType](#page-204-0)*[.internalBehavior,](#page-204-1) *AtpClassifier*.atpFeature

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *Packageable*

SwSystemconstValue \* aggr This is one particular value of a system constant.

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

[VariableDataPrototype](#page-255-0) \* aggr Defines an AUTOSAR typed memory-block that needs to

**Tags:**

InternalBehavior.

algorithms.

**Tags:**

Label

5

246 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-245-2"></span>event [RTEEvent](#page-237-2) \* aggr This is a RTEEvent specified for the particular Swc

access via permanent blocks.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

<span id="page-245-0"></span>**Table D.53: SwSystemconstantValueSet**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-228-0)*, *[InternalBehavior](#page-230-0)*, *Multilanguage*

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

Platform

When no SwcExclusiveAreaPolicy is specified for an

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

communication among runnables of the same component. The aggregation of explicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

DefProps.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

communication among runnables of the same component. The aggregation of implicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=explicitInterRunnableVariable.shortName, explicitInterRunnableVariable.variationPoint.shortLabel

atp.Splitkey=implicitInterRunnableVariable.shortName, implicitInterRunnableVariable.variationPoint.shortLabel

**Tags:** atp.Splitkey=includedModeDeclarationGroupSet

SwComponentType some data def properties of individual instantiations can be modified. The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of Port Prototypes and component local memories like "per InstanceParameter" or "arTypedPerInstanceMemory".

atp.Splitkey=instantiationDataDefProps, instantiationData

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

**Tags:**

[VariableDataPrototype](#page-255-0) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

[VariableDataPrototype](#page-255-0) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

**Tags:**

5

247 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

*Class* **SwcInternalBehavior**

Policy

SwcExclusiveArea

exclusiveArea Policy

<span id="page-246-0"></span>explicitInter Runnable Variable

<span id="page-246-1"></span>implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

instantiation DataDefProps IncludedMode DeclarationGroupSet

Props

InstantiationDataDef

Platform

software component. The aggregation of PerInstance Memory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=perInstanceMemory.shortName, perInstance

**Stereotypes:** atpSplitable; atpVariation

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of ports.

atp.Splitkey=portAPIOption, portAPIOption.variation

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

atp.Splitkey=runnable.shortName, runnable.variation

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

number of memory objects.

4

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

objects.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Point.shortLabel

InternalBehavior.

Point.shortLabel

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

<span id="page-247-0"></span>runnable [RunnableEntity](#page-239-0) \* aggr This is a RunnableEntity specified for the particular Swc

5

248 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Class* **SwcInternalBehavior**

ParameterData Prototype

perInstance Memory

perInstance Parameter

Platform

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is <<atp

atp.Splitkey=serviceDependency.shortName, service

between SwComponentPrototypes of the same Sw ComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

atp.Splitkey=sharedParameter.shortName, shared

**Tags:** atp.Splitkey=variationPointProxy.shortName

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

Dependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Defines parameter(s) or characteristic value(s) shared

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

Parameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

particular item.

ServiceNeeds.

Splitable>>.

**Tags:**

**Tags:**

[Boolean](#page-205-1) 0..1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX description specifying Communication and

*[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-237-0)*, *UploadableDesignElement*,

<span id="page-248-0"></span>**Table D.54: SwcInternalBehavior**

*Note* The top level element of the System Description. The System description defines five major elements: Topology, Software, Communication, Mapping and Mapping Constraints.

5

249 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*,

**Stereotypes:** atpSplitable

4

*Class* **SwcInternalBehavior**

SwcService Dependency

ParameterData Prototype

service Dependency

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

*Class* **System**

*Package* M2::AUTOSARTemplates::SystemTemplate

*UploadablePackageElement Aggregated by* [ARPackage](#page-202-2)[.element,](#page-202-3) *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=Systems

Topology.

Platform

client-server communication in the System.

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

Communication and Topology.

Elements can be optional.

be referenced from the System Element.

**Stereotypes:** atpSplitable; atpVariation

\* ref This reference identifies the InterpolationRoutineMapping

address space for the routing of messages. **Stereotypes:** atpSplitable; atpVariation

Element.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr Collection of J1939Clusters that share a common

vh.latestBindingTime=postBuild

signals, and mapping constraints).

is used for a network-only use-case. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

atp.Splitkey=fibexElement.fibexElement, fibex

Sets that are relevant in the context of the enclosing

atp.Splitkey=j1939SharedAddressCluster.shortName, j1939SharedAddressCluster.variationPoint.shortLabel

components to ECUs, mapping of data elements to

In order to support OEM / Tier 1 interaction and shared development for one common System this aggregation is atpSplitable and atpVariation. The content of System Mapping can be provided by several parties using different names for the SystemMapping.

This element is not required when the System description

atp.Splitkey=mapping.shortName, mapping.variation

partial networking request release information vector that

is defined in bytes as an index starting with 0.

4

RevisionLabelString 0..1 attr Version number of the Ecu Extract.

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

ClientIdDefinitionSet \* ref Set of Client Identifiers that are used for inter-ECU

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in ContainerIPdus.

**Tags:**

System.

**Tags:**

**Tags:**

PositiveInteger 0..1 attr Length of the partial networking request release

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

5

250 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Point.shortLabel

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of SW

*Class* **System**

clientId DefinitionSet

containerIPdu HeaderByte Order

ecuExtract Version

interpolation Routine MappingSet

j1939Shared AddressCluster

pncVector Length

InterpolationRoutine MappingSet

J1939SharedAddress

Cluster

Platform

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

defining the System. The System documentation can be

atp.Splitkey=systemDocumentation.shortName, system

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Documentation.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

Cluster.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

composed of several chapters.

xml.sequenceOffset=-10

atp.Splitkey=swCluster.cpSoftwareCluster, sw

4

swCluster [CpSoftwareCluster](#page-220-0) \* ref CP Software Clusters of this System

systemVersion RevisionLabelString 0..1 attr Version number of the System Description.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

**Table D.55: System**

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingDescription](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

<span id="page-250-2"></span>**Table D.56: TDEventBsw**

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingDescription](#page-252-2)*, *[TimingDescriptionEvent](#page-252-0)*

**Table D.57: TDEventSLLET**

251 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-250-1"></span>[BswModuleDescription](#page-211-0) 0..1 ref The scope of this timing event.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

**Tags:**

**Tags:**

Chapter \* aggr Possibility to provide additional documentation while

**Tags:**

*Class* **System**

[RootSwComposition](#page-239-1)

<span id="page-250-3"></span>[Prototype](#page-239-1)

*Class TDEventBsw* (abstract)

<span id="page-250-0"></span>Events::TDEventBsw

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

*Class TDEventSLLET* (abstract)

*Subclasses* [TDEventSLLETPort](#page-78-1)

Events::TDEventSLLET

**Tags:** atp.Status=draft

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

*Note* Used to describe SL-LET (System-Level) timing events.

*Attribute Type Mult. Kind Note* – – – – –

*Note* This is used to describe timing events related to BSW modules.

*Subclasses* [TDEventBswModeDeclaration,](#page-75-2) [TDEventBswModule](#page-74-1)

*Attribute Type Mult. Kind Note*

rootSoftware Composition

system Documentation

bswModule Description Platform

*Class* **TDLETZoneClock**

*Note* Describes a LET zone clock.

*Aggregated by [TimingExtension](#page-253-0)*[.timingClock](#page-253-3)

*Class TimingClock* (abstract)

*Subclasses* [TDLETZoneClock](#page-251-0)

<span id="page-251-7"></span>platformTime Base

*Note* Describes an abstract clock.

*Aggregated by [TimingExtension](#page-253-0)*[.timingClock](#page-253-3)

*Class* **TimingClockSyncAccuracy**

**Tags:** atp.Status=draft

*Aggregated by [TimingExtension](#page-253-0)*[.timingClockSyncAccuracy](#page-253-4)

*Attribute Type Mult. Kind Note*

**Tags:** atp.Status=draft

<span id="page-251-0"></span>**Tags:** atp.Status=draft

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingClock

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingClock

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingClock *Note* Describes the synchronization accuracy between exactly two TDClocks.

<span id="page-251-4"></span><span id="page-251-3"></span>lower [TimingClock](#page-251-1) 0..1 ref References a target clock upper [TimingClock](#page-251-1) 0..1 ref References a source clock

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingClock](#page-251-1)*

<span id="page-251-6"></span>accuracyExt MultidimensionalTime 0..1 aggr External synchronization accuracy within the LET Zone/

<span id="page-251-5"></span>accuracyInt MultidimensionalTime 0..1 aggr Internal synchronization accuracy within the LET Zone/

<span id="page-251-1"></span>**Table D.58: TDLETZoneClock**

[GlobalTimeDomain](#page-224-0) 0..1 ref Refers to a physical time base reference on the

<span id="page-251-2"></span>**Table D.59: TimingClock**

<span id="page-251-8"></span>accuracy MultidimensionalTime 0..1 aggr Synchronization accuracy, treated as zero if not given.

**Table D.60: TimingClockSyncAccuracy**

252 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**Tags:**

Zone Clock.

Zone Clock.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

respective platform level

**Tags:** atp.Status=draft

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

atp.Splitkey=platformTimeBase.globalTimeDomain, platformTimeBase.variationPoint.shortLabel

Platform

other words it specifies the condition the timing constraint

*Class TimingConstraint* (abstract)

[Constraint](#page-91-0)

*Class TimingDescription* (abstract)

*Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

*Class TimingDescriptionEvent* (abstract)

*[Swc](#page-59-2)*, *[TDEventVfb](#page-50-1) Aggregated by [TimingExtension](#page-253-0)*[.timingDescription](#page-254-1)

> <span id="page-252-4"></span><span id="page-252-3"></span>[TDEventOccurrence](#page-83-0) [Expression](#page-83-0)

occurrence Expression

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *Traceable*

*Aggregated by [TimingExtension](#page-253-0)*[.timingGuarantee,](#page-254-3) *[TimingExtension](#page-253-0)*[.timingRequirement](#page-254-4)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0)*, *[TimingDescription](#page-252-2)*

*Base ARObject*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *[Referrable](#page-237-0) Subclasses [TimingDescriptionEvent](#page-252-0)*, [TimingDescriptionEventChain](#page-39-1)

*Attribute Type Mult. Kind Note* – – – – –

different types of events are defined.

event types use the prefix TD.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* The abstract parent class of different timing constraints supported by the Timing extension.

*Subclasses* [AgeConstraint,](#page-114-0) *[EventTriggeringConstraint](#page-99-2)*, [ExecutionOrderConstraint,](#page-117-0) [ExecutionTimeConstraint,](#page-129-0) [Latency](#page-94-1)

timingCondition [TimingCondition](#page-34-0) 0..1 ref A timing condition the timing constraint depends on. In

<span id="page-252-2"></span>**Table D.61: TimingConstraint**

*Note* The abstract parent class of the model elements that are used to define the scope of a timing constraint.

<span id="page-252-0"></span>**Table D.62: TimingDescription**

*Note* A timing event is the abstract representation of a specific system behavior – that can be observed at

*Subclasses [TDEventBsw](#page-250-0)*, [TDEventBswInternalBehavior,](#page-72-0) *[TDEventCom](#page-64-1)*, [TDEventComplex,](#page-77-1) *[TDEventSLLET](#page-250-2)*, *[TDEvent](#page-59-2)*

clockReference [TimingClock](#page-251-1) 0..1 ref Optional reference to a clock that holds the time base for

**Table D.63: TimingDescriptionEvent**

253 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

runtime – in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on the system, and the level of abstraction

In order to avoid confusion with existing event descriptions in the AUTOSAR templates the timing specific

an TD event.

**Tags:** atp.Status=draft

0..1 aggr The occurrence expression for this event.

<span id="page-252-1"></span>A concrete timing constraint is used to bound the timing behavior of the model elements in its scope.

[TimingConstraint,](#page-94-1) [OffsetTimingConstraint,](#page-113-0) [SynchronizationPointConstraint,](#page-131-0) [SynchronizationTiming](#page-91-0)

holds.

Platform

the first activation of the RunnableEntity triggered by the mapped TimingEvent relative to the periodic activation of the time base of this TimingEvent. Unit: second.

attribute shall be greater than zero.

**Stereotypes:** atpSplitable; atpVariation

Clock.variationPoint.shortLabel

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

\* aggr A list of accuracies - which may be used to specify

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Condition.variationPoint.shortLabel vh.latestBindingTime=postBuild

ClockSyncAccuracy.variationPoint.shortLabel

atp.Splitkey=timingCondition.shortName, timing

atp.Splitkey=timingClock.shortName, timing

synchronizations from one model clock to another model

atp.Splitkey=timingClockSyncAccuracy.shortName, timing

<span id="page-253-2"></span>*Class* **TimingEvent**

*Class TimingExtension* (abstract)

*Aggregated by* [ARPackage](#page-202-2)[.element](#page-202-3)

timingClock SyncAccuracy *Element*, *[Referrable](#page-237-0)*

<span id="page-253-4"></span>[TimingClockSync](#page-251-2) [Accuracy](#page-251-2)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents *Note* This event is used to start RunnableEntities that shall be executed periodically.

*Referrable*, *[RTEEvent](#page-237-2)*, *[Referrable](#page-237-0) Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-245-0)[event](#page-245-2) *Attribute Type Mult. Kind Note*

*Base ARObject*, *[AbstractEvent](#page-203-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-228-0)*, *Multilanguage*

offset TimeValue 0..1 attr The value makes an assumption about the time offset of

<span id="page-253-0"></span>**Table D.64: TimingEvent**

Depending on the specific timing extension the timing descriptions and timing constraints, that can be

**Tags:**

clock.

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

period TimeValue 0..1 attr Period of timing event in seconds. The value of this

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*, *Packageable*

*Subclasses* [BswCompositionTiming,](#page-27-0) [BswModuleTiming,](#page-27-2) [EcuTiming,](#page-29-1) [SwcTiming,](#page-24-0) [SystemTiming,](#page-25-1) [VfbTiming](#page-23-0)

<span id="page-253-1"></span>timingCondition [TimingCondition](#page-34-0) \* aggr The timing condition specifies a specific condition.

5

254 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions *Note* The abstract parent class of the different template specific timing extensions.

used to specify the timing behavior, are restricted.

<span id="page-253-3"></span>timingClock [TimingClock](#page-251-1) \* aggr A list of abstract model Clocks.

Platform

In order to support different timing description variants within a timing specification, the aggregation is marked

atp.Splitkey=timingDescription.shortName, timing

specification in the role of a timing guarantee. In order to support different timing constraint variants within a timing specification, the aggregation is marked

atp.Splitkey=timingGuarantee.shortName, timing

specification in the role of a timing requirement. In order to support different timing constraint variants within a timing specification, the aggregation is marked

atp.Splitkey=timingRequirement.shortName, timing

**Tags:** atp.Splitkey=timingResource.shortName

referred from within a timing condition formula of a timing

with the stereotype "atpVariation". **Stereotypes:** atpSplitable; atpVariation

Description.variationPoint.shortLabel vh.latestBindingTime=postBuild

with the stereotype "atpVariation". **Stereotypes:** atpSplitable; atpVariation

Guarantee.variationPoint.shortLabel vh.latestBindingTime=postBuild

with the stereotype "atpVariation". **Stereotypes:** atpSplitable; atpVariation

Requirement.variationPoint.shortLabel vh.latestBindingTime=postBuild

0..1 aggr The timing resource contains all instance references

**Stereotypes:** atpSplitable

queued processing of Triggers.

(time or angle) driven external trigger.

4

<span id="page-254-1"></span>[TimingDescription](#page-252-2) \* aggr The timing descriptions that belong to a specific timing specification.

**Tags:**

<span id="page-254-3"></span>[TimingConstraint](#page-252-1) \* aggr The timing constraints that belong to a specific timing

**Tags:**

<span id="page-254-4"></span>[TimingConstraint](#page-252-1) \* aggr The timing constraints that belong to a specific timing

**Tags:**

view.

**Table D.65: TimingExtension**

*Note* A trigger which is provided (i.e. released) or required (i.e. used to activate something) in the given

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-228-0)*, *MultilanguageReferrable*,

*Aggregated by AtpClassifier*.atpFeature, [BswModuleDescription](#page-211-0)[.releasedTrigger,](#page-213-1) [BswModuleDescription.](#page-211-0)[required](#page-213-2)

swImplPolicy SwImplPolicyEnum 0..1 attr This attribute, when set to value queued, allows for a

triggerPeriod MultidimensionalTime 0..1 aggr Optional definition of a period in case of a periodically

**Table D.66: Trigger**

255 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::TriggerDeclaration

*Attribute Type Mult. Kind Note*

[Trigger,](#page-213-2) ServiceInterface.trigger, TriggerInterface.trigger

*Class TimingExtension* (abstract)

timing Description

timing Guarantee

timing Requirement

timingResource [TimingExtension](#page-34-2)

*Class* **Trigger**

<span id="page-254-0"></span>[Resource](#page-34-2)

<span id="page-254-2"></span>context.

*[Referrable](#page-237-0)*

Platform

*Class* **VariableAccess**

accessed Variable

<span id="page-255-1"></span>Prototype.

[LocalVariable](#page-243-3)

scope VariableAccessScope Enum

*Class* **VariableDataPrototype**

*Referrable*, *[Referrable](#page-237-0)*

[RunnableVariable](#page-246-1)

*Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *[Referrable](#page-237-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements *Note* The presence of a VariableAccess implies that a RunnableEntity needs access to a VariableData

The kind of access is specified by the role in which the class is used. *Base ARObject*, *AbstractAccessPoint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-228-0)*,

*Aggregated by AtpClassifier*.atpFeature, *ReceiverComSpec*.replaceWith, [RunnableEntity](#page-239-0)[.dataReadAccess,](#page-240-0) [Runnable](#page-239-0)

AutosarVariableRef 0..1 aggr This denotes the accessed variable.

<span id="page-255-0"></span>**Table D.67: VariableAccess**

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-228-0)*, *Multilanguage*

*Aggregated by* ApplicationInterface.indication, *AtpClassifier*.atpFeature, [BswInternalBehavior](#page-207-0)[.arTypedPerInstance](#page-207-1)

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table D.68: VariableDataPrototype**

256 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

gives the otherwise generic VariableDataPrototype a dedicated semantics.

the application software layer. VariableDataPrototype is used in various contexts and the specific context

[Memory,](#page-207-1) [BswModuleDescription](#page-211-0)[.providedData,](#page-212-2) [BswModuleDescription](#page-211-0)[.requiredData,](#page-213-3) BulkNvData Descriptor.bulkNvBlock, *[InternalBehavior](#page-230-0)*[.staticMemory,](#page-232-2) NvBlockDescriptor.ramBlock, NvDataInterface. nvData, [SenderReceiverInterface](#page-243-1)[.dataElement,](#page-243-0) ServiceInterface.event, [SwcInternalBehavior](#page-245-0)[.arTypedPer](#page-245-3) [InstanceMemory,](#page-245-3) [SwcInternalBehavior.](#page-245-0)[explicitInterRunnableVariable,](#page-246-0) [SwcInternalBehavior.](#page-245-0)[implicitInter](#page-246-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

[Entity.](#page-239-0)[dataReceivePointByArgument,](#page-240-1) [RunnableEntity.](#page-239-0)[dataReceivePointByValue,](#page-241-0) [RunnableEntity.](#page-239-0)[data](#page-241-1) [SendPoint,](#page-241-1) [RunnableEntity.](#page-239-0)[dataWriteAccess,](#page-241-2) [RunnableEntity.](#page-239-0)[readLocalVariable,](#page-242-0) [RunnableEntity](#page-239-0)[.written](#page-243-3)

0..1 attr This attribute allows for constraining the scope of the

cross the boundary of a single partition.

corresponding communication. For example, it possible to express whether the communication is intended to cross the boundary of an ECU or whether it is intended not to

Platform

tdCpSoftwareClusterResourceToTdMapping.short Name, tdCpSoftwareClusterResourceToTd Mapping.variationPoint.shortLabel

tdCpSoftwareClusterToTdMapping.shortName, tdCp SoftwareClusterToTdMapping.variationPoint.short

Base.variationPoint.shortLabel

SyncAccuracy.variationPoint.shortLabel

Condition.variationPoint.shortLabel

Description.variationPoint.shortLabel

Guarantee.variationPoint.shortLabel

Requirement.variationPoint.shortLabel

Argument.variationPoint.shortLabel

<span id="page-256-0"></span>**E Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[6\]](#page-12-5).

[TdMapping](#page-155-2)

[Mapping](#page-156-1)

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in the following table consists of the identification of the specific model

For more information about the concept of splitable model elements and how these

[TimingClock](#page-251-1)[.platformTimeBase](#page-251-7) platformTimeBase.globalTimeDomain, platformTime

[TimingExtension](#page-253-0)[.timingClockSyncAccuracy](#page-253-4) timingClockSyncAccuracy.shortName, timingClock

[TimingExtension](#page-253-0)[.timingClock](#page-253-3) timingClock.shortName, timingClock.variation

[TimingExtension](#page-253-0)[.timingCondition](#page-253-1) timingCondition.shortName, timing

[TimingExtension](#page-253-0)[.timingDescription](#page-254-1) timingDescription.shortName, timing

[TimingExtension](#page-253-0)[.timingGuarantee](#page-254-3) timingGuarantee.shortName, timing

[TimingExtension](#page-253-0)[.timingRequirement](#page-254-4) timingRequirement.shortName, timing

[TimingExtensionResource.](#page-34-2)[timingMode](#page-35-0) timingMode.shortName, timingMode.variation

[TimingExtensionResource.](#page-34-2)[timingVariable](#page-35-1) timingVariable.shortName, timingVariable.variation

**Table E.1: Usage of splitable elements**

257 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[TimingExtension](#page-253-0)[.timingResource](#page-254-0) timingResource.shortName [TimingExtensionResource.](#page-34-2)[timingArgument](#page-34-4) timingArgument.shortName, timing

Label

Point.shortLabel

Point.shortLabel

Point.shortLabel

element itself and the applicable value of the tagged value atp.Splitkey.

*Name of splitable element Splitkey*

[TDCpSoftwareClusterMappingSet](#page-155-1)[.tdCpSoftwareClusterResourceTo](#page-155-2)

[TDCpSoftwareClusterMappingSet](#page-155-1)[.tdCpSoftwareClusterToTd](#page-156-1)

Platform

<span id="page-257-0"></span>**F Variation Points in the Scope of this Document**

and the applicable value of the tagged value vh.latestBindingTime.

[TDCpSoftwareClusterMappingSet](#page-155-1)[.tdCpSoftwareClusterResourceToTdMapping](#page-155-2) postBuild [TDCpSoftwareClusterMappingSet](#page-155-1)[.tdCpSoftwareClusterToTdMapping](#page-156-1) postBuild [TimingClock](#page-251-1)[.platformTimeBase](#page-251-7) postBuild [TimingExtension](#page-253-0)[.timingClock](#page-253-3) postBuild [TimingExtension](#page-253-0)[.timingClockSyncAccuracy](#page-253-4) postBuild [TimingExtension](#page-253-0)[.timingCondition](#page-253-1) postBuild [TimingExtension](#page-253-0)[.timingDescription](#page-254-1) postBuild [TimingExtension](#page-253-0)[.timingGuarantee](#page-254-3) postBuild [TimingExtension](#page-253-0)[.timingRequirement](#page-254-4) postBuild [TimingExtensionResource.](#page-34-2)[timingArgument](#page-34-4) postBuild [TimingExtensionResource.](#page-34-2)[timingMode](#page-35-0) postBuild [TimingExtensionResource.](#page-34-2)[timingVariable](#page-35-1) postBuild

that contain variation points shall be treated please refer to [\[6\]](#page-12-5).

in the scope of this document.

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the following table consists of the identification of the model element itself

For more information about the concept of variation points and how model elements

**Table F.1: Usage of variation points**

258 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

*Variation Point Latest Binding Time*

Platform

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-258-1"></span>**G.1 Change History of this document according to AUTOSAR Re-**

Purpose of [ExecutionOrderConstraintTypeEnum](#page-118-0)

**Table G.1: Added Traceables in 4.2.1**

**Table G.2: Changed Traceables in 4.2.1**

[\[constr\\_4548\]](#page-124-2) [EOCEventRef](#page-119-0) shall reference [AbstractEvent](#page-203-1) in Ordinary Execution Order Con-

[\[constr\\_4549\]](#page-125-1) [EOCEventRef](#page-119-0) shall reference [AbstractEvent](#page-203-1) in Hierarchical Execution Order Con-

259 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[\[constr\\_4544\]](#page-107-3) Specifying [patternLength](#page-106-2), [patternJitter](#page-106-4) and [patternPeriod](#page-106-0)

[\[constr\\_4545\]](#page-122-0) Referring either [ExecutableEntity](#page-221-1)s or [AbstractEvent](#page-203-1)s

[\[constr\\_4547\]](#page-122-2) Setting the attribute [permitMultipleReferencesToEE](#page-117-5)

Added the possibility to reference [RTEEvent](#page-237-2)s and [BswEvent](#page-205-2)s in addition to [ExecutableEntity](#page-221-1)s. The optional attributes [executionOrder-](#page-117-3)[ConstraintType](#page-117-3), [isEvent](#page-117-4) and [permitMultipleReferencesToEE](#page-117-5) have been specified to support consistency checking of an execution order con-

specification items do not appear as hyperlinks in the document.

Purpose of [EOCEventRef](#page-119-0)

<span id="page-258-3"></span>**G.1.2 Changed Specification Items in Release R4.2.1**

<span id="page-258-4"></span>**G.1.3 Deleted Specification Items in Release R4.2.1**

straint.

<span id="page-258-5"></span>**G.1.4 Added Constraints in Release R4.2.1**

[\[constr\\_4546\]](#page-122-1) Setting the attribute [isEvent](#page-117-4)

straint

straint

<span id="page-258-2"></span>**G.1.1 Added Specification Items in Release R4.2.1**

<span id="page-258-0"></span>**G Change History**

**lease R4.2.1**

**Number Heading**

**Number Heading**

**Number Heading**

[\[TPS\\_TIMEX\\_-](#page-120-4)

[\[TPS\\_TIMEX\\_-](#page-121-0)

[\[TPS\\_TIMEX\\_-](#page-117-6)

[00007\]](#page-117-6)

none

[00047\]](#page-120-4)

[00048\]](#page-121-0)

Platform

[\[constr\\_4550\]](#page-125-2) A Hierarchical Execution Order Constraint shall have an unambiguous root [EOCExe-](#page-118-2)

**Table G.3: Added Constraints in R4.2.1**

[\[constr\\_4528\]](#page-128-0) The *root* [EOCExecutableEntityRefGroup](#page-118-2) shall reference only [EOCExe-](#page-118-2)

[\[constr\\_4530\]](#page-128-1) An [EOCExecutableEntityRefGroup](#page-118-2) representing a cycle shall reference only [EO-](#page-119-1)

[constr\_4535] An [ExecutionOrderConstraint](#page-117-0) needs to be consistent regarding effective modes

**Table G.4: Changed Constraints in R4.2.1**

<span id="page-259-2"></span>**G.2 Change History of this document according to AUTOSAR Re-**

260 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[CExecutableEntityRef](#page-119-1)s respectively [EOCEventRef](#page-119-0)s

[\[constr\\_4537\]](#page-122-3) References among elements in an [ExecutionOrderConstraint](#page-117-0)

[cutableEntityRefGroup](#page-118-2)

[cutableEntityRefGroup](#page-118-2)s

[\[constr\\_4533\]](#page-121-1) Maximum number of successor relationships

<span id="page-259-1"></span>**G.1.6 Deleted Constraints in Release R4.2.1**

<span id="page-259-3"></span>**G.2.1 Added Specification Items in Release R4.2.2**

<span id="page-259-4"></span>**G.2.2 Changed Specification Items in Release R4.2.2**

<span id="page-259-5"></span>**G.2.3 Deleted Specification Items in Release R4.2.2**

<span id="page-259-6"></span>**G.2.4 Added Constraints in Release R4.2.2**

[\[constr\\_4534\]](#page-121-2) Maximum number of [directSuccessor](#page-118-6) relationships

[\[constr\\_4536\]](#page-122-4) Compatible recurrence of any [ExecutableEntity](#page-221-1)

<span id="page-259-0"></span>**G.1.5 Changed Constraints in Release R4.2.1**

**Number Heading**

**lease R4.2.2**

none

none

none

none

none

Platform

<span id="page-260-0"></span>**G.2.5 Changed Constraints in Release R4.2.2**

<span id="page-260-1"></span>**G.2.6 Deleted Constraints in Release R4.2.2**

<span id="page-260-3"></span>**G.3.1 Added Specification Items in Release R4.3.0**

<span id="page-260-4"></span>**G.3.2 Changed Specification Items in Release R4.3.0**

[\[constr\\_4551\]](#page-81-0) Use only Numericals in [TDEventOccurrenceExpression](#page-83-0)

[\[constr\\_4552\]](#page-87-2) Restricted usage of [AutosarVariableInstance](#page-84-1) for Content Filter

<span id="page-260-5"></span>**G.3.3 Added Constraints in Release R4.3.0**

<span id="page-260-6"></span>**G.3.4 Changed Constraints in Release R4.3.0**

[constr\_4501] Application rule for the occurrence expression

Purpose of [TimingCondition](#page-34-0)

Purpose of [TimingConditionFormula](#page-34-1)

Purpose of [TimingExtensionResource](#page-34-2)

**Table G.5: Added Traceables in 4.3.0**

**Table G.6: Added Constraints in R4.3.0**

**Table G.7: Added Constraints in R4.3.0**

261 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Purpose of [TDEventFrameEthernet](#page-68-0)

**lease R4.3.0**

**Number Heading**

[\[TPS\\_TIMEX\\_-](#page-32-1)

[\[TPS\\_TIMEX\\_-](#page-32-2)

[\[TPS\\_TIMEX\\_-](#page-32-3)

[\[TPS\\_TIMEX\\_-](#page-68-4)

**Number Heading**

**Number Heading**

[00049\]](#page-32-1)

[00050\]](#page-32-2)

[00051\]](#page-32-3)

[00052\]](#page-68-4)

none

<span id="page-260-2"></span>**G.3 Change History of this document according to AUTOSAR Re-**

none

none

Platform

<span id="page-261-0"></span>**G.3.5 Deleted Constraints in Release R4.3.0**

<span id="page-261-2"></span>**G.4.1 Added Specification Items in Release R4.3.1**

<span id="page-261-3"></span>**G.4.2 Changed Specification Items in Release R4.3.1**

<span id="page-261-4"></span>**G.4.3 Added Constraints in Release R4.3.1**

<span id="page-261-5"></span>**G.4.4 Changed Constraints in Release R4.3.1**

<span id="page-261-6"></span>**G.4.5 Deleted Constraints in Release R4.3.1**

<span id="page-261-8"></span>**G.5.1 Added Specification Items in Release R4.4.0**

**lease R4.4.0**

**Number Heading**

[\[TPS\\_TIMEX\\_-](#page-27-4)

[\[TPS\\_TIMEX\\_-](#page-131-1)

[\[TPS\\_TIMEX\\_-](#page-141-1)

[00053\]](#page-27-4)

[00054\]](#page-131-1)

[00055\]](#page-141-1)

**lease R4.3.1**

<span id="page-261-1"></span>**G.4 Change History of this document according to AUTOSAR Re-**

<span id="page-261-7"></span>**G.5 Change History of this document according to AUTOSAR Re-**

Purpose of [SynchronizationPointConstraint](#page-131-0)

262 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Purpose of [BswCompositionTiming](#page-27-0)

Purpose of [letInterval](#page-118-8)

none

none

none

none

none

none

Platform

Attribute [category](#page-230-1) used in context of [TimingDescriptionEvent](#page-252-0) and LET

Attribute [category](#page-230-1) used in context of [TimingDescriptionEventChain](#page-39-1)

**Table G.8: Added Traceables in 4.4.0**

[constr\_4553] Usage of optional attribute ExecutionOrderConstraint.ignoreOrderAllowed

**Table G.9: Added Constraints in R4.4.0**

[constr\_4535] An [ExecutionOrderConstraint](#page-117-0) needs to be consistent regarding effective modes

**Table G.10: Deleted Constraints in R4.4.0**

<span id="page-262-4"></span>**G.6 Change History of this document according to AUTOSAR Re-**

263 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[constr\_4555] Usage of the category value [LET\\_RELEASE](#page-49-2) in [TimingDescriptionEvent](#page-252-0) [constr\_4556] Usage of the category value [LET\\_TERMINATE](#page-49-3) in [TimingDescriptionEvent](#page-252-0) [constr\_4557] Usage of the category value [LET\\_INTERVAL](#page-40-3) in [TimingDescriptionEventChain](#page-39-1)

[\[constr\\_4554\]](#page-141-2) Usage of optional directed association/reference [letInterval](#page-118-8)

[\[constr\\_4559\]](#page-49-7) [category](#page-230-1) of [TimingDescriptionEvent](#page-252-0) shall not be extended [\[constr\\_4560\]](#page-41-2) [category](#page-230-1) of [TimingDescriptionEventChain](#page-39-1) shall not be extended

[\[TPS\\_TIMEX\\_-](#page-49-6)

[\[TPS\\_TIMEX\\_-](#page-133-1)

**Number Heading**

**Number Heading**

**lease R19-11**

and LET

<span id="page-262-1"></span>**G.5.3 Added Constraints in Release R4.4.0**

[constr\_4558] Applicability of LET semantics

<span id="page-262-2"></span>**G.5.4 Changed Constraints in Release R4.4.0**

<span id="page-262-3"></span>**G.5.5 Deleted Constraints in Release R4.4.0**

<span id="page-262-5"></span>**G.6.1 Added Specification Items in Release 19-11**

<span id="page-262-0"></span>**G.5.2 Changed Specification Items in Release R4.4.0**

[00056\]](#page-49-6)

[00057\]](#page-133-1)

none

none

none

Platform

<span id="page-263-0"></span>**G.6.2 Changed Specification Items in Release 19-11**

<span id="page-263-1"></span>**G.6.3 Added Constraints in Release 19-11**

<span id="page-263-2"></span>**G.6.4 Changed Constraints in Release 19-11**

<span id="page-263-3"></span>**G.6.5 Deleted Constraints in Release 19-11**

<span id="page-263-5"></span>**G.7.1 Added Specification Items in R20-11**

<span id="page-263-6"></span>**G.7.2 Changed Specification Items in R20-11**

<span id="page-263-7"></span>**G.7.3 Deleted Specification Items in R20-11**

**lease R20-11**

**Number Heading**

[\[TPS\\_TIMEX\\_-](#page-155-3)

[\[TPS\\_TIMEX\\_-](#page-156-4)

[\[TPS\\_TIMEX\\_-](#page-157-2)

[00066\]](#page-155-3)

[00067\]](#page-156-4)

[00068\]](#page-157-2)

none

none

<span id="page-263-4"></span>**G.7 Change History of this document according to AUTOSAR Re-**

Purpose of [TDCpSoftwareClusterMappingSet](#page-155-1)

Purpose of [TDCpSoftwareClusterResourceMapping](#page-157-1)

**Table G.11: Added Traceables in R20-11**

264 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

Purpose of [TDCpSoftwareClusterMapping](#page-156-0)

none

none

none

none

Platform

[\[constr\\_4561\]](#page-152-1) Usage of the category value [DISPATCH\\_ENTRY\\_POINT](#page-151-2) in [TimingDe-](#page-252-0)

[\[constr\\_4562\]](#page-152-2) Usage of the category value [DISPATCH\\_EXIT\\_POINT](#page-151-3) in [TimingDe-](#page-252-0)

[\[constr\\_4563\]](#page-156-5) [TDCpSoftwareClusterMapping](#page-156-0) shall reference only dispatcher or LET

[\[constr\\_4564\]](#page-157-3) [TDCpSoftwareClusterResourceMapping](#page-157-1) shall reference only dis-

[\[constr\\_4565\]](#page-157-4) Consistency of [TDCpSoftwareClusterMapping](#page-156-0) and [TDCpSoft-](#page-157-1)

[constr\_4566] [SystemTiming](#page-25-1) describing timing of software clusters and category of [Sys-](#page-248-0)

**Table G.12: Added Constraints in R20-11**

<span id="page-264-3"></span>**G.8 Change History of this document according to AUTOSAR Re-**

[EventTriggeringConstraint](#page-99-2) specifies occurrence behavior

[SynchronizationTimingConstraint](#page-91-0) specifies synchronicity

5

265 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[wareClusterResourceMapping](#page-157-1)

[\[constr\\_4567\]](#page-156-6) Reference [provider](#page-156-2) of [TDCpSoftwareClusterMapping](#page-156-0) [\[constr\\_4568\]](#page-156-7) Reference [requestor](#page-156-3) of [TDCpSoftwareClusterMapping](#page-156-0)

[scriptionEvent](#page-252-0)

[scriptionEvent](#page-252-0)

patcher or LET interval

interval

[tem](#page-248-0)

<span id="page-264-1"></span>**G.7.5 Changed Constraints in R20-11**

<span id="page-264-2"></span>**G.7.6 Deleted Constraints in R20-11**

<span id="page-264-4"></span>**G.8.1 Added Specification Items in R21-11**

[\[TPS\\_TIMEX\\_00001\]](#page-48-3) Purpose of [TimingDescriptionEvent](#page-252-0)

respectively model

[\[TPS\\_TIMEX\\_00005\]](#page-114-5) [AgeConstraint](#page-114-0) to specify age constraints

constraints

[\[TPS\\_TIMEX\\_00002\]](#page-39-5) Purpose of [TimingDescriptionEventChain](#page-39-1)

[\[TPS\\_TIMEX\\_00004\]](#page-94-8) [LatencyTimingConstraint](#page-94-1) specifies latency constraints

**lease R21-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00003\]](#page-99-4)

[\[TPS\\_TIMEX\\_00006\]](#page-98-2)

none

none

<span id="page-264-0"></span>**G.7.4 Added Constraints in R20-11**

**Number Heading**

Platform

4

[\[TPS\\_TIMEX\\_00008\]](#page-130-1) [ExecutionTimeConstraint](#page-129-0) to specify execution time constraints

[\[TPS\\_TIMEX\\_00010\]](#page-99-5) [PeriodicEventTriggering](#page-100-0) specifies periodic occurrences of events [\[TPS\\_TIMEX\\_00011\]](#page-104-4) [SporadicEventTriggering](#page-104-1) specifies sporadic occurrences of events

[\[TPS\\_TIMEX\\_00013\]](#page-107-2) [BurstPatternEventTriggering](#page-108-0) specifies burst of occurrences of events [\[TPS\\_TIMEX\\_00014\]](#page-110-3) [ArbitraryEventTriggering](#page-110-1) specifies arbitrary occurrences of an event

[\[TPS\\_TIMEX\\_00018\]](#page-53-5) [TDEventOperation](#page-54-0) specifies events observable at client/server ports. [\[TPS\\_TIMEX\\_00019\]](#page-55-2) [TDEventModeDeclaration](#page-56-0) specifies events observable at mode ports.

[\[TPS\\_TIMEX\\_00022\]](#page-64-6) [TDEventISignal](#page-64-2) specifies events related to the exchange of I-Signals

[\[TPS\\_TIMEX\\_00024\]](#page-66-4) [TDEventFrame](#page-66-1) specifies events related to the exchange of network frames

[\[TPS\\_TIMEX\\_00023\]](#page-65-6) [TDEventIPdu](#page-65-1) specifies events related to the exchange of I-PDUs

a FlexRay communication cycle

TTCAN communication cycle

BSW mode communication

[\[TPS\\_TIMEX\\_00038\]](#page-120-0) Purpose of [EOCExecutableEntityRefAbstract](#page-118-1)

5

266 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[ExecutionOrderConstraint](#page-117-0) specifies sequence of executing executable

[ConcretePatternEventTriggering](#page-105-1) specifies concrete pattern of

[OffsetTimingConstraint](#page-113-0) specifies offset between occurrences of

[TDEventVariableDataPrototype](#page-52-1) specifies events observable at

[TDEventSwcInternalBehavior](#page-60-0) specifies observable events of runnable

[TDEventFrClusterCycleStart](#page-70-4) specifies the event related to the start of

[TDEventTTCanCycleStart](#page-71-2) specifies the event related to the start of a

[TDEventBswInternalBehavior](#page-72-0) specifies observable events of BSW

[TDEventBswModule](#page-74-1) specifies observable events when basic software

[TDEventBswModeDeclaration](#page-75-2) specifies observable events in case of

**Number Heading**

entities

[\[TPS\\_TIMEX\\_00009\]](#page-20-2) Optional use of timing extensions

events

entities

[\[TPS\\_TIMEX\\_00027\]](#page-76-3) Purpose of [TDEventComplex](#page-77-1)

[\[TPS\\_TIMEX\\_00029\]](#page-73-2) Purpose of [TDEventBsw](#page-250-0)

[\[TPS\\_TIMEX\\_00032\]](#page-23-3) Purpose of [VfbTiming](#page-23-0) [\[TPS\\_TIMEX\\_00033\]](#page-24-2) Purpose of [SwcTiming](#page-24-0) [\[TPS\\_TIMEX\\_00034\]](#page-25-2) Purpose of [SystemTiming](#page-25-1) [\[TPS\\_TIMEX\\_00035\]](#page-26-3) Purpose of [BswModuleTiming](#page-27-2)

[\[TPS\\_TIMEX\\_00036\]](#page-29-3) Purpose of [EcuTiming](#page-29-1)

[TPS\_TIMEX\_00037] [TimingConstraint](#page-252-1) is a Traceable

module entities

entries are called

[\[TPS\\_TIMEX\\_00021\]](#page-62-3) Purpose of [TDEventCom](#page-64-1)

[\[TPS\\_TIMEX\\_00016\]](#page-49-8) Purpose of [TDEventVfb](#page-50-1)

occurrences of events

sender/receiver ports

[\[TPS\\_TIMEX\\_00007\]](#page-117-6)

[\[TPS\\_TIMEX\\_00012\]](#page-105-2)

[\[TPS\\_TIMEX\\_00015\]](#page-113-5)

[\[TPS\\_TIMEX\\_00017\]](#page-52-2)

[\[TPS\\_TIMEX\\_00020\]](#page-59-3)

[\[TPS\\_TIMEX\\_00025\]](#page-70-6)

[\[TPS\\_TIMEX\\_00026\]](#page-71-4)

[\[TPS\\_TIMEX\\_00028\]](#page-71-5)

[\[TPS\\_TIMEX\\_00030\]](#page-74-4)

[\[TPS\\_TIMEX\\_00031\]](#page-75-4)

Platform

4

[TDEventFrameEthernet](#page-68-0) specifies events related to the exchange of

Attribute [category](#page-230-1) used in context of [TimingDescriptionEvent](#page-252-0) and

Attribute [category](#page-230-1) used in context of [TimingDescriptionEventChain](#page-39-1)

[SynchronizationPointConstraint](#page-131-0) explicitly specifies a

synchronization point between executable entities

**Table G.13: Added Specification Items in R21-11**

267 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[\[TPS\\_TIMEX\\_00039\]](#page-57-4) [TDEventTrigger](#page-57-0) specifies events observable at trigger ports

[\[TPS\\_TIMEX\\_00045\]](#page-62-4) Purpose of [TDEventSwcInternalBehaviorReference](#page-62-1)

[\[TPS\\_TIMEX\\_00047\]](#page-120-4) Purpose of [ExecutionOrderConstraintTypeEnum](#page-118-0)

[\[TPS\\_TIMEX\\_00041\]](#page-120-2) Purpose of [EOCExecutableEntityRefGroup](#page-118-2)

**Number Heading**

[\[TPS\\_TIMEX\\_00052\]](#page-68-4)

[\[TPS\\_TIMEX\\_00054\]](#page-131-1)

[\[TPS\\_TIMEX\\_00056\]](#page-49-6)

[\[TPS\\_TIMEX\\_00057\]](#page-133-1)

none

none

[TPS\_TIMEX\_00040] Blueprinting [VfbTiming](#page-23-0)

[\[TPS\\_TIMEX\\_00044\]](#page-59-4) Purpose of [TDEventSwc](#page-59-2)

[\[TPS\\_TIMEX\\_00048\]](#page-121-0) Purpose of [EOCEventRef](#page-119-0) [\[TPS\\_TIMEX\\_00049\]](#page-32-1) Purpose of [TimingCondition](#page-34-0)

[\[TPS\\_TIMEX\\_00042\]](#page-51-7) Purpose of [TDEventVfbPort](#page-51-1)

[\[TPS\\_TIMEX\\_00043\]](#page-50-2) Purpose of [TDEventVfbReference](#page-51-2)

[\[TPS\\_TIMEX\\_00046\]](#page-120-3) Purpose of [EOCExecutableEntityRef](#page-119-1)

[\[TPS\\_TIMEX\\_00050\]](#page-32-2) Purpose of [TimingConditionFormula](#page-34-1) [\[TPS\\_TIMEX\\_00051\]](#page-32-3) Purpose of [TimingExtensionResource](#page-34-2)

Ethernet frames [\[TPS\\_TIMEX\\_00053\]](#page-27-4) Purpose of [BswCompositionTiming](#page-27-0)

[\[TPS\\_TIMEX\\_00055\]](#page-141-1) Purpose of the attribute [letInterval](#page-118-8)

[\[TPS\\_TIMEX\\_00066\]](#page-155-3) Purpose of [TDCpSoftwareClusterMappingSet](#page-155-1) [\[TPS\\_TIMEX\\_00067\]](#page-156-4) Purpose of [TDCpSoftwareClusterMapping](#page-156-0)

[\[TPS\\_TIMEX\\_00068\]](#page-157-2) Purpose of [TDCpSoftwareClusterResourceMapping](#page-157-1)

LET

and LET

<span id="page-266-0"></span>**G.8.2 Changed Specification Items in R21-11**

<span id="page-266-1"></span>**G.8.3 Deleted Specification Items in R21-11**

Platform

<span id="page-267-0"></span>**G.8.4 Added Constraints in R21-11**

[\[constr\\_4500\]](#page-81-2) Restricted usage of functions

[\[constr\\_4502\]](#page-81-3) Use references only as function operands

[\[constr\\_4504\]](#page-114-6) Restricted usage of [AgeConstraint](#page-114-0)

[constr\_4509] Only [VfbTiming](#page-23-0) shall be a Blueprint

[\[constr\\_4516\]](#page-41-3) Specifying event chain segments

segment [\[constr\\_4519\]](#page-107-4) Specifying [patternLength](#page-106-2)

chains

Constraint

[\[constr\\_4518\]](#page-42-3)

[\[constr\\_4522\]](#page-93-0)

[\[constr\\_4527\]](#page-128-3)

[\[constr\\_4528\]](#page-128-0)

[\[constr\\_4529\]](#page-128-4)

[\[constr\\_4530\]](#page-128-1)

[\[constr\\_4511\]](#page-61-7) Validity of referencing [RunnableEntity](#page-239-0) [\[constr\\_4512\]](#page-62-5) Validity of referencing [VariableAccess](#page-255-1)

[\[constr\\_4517\]](#page-42-2) Referencing no further event chain segments

[\[constr\\_4523\]](#page-125-3) Specifying attributes [maxCycles](#page-119-5) and [maxSlots](#page-119-6)

[EOCExecutableEntityRefGroup](#page-118-2)s

[EOCExecutableEntityRefGroup](#page-118-2)

Number of nested elements referenced by the *root*

[constr\_4524] Referencing [TimingDescriptionEvent](#page-252-0)

[\[constr\\_4520\]](#page-98-4) Specifying attribute [synchronizationConstraintType](#page-91-1) [\[constr\\_4521\]](#page-94-9) Specifying attribute [synchronizationConstraintType](#page-91-1)

[constr\_4501] Application rule for the occurrence expression in [TDEventComplex](#page-77-1)

[\[constr\\_4505\]](#page-109-2) Specifying minimum and maximum number of occurrences [\[constr\\_4506\]](#page-110-4) Specifying minimum inter-arrival time and pattern length [\[constr\\_4507\]](#page-110-5) Specifying pattern length, pattern jitter and patter period

[\[constr\\_4503\]](#page-87-3) Restricted usage of [AutosarOperationArgumentInstance](#page-84-0) for Content Filter

[\[constr\\_4508\]](#page-59-6) [TDEventVfb](#page-50-1) shall reference [PortPrototypeBlueprint](#page-236-1) only in Blueprints

[\[constr\\_4513\]](#page-98-3) [SynchronizationTimingConstraint](#page-91-0) shall reference at least two events

[\[constr\\_4525\]](#page-121-3) Precedence of successor relationships successor and [directSuccessor](#page-118-6) [\[constr\\_4526\]](#page-128-2) Specifying [maxCycles](#page-119-5) and [maxSlots](#page-119-6) in a Repetitive Execution Order Constraint

[\[constr\\_4515\]](#page-40-7) Specifying stimulus and response in [TimingDescriptionEventChain](#page-39-1)

[\[constr\\_4514\]](#page-93-3) [SynchronizationTimingConstraint](#page-91-0) shall reference at least two event chains

Specifying [stimulus](#page-40-0) event and [response](#page-40-1) event of first and last event chain

[SynchronizationTimingConstraint](#page-91-0) shall either reference events or event

Referencing [TimingDescriptionEvent](#page-252-0) in a Repetitive Execution Order

An [EOCExecutableEntityRefGroup](#page-118-2) representing a cycle shall reference only

The *root* [EOCExecutableEntityRefGroup](#page-118-2) shall reference only

[EOCExecutableEntityRef](#page-119-1)s respectively [EOCEventRef](#page-119-0)s 5

268 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[\[constr\\_4510\]](#page-61-6) Specifying references to [RunnableEntity](#page-239-0) and [VariableAccess](#page-255-1)

**Number Heading**

Platform

4

Number of nested elements referenced by [EOCExecutableEntityRefGroup](#page-118-2)

Hierarchical Execution Order Constraint: [EOCExecutableEntityRef](#page-119-1),

[\[constr\\_4539\]](#page-129-8) The successor relationships successor and [directSuccessor](#page-118-6) shall not be used

[EOCEventRef](#page-119-0), and [EOCExecutableEntityRefGroup](#page-118-2) shall be target or source

[EOCExecutableEntityRef](#page-119-1) shall reference [ExecutableEntity](#page-221-1) in Ordinary

[EOCEventRef](#page-119-0) shall reference [AbstractEvent](#page-203-1) in Ordinary Execution Order

A Hierarchical Execution Order Constraint shall have an unambiguous root

[EOCEventRef](#page-119-0) shall reference [AbstractEvent](#page-203-1) in Hierarchical Execution Order

[EOCExecutableEntityRef](#page-119-1) shall reference [ExecutableEntity](#page-221-1) in Hierarchical

**Number Heading**

representing a cycle

[\[constr\\_4532\]](#page-121-4) Successor relationship is not self-referencing [\[constr\\_4533\]](#page-121-1) Maximum number of successor relationships

of a successor relationship

[\[constr\\_4540\]](#page-128-6) [maxCycles](#page-119-5) and [maxSlots](#page-119-6) shall not be zero

Execution Order Constraint

Execution Order Constraint

[\[constr\\_4546\]](#page-122-1) Setting the attribute [isEvent](#page-117-4)

Constraint

Constraint

[constr\_4558] Applicability of LET semantics

[\[constr\\_4534\]](#page-121-2) Maximum number of [directSuccessor](#page-118-6) relationships [\[constr\\_4536\]](#page-122-4) Compatible recurrence of any [ExecutableEntity](#page-221-1)

[\[constr\\_4537\]](#page-122-3) References among elements in an [ExecutionOrderConstraint](#page-117-0)

[\[constr\\_4543\]](#page-103-2) Maximum value of the parameter [minimumInterArrivalTime](#page-100-3)

[\[constr\\_4545\]](#page-122-0) Referring either [ExecutableEntity](#page-221-1)s or [AbstractEvent](#page-203-1)s

[\[constr\\_4547\]](#page-122-2) Setting the attribute [permitMultipleReferencesToEE](#page-117-5)

[EOCExecutableEntityRefGroup](#page-118-2) [\[constr\\_4551\]](#page-81-0) Use only Numericals in [TDEventOccurrenceExpression](#page-83-0)

[constr\_4553] Usage of optional attribute ignoreOrderAllowed

[constr\_4557] Usage of the category value [LET\\_INTERVAL](#page-40-3) in [TimingDescriptionEventChain](#page-39-1)

[TimingDescriptionEvent](#page-252-0)

[TimingDescriptionEvent](#page-252-0)

[\[constr\\_4544\]](#page-107-3) Specifying [patternLength](#page-106-2), [patternJitter](#page-106-4) and [patternPeriod](#page-106-0)

[\[constr\\_4552\]](#page-87-2) Restricted usage of [AutosarVariableInstance](#page-84-1) for Content Filter

[constr\_4555] Usage of the category value [LET\\_RELEASE](#page-49-2) in [TimingDescriptionEvent](#page-252-0) [constr\_4556] Usage of the category value [LET\\_TERMINATE](#page-49-3) in [TimingDescriptionEvent](#page-252-0)

[\[constr\\_4554\]](#page-141-2) Usage of optional directed association/reference [letInterval](#page-118-8)

[\[constr\\_4559\]](#page-49-7) [category](#page-230-1) of [TimingDescriptionEvent](#page-252-0) shall not be extended

[\[constr\\_4560\]](#page-41-2) [category](#page-230-1) of [TimingDescriptionEventChain](#page-39-1) shall not be extended

Usage of the category value [DISPATCH\\_ENTRY\\_POINT](#page-151-2) in

Usage of the category value [DISPATCH\\_EXIT\\_POINT](#page-151-3) in

5

269 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[\[constr\\_4531\]](#page-128-5)

[\[constr\\_4538\]](#page-125-4)

[\[constr\\_4541\]](#page-124-3)

[\[constr\\_4542\]](#page-125-5)

[\[constr\\_4548\]](#page-124-2)

[\[constr\\_4549\]](#page-125-1)

[\[constr\\_4550\]](#page-125-2)

[\[constr\\_4561\]](#page-152-1)

[\[constr\\_4562\]](#page-152-2)

Platform

4

Consistency of [TDCpSoftwareClusterMapping](#page-156-0) and

[constr\_4566] [SystemTiming](#page-25-1) describing timing of software clusters and category of [System](#page-248-0)

**Table G.14: Added Constraints in R21-11**

<span id="page-269-2"></span>**G.9 Change History of this document according to AUTOSAR Re-**

Optionality of [LatencyTimingConstraint](#page-94-1).[minimum](#page-94-2) used in an LET

[TDCpSoftwareClusterResourceMapping](#page-157-1)

[\[constr\\_4567\]](#page-156-6) Reference [provider](#page-156-2) of [TDCpSoftwareClusterMapping](#page-156-0) [\[constr\\_4568\]](#page-156-7) Reference [requestor](#page-156-3) of [TDCpSoftwareClusterMapping](#page-156-0)

[TDCpSoftwareClusterMapping](#page-156-0) shall reference only dispatchers or LET

[TDCpSoftwareClusterResourceMapping](#page-157-1) shall reference only dispatchers or

**Number Heading**

intervals

LET intervals

<span id="page-269-0"></span>**G.8.5 Changed Constraints in R21-11**

<span id="page-269-1"></span>**G.8.6 Deleted Constraints in R21-11**

<span id="page-269-3"></span>**G.9.1 Added Specification Items in R22-11**

[\[TPS\\_TIMEX\\_00100\]](#page-149-2) Optionality of [accuracyInt](#page-251-5) [\[TPS\\_TIMEX\\_00101\]](#page-149-3) Semantics of [accuracyInt](#page-251-5)

interval [\[TPS\\_TIMEX\\_00103\]](#page-149-4) Optionality of [accuracyExt](#page-251-6) [\[TPS\\_TIMEX\\_00104\]](#page-149-5) Semantics of [accuracyExt](#page-251-6)

[\[TPS\\_TIMEX\\_00109\]](#page-149-10) Optionality of [accuracy](#page-251-8)

[\[TPS\\_TIMEX\\_00105\]](#page-149-6) Purpose of [TimingClockSyncAccuracy](#page-251-2)

[\[TPS\\_TIMEX\\_00106\]](#page-149-7) Purpose of [TimingClockSyncAccuracy](#page-251-2).[upper](#page-251-3) [\[TPS\\_TIMEX\\_00107\]](#page-149-8) Purpose of [TimingClockSyncAccuracy](#page-251-2).[lower](#page-251-4)

[\[TPS\\_TIMEX\\_00108\]](#page-149-9) Usage of the attribute [accuracy](#page-251-8) of [TimingClockSyncAccuracy](#page-251-2)

5

270 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**lease R22-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00102\]](#page-133-4)

[\[constr\\_4563\]](#page-156-5)

[\[constr\\_4564\]](#page-157-3)

[\[constr\\_4565\]](#page-157-4)

none

none

Platform

4

Application of a [PeriodicEventTriggering](#page-100-0) constraint used to specify

Standardized [category](#page-230-1)s of [TimingDescriptionEvent](#page-252-0) in Classic

[\[TPS\\_TIMEX\\_00110\]](#page-40-5) Standardized [category](#page-230-1)s of [TimingDescriptionEventChain](#page-39-1) [\[TPS\\_TIMEX\\_00111\]](#page-39-3) Semantics of [TimingDescriptionEventChain](#page-39-1).[stimulus](#page-40-0)

[\[TPS\\_TIMEX\\_00114\]](#page-39-4) Semantics of [TimingDescriptionEventChain](#page-39-1).[response](#page-40-1)

[\[TPS\\_TIMEX\\_00112\]](#page-133-2) Representation of an LET interval release [\[TPS\\_TIMEX\\_00113\]](#page-133-3) Representation of an LET interval terminate

[\[TPS\\_TIMEX\\_00115\]](#page-144-4) Representation of an SL-LET interval release [\[TPS\\_TIMEX\\_00116\]](#page-144-5) Representation of an SL-LET interval terminate [\[TPS\\_TIMEX\\_00117\]](#page-133-5) Representation of the *recurrence* of an LET interval [\[TPS\\_TIMEX\\_00118\]](#page-148-2) Usage of [TimingClock](#page-251-1).[platformTimeBase](#page-251-7)

[\[TPS\\_TIMEX\\_00121\]](#page-133-0) Representation of the *duration* of an LET interval

the *recurrence* of an LET interval

Representation of an SL-LET interval in a [TimingDescriptionEventChain](#page-39-1)

[TPS\_TIMEX\_00126] Representation of an SL-LET interval in a [TimingDescriptionEvent](#page-252-0)

**Table G.15: Added Specification Items in R22-11**

**Table G.16: Changed Specification Items in R22-11**

271 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[\[TPS\\_TIMEX\\_00119\]](#page-148-4) Purpose of [TDLETZoneClock](#page-251-0) [\[TPS\\_TIMEX\\_00120\]](#page-78-2) Purpose of [TDEventSLLET](#page-250-2)

[\[TPS\\_TIMEX\\_00123\]](#page-148-3) Purpose of [TimingClock](#page-251-1)

[\[TPS\\_TIMEX\\_00124\]](#page-78-3) Purpose of [TDEventSLLETPort](#page-78-1)

<span id="page-270-0"></span>**G.9.2 Changed Specification Items in R22-11**

Platform

<span id="page-270-1"></span>**G.9.3 Deleted Specification Items in R22-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00122\]](#page-133-6)

[\[TPS\\_TIMEX\\_00125\]](#page-144-6)

[\[TPS\\_TIMEX\\_00056\]](#page-49-6)

none

**Number Heading**

Platform

<span id="page-271-0"></span>**G.9.4 Added Constraints in R22-11**

Restricted usage of [TimingDescriptionEventChain](#page-39-1)[.](#page-40-8)

[\[constr\\_6820\]](#page-103-4) Existence of [PeriodicEventTriggering](#page-100-0).[minimumInterArrivalTime](#page-100-3)

[\[constr\\_6822\]](#page-105-3) Existence of [SporadicEventTriggering](#page-104-1).[maximumInterArrivalTime](#page-104-2) [\[constr\\_6823\]](#page-105-4) Existence of [SporadicEventTriggering](#page-104-1).[minimumInterArrivalTime](#page-104-3) [\[constr\\_6824\]](#page-107-5) Existence of [ConcretePatternEventTriggering](#page-105-1).[patternLength](#page-106-2)

[\[constr\\_6825\]](#page-110-6) Existence of [BurstPatternEventTriggering](#page-108-0).[maxNumberOfOccurrences](#page-108-1) [\[constr\\_6826\]](#page-110-7) Existence of [BurstPatternEventTriggering](#page-108-0).[minimumInterArrivalTime](#page-108-4)

[\[constr\\_6827\]](#page-110-8) Existence of [BurstPatternEventTriggering](#page-108-0).[patternLength](#page-108-5) [\[constr\\_6828\]](#page-112-2) Existence of [ArbitraryEventTriggering](#page-110-1).[minimumDistance](#page-111-1) [\[constr\\_6829\]](#page-112-3) Existence of [ArbitraryEventTriggering](#page-110-1).[maximumDistance](#page-111-2)

[\[constr\\_6833\]](#page-122-5) Existence of [ExecutionOrderConstraint](#page-117-0).[orderedElement](#page-117-1) [\[constr\\_6834\]](#page-122-6) Existence of [EOCExecutableEntityRefGroup](#page-118-2).[nestedElement](#page-119-3) [\[constr\\_6835\]](#page-130-2) Existence of [ExecutionTimeConstraint](#page-129-0).[executionTimeType](#page-129-7)

[\[constr\\_6837\]](#page-96-1) Existence of [LatencyTimingConstraint](#page-94-1).[latencyConstraintType](#page-94-6)

Existence of [SynchronizationTimingConstraint](#page-91-0)[.](#page-91-1)

5

272 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[\[constr\\_6847\]](#page-99-7) Existence of [SynchronizationTimingConstraint](#page-91-0).[tolerance](#page-91-5)

[\[constr\\_6836\]](#page-130-3) Existence of [ExecutionTimeConstraint](#page-129-0).[executable](#page-129-2)

[\[constr\\_6838\]](#page-96-2) Existence of [LatencyTimingConstraint](#page-94-1).[maximum](#page-94-3) [\[constr\\_6839\]](#page-96-3) Existence of [LatencyTimingConstraint](#page-94-1).[minimum](#page-94-2) [constr\_6840] Existence of [LatencyTimingConstraint](#page-94-1).[nominal](#page-94-7) [\[constr\\_6841\]](#page-96-4) Existence of [LatencyTimingConstraint](#page-94-1).[scope](#page-94-5) [\[constr\\_6842\]](#page-113-6) Existence of [OffsetTimingConstraint](#page-113-0).[maximum](#page-113-4) [\[constr\\_6843\]](#page-113-7) Existence of [OffsetTimingConstraint](#page-113-0).[minimum](#page-113-3) [\[constr\\_6844\]](#page-113-8) Existence of [OffsetTimingConstraint](#page-113-0).[source](#page-113-1) [\[constr\\_6845\]](#page-113-9) Existence of [OffsetTimingConstraint](#page-113-0).[target](#page-113-2)

[synchronizationConstraintType](#page-91-1)

[\[constr\\_6848\]](#page-23-4) Existence of [VfbTiming](#page-23-0).[component](#page-23-2) [\[constr\\_6849\]](#page-26-4) Existence of [SystemTiming](#page-25-1).[system](#page-26-2)

[\[constr\\_6850\]](#page-27-5) Existence of [BswModuleTiming](#page-27-2).[behavior](#page-27-3)

[\[constr\\_6817\]](#page-145-2) Restricted usage of [TimingDescriptionEvent](#page-252-0).[clockReference](#page-252-4)

[\[constr\\_6818\]](#page-99-6) Existence of [EventTriggeringConstraint](#page-99-2).[event](#page-99-3) [\[constr\\_6819\]](#page-103-3) Existence of [PeriodicEventTriggering](#page-100-0).[jitter](#page-100-2)

[\[constr\\_6821\]](#page-104-5) Existence of [PeriodicEventTriggering](#page-100-0).[period](#page-100-1)

[\[constr\\_6830\]](#page-112-4) Existence of [ConfidenceInterval](#page-111-0).[lowerBound](#page-111-3) [\[constr\\_6831\]](#page-112-5) Existence of [ConfidenceInterval](#page-111-0).[propability](#page-111-4) [\[constr\\_6832\]](#page-112-6) Existence of [ConfidenceInterval](#page-111-0).[upperBound](#page-111-5)

[isPipeliningPermitted](#page-40-8) in [TimingDescriptionEventChain](#page-39-1)

**Number Heading**

[\[constr\\_6816\]](#page-145-1)

[\[constr\\_6846\]](#page-98-5)

Platform

4

[\[constr\\_6851\]](#page-28-2) Existence of [BswCompositionTiming](#page-27-0).[implementation](#page-28-1)

Existence of [ModeInBswInstanceRef](#page-37-0)[.](#page-37-1)

Existence of [ModeInSwcInstanceRef](#page-37-3)[.](#page-37-4)

[tdEventBswInternalBehaviorType](#page-72-1)

[\[constr\\_6861\]](#page-75-6) Existence of [TDEventBswModule](#page-74-1).[bswModuleEntry](#page-74-3)

[\[constr\\_6864\]](#page-64-7) Existence of [TDEventISignal](#page-64-2).[tdEventType](#page-64-5) [\[constr\\_6865\]](#page-64-8) Existence of [TDEventISignal](#page-64-2).[iSignal](#page-64-3)

[\[constr\\_6867\]](#page-66-5) Existence of [TDEventIPdu](#page-65-1).[tdEventType](#page-65-5)

[\[constr\\_6869\]](#page-66-7) Existence of [TDEventIPdu](#page-65-1).[physicalChannel](#page-65-4) [\[constr\\_6870\]](#page-67-3) Existence of [TDEventFrame](#page-66-1).[tdEventType](#page-67-2)

[\[constr\\_6872\]](#page-67-5) Existence of [TDEventFrame](#page-66-1).[physicalChannel](#page-67-1) [\[constr\\_6873\]](#page-69-4) Existence of [TDEventFrameEthernet](#page-68-0).[tdEventType](#page-68-2)

[\[constr\\_6874\]](#page-69-5) Existence of [TDHeaderIdRange](#page-69-1).[maxHeaderId](#page-69-2) [\[constr\\_6875\]](#page-69-6) Existence of [TDHeaderIdRange](#page-69-1).[minHeaderId](#page-69-3)

[\[constr\\_6876\]](#page-70-7) Existence of [TDEventCycleStart](#page-70-2).[cycleRepetition](#page-70-3) [\[constr\\_6877\]](#page-70-8) Existence of [TDEventFrClusterCycleStart](#page-70-4).[frCluster](#page-70-5) [\[constr\\_6878\]](#page-71-6) Existence of [TDEventTTCanCycleStart](#page-71-2).[ttCanCluster](#page-71-3) [\[constr\\_6879\]](#page-83-6) Existence of [TDEventOccurrenceExpression](#page-83-0).[formula](#page-83-5)

[operationArgumentInstance](#page-84-3)

[referencedTDEventSwc](#page-62-2)

[\[constr\\_6880\]](#page-84-4) Existence of [AutosarVariableInstance](#page-84-1).[variableInstance](#page-84-2)

Existence of [TDEventSwcInternalBehavior](#page-60-0)[.](#page-61-1)

[tdEventSwcInternalBehaviorType](#page-61-1) [\[constr\\_6883\]](#page-61-9) Existence of [TDEventSwcInternalBehavior](#page-60-0).[runnable](#page-60-1)

Existence of [AutosarOperationArgumentInstance](#page-84-0)[.](#page-84-3)

Existence of [TDEventSwcInternalBehaviorReference](#page-62-1)[.](#page-62-2)

5

273 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[\[constr\\_6868\]](#page-66-6) Existence of [TDEventIPdu](#page-65-1).[iPdu](#page-65-3)

[\[constr\\_6871\]](#page-67-4) Existence of [TDEventFrame](#page-66-1).[frame](#page-66-3)

[\[constr\\_6866\]](#page-65-7) Existence of [TDEventISignal](#page-64-2).[physicalChannel](#page-64-4)

[tdEventBswModeDeclarationType](#page-76-2)

[\[constr\\_6860\]](#page-75-5) Existence of [TDEventBswModule](#page-74-1).[tdEventBswModuleType](#page-74-2)

Existence of [TDEventBswModeDeclaration](#page-75-2)[.](#page-76-2)

[\[constr\\_6863\]](#page-76-5) Existence of [TDEventBswModeDeclaration](#page-75-2).[modeDeclaration](#page-75-3)

[\[constr\\_6856\]](#page-38-3) Existence of [ModeInSwcInstanceRef](#page-37-3).[contextPort](#page-37-5)

[contextModeDeclarationGroupPrototype](#page-37-1) [\[constr\\_6854\]](#page-37-8) Existence of [ModeInBswInstanceRef](#page-37-0).[targetModeDeclaration](#page-37-2)

[contextModeDeclarationGroupPrototype](#page-37-4)

[\[constr\\_6857\]](#page-38-4) Existence of [ModeInSwcInstanceRef](#page-37-3).[targetModeDeclaration](#page-38-1)

[\[constr\\_6859\]](#page-72-4) Existence of [TDEventBswInternalBehavior](#page-72-0).[bswModuleEntity](#page-72-2)

Existence of [TDEventBswInternalBehavior](#page-72-0)[.](#page-72-1)

[\[constr\\_6852\]](#page-29-4) Existence of [EcuTiming](#page-29-1).[ecuConfiguration](#page-29-2)

**Number Heading**

[\[constr\\_6853\]](#page-37-7)

[\[constr\\_6855\]](#page-38-2)

[\[constr\\_6858\]](#page-72-3)

[\[constr\\_6862\]](#page-76-4)

[\[constr\\_6881\]](#page-84-5)

[\[constr\\_6882\]](#page-61-8)

[\[constr\\_6884\]](#page-62-6)

Platform

4

[\[constr\\_6886\]](#page-51-9) Existence of [TDEventVfbReference](#page-51-2).[referencedTDEventVfb](#page-51-3)

[tdEventVariableDataPrototypeType](#page-53-2) [\[constr\\_6888\]](#page-53-7) Existence of [TDEventVariableDataPrototype](#page-52-1).[dataElement](#page-53-3) [\[constr\\_6889\]](#page-54-3) Existence of [TDEventOperation](#page-54-0).[tdEventOperationType](#page-54-1)

[\[constr\\_6892\]](#page-56-5) Existence of [TDEventModeDeclaration](#page-56-0).[modeDeclaration](#page-56-3)

[\[constr\\_6893\]](#page-57-5) Existence of [TDEventTrigger](#page-57-0).[tdEventTriggerType](#page-57-2)

[\[constr\\_6895\]](#page-41-4) Existence of [TimingDescriptionEventChain](#page-39-1).[response](#page-40-1) [\[constr\\_6896\]](#page-41-5) Existence of [TimingDescriptionEventChain](#page-39-1).[stimulus](#page-40-0) [\[constr\\_6897\]](#page-41-6) Existence of [TimingDescriptionEventChain](#page-39-1).[segment](#page-40-6) [\[constr\\_6898\]](#page-107-6) Existence of [ConcretePatternEventTriggering](#page-105-1).[offset](#page-106-3)

Existence of [TDEventVariableDataPrototype](#page-52-1)[.](#page-53-2)

[\[constr\\_6891\]](#page-56-4) Existence of [TDEventModeDeclaration](#page-56-0).[tdEventModeDeclarationType](#page-56-2)

**Table G.17: Added Constraints in R22-11**

**Table G.18: Changed Constraints in R22-11**

274 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**Number Heading**

[\[constr\\_6887\]](#page-53-6)

[\[constr\\_6885\]](#page-51-8) Existence of [TDEventVfbPort](#page-51-1).[isExternal](#page-51-4)

[\[constr\\_6890\]](#page-54-4) Existence of [TDEventOperation](#page-54-0).[operation](#page-54-2)

[\[constr\\_6894\]](#page-58-3) Existence of [TDEventTrigger](#page-57-0).[trigger](#page-57-3)

[\[constr\\_6899\]](#page-38-5) Existence of [ModeInSwcInstanceRef](#page-37-3).[base](#page-37-6)

[\[constr\\_4559\]](#page-49-7) Restriction of [TimingDescriptionEvent](#page-252-0).[category](#page-230-1)

[\[constr\\_4560\]](#page-41-2) Restriction of [TimingDescriptionEventChain](#page-39-1).[category](#page-230-1)

<span id="page-273-0"></span>**G.9.5 Changed Constraints in R22-11**

<span id="page-273-1"></span>**G.9.6 Deleted Constraints in R22-11**

**Number Heading**

none

Platform

<span id="page-274-0"></span>**G.10 Change History of this document according to AUTOSAR**

[\[TPS\\_TIMEX\\_00129\]](#page-125-6) Representation of the root in a Hierarchical Execution Order Constraint

**Table G.19: Added Specification Items in R23-11**

**Table G.20: Changed Specification Items in R23-11**

[TPS\_TIMEX\_00126] Representation of an SL-LET interval in a [TimingDescriptionEvent](#page-252-0)

**Table G.21: Deleted Specification Items in R23-11**

275 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**Release R23-11**

**Number Heading**

**Number Heading**

**Number Heading**

<span id="page-274-1"></span>**G.10.1 Added Specification Items in R23-11**

[\[TPS\\_TIMEX\\_00127\]](#page-151-4) [SystemTiming](#page-25-1) of classic platform software clusters

[\[TPS\\_TIMEX\\_00066\]](#page-155-3) Purpose of [TDCpSoftwareClusterMappingSet](#page-155-1) [\[TPS\\_TIMEX\\_00067\]](#page-156-4) Purpose of [TDCpSoftwareClusterMapping](#page-156-0)

[\[TPS\\_TIMEX\\_00115\]](#page-144-4) Representation of an SL-LET interval release [\[TPS\\_TIMEX\\_00116\]](#page-144-5) Representation of an SL-LET interval terminate

[\[TPS\\_TIMEX\\_00068\]](#page-157-2) Purpose of [TDCpSoftwareClusterResourceMapping](#page-157-1)

[\[TPS\\_TIMEX\\_00128\]](#page-142-3) Default [letDataExchangeParadigm](#page-118-9)

<span id="page-274-2"></span>**G.10.2 Changed Specification Items in R23-11**

[\[TPS\\_TIMEX\\_00005\]](#page-114-5) Semantics of an [AgeConstraint](#page-114-0) [\[TPS\\_TIMEX\\_00009\]](#page-20-2) Optionality of Timing Extensions

<span id="page-274-3"></span>**G.10.3 Deleted Specification Items in R23-11**

[TPS\_TIMEX\_00040] Blueprinting [VfbTiming](#page-23-0)

[TPS\_TIMEX\_00037] [TimingConstraint](#page-252-1) is a Traceable

Platform

<span id="page-275-0"></span>**G.10.4 Added Constraints in R23-11**

[portPrototypeBlueprint](#page-51-5)

[\[constr\\_6901\]](#page-73-3) Existence of [TDEventBsw](#page-250-0).[bswModuleDescription](#page-250-1)

[\[constr\\_6912\]](#page-134-2) Mandatory specification of LET interval **recurrence** [\[constr\\_6913\]](#page-141-3) Restriction on [RTEEvent](#page-237-2)s used in an LET interval [\[constr\\_6914\]](#page-115-1) Restriction of the [port](#page-51-6) context of an [AgeConstraint](#page-114-0)

[\[constr\\_6915\]](#page-64-9) Affinity of [ISignal](#page-226-0) in [TDEventISignal](#page-64-2) [\[constr\\_6916\]](#page-67-6) Affinity of [Frame](#page-223-0) in [TDEventFrame](#page-66-1) [\[constr\\_6917\]](#page-65-8) Affinity of [IPdu](#page-225-0) in [TDEventIPdu](#page-65-1)

[\[constr\\_4504\]](#page-114-6) Restriction of the [scope](#page-114-2) of an [AgeConstraint](#page-114-0)

Execution Order Constraint

[TimingDescriptionEvent](#page-252-0)

[TimingDescriptionEvent](#page-252-0)

[\[constr\\_4508\]](#page-59-6) Existence of [TDEventVfbPort](#page-51-1).[portPrototypeBlueprint](#page-51-5)

Restriction of [ExecutionOrderConstraint](#page-117-0)[.](#page-117-5)

[permitMultipleReferencesToEE](#page-117-5)

<span id="page-275-1"></span>**G.10.5 Changed Constraints in R23-11**

[letInterval](#page-118-8)

intervals

LET intervals

**Number Heading**

[\[constr\\_4523\]](#page-125-3)

[\[constr\\_4547\]](#page-122-2)

[\[constr\\_4554\]](#page-141-2)

[\[constr\\_4561\]](#page-152-1)

[\[constr\\_4562\]](#page-152-2)

[\[constr\\_4563\]](#page-156-5)

[\[constr\\_4564\]](#page-157-3)

[\[constr\\_4565\]](#page-157-4)

Dual existence of [TDEventVfb](#page-50-1).[port](#page-51-6) and [TDEventVfb](#page-50-1)[.](#page-51-5)

[\[constr\\_6907\]](#page-129-9) Restriction of [EOCExecutableEntityRefGroup](#page-118-2).[triggeringEvent](#page-119-7)

[\[constr\\_6909\]](#page-126-1) Singleton [ROOT\\_GROUP](#page-125-0) in a Hierarchical Execution Order Constraint

[\[constr\\_6906\]](#page-40-9) Conformity of [stimulus](#page-40-0) and [response](#page-40-1) in a [TimingDescriptionEventChain](#page-39-1)

[\[constr\\_6908\]](#page-143-1) Restriction of [EOCExecutableEntityRefGroup](#page-118-2).[letDataExchangeParadigm](#page-118-9)

**Table G.22: Added Constraints in R23-11**

Restriction of [maxCycleRepetitions](#page-118-7) and [maxSlotsPerCycle](#page-119-4) to Repetitive

Restriction of the referenced [TimingDescriptionEventChain](#page-39-1) for a

[TDCpSoftwareClusterMapping](#page-156-0) shall reference only dispatchers or LET

[TDCpSoftwareClusterResourceMapping](#page-157-1) shall reference only dispatchers or

Usage of the category value [DISPATCH\\_ENTRY\\_POINT](#page-151-2) in

Usage of the category value [DISPATCH\\_EXIT\\_POINT](#page-151-3) in

Consistency of [TDCpSoftwareClusterMapping](#page-156-0) and

5

276 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

[TDCpSoftwareClusterResourceMapping](#page-157-1)

[\[constr\\_6910\]](#page-126-2) Referencing **from** a [ROOT\\_GROUP](#page-125-0) in a Hierarchical Execution Order Constraint [\[constr\\_6911\]](#page-126-3) Referencing **to** a [ROOT\\_GROUP](#page-125-0) in a Hierarchical Execution Order Constraint

**Number Heading**

[\[constr\\_6900\]](#page-59-7)

Platform

4

**Table G.23: Changed Constraints in R23-11**

[\[constr\\_4567\]](#page-156-6) Reference [provider](#page-156-2) of [TDCpSoftwareClusterMapping](#page-156-0) [\[constr\\_4568\]](#page-156-7) Reference [requestor](#page-156-3) of [TDCpSoftwareClusterMapping](#page-156-0)

[constr\_4501] Application rule for the occurrence expression in [TDEventComplex](#page-77-1)

[constr\_4555] Usage of the category value [LET\\_RELEASE](#page-49-2) in [TimingDescriptionEvent](#page-252-0) [constr\_4556] Usage of the category value [LET\\_TERMINATE](#page-49-3) in [TimingDescriptionEvent](#page-252-0)

[constr\_4566] [SystemTiming](#page-25-1) describing timing of software clusters and category of [System](#page-248-0)

**Table G.24: Deleted Constraints in R23-11**

277 of 277 Document ID 411: AUTOSAR\_CP\_TPS\_TimingExtensions

**Number Heading**

**Number Heading**

<span id="page-276-0"></span>**G.10.6 Deleted Constraints in R23-11**

[constr\_4509] Only [VfbTiming](#page-23-0) shall be a Blueprint [constr\_4524] Referencing [TimingDescriptionEvent](#page-252-0)

[constr\_4558] Applicability of LET semantics

[constr\_4553] Usage of optional attribute [ignoreOrderAllowed](#page-117-7)

[constr\_4557] Usage of the category value [LET\\_INTERVAL](#page-40-3) in [TimingDescriptionEventChain](#page-39-1)

[constr\_6840] Existence of [LatencyTimingConstraint](#page-94-1).[nominal](#page-94-7)

Platform