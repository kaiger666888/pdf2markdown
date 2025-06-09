**Document Title** Specification of Timing

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 411

Extensions

**Document Change History**

1 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

• Added SL-LET feature • Rework document structure

[orderedElement](#page-127-1)

incorrect captions

• Corrected spelling errors and

• Added support for AUTOSAR

Classic Platform Flexibility

Software Clusters and AUTOSAR

• Removed some obsolete elements • Corrected description of the attribute [ExecutionOrderConstraint](#page-127-0)[.](#page-127-1)

• Replaced the verb "must" by the verb

terminology, and removed empty

[TDEventFrameEthernet](#page-71-0) to be consistent with changes applied to

Expression Language for Timing Events" to improve understanding of

the purpose of complex timing description event, as well as the

• Changed Document Status from

• Added element [Synchroniza](#page-122-0)[tionPointConstraint](#page-122-0) • Removed constraint constr\_4535

[BswCompositionTiming](#page-31-0)

• Editorial changes in chapter 6 and 7.

• Added support for conditional timing • Added support for timing constraints

for Ethernet communications • Added timing function to support

• Minor corrections / clarifications /

• Minor corrections and editorial

• Added appendices C and D

editorial changes; For details please refer to the ChangeDocumentation

• Added support for Logical Execution

ethernet communications. • Corrected splitkey definition in

• Revised section "Occurrence

"shall" according to TPS\_STDT\_00053. • Corrected spelling errors,

• Changed attributes of

[timingResource](#page-278-0).

timing functions.

Final to published

from specification. • Added element

mode dependency

changes

2 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Time

pages

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Added the capability in Execution Order Constraint to reference RTE

• Added description about how to

• Minor corrections / clarifications /

refer to the BWCStatement

• Revised the entire contents of chapter "Application Notes"

"Repetitive Execution Order

removed ambiguities in the

Triggering Constraint.

editorial changes; For details please

• Applied editorial changes to section

• Clarified the semantics of jitter and

description of the Periodic Event

• Added AUTOSAR constraints in order to ensure specification of consistent Execution Order

• Added capability to specify logical successor relationships between runnable entities and groups of

functions from "ARTE" to "TIMEX" in

• Changed the prefix of timing

order to be consistent with the AUTOSAR standard definitions. • Clarified the use of event types in the various timing views defined in the

and BSW Events

specify time sets

Constraint"

Constraints.

runnable entities.

specification.

3 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Applied editorial changes in order to

comprehensibility of the contents of

[TDEventTrigger](#page-62-0) and extended [TDEventSwcInternalBehav](#page-65-0)[iorTypeEnum](#page-65-0) to indicate variable

• Extended the capability of [Synchro](#page-116-0)[nizationTimingConstraint](#page-116-0) to reference timing description events

[ExecutionOrderConstraint](#page-127-0) to specify hierarchical and repetitive

timing description events in existing timing models and to support reuse

access of runnable entities

• Revised and extended the

execution order constraints • Added the capability to specify blueprints of [VfbTiming](#page-26-0)s • Added capabilities to reference

of timing models, as well as AUTOSAR methodology

[AgeConstraint](#page-115-0) and

language for

and [SwcTiming](#page-27-0)

• Improved

• Added new timing constraint types

[ExecutionTimeConstraint](#page-138-0) • Added occurrence expression

[TimingDescriptionEvent](#page-275-0)s

[TDEventModeDeclaration](#page-60-0),

• Dropped InstanceRefs and

[OffsetTimingConstraint](#page-124-0) • Parameterize the observable event 'FlexRayClusterCycleStart' by defining the cycle repetition

[sitionInstanceRef](#page-243-0) • Restricted the semantics of

[BurstPatternEventTriggering](#page-104-0)

replaced with [ComponentInCompo-](#page-243-0)

[ExecutionOrderConstraint](#page-127-0) and

improve readability and

• Added VFB event type

the document

capabilities of

2013-03-15 4.1.1

2011-12-22 4.0.3

2011-04-15 4.0.2

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

4 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Initial Release

5 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

2009-12-18 4.0.1

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-13-0) 14

[2 Fundamentals](#page-21-0) 22

[3 Modeling](#page-23-0) 24

[3.1 TimingExtensions](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [3.1.1 VfbTiming](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.1.2 SwcTiming](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.1.3 SystemTiming](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.1.4 BswModuleTiming and BswCompositionTiming](#page-29-0) . . . . . . . . 30 [3.1.4.1 BswModuleTiming](#page-29-1) . . . . . . . . . . . . . . . . . . . 30 [3.1.4.2 BswCompositionTiming](#page-30-0) . . . . . . . . . . . . . . . . 31 [3.1.5 EcuTiming](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.2 Formal specification of timing behavior](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [3.3 Specifying Time Sets](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.3.1 Example](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.4 Timing Conditions](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [3.5 TimingDescription](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [3.5.1 TimingDescriptionEventChain](#page-45-0) . . . . . . . . . . . . . . . . . 46 [3.5.1.1 Segments](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [3.5.1.2 Approach](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . 48 [3.5.1.3 Patterns](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [3.5.2 TimingDescriptionEvent](#page-53-0) . . . . . . . . . . . . . . . . . . . . . 54 [3.5.2.1 TDEventVfb](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [3.5.2.2 TDEventSwcInternalBehavior](#page-63-0) . . . . . . . . . . . . . 64 [3.5.2.3 TDEventCom](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . 67 [3.5.2.4 TDEventBswInternalBehavior/TDEventBsw](#page-74-0) . . . . . 75 [3.5.2.5 TDEventComplex](#page-78-0) . . . . . . . . . . . . . . . . . . . . 79 [3.5.2.6 TDEventSLLET](#page-79-0) . . . . . . . . . . . . . . . . . . . . . 80 [3.5.2.7 Occurrence Expression Language for Timing Events](#page-81-0) 82 [3.5.2.8 Occurrence Expression Language Syntax](#page-87-0) . . . . . . 88 [3.5.2.9 Time Base Referencing for Timing Description Events](#page-91-0) 92

[3.6 TimingConstraint](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [3.6.1 EventTriggeringConstraint](#page-93-0) . . . . . . . . . . . . . . . . . . . . 94 [3.6.1.1 PeriodicEventTriggering](#page-94-0) . . . . . . . . . . . . . . . . 95 [3.6.1.2 SporadicEventTriggering](#page-99-0) . . . . . . . . . . . . . . . . 100

7 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[1.1 Overview](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.2 Terms and Abbreviations](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.3 Glossary of terms](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.4 Template implications](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [1.5 Scope](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [1.6 Imposition Times of Constraints](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17 [1.7 Document Conventions](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [1.8 Requirements Traceability](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20

**Contents**

[3.6.1.3 ConcretePatternEventTriggering](#page-101-0) . . . . . . . . . . . 102 [3.6.1.4 BurstPatternEventTriggering](#page-104-1) . . . . . . . . . . . . . . 105 [3.6.1.5 ArbitraryEventTriggering](#page-108-0) . . . . . . . . . . . . . . . . 109 [3.6.2 LatencyTimingConstraint](#page-110-0) . . . . . . . . . . . . . . . . . . . . 111 [3.6.3 AgeConstraint](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [3.6.4 SynchronizationTimingConstraint](#page-115-1) . . . . . . . . . . . . . . . 116 [3.6.4.1 SynchronizationTimingConstraint on Event Chains](#page-118-0) . 119 [3.6.4.2 SynchronizationTimingConstraint on Events](#page-120-0) . . . . . 121 [3.6.5 SynchronizationPointConstraint](#page-122-1) . . . . . . . . . . . . . . . . 123 [3.6.6 OffsetTimingConstraint](#page-123-0) . . . . . . . . . . . . . . . . . . . . . 124 [3.6.7 ExecutionOrderConstraint](#page-124-1) . . . . . . . . . . . . . . . . . . . . 125 [3.6.7.1 Ordinary Execution Order Constraint](#page-131-0) . . . . . . . . . 132 [3.6.7.2 Hierarchical Execution Order Constraint](#page-133-0) . . . . . . . 134 [3.6.7.3 Repetitive Execution Order Constraint](#page-134-0) . . . . . . . . 135 [3.6.8 ExecutionTimeConstraint](#page-137-0) . . . . . . . . . . . . . . . . . . . . 138 [3.6.9 Traceability of Constraints](#page-139-0) . . . . . . . . . . . . . . . . . . . . 140 [3.7 Logical Execution Time](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [3.7.1 Modeling of Logical Execution Time](#page-140-1) . . . . . . . . . . . . . . 141 [3.7.1.1 Duration and Recurrence](#page-142-0) . . . . . . . . . . . . . . . 143 [3.7.2 Relation between LET Intervals](#page-143-0) . . . . . . . . . . . . . . . . 144 [3.7.3 Specifying Executable Entities Cluster](#page-148-0) . . . . . . . . . . . . . 149 [3.7.4 Mapping Executable Entities Cluster to LET Interval](#page-149-0) . . . . . 150 [3.7.5 Ignoring Execution Order](#page-151-0) . . . . . . . . . . . . . . . . . . . . 152 [3.8 System Level Logical Execution Time](#page-152-0) . . . . . . . . . . . . . . . . . . . 153 [3.8.1 Modeling of System Level Logical Execution Time](#page-152-1) . . . . . . 153 [3.8.1.1 Duration and Recurrence](#page-154-0) . . . . . . . . . . . . . . . 155 [3.8.1.2 Execution Order](#page-154-1) . . . . . . . . . . . . . . . . . . . . 155 [3.8.2 Logical Execution Time Zones](#page-155-0) . . . . . . . . . . . . . . . . . 156 [3.8.2.1 Zone Clock](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . 157 [3.8.2.2 Zone Clock Accuracy](#page-157-0) . . . . . . . . . . . . . . . . . . 158

[3.9 Software Cluster](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 [3.9.1 Specifying a Dispatcher](#page-160-0) . . . . . . . . . . . . . . . . . . . . . 161 [3.9.2 Specifying Timing Parameters of a Dispatcher](#page-162-0) . . . . . . . . 163 [3.9.3 Mapping Executable Entities to a Dispatcher](#page-163-0) . . . . . . . . . 164 [3.9.4 Mappings between Software Clusters](#page-163-1) . . . . . . . . . . . . . 164 [3.9.5 Example](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [3.10 Blueprinting](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 169 [3.11 Methodology](#page-170-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171

[4 Application Notes](#page-171-0) 172

8 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[4.1 Component integration](#page-171-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [4.1.1 VFB view](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 173 [4.1.2 ECU view](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 174 [4.2 Engine control](#page-173-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 174 [4.2.1 Overview](#page-173-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 174 [4.2.2 Timing Requirements](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . 175

[4.2.3 Formal description of timing constraints in VFB View](#page-175-0) . . . . . 176 [4.2.3.1 Requirement 1](#page-175-1) . . . . . . . . . . . . . . . . . . . . . 176 [4.2.3.2 Requirement 2](#page-176-0) . . . . . . . . . . . . . . . . . . . . . 177 [4.2.3.3 Requirement 3](#page-177-0) . . . . . . . . . . . . . . . . . . . . . 178 [4.2.4 Formal description of timing constraints in ECU View](#page-178-0) . . . . 179 [4.2.4.1 Requirement 4](#page-178-1) . . . . . . . . . . . . . . . . . . . . . 179 [4.2.5 Formal description of timing constraints in SW-C View](#page-179-0) . . . . 180 [4.2.5.1 Requirement 5](#page-179-1) . . . . . . . . . . . . . . . . . . . . . 180

[4.3 Describing and Constraining Sensor and Actuator Timing](#page-180-0) . . . . . . . 181 [4.3.1 External Event of a Sensor accessed via S/R](#page-180-1) . . . . . . . . . 181 [4.3.2 External Event of an Actuator accessed via S/R](#page-181-0) . . . . . . . 182 [4.3.3 External Event of a Sensor accessed via C/S](#page-181-1) . . . . . . . . . 182 [4.3.4 External Event of an Actuator accessed via C/S](#page-181-2) . . . . . . . 182 [4.3.5 Considering hardware I/O latency of EventChains at VFB-level](#page-182-0) 183 [4.3.5.1 Input latency](#page-182-1) . . . . . . . . . . . . . . . . . . . . . . 183 [4.3.5.2 Output latency](#page-182-2) . . . . . . . . . . . . . . . . . . . . . 183 [4.3.6 Constraining Input or Output Latency](#page-182-3) . . . . . . . . . . . . . 183

[A Examples](#page-183-0) 184

[A.1 Timing Sets](#page-183-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 184 [A.1.1 Timing Sets - SWC description](#page-183-2) . . . . . . . . . . . . . . . . . 184 [A.1.2 Timing Sets - Timing descriptions](#page-184-0) . . . . . . . . . . . . . . . 185 [A.1.3 Timing Sets - Timing description variations](#page-187-0) . . . . . . . . . . 188 [A.2 Logical Execution Time](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 189 [A.2.1 Logical Execution Time - Timing descriptions](#page-188-1) . . . . . . . . . 189 [A.2.2 Logical Execution Time - Timing constraints - Latency Timing](#page-188-2) 189 [A.2.3 Logical Execution Time - Timing constraints - Event Triggering](#page-188-3) 189

[A.2.4 Logical Execution Time - Timing constraints - Event Trigger-](#page-189-0)

[A.2.5 Logical Execution Time - Timing constraints - Offset Timing -](#page-190-0)

[A.2.6 Logical Execution Time - Timing constraints - Offset Timing -](#page-190-1)

[A.2.7 Logical Execution Time - Timing constraints - Offset Timing -](#page-191-0)

[A.2.8 Logical Execution Time - Timing constraints - Offset Timing -](#page-192-0)

[A.5.2 Timing Description Event Occurrence - Filter Expression in](#page-205-2)

9 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[A.2.9 Logical Execution Time - Timing constraints - Execution Order](#page-193-0) 194 [A.3 Software Cluster](#page-194-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 195 [A.3.1 Software Cluster - Timing descriptions](#page-194-1) . . . . . . . . . . . . . 195 [A.4 System Level Logical Execution Time](#page-201-0) . . . . . . . . . . . . . . . . . . . 202 [A.4.1 System Level Logical Execution Time](#page-201-1) . . . . . . . . . . . . . 202 [A.5 Timing Description Event Occurrence](#page-205-0) . . . . . . . . . . . . . . . . . . . 206 [A.5.1 Timing Description Event Occurrence - Filter Expression](#page-205-1) . . 206

[ing - Gap](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 190

[Without](#page-190-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 191

[With](#page-190-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 191

[Arbitrary](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 192

[Arbitrary Overlap](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . . . . 193

[ARXML](#page-205-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 206

[A.5.3 Timing Description Event Occurrence - Grammar](#page-207-0) . . . . . . 208 [A.6 Application Notes](#page-207-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 208 [A.6.1 Application Notes - VFB Elements](#page-207-2) . . . . . . . . . . . . . . . 208 [A.6.2 Application Notes - VFB Timing - Latency Constraints](#page-210-0) . . . . 211 [A.6.3 Application Notes - VFB Timing - Execution Order Constraints](#page-212-0) 213 [A.6.4 Application Notes - COM Frame Timing](#page-213-0) . . . . . . . . . . . . 214

[A.6.5 Application Notes - COM Frame Timing - Timing Description](#page-213-1)

[B Mentioned Class Tables](#page-228-0) 229

[C Splitable Elements in the Scope of this Document](#page-280-0) 281

[D Variation Points in the Scope of this Document](#page-281-0) 282

[E Change History](#page-282-0) 283

10 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[E.1 Change History of this document according to AUTOSAR Release R4.0.12](#page-282-1)83 [E.1.1 Added Traceables in Release R4.0.1](#page-282-2) . . . . . . . . . . . . . . 283 [E.1.2 Changed Traceables in Release R4.0.1](#page-282-3) . . . . . . . . . . . . 283 [E.1.3 Deleted Traceables in Release R4.0.1](#page-282-4) . . . . . . . . . . . . . 283 [E.1.4 Added Constraints in Release R4.0.1](#page-282-5) . . . . . . . . . . . . . 283 [E.1.5 Changed Constraints in Release R4.0.1](#page-282-6) . . . . . . . . . . . . 283 [E.1.6 Deleted Constraints in Release R4.0.1](#page-282-7) . . . . . . . . . . . . 283 [E.2 Change History of this document according to AUTOSAR Release R4.0.22](#page-283-0)84 [E.2.1 Added Traceables in Release R4.0.2](#page-283-1) . . . . . . . . . . . . . . 284 [E.2.2 Changed Traceables in Release R4.0.2](#page-283-2) . . . . . . . . . . . . 284 [E.2.3 Deleted Traceables in Release R4.0.2](#page-283-3) . . . . . . . . . . . . . 284 [E.2.4 Added Constraints in Release R4.0.2](#page-283-4) . . . . . . . . . . . . . 284 [E.2.5 Changed Constraints in Release R4.0.2](#page-283-5) . . . . . . . . . . . . 284 [E.2.6 Deleted Constraints in Release R4.0.2](#page-283-6) . . . . . . . . . . . . 284 [E.3 Change History of this document according to AUTOSAR Release R4.0.32](#page-283-7)84 [E.3.1 Added Traceables in Release R4.0.3](#page-283-8) . . . . . . . . . . . . . . 284 [E.3.2 Changed Traceables in Release R4.0.3](#page-284-0) . . . . . . . . . . . . 285 [E.3.3 Deleted Traceables in Release R4.0.3](#page-284-1) . . . . . . . . . . . . . 285 [E.3.4 Added Constraints in Release R4.0.3](#page-285-0) . . . . . . . . . . . . . 286 [E.3.5 Changed Constraints in Release R4.0.3](#page-285-1) . . . . . . . . . . . . 286 [E.3.6 Deleted Constraints in Release R4.0.3](#page-285-2) . . . . . . . . . . . . 286 [E.4 Change History of this document according to AUTOSAR Release R4.1.12](#page-285-3)86 [E.4.1 Added Traceables in Release R4.1.1](#page-285-4) . . . . . . . . . . . . . . 286 [E.4.2 Changed Traceables in Release R4.1.1](#page-285-5) . . . . . . . . . . . . 286

[A.6.6 Application Notes - COM Frame Timing - Latency Constraint](#page-214-0) 215 [A.7 Application Notes - Engine Control](#page-214-1) . . . . . . . . . . . . . . . . . . . . 215 [A.7.1 Application Notes - Engine Control - Requirement 1](#page-214-2) . . . . . 215 [A.7.2 Application Notes - Engine Control - Requirement 2](#page-218-0) . . . . . 219 [A.7.3 Application Notes - Engine Control - Requirement 3](#page-220-0) . . . . . 221 [A.7.4 Application Notes - Engine Control - Requirement 4](#page-223-0) . . . . . 224 [A.7.5 Application Notes - Engine Control - Requirement 5](#page-225-0) . . . . . 226

[Event Chain](#page-213-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 214

[E.4.3 Deleted Traceables in Release R4.1.1](#page-286-0) . . . . . . . . . . . . . 287 [E.4.4 Added Constraints in Release R4.1.1](#page-286-1) . . . . . . . . . . . . . 287 [E.4.5 Changed Constraints in Release R4.1.1](#page-286-2) . . . . . . . . . . . . 287 [E.4.6 Deleted Constraints in Release R4.1.1](#page-287-0) . . . . . . . . . . . . 288 [E.5 Change History of this document according to AUTOSAR Release R4.1.22](#page-287-1)88 [E.5.1 Added Traceables in Release R4.1.2](#page-287-2) . . . . . . . . . . . . . . 288 [E.5.2 Changed Traceables in Release R4.1.2](#page-287-3) . . . . . . . . . . . . 288 [E.5.3 Deleted Traceables in Release R4.1.2](#page-287-4) . . . . . . . . . . . . . 288 [E.5.4 Added Constraints in Release R4.1.2](#page-287-5) . . . . . . . . . . . . . 288 [E.5.5 Changed Constraints in Release R4.1.2](#page-288-0) . . . . . . . . . . . . 289 [E.5.6 Deleted Constraints in Release R4.1.2](#page-288-1) . . . . . . . . . . . . 289 [E.6 Change History of this document according to AUTOSAR Release R4.1.32](#page-288-2)89 [E.6.1 Added Traceables in Release R4.1.3](#page-288-3) . . . . . . . . . . . . . . 289 [E.6.2 Changed Traceables in Release R4.1.3](#page-288-4) . . . . . . . . . . . . 289 [E.6.3 Deleted Traceables in Release R4.1.3](#page-288-5) . . . . . . . . . . . . . 289 [E.6.4 Added Constraints in Release R4.1.3](#page-288-6) . . . . . . . . . . . . . 289 [E.6.5 Changed Constraints in Release R4.1.3](#page-288-7) . . . . . . . . . . . . 289 [E.6.6 Deleted Constraints in Release R4.1.3](#page-288-8) . . . . . . . . . . . . 289 [E.7 Change History of this document according to AUTOSAR Release R4.2.12](#page-289-0)90 [E.7.1 Added Traceables in Release R4.2.1](#page-289-1) . . . . . . . . . . . . . . 290 [E.7.2 Changed Traceables in Release R4.2.1](#page-289-2) . . . . . . . . . . . . 290 [E.7.3 Deleted Traceables in Release R4.2.1](#page-289-3) . . . . . . . . . . . . . 290 [E.7.4 Added Constraints in Release R4.2.1](#page-289-4) . . . . . . . . . . . . . 290 [E.7.5 Changed Constraints in Release R4.2.1](#page-289-5) . . . . . . . . . . . . 290 [E.7.6 Deleted Constraints in Release R4.2.1](#page-290-0) . . . . . . . . . . . . 291 [E.8 Change History of this document according to AUTOSAR Release R4.2.22](#page-290-1)91 [E.8.1 Added Traceables in Release R4.2.2](#page-290-2) . . . . . . . . . . . . . . 291 [E.8.2 Changed Traceables in Release R4.2.2](#page-290-3) . . . . . . . . . . . . 291 [E.8.3 Deleted Traceables in Release R4.2.2](#page-290-4) . . . . . . . . . . . . . 291 [E.8.4 Added Constraints in Release R4.2.2](#page-290-5) . . . . . . . . . . . . . 291 [E.8.5 Changed Constraints in Release R4.2.2](#page-290-6) . . . . . . . . . . . . 291 [E.8.6 Deleted Constraints in Release R4.2.2](#page-291-0) . . . . . . . . . . . . 292 [E.9 Change History of this document according to AUTOSAR Release R4.3.02](#page-291-1)92 [E.9.1 Added Traceables in Release R4.3.0](#page-291-2) . . . . . . . . . . . . . . 292 [E.9.2 Changed Traceables in Release R4.3.0](#page-291-3) . . . . . . . . . . . . 292 [E.9.3 Added Constraints in Release R4.3.0](#page-291-4) . . . . . . . . . . . . . 292 [E.9.4 Changed Constraints in Release R4.3.0](#page-291-5) . . . . . . . . . . . . 292 [E.9.5 Deleted Constraints in Release R4.3.0](#page-291-6) . . . . . . . . . . . . 292 [E.10 Change History of this document according to AUTOSAR Release R4.3.12](#page-292-0)93 [E.10.1 Added Traceables in Release R4.3.1](#page-292-1) . . . . . . . . . . . . . . 293 [E.10.2 Changed Traceables in Release R4.3.1](#page-292-2) . . . . . . . . . . . . 293 [E.10.3 Added Constraints in Release R4.3.1](#page-292-3) . . . . . . . . . . . . . 293 [E.10.4 Changed Constraints in Release R4.3.1](#page-292-4) . . . . . . . . . . . . 293 [E.10.5 Deleted Constraints in Release R4.3.1](#page-292-5) . . . . . . . . . . . . 293 [E.11 Change History of this document according to AUTOSAR Release R4.4.02](#page-292-6)93 [E.11.1 Added Traceables in Release R4.4.0](#page-292-7) . . . . . . . . . . . . . . 293

11 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[E.11.2 Changed Traceables in Release R4.4.0](#page-293-0) . . . . . . . . . . . . 294 [E.11.3 Added Constraints in Release R4.4.0](#page-293-1) . . . . . . . . . . . . . 294 [E.11.4 Changed Constraints in Release R4.4.0](#page-293-2) . . . . . . . . . . . . 294 [E.11.5 Deleted Constraints in Release R4.4.0](#page-293-3) . . . . . . . . . . . . 294

[R19-11](#page-293-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 294 [E.12.1 Added Traceables in Release 19-11](#page-293-5) . . . . . . . . . . . . . . 294 [E.12.2 Changed Traceables in Release 19-11](#page-293-6) . . . . . . . . . . . . . 294 [E.12.3 Added Constraints in Release 19-11](#page-294-0) . . . . . . . . . . . . . . 295 [E.12.4 Changed Constraints in Release 19-11](#page-294-1) . . . . . . . . . . . . 295 [E.12.5 Deleted Constraints in Release 19-11](#page-294-2) . . . . . . . . . . . . . 295

[R20-11](#page-294-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 295 [E.13.1 Added Traceables in R20-11](#page-294-4) . . . . . . . . . . . . . . . . . . 295 [E.13.2 Changed Traceables in R20-11](#page-294-5) . . . . . . . . . . . . . . . . . 295 [E.13.3 Deleted Traceables in R20-11](#page-294-6) . . . . . . . . . . . . . . . . . 295 [E.13.4 Added Constraints in R20-11](#page-294-7) . . . . . . . . . . . . . . . . . . 295 [E.13.5 Changed Constraints in R20-11](#page-295-0) . . . . . . . . . . . . . . . . 296 [E.13.6 Deleted Constraints in R20-11](#page-295-1) . . . . . . . . . . . . . . . . . 296

[R21-11](#page-295-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 296 [E.14.1 Added Traceables in R21-11](#page-295-3) . . . . . . . . . . . . . . . . . . 296 [E.14.2 Changed Traceables in R21-11](#page-297-0) . . . . . . . . . . . . . . . . . 298 [E.14.3 Deleted Traceables in R21-11](#page-297-1) . . . . . . . . . . . . . . . . . 298 [E.14.4 Added Constraints in R21-11](#page-297-2) . . . . . . . . . . . . . . . . . . 298 [E.14.5 Changed Constraints in R21-11](#page-300-0) . . . . . . . . . . . . . . . . 301 [E.14.6 Deleted Constraints in R21-11](#page-300-1) . . . . . . . . . . . . . . . . . 301

[R22-11](#page-300-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 301 [E.15.1 Added Traceables in R22-11](#page-300-3) . . . . . . . . . . . . . . . . . . 301 [E.15.2 Changed Traceables in R22-11](#page-301-0) . . . . . . . . . . . . . . . . . 302 [E.15.3 Deleted Traceables in R22-11](#page-301-1) . . . . . . . . . . . . . . . . . 302 [E.15.4 Added Constraints in R22-11](#page-301-2) . . . . . . . . . . . . . . . . . . 302 [E.15.5 Changed Constraints in R22-11](#page-304-0) . . . . . . . . . . . . . . . . 305 [E.15.6 Deleted Constraints in R22-11](#page-304-1) . . . . . . . . . . . . . . . . . 305

[E.12 Change History of this document according to AUTOSAR Release](#page-293-4)

[E.13 Change History of this document according to AUTOSAR Release](#page-294-3)

[E.14 Change History of this document according to AUTOSAR Release](#page-295-2)

[E.15 Change History of this document according to AUTOSAR Release](#page-300-2)

12 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**References**

<span id="page-12-0"></span>[1] Meta Model

<span id="page-12-1"></span>[2] Glossary

AUTOSAR\_MMOD\_MetaModel

AUTOSAR\_TR\_Glossary

<span id="page-12-3"></span>[4] Standardization Template

<span id="page-12-5"></span>[6] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-12-9"></span>[10] System Template

<span id="page-12-6"></span>[7] Generic Structure Template

<span id="page-12-2"></span>[3] Methodology for Classic Platform AUTOSAR\_TR\_Methodology

<span id="page-12-4"></span>[5] Requirements on Timing Extensions AUTOSAR\_RS\_TimingExtensions

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Paradigm for Distributed Real-time Automotive Software

<span id="page-12-8"></span>[9] System-level Logical Execution Time: Augmenting the Logical Execution Time

13 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-12-7"></span>[8] Basic Software Module Description Template

AUTOSAR\_TPS\_SystemTemplate

This AUTOSAR document contains the specification of the AUTOSAR Timing Extensions and describes the elements of the AUTOSAR meta-model [\[1\]](#page-12-0) used for creating timing models for the respective AUTOSAR Platform. It is a supplement to the formal definition of the Timing Extensions by means of the AUTOSAR meta-model. In other words, this document in addition to the formal definition provides introductory description and rationale for the part of the AUTOSAR meta-model relevant for the creation of

The main list of terms and abbreviations are defined in [\[2\]](#page-12-1). The following table contains the list of terms and abbreviations used in the scope of this document which are not already defined in [\[2\]](#page-12-1) along with the spelled-out meaning of each of the abbreviations.

**Table 1.1: Abbreviations used in the scope of this Document**

Jitter For a periodically occurring timing event, the jitter is defined as

Latency The latency of a timing event chain describes the time duration

Minimum interarrival time Describes the minimum time interval between two consecutive

Period Describes the expected time interval between two consecutive

5

14 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

<span id="page-13-0"></span>**1 Introduction**

<span id="page-13-1"></span>**1.1 Overview**

timing models.

<span id="page-13-2"></span>**1.2 Terms and Abbreviations**

<span id="page-13-3"></span>**1.3 Glossary of terms**

Abbreviation Meaning

Term Meaning

TD Timing Description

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

[analysis](#page-14-1) with the expected behavior defined by See

4

Synchronization Synchronization focuses on the occurrence of different timing

<span id="page-14-1"></span>Timing analysis Timing analysis is a method of determining the timing behavior

<span id="page-14-0"></span>Timing constraint A timing constraint may have two different interpretation

Timing description The timing description of a system, subsystem or software

Timing event A timing event is the abstract representation of a specific

Timing event chain A timing event chain describes the causal order for a set of

Timing event occurrence A timing event is said to "occur", when a specific system

Timing information Superordinate concept for timing properties and timing

Timing path A timing path defines a sequence of communication or

Timing guarantee See [Timing constraint](#page-14-0).

resource blocking, etc.

describe their causal relationship.

types of events are defined.

"event chain segments".

constraints.

chains.

system.

[Timing constraint](#page-14-0)s.

Timing property A timing property defines the state or value of a timing relevant

Timing requirement A timing requirement defines a restriction on timing that shall

**Table 1.2: Terms used in the scope of this Document**

15 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Timing validation Timing validation compares the result of See [Timing](#page-14-1)

Term Meaning

Stimulus Start point of an event chain.

<span id="page-15-0"></span>**1.4 Template implications**

separate timing template.

<span id="page-15-1"></span>**1.5 Scope**

methodology as well.

All AUTOSAR templates use a common meta-model which is defined by using the Unified Modeling Language (UML). For the integration of timing information into the AUTOSAR meta-model we have to decide between two viable alternatives: on the one hand the extension of existing templates, and on the other hand the definition of a

Several discussions lead to the decision to explicitly NOT defining a separate timing template. The most valuable advantage of such an approach is addressed by the idea behind the current template composition. They are highly adapted to the AUTOSAR methodology (see [\[3\]](#page-12-2) for more details about the AUTOSAR methodology) and the several templates handle specific process steps in the methodology. Since it is not our scope to provide a proposal for a timing augmented development process, it is as well not in our scope to define an isolated, new process step (e.g. a timing process step). For this reason, our project result has an impact to some of the existing templates. Therefore, the augmentation of the existing templates instead of the creation of a new

timing template reduces dependencies in the meta-model among templates.

sis/validations of those systems once they have built up.

The primary purpose of the timing extensions is to support constructing embedded real-time systems that satisfy given timing requirements and to perform timing analy-

The AUTOSAR Timing Extensions provide a timing model as specification basis for a contract based development process, in which the development is carried out by different organizations in different locations and time frames. The constraints entered in the early phase of the project (when corresponding solutions are not developed yet) shall be seen as extra-functional requirements agreed between the development partners. In such way the timing specification supports a top-down design methodology. However, due to the fact that a pure top-down design is not feasible in most of the cases (e.g. because of legacy code), the timing specification allows the bottom-up design

The resulting overall specification (AUTOSAR Model *and* Timing Extensions) shall enable the analysis of a system's timing behavior and the validation of the analysis results against timing constraints. Thus, timing properties required for the analysis shall be contained in the timing augmented system model. Example: the priority of a task, the activation behavior of an interrupt, the sender timing of a PDU and frame etc.). Such timing properties can be found all across AUTOSAR. For example the System Template provides means to configure and specify the timing behavior of the communication stack. Furthermore the execution time of executable entities can be specified. In addition, the overall specification shall provide means to describe timing constraints. A timing constraint defines a restriction for the timing behavior of the system (e.g. bounding the maximum latency from sensor sampling to actuator access). Timing constraints

16 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

are added to the system model using the AUTOSAR Timing Extensions. Constraints, together with the result of timing analysis, are considered during the validation of a

Note: The timing specification shall enable the analysis and validation of an AUTOSAR system's timing behavior. However, the specification of analysis and validation **results** (e.g. the maximum resource load of an ECU, etc.) is not addressed in this document.

The constraints formulated in this document have different *actual* imposition times which denote the steps in the workflow when the respective constraint has to be im-

Some imposition times "include" other imposition times, an example for this relation is

The imposition times that are considered applicable in the scope of this document[1](#page-16-2) are

Please note that the imposition times are intentionally rendered as technical terms such that it is possible to link back from each constraint to the definition of the affected

This document has been created to apply primarily for the *AUTOSAR classic platform* and therefore the discussed imposition times also apply exclusively to the *AUTOSAR*

Some constraints, however, *may* also be meaningful in the context of other imposition

VFB Timing is complete.

System Timing is complete.

Timing is complete.

5

<span id="page-16-2"></span><sup>1</sup>Different imposition times may be defined in the context of other AUTOSAR standard documents

17 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

This imposition time is aimed at the time when a

This imposition time is aimed at the time when a

This imposition time is aimed at the time when a Swc

This imposition time is aimed at the time when a Bsw Timing is complete. This applies for both the Bsw Module Timing and the Bsw Composition Timing.

system's timing behavior, when a nominal/actual value comparison is performed.

<span id="page-16-0"></span>**1.6 Imposition Times of Constraints**

times, applicable for other *AUTOSAR platforms*.

<span id="page-16-1"></span>Imposition Time Description

posed.

discussed in the table [1.3.](#page-16-1)

imposition time in Table [1.3.](#page-16-1)

**at the time when the VFB Timing Description is**

**at the time when the Swc Timing Description is**

**System Timing Description**

**at the time when the Bsw Timing Description is**

**at the time when the**

listed in Table [1.3.](#page-16-1)

*classic platform*.

<span id="page-16-3"></span>**complete**

<span id="page-16-6"></span>**complete**

<span id="page-16-5"></span>**complete**

<span id="page-16-4"></span>**is complete**

This imposition time is aimed at the time when a

This means that the imposition time of the constraint cannot be unambiguously defined on the level of the abstract meta-class [TimingDescriptionEvent](#page-275-0).

<span id="page-17-2"></span>Sub-classes of [TimingDescriptionEvent](#page-275-0) have imposition times associated with them (by means of constraints that refer to the subclasses) and the constraints that apply in the context of the definition of [TimingDescriptionEvent](#page-275-0) shall therefore not contain a concrete imposition time but take over the

imposition time from the applicable subclass.

**[Timing Description is complete](#page-16-3)**.

Example: subclass [TDEventVfb](#page-55-0) is associated with the imposition time **[at the time when the VFB](#page-16-3)**

4

**Table 1.3: Imposition Times considered in the scope of this document**

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-258-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-258-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

18 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

be violated because an incomplete model will obviously show inconsistencies.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

Ecu-wide Timing is complete.

**at the time when the Ecu Timing Description is**

**at the imposition time associated with the concrete subclass of TimingDescriptionEvent**

<span id="page-17-0"></span>**1.7 Document Conventions**

AUTOSAR XML Schema.

tool.

<span id="page-17-1"></span>**complete**

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-228-1) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

19 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

extract shall be applied when the Ecu configuration for the Com stack is created.

against misconfiguration.

the following meaning:

field.

ventions of the standard.

Traceability ([\[4\]](#page-12-3)).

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

[\[TPS\\_TIMEX\\_00004\]](#page-110-1) [\[TPS\\_TIMEX\\_00005\]](#page-114-1) [\[TPS\\_TIMEX\\_00006\]](#page-116-1) [\[TPS\\_TIMEX\\_00007\]](#page-124-2) [\[TPS\\_TIMEX\\_00008\]](#page-137-1) [\[TPS\\_TIMEX\\_00010\]](#page-94-1) [\[TPS\\_TIMEX\\_00011\]](#page-99-1) [\[TPS\\_TIMEX\\_00012\]](#page-101-1) [\[TPS\\_TIMEX\\_00013\]](#page-104-2) [\[TPS\\_TIMEX\\_00014\]](#page-108-1) [\[TPS\\_TIMEX\\_00015\]](#page-123-1) [\[TPS\\_TIMEX\\_00016\]](#page-54-1) [\[TPS\\_TIMEX\\_00017\]](#page-57-0) [\[TPS\\_TIMEX\\_00018\]](#page-58-0) [\[TPS\\_TIMEX\\_00019\]](#page-59-0) [\[TPS\\_TIMEX\\_00020\]](#page-63-1) [\[TPS\\_TIMEX\\_00021\]](#page-66-1) [\[TPS\\_TIMEX\\_00022\]](#page-68-0) [\[TPS\\_TIMEX\\_00023\]](#page-68-1) [\[TPS\\_TIMEX\\_00024\]](#page-69-0) [\[TPS\\_TIMEX\\_00025\]](#page-73-0) [\[TPS\\_TIMEX\\_00026\]](#page-73-1) [\[TPS\\_TIMEX\\_00027\]](#page-78-1) [\[TPS\\_TIMEX\\_00028\]](#page-74-1) [\[TPS\\_TIMEX\\_00029\]](#page-75-0) [\[TPS\\_TIMEX\\_00030\]](#page-76-0) [\[TPS\\_TIMEX\\_00031\]](#page-77-0) [\[TPS\\_TIMEX\\_00032\]](#page-26-2) [\[TPS\\_TIMEX\\_00033\]](#page-27-2) [\[TPS\\_TIMEX\\_00034\]](#page-28-0) [\[TPS\\_TIMEX\\_00035\]](#page-30-1) [\[TPS\\_TIMEX\\_00036\]](#page-32-0) [\[TPS\\_TIMEX\\_00038\]](#page-130-0) [\[TPS\\_TIMEX\\_00039\]](#page-61-0) [\[TPS\\_TIMEX\\_00041\]](#page-130-1) [\[TPS\\_TIMEX\\_00042\]](#page-55-1) [\[TPS\\_TIMEX\\_00043\]](#page-56-0) [\[TPS\\_TIMEX\\_00044\]](#page-63-2) [\[TPS\\_TIMEX\\_00045\]](#page-66-2) [\[TPS\\_TIMEX\\_00046\]](#page-130-2) [\[TPS\\_TIMEX\\_00047\]](#page-130-3) [\[TPS\\_TIMEX\\_00048\]](#page-130-4) [\[TPS\\_TIMEX\\_00052\]](#page-71-1) [\[TPS\\_TIMEX\\_00053\]](#page-31-2) [\[TPS\\_TIMEX\\_00118\]](#page-157-1)

[\[TPS\\_TIMEX\\_00007\]](#page-124-2) [\[TPS\\_TIMEX\\_00010\]](#page-94-1) [\[TPS\\_TIMEX\\_00011\]](#page-99-1) [\[TPS\\_TIMEX\\_00012\]](#page-101-1) [\[TPS\\_TIMEX\\_00013\]](#page-104-2) [\[TPS\\_TIMEX\\_00014\]](#page-108-1) [\[TPS\\_TIMEX\\_00015\]](#page-123-1) [\[TPS\\_TIMEX\\_00038\]](#page-130-0) [\[TPS\\_TIMEX\\_00041\]](#page-130-1) [\[TPS\\_TIMEX\\_00046\]](#page-130-2) [\[TPS\\_TIMEX\\_00047\]](#page-130-3) [\[TPS\\_TIMEX\\_00048\]](#page-130-4)

[\[TPS\\_TIMEX\\_00003\]](#page-93-1) [\[TPS\\_TIMEX\\_00010\]](#page-94-1) [\[TPS\\_TIMEX\\_00011\]](#page-99-1) [\[TPS\\_TIMEX\\_00012\]](#page-101-1) [\[TPS\\_TIMEX\\_00013\]](#page-104-2) [\[TPS\\_TIMEX\\_00014\]](#page-108-1)

[\[TPS\\_TIMEX\\_00003\]](#page-93-1) [\[TPS\\_TIMEX\\_00006\]](#page-116-1) [\[TPS\\_TIMEX\\_00010\]](#page-94-1) [\[TPS\\_TIMEX\\_00011\]](#page-99-1) [\[TPS\\_TIMEX\\_00012\]](#page-101-1) [\[TPS\\_TIMEX\\_00013\]](#page-104-2)

[\[TPS\\_TIMEX\\_00014\]](#page-108-1) [\[TPS\\_TIMEX\\_00015\]](#page-123-1)

[\[TPS\\_TIMEX\\_00002\]](#page-45-1) [\[TPS\\_TIMEX\\_00005\]](#page-114-1)

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The following table references the requirements specified in AUTOSAR RS Timing

<span id="page-19-1"></span>**[RS\_TIMEX\_00001]** Timing properties [\[TPS\\_TIMEX\\_00001\]](#page-53-1) [\[TPS\\_TIMEX\\_00002\]](#page-45-1) [\[TPS\\_TIMEX\\_00003\]](#page-93-1)

[\[TPS\\_TIMEX\\_00123\]](#page-157-2)

[\[TPS\\_TIMEX\\_00006\]](#page-116-1)

[\[TPS\\_TIMEX\\_00037\]](#page-139-1)

[\[TPS\\_TIMEX\\_00008\]](#page-137-1)

<span id="page-19-2"></span>**[RS\_TIMEX\_00011]** Mode dependency [\[TPS\\_TIMEX\\_00049\]](#page-38-0) [\[TPS\\_TIMEX\\_00050\]](#page-38-1) [\[TPS\\_TIMEX\\_00051\]](#page-38-2)

5

20 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-19-6"></span>**[RS\_TIMEX\_00002]** Timing constraints [\[TPS\\_TIMEX\\_00003\]](#page-93-1) [\[TPS\\_TIMEX\\_00004\]](#page-110-1) [\[TPS\\_TIMEX\\_00006\]](#page-116-1)

Extensions [\[5\]](#page-12-4) and denotes how each of them are satisfied by the meta-model.

([\[4\]](#page-12-3)).

<span id="page-19-0"></span>**1.8 Requirements Traceability**

**Requirement Description Satisfied by**

<span id="page-19-13"></span><span id="page-19-3"></span>**[RS\_TIMEX\_00003]** Optionality of timing constraints [\[TPS\\_TIMEX\\_00009\]](#page-170-1) **[RS\_TIMEX\_00004]** Event chains [\[TPS\\_TIMEX\\_00002\]](#page-45-1) **[RS\_TIMEX\_00005]** Structure of event chains [\[TPS\\_TIMEX\\_00002\]](#page-45-1)

<span id="page-19-7"></span><span id="page-19-4"></span>**[RS\_TIMEX\_00006]** Triggering behavior of event chains

<span id="page-19-10"></span>**[RS\_TIMEX\_00007]** Synchronization of event chains

<span id="page-19-5"></span>**[RS\_TIMEX\_00009]** Loop-back signal flow in

<span id="page-19-12"></span>**[RS\_TIMEX\_00010]** Validity of timing properties

<span id="page-19-11"></span>**[RS\_TIMEX\_00013]** Specification of timing

sender-receiver communication

and constraints

resources for software-component description

<span id="page-19-9"></span>**[RS\_TIMEX\_00012]** Sensor/actuator delay [\[TPS\\_TIMEX\\_00004\]](#page-110-1)

<span id="page-19-8"></span>**[RS\_TIMEX\_00008]** Multiple asynchronous time bases

[\[TPS\\_TIMEX\\_00007\]](#page-124-2) [\[TPS\\_TIMEX\\_00038\]](#page-130-0) [\[TPS\\_TIMEX\\_00041\]](#page-130-1) [\[TPS\\_TIMEX\\_00046\]](#page-130-2) [\[TPS\\_TIMEX\\_00047\]](#page-130-3) [\[TPS\\_TIMEX\\_00048\]](#page-130-4)

[\[TPS\\_TIMEX\\_00020\]](#page-63-1) [\[TPS\\_TIMEX\\_00042\]](#page-55-1) [\[TPS\\_TIMEX\\_00043\]](#page-56-0)

[\[TPS\\_TIMEX\\_00055\]](#page-150-0) [\[TPS\\_TIMEX\\_00057\]](#page-140-2) [\[TPS\\_TIMEX\\_00112\]](#page-141-0) [\[TPS\\_TIMEX\\_00113\]](#page-141-1) [\[TPS\\_TIMEX\\_00115\]](#page-152-2) [\[TPS\\_TIMEX\\_00116\]](#page-153-0)

[\[TPS\\_TIMEX\\_00100\]](#page-157-3) [\[TPS\\_TIMEX\\_00101\]](#page-157-4) [\[TPS\\_TIMEX\\_00103\]](#page-157-5) [\[TPS\\_TIMEX\\_00104\]](#page-157-6) [\[TPS\\_TIMEX\\_00105\]](#page-157-7) [\[TPS\\_TIMEX\\_00106\]](#page-157-8) [\[TPS\\_TIMEX\\_00107\]](#page-157-9) [\[TPS\\_TIMEX\\_00108\]](#page-157-10) [\[TPS\\_TIMEX\\_00109\]](#page-158-1) [\[TPS\\_TIMEX\\_00119\]](#page-157-11) [\[TPS\\_TIMEX\\_00125\]](#page-152-3) [\[TPS\\_TIMEX\\_00126\]](#page-152-4)

[\[TPS\\_TIMEX\\_00004\]](#page-110-1) [\[TPS\\_TIMEX\\_00010\]](#page-94-1)

[\[TPS\\_TIMEX\\_00044\]](#page-63-2) [\[TPS\\_TIMEX\\_00045\]](#page-66-2)

[\[TPS\\_TIMEX\\_00020\]](#page-63-1) [\[TPS\\_TIMEX\\_00044\]](#page-63-2)

4

[\[TPS\\_TIMEX\\_00040\]](#page-168-1)

[\[TPS\\_TIMEX\\_00006\]](#page-116-1)

[\[TPS\\_TIMEX\\_00039\]](#page-61-0)

[\[TPS\\_TIMEX\\_00054\]](#page-122-2)

<span id="page-20-9"></span>**[RS\_TIMEX\_00025]** Support for Software Cluster [\[TPS\\_TIMEX\\_00066\]](#page-164-0) [\[TPS\\_TIMEX\\_00067\]](#page-165-0) [\[TPS\\_TIMEX\\_00068\]](#page-165-1)

**Table 1.4: RequirementsTracing**

21 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Requirement Description Satisfied by**

runnable entities

SW-Components

Extensions shall be blueprintable

interfaces at VFB level

variable accesses

Synchronization

Logical Execution Time

<span id="page-20-6"></span>**[RS\_TIMEX\_00014]** Sequence of execution of

<span id="page-20-3"></span>**[RS\_TIMEX\_00015]** Timing-requirements of

<span id="page-20-10"></span>**[RS\_TIMEX\_00016]** Some elements of the Timing

<span id="page-20-4"></span>**[RS\_TIMEX\_00017]** Synchronization constraint on events

<span id="page-20-1"></span>**[RS\_TIMEX\_00018]** Predefined events for port

<span id="page-20-0"></span>**[RS\_TIMEX\_00019]** AUTOSAR Methodology support

<span id="page-20-5"></span>**[RS\_TIMEX\_00023]** Support for Specifying

<span id="page-20-8"></span>**[RS\_TIMEX\_00026]** Support for System Level

<span id="page-20-2"></span>**[RS\_TIMEX\_00020]** Support for events indicating

<span id="page-20-7"></span>**[RS\_TIMEX\_00022]** Support for Logical Execution Time

The AUTOSAR Timing Extensions provide some basic means to describe and specify timing information: Timing descriptions, expressed by *events* and *event chains*, and *timing constraints* that are imposed on these events and event chains. Both means, timing descriptions and timing constraints, are organized in *timing views* for specific purposes. By and large, the purpose of the Timing Extensions are two fold: The first purpose is to provide timing requirements that guide the construction of systems which eventually shall satisfy those timing requirements. And the second purpose is to provide sufficient timing information to analyze and validate the temporal behavior of a

**Events:** Events refer to locations in systems at which the *occurrences* of events are observed. The AUTOSAR Specification of Timing Extensions defines a set of predefined event types for such *observable locations*. Those event types are used in different *timing views* and each of these timing views correspond to one of the AUTOSAR platform

• calling of services and receiving their responses (VFB, SW-C, System and ECU

• sending and receiving data via networks and through communication stacks (Sys-

• activating, starting and terminating executable entities (SW-C Timing and Basic

• calling basic software services and receiving their responses (ECU Timing and

**Event Chains:** Event chains specify a causal relationship between events and their temporal occurrences. The notion of event chain enables one to specify the relationship between two events, for example when an event A occurs then the event B occurs, or in other words, the event B occurs if and only if the event A occurred before. In the context of an event chain the event A plays the role of the *stimulus* and the event B plays the role of the *response*. Event chains can be composed of existing event chains and decomposed into further event chains — in both cases the event chains play the

22 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

<span id="page-21-0"></span>**2 Fundamentals**

system.

**Timing Constraints imposed on Events:** The notion of *Event* is used to describe that in a system, specific events occur and also at which locations in this system the occurrences are observed. In addition, an Event Triggering Constraint imposes a constraint on the occurrences of an event, which means that the event triggering constraint specifies the way an event occurs in the temporal space. The AUTOSAR Specification of Timing Extensions provides means to specify periodic and sporadic event occurrences, as well as event occurrences that follow a specific pattern (burst, concrete,

**Timing Constraints imposed on Event Chains:** Like event triggering constraints impose timing constraints on events and their occurrences; the latency and synchronization timing constraints impose constraints on event chains. In the former case, a constraint is used to specify a reaction and age, for example if a stimulus event occurs then the corresponding response event shall occur not later than a given amount of time. And in the latter case, the constraint is used to specify that stimuli or response events shall occur within a given time interval (tolerance) to be said to occur simulta-

**Additional Timing Constraints:** In addition to the timing constraints that are imposed on events and event chains, the AUTOSAR Timing Extensions provide timing constraints which are imposed on *Executable Entities*, namely the *Execution Order Con-*

These fundamental concepts sketch the representation in the meta-model and form

23 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

and arbitrary pattern).

neous and synchronous respectively.

*straint* and *Execution Time Constraint*.

the basis of the descriptions in the subsequent sections.

This chapter shall walk through the meta-model representation of the timing extensions

An AUTOSAR Timing Extension model starts with the meta-class [TimingExtension](#page-276-0) or rather, one of the sub-classes of [TimingExtension](#page-276-0) as the top-level element. This is the owning element for all other related elements. The sub-classes of [TimingEx](#page-276-0)[tension](#page-276-0) define a set of timing views as shown in Figure [3.1](#page-24-1) and detailed in the next

• **VfbTiming**: timing information related to the interaction of [SwComponentType](#page-267-0)s

• **SwcTiming**: timing information related to the [SwcInternalBehavior](#page-268-0) of

• **SystemTiming**: timing information related to a [System](#page-271-0), utilizing information

• **BswModuleTiming**/**BswCompositionTiming**: respectively, timing information related to the [BswInternalBehavior](#page-233-0) of a single [BswModuleDescription](#page-236-0); timing information related to [BswInternalBehavior](#page-233-0) of more than one imple-

• **EcuTiming**: timing information related to the [EcucValueCollection](#page-246-0) covering the entire software on an ECU with application software and configured basic

24 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

about topology, software deployment, and signal mapping [\(3.1.3\)](#page-27-1)

<span id="page-23-0"></span>**3 Modeling**

in the following sub-sections.

<span id="page-23-1"></span>**3.1 TimingExtensions**

sub-sections. The timing views are:

[AtomicSwComponentType](#page-230-0)s [\(3.1.2\)](#page-26-1)

mentation of a [BswModuleDescription](#page-236-0) [\(3.1.4\)](#page-29-0)

at VFB level [\(3.1.1\)](#page-24-0)

software [\(3.1.5\)](#page-31-1)

+timingGuarantee «atpVariation,atpSplitable» 0..\*

+timingRequirement «atpVariation,atpSplitable» 0..\*

+timingCondition

+timingDescription «atpVariation,atpSplitable» 0..\*

«atpVariation,atpSplitable» 0..\*

ARElement TimingExtension

> ARElement AtpBlueprint AtpBlueprintable AtpType

AtpBlueprint AtpBlueprintable VfbTiming

BswCompositionTiming

+implementation 0..\*

Implementation BswImplementation

> +behavior 0..1

SystemTiming SwcTiming BswModuleTiming

<span id="page-24-1"></span>**Figure 3.1: Timing Extensions top-level view**

AUTOSAR defines the *Virtual Functional Bus* [\[6\]](#page-12-5) as a composition of [SwComponent-](#page-267-1)[Prototype](#page-267-1)s at a logical level, regardless of their physical distribution. On this logical level a special view can be applied for timing specification. This section describes what kind of timing specification can be applied at VFB level for a system or sub-system. Typically, end-to-end timing constraints, including (physical) sensors and actuators, shall

Neglecting the physical distribution means that the [VfbTiming](#page-26-0) view does not deal with the question, in which system context the prototype of a [CompositionSwCom](#page-243-1)[ponentType](#page-243-1) shall be implemented. An additional restriction of the [VfbTiming](#page-26-0) view is present due to the black box treatment of software components. The [SwcInternal-](#page-268-0)[Behavior](#page-268-0) of [AtomicSwComponentType](#page-230-0)s is not considered. For these mentioned [r](#page-275-1)estrictions (irrelevance of the physical distribution, black box view), [TimingDescrip-](#page-275-1)

25 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

be captured in this view, allowing an early formalization of those constraints.

InternalBehavior SwcInternalBehavior

+behavior 0..1

SwComponentType

+component 0..1

ARElement AtpStructureElement System

+ecuConfiguration

+system 0..1

<span id="page-24-0"></span>**3.1.1 VfbTiming**

EcuTiming

Identifiable

«atpVariation,atpSplitable»

+timingResource 0..1 «atpSplitable»

+timingClock 0..\*

«atpVariation,atpSplitable»

Identifiable

Identifiable

+timingClockSyncAccuracy 0..\*

+lower 0..1

TimingExtensionResource

TimingClock

+upper 0..1

TimingClockSyncAccuracy + accuracy: MultidimensionalTime [0..1]

> ARElement EcucValueCollection

0..1

AUTOSAR CP R22-11

+timingCondition 0..1

Identifiable TimingDescription

Identifiable TimingCondition

InternalBehavior BswInternalBehavior

+behavior 0..1

Identifiable Traceable TimingConstraint

[tion](#page-275-1)s at VFB level should only refer to [SwComponentType](#page-267-0)s, [PortPrototype](#page-258-0)s and

**Figure 3.2: Example: Data flow in the scope of the VfbTiming view**

The [VfbTiming](#page-26-0) view is applicable for different system granularities. The smallest granularity is the investigation of a single [SwComponentType](#page-267-0) without any contextual embedding. Here, a timing description can only refer to relations between a compo-

<span id="page-25-0"></span>**Figure 3.3: Example: Latency requirement**

As an example, consider the timing constraint illustrated in Figure [3.3:](#page-25-0) "From the point in time, where the value *in* is received by the SWC, until the point in time, where the newly calculated value *out* is sent, there shall be a maximum latency of 2 ms". This would be attached to the timing description that refers to an [AtomicSwComponent-](#page-230-0)

In case of a [CompositionSwComponentType](#page-243-1) that itself contains other [SwCom](#page-267-1)[ponentPrototype](#page-267-1)s, the timing interrelation between different components, e.g.

26 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[Type](#page-230-0) *SW-C* (see Figure [3.103\)](#page-170-2).

nent's [RPortPrototype](#page-259-0)s and the same component's [PPortPrototype](#page-257-0)s.

their connections, but not the [InternalBehavior](#page-255-0).

timing descriptions and constraints shall be defined within

from one component's [PPortPrototype](#page-257-0) to another component's [RPortPrototype](#page-259-0),

<span id="page-26-2"></span>**[TPS\_TIMEX\_00032] Purpose of [VfbTiming](#page-26-0)** dThe element [VfbTiming](#page-26-0) aggregates all timing information, timing descriptions and timing constraints related to the VFB

*Base [ARElement](#page-228-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-253-0)*, *Multilanguage*

<span id="page-26-3"></span>component [SwComponentType](#page-267-0) 0..1 ref This defines the scope of a VfbTiming. All corresponding

**Table 3.1: VfbTiming**

<span id="page-26-4"></span>**[constr\_6848] Existence of [VfbTiming](#page-26-0).[component](#page-26-3)** dFor each [VfbTiming](#page-26-0), the reference to [SwComponentType](#page-267-0) in the role [component](#page-26-3) shall exist **[at the time when](#page-16-3)**

In contrast to the [VfbTiming](#page-26-0) view, a specification engineer might especially be interested in the [SwcInternalBehavior](#page-268-0) of [AtomicSwComponentType](#page-230-0)s that are represented as black boxes at VFB level. The [SwcInternalBehavior](#page-268-0) specifies a component's behavioral decomposition into runnable entities, which are executed at runtime. Thus, in [SwcTiming](#page-27-0) view, a timing description is attached to the [SwcInternalBe](#page-268-0)[havior](#page-268-0) of a [SwComponentType](#page-267-0) (see Figure [3.103\)](#page-170-2). It can refer to the activation, start, and termination (see section [3.5.2.2\)](#page-63-0) of the execution of a [RunnableEntity](#page-262-0).

27 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-26-0"></span>TimingDescriptions aggregated by VfbTiming are restricted to event chains referring to events which are

this scope.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:**atp.recommendedPackage=TimingExtensions

derived from the class TDEventVfb.

*Attribute Type Mult. Kind Note*

**[the VFB Timing Description is complete](#page-16-3)**.c*()*

*Note* A model element used to define timing descriptions and constraints at VFB level.

*Referrable*, *PackageableElement*, *[Referrable](#page-260-0)*, *[TimingExtension](#page-276-0)*

could be of interest.

View.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

*Aggregated by* ARPackage.element

<span id="page-26-1"></span>**3.1.2 SwcTiming**

*Class* **VfbTiming**

**Figure 3.4: Example: Data flow in the scope of the SW-C Timing view**

<span id="page-27-2"></span>**[TPS\_TIMEX\_00033] Purpose of [SwcTiming](#page-27-0)** dThe element [SwcTiming](#page-27-0) aggregates all timing information, timing descriptions and timing constraints related to the Software

<span id="page-27-0"></span>TimingDescriptions aggregated by SwcTiming are restricted to event chains referring to events which are

this scope.

backward compatibility.

timing descriptions and constraints shall be defined within

Note! The reason for the cardinality of 0..1 is to ensure

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions *Note* The SwcTiming is used to describe the timing of an atomic software component.

**Tags:**atp.recommendedPackage=TimingExtensions

*Element*, *[Referrable](#page-260-0)*, *[TimingExtension](#page-276-0)*

*Attribute Type Mult. Kind Note*

the [System](#page-271-0) description (see Figure [3.103\)](#page-170-2).

derived from the classes TDEventVfb and TDEventSwcInternalBehavior.

*Base [ARElement](#page-228-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

behavior [SwcInternalBehavior](#page-268-0) 0..1 ref This defines the scope of a SwcTiming. All corresponding

**Table 3.2: SwcTiming**

At system level a special prototype of a [CompositionSwComponentType](#page-243-1)—the [RootSwCompositionPrototype](#page-262-1)—is instantiated. This prototype, the chosen hardware topology and other artifacts are used as input to the task dealing with the deployment of software components onto ECUs in order to configure the system. The main configuration result is the mapping of software components to ECUs and in further steps the resulting communication matrix is created. This information is aggregated in

The [SystemTiming](#page-29-2) view is used to provide timing information at system level. As an extension, it can be attached to a [System](#page-271-0). As the [System](#page-271-0) description aggregates all

28 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Component View.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

*Class* **SwcTiming**

*Aggregated by* ARPackage.element

<span id="page-27-1"></span>**3.1.3 SystemTiming**

the information about [SwComponentType](#page-267-0)s and their corresponding [SwcInternal-](#page-268-0)[Behavior](#page-268-0), it is possible to use the same concepts that are available in the views [VfbTiming](#page-26-0) and [SwcTiming](#page-27-0) also in this timing view. The difference is the specific system context that defines the validity of timing information at system level. Without knowledge of the mapping of software components to a target hardware respectively

<span id="page-28-1"></span>**Figure 3.5: Example: Data flow in the scope of System Timing view**

In addition, a timing description in system view refers to the concrete communication of software components that only was represented as abstract connectors in [VfbTiming](#page-26-0) view. Due to the software mapping, now communication is either local communication over the RTE (both software components on same ECU) or remote communication over the RTE, through the communication stack of the BSW and a communication bus. A system-specific timing description thus can refer to signals (RTE), I-PDUs (COM)

<span id="page-28-0"></span>**[TPS\_TIMEX\_00034] Purpose of [SystemTiming](#page-29-2)** dThe element [SystemTiming](#page-29-2) aggregates all timing information, timing descriptions and timing constraints, that is re-

29 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

and frames (communication driver and bus).

lated to the System View.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

ECU, only a generic platform independent description can be provided.

corresponding timing descriptions and constraints shall

be defined within this scope.

*Class* **SystemTiming**

Template.

*Aggregated by* ARPackage.element

following subsections.

<span id="page-29-1"></span>**3.1.4.1 BswModuleTiming**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:**atp.recommendedPackage=TimingExtensions

*Element*, *[Referrable](#page-260-0)*, *[TimingExtension](#page-276-0)*

*Attribute Type Mult. Kind Note*

**[tem Timing Description is complete](#page-16-4)**.c*()*

<span id="page-29-0"></span>**3.1.4 BswModuleTiming and BswCompositionTiming**

*Note* A model element used to refine timing descriptions and constraints (from a VfbTiming) at System level,

class TDEventVfb, TDEventSwcInternalBehavior and TDEventCom.

*Base [ARElement](#page-228-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-29-3"></span>system [System](#page-271-0) 0..1 ref This defines the scope of a SystemTiming. All

**Table 3.3: SystemTiming**

<span id="page-29-4"></span>**[constr\_6849] Existence of [SystemTiming](#page-29-2).[system](#page-29-3)** dFor each [SystemTiming](#page-29-2), the reference to [System](#page-271-0) in the role [system](#page-29-3) shall exist **[at the time when the Sys-](#page-16-4)**

The Basic Software Timing consists of two perspectives, which are described in the

According to Figure [3.103,](#page-170-2) a [BswModuleDescription](#page-236-0) is generated for each BSW module as part of the ECU configuration phase. For every module its internals, the [BswInternalBehavior](#page-233-0), shall be defined, i.e. structuring any [BswModuleEntity](#page-239-0). Similar to the timing view on the [SwcInternalBehavior](#page-268-0) of an [AtomicSwCompo](#page-230-0)[nentType](#page-230-0) as described in section [3.1.2,](#page-26-1) the BSW module timing view focuses on the activation, start and end of the execution of any [BswModuleEntity](#page-239-0). The timing

30 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

description for each module can be attached to the [BswModuleDescription](#page-236-0).

<span id="page-29-2"></span>utilizing information about topology, software deployment, and signal mapping described in the System

TimingDescriptions aggregated by SystemTiming are restricted to events which are derived from the

corresponding timing descriptions and constraints shall

be defined within this scope.

**Figure 3.6: Example: Data flow in scope of BSW Module Timing view**

<span id="page-30-1"></span>**[TPS\_TIMEX\_00035] Purpose of [BswModuleTiming](#page-30-2)** dThe element [BswModule-](#page-30-2)[Timing](#page-30-2) aggregates all timing information, timing descriptions and timing constraints,

*Note* A model element used to define timing descriptions and constraints for the BswInternalBehavior of one BSW Module. Thereby, for each BswInternalBehavior a separate timing can be specified. A constraint defined at this level holds true for all Implementations of that BswInternalBehavior. TimingDescriptions aggregated by BswModuleTiming are restricted to event chains referring to events

*Base [ARElement](#page-228-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-30-3"></span>behavior [BswInternalBehavior](#page-233-0) 0..1 ref This defines the scope of a BswModuleTiming. All

**Table 3.4: BswModuleTiming**

<span id="page-30-4"></span>**[constr\_6850] Existence of [BswModuleTiming](#page-30-2).[behavior](#page-30-3)** dFor each [BswModule-](#page-30-2)[Timing](#page-30-2), the reference to [BswInternalBehavior](#page-233-0) in the role [behavior](#page-30-3) shall exist

In contrast to the element [BswModuleTiming](#page-30-2), which describes the timing information of a single [BswInternalBehavior](#page-233-0), the [BswCompositionTiming](#page-31-0) describes the timing information for more than one implementation of a basic software module a *composition* of basic software modules. Typically, this is the case when the timing information of a basic software stack, consisting of several basic software modules, shall be described or the timing information of a basic software module that is deployed onto

31 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**[at the time when the Bsw Timing Description is complete](#page-16-5)**.c*()*

that is related to the Basic Software Module View.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

<span id="page-30-2"></span>which are derived from the class TDEventBswInternalBehavior.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:**atp.recommendedPackage=TimingExtensions

*Element*, *[Referrable](#page-260-0)*, *[TimingExtension](#page-276-0)*

*Attribute Type Mult. Kind Note*

*Class* **BswModuleTiming**

*Aggregated by* ARPackage.element

<span id="page-30-0"></span>**3.1.4.2 BswCompositionTiming**

different cores shall be described.

corresponding timing descriptions and constraints shall

be defined within this scope.

<span id="page-31-2"></span>**[TPS\_TIMEX\_00053] Purpose of [BswCompositionTiming](#page-31-0)** dThe element [BswCom](#page-31-0)[positionTiming](#page-31-0) describes the timing information related to [BswInternalBehav](#page-233-0)[ior](#page-233-0) of more than one implementation of a [BswModuleDescription](#page-236-0).c*[\(RS\\_TIMEX\\_-](#page-19-1)*

*Note* A model element used to define timing descriptions and constraints for a set of BswImplementations

*Base [ARElement](#page-228-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

implementation [BswImplementation](#page-231-0) \* ref This defines the scope of a BswCompositionTiming. All

**Table 3.5: BswCompositionTiming**

<span id="page-31-4"></span>**[constr\_6851] Existence of [BswCompositionTiming](#page-31-0).[implementation](#page-31-3)** dFor each [BswCompositionTiming](#page-31-0), the reference to [BswImplementation](#page-231-0) in the role [im](#page-31-3)[plementation](#page-31-3) shall exist at least once **[at the time when the Bsw Timing](#page-16-5)**

A result of the ECU configuration phase is the complete [EcucValueCollection](#page-246-0) representing the ECU's configuration description (see Figure [3.103\)](#page-170-2). During ECU config-

• ... the ECU Extract of System Configuration, where the needed part of the overall

• ... references to information about all BSW modules present on the ECU. Such BSW modules are described by [BswModuleDescription](#page-236-0)s, providing for in-

stance information about the interfaces that the modules offer or require.

32 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-31-0"></span>representing a BSW composition. A constraint defined at this level holds true for all referenced Bsw Implementations. Note, that multiple implementations of the same basic software module could be

TimingDescriptions aggregated by BswCompositionTiming are restricted to event chains referring to

events which are derived from the class TDEventBswInternalBehavior and TDEventBsw.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:**atp.recommendedPackage=TimingExtensions

<span id="page-31-3"></span>*Element*, *[Referrable](#page-260-0)*, *[TimingExtension](#page-276-0)*

*Attribute Type Mult. Kind Note*

uration, this artifact is filled amongst others with ...

system description for the respective ECU is extracted.

*[00001\)](#page-19-1)*

*Class* **BswCompositionTiming**

involved.

*Aggregated by* ARPackage.element

**[Description is complete](#page-16-5)**.c*()*

<span id="page-31-1"></span>**3.1.5 EcuTiming**

**Figure 3.7: An example of data flow, whose timing behavior is in scope of ECU view**

In this view, timing can reference all the ECU-relevant information: The deployed software component instances, the ECU related interactions including bus communication, Basic Software, etc. In other words, the [EcuTiming](#page-32-1) has the same expressivity as the System Timing view but only focusing on one specific ECU in the system's topology. In addition, the entire BSW can be considered during timing modeling, because the complete composition and internal structure of the BSW modules are known. The internals of BSW modules and the inter-relations between BS modules are of interest in

<span id="page-32-0"></span>**[TPS\_TIMEX\_00036] Purpose of [EcuTiming](#page-32-1)** dThe element [EcuTiming](#page-32-1) aggregates all timing information, timing descriptions and timing constraints, that is related to the

this timing view. The information is attached to the [EcucValueCollection](#page-246-0).

*Note* A model element used to define timing descriptions and constraints within the scope of one ECU

*Base [ARElement](#page-228-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-32-2"></span>[EcucValueCollection](#page-246-0) 0..1 ref This defines the scope of an EcuTiming. All

**Table 3.6: EcuTiming**

33 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TimingDescriptions aggregated by EcuTiming are allowed to use all events derived from the class Timing

corresponding timing descriptions and constraints shall

be defined within this scope.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:**atp.recommendedPackage=TimingExtensions

*Element*, *[Referrable](#page-260-0)*, *[TimingExtension](#page-276-0)*

*Attribute Type Mult. Kind Note*

ECU View.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

*Aggregated by* ARPackage.element

ecu Configuration <span id="page-32-1"></span>configuration.

DescriptionEvent.

*Class* **EcuTiming**

<span id="page-33-1"></span>**[constr\_6852] Existence of [EcuTiming](#page-32-1).[ecuConfiguration](#page-32-2)** dFor each [EcuTim](#page-32-1)[ing](#page-32-1), the reference to [EcucValueCollection](#page-246-0) in the role [ecuConfiguration](#page-32-2) shall exist at least once **[at the time when the Ecu Timing Description is](#page-17-1)**

Compared to the specification of a system's functional behavior, the specification of its timing behavior requires additional information to be captured. Not only the eventual occurrence of events but also their exact timing or the concurrency of various events become important. Therefore, in the specification of timing extensions for AUTOSAR, the *event* is the basic entity. This event is used to refer to an observable behavior within a system at a certain point in time. Example: (e.g. the activation of a [RunnableEn-](#page-262-0)

Having to deal with different abstraction levels and views (see chapter [3.1\)](#page-23-1), and in order to avoid semantic confusion with existing concepts, a new abstract type [TimingDe](#page-275-0)[scriptionEvent](#page-275-0) (see section [3.5.2\)](#page-53-0) is introduced as a formal basis for the timing extensions. Depending on the model entity and the associated observable behavior,

For the analysis of a system's timing behavior usually not only single events but also the correlation of different events is of fundamental importance. To relate timing events to each other, a further concept called [TimingDescriptionEventChain](#page-276-1) (see section [3.5.1\)](#page-45-0) is introduced. Hereby, it is important to note that for the events referred to within an event chain a functional dependency is implicitly assumed. This means that an event of a chain somehow causes subsequent chain events. An example for an endto-end event chain with bus communication is depicted in Figure [3.5](#page-28-1) in chapter [3.1.](#page-23-1) This event chain describes the path from software component instance "SWC1" to

Based on events and event chains, it is possible to express various specific timing constraints derived from the abstract type [TimingConstraint](#page-275-2). These timing constraints specify the expected timing behavior. As timing constraints shall be valid independently from implementation details, they are also expressed on a abstract level by referencing the above introduced formal basis of [TimingDescriptionEvent](#page-275-0)s and [TimingDe-](#page-276-1)

Thus, by means of events, event chains and timing constraints defined on top of these, a separate central timing specification can be provided, decoupling the expected timing behavior from the actually implemented behavior. This approach supports timing

34 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

contracts for AUTOSAR systems in a top-down as well as bottom-up approach.

<span id="page-33-0"></span>**3.2 Formal specification of timing behavior**

specific timing events are defined and linked to the different views.

[tity](#page-262-0), the transmission of a frame etc.)

software component instance "SWC3".

[scriptionEventChain](#page-276-1)s.

**[complete](#page-17-1)**.c*()*

<span id="page-34-0"></span>**3.3 Specifying Time Sets**

<span id="page-34-1"></span>**3.3.1 Example**

the right hand side in Figure [3.8.](#page-34-2)

Sometimes it is necessary to specify that there are several alternatives with regard to timing requirements. For example, quite often it is reasonable to specify that a runnable entity shall be periodically activated either at 1ms, 2ms, 5ms, 8ms, or 10ms. In other words, it is perfectly fine to decide that the runnable entity is activated every 8ms. Indeed, it is allowed to activate the runnable entity either at 1ms, 2ms, 5ms, 8ms, or 10ms. Hence, there should be a means to specify such time sets which contain all

For the purpose of specifying time sets the timing extensions utilize the "Variant Handling" capabilities specified and described in [\[7\]](#page-12-6). In the following sub-section an exam-

As shown in Figure [3.8](#page-34-2) a software component called "PlainVanillaSwc" consists of one runnable entity named "RunnableEntityOne". This runnable entity calculates the value of the variable "DataElementTwo" based on the value of the variable "DataElementOne". The latter variable is received via the required port called "rPortOne" and the former one is written to the provided port named "pPortOne". In the example three alternatives for activating the runnable entity are specified and shown in the table on

<span id="page-34-2"></span>**Figure 3.8: Example of a set of timings specified for a Runnable Entity.**

35 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

allowed timings, like in case of activating a runnable entity at {1, 2, 5, 8, 10} ms.

ple is given describing how to specify time sets with the mentioned capabilities.

In listing [A.1](#page-183-3) the SWC ports, interfaces, data elements, and internal behavior (respectively the runnable entity and the data accesses carried out by the runnable entity) are

In listing [A.2,](#page-184-1) represents the software component timing called "swctPlainVanillaSwc". It specifies the timing descriptions and timing requirements. The timing descriptions describe the events that are related to the runnable entity of the software component "PlainVanillaSwc", in particular the activation event "RunnableEntityOneActivated", start event "RunnableEntityOneStarted" and termination event "RunnableEntityOneTerminated" of the runnable entity "RunnableEntityOne". In addition, a timing description event chain "CalculateValueOfDataElementTwo" is specified that describes the causal relationship between the events "RunnableEntityOneActivated" and

The timing requirements specify three variants of the periodic event triggering constraint named "PeriodicActivationRunnableEntityOne" describing the *periodic* activation of the runnable entity "RunnableEntityOne". The following alternatives are specified: 1ms, 5ms and 10ms. In addition, three alternatives for latency timing constraints, named "ResponseTimeForCalculatingDataElementTwo", are specified that are imposed on the response time of the runnable entity. Technically, the scope of this timing constraint is the event chain "CalculateValueOfDataElementTwo" mentioned

The third and last part of the AUTOSAR ARXML, shown in listing [A.3,](#page-187-1) specifies the system constant called "ScTimingRunnableEntityOne" that eventually is used to select the specific variant of the required timing—the activation frequency and response time of the runnable entity. The selected variant is specified by the system constant's value in the [SwSystemconstantValueSet](#page-268-1). In the given example the first variant "Timing1"

In almost all cases, systems, and the application software executed in those systems, operate under various conditions, like normal condition, error condition, start-up condition, etc. During the operation of such systems the conditions may change at any time. As a consequence timing constraints imposed on the system may vary depending on these conditions, too. The AUTOSAR Timing Extensions provide means to support the description of timing constraints depending on such conditions by *Conditional Timing*

In the following some examples are given that demonstrate the necessity for conditional

Almost all software management systems controlling an internal combustion engine shall maintain a constant temperature of the coolant to ensure the optimal operation under specific conditions. For example, critical thermal conditions may occur that may lead to severe damage of the engine's mechanical components. In order to prevent the

36 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

described (as per Figure [3.8\)](#page-34-2).

"RunnableEntityOneTerminated".

before.

is selected.

<span id="page-35-0"></span>**3.4 Timing Conditions**

as described in this section.

timing constraints.

engine's mechanical components from being damaged the software application shall respond faster than in the nominal case. Therefore, different timing constraints are

<span id="page-36-0"></span>**Figure 3.9: Rough sketch of an AUTOSAR software component (SW-C) controlling the coolant temperature (TCO) of an internal combustion engine. This SW-C shall consider various modes of operation as shown in the lower left corner of the components, namely the mode ports called "Ignition Key Position", "Engine Operating States", and "Engine**

As shown in Figure [3.9](#page-36-0) the software component controlling the coolant temperature requires information on the current operating conditions of the internal combustion engine. Depending on these conditions different timing constraints are imposed on an event chain requiring different reaction time constraints. In one situation, the reaction time shall be much faster than in other situation. For example, the mode port called "Engine Operating States" indicates a specific condition respectively *mode* the internal combustion engine operates in. In this specific mode it may happen that the internal combustion engine faces a critical thermal condition. In order to prevent the engine from being damaged the Electronically Controlled Thermostat (ETC) shall be actuated much faster (client port called "ECT Actuator") than in other cases. This is accomplished by specifying a tighter reaction time for this condition; and under any other condition the reaction time may be more relaxed. Besides this particular example, there are a lot more cases where the timing constraints imposed on given event chains

In dependable systems an application is typically designed in a fault tolerant manner. It either operates under normal condition — normal mode — or under failure condition — failure mode. As sketched in the upper part of Figure [3.10](#page-37-0) in such an application a number of runnable entities process the values of three sensors. In a first step the sensor values are corrected by a runnable entity and are passed to another runnable

37 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

change depending on the internal combustion engines mode.

imposed on a given event chain depending on a known condition.

**Start and Stop".**

entity of the application that utilizes a control algorithm to calculate an output. This output value is used to control an actuator or is processed by other runnable entities in the system. In the same application another runnable entity checks the plausibility of the values received from the sensors. The purpose of this runnable entity is to determine any unexpected and implausible deviation from the expected values of each sensor. If such an deviation is detected by the runnable entity checking the plausibility of the sensor values then a runnable entity correcting the sensor values is notified about this condition, namely indicating a failure of one of the sensors. The runnable entity correcting the sensor values is capable of deriving the value of the erroneous sensor based on the values of the other sensors which monitor other physical properties. Thus, the application is operating under different conditions — normal and failure mode — and with regard to the software implementation this results in different worst case execution

<span id="page-37-0"></span>**Figure 3.10: Generic fault tolerant control application**

Assumed the application executing the three runnable entities is mapped to an ECU executing already runnable entities of another application. The runnable entities of these two applications are executed in the context of two tasks called "Task Control" and "Task Application". The former task executes the runnable entities of the given fault tolerant application and the latter task executes the application already being mapped to the ECU and consisting of a number of runnable entities. Both tasks respectively applications are activated periodically every 9ms. The task "Task Control" has a deadline of 7ms and the task "Task Application" has a deadline of 4ms. As mentioned above the first application operates under two different conditions: Under normal condition the execution time of the runnable entities does not exceed 5ms, and under failure condition the execution time of the runnable entities increases to 7ms due to the additional time required for executing the algorithm to derive the value of the erroneous sensor.

38 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

times of the runnable entity correcting the sensor values.

Identifiable

A rough sketch of the task schedule containing both tasks is given in the lower part of Figure [3.10.](#page-37-0) On the left hand side the fault tolerant application is operating under normal conditions and on the right hand side this application is operating under failure condition. In this case — failure condition — the execution time (3ms) of the task "Task Application" leads to a violation of the schedule, which means that the two applications cannot be integrated onto the same ECU unless both applications are mapped onto a more powerful ECU — resulting in a decrease of execution times. Another possibility would be that the application executed by the task "Task Application" provides capabilities to operate under degraded conditions resulting in a shorter execution time, for

However, in the cases described above timing constraints imposed on timing properties of software components and/or runnable entities depend on specific conditions a system shall operate properly. The AUTOSAR Timing Extensions are capable of specifying timing constraints for specific conditions as shown in Figure [3.11.](#page-38-3) Such a timing

**Figure 3.11: Conditional Timing Constraint**

Since a [TimingConstraint](#page-275-2) plays either the role of a timing requirement or timing guarantee the dependency on a condition can be specified on both types of timing

<span id="page-38-0"></span>**[TPS\_TIMEX\_00049] Purpose of [TimingCondition](#page-39-0)** dThe purpose of the [Tim](#page-39-0)[ingCondition](#page-39-0) is to describe a condition a timing constraint is depending on.c*[\(RS\\_-](#page-19-2)*

<span id="page-38-1"></span>**[TPS\_TIMEX\_00050] Purpose of [TimingConditionFormula](#page-40-0)** dThe purpose of the [TimingConditionFormula](#page-40-0) is to specify an expression describing a dependency on

<span id="page-38-2"></span>**[TPS\_TIMEX\_00051] Purpose of [TimingExtensionResource](#page-40-1)** dThe purpose of the [TimingExtensionResource](#page-40-1) is to subsume a number of re-usable elements, like instance references to various timing relevant elements, that are referenced from within a [TimingConditionFormula](#page-40-0). These elements of a [TimingExtensionResource](#page-40-1) are related to the context of the aggregating — *parent* — [TimingExtension](#page-276-0).c*[\(RS\\_-](#page-19-2)*

39 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-38-3"></span>TimingCondition +timingCondition

0..1

constraint is valid if and only if the given timing condition holds.

Identifiable Traceable

TimingConstraint

information, namely timing constraint and timing property.

a specific condition.c*[\(RS\\_TIMEX\\_00011\)](#page-19-2)*

example 2ms.

*[TIMEX\\_00011\)](#page-19-2)*

*[TIMEX\\_00011\)](#page-19-2)*

TimingExtensionResource

«atpVariation,atpSplitable»

Identifiable

0..1+timingConditionFormula

+timingEvent

+timingVariable

+timingArgument

+timingMode

0..1

0..1

0..1

0..1

0..\* +timingCondition

ARElement

FormulaExpression «atpMixedString» TimingConditionFormula

*Class* **TimingCondition**

AtpInstanceRef

<span id="page-39-0"></span>**Figure 3.12: Conditional Timing**

*Note* A TimingCondition describes a dependency on a specific condition. The element owns an expression

5

40 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Identifiable

+timingMode 0..\*

+timingVariable 0..\*

+timingArgument

0..\*

«atpVariation,atpSplitable»

ModeInBswInstanceRef

Identifiable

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

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

which describes the timing condition dependency.

TimingCondition

+timingCondition

0..1

«atpVariation,atpSplitable»

TimingExtension

AUTOSAR CP R22-11

Identifiable

«atpVariation,atpSplitable

0..1 aggr This is the expression describing the dependency on a

0..1 ref This refers to an argument of an operation call.

condition.

0..1 ref This refers to a variable.

operation call.

declaration.

**Tags:**

5

41 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:**

<span id="page-40-1"></span>**Table 3.8: TimingConditionFormula**

*Note* A TimingExtensionResource provides the capability to contain instance references referred from within a

<span id="page-40-3"></span>timingMode [TimingModeInstance](#page-42-0) \* aggr This refers to an instance reference of a mode

expression describing the dependency on a specific

\* aggr This refers to an instance reference of an argument of an

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Mode.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=timingMode.shortName, timing

Argument.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=timingArgument.shortName, timing

<span id="page-40-0"></span>specific condition.

4

**Table 3.7: TimingCondition**

*Note* A TimingConditionFormula describes a specific dependency. The expression shall be a boolean expression addressing modes, variables, arguments, and/or events.

timingCondition [TimingCondition](#page-39-0) 0..1 ref This refers to a timing condition that is part of an

*Class* **TimingCondition**

<span id="page-40-2"></span>timingCondition Formula

*Aggregated by [TimingExtension](#page-276-0)*[.timingCondition](#page-277-0)

*Base ARObject*, *[FormulaExpression](#page-248-0)*

timingArgument [AutosarOperation](#page-86-0)

timingVariable [AutosarVariable](#page-85-0)

[Instance](#page-85-0)

*Class* **TimingExtensionResource**

*Aggregated by [TimingExtension](#page-276-0)*[.timingResource](#page-278-0)

<span id="page-40-4"></span>[ArgumentInstance](#page-86-0)

timingArgument [AutosarOperation](#page-86-0)

timing condition formula.

*Aggregated by* [TimingCondition](#page-39-0)[.timingConditionFormula](#page-40-2)

[ArgumentInstance](#page-86-0)

*Attribute Type Mult. Kind Note*

[TimingCondition](#page-40-0) [Formula](#page-40-0)

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

*Class* <<atpMixedString>> **TimingConditionFormula**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

timingEvent [TimingDescriptionEvent](#page-275-0) 0..1 ref This refers to a timing event. timingMode [TimingModeInstance](#page-42-0) 0..1 ref This refers to a mode declaration.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

\* aggr This refers to an instance reference of a variable. **Stereotypes:** atpSplitable; atpVariation

> Variable.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=timingVariable.shortName, timing

4

**Table 3.9: TimingExtensionResource**

+contextBswImplementation

+contextModeDeclarationGroupPrototype

«atpVariation,atpSplitable»

**Figure 3.13: Instance Reference Mode for Basic Software Module**

Since the notion of "Type and Prototype" is not supported by the Basic Software Module Description Template, the element [ModeInBswInstanceRef](#page-42-1) is not a specialization of [AtpInstanceRef](#page-230-1). Therefore, the directed association playing the role of "base" is not

42 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+modeDeclaration

+initialMode 0..1

0..\*

**Tags:**

0..1

*Class* **TimingExtensionResource**

<span id="page-41-0"></span>[Instance](#page-85-0)

ModeInSwcBswInstanceRef ModeInBswInstanceRef

> AtpStructureElement Identifiable

ModeDeclaration

0..1

+targetModeDeclaration

present.

timingVariable [AutosarVariable](#page-85-0)

AUTOSAR CP R22-11

InternalBehavior

Implementation

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

AtpPrototype

+providedModeGroup 0..\*

«atpVariation,atpSplitable»

ARElement AtpBlueprint AtpBlueprintable AtpType

ModeDeclarationGroupPrototype

«isOfType»

0..1 {redefines atpType}

+type

BswModuleDescription

+ moduleId: PositiveInteger [0..1]

«atpVariation,atpSplitable»

0..1

+requiredModeGroup 0..\*

BswInternalBehavior

+behavior 0..1

«atpSplitable»

+internalBehavior 0..\*

BswImplementation

+ arReleaseVersion: RevisionLabelString [0..1] + vendorApiInfix: Identifier [0..1]

ModeDeclarationGroup

Components::SwComponentType

Components::PortPrototype

«atpVariation,atpSplitable» +port 0..\*

Composition::SwComponentPrototype

+contextComponent

+/base

0..1 {redefines atpBase}

+contextPort

0..\* {subsets atpContextElement}

0..1 {subsets atpContextElement}

+contextModeDeclarationGroupPrototype 0..1 {subsets atpContextElement}

«atpVariation,atpSplitable»

**Figure 3.14: Instance Reference Mode for Software Component**

*Note* This class specifies the mode declaration to be checked in a specific instance of a mode declaration

<span id="page-42-1"></span>**Table 3.10: TimingModeInstance**

*Note* Instance reference to be capable of referencing a specific ModeDeclaration of a ModeDeclarationGroup

5

43 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

group. This is used in a timing condition formula as an operand of the unary timing function TIMEX\_mode Active to check whether the mode declaration is active at the point in time this expression is evaluated.

context.

0..1 aggr This refers to a specific mode declaration in the given

«atpDerived»

ModeDeclaration:: ModeDeclarationGroupPrototype

«isOfType»

0..1 {redefines atpType}

+type

ModeDeclaration::ModeDeclarationGroup

AtpInstanceRef ModeInSwcBswInstanceRef

> AtpStructureElement Identifiable

0..1 {redefines atpTarget}

> <span id="page-42-0"></span>+initialMode 0..1

0..\*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

*Aggregated by* [TDEventOccurrenceExpression](#page-84-0)[.mode,](#page-84-1) [TimingExtensionResource.](#page-40-1)[timingMode](#page-40-3)

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

Prototype utilized in a BSW module.

*Base ARObject*, *ModeInSwcBswInstanceRef*

+modeDeclaration

ModeDeclaration::ModeDeclaration

+targetModeDeclaration

*Class* **TimingModeInstance**

modeInstance ModeInSwcBsw

<span id="page-42-2"></span>InstanceRef

*Class* **ModeInBswInstanceRef**

ModeInSwcInstanceRef

AUTOSAR CP R22-11

AtpBlueprintable AtpPrototype

AtpPrototype

AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

ARElement AtpBlueprint AtpBlueprintable AtpType

4

[BswImplementation](#page-231-0) 0..1 ref Specifies the BSW implementation that manifests the context.

<span id="page-43-1"></span>[ModeDeclaration](#page-256-1) 0..1 ref Specifies the specific mode declaration in the given context.

**Table 3.11: ModeInBswInstanceRef**

<span id="page-43-7"></span>**[constr\_6853] Existence of [ModeInBswInstanceRef](#page-42-1).[contextModeDeclara](#page-43-0)[tionGroupPrototype](#page-43-0)** dFor each [ModeInBswInstanceRef](#page-42-1), the reference to [Mod](#page-256-0)[eDeclarationGroupPrototype](#page-256-0) in the role [contextModeDeclarationGroup-](#page-43-0)[Prototype](#page-43-0) shall exist at least once **[at the time when the Bsw Timing De-](#page-16-5)**

<span id="page-43-8"></span>**[constr\_6854] Existence of [ModeInBswInstanceRef](#page-42-1).[targetModeDeclaration](#page-43-1)** dFor each [ModeInBswInstanceRef](#page-42-1), the reference to [ModeDeclaration](#page-256-1) in the role [targetModeDeclaration](#page-43-1) shall exist at least once **[at the time when the Bsw](#page-16-5)**

*Note* Instance reference to be capable of referencing a ModeDeclaration at a specific Mode Switch Port of a

<span id="page-43-6"></span>base [SwComponentType](#page-267-0) 0..1 ref Specifies the SW component representing the base of the

<span id="page-43-4"></span>contextPort [PortPrototype](#page-258-0) 0..1 ref Specifies the port prototype representing the context.

**Table 3.12: ModeInSwcInstanceRef**

44 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

context.

context.

<span id="page-43-5"></span>[ModeDeclaration](#page-256-1) 0..1 ref Specifies the specific mode declaration in the given context.

**Stereotypes:** atpDerived **Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=50

manifests the context. **Tags:**xml.sequenceOffset=40

0..1 ref Specifies the mode declaration group prototype that

\* ref Specifies the SW component prototype representing the

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=30

manifests the context. **Tags:**xml.sequenceOffset=20

0..1 ref Specifies the mode declaration group prototype that

*Class* **ModeInBswInstanceRef**

<span id="page-43-0"></span>[Prototype](#page-256-0)

**[scription is complete](#page-16-5)**.c*()*

*Class* **ModeInSwcInstanceRef**

<span id="page-43-2"></span>SW-C.

*Aggregated by* [TimingModeInstance.](#page-42-0)[modeInstance](#page-42-2)

[SwComponent](#page-267-1) [Prototype](#page-267-1)

<span id="page-43-3"></span>[Prototype](#page-256-0)

[ModeDeclarationGroup](#page-256-0)

**[Timing Description is complete](#page-16-5)**.c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

*Base ARObject*, *[AtpInstanceRef](#page-230-1)*, *ModeInSwcBswInstanceRef*

*Attribute Type Mult. Kind Note*

contextBsw Implementation

contextMode Declaration GroupPrototype

targetMode Declaration

context Component

contextMode Declaration GroupPrototype

targetMode Declaration

*Aggregated by* [TimingModeInstance.](#page-42-0)[modeInstance](#page-42-2)

*Attribute Type Mult. Kind Note*

[ModeDeclarationGroup](#page-256-0)

<span id="page-44-2"></span>**[constr\_6855] Existence of [ModeInSwcInstanceRef](#page-43-2).[contextModeDeclara](#page-43-3)[tionGroupPrototype](#page-43-3)** dFor each [ModeInSwcInstanceRef](#page-43-2), the reference to [Mod](#page-256-0)[eDeclarationGroupPrototype](#page-256-0) in the role [contextModeDeclarationGroup-](#page-43-3)[Prototype](#page-43-3) shall exist at least once **[at the time when the Swc Timing De-](#page-16-6)**

<span id="page-44-3"></span>**[constr\_6856] Existence of [ModeInSwcInstanceRef](#page-43-2).[contextPort](#page-43-4)** dFor each [ModeInSwcInstanceRef](#page-43-2), the reference to [PortPrototype](#page-258-0) in the role [con](#page-43-4)[textPort](#page-43-4) shall exist at least once **[at the time when the Swc Timing De-](#page-16-6)**

<span id="page-44-4"></span>**[constr\_6857] Existence of [ModeInSwcInstanceRef](#page-43-2).[targetModeDeclaration](#page-43-5)** dFor each [ModeInSwcInstanceRef](#page-43-2), the reference to [ModeDeclaration](#page-256-1) in the role [targetModeDeclaration](#page-43-5) shall exist at least once **[at the time when the Swc](#page-16-6)**

<span id="page-44-5"></span>**[constr\_6899] Existence of [ModeInSwcInstanceRef](#page-43-2).[base](#page-43-6)** dFor each [ModeIn-](#page-43-2)[SwcInstanceRef](#page-43-2), the reference to [SwComponentType](#page-267-0) in the role [base](#page-43-6) shall exist at least once **[at the time when the Swc Timing Description is com-](#page-16-6)**

The [TimingDescription](#page-275-1) is an abstract class which provides the base for the two abstract sub-classes [TimingDescriptionEventChain](#page-276-1) and [TimingDescription-](#page-275-0)[Event](#page-275-0) - which further provide the base for the respective concrete event types as

TimingDescription

<span id="page-44-1"></span>+response

**Figure 3.15: TimingDescription**

45 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+stimulus

0..1

0..1

Identifiable

TimingDescriptionEvent

shown in Figure [3.15.](#page-44-1) These are detailed in the next sections.

+segment 0..\*

TimingDescriptionEventChain + isPipeliningPermitted: Boolean [0..1]

**[scription is complete](#page-16-6)**.c*()*

**[scription is complete](#page-16-6)**.c*()*

<span id="page-44-0"></span>**3.5 TimingDescription**

**[plete](#page-16-6)**.c*()*

**[Timing Description is complete](#page-16-6)**.c*()*

<span id="page-45-0"></span>**3.5.1 TimingDescriptionEventChain**

its *stimulus* and *response* [\[constr\\_4515\]](#page-46-0).

**[subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

**[subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

**[subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

before.

views.

A timing event chain describes a causal order for a set of functionally dependent timing events. Each event chain defines at least the relationship between two differing events,

This means that if the stimulus event occurs then the response event occurs after or in other words the response event follows if and only if the stimulus event occurred

<span id="page-45-1"></span>**[TPS\_TIMEX\_00002] Purpose of [TimingDescriptionEventChain](#page-276-1)** dThe element [TimingDescriptionEventChain](#page-276-1) is used to specify a causal relationship between timing description events and their occurrences during the runtime of a system.c*[\(RS\\_-](#page-19-1)*

<span id="page-45-2"></span>**[constr\_6895] Existence of [TimingDescriptionEventChain](#page-276-1).[response](#page-276-2)** dFor each [TimingDescriptionEventChain](#page-276-1), the reference in the role [response](#page-276-2) shall exist **[at the imposition time associated with the concrete](#page-17-2)**

<span id="page-45-3"></span>**[constr\_6896] Existence of [TimingDescriptionEventChain](#page-276-1).[stimulus](#page-276-3)** dFor each [TimingDescriptionEventChain](#page-276-1), the reference in the role [stimu](#page-276-3)[lus](#page-276-3) shall exist **[at the imposition time associated with the concrete](#page-17-2)**

<span id="page-45-4"></span>**[constr\_6897] Existence of [TimingDescriptionEventChain](#page-276-1).[segment](#page-276-4)** dFor each [TimingDescriptionEventChain](#page-276-1), the reference in the role [segment](#page-276-4) shall exist at least once **[at the imposition time associated with the concrete](#page-17-2)**

Thus, by means of an event chain, the correlation between a stimulation of a system and its corresponding response can be explicitly described, and used as a formalized definition of the scope for timing constraints. This is important, because timing constraints refer to a specific part of the overall system's timing and need clear validity semantics. Figure [3.16](#page-46-1) shows an event chain "End-to-End Timing" describing the causal dependency between "Sensor" and "Actuator". The sequence of event chain segments shows the details of "End-to-End Timing" according to the AUTOSAR timing

46 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*[TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00004,](#page-19-3) [RS\\_TIMEX\\_00005,](#page-19-4) [RS\\_TIMEX\\_00009\)](#page-19-5)*

<span id="page-46-1"></span>**Figure 3.16: Example of an end-to-end event chain between sensor sampling and actua-**

<span id="page-46-5"></span>**[TPS\_TIMEX\_00111]**{DRAFT} **Semantics of [TimingDescriptionEventChain](#page-276-1)[.](#page-276-3) [stimulus](#page-276-3)** dA [stimulus](#page-276-3) represents the starting point (or initial [TimingDescrip-](#page-275-0)

<span id="page-46-6"></span>**[TPS\_TIMEX\_00114]**{DRAFT} **Semantics of [TimingDescriptionEventChain](#page-276-1)[.](#page-276-2) [response](#page-276-2)** dA [response](#page-276-2) represents the end point (or final [TimingDescription-](#page-275-0)

<span id="page-46-0"></span>**[constr\_4515] Orthogonality of [stimulus](#page-276-3) and [response](#page-276-2) in a [TimingDescrip](#page-276-1)[tionEventChain](#page-276-1)** dThe reference [TimingDescriptionEventChain](#page-276-1).[stimulus](#page-276-3) and the reference [TimingDescriptionEventChain](#page-276-1).[response](#page-276-2) shall not reference

Depending on the value of the [category](#page-254-0)s of the [TimingDescriptionEventChain](#page-276-1),

<span id="page-46-4"></span>**[TPS\_TIMEX\_00110]**{DRAFT} **Standardized [category](#page-254-0)s of [TimingDescription-](#page-276-1)[EventChain](#page-276-1)** dAUTOSAR standardizes the following [category](#page-254-0)s of [TimingDe-](#page-276-1)

<span id="page-46-2"></span>• [STANDARD](#page-46-2): No specific semantics are imposed on the [TimingDescription-](#page-276-1)

<span id="page-46-3"></span>• [LET\\_INTERVAL](#page-46-3): The [TimingDescriptionEventChain](#page-276-1) represents an LET in-

47 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[tionEvent](#page-275-0)) of a [TimingDescriptionEventChain](#page-276-1)c*()*

[Event](#page-275-0)) of a [TimingDescriptionEventChain](#page-276-1)c*()*

the same [TimingDescriptionEvent](#page-275-0).[shortName](#page-260-1).c*()*

[EventChain](#page-276-1). It indicates the standard behavior.

it may be used in different use-cases.

[scriptionEventChain](#page-276-1) and their semantics:

• undefined: as per [STANDARD](#page-46-2)

terval

**tor access**

<span id="page-47-2"></span>• [SL\\_LET\\_INTERVAL](#page-47-2): The [TimingDescriptionEventChain](#page-276-1) represents a SL-

<span id="page-47-6"></span>**[constr\_4560] Restriction of [TimingDescriptionEventChain](#page-276-1).[category](#page-254-0)** dAny [TimingDescriptionEventChain](#page-276-1).[category](#page-254-0) not in the list in [\[TPS\\_TIMEX\\_00110\]](#page-46-4)

<span id="page-47-3"></span>**[constr\_4516] Specifying event chain [segment](#page-276-4)s** dIf a [TimingDescription-](#page-276-1)[EventChain](#page-276-1) consists of further event chain [segment](#page-276-4)s then at least one sequence of event chain [segment](#page-276-4)s shall exist from the event chain's [stimulus](#page-276-3) to the [response](#page-276-2).c

<span id="page-47-4"></span>**[constr\_4517] Referencing no further event chain [segment](#page-276-4)s** dIf a [TimingDe](#page-276-1)[scriptionEventChain](#page-276-1) is not subdivided in further event chain [segment](#page-276-4)s, then the reference playing the role of [segment](#page-276-4) shall reference this [TimingDescription-](#page-276-1)[EventChain](#page-276-1). In other words, an event chain without any event chain [segment](#page-276-4)s shall

<span id="page-47-5"></span>**[constr\_4518] Specifying [stimulus](#page-276-3) event and [response](#page-276-2) event of first and last event chain segment** dThe [stimulus](#page-276-3) event of the first event chain segment and the [response](#page-276-2) event of the last event chain segment shall reference the [stimulus](#page-276-3) and [response](#page-276-2) of the parent event chain the event chain segments directly belong to.c*()*

The following subsections describe how to structure event chains for systems. Depending on the pre-conditions two different approaches can be distinguished: top-down

The decomposition respectively composition of event chains can be performed according to the software component hierarchy, but does not necessarily have to follow this hierarchy. The primary purpose is to increase respectively decrease granularity of the

Note that event chains are used in all AUTOSAR timing views and any composition and decomposition of event chains can be done across various AUTOSAR timing views.

In a first step the time critical path in the system is identified. This means that a causal relationship between a stimulus event and response event is described by an event

48 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

LET interval

shall be ignored.c*()*

<span id="page-47-0"></span>**3.5.1.1 Segments**

reference itself.c*()*

<span id="page-47-1"></span>**3.5.1.2 Approach**

timing descriptions.

**3.5.1.2.1 Decomposition**

(decomposition) and bottom-up (composition).

c*()*

*()*

chain. For this event chain a timing constraint is specified describing the time budget. The second step is to decompose this event chain into event chain segments which

Since event chain segments are event chains as well, these event chain segments can

Figure [3.17](#page-49-1) shows a time critical path between the event "requesting the brake pedal position" (*Stimulus*) and the event "making available the determined vehicle speed" (*Response*). This event chain (*EC*) is subject to a timing constraint, namely a [Laten](#page-112-0)[cyTimingConstraint](#page-112-0), and is budgeted accordingly. For example, the time budget

In subsequent steps of the development and with deeper knowledge about the system's dynamics, this event chain and its time budget can be split across the system's components. This results in the event chain segments *EC1*, *EC2* and *EC3* and their appropriate time budgets. The sum of these time budgets shall not exceed the given

In the first step the system is build up based on available software components including timing descriptions. In the second step available event chains are connected with each other. This results in a sequence of event chains where the response event of one event chain plays the role of the stimulus event of the subsequent event chain. In the third step, a high-level event chain is specified based on a sequence of available event chains which play the role of event chain *segments*. For this high-level event chain a time budget shall be specified. Finally, the aggregated time budget needs to be assessed if acceptable which means that the aggregated time budget shall be equal or

Figure [3.17](#page-49-1) shows the connected event chains *EC1*, *EC2* and *EC3*. For each event chain a time budget, using a [LatencyTimingConstraint](#page-112-0), is specified: The time budget of event chain *EC1* is 0.5 ms, of event chain *EC2* is 0.6 ms and of event chain *EC3* is 0.7 ms. The high-level event chain *EC* is a composition of the event chains *EC1*, *EC2* and *EC3*. The stimulus event of the high-level event chain is the event "requesting the brake pedal position" (*Stimulus*) and the response event of the high-level event chain is the event "making available the determined vehicle speed" (*Response*). Eventually, a time budget is assigned to the high-level event chain using a [Latency-](#page-112-0)[TimingConstraint](#page-112-0), for example 2 ms. This value is consistent with the aggregated

time budget of the event chain segments (0.5 ms + 0.6 ms + 0.7 ms = 1.8 ms).

49 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

implies that the given time budget gets split — decomposed —, too.

for the event chain *EC* is constrained by a maximum latency of 2 ms.

less than the time budget of the high-level event chain.

be subject to further decomposition.

time budget of 2 ms.

**3.5.1.2.2 Composition**

<span id="page-49-1"></span>**Figure 3.17: Example of a composed and decomposed event chain**

A sequence or hierarchy of event chains can form complex structures. However, if one of the aforementioned approaches is correctly followed then there is only a handful of patterns applicable. These patterns are introduced in the following with a simple

The most frequently used pattern is the sequence of events. Such a sequence de-

50 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

scribes a succession of causally related events without an alternative path.

<span id="page-49-0"></span>**3.5.1.3 Patterns**

**3.5.1.3.1 Sequence**

example.

<span id="page-50-0"></span>**Figure 3.18: Example of the "Sequence" pattern**

An example for this pattern is depicted in Figure [3.18.](#page-50-0) The event chains *EC1* through *EC3* define a causal relationship of events observed at a port of the SWC called *Brake*

The "Fork" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [3.19,](#page-51-0) which shows a path that forks because the SWC *Brake Controller* calculates the brake force value for each wheel (*EC5* through

51 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Pedal* and a port of the SWC called *Vehicle Speed Determination*.

common stimulus event and different response events.

**3.5.1.3.2 Fork**

*EC8*).

<span id="page-51-0"></span>**Figure 3.19: Example of the "Fork" and "Join" pattern**

The "Join" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [3.19](#page-51-0) which shows a path that joins because the SWC *Vehicle Speed Determination* aggregates the wheel speed values from individual

The "Alternative" pattern describes the constellation where more than one path between a stimulus and response event exists. This implies that at least one "Fork" is

The pattern is illustrated in Figure [3.20](#page-52-0) which shows that an event observed at a required port of the SWC *Motion Arbiter* leads to an occurrence of an event either at the port called *Deceleration* of the SWC *Brake Controller*, or at the port called *Acceleration* of the SW-C *Engine*. These alternative causal relationships are described by the event chains *EC2* and *EC4* in this figure. In either case, the deceleration or acceleration of the vehicle leads to the occurrence of an event at the provided port called *Vehicle Speed* of the SW-C *Vehicle Speed Determination* reporting the vehicle's speed. These alternative causal relationships are described by the event chains *EC3* and *EC5* which both reference the same response event. To fulfill the overall event chain, only one of

52 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

common response event and different stimulus events.

**3.5.1.3.3 Join**

wheels (*EC13* through *EC16*).

followed by at least one "Join".

the alternative paths shall have been occurred.

**3.5.1.3.4 Alternative**

<span id="page-52-0"></span>**Figure 3.20: Example of the "Alternative" pattern**

The "Cycle" pattern describes the constellation where a path from the response event

The pattern is illustrated in Figure [3.21](#page-53-2) which shows three event chains *EC8*, *EC12* and *EC17* forming a cycle. The stimulus event of event chain *EC8* is the response event of event chain *EC17*; and the response event of event chain *EC12* is the stimulus event of event chain *EC17*. Event chain *EC8* and *EC12* reference the same event in different roles, namely response event from event chain *EC8* perspective and stimulus event

Note that an event chain referencing the same event for its stimulus and its response is forbidden according to the constraint [\[constr\\_4515\]](#page-46-0). As a consequence a cycle con-

53 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

of an event chain leads to the stimulus of this event chain.

from the event chain *EC12* perspective.

sists of at least two event chains.

**3.5.1.3.5 Cycle**

<span id="page-53-2"></span>**Figure 3.21: Example of the "Cycle" pattern**

<span id="page-53-1"></span>**[TPS\_TIMEX\_00001] Purpose of [TimingDescriptionEvent](#page-275-0)** dThe element [Tim](#page-275-0)[ingDescriptionEvent](#page-275-0) and its specializations are used to describe the occurrences of an event which are observed at a specific location in a system during runtime re-

For example, this can be the start of a [RunnableEntity](#page-262-0) or storing a frame in the

An overview of the different event types is given in Figure [3.22.](#page-53-3) These are described

TimingDescription TimingDescriptionEvent

TDEventVfb TDEventCom TDEventBswInternalBehavior TDEventBsw

<span id="page-53-3"></span>**Figure 3.22: Overview of the different types of timing events**

Depending on the value of the [category](#page-254-0) of the [TimingDescriptionEvent](#page-275-0), it may

54 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

spectively the operation of the system.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

+occurrenceExpression

TDEventSLLET TDEventSwc TDEventComplex

hardware buffer of a communication controller.

0..1

in more detail in the following sub-sections.

TDEventOccurrenceExpression

be used in different use-cases.

<span id="page-53-0"></span>**3.5.2 TimingDescriptionEvent**

<span id="page-54-7"></span>**[TPS\_TIMEX\_00056] Standardized [category](#page-254-0)s of [TimingDescriptionEvent](#page-275-0) in Classic Platform** dAUTOSAR standardizes the following [category](#page-254-0)s of [TimingDe-](#page-275-0)

<span id="page-54-2"></span>• [STANDARD](#page-54-2): No specific semantics are imposed on the [TimingDescription-](#page-275-0)

<span id="page-54-3"></span>• [LET\\_RELEASE](#page-54-3): The [TimingDescriptionEvent](#page-275-0) represents the release/start

<span id="page-54-4"></span>• [LET\\_TERMINATE](#page-54-4): The [TimingDescriptionEvent](#page-275-0) represents the termina-

<span id="page-54-5"></span>• [SL\\_LET\\_RELEASE](#page-54-5): The [TimingDescriptionEvent](#page-275-0) represents the release/s-

<span id="page-54-6"></span>• [SL\\_LET\\_TERMINATE](#page-54-6): The [TimingDescriptionEvent](#page-275-0) represents the termi-

• DISPATCH\_ENTRY\_POINT: The [TimingDescriptionEvent](#page-275-0) marks the *dispatcher entry point* of a timing description event chain describing a dispatcher

• DISPATCH\_EXIT\_POINT: The [TimingDescriptionEvent](#page-275-0) marks the *dispatcher exit point* of a timing description event chain describing a dispatcher

<span id="page-54-8"></span>**[constr\_4559] Restriction of [TimingDescriptionEvent](#page-275-0).[category](#page-254-0)** dAny [Tim](#page-275-0)[ingDescriptionEvent](#page-275-0).[category](#page-254-0) not in the list in [\[TPS\\_TIMEX\\_00056\]](#page-54-7) shall be

Also note that information regarding the occurrence of a [TimingDescriptionEvent](#page-275-0)

<span id="page-54-1"></span>**[TPS\_TIMEX\_00016] Purpose of [TDEventVfb](#page-55-0)** dThe element [TDEventVfb](#page-55-0) and its specializations are used to describe the occurrences of an event which are observed

55 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

at a specific location in the VFB view.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

Events related to the VFB can be used during the specification of:

[scriptionEvent](#page-275-0) and their semantics:

• undefined: as per [STANDARD](#page-54-2)

tion/end point of an LET interval

tart point of an SL-LET interval

nation/end point of an SL-LET interval

associated with a software cluster

associated with a software cluster

is described separately in [3.6.1.](#page-93-0)

<span id="page-54-0"></span>**3.5.2.1 TDEventVfb**

• [VfbTiming](#page-26-0) [3.1.1](#page-24-0)

• [SwcTiming](#page-27-0) [3.1.2](#page-26-1)

• [SystemTiming](#page-29-2) [3.1.3](#page-27-1)

c*()*

ignored.c*()*

point of an LET interval

[Event](#page-275-0). It indicates the standard behavior.

AtpPrototype PortPrototype

+port 0..1

AtpStructureElement Identifiable

**InstanceRef implemented by:**[ComponentInComposition](#page-243-0)

+entryModeDeclaration 0..1

ModeDeclaration + value: PositiveInteger [0..1]

0..1 iref The context for the scope of this timing event.

[InstanceRef](#page-243-0)

• [EcuTiming](#page-32-1) [3.1.5](#page-31-1)

AutosarDataPrototype VariableDataPrototype

*Class TDEventVfb* (abstract)

component [SwComponent](#page-267-1)

*[00019\)](#page-20-0)*

<span id="page-55-2"></span>[Prototype](#page-267-1)

<span id="page-55-0"></span>Events::TDEventVfb

*Subclasses [TDEventVfbPort](#page-56-1)*, [TDEventVfbReference](#page-56-2) *Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

*Attribute Type Mult. Kind Note*

TimingDescriptionEvent TDEventVfb

TDEventVfbPort + isExternal: Boolean [0..1] TDEventVfbReference AtpBlueprintable

> +exitModeDeclaration 0..1

TDEventVariableDataPrototype TDEventOperation TDEventModeDeclaration TDEventTrigger

+dataElement 0..1 +operation 0..1 +trigger 0..1

AtpPrototype

**Figure 3.23: VFB events**

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingDescription](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

**Table 3.13: TDEventVfb**

<span id="page-55-1"></span>**[TPS\_TIMEX\_00042] Purpose of [TDEventVfbPort](#page-56-1)** dThe element [TDEventVfb-](#page-56-1)[Port](#page-56-1) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the VFB view.c*[\(RS\\_TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_-](#page-20-0)*

56 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1

+modeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events at Virtual Functional Bus (VFB) level.

AtpStructureElement Identifiable

ClientServerOperation + diagArgIntegrity: Boolean [0..1]

+referencedTDEventVfb

0..1

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1] AUTOSAR CP R22-11

AtpStructureElement Identifiable

Trigger + swImplPolicy: SwImplPolicyEnum [0..1]

related to hardware I/O, like physical sensors and actuators, at Virtual Functional Bus (VFB) level.

*Class TDEventVfbPort* (abstract)

level.

portPrototype Blueprint

<span id="page-56-1"></span>Events::TDEventVfb

*[DescriptionEvent](#page-275-0)*

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

**[Timing Description is complete](#page-16-3)**.c*()*

sary to specify the attribute [isExternal](#page-56-3).

*[\(RS\\_TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00019\)](#page-20-0)*

<span id="page-56-2"></span>Events::TDEventVfb

*[DescriptionEvent](#page-275-0) Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

are specified in other timing views.

*Attribute Type Mult. Kind Note*

*Class* **TDEventVfbReference**

referenced TDEventVfb

corresponding hardware I/O.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe specific timing event types at Virtual Functional Bus (VFB)

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventVfb](#page-55-0)*, *[TimingDescription](#page-275-1)*, *[Timing](#page-275-0)*

<span id="page-56-3"></span>isExternal [Boolean](#page-231-1) 0..1 attr This attribute is used to refer to external events that are

**Table 3.14: TDEventVfbPort**

<span id="page-56-5"></span>**[constr\_6885] Existence of [TDEventVfbPort](#page-56-1).[isExternal](#page-56-3)** dFor each [TDE](#page-56-1)[ventVfbPort](#page-56-1), the attribute [isExternal](#page-56-3) shall exist **[at the time when the VFB](#page-16-3)**

In order to support the description of timing events for hardware I/O already at VFBlevel (e.g. in order to refer to the point in time where data is generated by a physical sensor) without having the need to specify the concrete sensor hardware, it is neces-

If for a timing event of type [TDEventVfbPort](#page-56-1) the attribute is set to "TRUE", then the timing event refers to the point in time where the data is generated/processed by the

If the attribute is set to "FALSE", then the timing event refers to the point in time where

<span id="page-56-0"></span>**[TPS\_TIMEX\_00043] Purpose of [TDEventVfbReference](#page-56-2)** dThe element [TDE](#page-56-2)[ventVfbReference](#page-56-2) is used to reference timing description events already specified in other timing views. In other words, it enables one to re-use existing timing models.c

*Note* This is used to reference timing description events related to the Virtual Functional Bus (VFB) view which

<span id="page-56-4"></span>[TDEventVfb](#page-55-0) 0..1 ref The referenced timing description event.

**Table 3.15: TDEventVfbReference**

57 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventVfb](#page-55-0)*, *[TimingDescription](#page-275-1)*, *[Timing](#page-275-0)*

the data enters or leaves the respective port of the component at VFB-level.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

[PortPrototypeBlueprint](#page-259-1) 0..1 ref The PortPrototypeBlueprint is the scope of the timing event.

*Subclasses* [TDEventModeDeclaration,](#page-60-0) [TDEventOperation,](#page-59-1) [TDEventTrigger,](#page-62-0) [TDEventVariableDataPrototype](#page-57-1)

port [PortPrototype](#page-258-0) 0..1 ref The port scope of the timing event.

«enumeration» TDEventVariableDataPrototypeTypeEnum

 variableDataPrototypeSent variableDataPrototypeReceived

AtpBlueprintable AtpPrototype PortPrototype

<span id="page-57-4"></span>**[constr\_6886] Existence of [TDEventVfbReference](#page-56-2).[referencedTDEventVfb](#page-56-4)** dFor each [TDEventVfbReference](#page-56-2), the reference to [TDEventVfb](#page-55-0) in the role [refer](#page-56-4)[encedTDEventVfb](#page-56-4) shall exist **[at the time when the VFB Timing Descrip-](#page-16-3)**

<span id="page-57-0"></span>**[TPS\_TIMEX\_00017] [TDEventVariableDataPrototype](#page-57-1) specifies events observable at sender/receiver ports** dThe element [TDEventVariableDataProto](#page-57-1)[type](#page-57-1) is used to specify events, namely the receipt and sending of variable data prototypes, observable at required and provided sender/receiver ports.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

> +port 0..1

<span id="page-57-1"></span>**Figure 3.24: Variable Data Prototype**

**Table 3.16: TDEventVariableDataPrototype**

<span id="page-57-5"></span>**[constr\_6887] Existence of [TDEventVariableDataPrototype](#page-57-1).[tdEventVari](#page-57-2)[ableDataPrototypeType](#page-57-2)** dFor each [TDEventVariableDataPrototype](#page-57-1), the attribute [tdEventVariableDataPrototypeType](#page-57-2) shall exist **[at the time when](#page-16-3)**

58 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1 attr The specific type of this timing event.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to sender-receiver communication at VFB level. *Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventVfb](#page-55-0)*, *[TDEventVfbPort](#page-56-1)*, *[Timing](#page-275-1)*

dataElement [VariableDataPrototype](#page-279-0) 0..1 ref The referenced VariableDataPrototype

TDEventVariableDataPrototype + tdEventVariableDataPrototypeType: TDEventVariableDataPrototypeTypeEnum [0..1]

TDEventVfbPort + isExternal: Boolean [0..1]

> AutosarDataPrototype VariableDataPrototype

Events::TDEventVfb::VariableDataPrototype

*[Description](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

**[the VFB Timing Description is complete](#page-16-3)**.c*()*

*Attribute Type Mult. Kind Note*

+dataElement 0..1

*Class* **TDEventVariableDataPrototype**

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

<span id="page-57-3"></span>[TDEventVariableData](#page-58-1) [PrototypeTypeEnum](#page-58-1)

<span id="page-57-2"></span>tdEventVariable DataPrototype Type

TimingDescriptionEvent TDEventVfb

**[tion is complete](#page-16-3)**.c*()*

«enumeration» TDEventOperationTypeEnum

 operationCalled operationCallReceived operationCallResponseSent operationCallResponseReceived

AtpBlueprintable AtpPrototype PortPrototype

<span id="page-58-2"></span>**[constr\_6888] Existence of [TDEventVariableDataPrototype](#page-57-1).[dataElement](#page-57-3)** dFor each [TDEventVariableDataPrototype](#page-57-1), the reference to [VariableDat](#page-279-0)[aPrototype](#page-279-0) in the role [dataElement](#page-57-3) shall exist **[at the time when the VFB](#page-16-3)**

available in the related communication buffer (of the RTE) for the receiving SWC.

**Table 3.17: TDEventVariableDataPrototypeTypeEnum**

<span id="page-58-0"></span>**[TPS\_TIMEX\_00018] [TDEventOperation](#page-59-1) specifies events observable at client/server ports.** dThe element [TDEventOperation](#page-59-1) is used to specify events, namely the invocation of operations and their completion, observable at required and provided

+port

**Figure 3.25: Operation**

59 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1

A point in time where the referenced variable data prototype has been successfully transmitted and is

A point in time where the referenced variable data prototype has been successfully sent out by the sending SWC, so that it is available in the related communication buffer (of the RTE) for transmission.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventVariableDataPrototype

<span id="page-58-1"></span>Events::TDEventVfb::VariableDataPrototype

*Aggregated by* [TDEventVariableDataPrototype.](#page-57-1)[tdEventVariableDataPrototypeType](#page-57-2)

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**[Timing Description is complete](#page-16-3)**.c*()*

client/server ports.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

TimingDescriptionEvent TDEventVfb

TDEventOperation + tdEventOperationType: TDEventOperationTypeEnum [0..1]

TDEventVfbPort + isExternal: Boolean [0..1]

ClientServerOperation + diagArgIntegrity: Boolean [0..1]

+operation 0..1

AtpStructureElement

Identifiable

*Literal Description*

variableData PrototypeReceived

variableData PrototypeSent

*Enumeration* **TDEventVariableDataPrototypeTypeEnum**

*Class* **TDEventOperation**

tdEvent OperationType

**[plete](#page-16-3)**.c*()*

operationCall Received

operationCall ResponseReceived

operationCall ResponseSent <span id="page-59-1"></span>Events::TDEventVfb::Operation

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

*Enumeration* **TDEventOperationTypeEnum**

vided mode ports.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

*Literal Description*

*Aggregated by* [TDEventOperation.](#page-59-1)[tdEventOperationType](#page-59-3)

<span id="page-59-2"></span>Events::TDEventVfb::Operation

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

and has sent out a response. **Tags:**atp.EnumerationLiteralIndex=3

*Note* This is used to describe the specific event type of a TDEventOperation.

operationCalled A point in time where the referenced operation is called by the client SWC.

<span id="page-59-3"></span>[Enum](#page-59-2)

*[Description](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

<span id="page-59-4"></span>operation [ClientServerOperation](#page-242-0) 0..1 ref The referenced operation.

*Attribute Type Mult. Kind Note*

[TDEventOperationType](#page-59-2)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to client-server communication at VFB level.

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventVfb](#page-55-0)*, *[TDEventVfbPort](#page-56-1)*, *[Timing](#page-275-1)*

**Table 3.18: TDEventOperation**

<span id="page-59-5"></span>**[constr\_6889] Existence of [TDEventOperation](#page-59-1).[tdEventOperationType](#page-59-3)** dFor each [TDEventOperation](#page-59-1), the attribute [tdEventOperationType](#page-59-3) shall exist **[at](#page-16-3)**

<span id="page-59-6"></span>**[constr\_6890] Existence of [TDEventOperation](#page-59-1).[operation](#page-59-4)** dFor each [TDE](#page-59-1)[ventOperation](#page-59-1), the reference to [ClientServerOperation](#page-242-0) in the role [opera](#page-59-4)[tion](#page-59-4) shall exist **[at the time when the VFB Timing Description is com-](#page-16-3)**

A point in time where the call of the referenced operation is received by the server SWC.

**Table 3.19: TDEventOperationTypeEnum**

<span id="page-59-0"></span>**[TPS\_TIMEX\_00019] [TDEventModeDeclaration](#page-60-0) specifies events observable at mode ports.** dThe element [TDEventModeDeclaration](#page-60-0) is used to specify events, namely initiation and propagation of mode changes, observable at required and pro-

60 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

A point in time where the client SWC has received the response of the referenced operation call.

A point in time where the server SWC has terminated with the execution of the referenced operation,

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

**[the time when the VFB Timing Description is complete](#page-16-3)**.c*()*

0..1 attr The specific type of this timing event.

«enumeration» TDEventModeDeclarationTypeEnum

 modeDeclarationSwitchInitiated modeDeclarationSwitchCompleted

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the referenced ModeDeclaration.

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the referenced ModeDeclaration.

0..1 ref The referenced mode declaration group prototype.

0..1 attr The specific type of this timing event.

TimingDescriptionEvent

TDEventModeDeclaration

+ tdEventModeDeclarationType: TDEventModeDeclarationTypeEnum [0..1]

<span id="page-60-0"></span>**Figure 3.26: Mode Declaration**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to mode switch communication at VFB level.

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventVfb](#page-55-0)*, *[TDEventVfbPort](#page-56-1)*, *[Timing](#page-275-1)*

[ModeDeclaration](#page-256-1) 0..1 ref Optional parameter which refines the scope of the

[ModeDeclaration](#page-256-1) 0..1 ref Optional parameter which refines the scope of the

**Table 3.20: TDEventModeDeclaration**

61 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

AtpPrototype

ModeDeclarationGroupPrototype

Events::TDEventVfb::ModeDeclaration

*[Description](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

*Attribute Type Mult. Kind Note*

[ModeDeclarationGroup](#page-256-0)

<span id="page-60-2"></span>[Prototype](#page-256-0)

<span id="page-60-1"></span>[TDEventMode](#page-61-1) [DeclarationTypeEnum](#page-61-1)

+modeDeclaration 0..1

*Class* **TDEventModeDeclaration**

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

entryMode Declaration

exitMode Declaration

mode Declaration

tdEventMode DeclarationType TDEventVfb

TDEventVfbPort

+ isExternal: Boolean [0..1]

AUTOSAR CP R22-11

AtpBlueprintable AtpPrototype PortPrototype

+port

0..1

<span id="page-61-2"></span>**[constr\_6891] Existence of [TDEventModeDeclaration](#page-60-0).[tdEventModeDeclara](#page-60-1)[tionType](#page-60-1)** dFor each [TDEventModeDeclaration](#page-60-0), the attribute [tdEventModeDec](#page-60-1)[larationType](#page-60-1) shall exist **[at the time when the VFB Timing Description](#page-16-3)**

<span id="page-61-3"></span>**[constr\_6892] Existence of [TDEventModeDeclaration](#page-60-0).[modeDeclaration](#page-60-2)** dFor each [TDEventModeDeclaration](#page-60-0), the reference to [ModeDeclarationGroupPro](#page-256-0)[totype](#page-256-0) in the role [modeDeclaration](#page-60-2) shall exist **[at the time when the VFB](#page-16-3)**

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

**Table 3.21: TDEventModeDeclarationTypeEnum**

<span id="page-61-0"></span>**[TPS\_TIMEX\_00039] [TDEventTrigger](#page-62-0) specifies events observable at trigger ports** dThe element [TDEventTrigger](#page-62-0) is used to specify events, namely the activation and release of triggers, observable at required and provided trigger ports.c*[\(RS\\_-](#page-19-1)*

62 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

**[is complete](#page-16-3)**.c*()*

*Literal Description*

modeDeclaration SwitchCompleted

modeDeclaration SwitchInitiated

**[Timing Description is complete](#page-16-3)**.c*()*

*Enumeration* **TDEventModeDeclarationTypeEnum**

completed.

initiated.

*[TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00018\)](#page-20-1)*

<span id="page-61-1"></span>Events::TDEventVfb::ModeDeclaration

*Aggregated by* [TDEventModeDeclaration](#page-60-0)[.tdEventModeDeclarationType](#page-60-1)

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Note* This is used to describe the specific event type of a TDEventModeDeclaration

«enumeration» TDEventTriggerTypeEnum

 triggerReleased triggerActivated

AtpBlueprintable AtpPrototype PortPrototype

+port

0..1

<span id="page-62-0"></span>**Figure 3.27: Trigger**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventVfb](#page-55-0)*, *[TDEventVfbPort](#page-56-1)*, *[Timing](#page-275-1)*

<span id="page-62-2"></span>trigger [Trigger](#page-278-1) 0..1 ref The trigger which is provided (released) or required

**Table 3.22: TDEventTrigger**

<span id="page-62-3"></span>**[constr\_6893] Existence of [TDEventTrigger](#page-62-0).[tdEventTriggerType](#page-62-1)** dFor each [TDEventTrigger](#page-62-0), the attribute [tdEventTriggerType](#page-62-1) shall exist **[at the time](#page-16-3)**

<span id="page-62-4"></span>**[constr\_6894] Existence of [TDEventTrigger](#page-62-0).[trigger](#page-62-2)** dFor each [TDEventTrig](#page-62-0)[ger](#page-62-0), the reference to [Trigger](#page-278-1) in the role [trigger](#page-62-2) shall exist **[at the time when](#page-16-3)**

63 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1 attr The specific type of this timing event.

(activate) in the given context.

TDEventTrigger + tdEventTriggerType: TDEventTriggerTypeEnum [0..1]

TDEventVfbPort + isExternal: Boolean [0..1]

> AtpStructureElement Identifiable

*Note* This is used to describe timing events related to triggers at VFB level.

**[when the VFB Timing Description is complete](#page-16-3)**.c*()*

**[the VFB Timing Description is complete](#page-16-3)**.c*()*

Trigger

Events::TDEventVfb::Trigger

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

[Enum](#page-63-3)

[TDEventTriggerType](#page-63-3)

*[Description](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

*Attribute Type Mult. Kind Note*

*Class* **TDEventTrigger**

<span id="page-62-1"></span>tdEventTrigger Type

+trigger 0..1

TimingDescriptionEvent TDEventVfb

*Enumeration* **TDEventTriggerTypeEnum**

*Literal Description*

*Aggregated by* [TDEventTrigger.](#page-62-0)[tdEventTriggerType](#page-62-1)

<span id="page-63-0"></span>**3.5.2.2 TDEventSwcInternalBehavior**

*Class TDEventSwc* (abstract)

component [SwComponent](#page-267-1)

• [SwcTiming](#page-27-0) [3.1.2](#page-26-1)

• [EcuTiming](#page-32-1) [3.1.5](#page-31-1)

• [SystemTiming](#page-29-2) [3.1.3](#page-27-1)

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

<span id="page-63-5"></span>[Prototype](#page-267-1)

<span id="page-63-3"></span>Events::TDEventVfb::Trigger

*Note* This is used to describe the specific event type of a TDEventTrigger.

runnable entities of the receiving SW-C. **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*[TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00019,](#page-20-0) [RS\\_TIMEX\\_00020\)](#page-20-2)*

<span id="page-63-4"></span>Events::TDEventSwcInternalBehavior

*Attribute Type Mult. Kind Note*

*[TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00019,](#page-20-0) [RS\\_TIMEX\\_00020\)](#page-20-2)*

*Subclasses* [TDEventSwcInternalBehavior,](#page-64-0) [TDEventSwcInternalBehaviorReference](#page-66-3)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

triggerActivated A point in time where the referenced trigger has been successfully released and is activating

triggerReleased A point in time where the referenced trigger has been successfully released by the emitting SW-C.

**Table 3.23: TDEventTriggerTypeEnum**

<span id="page-63-2"></span>**[TPS\_TIMEX\_00044] Purpose of [TDEventSwc](#page-63-4)** dThe element [TDEventSwc](#page-63-4) is used to specify events, namely the activation, start, termination of runnable entities, as well as variable accesses, which are observable in the Software Component view.c*[\(RS\\_-](#page-19-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events at Software Component (SW-C) level.

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingDescription](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

**Table 3.24: TDEventSwc**

<span id="page-63-1"></span>**[TPS\_TIMEX\_00020] [TDEventSwcInternalBehavior](#page-64-0) specifies observable events of runnable entities** dThe element [TDEventSwcInternalBehavior](#page-64-0) is used to specify events, namely the activation, start, termination of runnable entities, as well as variable accesses, which are observable in the Software Component view.c*[\(RS\\_-](#page-19-1)*

Events related to [SwcInternalBehavior](#page-268-0) can be used during the specification of:

64 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1 iref The context for the scope of this timing event.

[InstanceRef](#page-243-0)

**InstanceRef implemented by:**[ComponentInComposition](#page-243-0)

«enumeration» TDEventSwcInternalBehaviorTypeEnum

> AbstractAccessPoint AtpStructureElement Identifiable

VariableAccess

 runnableEntityActivated runnableEntityStarted runnableEntityTerminated runnableEntityVariableAccess

AtpInstanceRef

TDEventSwcInternalBehavior + tdEventSwcInternalBehaviorType: TDEventSwcInternalBehaviorTypeEnum [0..1]

+runnable 0..1 +variableAccess 0..1

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +dataReceivePointByValue

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +dataReceivePointByArgument

<span id="page-64-0"></span>«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+dataReadAccess

+dataWriteAccess

+dataSendPoint

+writtenLocalVariable

+readLocalVariable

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

<span id="page-64-1"></span>runnable [RunnableEntity](#page-262-0) 0..1 ref The scope of this timing event.

*Note* This is used to describe timing events related to the SwcInternalBehavior of an AtomicSwComponent

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventSwc](#page-63-4)*, *[TimingDescription](#page-275-1)*, *[Timing](#page-275-0)*

5

65 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+component 0..1

TimingDescription TimingDescriptionEvent

TDEventSwc

TDEventSwcInternalBehaviorReference

*Class* **TDEventSwcInternalBehavior**

*[DescriptionEvent](#page-275-0) Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

Type.

Events::TDEventSwcInternalBehavior

*Attribute Type Mult. Kind Note*

0..1

+referencedTDEventSwc

4

**Table 3.25: TDEventSwcInternalBehavior**

<span id="page-65-4"></span>**[constr\_6882] Existence of [TDEventSwcInternalBehavior](#page-64-0).[tdEventSwcIn](#page-65-1)[ternalBehaviorType](#page-65-1)** dFor each [TDEventSwcInternalBehavior](#page-64-0), the attribute [tdEventSwcInternalBehaviorType](#page-65-1) shall exist **[at the time when the Swc](#page-16-6)**

<span id="page-65-5"></span>**[constr\_6883] Existence of [TDEventSwcInternalBehavior](#page-64-0).[runnable](#page-64-1)** dFor each [TDEventSwcInternalBehavior](#page-64-0), the reference to [RunnableEntity](#page-262-0) in the role [runnable](#page-64-1) shall exist **[at the time when the Swc Timing Description is](#page-16-6)**

A point in time where the associated RunnableEntity has been activated, which means that it has

A point in time where the associated RunnableEntity has entered the state "started" after its

A point in time where the associated RunnableEntity has terminated and entered the state

**Table 3.26: TDEventSwcInternalBehaviorTypeEnum**

<span id="page-65-2"></span>**[constr\_4510] Specifying references to [RunnableEntity](#page-262-0) and [VariableAccess](#page-278-2)** dA [RunnableEntity](#page-262-0) and [VariableAccess](#page-278-2) shall be referenced at the same time if and only if the value of [tdEventSwcInternalBehaviorType](#page-65-1) is "runnableEntity-

<span id="page-65-3"></span>**[constr\_4511] Validity of referencing [RunnableEntity](#page-262-0)** dA [RunnableEntity](#page-262-0) shall be referenced if and only if the value of [tdEventSwcInternalBehaviorType](#page-65-1) is "runnableEntityActivated", "runnableEntityStarted", "runnableEntityTerminated", or

66 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventSwcInternalBehavior.

A point in time where the associated variable is accessed.

VariableAccess". These two references are not mutual exclusive.c*()*

variableAccess [VariableAccess](#page-278-2) 0..1 ref The scope of this timing event.

0..1 attr The specific type of this timing event.

*Class* **TDEventSwcInternalBehavior**

<span id="page-65-1"></span>[TDEventSwcInternal](#page-65-0) [BehaviorTypeEnum](#page-65-0)

**[Timing Description is complete](#page-16-6)**.c*()*

*Enumeration* **TDEventSwcInternalBehaviorTypeEnum**

activation.

"suspended".

"runnableEntityVariableAccess".c*()*

<span id="page-65-0"></span>Events::TDEventSwcInternalBehavior

*Aggregated by* [TDEventSwcInternalBehavior](#page-64-0)[.tdEventSwcInternalBehaviorType](#page-65-1)

entered the state "to be started". **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=3

tdEventSwc Internal BehaviorType

**[complete](#page-16-6)**.c*()*

runnableEntity Activated

runnableEntity Started

runnableEntity Terminated

runnableEntity VariableAccess

*Literal Description*

<span id="page-66-5"></span>**[constr\_4512] Validity of referencing [VariableAccess](#page-278-2)** dA [VariableAccess](#page-278-2) shall be referenced if and only if the value of [tdEventSwcInternalBehaviorType](#page-65-1) is

<span id="page-66-2"></span>**[TPS\_TIMEX\_00045] Purpose of [TDEventSwcInternalBehaviorReference](#page-66-3)** dThe element [TDEventSwcInternalBehaviorReference](#page-66-3) is used to reference timing description events already specified in other timing views. In other words, it enables

one to re-use existing timing models.c*[\(RS\\_TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00019\)](#page-20-0)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to reference timing description events related to the Software Component (SW-C) view

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventSwc](#page-63-4)*, *[TimingDescription](#page-275-1)*, *[Timing](#page-275-0)*

<span id="page-66-4"></span>[TDEventSwc](#page-63-4) 0..1 ref The referenced timing description event.

**Table 3.27: TDEventSwcInternalBehaviorReference**

<span id="page-66-6"></span>**[constr\_6884] Existence of [TDEventSwcInternalBehaviorReference](#page-66-3).[refer](#page-66-4)[encedTDEventSwc](#page-66-4)** dFor each [TDEventSwcInternalBehaviorReference](#page-66-3), the reference to [TDEventSwc](#page-63-4) in the role [referencedTDEventSwc](#page-66-4) shall exist **[at the](#page-16-6)**

<span id="page-66-1"></span>**[TPS\_TIMEX\_00021] Purpose of [TDEventCom](#page-67-0)** dThe element [TDEventCom](#page-67-0) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the System view, in particular any event related to communica-

67 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**[time when the Swc Timing Description is complete](#page-16-6)**.c*()*

Events related to communication can be used during the specification of:

"runnableEntityVariableAccess".c*()*

*Class* **TDEventSwcInternalBehaviorReference**

*[DescriptionEvent](#page-275-0) Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

referenced TDEventSwc

<span id="page-66-0"></span>**3.5.2.3 TDEventCom**

tions.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

• [EcuTiming](#page-32-1) [3.1.5](#page-31-1)

• [SystemTiming](#page-29-2) [3.1.2](#page-26-1)

<span id="page-66-3"></span>Events::TDEventSwcInternalBehavior

*Attribute Type Mult. Kind Note*

which are specified in other timing views.

EcuInstance

TimingDescription TimingDescriptionEvent

TDEventISignal + tdEventType: TDEventISignalTypeEnum [0..1]

> «enumeration» TDEventISignalTypeEnum iSignalSentToCOM iSignalAvailableForRTE

FibexElement ISignal

*Class TDEventCom* (abstract)

layer.

+iSignal 0..1

TDEventCom

TDEventIPdu + tdEventType: TDEventIPduTypeEnum [0..1]

> «enumeration» TDEventIPduTypeEnum iPduSentToIf iPduReceivedByCOM

> > Pdu

Identifiable

<span id="page-67-0"></span>**Figure 3.29: Events regarding communication**

*Note* This is the abstract parent class to describe timing events related to communication including the physical

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingDescription](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

ecuInstance EcuInstance 0..1 ref The ECU context for a particular timing event. The link is

**Table 3.28: TDEventCom**

68 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Subclasses [TDEventCycleStart](#page-73-2)*, [TDEventFrame,](#page-70-0) [TDEventFrameEthernet,](#page-71-0) [TDEventIPdu,](#page-69-1) [TDEventISignal](#page-68-2)

IPdu

+iPdu 0..1

PhysicalChannel

Events::TDEventCom

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

*Attribute Type Mult. Kind Note*

0..1+physicalChannel +physicalChannel 0..1 +physicalChannel 0..1

TDEventFrame + tdEventType: TDEventFrameTypeEnum [0..1]

> «enumeration» TDEventFrameTypeEnum frameQueuedForTransmission frameTransmittedOnBus frameReceivedByIf

> > CommunicationCluster FlexrayCluster

optional, because the EcuInstance can not be defined for

events of type TDEventCycleStart.

+frame 0..1 +frCluster 0..1 +ttCanCluster 0..1

TDEventFrClusterCycleStart

+ecuInstance 0..1

FibexElement Frame

+managedPhysicalChannel 0..\*

AUTOSAR CP R22-11

FibexElement

TDEventCycleStart + cycleRepetition: Integer [0..1]

TDEventTTCanCycleStart

AbstractCanCluster TtcanCluster

<span id="page-68-0"></span>**[TPS\_TIMEX\_00022] [TDEventISignal](#page-68-2) specifies events related to the exchange of I-Signals** dThe element [TDEventISignal](#page-68-2) is used to specify events, namely the exchange of I-Signals, observable between the RTE and the AUTOSAR Com.c*[\(RS\\_-](#page-19-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

<span id="page-68-5"></span>iSignal [ISignal](#page-251-0) 0..1 ref The scope of this timing event.

*Note* This is used to describe timing events related to the exchange of I-Signals between COM and RTE. *Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventCom](#page-67-0)*, *[TimingDescription](#page-275-1)*, *[Timing](#page-275-0)*

**Table 3.29: TDEventISignal**

<span id="page-68-7"></span>**[constr\_6864] Existence of [TDEventISignal](#page-68-2).[tdEventType](#page-68-4)** dFor each [TDEven](#page-68-2)[tISignal](#page-68-2), the attribute [tdEventType](#page-68-4) shall exist **[at the time when the Ecu](#page-17-1)**

<span id="page-68-8"></span>**[constr\_6865] Existence of [TDEventISignal](#page-68-2).[iSignal](#page-68-5)** dFor each [TDEventISig](#page-68-2)[nal](#page-68-2), the reference to [ISignal](#page-251-0) in the role [iSignal](#page-68-5) shall exist **[at the time when](#page-17-1)**

<span id="page-68-9"></span>**[constr\_6866] Existence of [TDEventISignal](#page-68-2).[physicalChannel](#page-68-6)** dFor each [TDE](#page-68-2)[ventISignal](#page-68-2), the reference to [PhysicalChannel](#page-257-1) in the role [physicalChan](#page-68-6)[nel](#page-68-6) shall exist **[at the time when the Ecu Timing Description is com-](#page-17-1)**

A point in time, where the COM module makes the contained signal / signal group available for the

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

RTE and the corresponding Rx Indication callout is generated (if configured).

**Table 3.30: TDEventISignalTypeEnum**

<span id="page-68-1"></span>**[TPS\_TIMEX\_00023] [TDEventIPdu](#page-69-1) specifies events related to the exchange of I-PDUs** dThe element [TDEventIPdu](#page-69-1) is used to specify events, namely the exchange

69 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

iSignalSentToCOM A point in time, where a transmission request call is issued by the RTE on a named COM signal / signal group and the new value is stored to the carrier COM I-PDU buffer.

<span id="page-68-4"></span>[PhysicalChannel](#page-257-1) 0..1 ref The PhysicalChannel on which the ISignal is transmitted.

0..1 attr The specific type of this timing event.

*[TIMEX\\_00001\)](#page-19-1)*

<span id="page-68-6"></span>physical Channel

**[plete](#page-17-1)**.c*()*

*Class* **TDEventISignal**

tdEventType [TDEventISignalType](#page-68-3) [Enum](#page-68-3)

<span id="page-68-2"></span>Events::TDEventCom

**[Timing Description is complete](#page-17-1)**.c*()*

*Enumeration* **TDEventISignalTypeEnum**

*Aggregated by* [TDEventISignal.](#page-68-2)[tdEventType](#page-68-4)

*Literal Description*

iSignalAvailableFor

RTE

<span id="page-68-3"></span>Events::TDEventCom

*Note* This is used to describe the specific event type of a TDEventISignal.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**[the Ecu Timing Description is complete](#page-17-1)**.c*()*

*Attribute Type Mult. Kind Note*

*[DescriptionEvent](#page-275-0) Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

of I-PDUs, observable between the bus specific BSW modules (CANbus, FlexRay, LIN)

*Note* This is used to describe timing events related to the exchange of I-PDUs between the bus specific (Flex

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventCom](#page-67-0)*, *[TimingDescription](#page-275-1)*, *[Timing](#page-275-0)*

**Table 3.31: TDEventIPdu**

<span id="page-69-6"></span>**[constr\_6867] Existence of [TDEventIPdu](#page-69-1).[tdEventType](#page-69-3)** dFor each [TDEventIPdu](#page-69-1), the attribute [tdEventType](#page-69-3) shall exist **[at the time when the Ecu Timing De-](#page-17-1)**

<span id="page-69-7"></span>**[constr\_6868] Existence of [TDEventIPdu](#page-69-1).[iPdu](#page-69-4)** dFor each [TDEventIPdu](#page-69-1), the reference to [IPdu](#page-250-0) in the role [iPdu](#page-69-4) shall exist **[at the time when the Ecu Timing](#page-17-1)**

<span id="page-69-8"></span>**[constr\_6869] Existence of [TDEventIPdu](#page-69-1).[physicalChannel](#page-69-5)** dFor each [TDEven](#page-69-1)[tIPdu](#page-69-1), the reference to [PhysicalChannel](#page-257-1) in the role [physicalChannel](#page-69-5) shall exist

> A point in time where the received frame is processed by the corresponding (FlexRay / CAN / LIN) Interface BSW module, routed through the PDUR and the contained PDUs are pushed to the COM

**[at the time when the Ecu Timing Description is complete](#page-17-1)**.c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

iPduSentToIf A point in time where the carrier COM I-PDU is routed through the PDUR and is pushed to the bus

**Table 3.32: TDEventIPduTypeEnum**

<span id="page-69-0"></span>**[TPS\_TIMEX\_00024] [TDEventFrame](#page-70-0) specifies events related to the exchange of network frames** dThe element [TDEventFrame](#page-70-0) is used to specify events, namely the exchange of Frames, observable between the communication controller and the bus specific BSW modules (CANbus, FlexRay, LIN) and observable at the physical layer.c

70 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-69-3"></span>[PhysicalChannel](#page-257-1) 0..1 ref The PhysicalChannel on which the IPdu is transmitted.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

Ray / CAN / LIN) Interface BSW module and COM.

<span id="page-69-4"></span>iPdu [IPdu](#page-250-0) 0..1 ref The scope of this timing event.

tdEventType [TDEventIPduTypeEnum](#page-69-2) 0..1 attr The specific type of this timing event.

and the AUTOSAR Com.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

<span id="page-69-1"></span>Events::TDEventCom

*[DescriptionEvent](#page-275-0) Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

**[scription is complete](#page-17-1)**.c*()*

**[Description is complete](#page-17-1)**.c*()*

*Enumeration* **TDEventIPduTypeEnum**

*Aggregated by* [TDEventIPdu.](#page-69-1)[tdEventType](#page-69-3)

module.

*Literal Description*

iPduReceivedBy

*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

COM

<span id="page-69-2"></span>Events::TDEventCom

*Note* This is used to describe the specific event type of a TDEventIPdu.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

specific (FlexRay / CAN / LIN) Interface BSW module.

*Attribute Type Mult. Kind Note*

*Class* **TDEventIPdu**

<span id="page-69-5"></span>physical Channel

*Class* **TDEventFrame**

tdEventType [TDEventFrameType](#page-70-1) [Enum](#page-70-1)

<span id="page-70-4"></span>physical Channel

**[plete](#page-17-1)**.c*()*

frameQueuedFor Transmission

frameTransmitted

OnBus

<span id="page-70-0"></span>Events::TDEventCom

*[DescriptionEvent](#page-275-0) Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

**[ing Description is complete](#page-17-1)**.c*()*

*Enumeration* **TDEventFrameTypeEnum**

*Aggregated by* [TDEventFrame.](#page-70-0)[tdEventType](#page-70-2)

*Literal Description*

**[Timing Description is complete](#page-17-1)**.c*()*

<span id="page-70-1"></span>Events::TDEventCom

*Note* This is used to describe the specific event type of a TDEventFrame.

the related Communication Driver. **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

<span id="page-70-3"></span>frame [Frame](#page-249-0) 0..1 ref The scope of this timing event.

*Note* This is used to describe timing events related to the exchange of frames between the communication controller and the bus specific (FlexRay / CAN / LIN) Interface BSW module. *Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventCom](#page-67-0)*, *[TimingDescription](#page-275-1)*, *[Timing](#page-275-0)*

**Table 3.33: TDEventFrame**

<span id="page-70-5"></span>**[constr\_6870] Existence of [TDEventFrame](#page-70-0).[tdEventType](#page-70-2)** dFor each [TDEvent-](#page-70-0)[Frame](#page-70-0), the attribute [tdEventType](#page-70-2) shall exist **[at the time when the Ecu Tim-](#page-17-1)**

<span id="page-70-6"></span>**[constr\_6871] Existence of [TDEventFrame](#page-70-0).[frame](#page-70-3)** dFor each [TDEventFrame](#page-70-0), the reference to [Frame](#page-249-0) in the role [frame](#page-70-3) shall exist **[at the time when the Ecu](#page-17-1)**

<span id="page-70-7"></span>**[constr\_6872] Existence of [TDEventFrame](#page-70-0).[physicalChannel](#page-70-4)** dFor each [TDE](#page-70-0)[ventFrame](#page-70-0), the reference to [PhysicalChannel](#page-257-1) in the role [physicalChan](#page-70-4)[nel](#page-70-4) shall exist **[at the time when the Ecu Timing Description is com-](#page-17-1)**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

frameReceivedByIf A point in time where the frame is pushed from the subscriber's communication controller to the

**Table 3.34: TDEventFrameTypeEnum**

71 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

corresponding (FlexRay / CAN / LIN) Interface BSW module.

communication controller receives the frame from the bus.

<span id="page-70-2"></span>[PhysicalChannel](#page-257-1) 0..1 ref The PhysicalChannel on which the Frame is transmitted.

0..1 attr The specific type of this timing event.

A point in time where the frame containing the named signal / I-PDU is queued for transmission within

A point in time where the transmission of the frame completes successfully, and the subscriber's

PduTriggering

StaticSocketConnection + tcpConnectTimeout: TimeValue [0..1] + tcpRole: TcpRoleEnum [0..1]

TDHeaderIdRange + maxHeaderId: Integer [0..1] + minHeaderId: Integer [0..1]

Physical Data Units (PDU) are transmitted or received

identifiers that if contained in the Ethernet frame let the

+tdHeaderIdFilter

**Figure 3.30: Events regarding Ethernet communication**

<span id="page-71-1"></span>**[TPS\_TIMEX\_00052] [TDEventFrameEthernet](#page-71-0) specifies events related to the exchange of Ethernet frames** dThe element [TDEventFrameEthernet](#page-71-0) is used to specify events, namely the exchange of Ethernet frames, observable between the Ethernet communication controller and the Ethernet specific BSW modules, as well as observ-

*Note* This is used to describe timing description events related to the exchange of Ethernet frames between an Ethernet communication controller and the BSW Ethernet interface and driver module. *Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventCom](#page-67-0)*, *[TimingDescription](#page-275-1)*, *[Timing](#page-275-0)*

tdHeaderIdFilter [TDHeaderIdRange](#page-72-1) \* aggr Specifies the header identifier or a range of header

**Table 3.35: TDEventFrameEthernet**

72 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-71-2"></span>StaticSocketConnection 0..1 ref Specifies the SocketConnection by the means of which

<span id="page-71-3"></span>PduTriggering \* ref Specifies the PDU that if contained in the Ethernet frame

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

TDEventCom

TDEventFrameEthernet + tdEventType: TDEventFrameEthernetTypeEnum [0..1]

able at the physical layer.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

<span id="page-71-0"></span>Events::TDEventCom

*[DescriptionEvent](#page-275-0) Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

*Attribute Type Mult. Kind Note*

*Class* **TDEventFrameEthernet**

tdEventType [TDEventFrameEthernet](#page-72-0) [TypeEnum](#page-72-0)

staticSocket Connection

tdPduTriggering

Filter

«enumeration» TDEventFrameEthernetTypeEnum

frameEthernetQueuedForTransmission

 frameEthernetSentOnBus frameEthernetReceivedOnBus frameEthernetReceivedByIf

AUTOSAR CP R22-11

Identifiable

Identifiable

<span id="page-72-4"></span>**[constr\_6873] Existence of [TDEventFrameEthernet](#page-71-0).[tdEventType](#page-71-2)** dFor each [TDEventFrameEthernet](#page-71-0), the attribute [tdEventType](#page-71-2) shall exist **[at the time](#page-17-1)**

A point in time where the Ethernet frame containing the specified PDUs is queued for transmission

A point in time where the frame is pushed from the corresponding Ethernet communication controller

A point in time where the receipt of the Ethernet frame/packet completes successfully on the recipient's Ethernet communication controller. In other words, the Ethernet frame/packet has entered the recipient's Ethernet communication controller which means the last bit of the Ethernet frame/

A point in time where the transmission of the Ethernet frame/packet completes successfully on the physical Ethernet communication network. In other words, the Ethernet frame/packet has left the sender's Ethernet communication controller, which means that the last bit of the Ethernet frame/

identifier; and the maximum header identifier shall be greater than or equal the minimum header identifier.

identifiers.

identifiers.

words the upper bound of a range of PDU header

words the lower bound of a range of PDU header

<span id="page-72-1"></span>**Table 3.36: TDEventFrameEthernetTypeEnum**

*Note* Specifies a range of PDU header identifiers. This range is specified by a minimum and maximum header

<span id="page-72-2"></span>maxHeaderId Integer 0..1 attr Specifies the maximum PDU header identifier, in other

<span id="page-72-3"></span>minHeaderId Integer 0..1 attr Specifies the minimum PDU header identifier, in other

**Table 3.37: TDHeaderIdRange**

<span id="page-72-5"></span>**[constr\_6874] Existence of [TDHeaderIdRange](#page-72-1).[maxHeaderId](#page-72-2)** dFor each [TDHead](#page-72-1)[erIdRange](#page-72-1), the attribute [maxHeaderId](#page-72-2) shall exist **[at the time when the Ecu](#page-17-1)**

<span id="page-72-6"></span>**[constr\_6875] Existence of [TDHeaderIdRange](#page-72-1).[minHeaderId](#page-72-3)** dFor each [TDHead](#page-72-1)[erIdRange](#page-72-1), the attribute [minHeaderId](#page-72-3) shall exist **[at the time when the Ecu](#page-17-1)**

73 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventFrameEthernet.

within the corresponding Ethernet Communication Driver.

**[when the Ecu Timing Description is complete](#page-17-1)**.c*()*

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=3

packet has been received.

packet has been sent.

Events::TDEventCom

*Aggregated by* [TDEventFrameEthernet.](#page-71-0)[tdHeaderIdFilter](#page-71-3)

**[Timing Description is complete](#page-17-1)**.c*()*

**[Timing Description is complete](#page-17-1)**.c*()*

*Attribute Type Mult. Kind Note*

to the BSW Ethernet communication interface.

*Enumeration* **TDEventFrameEthernetTypeEnum**

*Aggregated by* [TDEventFrameEthernet.](#page-71-0)[tdEventType](#page-71-2)

*Literal Description*

*Class* **TDHeaderIdRange**

*Base ARObject*

frameEthernet QueuedFor Transmission

frameEthernet ReceivedByIf

frameEthernet ReceivedOnBus

frameEthernetSent

OnBus

<span id="page-72-0"></span>Events::TDEventCom

*Class TDEventCycleStart* (abstract)

<span id="page-73-2"></span>Events::TDEventCom

*[DescriptionEvent](#page-275-0)*

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

*Class* **TDEventFrClusterCycleStart**

<span id="page-73-3"></span>Events::TDEventCom

*[Description](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

*Attribute Type Mult. Kind Note*

a FlexRay cluster.

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

communication cycle starts.

*Subclasses* [TDEventFrClusterCycleStart,](#page-73-3) [TDEventTTCanCycleStart](#page-74-2)

**[when the Ecu Timing Description is complete](#page-17-1)**.c*()*

observable at the physical layer of the FlexRay bus.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

<span id="page-73-5"></span>frCluster FlexrayCluster 0..1 ref The scope of this timing event.

**[time when the Ecu Timing Description is complete](#page-17-1)**.c*()*

servable at the physical layer of the TTCAN bus.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events related to a point in time where a

Via the attribute "cycleRepetition", a filtered view to the cycle start can be defined. *Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventCom](#page-67-0)*, *[TimingDescription](#page-275-1)*, *[Timing](#page-275-0)*

<span id="page-73-4"></span>cycleRepetition Integer 0..1 attr The start of every <cycleRepetition> cycle is targeted by

**Table 3.38: TDEventCycleStart**

<span id="page-73-6"></span>**[constr\_6876] Existence of [TDEventCycleStart](#page-73-2).[cycleRepetition](#page-73-4)** dFor each [TDEventCycleStart](#page-73-2), the attribute [cycleRepetition](#page-73-4) shall exist **[at the time](#page-17-1)**

<span id="page-73-0"></span>**[TPS\_TIMEX\_00025] [TDEventFrClusterCycleStart](#page-73-3) specifies the event related to the start of a FlexRay communication cycle** dThe element [TDEventFrCluster-](#page-73-3)[CycleStart](#page-73-3) is used to specify events, namely the start of a communication cycle,

*Note* This is used to describe the timing event related to a point in time where a communication cycle starts on

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventCom](#page-67-0)*, *[TDEventCycleStart](#page-73-2)*, *[Timing](#page-275-1)*

**Table 3.39: TDEventFrClusterCycleStart**

<span id="page-73-7"></span>**[constr\_6877] Existence of [TDEventFrClusterCycleStart](#page-73-3).[frCluster](#page-73-5)** dFor each [TDEventFrClusterCycleStart](#page-73-3), the attribute [frCluster](#page-73-5) shall exist **[at the](#page-17-1)**

<span id="page-73-1"></span>**[TPS\_TIMEX\_00026] [TDEventTTCanCycleStart](#page-74-2) specifies the event related to the start of a TTCAN communication cycle** dThe element [TDEventTTCanCy](#page-74-2)[cleStart](#page-74-2) is used to specify events, namely the start of a communication cycle, ob-

74 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

this event.

«enumeration» TDEventBswInternalBehaviorTypeEnum

 bswModuleEntityActivated bswModuleEntityStarted bswModuleEntityTerminated

*Class* **TDEventTTCanCycleStart**

<span id="page-74-2"></span>Events::TDEventCom

*[Description](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

*Attribute Type Mult. Kind Note*

a TTCAN cluster.

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

• [BswModuleTiming](#page-30-2) [3.1.4.1](#page-29-1)

• [EcuTiming](#page-32-1) [3.1.5](#page-31-1)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

<span id="page-74-3"></span>ttCanCluster TtcanCluster 0..1 ref The scope of this timing event.

**[when the Ecu Timing Description is complete](#page-17-1)**.c*()*

Events related to the BSW can be used during the specification of:

TimingDescriptionEvent

TDEventBswInternalBehavior + tdEventBswInternalBehaviorType: TDEventBswInternalBehaviorTypeEnum [0..1]

+bswModuleEntity 0..1

ExecutableEntity BswModuleEntity

<span id="page-74-0"></span>**3.5.2.4 TDEventBswInternalBehavior/TDEventBsw**

*Note* This is used to describe the timing event related to a point in time where a communication cycle starts on

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventCom](#page-67-0)*, *[TDEventCycleStart](#page-73-2)*, *[Timing](#page-275-1)*

**Table 3.40: TDEventTTCanCycleStart**

<span id="page-74-4"></span>**[constr\_6878] Existence of [TDEventTTCanCycleStart](#page-74-2).[ttCanCluster](#page-74-3)** dFor each [TDEventTTCanCycleStart](#page-74-2), the attribute [ttCanCluster](#page-74-3) shall exist **[at the time](#page-17-1)**

<span id="page-74-1"></span>**[TPS\_TIMEX\_00028] [TDEventBswInternalBehavior](#page-75-1) specifies observable events of BSW module entities** dThe element [TDEventBswInternalBehavior](#page-75-1) is used to specify events, namely the activation, start and termination of BSW module entities, which are observable in the Basic Software Module view.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

TimingDescription

**Figure 3.31: Events related to the internal structure of a BSW module**

75 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **TDEventBswInternalBehavior**

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

<span id="page-75-3"></span>[TDEventBswInternal](#page-75-2) [BehaviorTypeEnum](#page-75-2)

**[Timing Description is complete](#page-16-5)**.c*()*

module instance would bring the same BSW module entities.

<span id="page-75-2"></span>Events::TDEventBswInternalBehavior

*Aggregated by* [TDEventBswInternalBehavior.](#page-75-1)[tdEventBswInternalBehaviorType](#page-75-3)

entered the state "to be started". **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

*Enumeration* **TDEventBswInternalBehaviorTypeEnum**

activation.

"suspended"

**[Description is complete](#page-16-5)**.c*()*

*Literal Description*

bswModuleEntity Activated

bswModuleEntity Started

bswModuleEntity Terminated

<span id="page-75-4"></span>bswModule Entity

tdEventBsw Internal BehaviorType <span id="page-75-1"></span>Events::TDEventBswInternalBehavior

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to the BswInternalBehavior of a BSW module.

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingDescription](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

**Table 3.41: TDEventBswInternalBehavior**

<span id="page-75-5"></span>**[constr\_6858] Existence of [TDEventBswInternalBehavior](#page-75-1).[tdEventBswIn](#page-75-3)[ternalBehaviorType](#page-75-3)** dFor each [TDEventBswInternalBehavior](#page-75-1), the attribute [tdEventBswInternalBehaviorType](#page-75-3) shall exist **[at the time when the Bsw](#page-16-5)**

<span id="page-75-6"></span>**[constr\_6859] Existence of [TDEventBswInternalBehavior](#page-75-1).[bswModuleEntity](#page-75-4)** dFor each [TDEventBswInternalBehavior](#page-75-1), the reference to [BswModuleEntity](#page-239-0) in the role [bswModuleEntity](#page-75-4) shall exist **[at the time when the Bsw Timing](#page-16-5)**

Please note: For every [TDEventBswInternalBehavior](#page-75-1) its scope is defined by the *bswModuleEntity* reference. It points to the BSW module entity for which the event can be observed. This scope definition assumes that every BSW module exists only once on each ECU. Otherwise the scope would not be precise enough because every

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

A point in time where the associated BswModuleEntity has been activated, which means that it has

A point in time where the associated BswModuleEntity has entered the state "started" after its

A point in time where the associated BswModuleEntity has terminated and entered the state

**Table 3.42: TDEventBswInternalBehaviorTypeEnum**

<span id="page-75-0"></span>**[TPS\_TIMEX\_00029] Purpose of [TDEventBsw](#page-273-0)** dThe element [TDEventBsw](#page-273-0) is used to specify events which are observable in the Basic Software Module view, which

76 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* This is used to describe the specific event type of a TDEventBswInternalBehavior.

0..1 attr The specific type of this timing event.

[BswModuleEntity](#page-239-0) 0..1 ref The scope of this timing event.

«enumeration» TDEventBswModeDeclarationTypeEnum

> AtpStructureElement Identifiable

ModeDeclaration + value: PositiveInteger [0..1]

+entryModeDeclaration 0..1 +exitModeDeclaration 0..1

means that the occurrences of such events are observable between the Basic Soft-

TimingDescription

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription + moduleId: PositiveInteger [0..1]

«atpVariation,atpSplitable»

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1]

**Figure 3.32: Events dealing with inter BSW module relations and mode communications**

<span id="page-76-0"></span>**[TPS\_TIMEX\_00030] [TDEventBswModule](#page-76-1) specifies observable events when basic software entries are called** dThe element [TDEventBswModule](#page-76-1) is used to specify events, namely the calling of and return from called basic software module entries, observable when such entries are called within the Basic Software.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventBsw](#page-273-0)*, *[TimingDescription](#page-275-1)*, *[Timing](#page-275-0)*

[BswModuleEntry](#page-241-0) 0..1 ref The scope of this timing event.

**Table 3.43: TDEventBswModule**

<span id="page-76-4"></span>**[constr\_6860] Existence of [TDEventBswModule](#page-76-1).[tdEventBswModuleType](#page-76-2)** dFor each [TDEventBswModule](#page-76-1), the attribute [tdEventBswModuleType](#page-76-2) shall exist **[at](#page-16-5)**

<span id="page-76-5"></span>**[constr\_6861] Existence of [TDEventBswModule](#page-76-1).[bswModuleEntry](#page-76-3)** dFor each [TDEventBswModule](#page-76-1), the reference to [BswModuleEntry](#page-241-0) in the role [bswModuleEn-](#page-76-3)

77 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* This is used to describe timing events related to the interaction between BSW modules.

**[the time when the Bsw Timing Description is complete](#page-16-5)**.c*()*

+requiredModeGroup 0..\*

AtpPrototype

0..1 attr The specific type of this timing event.

0..1+modeDeclaration

TDEventBswModeDeclaration + tdEventBswModeDeclarationType: TDEventBswModeDeclarationTypeEnum [0..1]

Attributes + modeDeclarationRequested + modeDeclarationSwitchInitiated + modeDeclarationSwitchCompleted

TDEventBsw

+bswModuleDescription 1

«atpVariation,atpSplitable»

+providedModeGroup 0..\*

TimingDescriptionEvent

ware Modules.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

«enumeration» TDEventBswModuleTypeEnum bswMEntryCalled bswMEntryCallReturned

> ARElement AtpBlueprint AtpBlueprintable BswModuleEntry

+bswModuleEntry 0..1

*Class* **TDEventBswModule**

<span id="page-76-1"></span>Events::TDEventBsw

*[DescriptionEvent](#page-275-0) Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

> <span id="page-76-2"></span>[TDEventBswModule](#page-77-1) [TypeEnum](#page-77-1)

*Attribute Type Mult. Kind Note*

**on BSW level**

<span id="page-76-3"></span>bswModule Entry

tdEventBsw ModuleType

TDEventBswModule + tdEventBswModuleType: TDEventBswModuleTypeEnum [0..1]

> +expectedEntry 0..\*

«atpVariation,atpSplitable» +implementedEntry 0..\*

«atpVariation,atpSplitable»

[try](#page-76-3) shall exist **[at the time when the Bsw Timing Description is com-](#page-16-5)**

A point in time where the call of the associated BswModuleEntry has returned.

**Table 3.44: TDEventBswModuleTypeEnum**

<span id="page-77-0"></span>**[TPS\_TIMEX\_00031] [TDEventBswModeDeclaration](#page-77-2) specifies observable events in case of BSW mode communication** dThe element [TDEventBswMod](#page-77-2)[eDeclaration](#page-77-2) is used to specify events that are observable when mode changes

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventBswModule.

bswMEntryCalled A point in time where the associated BswModuleEntry has been called.

are initiated and propagated in the Basic Software.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventBsw](#page-273-0)*, *[TimingDescription](#page-275-1)*, *[Timing](#page-275-0)*

[ModeDeclaration](#page-256-1) 0..1 ref Optional parameter which refines the scope of the

[ModeDeclaration](#page-256-1) 0..1 ref Optional parameter which refines the scope of the

**Table 3.45: TDEventBswModeDeclaration**

<span id="page-77-5"></span>**[constr\_6862] Existence of [TDEventBswModeDeclaration](#page-77-2).[tdEventBswMod](#page-77-3)[eDeclarationType](#page-77-3)** dFor each [TDEventBswModeDeclaration](#page-77-2), the attribute [tdE](#page-77-3)[ventBswModeDeclarationType](#page-77-3) shall exist **[at the time when the Bsw Tim-](#page-16-5)**

<span id="page-77-6"></span>**[constr\_6863] Existence of [TDEventBswModeDeclaration](#page-77-2).[modeDeclaration](#page-77-4)** [d](#page-256-0)For each [TDEventBswModeDeclaration](#page-77-2), the reference to [ModeDeclara-](#page-256-0)

78 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1 ref The scope of this timing event.

0..1 attr The specific type of this timing event.

TDEventBswModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the referenced ModeDeclaration.

TDEventBswModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the referenced ModeDeclaration.

*Note* This is used to describe timing events related to the mode communication on BSW level.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**[plete](#page-16-5)**.c*()*

bswMEntryCall Returned

entryMode Declaration

exitMode Declaration

mode Declaration

tdEventBsw Mode

DeclarationType

*Enumeration* **TDEventBswModuleTypeEnum**

*Class* **TDEventBswModeDeclaration**

<span id="page-77-2"></span>Events::TDEventBsw

*[DescriptionEvent](#page-275-0) Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

*Attribute Type Mult. Kind Note*

[ModeDeclarationGroup](#page-256-0)

<span id="page-77-3"></span>[TDEventBswMode](#page-78-2) [DeclarationTypeEnum](#page-78-2)

**[ing Description is complete](#page-16-5)**.c*()*

<span id="page-77-4"></span>[Prototype](#page-256-0)

*Literal Description*

<span id="page-77-1"></span>Events::TDEventBsw

*Aggregated by* [TDEventBswModule.](#page-76-1)[tdEventBswModuleType](#page-76-2)

[tionGroupPrototype](#page-256-0) in the role [modeDeclaration](#page-77-4) shall exist **[at the time](#page-16-5)**

A point in time where the associated ModeDeclarationGroupPrototype has been requested.

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

**Table 3.46: TDEventBswModeDeclarationTypeEnum**

<span id="page-78-1"></span>**[TPS\_TIMEX\_00027] Purpose of [TDEventComplex](#page-79-1)** dThe element [TDEventCom](#page-79-1)[plex](#page-79-1) is used to specify relationships between occurrences of events.c*[\(RS\\_TIMEX\\_-](#page-19-1)*

79 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been initiated

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventBswModeDeclaration.

**[when the Bsw Timing Description is complete](#page-16-5)**.c*()*

*Aggregated by* [TDEventBswModeDeclaration](#page-77-2)[.tdEventBswModeDeclarationType](#page-77-3)

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

Complex timing events can be used during the specification of:

*Enumeration* **TDEventBswModeDeclarationTypeEnum**

<span id="page-78-2"></span>Events::TDEventBsw

completed.

by the BswM.

*Literal Description*

<span id="page-78-0"></span>**3.5.2.5 TDEventComplex**

• [VfbTiming](#page-26-0) [3.1.1](#page-24-0)

• [SwcTiming](#page-27-0) [3.1.2](#page-26-1)

• [EcuTiming](#page-32-1) [3.1.5](#page-31-1)

• [SystemTiming](#page-29-2) [3.1.3](#page-27-1)

• [BswModuleTiming](#page-30-2) [3.1.4.1](#page-29-1)

modeDeclaration Requested

modeDeclaration SwitchCompleted

modeDeclaration SwitchInitiated

*[00001\)](#page-19-1)*

TDEventOccurrenceExpression

«atpMixedString» TDEventOccurrenceExpressionFormula

+formula 0..1

TimingDescription TimingDescriptionEvent

+event 0..1

{subsets atpReference}

+occurrenceExpression

0..1

<span id="page-79-1"></span>**Figure 3.33: Complex timing event**

The context of a complex timing event either is described informally, e.g. using the documentation block,

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

or is described formally by the associated TDEventOccurrenceExpression.

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingDescription](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

**Table 3.47: TDEventComplex**

A complex timing event is a special observable event. In comparison to the "atomic" events described above a complex event does not contain information about the context it references, like [VariableDataPrototype](#page-279-0) in [TDEventVariableDataPro](#page-57-1)[totype](#page-57-1). Instead, a complex event uses the occurrence expression to specify the context with regard to occurrences of [TimingDescriptionEvent](#page-275-0)s as describe in

80 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TDEventComplex

*Class* **TDEventComplex**

the following section.

<span id="page-79-0"></span>**3.5.2.6 TDEventSLLET**

• [VfbTiming](#page-26-0) [3.1.1](#page-24-0)

• [SwcTiming](#page-27-0) [3.1.2](#page-26-1)

• [EcuTiming](#page-32-1) [3.1.5](#page-31-1)

• [SystemTiming](#page-29-2) [3.1.3](#page-27-1)

Events::TDEventComplex *Note* This is used to describe complex timing events.

*Attribute Type Mult. Kind Note* – – – – –

SL-LET timing events can be used during the specification of:

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

AUTOSAR CP R22-11

FormulaExpression

<span id="page-80-1"></span>**[TPS\_TIMEX\_00120]**{DRAFT} **Purpose of [TDEventSLLET](#page-273-1)** dThe meta-class [TDE](#page-273-1)[ventSLLET](#page-273-1) provides an abstract class for modelling types of SL-LET timing events.c

One sub-class of [TDEventSLLET](#page-273-1) shall be used to specify timing events on SWC ports

<span id="page-80-2"></span>**[TPS\_TIMEX\_00124]**{DRAFT} **Purpose of [TDEventSLLETPort](#page-80-0)** dThe meta-class [TDEventSLLETPort](#page-80-0) describes a SL-LET event originating from a referenced [Port-](#page-258-0)

TDEventSLLETPort AtpBlueprintable

<span id="page-80-0"></span>**Figure 3.34: SL-LET events**

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TDEventSLLET](#page-273-1)*, *[TimingDescription](#page-275-1)*, *[Timing](#page-275-0)*

**Table 3.48: TDEventSLLETPort**

81 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

port [PortPrototype](#page-258-0) 0..1 ref The originating port of the timing event

+port 0..1

AtpPrototype PortPrototype

TimingDescription TimingDescriptionEvent

TDEventSLLET

*()*

within the context of [SL-LET](#page-152-5).

*Class* **TDEventSLLETPort**

Events::TDEventSLLET

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*[DescriptionEvent](#page-275-0) Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

*Note* Used to describe SL-LET timing events on the level of a SWC port.

[Prototype](#page-258-0).c*()*

<span id="page-81-0"></span>**3.5.2.7 Occurrence Expression Language for Timing Events**

means to overcome the limitations of atomic events.

<span id="page-81-2"></span>**3.5.2.7.1 Specifying an Occurrence Expression**

0..1

+occurrenceExpression

timing event for the following cases:

timing event.

TimingDescription TimingDescriptionEvent

> {subsets atpReference}

+event 0..1

data or operation arguments.

The [TimingDescriptionEvent](#page-275-0)s mentioned in the previous sections allow to specify observable events with a well-defined context. However, sometimes the context information of the events is not sufficient, because additional conditions, like a value filter or additional stimuli, influence the occurrence. Thus, the occurrence expression provides

The occurrence expression provides the ability to refine the context specification of a

**Content Filter** filters occurrences of an atomic event based on the *value* of exchanged

**Complex Event** combines any number of atomic and complex event to specify a new

+argument 0..\*

+variable 0..\*

> +mode 0..\*

+formula 0..1

<span id="page-81-1"></span>**Figure 3.35: The occurrence expression**

As shown in Figure [3.35,](#page-81-1) each [TimingDescriptionEvent](#page-275-0) aggregates a [TDE](#page-84-0)[ventOccurrenceExpression](#page-84-0) as optional parameter. A [TDEventOccurrenceEx](#page-84-0)[pression](#page-84-0) is a container for all information required to formulate the expression. The expression itself is defined via [TDEventOccurrenceExpressionFormula](#page-85-1) which is derived from [FormulaExpression](#page-248-0) (see Generic Structure Template [\[7\]](#page-12-6)). The [TDE](#page-85-1)[ventOccurrenceExpressionFormula](#page-85-1) uses the capabilities of the [FormulaEx-](#page-248-0)

• The function *TIMEX\_value*, which requires as operand either a reference to an [AutosarVariableInstance](#page-85-0) or a reference to an [AutosarOperationArgu-](#page-86-0)

82 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[pression](#page-248-0) and adds the following functions to the expression language:

TDEventOccurrenceExpression

AUTOSAR CP R22-11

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

[mentInstance](#page-86-0) whose value shall be evaluated. The return type of this function

• The function *TIMEX\_occurs*, which requires as operand a reference to the [Tim](#page-275-0)[ingDescriptionEvent](#page-275-0) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-231-1). It returns TRUE if the referenced timing event occurs

• The function *TIMEX\_hasOccurred*, which requires as operand a reference to the [TimingDescriptionEvent](#page-275-0) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-231-1). It returns TRUE if the referenced timing event has occurred *at least once* before or at the same point in time the expression is

• The function *TIMEX\_timeSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-275-0) whose occurrence shall be evaluated. The return type of this function is [Float](#page-248-1) and the unit is seconds. It returns the time difference between the point in time of the last occurrence of the refer-

• The function *TIMEX\_angleSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-275-0) whose occurrence shall be evaluated. The return type of this function is [Float](#page-248-1) and the unit is degree. It returns the angle of the crank shaft between the point in time of the last occurrence of

• The function *TIMEX\_modeActive* queries the [TimingModeInstance](#page-42-0) specified as argument. The return type of this function is [Boolean](#page-231-1). It returns TRUE if the specified mode declaration is *active* at the point in time the expression is

The starting point of the time interval considered by the TIMEX functions is the point in

All operands required by the functions are references to model elements. Thus, [TDEventOccurrenceExpressionFormula](#page-85-1) requires references to the respective elements of type [TimingDescriptionEvent](#page-275-0), [AutosarVariableInstance](#page-85-0), [Au](#page-86-0)[tosarOperationArgumentInstance](#page-86-0), and [TimingModeInstance](#page-42-0). Due to the atpMixedString nature of the [TDEventOccurrenceExpressionFormula](#page-85-1) several

<span id="page-82-1"></span>**[constr\_4500] Restricted usage of functions** dThe functions *TIMEX\_occurs*, *TIMEX\_hasOccurred*, *TIMEX\_timeSinceLastOccurrence*, *TIMEX\_angleSinceLastOccurrence*, and *TIMEX\_modeActive* can only be used for occurrence expressions, which are applied to events of type [TDEventComplex](#page-79-1).c*()*

<span id="page-82-0"></span>**[constr\_4501] Application rule for the occurrence expression in [TDEventCom](#page-79-1)[plex](#page-79-1)** dThe occurrence expression shall be specified such that it describes an *event* rather than a state. As a consequence the occurrence expression shall ensure that a

83 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

the referenced event and the point in time the expression is evaluated.

enced event and the point in time the expression is evaluated.

is [Numerical](#page-257-2) (see constraint [\[constr\\_4551\]](#page-83-0)).

at the point in time the expression is evaluated.

evaluated, otherwise it returns FALSE.

time the measurement of the event occurrences has been started.

references can be used within the occurrence expression.

evaluated.

complex timing event *could* only occur at the occurrence time of one of the referenced

<span id="page-83-2"></span>**[constr\_4502] Use references only as function operands** dThe references to model elements (e.g. the *timing event* reference targeting [TimingDescriptionEvent](#page-275-0)) do have specific semantics. The usage of these references within the expression is *only*

<span id="page-83-0"></span>**[constr\_4551] Use only Numericals in [TDEventOccurrenceExpression](#page-84-0)** dThe target data prototype of the instance references of [variable](#page-84-2) and [argument](#page-84-3) shall be

The example given below shows how to combine the functions introduced above in order to specify an occurrence expression for a complex event called *ECX*. This complex event expresses that the two data elements *DE1* and *DE2* are becoming available at the required port *RequiredPort* of *Swc1* within an interval of maximum 0.5 ms *and* that

the value of the data element *DE3* is larger than three (3) at this point in time.

interface of each of those ports consists of one of the data elements.

Figure [3.36](#page-83-1) sketches the AUTOSAR software component model of this example.

A software component named *Swc1* has a required port, called *RequiredPort*, and a provided port, called *ProvidedPort*. Both ports are sender-receiver ports. The senderreceiver port interface of the required port is called *SenderReceiverInterface1*, and consists of three data elements: The first data element is called *DE1*, the second data element is called *DE2*, and the third data element is called *DE3*. Note, that alternatively it would be also possible to define three required sender-receiver ports and the port

<span id="page-83-1"></span>**Figure 3.36: The SWC used by the Occurrence Expression Example**

The corresponding timing model for the given example is shown in listing [A.16.](#page-205-3) Since the timing is described for a software component in the Virtual Functional Bus view, the [VfbTiming](#page-26-0) is used for specifying the corresponding timing model, namely the Virtual Functional Bus Timing View. And this timing model shall only contain timing description

84 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

events related to the Virtual Functional Bus as described in section [3.5.2.1.](#page-54-0)

The complex event *ECX* occurs when the following conditions are fulfilled:

[TimingDescriptionEvent](#page-275-0)s.c*()*

[Numerical](#page-257-2).c*()*

allowed as operand of the functions mentioned above.c*()*

**Condition1** Either atomic timing event *E1* or *E2* shall occur. In this example, *E1* and

**Condition2** The value of the [VariableDataPrototype](#page-279-0) called *DE3* shall be greater

**Condition3** The [VariableDataPrototype](#page-279-0)s called *DE1* and *DE2* shall become

The complex event *ECX* would be described by the following occurrence expression in

Due to the first condition the complex event *ECX* can only occur when one of the atomic timing events *E1* or *E2* occurs at the point in time of evaluation. Thus, this expression satisfies the semantics constraint defined in [\[constr\\_4501\]](#page-82-0). Figure [3.39](#page-89-0)

The corresponding AUTOSAR ARXML file fragment for the complex event *ECX* has

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to specify a filter on the occurrences of TimingDescriptionEvents by means of a TDEvent

<span id="page-84-1"></span>mode [TimingModeInstance](#page-42-0) \* aggr An occurrence expression can reference an arbitrary

**Table 3.49: TDEventOccurrenceExpression**

<span id="page-84-5"></span>**[constr\_6879] Existence of [TDEventOccurrenceExpression](#page-84-0).[formula](#page-84-4)** dFor [e](#page-17-2)ach [TDEventOccurrenceExpression](#page-84-0), the attribute [formula](#page-84-4) shall exist **[at](#page-17-2)**

85 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

available at the *required* [PortPrototype](#page-258-0) called *RequiredPort* within a time in-

[PortPrototype](#page-258-0) called *Required Port* of the component called *Swc1*.

than 3.

the following appearance:

*Base ARObject*

<span id="page-84-3"></span>argument [AutosarOperation](#page-86-0)

<span id="page-84-4"></span>formula [TDEventOccurrence](#page-85-1)

<span id="page-84-2"></span>variable [AutosarVariable](#page-85-0)

[Instance](#page-85-0)

*Class* **TDEventOccurrenceExpression**

timing events.

[ArgumentInstance](#page-86-0)

[ExpressionFormula](#page-85-1)

*Aggregated by [TimingDescriptionEvent](#page-275-0)*[.occurrenceExpression](#page-275-3) *Attribute Type Mult. Kind Note*

[A.5.1](#page-205-1)

terval of maximum 0.5 milliseconds.

shows a measurement of the event occurrences.

<span id="page-84-0"></span>Events::TDEventOccurrenceExpression

*E2* are atomic timing events [TDEventVariableDataPrototype](#page-57-1) which occur when the [VariableDataPrototype](#page-279-0)s called *DE1* and *DE2* are received on

**[the imposition time associated with the concrete subclass of](#page-17-2)**

timing event occurrences in correlation with specific variable and argument values.

event [TimingDescriptionEvent](#page-275-0) 0..1 ref This is one particular timing description event used in the

**Table 3.50: TDEventOccurrenceExpressionFormula**

mode [TimingModeInstance](#page-42-0) 0..1 ref This is one particular mode used in the expression

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This class represents a reference to a variable instance within AUTOSAR. This way it is possible to

<span id="page-85-2"></span>variableInstance DataPrototype 0..1 iref This is the reference to the instanceRef definition.

• an element inside of a composite variable provided via a PortPrototype

**Table 3.51: AutosarVariableInstance**

<span id="page-85-3"></span>**[constr\_6880] Existence of [AutosarVariableInstance](#page-85-0).[variableInstance](#page-85-2)** dFor each [AutosarVariableInstance](#page-85-0), the reference in the role [variable-](#page-85-2)[Instance](#page-85-2) shall exist **[at the imposition time associated with the con-](#page-17-2)**

86 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Events::TDEventOccurrenceExpression::InstanceRefsUsage

• a variable provided via a PortPrototype as whole

*Aggregated by* [TDEventOccurrenceExpression](#page-84-0)[.variable,](#page-84-2) [TimingExtensionResource](#page-40-1)[.timingVariable](#page-41-0)

A TDEventOccurrenceExpressionFormula provides the means to express the temporal characteristics of

0..1 ref This is one particular argument value used in the

<span id="page-85-0"></span>0..1 ref This is one particular variable value used in the expression formula.

**InstanceRef implemented by:**VariableInComponent

<span id="page-85-1"></span>expression formula.

expression formula.

formula.

reference a variable instance in the occurrence expression formula. The variable instance can target to

InstanceRef

The formal definition of the extended functions (ExtUnaryFunctions) is described in detail in the

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is an extension of the FormulaExpression for the AUTOSAR Timing Extensions.

*Class* <<atpMixedString>> **TDEventOccurrenceExpressionFormula**

Events::TDEventOccurrenceExpression

AUTOSAR Timing Extensions.

*Attribute Type Mult. Kind Note*

one of the following variables:

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

**[crete subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

**[TimingDescriptionEvent](#page-17-2)**.c*()*

*Base ARObject*, *[FormulaExpression](#page-248-0)*

argument [AutosarOperation](#page-86-0)

variable [AutosarVariable](#page-85-0)

[Instance](#page-85-0)

*Class* **AutosarVariableInstance**

*Aggregated by* [TDEventOccurrenceExpression](#page-84-0)[.formula](#page-84-4)

[ArgumentInstance](#page-86-0)

**InstanceRef implemented by:**OperationArgumentIn

+contextPortPrototype

«atpDerived» +base 1 {redefines atpBase}

«isOfType» +type

0..1 {redefines atpType}

1 {subsets atpContextElement}

*Class* **AutosarOperationArgumentInstance**

following arguments:

<span id="page-86-1"></span>operation Argument Instance

**[ingDescriptionEvent](#page-17-2)**.c*()*

ServerInterface *Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

Identifiable

VariableInComponentInstanceRef

AutosarDataPrototype ApplicationCompositeElementDataPrototype

+contextDataPrototype

AtpPrototype

DataPrototype

1 {redefines atpTarget}

+variableInstance 0..1

+targetDataProtoype

**AUTOSAR.**

AutosarVariableInstance

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This class represents a reference to an argument instance. This way it is possible to reference an

argument instance in the occurrence expression formula. The argument instance can target to one of the

• an element inside of a composite argument used in an operation of a PortPrototype with Client

ComponentInstanceRef

• a whole argument used in an operation of a PortPrototype with ClientServerInterface

DataPrototype 0..1 iref This is the reference to the instanceRef definition.

**Table 3.52: AutosarOperationArgumentInstance**

<span id="page-86-2"></span>**[constr\_6881] Existence of [AutosarOperationArgumentInstance](#page-86-0).[opera](#page-86-1)[tionArgumentInstance](#page-86-1)** dFor each [AutosarOperationArgumentInstance](#page-86-0), the reference in the role [operationArgumentInstance](#page-86-1) shall exist **[at the](#page-17-2) [imposition time associated with the concrete subclass of Tim-](#page-17-2)**

AtpInstanceRef

{ordered, subsets atpContextElement}

+contextComponent 0..\*

AtpPrototype SwComponentPrototype

VariableDataPrototype

**Figure 3.37: The required context information to reference a variable instance within**

87 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1 {subsets atpContextElement}

+rootVariableDataPrototype

0..\* {ordered, subsets atpContextElement}

Events::TDEventOccurrenceExpression::InstanceRefsUsage

*Aggregated by* [TDEventOccurrenceExpression](#page-84-0)[.argument,](#page-84-3) [TimingExtensionResource](#page-40-1)[.timingArgument](#page-40-4)

<span id="page-86-0"></span>AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

AtpBlueprintable AtpPrototype PortPrototype

+port 0..\*

«atpVariation,atpSplitable»

+type

«isOfType»

+contextPortPrototype

1 {subsets atpContextElement}

0..1 {redefines atpType}

+contextOperation 1 {subsets atpContextElement}

> 0..\* {ordered}

Identifiable

OperationArgumentInComponentInstanceRef

AutosarDataPrototype ApplicationCompositeElementDataPrototype

+contextDataPrototype

<span id="page-87-0"></span>**3.5.2.8 Occurrence Expression Language Syntax**

**3.5.2.8.1 Interpreting an Occurrence Expression**

AtpPrototype

DataPrototype

1 {redefines atpTarget}

0..1

+operationArgumentInstance

**stance within AUTOSAR.**

functions and references.

AutosarOperationArgumentInstance AtpPrototype

SwComponentPrototype

{ordered, subsets atpContextElement}

AtpInstanceRef

+targetDataPrototype +port 0..\*

ArgumentDataPrototype

0..1 {subsets atpContextElement}

+rootArgumentDataPrototype

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

**Figure 3.38: The required context information to reference an operation argument in-**

The occurrence expression language is based on the syntax of the formula language defined in the Generic Structure Template [\[7\]](#page-12-6). It extends the language by additional functions and additional references to model elements. In the following, the implications of the extensions to the syntax are presented based on the grammar definition.

Note: The grammar defined for the formula language is not part of the listing below. It presents only the timing specific extensions of the formula language and the enhanced

Based on the specification mechanism described in the previous sections it is possible to use the occurrence expression formula to refine the timing specification to the intended precision. This section describes how such an occurrence expression has to [b](#page-275-0)e interpreted. The duty of the interpreter is to determine the occurrences of the [Tim-](#page-275-0)

88 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+ direction: ArgumentDirectionEnum [0..1]

0..\* {ordered, subsets atpContextElement}

+contextComponent 0..\*

AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

AtpBlueprintable AtpPrototype PortPrototype

«atpVariation,atpSplitable»

AtpStructureElement Identifiable

ClientServerOperation + diagArgIntegrity: Boolean [0..1]

«atpVariation,atpSplitable» +argument

[ingDescriptionEvent](#page-275-0) for which the occurrence expression is defined. This is done in two ways, depending on whether the occurrence expression is used as a content

In this case, the occurrence expression is defined for an atomic event. Only the unary timing function *TIMEX\_value(<reference to argument or variable>)* is allowed to be used for the content filter. On each occurrence of the atomic event the interpreter checks whether the content filter defined by the expression is fulfilled. This is done by

**AutosarVariableInstance** the value of the referenced variable is evaluated at the point

**AutosarOperationArgumentInstance** the value of the referenced argument is evalu-

<span id="page-88-1"></span>**[constr\_4552] Restricted usage of [AutosarVariableInstance](#page-85-0) for Content Filter** dIf a content filter is defined for an atomic event then references to [Autosar-](#page-85-0)[VariableInstance](#page-85-0)s are only allowed if the atomic event is of type [TDEventVari](#page-57-1)[ableDataPrototype](#page-57-1). Only if such an atomic event occurs, the value of the variables can be evaluated. Thus, also the scope of the atomic event shall be the same as the [AutosarVariableInstance](#page-85-0), meaning that they shall point to the same [Variable-](#page-279-0)

<span id="page-88-0"></span>**[constr\_4503] Restricted usage of [AutosarOperationArgumentInstance](#page-86-0) for Content Filter** dIf a content filter is defined for an atomic event then references to [AutosarOperationArgumentInstance](#page-86-0)s are only allowed if the atomic event is of type [TDEventOperation](#page-59-1). Only if such an atomic event occurs, the value of the operation arguments can be evaluated. Thus, also the scope of the atomic event shall be the same as the [AutosarOperationArgumentInstance](#page-86-0), meaning that they shall point to the same [ClientServerOperation](#page-242-0). Finally, references to an [Autosar-](#page-86-0)[OperationArgumentInstance](#page-86-0) with argument direction "out" are only allowed, if the atomic event of type [TDEventOperation](#page-59-1) refers either to the point in time when the operation call response has been sent (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-SENT) or to the point in time when the operation call response has been received (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-

In this case, the occurrence expression is defined for a complex event. All features of the occurrence expression language can be used for this expression type. At a specific

89 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

evaluating the function *TIMEX\_value* based on its operand type:

ated at the point in time the atomic event occurs.

filter or as a complex event.

[DataPrototype](#page-279-0).c*()*

RECEIVED).c*()*

**3.5.2.8.1.1 Interpreting a Content Filter**

in time the atomic event occurs.

**3.5.2.8.1.2 Interpreting a Complex Event**

point in time *t*, the interpreter evaluates the expression to determine if the complex

Considering the occurrence expression defined for the example given in Section [3.5.2.7.1,](#page-81-2) the interpreter "implements" a function *ECX(t)* which returns TRUE, if the

&& abs( TIMEX\_timeSinceLastOccurrence( t, /Example/Expression/E1 ) -

TIMEX\_timeSinceLastOccurrence( t, /Example/Expression/E2 ) ) <= 0.0005

Since the expression satisfies [\[constr\\_4501\]](#page-82-0), it shall only be evaluated at occurrence times of *E1* or *E2*, because only then the complex event *ECX* can occur and the ex-

As shown in the sketched trace in Figure [3.39](#page-89-0) the timing description events called *E1* and *E2* occur at different times. On the left hand side of this figure the two events occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E2* occurs. The result of the occurrence expression at this point in time, tevaluate respectively tE2, is TRUE. On the right hand side of this figure the two events do not occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E1* occurs. The result of the occurrence expression at this point in time,

<span id="page-89-0"></span>**Figure 3.39: Trace showing various occurrences of the timing description events** *E1* **and**

Based on the several functions provided by the occurrence expression language, the

90 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

event has occurred.

ECX(t) =

complex event ECX occurs at time *t*:

pression can return TRUE.

tevaluate respectively tE1, is FALSE.

*E2***, as well as the value of the variable** *DE3***.**

interpreter requires the following information from the system:

( TIMEX\_occurs( t, /Example/Expression/E1 )

|| TIMEX\_occurs( t, /Example/Expression/E2 ) ) && TIMEX\_value( t, /Example/Expression/ECX/avi\_DE3 ) > 3

• the value of a referenced [AutosarOperationArgumentInstance](#page-86-0) at time *t*.

• the occurrences of a referenced [TimingDescriptionEvent](#page-275-0) at time *t* and be-

• Model analysis and simulation: In a deterministic system environment, occurrences of [TimingDescriptionEvent](#page-275-0)s can be determined offline, for example the point in time a frame will be transmitted in the static segment of a FlexRay

• Target trace: The required information can be gathered from a running system by recording the points in time a [TimingDescriptionEvent](#page-275-0) has occurred. For example, an ECU trace for [TDEventSwcInternalBehavior](#page-64-0) may contain a marker for each point in time a [RunnableEntity](#page-262-0) is activated, started or ter-

If the interpreter has the required information as input, the different functions provided

• TIMEX\_value(t, <reference to an [AutosarVariableInstance](#page-85-0)>) returns the

• TIMEX\_value(t, <reference to an [AutosarOperationArgumentInstance](#page-86-0)>)

• TIMEX\_occurs(t, <reference to a [TimingDescriptionEvent](#page-275-0)>) returns TRUE (or 1) if the referenced event has occurred at time *t*, else it returns FALSE (or 0).

• TIMEX\_hasOccurred(t, <reference to a [TimingDescriptionEvent](#page-275-0)>) returns TRUE (or 1) if the referenced event has occurred *at least once* before or at time

• TIMEX\_timeSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-275-0)[Event](#page-275-0)>) returns the time difference between *t* and the point in time of the last

• TIMEX\_angleSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-275-0)[Event](#page-275-0)>) returns the angle difference between *t* and the point in time of the last

• TIMEX\_modeActive(t, <reference to a [TimingModeInstance](#page-42-0)>) returns TRUE (or 1) if the referenced mode is active at time *t*, else it returns FALSE (or 0).

91 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

occurrence of the referenced event. The unit of time is seconds.

occurrence of the referenced event. The unit of angle is degree.

by the occurrence expression language can be interpreted as follows:

returns the operation argument value at time *t*.

• the value of a referenced [AutosarVariableInstance](#page-85-0) at time *t*.

There are different ways to gather the required information:

fore.

network.

minated.

*t*.

variable value at time *t*.

<span id="page-91-0"></span>**3.5.2.9 Time Base Referencing for Timing Description Events**

base, this concept is explained in section [3.8.](#page-152-0)

Timing constraints can be applied either on:

<span id="page-91-1"></span>**3.6 TimingConstraint**

are constrained.

+scopeEvent

0..\*

or an execution time.

TimingConstraint SynchronizationTimingConstraint

ArbitraryEventTriggering

SporadicEventTriggering

In certain use-cases, a [TimingDescriptionEvent](#page-275-0) may reference an optional [Tim](#page-275-0)[ingDescriptionEvent](#page-275-0).[clockReference](#page-275-4) to provide a relation to an *actual* time

• [TimingDescriptionEvent](#page-275-0): classifies a single event or a group of events with a temporal restriction, for example a period, a latency or a time interval considered as synchronous. Also the direction has to be considered, which means in the semantics of the constraint it matters whether an event source (forward se-

• [TimingDescriptionEventChain](#page-276-1): a condition or property for this event chain is set. As the event chain has a semantic of a directed acyclic graph, the direction is obvious, but it matters whether a single event chain or a group of event chains

• *an ordered list of Executable Entities*: a constraint on either the execution order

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

0..1

+scope

TimingDescription

EventTriggeringConstraint

BurstPatternEventTriggering + maxNumberOfOccurrences: PositiveInteger [0..1] + minNumberOfOccurrences: PositiveInteger [0..1]

**Figure 3.40: [TimingConstraint](#page-275-2) vs [TimingDescriptionEvent](#page-275-0)**

92 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

mantics) or an event sink (backward semantics) is considered.

Identifiable

TimingDescription

+letInterval 0..\*

TimingConstraint ExecutionOrderConstraint

EOCExecutableEntityRefAbstract

+directSuccessor

0..\*

+orderedElement

+nestedElement

+targetEec 0..\* 0..\*

{ordered}

0..\*

TimingConstraint SynchronizationPointConstraint

max age semantics)

chains

+sourceEec

0..\*

EOCExecutableEntityRefGroup

+successor

0..\*

+ maxCycles: Integer [0..1] + maxSlots: Integer [0..1]

TimingConstraint LatencyTimingConstraint

+scope 0..1

Identifiable

TimingDescriptionEventChain

+segment 0..\*

SwComponentType CompositionSwComponentType

**Figure 3.41: [TimingConstraint](#page-275-2) vs [TimingDescriptionEventChain](#page-276-1)**

Mentioned in context of a requirement specification, Timing Constraints can be used as functional requirements and therefore can be tested. For usage in context of a performance specification, Timing Constraints can be used as system properties or

The following table gives an overview over scope and usage of the different types of

Event Triggering [TimingDescriptionEvent](#page-275-0) Specification of an activation Model Latency Timing [TimingDescriptionEventChain](#page-276-1) End-to-End path latency (in reaction or

Synchronization Timing [TimingDescriptionEventChain](#page-276-1) Restrictions for forks and joins of event

5

93 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1

+baseComposition

«atpVariation,atpSplitable»

+component 0..\*

TimingConstraint

ExecutableEntity + minimumStartInterval: TimeValue [0..1] + reentrancyLevel: ReentrancyLevelEnum [0..1]

+ isPipeliningPermitted: Boolean [0..1]

TimingConstraint ExecutionTimeConstraint

0..1

+executable

AtpPrototype SwComponentPrototype

Timing Constraints described in the following chapters:

**Constraint Imposed On Use Case**

Age [TimingDescriptionEvent](#page-275-0) Restriction

Synchronization Timing [TimingDescriptionEvent](#page-275-0) Restriction Offset Timing [TimingDescriptionEvent](#page-275-0) Restriction

+component 0..1

timing guarantees.

«instanceRef»

SynchronizationTimingConstraint

+scope 0..\*

4

**Table 3.53: Constraints**

<span id="page-93-1"></span>**[TPS\_TIMEX\_00003] [EventTriggeringConstraint](#page-93-2) specifies occurrence behavior respectively model** dThe element [EventTriggeringConstraint](#page-93-2) is used to specify the particular occurrences of a given timing description event.c*[\(RS\\_TIMEX\\_-](#page-19-1)*

EventTriggeringConstraint

Identifiable Traceable TimingConstraint

PeriodicEventTriggering SporadicEventTriggering ConcretePatternEventTriggering ArbitraryEventTriggering

**Figure 3.42: The different types of event triggerings**

The occurrence behavior can only be determined when a mapping from the timing events to the implementation can be obtained. However, such an occurrence behavior can also be described by the

<span id="page-93-3"></span><span id="page-93-2"></span>BurstPatternEventTriggering

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

modeler as an assumption or as a requirement about the occurrence of the event.

*Subclasses* [ArbitraryEventTriggering,](#page-108-2) [BurstPatternEventTriggering,](#page-104-0) [ConcretePatternEventTriggering,](#page-101-2) [PeriodicEvent](#page-94-2)

**Table 3.54: EventTriggeringConstraint**

94 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingConstraint](#page-275-2)*, *[Traceable](#page-278-3)*

AUTOSAR offers five basic types of event triggering as depicted in Figure [3.42.](#page-93-3)

**Constraint Imposed On Use Case** Execution Order [ExecutableEntity](#page-247-0) Restriction Execution Time [ExecutableEntity](#page-247-0) Restriction

*[00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00006,](#page-19-7) [RS\\_TIMEX\\_00008\)](#page-19-8)*

<span id="page-93-0"></span>**3.6.1 EventTriggeringConstraint**

*Class EventTriggeringConstraint* (abstract)

*Note* Describes the occurrence behavior of the referenced timing event.

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

<span id="page-93-4"></span>event [TimingDescriptionEvent](#page-275-0) 0..1 ref The referenced timing event

[Triggering,](#page-94-2) [SporadicEventTriggering](#page-99-2)

*Attribute Type Mult. Kind Note*

AUTOSAR CP R22-11

TimingDescription TimingDescriptionEvent

+event 0..1

<span id="page-94-6"></span>**[constr\_6818] Existence of [EventTriggeringConstraint](#page-93-2).[event](#page-93-4)** dFor each [EventTriggeringConstraint](#page-93-2), the reference in the role [event](#page-93-4) shall exist **[at the imposition time associated with the concrete subclass](#page-17-2)**

<span id="page-94-1"></span>**[TPS\_TIMEX\_00010] [PeriodicEventTriggering](#page-94-2) specifies periodic occurrences of events** dThe element [PeriodicEventTriggering](#page-94-2) is used to specify the characteristics of a timing description event which occurs periodically.c*[\(RS\\_TIMEX\\_-](#page-19-1) [00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00006,](#page-19-7) [RS\\_TIMEX\\_00008,](#page-19-8) [RS\\_TIMEX\\_-](#page-20-3)*

PeriodicEventTriggering

MultidimensionalTime

<span id="page-94-2"></span>**Figure 3.43: PeriodicEventTriggering**

Additionally, it is possible to soften the strictness of the periodic occurrence behavior by specifying a jitter,

<span id="page-94-4"></span>MultidimensionalTime 0..1 aggr The minimum time distance between two consecutive

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

occurrences of the associated event. **Tags:**xml.sequenceOffset=10

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The PeriodicEventTriggering describes the behavior of an event with a strict periodic occurrence pattern,

<span id="page-94-3"></span>jitter MultidimensionalTime 0..1 aggr The maximum jitter of the periodic event occurrence.

**Table 3.55: PeriodicEventTriggering**

<span id="page-94-7"></span>**[constr\_6819] Existence of [PeriodicEventTriggering](#page-94-2).[jitter](#page-94-3)** dFor each [Pe](#page-94-2)[riodicEventTriggering](#page-94-2), the attribute [jitter](#page-94-3) shall exist **[at the imposition](#page-17-2) [time associated with the concrete subclass of TimingDescrip-](#page-17-2)**

95 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

so that there can be a deviation from the period up to the size of the jitter. *Base ARObject*, *[EventTriggeringConstraint](#page-93-2)*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[Timing](#page-275-2)*

+period 0..1 +jitter 0..1 +minimumInterArrivalTime 0..1

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

<span id="page-94-5"></span>period MultidimensionalTime 0..1 aggr The period of the event occurrence.

EventTriggeringConstraint

**[of TimingDescriptionEvent](#page-17-2)**.c*()*

<span id="page-94-0"></span>**3.6.1.1 PeriodicEventTriggering**

*Class* **PeriodicEventTriggering**

given by the period attribute.

*Attribute Type Mult. Kind Note*

*[Constraint](#page-275-2)*, *[Traceable](#page-278-3)*

*[00015\)](#page-20-3)*

minimumInter ArrivalTime

**[tionEvent](#page-17-2)**.c*()*

<span id="page-95-1"></span>**[constr\_6820] Existence of [PeriodicEventTriggering](#page-94-2).[minimumInterAr](#page-94-4)[rivalTime](#page-94-4)** dFor each [PeriodicEventTriggering](#page-94-2), the attribute [minimumInter-](#page-94-4)[ArrivalTime](#page-94-4) shall exist **[at the imposition time associated with the](#page-17-2)**

<span id="page-95-2"></span>**[constr\_6821] Existence of [PeriodicEventTriggering](#page-94-2).[period](#page-94-5)** dFor each [Pe](#page-94-2)[riodicEventTriggering](#page-94-2), the attribute [period](#page-94-5) shall exist **[at the imposition](#page-17-2) [time associated with the concrete subclass of TimingDescrip-](#page-17-2)**

The Periodic Event Triggering is characterized by the following parameters:

The listed parameters are required ones and are described in the following.

**Period** This parameter [period](#page-94-5) specifies the periodic distance between subsequent

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-94-4) speci-

<span id="page-95-0"></span>**[constr\_4543] Maximum value of the parameter [minimumInterArrivalTime](#page-94-4)** dThe value of the parameter [minimumInterArrivalTime](#page-94-4) shall be less than or equal

Let t<sup>n</sup> be the point-in-time of the n-th occurrence of the event. A Periodic Event Triggering Constraint is satisfied if, and only if at least one reference point-in-time treference exists such that for every occurrence of the event at t<sup>n</sup> the following holds true: treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter and for all of those event occurrences the minimum distance shall be less than or equal to [mini-](#page-94-4)

∃treference | ∀n : treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter

value of [jitter](#page-94-3) is greater than or equal the value of the parameter [period](#page-94-5).

Figure [3.44](#page-96-0) illustrates the parameters of the [PeriodicEventTriggering](#page-94-2). The upper part of this figure shows the case that the value of [jitter](#page-94-3) is less than the value of the parameter [period](#page-94-5); whereas the lower part of this figure shows the case that the

96 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

fies the minimum distance between subsequent occurrences of the event. Note, that if the value of the parameter [minimumInterArrivalTime](#page-94-4) is less than the value of the parameter [period](#page-94-5) minus the value of the parameter [jitter](#page-94-3), then the parameter [minimumInterArrivalTime](#page-94-4) has no effect on the properties of

**Jitter** This parameter [jitter](#page-94-3) specifies the maximum deviation from the period.

**[concrete subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

**[tionEvent](#page-17-2)**.c*()*

• Period

• Jitter

• Minimum Inter-Arrival Time

occurrences of the event.

the value of the parameter [period](#page-94-5).c*()*

[mumInterArrivalTime](#page-94-4).

the periodic event triggering constraints.

AND ∀n : tn+1 − t<sup>n</sup> ≤ minimumInterArrivalT ime

<span id="page-96-0"></span>**Figure 3.44: Parameters characterizing the Periodic Event Triggering**

A Periodic Event Triggering Constraint is specified with the following parameters: [pe](#page-94-5)[riod](#page-94-5) is six milliseconds (6ms) and [jitter](#page-94-3) is two milliseconds (2ms). In other words, one imposes a timing constraint on an event to occur every six milliseconds and specifies that a deviation of two milliseconds is tolerable. In addition, it is assumed that the [minimumInterArrivalTime](#page-94-4) is one millisecond (1ms) and therefore has no impact on the timing of the event's occurrences. This timing constraint is shown in Figure [3.45.](#page-96-1) The repeating gray-colored rectangles in this figure indicate the time intervals during which the event may occur; in other words it marks the subsequent time intervals the

<span id="page-96-1"></span>**Figure 3.45: Example of a Periodic Event Triggering Constraint**

97 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**3.6.1.1.1 Examples**

event is expected to occur.

The following figures show various event occurrences recorded during the observation of a system subject to analysis. The time interval for the observation is given by tend−observation−tstart−observation. In the given example the system is observed for a period

The subsequent event occurrences shown in Figure [3.46](#page-97-0) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-94-5)

<span id="page-97-0"></span>**Figure 3.46: Event occurrences satisfying the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [3.47](#page-97-1) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-94-5) and [jitter](#page-94-3). In contrast to the example shown in Figure [3.46](#page-97-0) the reference point-in-

<span id="page-97-1"></span>**Figure 3.47: Event occurrences satisfying the given Period Event Triggering Constraint shown in the example at the beginning of this subsection, but with another reference**

98 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**shown in the example at the beginning of this subsection.**

of 33.6 milliseconds.

time is another one.

**point-in-time** treference**.**

and [jitter](#page-94-3).

The subsequent event occurrences shown in Figure [3.48](#page-98-0) violate the given periodic event triggering constraint, because the fifth occurrence of the event does not happen in its corresponding time interval given by [period](#page-94-5) and [jitter](#page-94-3). In other words, there does not exist a reference point-in-time that ensures that all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-94-5) and [jitter](#page-94-3). And this results in a violation of the parameters

<span id="page-98-0"></span>**Figure 3.48: Event occurrences violating the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [3.49](#page-98-1) violate the given periodic event triggering constraint, because the fourth occurrence of the event does not happen in its corresponding time interval given by [period](#page-94-5) and [jitter](#page-94-3). In other words, the fourth occurrence of the event happens in the time interval the fifth occurrence of

<span id="page-98-1"></span>**Figure 3.49: Event occurrences satisfying the given Period Event Triggering Constraint**

99 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**shown in the example at the beginning of this subsection.**

**shown in the example at the beginning of this subsection.**

the event happens and therefore violates the specified [jitter](#page-94-3).

[period](#page-94-5) and [jitter](#page-94-3).

EventTriggeringConstraint

Jitter=max |nthPeriod - standardPeriod|

occurrences of the associated event. **Tags:**xml.sequenceOffset=20

occurrences of the associated event. **Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=40

<span id="page-99-3"></span>MultidimensionalTime 0..1 aggr The maximum time distance between two consecutive

<span id="page-99-4"></span>MultidimensionalTime 0..1 aggr The minimum time distance between two consecutive

<span id="page-99-0"></span>**3.6.1.2 SporadicEventTriggering**

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*[Constraint](#page-275-2)*, *[Traceable](#page-278-3)*

*Attribute Type Mult. Kind Note*

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

<span id="page-99-5"></span>period MultidimensionalTime 0..1 aggr The period of the event occurrence.

**[concrete subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

*Class* **SporadicEventTriggering**

maximumInter ArrivalTime

minimumInter ArrivalTime

<span id="page-99-1"></span>**[TPS\_TIMEX\_00011] [SporadicEventTriggering](#page-99-2) specifies sporadic occurrences of events** dThe element [SporadicEventTriggering](#page-99-2) is used to specify the characteristics of a timing description event which occurs sporadically.c*[\(RS\\_TIMEX\\_-](#page-19-1)*

SporadicEventTriggering

MultidimensionalTime

<span id="page-99-2"></span>**Figure 3.50: SporadicEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The SporadicEventTriggering describes the behavior of an event which occurs occasionally or singly. *Base ARObject*, *[EventTriggeringConstraint](#page-93-2)*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[Timing](#page-275-2)*

<span id="page-99-6"></span>jitter MultidimensionalTime 0..1 aggr The maximum jitter of the sporadic event occurrence.

**Table 3.56: SporadicEventTriggering**

<span id="page-99-7"></span>**[constr\_6822] Existence of [SporadicEventTriggering](#page-99-2).[maximumInterAr](#page-99-3)[rivalTime](#page-99-3)** dFor each [SporadicEventTriggering](#page-99-2), the attribute [maximumInter-](#page-99-3)[ArrivalTime](#page-99-3) shall exist **[at the imposition time associated with the](#page-17-2)**

<span id="page-99-8"></span>**[constr\_6823] Existence of [SporadicEventTriggering](#page-99-2).[minimumInterAr](#page-99-4)[rivalTime](#page-99-4)** dFor each [SporadicEventTriggering](#page-99-2), the attribute [minimumInter-](#page-99-4)

100 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+jitter 0..1 +minimumInterArrivalTime 0..1 +maximumInterArrivalTime 0..1 +period 0..1

*[00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00006,](#page-19-7) [RS\\_TIMEX\\_00008\)](#page-19-8)*

[ArrivalTime](#page-99-4) shall exist **[at the imposition time associated with the](#page-17-2)**

This is a generalization of the periodic event triggering described in subsection [3.6.1.1.](#page-94-0) The difference is that the event can, but not necessarily shall occur. For this reason, there is one additional parameter required for the specification of the [Spo](#page-99-2)[radicEventTriggering](#page-99-2), namely the [maximumInterArrivalTime](#page-99-3), which spec-

The first two parameters are required ones and the last two parameters are optional. These parameters are described in the following and Figure [3.51](#page-100-0) illustrates the param-

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-99-4) specifies the minimum distance between subsequent occurrences of the event.

**Maximum Inter-Arrival Time** This parameter [maximumInterArrivalTime](#page-99-3) specifies the maximum distance between subsequent occurrences of the event.

**Period** This optional parameter [period](#page-99-5) specifies the periodic distance between sub-

**Jitter** This optional parameter [jitter](#page-99-6) specifies the maximum deviation from the pe-

<span id="page-100-0"></span>**Figure 3.51: Parameters characterizing the Sporadic Event Triggering**

101 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**[concrete subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

• Minimum Inter-Arrival Time

• Maximum Inter-Arrival Time

eters of the [SporadicEventTriggering](#page-99-2).

sequent occurrences of the event.

• Period

• Jitter

riod.

ifies the largest possible time distance between two event occurrences.

The Sporadic Event Triggering is characterized by the following parameters:

EventTriggeringConstraint

<span id="page-101-0"></span>**3.6.1.3 ConcretePatternEventTriggering**

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

precisely known pattern.

*Attribute Type Mult. Kind Note*

*[Constraint](#page-275-2)*, *[Traceable](#page-278-3)*

• Pattern Length

*Class* **ConcretePatternEventTriggering**

This describes events which occur following a known pattern.

*[RS\\_TIMEX\\_00008\)](#page-19-8)*

<span id="page-101-1"></span>**[TPS\_TIMEX\_00012] [ConcretePatternEventTriggering](#page-101-2) specifies concrete pattern of occurrences of events** dThe element [ConcretePatternEventTrig](#page-101-2)[gering](#page-101-2) is used to specify the characteristics of a timing description event which occurs as a concrete pattern.c*[\(RS\\_TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00006,](#page-19-7)*

ConcretePatternEventTriggering

<span id="page-101-2"></span>MultidimensionalTime

**Figure 3.52: ConcretePatternEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The ConcretePatternEventTriggering describes the behavior of an event, which occurs following a

*Base ARObject*, *[EventTriggeringConstraint](#page-93-2)*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[Timing](#page-275-2)*

<span id="page-101-4"></span>offset MultidimensionalTime \* aggr The offset for each occurrence of the event in the

<span id="page-101-6"></span>patternJitter MultidimensionalTime 0..1 aggr The optional parameter "Pattern Jitter" specifies the

<span id="page-101-5"></span>patternPeriod MultidimensionalTime 0..1 aggr The optional parameter "Pattern Period" specifies the

**Table 3.57: ConcretePatternEventTriggering**

The Concrete Pattern Event Triggering is characterized by the following parameters:

102 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-101-3"></span>patternLength MultidimensionalTime 0..1 aggr The length of the observed time interval.

specified time interval.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=10 xml.typeElement=false

**Tags:**xml.sequenceOffset=20

deviation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter "Pattern

time distance between the beginnings of subsequent

repetitions of the given concrete pattern.

**Tags:**

Period".

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

+offset 0..\* +patternLength 0..1 +patternPeriod 0..1 +patternJitter 0..1

The first two parameters are required ones, whereas the two last parameters are optional. The parameters are described in the following and are illustrated in Figure [3.53](#page-103-0)

**Pattern Length** This parameter [patternLength](#page-101-3) specifies the time interval the pat-

**Offset** This parameter [offset](#page-101-4) specifies a list of point-in-times in the time interval

**Pattern Period** This optional parameter [patternPeriod](#page-101-5) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-101-6) specifies the maximum devi-

The constraints listed below apply to the [ConcretePatternEventTriggering](#page-101-2) and

<span id="page-102-2"></span>**[constr\_6824] Existence of [ConcretePatternEventTriggering](#page-101-2).[pattern-](#page-101-3)[Length](#page-101-3)** dFor each [ConcretePatternEventTriggering](#page-101-2), the attribute [pattern-](#page-101-3)[Length](#page-101-3) shall exist **[at the imposition time associated with the con-](#page-17-2)**

<span id="page-102-3"></span>**[constr\_6898] Existence of [ConcretePatternEventTriggering](#page-101-2).[offset](#page-101-4)** dFor each [ConcretePatternEventTriggering](#page-101-2), the attribute [offset](#page-101-4) shall exist **[at the imposition time associated with the concrete subclass](#page-17-2)**

<span id="page-102-0"></span>**[constr\_4519] Specifying [patternLength](#page-101-3)** dThe [patternLength](#page-101-3) shall be specified

<span id="page-102-1"></span>**[constr\_4544] Specifying [patternLength](#page-101-3), [patternJitter](#page-101-6) and [patternPe](#page-101-5)[riod](#page-101-5)** dThe pattern length, pattern jitter and pattern period shall be specified such that the following holds: [patternLength](#page-101-3) + [patternJitter](#page-101-6) < [patternPeriod](#page-101-5).c*()*

103 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

such that the following holds: 0 ≤ max([offset](#page-101-4)) ≤ [patternLength](#page-101-3).c*()*

shall be considered when using this event triggering constraint.

**[crete subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

**[of TimingDescriptionEvent](#page-17-2)**.c*()*

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-101-5)

given by the parameter [patternLength](#page-101-3) at which the event occurs.

• Offset

and Figure [3.54.](#page-103-1)

[riod](#page-101-5).

• Pattern Period

• Pattern Jitter

tern occurs in.

<span id="page-103-0"></span>**Figure 3.53: Parameters characterizing the Concrete Pattern Event Triggering**

<span id="page-103-1"></span>**Figure 3.54: Parameters characterizing the Concrete Pattern Event Triggering when pe-**

104 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**riodically being repeated**

EventTriggeringConstraint

+patternJitter

<span id="page-104-1"></span>**3.6.1.4 BurstPatternEventTriggering**

by the following parameters:

• Minimum Inter Arrival Time

• Maximum Number of Occurrences

• Minimum Number of Occurrences

+ maxNumberOfOccurrences: PositiveInteger [0..1] + minNumberOfOccurrences: PositiveInteger [0..1]

+minimumInterArrivalTime

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*Class* **BurstPatternEventTriggering**

*[Constraint](#page-275-2)*, *[Traceable](#page-278-3)*

*Attribute Type Mult. Kind Note*

• Pattern Length

• Pattern Period

• Pattern Jitter

optional.

maxNumberOf Occurrences

<span id="page-104-2"></span>**[TPS\_TIMEX\_00013] [BurstPatternEventTriggering](#page-104-0) specifies burst of occurrences of events** dThe element [BurstPatternEventTriggering](#page-104-0) is used to specify the characteristics of a timing description event which occurs as a burst.c*[\(RS\\_-](#page-19-1)*

The purpose of the [BurstPatternEventTriggering](#page-104-0) is to describe a burst of occurrences of one and the same event. The Burst Pattern Event Triggering is characterized

The first three parameters are required ones, whereas the last three parameters are

BurstPatternEventTriggering

MultidimensionalTime

<span id="page-104-0"></span>**Figure 3.55: BurstPatternEventTriggering**

5

105 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* A BurstPatternEventTriggering describes the maximum number of occurrences of the same event in a given time interval. This is typically used to model a worst case activation scenario. *Base ARObject*, *[EventTriggeringConstraint](#page-93-2)*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[Timing](#page-275-2)*

+patternLength 0..1 0..1

0..1

+patternPeriod

<span id="page-104-3"></span>PositiveInteger 0..1 attr The maximum number of event occurrences within the

given time interval.

0..1

*[TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00006,](#page-19-7) [RS\\_TIMEX\\_00008\)](#page-19-8)*

occurrences of the event within the given time interval.

deviation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter "Pattern

event repeatedly occurs. The event occurs at arbitrary

time distance between the beginnings of subsequent

points in time within the given time interval.

repetitions of the given burst pattern.

4

<span id="page-105-4"></span>patternJitter MultidimensionalTime 0..1 aggr The optional parameter "Pattern Jitter" specifies the

<span id="page-105-1"></span>patternLength MultidimensionalTime 0..1 aggr Specifies the duration of the time interval within which the

**Table 3.58: BurstPatternEventTriggering**

<span id="page-105-5"></span>**[constr\_6825] Existence of [BurstPatternEventTriggering](#page-104-0).[maxNumberOfOc](#page-104-3)[currences](#page-104-3)** dFor each [BurstPatternEventTriggering](#page-104-0), the attribute [maxNum](#page-104-3)[berOfOccurrences](#page-104-3) shall exist **[at the imposition time associated with](#page-17-2)**

<span id="page-105-6"></span>**[constr\_6826] Existence of [BurstPatternEventTriggering](#page-104-0).[minimumInter-](#page-105-0)[ArrivalTime](#page-105-0)** dFor each [BurstPatternEventTriggering](#page-104-0), the attribute [minimu](#page-105-0)[mInterArrivalTime](#page-105-0) shall exist **[at the imposition time associated with](#page-17-2)**

<span id="page-105-7"></span>**[constr\_6827] Existence of [BurstPatternEventTriggering](#page-104-0).[patternLength](#page-105-1)** dFor each [BurstPatternEventTriggering](#page-104-0), the attribute [patternLength](#page-105-1) shall exist **[at the imposition time associated with the concrete](#page-17-2)**

The parameters are described in the following and are illustrated in Figure [3.56](#page-107-0) and

**Pattern Length** This parameter [patternLength](#page-105-1) specifies the duration of the time

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-105-0) speci-

**Maximum Number of Occurrences** This parameter [maxNumberOfOccurrences](#page-104-3)

106 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

interval within which the event repeatedly occurs. The event occurs at arbitrary

fies the minimum distance between subsequent occurrences of the event within

specifies the maximum number of times the event can occur within the time interval. In other words, the event may never occur or any number of times between one (1) and the specified maximum number of occurrences. If the parameter [minNumberOfOccurrences](#page-105-2) is specified then the event occurs at least the

**[the concrete subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

**[the concrete subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

**[subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

points in time within the given time interval.

the given time interval.

<span id="page-105-3"></span>patternPeriod MultidimensionalTime 0..1 aggr The optional parameter "Pattern Period" specifies the

<span id="page-105-0"></span>MultidimensionalTime 0..1 aggr Specifies the minimum distance between subsequent

<span id="page-105-2"></span>PositiveInteger 0..1 attr The minimum number of event occurrences within the

Period".

given time interval.

**Tags:**xml.sequenceOffset=10

*Class* **BurstPatternEventTriggering**

minimumInter ArrivalTime

minNumberOf Occurrences

Figure [3.57.](#page-107-1)

number of times specified by [minNumberOfOccurrences](#page-105-2) and at maximum by

[rences](#page-105-2) specifies the minimum number of times the event occurs within the given time interval. In other words, this parameter specifies the minimum number of times the event occurs in the given time interval. The value zero (0) for this pa-

**Minimum Number of Occurrences** This optional parameter [minNumberOfOccur-](#page-105-2)

**Pattern Period** This optional parameter [patternPeriod](#page-105-3) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-105-4) specifies the maximum devi-

The constraints listed below apply to the [BurstPatternEventTriggering](#page-104-0) and shall

<span id="page-106-0"></span>**[constr\_4505] Specifying minimum and maximum number of occurrences** dThe minimum and maximum number of occurrences shall be specified such that the follow-

<span id="page-106-1"></span>**[constr\_4506] Specifying minimum inter-arrival time and pattern length** dThe minimum inter-arrival time and pattern length shall be specified such that the following

<span id="page-106-2"></span>**[constr\_4507] Specifying pattern length, pattern jitter and patter period** dThe pattern length, pattern jitter and pattern period shall be specified such that the following

107 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ing holds: 0 ≤ [minNumberOfOccurrences](#page-105-2) ≤ [maxNumberOfOccurrences](#page-104-3).c*()*

be considered when using this event triggering constraint.

holds: 0 < [minimumInterArrivalTime](#page-105-0) ≤ [patternLength](#page-105-1).c*()*

holds: [patternLength](#page-105-1) + [patternJitter](#page-105-4) < [patternPeriod](#page-105-3).c*()*

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-105-3)

[maxNumberOfOccurrences](#page-104-3).

rameter is permitted.

[riod](#page-105-3).

<span id="page-107-0"></span>**Figure 3.56: Parameters characterizing the Burst Pattern Event Triggering**

<span id="page-107-1"></span>**Figure 3.57: Parameters characterizing the Burst Pattern Event Triggering when periodi-**

108 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**cally being repeated**

ConfidenceInterval

+ propability: Float [0..1]

<span id="page-108-0"></span>**3.6.1.5 ArbitraryEventTriggering**

<span id="page-108-1"></span>**[TPS\_TIMEX\_00014] [ArbitraryEventTriggering](#page-108-2) specifies arbitrary occurrences of an event** dThe element [ArbitraryEventTriggering](#page-108-2) is used to specify the characteristics of a timing description event which occurs arbitrarily.c*[\(RS\\_TIMEX\\_-](#page-19-1)*

MultidimensionalTime

The primary purpose of this event triggering is to abstract event occurrences captured by data acquisition

MultidimensionalTime \* aggr The nth array element describes the maximum distance

**Tags:**

5

109 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

occurrences.

**Tags:**xml.sequenceOffset=30

for the minimumDistance.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=20 xml.typeElement=false

that can be observed for a sample of n+1 event

This is an array with an identical number of elements as

+confidenceInterval

0..\*

+minimumDistance 0..\* +maximumDistance 0..\* +lowerBound 0..1 +upperBound 0..1

<span id="page-108-2"></span>**Figure 3.58: ArbitraryEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The ArbitraryEventTriggering describes that an event occurs occasionally, singly, irregularly or randomly.

tools (background debugger, trace analyzer, etc.) during system runtime. *Base ARObject*, *[EventTriggeringConstraint](#page-93-2)*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[Timing](#page-275-2)*

[ConfidenceInterval](#page-109-0) \* aggr List of confidence intervals.

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

*[00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00006,](#page-19-7) [RS\\_TIMEX\\_00008\)](#page-19-8)*

EventTriggeringConstraint

This describes the occasional occurrence of a timing event.

ArbitraryEventTriggering

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*[Constraint](#page-275-2)*, *[Traceable](#page-278-3)*

*Attribute Type Mult. Kind Note*

*Class* **ArbitraryEventTriggering**

<span id="page-108-4"></span>confidence Interval

<span id="page-108-3"></span>maximum Distance

that can be observed for a sample of n+1 event

This is an array with an identical number of elements as

4

**Table 3.59: ArbitraryEventTriggering**

<span id="page-109-5"></span>**[constr\_6828] Existence of [ArbitraryEventTriggering](#page-108-2).[minimumDistance](#page-109-1)** dFor each [ArbitraryEventTriggering](#page-108-2), the reference in the role [minimumDis](#page-109-1)[tance](#page-109-1) shall exist at least once **[at the imposition time associated with](#page-17-2)**

<span id="page-109-6"></span>**[constr\_6829] Existence of [ArbitraryEventTriggering](#page-108-2).[maximumDistance](#page-108-3)** dFor each [ArbitraryEventTriggering](#page-108-2), the reference in the role [maximumDis](#page-108-3)[tance](#page-108-3) shall exist at least once **[at the imposition time associated with](#page-17-2)**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* Additionally to the list of measured distances of event occurrences, a confidence interval can be specified for the expected distance of two consecutive event occurrences with a given probability.

<span id="page-109-2"></span>lowerBound MultidimensionalTime 0..1 aggr The lower bound of the expected distance of two

<span id="page-109-4"></span>upperBound MultidimensionalTime 0..1 aggr The upper bound of the expected distance of two

<span id="page-109-3"></span>propability [Float](#page-248-1) 0..1 attr The probability for the measured lower and upper bound

**Table 3.60: ConfidenceInterval**

<span id="page-109-7"></span>**[constr\_6830] Existence of [ConfidenceInterval](#page-109-0).[lowerBound](#page-109-2)** dFor each [ConfidenceInterval](#page-109-0), the attribute [lowerBound](#page-109-2) shall exist **[at the imposition](#page-17-2) [time associated with the concrete subclass of TimingDescrip-](#page-17-2)**

<span id="page-109-8"></span>**[constr\_6831] Existence of [ConfidenceInterval](#page-109-0).[propability](#page-109-3)** dFor each [Con](#page-109-0)[fidenceInterval](#page-109-0), the attribute [propability](#page-109-3) shall exist **[at the imposition](#page-17-2) [time associated with the concrete subclass of TimingDescrip-](#page-17-2)**

<span id="page-109-9"></span>**[constr\_6832] Existence of [ConfidenceInterval](#page-109-0).[upperBound](#page-109-4)** dFor each [ConfidenceInterval](#page-109-0), the attribute [upperBound](#page-109-4) shall exist **[at the imposition](#page-17-2)**

110 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**[the concrete subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

**[the concrete subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

MultidimensionalTime \* aggr The nth array element describes the minimum distance

**Tags:**

occurrences.

for the maximumDistance.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=10 xml.typeElement=false

consecutive event occurrences.

consecutive event occurrences.

of the confidence interval.

*Class* **ArbitraryEventTriggering**

<span id="page-109-0"></span>*Class* **ConfidenceInterval**

*Aggregated by* [ArbitraryEventTriggering](#page-108-2)[.confidenceInterval](#page-108-4)

*Attribute Type Mult. Kind Note*

*Base ARObject*

**[tionEvent](#page-17-2)**.c*()*

**[tionEvent](#page-17-2)**.c*()*

<span id="page-109-1"></span>minimum Distance

**[time associated with the concrete subclass of TimingDescrip-](#page-17-2)**

The Arbitrary Event Triggering is characterized by the following parameters:

illustrates the parameters of the [ArbitraryEventTriggering](#page-108-2).

In contrast to the [ConcretePatternEventTriggering](#page-101-2), this event triggering is not as strict to the occurrence of an event, but generally describes event occurrences.

These parameters are required ones and are described in the following. Figure [3.59](#page-110-2)

**Minimum Distance** The parameter [minimumDistance](#page-109-1) specifies the minimum dis-

**Maximum Distance** The parameter [maximumDistance](#page-108-3) specifies the maximum dis-

<span id="page-110-2"></span>**Figure 3.59: Parameters characterizing the Arbitrary Event Triggering**

<span id="page-110-1"></span>**[TPS\_TIMEX\_00004] [LatencyTimingConstraint](#page-112-0) specifies latency constraints**

that elapses between the occurrence of any two timing description events.c*[\(RS\\_-](#page-19-1)*

111 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*[TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00012,](#page-19-9) [RS\\_TIMEX\\_00015\)](#page-20-3)*

is used to specify the amount of time

tance between n subsequent event occurrences, and n = 2, 3, 4, ...

tance between n subsequent event occurrences, and n = 2, 3, 4, ...

**[tionEvent](#page-17-2)**.c*()*

• Minimum Distance

• Maximum Distance

<span id="page-110-0"></span>**3.6.2 LatencyTimingConstraint**

<span id="page-110-3"></span><sup>1</sup>A synonym for delay

dThe element [LatencyTimingConstraint](#page-112-0)[1](#page-110-3)

For example, this can be the time it takes for a packet of data on a bus network to get from one designated point to another, or the time it takes for a function/task to be

In the timing specification a [LatencyTimingConstraint](#page-112-0) is associated with one [TimingDescriptionEventChain](#page-276-1), and specifies the minimum and/or maximum time duration between the occurrence of the stimulus and the occurrence of the corresponding response of that chain. However, in multi-rate networks, data can get lost or get duplicated because of potential different producer and consumer periods. Data loss occurs, if the consumer's period is greater than the producer's period (undersampling). Accordingly, data duplication occurs, if the consumer's period is smaller than

<span id="page-111-0"></span>**Figure 3.60: Loss and duplication of data due to under- and oversampling.**

Considering under- and oversampling, two end-to-end latency semantics are of interest for automotive systems and can thus be expressed with the AUTOSAR timing extensions. These are the *age* of a certain response and the *reaction* to a certain stimulus.

The *data age timing constraint* is mainly important in control engineering, but may appear in all domains. Here the focus is from the response perspective rather than from the stimulus perspective. In other words, the assumption is that last is best, i.e., it is accepted/tolerated that a value is overwritten along the path from stimulus to response. When for example an actuator value is periodically updated, it is of importance that the corresponding input values are not too old. In this case the constrained time of

The *reaction time constraint* is utilized when the first reaction to a stimulus is of importance. This is usually the case in body electronics, but may also be the case in other domains. One example is the time it takes from a button is pressed to the light is switched on. Another example, from the chassis domain, is the time from the brake pedal is pressed until the brakes are activated. In both cases the constrained time of importance is the delay from a given stimulus to the first corresponding response.

112 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

importance is the delay from the latest stimulus to a given response.

the producer's period (oversampling). This is depicted in figure [3.60.](#page-111-0)

executed on a processor.

Identifiable Traceable TimingConstraint

LatencyTimingConstraint + latencyConstraintType: LatencyConstraintTypeEnum [0..1]

MultidimensionalTime

+minimum 0..1 +nominal 0..1

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*Class* **LatencyTimingConstraint**

«enumeration» LatencyConstraintTypeEnum

 reaction age

latency ConstraintType AUTOSAR CP R22-11

TimingDescription

TimingDescription

TimingDescriptionEventChain + isPipeliningPermitted: Boolean [0..1]

+segment 0..\*

+scope 0..1

+maximum 0..1 +stimulus 0..1 +response 0..1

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

<span id="page-112-0"></span>**Figure 3.61: Latency constraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint *Note* This constraint type restricts the time duration between the occurrence of the stimulus and the

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingConstraint](#page-275-2)*, *[Traceable](#page-278-3)*

<span id="page-112-2"></span>maximum MultidimensionalTime 0..1 aggr The maximum latency between the occurrence of the

<span id="page-112-3"></span>minimum MultidimensionalTime 0..1 aggr The minimum latency between the occurrence of the

<span id="page-112-4"></span>nominal MultidimensionalTime 0..1 aggr The nominal latency between the occurrence of the

**Table 3.61: LatencyTimingConstraint**

113 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

occurrence of the corresponding response of that chain.

response and the reaction to a certain stimulus.

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

the associated event chain is required.

*Attribute Type Mult. Kind Note*

<span id="page-112-1"></span>[LatencyConstraintType](#page-113-0)

[Enum](#page-113-0)

<span id="page-112-5"></span>scope [TimingDescriptionEvent](#page-276-1) [Chain](#page-276-1)

TimingDescriptionEvent

<span id="page-113-2"></span>**[constr\_6837] Existence of [LatencyTimingConstraint](#page-112-0).[latencyConstraint-](#page-112-1)[Type](#page-112-1)** dFor each [LatencyTimingConstraint](#page-112-0), the attribute [latencyConstraint-](#page-112-1)[Type](#page-112-1) shall exist **[at the imposition time associated with the concrete](#page-17-2)**

<span id="page-113-3"></span>**[constr\_6838] Existence of [LatencyTimingConstraint](#page-112-0).[maximum](#page-112-2)** dFor each [La](#page-112-0)[tencyTimingConstraint](#page-112-0), the attribute [maximum](#page-112-2) shall exist **[at the imposition](#page-17-2) [time associated with the concrete subclass of TimingDescrip-](#page-17-2)**

<span id="page-113-4"></span>**[constr\_6839] Existence of [LatencyTimingConstraint](#page-112-0).[minimum](#page-112-3)** dFor each [La](#page-112-0)[tencyTimingConstraint](#page-112-0), the attribute [minimum](#page-112-3) shall exist **[at the imposition](#page-17-2) [time associated with the concrete subclass of TimingDescrip-](#page-17-2)**

<span id="page-113-5"></span>**[constr\_6840] Existence of [LatencyTimingConstraint](#page-112-0).[nominal](#page-112-4)** dFor each [La](#page-112-0)[tencyTimingConstraint](#page-112-0), the attribute [nominal](#page-112-4) shall exist **[at the imposition](#page-17-2) [time associated with the concrete subclass of TimingDescrip-](#page-17-2)**

<span id="page-113-6"></span>**[constr\_6841] Existence of [LatencyTimingConstraint](#page-112-0).[scope](#page-112-5)** dFor each [LatencyTimingConstraint](#page-112-0), the reference in the role [scope](#page-112-5) shall exist at least once **[at the imposition time associated with the concrete](#page-17-2)**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint

age In this case, the latency constraint is seen from the perspective of the response event of the

<span id="page-113-1"></span>reaction In this case, the latency constraint is seen from the perspective of the stimulus event of the associated

**Table 3.62: LatencyConstraintTypeEnum**

The attributes [minimum](#page-112-3), [maximum](#page-112-2), and [nominal](#page-112-4) of a [LatencyTimingConstraint](#page-112-0) can be used to define a lower and upper bound, as well as a nominal value for the

• In systems without over- and under-sampling, *age* and *reaction* are the same. But timing constraints are implementation-independent. Thus, at specification time when the implementation is not necessarily known, the correct latency constraint

114 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The application of latency constraints leads to some interesting observations:

<span id="page-113-0"></span>associated event chain. Given a certain response event, the age interval of the latest stimulus is

event chain. Given a certain stimulus event, the reaction interval of the first response is constrained.

**[subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

**[subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

*Aggregated by* [LatencyTimingConstraint](#page-112-0)[.latencyConstraintType](#page-112-1)

*Note* This is used to describe the type of the latency timing constraint.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Enumeration* **LatencyConstraintTypeEnum**

constrained.

latency of the event chain in the scope.

semantics has to be specified.

*Literal Description*

**[tionEvent](#page-17-2)**.c*()*

**[tionEvent](#page-17-2)**.c*()*

**[tionEvent](#page-17-2)**.c*()*

• The minimum reaction and the minimum age latency of an event chain are always

Sometimes it is necessary to specify the age of data, when it arrives at a component on its required port with [SenderReceiverInterface](#page-266-0). If the sender of the data is known, a [TimingDescriptionEventChain](#page-276-1) can be defined from the sender to the receiver port and a [LatencyTimingConstraint](#page-112-0) with *age* semantic represents the specification of the data age. However, the actual sender of the data may be unknown. In this case the definition of a [TimingDescriptionEventChain](#page-276-1) is not possible.

<span id="page-114-1"></span>**[TPS\_TIMEX\_00005] [AgeConstraint](#page-115-0) to specify age constraints** dThe element [AgeConstraint](#page-115-0) is used to specify a minimum and maximum age that is tolerated when a variable data prototypes is received.c*[\(RS\\_TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00009\)](#page-19-5)*

Instead of an event chain, the scope of an age constraint is a [TDEventVariableDat](#page-57-1)[aPrototype](#page-57-1). Every time the scoped event occurs, the [VariableDataPrototype](#page-279-0)

At a later stage during the development, when the refined software architecture exposes the relation between the actual sender of the data and the receiver, an event chain between the sending and receiving point in time shall be defined and associated with a [LatencyTimingConstraint](#page-112-0) (see [3.6.2\)](#page-110-0) in order to refine the previous

Typically, the age constraint restricts the time interval between the physical creation of the original sensor data by the corresponding sensor hardware and the availability of

115 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

the data in the communication buffer (of the RTE) of the receiving SWC.

equal.

<span id="page-114-0"></span>**3.6.3 AgeConstraint**

shall have the specified data age.

defined age constraint.

TimingDescription

TimingDescriptionEvent

+scope 0..1

**Figure 3.62: Age constraint**

An [AgeConstraint](#page-115-0) can define a minimum and maximum age for the [VariableDat-](#page-279-0)

<span id="page-115-2"></span>**[constr\_4504] Restricted usage of [AgeConstraint](#page-115-0)** dAn [AgeConstraint](#page-115-0) shall only be defined for events of type [TimingDescriptionEvent](#page-275-0) associated with the

[aPrototype](#page-279-0) referenced by the [TDEventVariableDataPrototype](#page-57-1) scope.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::AgeConstraint

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingConstraint](#page-275-2)*, *[Traceable](#page-278-3)*

A minimum and a maximum age can be specified.

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

maximum MultidimensionalTime 0..1 aggr The maximum age. minimum MultidimensionalTime 0..1 aggr The minimum age.

*Attribute Type Mult. Kind Note*

<span id="page-115-1"></span>**3.6.4 SynchronizationTimingConstraint**

*Note* The AgeConstraint is used to impose a constraint on an Timing Description Event referenced by the

scope [TimingDescriptionEvent](#page-275-0) 0..1 ref The scope of an AgeConstraint is any TimingDescription

**Table 3.63: AgeConstraint**

The objective of synchronization in a distributed environment is to establish and maintain a consistent time base for the interaction between different subsystems, in order

116 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Event that indicates any receipt of data.

Identifiable Traceable

TimingConstraint

AgeConstraint

MultidimensionalTime

+maximum 0..1

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

+minimum 0..1

receipt and reading of data.c*()*

<span id="page-115-0"></span>scope.

*Class* **AgeConstraint**

to obtain correct runtime order and avoid unexpected race conditions. While mechanisms to establish synchronization need to be provided at the implementation level, the necessity for synchronization needs to be expressed at design level. For this purpose,

<span id="page-116-1"></span>**[TPS\_TIMEX\_00006] [SynchronizationTimingConstraint](#page-116-0) specifies synchronicity constraints** dThe element [SynchronizationTimingConstraint](#page-116-0) is used to specify a synchronization constraint among the occurrences of two or more timing description events.c*[\(RS\\_TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00007,](#page-19-10)*

A [SynchronizationTimingConstraint](#page-116-0) is imposed either on events [\(3.6.4.2\)](#page-120-0) or

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

*Note* This constraint is used to restrict the timing behavior of different, but correlated events or event chains,

stimuli, where the stimuli shall occur synchronously with respect to a predefined tolerance. In case of imposing a synchronization timing constraint on events the following two scenarios are

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingConstraint](#page-275-2)*, *[Traceable](#page-278-3)*

scopeEvent [TimingDescriptionEvent](#page-275-0) \* ref The events that are in the scope of the constraint.

**Table 3.64: SynchronizationTimingConstraint**

<span id="page-116-5"></span>**[constr\_6846] Existence of [SynchronizationTimingConstraint](#page-116-0).[synchro](#page-116-2)[nizationConstraintType](#page-116-2)** dFor each [SynchronizationTimingConstraint](#page-116-0), [t](#page-17-2)he attribute [synchronizationConstraintType](#page-116-2) shall exist **[at the imposition](#page-17-2)**

117 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-116-3"></span>tolerance MultidimensionalTime 0..1 aggr The maximum time interval, within which the

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

*Attribute Type Mult. Kind Note*

[EventOccurrenceKind](#page-117-0)

[SynchronizationType](#page-117-1)

Thereby, in case of imposing a synchronization timing constraint on events or event chains the following

1) [synchronizationConstraintType=responseSynchronization] Events: An arbitrary number of correlated events which play the role of responses shall occur synchronously with respect to a predefined tolerance. Event Chains: An arbitrary number of correlated event chains with a common stimulus, but different responses, where the responses shall occur synchronously with respect to a predefined tolerance. 2) [synchronizationConstraintType=stimulusSynchronization] Events: An arbitrary number of correlated events which play the role of stimuli shall occur synchronously with respect to a predefined tolerance. Event Chains: An arbitrary number of correlated event chains with a common response, but different

1) [eventOccurrenceKind=singleOccurrence] Any of the events shall occur only once in the given time

2) [eventOccurrenceKind=multipleOccurrences] Any of the events may occur more than once in the given time interval. In other words multiple occurrences of an event within the given time interval are permitted.

0..1 attr The specific occurrence kind of an event occurring within

\* ref The event chains that are in the scope of the constraint.

0..1 attr The specific type of this synchronization constraint.

synchronized events shall occur.

the given time interval.

synchronization constraints are used.

*[RS\\_TIMEX\\_00008,](#page-19-8) [RS\\_TIMEX\\_00017\)](#page-20-4)*

*Class* **SynchronizationTimingConstraint**

with regard to synchronization.

two scenarios are supported:

<span id="page-116-0"></span>Constraint

supported:

interval.

<span id="page-116-4"></span>[Enum](#page-117-0)

<span id="page-116-2"></span>[Enum](#page-117-1)

scope [TimingDescriptionEvent](#page-276-1) [Chain](#page-276-1)

event

OccurrenceKind

synchronization ConstraintType

on event chains [\(3.6.4.1\)](#page-118-0).

**[time associated with the concrete subclass of TimingDescrip-](#page-17-2)**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

Specifies that an event may occur more than once in a given time interval.

<span id="page-117-1"></span>**Table 3.65: EventOccurrenceKindEnum**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

<span id="page-117-2"></span>In case that the Synchronization Timing Constraint is specified for event chains, the response events of the associated event chains shall occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events shall occur synchronously with respect to the specified tolerance. All associated events represent the response events of a common stimulus event, even such a stimulus event is not known yet or not

<span id="page-117-3"></span>In case that the Synchronization Timing Constraint is specified for event chains, the stimulus events of the associated event chains shall occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events shall occur synchronously with respect to the specified tolerance. All associated events represent the stimulus events of a common response event, even such a response event is not known yet or not

*Note* This is used to describe the type of the synchronization timing constraint.

associated event chains shall have the same stimulus event.

associated event chains shall have the same response event.

**Table 3.66: SynchronizationTypeEnum**

<span id="page-117-4"></span>**[constr\_4522] [SynchronizationTimingConstraint](#page-116-0) shall either reference events or event chains** dThe [SynchronizationTimingConstraint](#page-116-0) shall either reference timing description events or timing description event chains, but not both at

118 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Aggregated by* [SynchronizationTimingConstraint](#page-116-0)[.synchronizationConstraintType](#page-116-2)

available in the scope of the model. **Tags:**atp.EnumerationLiteralIndex=0

available in the scope of the model. **Tags:**atp.EnumerationLiteralIndex=1

*Note* This is used to describe the type of the occurrence of an event within a given time interval.

**[subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

*Aggregated by* [SynchronizationTimingConstraint](#page-116-0)[.eventOccurrenceKind](#page-116-4)

**Tags:**atp.EnumerationLiteralIndex=0 singleOccurrence Specifies that an event shall occur only once in a given time interval. **Tags:**atp.EnumerationLiteralIndex=1

*Enumeration* **EventOccurrenceKindEnum**

*Enumeration* **SynchronizationTypeEnum**

Constraint

*Literal Description*

*Literal Description*

multiple Occurrences

response Synchronization

stimulus Synchronization

the same time.c*()*

<span id="page-117-0"></span>Constraint

<span id="page-117-5"></span>**[constr\_6847] Existence of [SynchronizationTimingConstraint](#page-116-0).[toler](#page-116-3)[ance](#page-116-3)** dFor each [SynchronizationTimingConstraint](#page-116-0), the attribute [toler](#page-116-3)[ance](#page-116-3) shall exist **[at the imposition time associated with the concrete](#page-17-2)**

**[tionEvent](#page-17-2)**.c*()*

<span id="page-118-0"></span>**3.6.4.1 SynchronizationTimingConstraint on Event Chains**

Identifiable Traceable TimingConstraint

SynchronizationTimingConstraint + eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum [0..1]

> MultidimensionalTime + cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

synchronization) they shall have the same stimulus event (fork).

**Figure 3.63: Synchronization Timing Constraint on Event Chains**

The purpose of the [SynchronizationTimingConstraint](#page-116-0) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. In the former case (stimulus synchronization) the referenced event chains shall have the same response event (join), or in the latter case (response

The [SynchronizationTimingConstraint](#page-116-0) is characterized by the following pa-

The parameters are described in the following and are illustrated in Figure [3.64](#page-119-0) and

**Tolerance** The parameter [tolerance](#page-116-3) specifies the time interval within which the ref-

**Event Occurrence Kind** The optional parameter [eventOccurrenceKind](#page-116-4) specifies

119 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

occur multiple times (multiple occurrences) in the given time interval.

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

whether the referenced events shall occur only once (single occurrence) or may

+tolerance 0..1

«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

rameters:

Figure [3.65.](#page-119-1)

• Tolerance

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

«enumeration» EventOccurrenceKindEnum singleOccurrence multipleOccurrences

AUTOSAR CP R22-11

TimingDescription

TimingDescriptionEventChain + isPipeliningPermitted: Boolean [0..1]

+scope 0..\*

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-116-2)

<span id="page-119-2"></span>**[constr\_4514] [SynchronizationTimingConstraint](#page-116-0) shall reference at least two event chains** dIn the case, that the [SynchronizationTimingConstraint](#page-116-0) is imposed on event chains then at least two (2) timing description event chains shall be

<span id="page-119-3"></span>**[constr\_4521] Specifying attribute [synchronizationConstraintType](#page-116-2)** dThe attribute [synchronizationConstraintType](#page-116-2) shall be specified if the [Synchroniza-](#page-116-0)

<span id="page-119-0"></span>**Figure 3.64: Parameters characterizing the Synchronization Timing Constraint imposed**

<span id="page-119-1"></span>**Figure 3.65: Parameters characterizing the Synchronization Timing Constraint imposed**

An example for synchronizing on *stimuli* of event chains would be an adaptive cruise control that expects data from different sensors, which shall be sampled (quasi) simul-

120 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[tionTimingConstraint](#page-116-0) is imposed on event chains.c*()*

**on the stimulus events of event chains.**

**on the response events of event chains.**

taneously with respect to a predefined tolerance.

referenced.c*()*

[straintType](#page-116-2) specifies whether the [SynchronizationTimingConstraint](#page-116-0) is imposed on the stimulus or response events of the referenced event chains.

An example for synchronizing on *responses* of event chains would be the blinking of different indicator lights, which shall occur (quasi) simultaneously with respect to a

As mentioned above, the purpose of the [SynchronizationTimingConstraint](#page-116-0) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. However, in some cases the complete event chains are not entirely known, or not available in the scope of the model, at the point in time the timing constraint shall be specified. For this purpose, the AUTOSAR Timing Extensions allow the specification of synchronization constraints on events. In this case, the events referenced by the constraint are related implicitly, because they have a common stimulus (in case of constraint type [responseSynchronization](#page-117-2) or a common response (in case of constraint type [stimulusSynchronization](#page-117-3) not known

At a later stage during the development, when the refined software architecture exposes the complete event chains (e.g. because the common stimulus gets known), the respective event chains shall be specified and associated with a [Synchronization-](#page-116-0)[TimingConstraint](#page-116-0) on event chains (see [3.6.4.1\)](#page-118-0) in order to refine the previously

**Figure 3.66: Synchronization Timing Constraint on Events**

121 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-120-0"></span>**3.6.4.2 SynchronizationTimingConstraint on Events**

yet, or not available in the scope of the model.

defined [SynchronizationTimingConstraint](#page-116-0) on events.

SynchronizationTimingConstraint

MultidimensionalTime + cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

+ eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum [0..1]

+tolerance 0..1

Identifiable Traceable TimingConstraint

predefined tolerance.

«enumeration» EventOccurrenceKindEnum

«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

 singleOccurrence multipleOccurrences AUTOSAR CP R22-11

TimingDescription

TimingDescriptionEvent

+scopeEvent

0..\*

The purpose of the [SynchronizationTimingConstraint](#page-116-0) is to impose a synchronization constraint among the occurrences of two or more events. The [Synchroniza-](#page-116-0)

[tionTimingConstraint](#page-116-0) is characterized by the following parameters:

The parameters are described in the following and are illustrated in Figure [3.67.](#page-121-0)

**Tolerance** The parameter [tolerance](#page-116-3) specifies the time interval within which the ref-

**Event Occurrence Kind** The parameter [eventOccurrenceKind](#page-116-4) specifies whether

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-116-2)

<span id="page-121-1"></span>**[constr\_4513] [SynchronizationTimingConstraint](#page-116-0) shall reference at least two events** dIn the case, that the [SynchronizationTimingConstraint](#page-116-0) is imposed on events then at least two (2) timing description events shall be referenced.c

<span id="page-121-2"></span>**[constr\_4520] Specifying attribute [synchronizationConstraintType](#page-116-2)** dThe attribute [synchronizationConstraintType](#page-116-2) shall be specified if the [Synchroniza-](#page-116-0)

<span id="page-121-0"></span>**Figure 3.67: Parameter characterizing the Synchronization Constraint**

122 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[nizationTimingConstraint](#page-116-0) have a common stimulus or response.

multiple times (multiple occurrences) in the given time interval.

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

the referenced events shall occur only once (single occurrence) or may occur

[straintType](#page-116-2) specifies whether the associated events of the [Synchro-](#page-116-0)

• Tolerance

*()*

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

[tionTimingConstraint](#page-116-0) is imposed on events.c*()*

<span id="page-122-1"></span>**3.6.5 SynchronizationPointConstraint**

by the [EOCExecutableEntityRefGroup](#page-128-0)s.

[cutableEntity](#page-247-0)s.c*[\(RS\\_TIMEX\\_00023\)](#page-20-5)*

<span id="page-122-0"></span>+targetEec 0..\*

+sourceEec 0..\*

EOCExecutableEntityRefAbstract EOCExecutableEntityRefGroup

*Class* **SynchronizationPointConstraint**

sourceEec [EOCExecutableEntity](#page-128-0) [RefGroup](#page-128-0)

targetEec [EOCExecutableEntity](#page-128-0) [RefGroup](#page-128-0)

The purpose of the execution order constraint is to specify an order of execution among a number of executable entities. The capabilities of the execution order constraint are not sufficient to *explicitly* express that the execution of one or more executable entities shall be started if and only if one or more other executable entities finished execution. In other words, one or more executable entities shall succeed the execution of one or more other executable entities when those executable entities have all finished their execution. In order to specify this behavior the [SynchronizationPointConstraint](#page-122-0) is used which specifies synchronization points between executable entities, referenced by their corresponding RTE or BSW events, or groups of executable entities specified

<span id="page-122-2"></span>**[TPS\_TIMEX\_00054] [SynchronizationPointConstraint](#page-122-0) explicitly specifies a synchronization point between executable entities** dThe element [Synchroniza](#page-122-0)[tionPointConstraint](#page-122-0) is used to specify synchronization points between [Exe-](#page-247-0)

SynchronizationPointConstraint

**Figure 3.68: Synchronization Point Constraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationPointConstraint *Note* This constraint is used to specify a synchronization point either between groups of executable entities or individual executable entities referenced via their corresponding RTE or BSW events.

sourceEvent [AbstractEvent](#page-229-0) \* ref The executable entities — referenced by their events —

targetEvent [AbstractEvent](#page-229-0) \* ref The executable entities — referenced by their events —

**Table 3.67: SynchronizationPointConstraint**

Note that the element [SynchronizationTimingConstraint](#page-116-0) is also related to synchronization, but this element imposes *temporal* constraints on the occurrence of events, like the occurrence of activation, start and termination of an executable entity. For example, a number of executable entities shall terminate and a number of

123 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

point.

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingConstraint](#page-275-2)*, *[Traceable](#page-278-3)*

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

*Attribute Type Mult. Kind Note*

TimingConstraint

AUTOSAR CP R22-11

Identifiable

AbstractEvent

+targetEvent 0..\*

\* ref The source executable entities cluster containing the

\* ref The target executable entities cluster containing the

synchronization point.

synchronization point.

executable entities that shall finish execution before the

that shall finish execution before the synchronization

executable entities that shall start execution after the

that shall start execution after the synchronization point.

+sourceEvent 0..\*

executable entities shall start within a given time interval. But it is not possible to specify that the executable entities shall terminate in this time interval *before* the executable entities start in this time interval. Therefore, this capability is not sufficient to express a

Indeed, it is possible to combine the two constraints, [SynchronizationPointCon](#page-122-0)[straint](#page-122-0) and [SynchronizationTimingConstraint](#page-116-0) in order to specify that a synchronization point between a number of executable entities is mandatory and these

<span id="page-123-1"></span>**[TPS\_TIMEX\_00015] [OffsetTimingConstraint](#page-124-0) specifies offset between occurrences of events** dThe element [OffsetTimingConstraint](#page-124-0) is used to specify an offset between the occurrences of two timing description events.c*[\(RS\\_TIMEX\\_00001,](#page-19-1)*

An [OffsetTimingConstraint](#page-124-0) bounds the time offset between the occurrence of two timing events, without requiring a direct functional dependency between the source

This constraint type is frequently used in combination with the timing event [TDE](#page-73-2)[ventCycleStart](#page-73-2) as source. In this case, the target event (e.g. the start of a [RunnableEntity](#page-262-0)) is in most of the cases functional independent from the the source

**Figure 3.69: Offset Timing Constraint**

124 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+source 0..1

+target 0..1

executable entities shall terminate and start within a given time interval.

synchronization point.

and the target.

event.

<span id="page-123-0"></span>**3.6.6 OffsetTimingConstraint**

*[RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00008\)](#page-19-8)*

OffsetTimingConstraint

Identifiable Traceable TimingConstraint

MultidimensionalTime

+maximum 0..1

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

+minimum 0..1

AUTOSAR CP R22-11

TimingDescription

TimingDescriptionEvent

*Class* **OffsetTimingConstraint**

**[tionEvent](#page-17-2)**.c*()*

**[tionEvent](#page-17-2)**.c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::OffsetConstraint

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingConstraint](#page-275-2)*, *[Traceable](#page-278-3)*

<span id="page-124-3"></span>maximum MultidimensionalTime 0..1 aggr The maximum offset the target event occurs relatively

<span id="page-124-4"></span>minimum MultidimensionalTime 0..1 aggr The mimum offset the target event occurs relatively after

<span id="page-124-6"></span>target [TimingDescriptionEvent](#page-275-0) 0..1 ref The timing event which is expected to occur timely after

**Table 3.68: OffsetTimingConstraint**

<span id="page-124-7"></span>**[constr\_6842] Existence of [OffsetTimingConstraint](#page-124-0).[maximum](#page-124-3)** dFor each [Off](#page-124-0)[setTimingConstraint](#page-124-0), the attribute [maximum](#page-124-3) shall exist **[at the imposition](#page-17-2) [time associated with the concrete subclass of TimingDescrip-](#page-17-2)**

<span id="page-124-8"></span>**[constr\_6843] Existence of [OffsetTimingConstraint](#page-124-0).[minimum](#page-124-4)** dFor each [Off](#page-124-0)[setTimingConstraint](#page-124-0), the attribute [minimum](#page-124-4) shall exist **[at the imposition](#page-17-2) [time associated with the concrete subclass of TimingDescrip-](#page-17-2)**

<span id="page-124-9"></span>**[constr\_6844] Existence of [OffsetTimingConstraint](#page-124-0).[source](#page-124-5)** dFor each [OffsetTimingConstraint](#page-124-0), the reference in the role [source](#page-124-5) shall exist at least once **[at the imposition time associated with the concrete](#page-17-2)**

<span id="page-124-10"></span>**[constr\_6845] Existence of [OffsetTimingConstraint](#page-124-0).[target](#page-124-6)** dFor each [OffsetTimingConstraint](#page-124-0), the reference in the role [target](#page-124-6) shall exist at least once **[at the imposition time associated with the concrete](#page-17-2)**

<span id="page-124-2"></span>**[TPS\_TIMEX\_00007] [ExecutionOrderConstraint](#page-127-0) specifies sequence of executing executable entities** dThe element [ExecutionOrderConstraint](#page-127-0) is used to

125 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-124-5"></span>source [TimingDescriptionEvent](#page-275-0) 0..1 ref The timing event that the target event is to be

<span id="page-124-0"></span>dependency between the source and the target.

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

be followed by a target event occurrence.

source and target event.

*Attribute Type Mult. Kind Note*

**[subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

**[subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

<span id="page-124-1"></span>**3.6.7 ExecutionOrderConstraint**

*Note* Bounds the time offset between the occurrence of two timing events, without requiring a direct functional

If the target event occurs, it is expected to occur earliest with the minimum, and latest with the maximum offset relatively after the occurrence of the source event. Note: not every source event occurrence shall

In contrast to LatencyTimingConstraint, there shall not necessarily be a causal dependency between the

after the occurrence of the source event.

**Tags:**xml.sequenceOffset=20

synchronized with.

the source event.

the occurrence of the source event. **Tags:**xml.sequenceOffset=10

«enumeration» ExecutionOrderConstraintTypeEnum

 ordinaryEOC hierarchicalEOC repetitiveEOC

+directSuccessor 0..\*

specify the order of execution of a number of [ExecutableEntity](#page-247-0)s.c*[\(RS\\_TIMEX\\_-](#page-19-1)*

An [ExecutionOrderConstraint](#page-127-0) can be used in any of the timing views specified by the AUTOSAR Timing Extensions, as long as the [ExecutableEntity](#page-247-0)s and/or the [AbstractEvent](#page-229-0)s to be referenced are available in other AUTOSAR models, namely the Software Component Description and the Basic Software Module Description.

> Identifiable Traceable TimingConstraint

ExecutionOrderConstraint + executionOrderConstraintType: ExecutionOrderConstraintTypeEnum [0..1]

EOCExecutableEntityRefAbstract

+orderedElement 0..\*

EOCExecutableEntityRef

ExecutableEntity

**Figure 3.70: Specification of execution order constraints using Executable Entities.**

126 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+executable 0..1

BswModuleEntity

Identifiable

«instanceRef» +component

0..1

+component 0..1

AtpStructureElement RunnableEntity

Identifiable

+ ignoreOrderAllowed: Boolean [0..1] + isEvent: Boolean [0..1]

+nestedElement

0..\*

+successor 0..\*

0..\* {ordered} +successor

+ permitMultipleReferencesToEE: Boolean [0..1]

*[00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00014\)](#page-20-6)*

EOCExecutableEntityRefGroup + maxCycles: Integer [0..1] + maxSlots: Integer [0..1]

+triggeringEvent 0..1

TimingDescriptionEvent

TimingDescription

Implementation

+bswModuleInstance

0..1

BswImplementation

AUTOSAR CP R22-11

AtpInstanceRef

«atpDerived»

+base 0..1

{redefines atpBase}

AtpPrototype

SwComponentType

ComponentInCompositionInstanceRef

0..\* {ordered, subsets atpContextElement}

SwComponentPrototype

+contextComponent

CompositionSwComponentType

+baseComposition 0..1

«enumeration» ExecutionOrderConstraintTypeEnum

 ordinaryEOC hierarchicalEOC repetitiveEOC

+directSuccessor 0..\*

ExecutionOrderConstraint + executionOrderConstraintType: ExecutionOrderConstraintTypeEnum [0..1]

Identifiable Traceable TimingConstraint

EOCExecutableEntityRefAbstract

+orderedElement 0..\*

Identifiable

EOCEventRef

AbstractEvent

**Figure 3.71: Specification of execution order constraints using RTE and BSW events.**

127 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+event 0..1

AtpStructureElement RTEEvent

«instanceRef»

+component

+component 0..1

0..1

+startOnEvent

0..1

Identifiable

+ ignoreOrderAllowed: Boolean [0..1] + isEvent: Boolean [0..1]

+successor

+nestedElement

0..\* {ordered}

+bswModuleInstance

0..1

0..\*

+successor 0..\*

BswEvent

EOCExecutableEntityRefGroup + maxCycles: Integer [0..1] + maxSlots: Integer [0..1]

+triggeringEvent 0..1

TimingDescriptionEvent

TimingDescription

ExecutableEntity BswModuleEntity

+startsOnEvent

0..1

Implementation BswImplementation

+ permitMultipleReferencesToEE: Boolean [0..1]

AUTOSAR CP R22-11

AtpInstanceRef

AtpPrototype

SwComponentType

{redefines atpBase}

ComponentInCompositionInstanceRef

«atpDerived»

+base 0..1

0..\* {ordered, subsets atpContextElement}

SwComponentPrototype

+contextComponent

CompositionSwComponentType

+baseComposition 0..1

AtpStructureElement ExecutableEntity RunnableEntity

*Class* **ExecutionOrderConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint *Note* This constraint is used to restrict the order of execution for a set of ExecutableEntities. The Execution

> The various scopes for ExecutionOrderConstraint are described below. Generally, each ExecutionOrder Constraint has a scope of software components and can reference all executable entities available in the corresponding internal behavior (RunnableEntity and BswModuleEntity) either directly or by the events

> On VFB level an ExecutionOrderConstraint can be specified for RunnableEntities part of the composition hierarchy referenced by the VfbTiming. The ExecutionOrderConstraint is aggregated by the VfbTiming. On SW-C level an ExecutionOrderConstraint can be specified for RunnableEntities part of the Internal Behavior referenced by the SwcTiming. The ExecutionOrderConstraint is aggregated by the SwcTiming.

On System level an ExecutionOrderConstraint can be specified for RunnableEntities part of the composition hierarchy of the system referenced by the SystemTiming. The ExecutionOrderConstraint is

On BSW Module level, an ExectionOrderConstraint can be specified for BswModuleEntities part of an BswInternalBehavior referenced by the BswModuleTiming. The ExecutionOrderConstraint is aggregated

[Boolean](#page-231-1) 0..1 attr Controls whether the order of execution specified by this

[Boolean](#page-231-1) 0..1 attr Indicates that the ExecutionOrderConstraints permits that

respected (FALSE).

and/or BSW Events (TRUE).

0..1 ref Specifies the composition SW-C type playing the role of a

scope of the Execution Order Constraint.

0..1 attr Specifies the specific type of ExecutionOrderConstraint.

\* aggr This aggregation represents an unordered collection of

or only once (FALSE) in the constraint.

SW-C containing further SW-Cs and represents the

constraint can be intentionally ignored (TRUE), or shall be

referring to Executable Entities (FALSE) or only to RTE

references to RunnableEntities which shall be considered in the ExecutionOrderConstraint. The role does not imply that the collection of references itself shall be ordered.

an Executable Entity is referenced multiple times (TRUE)

On ECU level an ExecutionOrderConstraint can be specified for all ExecutableEntities and Events available via the EcucValueCollection, covering ECU Extract and BSW Module Configuration, referenced

by the EcuTiming. The ExecutionOrderConstraint is aggregated by the EcuTiming.

<span id="page-127-3"></span>isEvent [Boolean](#page-231-1) 0..1 attr Indicates whether the ExecutionOrderConstraint is only

**Table 3.69: ExecutionOrderConstraint**

<span id="page-127-6"></span>**[constr\_6833] Existence of [ExecutionOrderConstraint](#page-127-0).[orderedElement](#page-127-1)** dFor each [ExecutionOrderConstraint](#page-127-0), the attribute [orderedElement](#page-127-1) shall exist at least once **[at the imposition time associated with the concrete](#page-17-2)**

128 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingConstraint](#page-275-2)*, *[Traceable](#page-278-3)*

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

<span id="page-127-0"></span>OrderConstraint can be used in any timing view.

aggregated by the SystemTiming.

*Attribute Type Mult. Kind Note*

**[subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

[CompositionSw](#page-243-1) [ComponentType](#page-243-1)

<span id="page-127-2"></span>[ExecutionOrder](#page-128-1) [ConstraintTypeEnum](#page-128-1)

orderedElement [EOCExecutableEntity](#page-128-2)

<span id="page-127-1"></span>[RefAbstract](#page-128-2)

base Composition

executionOrder ConstraintType

<span id="page-127-5"></span>ignoreOrder Allowed

permitMultiple ReferencesTo

<span id="page-127-4"></span>EE

by the BswModuleTiming.

activating respectively starting them (RteEvent and BswEvent).

*Enumeration* **ExecutionOrderConstraintTypeEnum**

*Literal Description*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint

hierarchicalEOC Specifies that the Execution Order Constraint specifies a hierarchical execution order constraint.

ordinaryEOC Specifies that the Execution Order Constraint specifies an ordinary execution order constraint.

repetitiveEOC Specifies that the Execution Order Constraint specifies a repetitive execution order constraint.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint *Note* This is the abstractions for Execution Order Constraint Executable Entity References (leaves) and Execution Order Constraint Executable Entity Reference Groups (composites).

<span id="page-128-2"></span>**Table 3.70: ExecutionOrderConstraintTypeEnum**

**Table 3.71: EOCExecutableEntityRefAbstract**

References (leaves) and/or further Execution Order Constraint Executable Entity Reference Groups

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint *Note* This is used to specify a group (composite) consisting of Execution Order Constraint Executable Entity

*Base ARObject*, *[EOCExecutableEntityRefAbstract](#page-128-2)*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

<span id="page-128-5"></span>maxCycles Integer 0..1 attr In case of a Repetitive Execution Order Constraint this

<span id="page-128-6"></span>maxSlots Integer 0..1 attr In case of a Repetitive Execution Order Constraint this

5

129 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-128-0"></span>\* ref The direct successor of an executable entity or a group of

\* ref This association references the TimingDescriptionEvent

entities in the group are assigned to.

Order Constraint is considering.

\* ref This association is used to establish hierarchies of EOCEER Groups and References.

of executable entities.

\* ref The logical successor of an executable entity or a group

Chain that plays the role of a LET interval the executable

attribute specifies the number of cycles the Execution

attribute specifies the number of slots every cycle of the

Execution Order Constraint is consisting of.

executable entities.

*Note* This is used to describe the specific type of the ExecutionOrderConstraint.

*Aggregated by* [ExecutionOrderConstraint.](#page-127-0)[executionOrderConstraintType](#page-127-2)

<span id="page-128-1"></span>**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Subclasses* [EOCEventRef,](#page-129-0) [EOCExecutableEntityRef,](#page-129-1) [EOCExecutableEntityRefGroup](#page-128-0)

*Class EOCExecutableEntityRefAbstract* (abstract)

*Aggregated by* [ExecutionOrderConstraint](#page-127-0)[.orderedElement](#page-127-1)

directSuccessor [EOCExecutableEntity](#page-128-2)

<span id="page-128-4"></span>[RefAbstract](#page-128-2)

*Class* **EOCExecutableEntityRefGroup**

(composite).

<span id="page-128-7"></span>letInterval [TimingDescriptionEvent](#page-276-1) [Chain](#page-276-1)

successor [EOCExecutableEntity](#page-128-2)

[RefAbstract](#page-128-2)

nestedElement (ordered)

*Aggregated by* [ExecutionOrderConstraint](#page-127-0)[.orderedElement](#page-127-1)

<span id="page-128-3"></span>[EOCExecutableEntity](#page-128-2) [RefAbstract](#page-128-2)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

association references the timing description event

triggering every cycle.

4

**Table 3.72: EOCExecutableEntityRefGroup**

<span id="page-129-5"></span>**[constr\_6834] Existence of [EOCExecutableEntityRefGroup](#page-128-0).[nestedElement](#page-128-3)** dFor each [EOCExecutableEntityRefGroup](#page-128-0), the reference in the role [nestedEle](#page-128-3)[ment](#page-128-3) shall exist at least once **[at the imposition time associated with](#page-17-2)**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint

*Base ARObject*, *[EOCExecutableEntityRefAbstract](#page-128-2)*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

executable [ExecutableEntity](#page-247-0) 0..1 ref The ExecutableEntity whose execution order is restricted

<span id="page-129-0"></span>**Table 3.73: EOCExecutableEntityRef**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint

event [AbstractEvent](#page-229-0) 0..1 ref The AbstractEvent (event) whose execution order is

**Table 3.74: EOCEventRef**

130 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Base ARObject*, *[EOCExecutableEntityRefAbstract](#page-128-2)*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

<span id="page-129-1"></span>If the ExecutionOrderConstraint is defined on VFB, System or ECU level, a reference to the Sw ComponentPrototype, via the ComponentInCompositionInstanceRef, the referenced ExecutableEntity

[BswImplementation](#page-231-0) 0..1 ref Specifies the BSW module instance the BSW module

entity belongs to.

SW-C prototype.

by the contraint.

of executable entities.

[InstanceRef](#page-243-0)

[BswImplementation](#page-231-0) 0..1 ref Specifies the BSW module instance the BSW event is related to.

SW-C prototype.

restricted by the contraint.

of executable entities.

[InstanceRef](#page-243-0)

0..1 iref This association references the specific instance of the

\* ref The logical successor of an executable entity or a group

0..1 iref This association references the specific instance of the

\* ref The logical successor of an executable entity or a group

**InstanceRef implemented by:**[ComponentInComposition](#page-243-0)

**InstanceRef implemented by:**[ComponentInComposition](#page-243-0)

**[the concrete subclass of TimingDescriptionEvent](#page-17-2)**.c*()*

belongs to, shall be provided as context information.

*Note* This is used to define a reference to an ExecutableEntity

*Aggregated by* [ExecutionOrderConstraint](#page-127-0)[.orderedElement](#page-127-1)

*Attribute Type Mult. Kind Note*

*Note* This is used to define a reference to an RTE or BSW Event.

*Aggregated by* [ExecutionOrderConstraint](#page-127-0)[.orderedElement](#page-127-1)

*Attribute Type Mult. Kind Note*

<span id="page-129-2"></span>triggeringEvent [TimingDescriptionEvent](#page-275-0) 0..1 ref In case of a Repetitive Execution Order Constraint this

*Class* **EOCExecutableEntityRefGroup**

*Class* **EOCExecutableEntityRef**

bswModule Instance

bswModule Instance

component [SwComponent](#page-267-1)

successor [EOCExecutableEntity](#page-128-2)

*Class* **EOCEventRef**

component [SwComponent](#page-267-1)

successor [EOCExecutableEntity](#page-128-2)

<span id="page-129-3"></span>[Prototype](#page-267-1)

[RefAbstract](#page-128-2)

<span id="page-129-4"></span>[Prototype](#page-267-1)

[RefAbstract](#page-128-2)

<span id="page-130-0"></span>**[TPS\_TIMEX\_00038] Purpose of [EOCExecutableEntityRefAbstract](#page-128-2)** dThe element [EOCExecutableEntityRefAbstract](#page-128-2) is an abstract class that represents *both* primitives [EOCExecutableEntityRef](#page-129-1)/[EOCEventRef](#page-129-0) and their composites [EOCEx](#page-128-0)[ecutableEntityRefGroup](#page-128-0). Essentially, it is used to compose [EOCExecutableEn](#page-128-0)[tityRefGroup](#page-128-0)s, [EOCExecutableEntityRef](#page-129-1)s and [EOCEventRef](#page-129-0)s into tree structures to represent part-whole hierarchies.c*[\(RS\\_TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6)*

<span id="page-130-3"></span>**[TPS\_TIMEX\_00047] Purpose of [ExecutionOrderConstraintTypeEnum](#page-128-1)** dThe element [ExecutionOrderConstraintTypeEnum](#page-128-1) is used to specify the type of the execution order constraint and indicates whether it is an *ordinary*, *hierarchical*, or *repet-*

<span id="page-130-1"></span>**[TPS\_TIMEX\_00041] Purpose of [EOCExecutableEntityRefGroup](#page-128-0)** dThe element [EOCExecutableEntityRefGroup](#page-128-0) is used to define composites of [EOCEx](#page-128-0)[ecutableEntityRefGroup](#page-128-0)s, [EOCExecutableEntityRef](#page-129-1)s and [EOCEventRef](#page-129-0)s.c

<span id="page-130-2"></span>**[TPS\_TIMEX\_00046] Purpose of [EOCExecutableEntityRef](#page-129-1)** dThe element [EO-](#page-129-1)[CExecutableEntityRef](#page-129-1) is used to reference executable entities ([ExecutableEn](#page-247-0)[tity](#page-247-0)) which shall be executed in a specific order.c*[\(RS\\_TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_-](#page-19-6)*

<span id="page-130-4"></span>**[TPS\_TIMEX\_00048]Purpose of [EOCEventRef](#page-129-0)** dThe element [EOCEventRef](#page-129-0) is used to reference [RTEEvent](#page-260-2)s and [BswEvent](#page-231-2)s in order to specify an execution order of executable entities.c*[\(RS\\_TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00014\)](#page-20-6)*

The elements described above can be used for creating different patterns of Execution Order Constraints for various purposes. These patterns are described in the following

<span id="page-130-5"></span>**[constr\_4525] Precedence of successor relationships successor and [direct-](#page-128-4)[Successor](#page-128-4)** dThe successor relationships successor and [directSuccessor](#page-128-4) take always precedence over the ordered multiplicity of the association [nestedEle-](#page-128-3)

<span id="page-130-6"></span>**[constr\_4532] Successor relationship is not self-referencing** dThe target and source of the successor relationships successor and [directSuccessor](#page-128-4) shall not be the same. In other words an [EOCExecutableEntityRef](#page-129-1) and [EOCExe](#page-128-0)[cutableEntityRefGroup](#page-128-0) shall not reference itself as its logical or direct successor.c

<span id="page-130-7"></span>**[constr\_4533] Maximum number of successor relationships** dThe maximum number of successor relationships, namely successor or [directSuccessor](#page-128-4), between two [EOCExecutableEntityRef](#page-129-1)s, between two [EOCEventRef](#page-129-0)s, between two [EO-](#page-128-0)[CExecutableEntityRefGroup](#page-128-0)s, between an [EOCExecutableEntityRef](#page-129-1) and an [EOCExecutableEntityRefGroup](#page-128-0), or between an [EOCEventRef](#page-129-0) and an [EOCExe-](#page-128-0)

131 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

subsections. The constraints listed below applied to all of these patterns.

*itive* one.c*[\(RS\\_TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00014\)](#page-20-6)*

*[\(RS\\_TIMEX\\_00001,](#page-19-1) [RS\\_TIMEX\\_00002,](#page-19-6) [RS\\_TIMEX\\_00014\)](#page-20-6)*

*[RS\\_TIMEX\\_00014\)](#page-20-6)*

*[00002,](#page-19-6) [RS\\_TIMEX\\_00014\)](#page-20-6)*

[cutableEntityRefGroup](#page-128-0) is one (1).c*()*

[ment](#page-128-3).c*()*

*()*

<span id="page-131-3"></span>**[constr\_4534] Maximum number of [directSuccessor](#page-128-4) relationships** dThe number of [directSuccessor](#page-128-4) relationships of an [EOCExecutableEntityRef](#page-129-1), an [EO-](#page-129-0)[CEventRef](#page-129-0), or an [EOCExecutableEntityRefGroup](#page-128-0) shall not exceed the number

<span id="page-131-4"></span>**[constr\_4536] Compatible recurrence of any [ExecutableEntity](#page-247-0)** dIn an [Exe](#page-127-0)[cutionOrderConstraint](#page-127-0) the [ExecutableEntity](#page-247-0)s, referenced by all [EOCExe](#page-129-1)[cutableEntityRef](#page-129-1)s respectively all [EOCEventRef](#page-129-0)s, shall be compatible with re-

<span id="page-131-5"></span>**[constr\_4537] References among elements in an [ExecutionOrderCon](#page-127-0)[straint](#page-127-0)** dAn [EOCExecutableEntityRef](#page-129-1) respectively [EOCEventRef](#page-129-0) or an [EO-](#page-128-0)[CExecutableEntityRefGroup](#page-128-0) shall reference only [EOCExecutableEntityRef](#page-129-1)s, respectively all [EOCEventRef](#page-129-0)s, or [EOCExecutableEntityRefGroup](#page-128-0)s which are

<span id="page-131-1"></span>**[constr\_4545] Referring either [ExecutableEntity](#page-247-0)s or [AbstractEvent](#page-229-0)s** dAn [ExecutionOrderConstraint](#page-127-0) shall contain either only [EOCExecutableEnti](#page-129-1)[tyRef](#page-129-1) or only [EOCEventRef](#page-129-0), but not both. In the former case [ExecutableEntity](#page-247-0)s

<span id="page-131-2"></span>**[constr\_4546] Setting the attribute [isEvent](#page-127-3)** dThe value of the attribute [isEvent](#page-127-3) shall be set to "TRUE" if and only if the execution order constraint refers to events only (refer to [\[constr\\_4545\]](#page-131-1)). The value of the attribute [isEvent](#page-127-3) shall be set to "FALSE" if and only if the execution order constraint refers to executable entities only (refer to

<span id="page-131-6"></span>**[constr\_4547] Setting the attribute [permitMultipleReferencesToEE](#page-127-4)** dThe value of the attribute [permitMultipleReferencesToEE](#page-127-4) shall be specified if and only if the value of the attribute [isEvent](#page-127-3) (refer to [\[constr\\_4546\]](#page-131-2)) is set to "FALSE". In other words specifying whether an executable entity is permitted to be referenced more than once in an execution order constraint is only allowed in case of an execution order

The *Ordinary* Execution Order Constraint is used to specify an order of execution of executable entities. As sketched in Figure [3.72](#page-132-0) the execution order constraint contains a number of execution entity references which reference the executable entities the execution order is imposed on. The associations successor and [directSucces](#page-128-4)[sor](#page-128-4) are used to specify the type of successor relationship and enforce the order of

132 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

are referenced and in the latter case [AbstractEvent](#page-229-0)s are referenced.c*()*

of independent execution units available in a system.c*()*

part of the same [ExecutionOrderConstraint](#page-127-0).c*()*

constraint referring to executable entities only.c*()*

<span id="page-131-0"></span>**3.6.7.1 Ordinary Execution Order Constraint**

gard to their recurrence.c*()*

[\[constr\\_4545\]](#page-131-1)).c*()*

execution.

<span id="page-132-0"></span>**Figure 3.72: Example of an Ordinary Execution Order Constraint**

In Figure [3.73](#page-132-1) the execution order constraint contains a number of event references which reference the specific events—RTE events or BSW events—the execution order

<span id="page-132-1"></span>**Figure 3.73: Example of an Ordinary Execution Order Constraint referencing events—**

<span id="page-132-2"></span>**[constr\_4541] [EOCExecutableEntityRef](#page-129-1) shall reference [ExecutableEntity](#page-247-0) in Ordinary Execution Order Constraint** dIn an Ordinary Execution Order Constraint

<span id="page-132-3"></span>**[constr\_4548] [EOCEventRef](#page-129-0) shall reference [AbstractEvent](#page-229-0) in Ordinary Execution Order Constraint** dIn an Ordinary Execution Order Constraint all [EOCEventRef](#page-129-0)s

133 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

all [EOCExecutableEntityRef](#page-129-1)s shall reference an [ExecutableEntity](#page-247-0).c*()*

is imposed on.

**RTE Events or BSW Events**

shall reference an [AbstractEvent](#page-229-0).c*()*

<span id="page-133-0"></span>**3.6.7.2 Hierarchical Execution Order Constraint**

The *Hierarchical* Execution Order Constraint is used to specify an order of execution of executable entities using the capability of creating groups of executable entities. In other words, it enables to specify tree-like structures of executable entity references respectively event references and executable entity reference groups. As sketched in Figure [3.74](#page-133-1) the execution order constraint contains a number of execution entity references and one executable entity reference group, which in turn references a number of executable entity references referencing executable entities. The associations successor and [directSuccessor](#page-128-4) between these references and the group are used

to specify the type of successor relationship and enforce the order of execution.

<span id="page-133-1"></span>**Figure 3.74: Example of a Hierarchical Execution Order Constraint**

The following constraints shall be considered when creating Hierarchical Execution

<span id="page-133-2"></span>**[constr\_4523] Specifying attributes [maxCycles](#page-128-5) and [maxSlots](#page-128-6)** dThe optional attributes [maxCycles](#page-128-5) and [maxSlots](#page-128-6) shall never be specified in any element [EOCEx](#page-128-0)[ecutableEntityRefGroup](#page-128-0) that is part of a hierarchical execution order constraint.c

<span id="page-133-3"></span>**[constr\_4524] Referencing [TimingDescriptionEvent](#page-275-0)** dAny element [EOCExe](#page-128-0)[cutableEntityRefGroup](#page-128-0) that is part of a hierarchical execution order constraint shall not reference any timing description event [TimingDescriptionEvent](#page-275-0).c*()*

<span id="page-133-4"></span>**[constr\_4538] Hierarchical Execution Order Constraint: [EOCExecutableEnti](#page-129-1)[tyRef](#page-129-1), [EOCEventRef](#page-129-0), and [EOCExecutableEntityRefGroup](#page-128-0) shall be target or**

134 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Order Constraints:

*()*

**source of a successor relationship** dIn a given Hierarchical Execution Order Constraint, each [EOCExecutableEntityRef](#page-129-1), [EOCEventRef](#page-129-0), and [EOCExecutableEn](#page-128-0)[tityRefGroup](#page-128-0) which is not part of an [EOCExecutableEntityRefGroup](#page-128-0) shall be

<span id="page-134-1"></span>**[constr\_4542] [EOCExecutableEntityRef](#page-129-1) shall reference [ExecutableEntity](#page-247-0) in Hierarchical Execution Order Constraint** dIn an Hierarchical Execution Order Constraint all [EOCExecutableEntityRef](#page-129-1)s shall reference an [ExecutableEntity](#page-247-0).c*()*

<span id="page-134-2"></span>**[constr\_4549] [EOCEventRef](#page-129-0) shall reference [AbstractEvent](#page-229-0) in Hierarchical Execution Order Constraint** dIn an Hierarchical Execution Order Constraint all [EOCEven-](#page-129-0)

<span id="page-134-3"></span>**[constr\_4550] A Hierarchical Execution Order Constraint shall have an unambiguous root [EOCExecutableEntityRefGroup](#page-128-0)** dA Hierarchical Execution Order Constraint may contain multiple [orderedElement](#page-127-1)s, which may be any combination of any number of [EOCExecutableEntityRef](#page-129-1)s respectively [EOCEventRef](#page-129-0)s and [EO-](#page-128-0)[CExecutableEntityRefGroup](#page-128-0)s. Among these needs to be exactly one [EOCExe](#page-128-0)[cutableEntityRefGroup](#page-128-0) being neither target nor source of any successor or [directSuccessor](#page-128-4) relationship. This [EOCExecutableEntityRefGroup](#page-128-0) is the *root*

The *Repetitive* Execution Order Constraint is used to specify *varying* execution order constraints depending on subsequent occurrences of a specific event. This enables one to specify that specific execution order constraints are imposed on a given number of executable entities whenever the particular timing description event occurs. For example, if the event A occurs the first time then the executable entities one (1), two (2) and three (3) shall be executed in this given order; if the event occurs the second time then the executable entities one (1), four (4) and five (5) shall be executed in this given order. And if the event A occurs a third time then the executable entities one (1), two (2) and three (3) shall be executed in this order again. And if the event A occurs a fourth time then the executable entities one (1), four (4) and five (5) shall be executed in this given order; and so forth. The occurrences of the specified event are called *cycles* and the order of the executable entities within a cycle is arranged by *slots*.

As sketched in Figure [3.75](#page-135-0) the Repetitive Execution Order Constraints follows a spe-

135 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

target or source of at least one successor relationship.c*()*

[tRef](#page-129-0)s shall reference an [AbstractEvent](#page-229-0).c*()*

of the Hierarchical Execution Order Constraint.c*()*

<span id="page-134-0"></span>**3.6.7.3 Repetitive Execution Order Constraint**

cific pattern.

<span id="page-135-0"></span>**Figure 3.75: Example of a Repetitive Execution Order Constraint**

The Repetitive Execution Order Constraint follows the pattern of the Hierarchical Execution Order Constraint, but some restrictions apply to the use and structure of groups of executable entity references. The execution order constraint consist of one group of executable entity references, called the *root* group, which references only other groups of executable entity references. And these groups in turn reference executable entity references respectively event references which eventually reference the specific executable entities respectively events. The *root* group specifies the maximum number of cycles [maxCycles](#page-128-5) and the maximum number of slots [maxSlots](#page-128-6). The maximum number of cycles specifies the number of subsequent event occurrences after which the execution order constraint repeats, hence the name Repetitive Execution Order Constraint. And the maximum number of slots specifies the number of executable

Please note that the term [maxCycles](#page-128-5), respectively *cycle*, is a synonym for the term

The table below presents the repetitive execution order constraint sketched in Figure

136 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

entities that are executed in a given order within a cycle.

*maxRepetitions*, respectively *repetition*.

[3.75](#page-135-0) in a tabular way.

**Cycle Slot 1 Slot 2 Slot 3** Cycle1 RE1 RE2 RE3 Cycle2 RE1 RE4 RE5 Cycle3 RE7 RE8 RE9 Cycle4 RE1 RE8 RE6

Constraints:

[Group](#page-128-0).c*()*

[maxCycles](#page-128-5).c*()*

[EOCEventRef](#page-129-0)s.c*()*

given by the attribute [maxSlots](#page-128-6).c*()*

**Table 3.75: Example Repetitive Execution Order Constraint**

The following constraints shall be considered when creating Repetitive Execution Order

<span id="page-136-0"></span>**[constr\_4526] Specifying [maxCycles](#page-128-5) and [maxSlots](#page-128-6) in a Repetitive Execution Order Constraint** dThe optional attributes [maxCycles](#page-128-5) and [maxSlots](#page-128-6) shall be specified only by the *root* group of executable entity references [EOCExecutableEntityRef-](#page-128-0)

<span id="page-136-1"></span>**[constr\_4527] Referencing [TimingDescriptionEvent](#page-275-0) in a Repetitive Execution Order Constraint** dThe [TimingDescriptionEvent](#page-275-0) shall be specified only by the *root* group of executable entity references [EOCExecutableEntityRefGroup](#page-128-0).c*()*

<span id="page-136-2"></span>**[constr\_4528] The** *root* **[EOCExecutableEntityRefGroup](#page-128-0) shall reference only [EOCExecutableEntityRefGroup](#page-128-0)s** dThe *root* [EOCExecutableEntityRefGroup](#page-128-0) shall reference only groups of executable entity references respectively event refer-

<span id="page-136-3"></span>**[constr\_4529] Number of nested elements referenced by the** *root* **[EOCExe](#page-128-0)[cutableEntityRefGroup](#page-128-0)** dThe number of nested elements referenced by the *root* [EOCExecutableEntityRefGroup](#page-128-0) shall be exactly the number given by the attribute

<span id="page-136-4"></span>**[constr\_4530] An [EOCExecutableEntityRefGroup](#page-128-0) representing a cycle shall reference only [EOCExecutableEntityRef](#page-129-1)s respectively [EOCEventRef](#page-129-0)s** dThe [EOCExecutableEntityRefGroup](#page-128-0) representing a cycle shall reference only executable entity references [EOCExecutableEntityRef](#page-129-1)s respectively event references

<span id="page-136-5"></span>**[constr\_4531] Number of nested elements referenced by [EOCExecutableEnti](#page-128-0)[tyRefGroup](#page-128-0) representing a cycle** dThe number of nested elements referenced by a [EOCExecutableEntityRefGroup](#page-128-0) representing a cycle shall be exactly the number

<span id="page-136-6"></span>**[constr\_4539] The successor relationships successor and [directSuccessor](#page-128-4) shall not be used** dThe successor relationships successor and [directSuccessor](#page-128-4)

<span id="page-136-7"></span>**[constr\_4540] [maxCycles](#page-128-5) and [maxSlots](#page-128-6) shall not be zero** dIf the optional attributes [maxCycles](#page-128-5) and [maxSlots](#page-128-6) are used, then the values of the optional attributes [max-](#page-128-5)

137 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

shall not be used in a Repetitive Execution Order Constraint.c*()*

[Cycles](#page-128-5) and [maxSlots](#page-128-6) shall be greater than zero (0).c*()*

ences grouped by the element [EOCExecutableEntityRefGroup](#page-128-0)s.c*()*

<span id="page-137-0"></span>**3.6.8 ExecutionTimeConstraint**

ExecutionTimeConstraint + executionTimeType: ExecutionTimeTypeEnum [0..1]

MultidimensionalTime

+maximum 0..1

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

+minimum 0..1

is omitted).

Identifiable Traceable

TimingConstraint

system.

*[TIMEX\\_00013\)](#page-19-11)*

The AUTOSAR model provides a method to describe the execution time of an [Ex](#page-247-0)[ecutableEntity](#page-247-0). Therefore the package [ResourceConsumption](#page-260-3) contains the class [ExecutionTime](#page-247-1). The concept is described in the Basic Software Module Template document [\[8\]](#page-12-7). This execution time description represents a timing property of the

<span id="page-137-1"></span>**[TPS\_TIMEX\_00008] [ExecutionTimeConstraint](#page-138-0) to specify execution time constraints** dThe element [ExecutionTimeConstraint](#page-138-0) is used to specify minimum and maximum execution time constraints of executable entities.c*[\(RS\\_TIMEX\\_00001,](#page-19-1) [RS\\_-](#page-19-11)*

+component

+executable

**Figure 3.76: Execution time constraint**

An [ExecutionTimeConstraint](#page-138-0) references the [ExecutableEntity](#page-247-0), whose execution time shall be constrained. The [ComponentInCompositionInstanceRef](#page-243-0) referenced by *component* defines the component instance, which contains the [RunnableEntity](#page-262-0) (in case of a BSW [ExecutableEntity](#page-247-0), the *component* reference

138 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+component

0..1

0..1

0..1

+targetComponent 0..1

«instanceRef»

AUTOSAR CP R22-11

Identifiable

atpContextElement}

AtpInstanceRef

AtpPrototype

{ordered, subsets

ExecutableEntity + minimumStartInterval: TimeValue [0..1] + reentrancyLevel: ReentrancyLevelEnum [0..1]

ComponentInCompositionInstanceRef

SwComponentPrototype

{redefines atpTarget}

+contextComponent 0..\*

«enumeration» ExecutionTimeTypeEnum

 net gross

*Class* **ExecutionTimeConstraint**

component [SwComponent](#page-267-1)

<span id="page-138-2"></span>executionTime Type

**[complete](#page-16-6)**.c*()*

<span id="page-138-4"></span>[Prototype](#page-267-1)

[Enum](#page-138-1)

*Enumeration* **ExecutionTimeTypeEnum**

*Literal Description*

*Aggregated by* [ExecutionTimeConstraint.](#page-138-0)[executionTimeType](#page-138-2)

[ExecutionTimeType](#page-138-1)

executionTimeType:

and without external calls.

including external calls to other entities.

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

maximum MultidimensionalTime 0..1 aggr The maximum execution time. minimum MultidimensionalTime 0..1 aggr The minimum execution time.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingConstraint](#page-275-2)*, *[Traceable](#page-278-3)*

<span id="page-138-3"></span>executable [ExecutableEntity](#page-247-0) 0..1 ref The referenced ExecutableEntity for the ExecutionTime

**Table 3.76: ExecutionTimeConstraint**

<span id="page-138-5"></span>**[constr\_6835] Existence of [ExecutionTimeConstraint](#page-138-0).[executionTimeType](#page-138-2)** dFor each [ExecutionTimeConstraint](#page-138-0), the attribute [executionTimeType](#page-138-2) shall exist **[at the time when the Swc Timing Description is complete](#page-16-6)**.c*()*

<span id="page-138-6"></span>**[constr\_6836] Existence of [ExecutionTimeConstraint](#page-138-0).[executable](#page-138-3)** dFor each [ExecutionTimeConstraint](#page-138-0), the reference to [ExecutableEntity](#page-247-0) in the role [ex](#page-138-3)[ecutable](#page-138-3) shall exist **[at the time when the Swc Timing Description is](#page-16-6)**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionTimeConstraint

gross Indicates that the given execution time is the time used to execute the ExecutableEntity without any

<span id="page-138-1"></span>5

139 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* Specifies the type of the execution time constrained by ExecutionTimeConstraint.

interruption and and including external calls. **Tags:**atp.EnumerationLiteralIndex=0

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionTimeConstraint *Note* An ExecutionTimeConstraint is used to specify the execution time of the referenced ExecutableEntity in the referenced component. A minimum and maximum execution time can be defined.

Two types of execution time semantics can be used. The desired semantics can be set by the attribute

The time to execute the ExecutableEntity including interruptions by other entities and including external calls is commonly called "response time". The TimingExtensions provide the concept of event chains and latency constraints for that purpose. An event chain from the start of the entity to the termination of the entity with according latency constraint represents a response time constraint for that executable entity.

[InstanceRef](#page-243-0)

Constraint.

<span id="page-138-0"></span>• The "net" execution time is the time used to execute the ExecutableEntity without interruption

• The "gross" execution time is the time used to execute the ExecutableEntity without interruption

0..1 iref The component that containts the referenced Executable

0..1 attr Specifies the type of the execution time constrained by

ExecutionTimeConstraint,

Entity for the ExecutionTimeConstraint. If the entity is in a basic software module no component shall be provided. **InstanceRef implemented by:**[ComponentInComposition](#page-243-0)

4

net Indicates that the given execution time is the time used to execute the ExecutableEntity without any

**Table 3.77: ExecutionTimeTypeEnum**

<span id="page-139-1"></span>**[TPS\_TIMEX\_00037] [TimingConstraint](#page-275-2) is a [Traceable](#page-278-3)** dThe element [Timing-](#page-275-2)[Constraint](#page-275-2) and all of its specializations, commonly called timing constraints, are

The support for traceability [\[4\]](#page-12-3) enables one to specify for example a relationship between an RTE event activating a runnable entity and a given timing constraint. A system integrator has chosen the RTE event [TimingEvent](#page-276-5) with a period of 20ms, because of a given timing requirement respectively constraint [PeriodicEventTriggering](#page-94-2) requiring the periodic activation of a runnable entity every 20ms. In this case, a trace from the RTE event's document section to the corresponding timing constraint can be set. In addition this capability ensures validity between constraints and properties.

140 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

interruption and without any external calls. **Tags:**atp.EnumerationLiteralIndex=1

*Enumeration* **ExecutionTimeTypeEnum**

<span id="page-139-0"></span>**3.6.9 Traceability of Constraints**

traceable.c*[\(RS\\_TIMEX\\_00010\)](#page-19-12)*

<span id="page-140-0"></span>**3.7 Logical Execution Time**

shows the actual *physical* execution of a program.

*implicit* sender-receiver communication.c*()*

<span id="page-140-1"></span>**3.7.1 Modeling of Logical Execution Time**

the [response](#page-276-2) (see [\[TPS\\_TIMEX\\_00114\]](#page-46-6)).

execute any code.

<span id="page-140-4"></span><span id="page-140-3"></span>[Logical Execution Time](#page-140-3) ([LET](#page-140-4)) is a real-time programming *abstraction*. It abstracts from actual (*physical*) execution time of a real-time program. LET determines the time it takes from reading program input to writing program output regardless of the time it takes to execute the program which processes the input and writes output. LET is motivated by the observation that the relevant behavior of real-time programs is determined by when input is read and output is written and not when programs just

This *logical* notion is shown in the upper part of Figure [3.77.](#page-140-5) At the *release* point input is read and at the *terminate* point output is written. Between these two points — the logical execution time — the program is executed, and writing output is delayed until the logical execution time elapsed even if the program completes execution before the logical execution time elapsed. This is sketched in the lower part of Figure [3.77](#page-140-5) and

<span id="page-140-5"></span>**Figure 3.77: LET Approach**

<span id="page-140-6"></span>**[constr\_4558] Applicability of LET semantics** dThe LET semantics applies only to

Modeling of LET starts with a categorized [TimingDescriptionEventChain](#page-276-1).

[EventChain](#page-276-1).[category](#page-254-0)=[LET\\_INTERVAL](#page-46-3)c*[\(RS\\_TIMEX\\_00022\)](#page-20-7)*

<span id="page-140-2"></span>**[TPS\_TIMEX\_00057] Representation of an LET interval in a [TimingDescrip](#page-276-1)[tionEventChain](#page-276-1)** dAn LET Interval shall be described by a [TimingDescription-](#page-276-1)

The [TimingDescriptionEventChain](#page-276-1).[category](#page-254-0)=[LET\\_INTERVAL](#page-46-3) shall reference two [TDEventComplex](#page-79-1)s to represent the [stimulus](#page-276-3) (see [\[TPS\\_TIMEX\\_00111\]](#page-46-5)) and

141 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The [TDEventComplex](#page-79-1) is used because both [TimingDescriptionEvent](#page-275-0)s are not referencing an *observable* location, like the other types of [TimingDescription-](#page-275-0)[Event](#page-275-0)s. A [TDEventOccurrenceExpression](#page-84-0) on the [TDEventComplex](#page-79-1) may be used to specify the particular event supposed to occur in case of the release and ter-

<span id="page-141-0"></span>**[TPS\_TIMEX\_00112]**{DRAFT} **Representation of an LET interval release** dAn LET Interval release shall be described by [stimulus](#page-276-3) referencing a [TDEventComplex](#page-79-1)[.](#page-254-0)

<span id="page-141-1"></span>**[TPS\_TIMEX\_00113]**{DRAFT} **Representation of an LET interval terminate** dAn LET Interval terminate shall be described by [response](#page-276-2) referencing a [TDEventCom-](#page-79-1)

<span id="page-141-3"></span>**[constr\_4555] Usage of the category value [LET\\_RELEASE](#page-54-3) in [TimingDescrip](#page-275-0)[tionEvent](#page-275-0)** dThe value [LET\\_RELEASE](#page-54-3) of the attribute [category](#page-254-0) of a [TimingDe](#page-275-0)[scriptionEvent](#page-275-0) shall be set if and only if the timing description event plays the role of a stimulus event and the corresponding timing description event chain, referencing

<span id="page-141-4"></span>**[constr\_4556] Usage of the category value [LET\\_TERMINATE](#page-54-4) in [TimingDescrip](#page-275-0)[tionEvent](#page-275-0)** dThe value [LET\\_TERMINATE](#page-54-4) of the attribute [category](#page-254-0) of a [TimingDe](#page-275-0)[scriptionEvent](#page-275-0) shall be set if and only if the timing description event plays the role of a response event and the corresponding timing description event chain, referencing

<span id="page-141-5"></span>**[constr\_4557] Usage of the category value [LET\\_INTERVAL](#page-46-3) in [TimingDescrip](#page-276-1)[tionEventChain](#page-276-1)** dThe value [LET\\_INTERVAL](#page-46-3) of the attribute [category](#page-254-0) of a [Tim](#page-276-1)[ingDescriptionEventChain](#page-276-1) shall be set if and only if the timing description event

• a timing description event playing the role stimulus and the value of the [cat](#page-254-0)[egory](#page-254-0) of this referenced [TimingDescriptionEvent](#page-275-0) is set to [LET\\_RELEASE](#page-54-3)

• a timing description event playing the role response and the value of the [cate](#page-254-0)[gory](#page-254-0) of this referenced [TimingDescriptionEvent](#page-275-0) is set to [LET\\_TERMINATE](#page-54-4)

> chainA: TimingDescriptionEventChain category = LET\_INTERVAL

> > stimulus response

**Figure 3.78: LET Interval Model**

142 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-141-2"></span>tdeB: TDEventComplex category = LET\_TERMINATE

minate point respectively.

chain references both:

and

c*()*

[category](#page-254-0)=[LET\\_RELEASE](#page-54-3)c*[\(RS\\_TIMEX\\_00022\)](#page-20-7)*

[plex](#page-79-1).[category](#page-254-0)=[LET\\_TERMINATE](#page-54-4)c*[\(RS\\_TIMEX\\_00022\)](#page-20-7)*

this timing description event, plays the role of a LET interval.c*()*

this timing description event, plays the role of a LET interval.c*()*

Figure [3.78](#page-141-2) shows a simplified model of an LET interval.

tdeA: TDEventComplex category = LET\_RELEASE

ltcA: LatencyTimingConstraint latencyConstraintTyp = reaction maximum.cseCode = 3 maximum.cseCodeFactor = 10


-

[A.4](#page-188-4) shows an ARXML fragment that matches what is shown in Figure [3.79.](#page-142-1) It specifies a timing description event chain, and two timing description events representing the release and terminate point of this LET interval. The former timing description event plays the role *stimulus* and the latter timing description event plays the role *response*

The timing parameters of an LET interval are specified using timing constraints.

response

The meta-class [LatencyTimingConstraint](#page-112-0) is used to specify the *duration* of a LET

tdeB: TDEventComplex category = LET\_TERMINATE

scope

- - 

<span id="page-142-1"></span>**Figure 3.79: LET Interval Model**

<span id="page-142-3"></span>**[TPS\_TIMEX\_00121]**{DRAFT} **Representation of the** *duration* **of an LET interval** dThe *duration* of an LET interval shall be described by a [LatencyTimingCon-](#page-112-0)

Since the value of the attribute [minimum](#page-112-3) has no meaning in the context of a LET

<span id="page-142-2"></span>**[TPS\_TIMEX\_00102]**{DRAFT} **Optionality of [LatencyTimingConstraint](#page-112-0).[mini](#page-112-3)[mum](#page-112-3) used in an LET interval** dFor a [LatencyTimingConstraint](#page-112-0).[latencyCon](#page-112-1)[straintType](#page-112-1)=[reaction](#page-113-1) the attribute [minimum](#page-112-3) shall be ignored if specified.c*()*

143 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

of the timing description event chain representing the LET interval.

interval. This is exemplified in Figure [3.79](#page-142-1) and in listing [A.5.](#page-188-5)

stimulus

tdeA: TDEventComplex category = LET\_RELEASE

event

petcA: PeriodicEventTriggering

minimumInterArrivalTime.cseCode = 3 minimumInterArrivalTime.cseCodefactor = 10

• [latencyConstraintType](#page-112-1)=[reaction](#page-113-1) and

• [maximum](#page-112-2) shall specify the *duration* semantics.

jitter.cseCode = 3 period.cseCode = 3

[straint](#page-112-0) where:

c*()*

jitter.cseCodeFactor = 0 period.cseCodeFactor = 10

interval it is defined that it shall be ignored.

chainA: TimingDescriptionEventChain category = LET\_INTERVAL

<span id="page-142-0"></span>**3.7.1.1 Duration and Recurrence**

The recurrence of an LET interval is specified by a periodic event triggering constraint [PeriodicEventTriggering](#page-94-2). This is exemplified in Figure [3.79](#page-142-1) and in listing [A.6](#page-189-1) which defines a periodic event triggering constraint that specifies a recurrence of 10ms;

This timing constraint shall be imposed on the stimulus event (the release point of the

<span id="page-143-2"></span>**[TPS\_TIMEX\_00117]**{DRAFT} **Representation of the** *recurrence* **of an LET interval** dThe *recurrence* of an LET interval shall be described by a [PeriodicEventTrig-](#page-94-2)

<span id="page-143-3"></span>**[TPS\_TIMEX\_00122]**{DRAFT} **Application of a [PeriodicEventTriggering](#page-94-2) constraint used to specify the** *recurrence* **of an LET interval** dFor a [PeriodicEvent-](#page-94-2)[Triggering](#page-94-2) constraint used to configure the *recurrence* semantics of an LET interval, the reference [event](#page-93-4) shall refer to the [TDEventComplex](#page-79-1) used in the role [TimingDe-](#page-276-1)

This section describes the most prominent cases for describing LET intervals and possible relationships among them. These cases are frequently occurring in developing systems. The section describes various ways to use the AUTOSAR elements [Peri](#page-94-2)[odicEventTriggering](#page-94-2) and [OffsetTimingConstraint](#page-124-0) to specify the duration of LET intervals and offsets between LET intervals. Offsets between LET intervals result in overlapping LET intervals or LET intervals in subsequent order with and without gaps

In Figure [3.80](#page-143-1) a periodic LET interval is specified. The LET interval is periodically

<span id="page-143-1"></span>**Figure 3.80: Specifying Periodic LET Interval**

The corresponding ARXML fragments that describe this pattern are shown in listing [A.4,](#page-188-4) [A.5](#page-188-5) and [A.6.](#page-189-1) The first listing presents an ARXML fragment that specifies the LET interval; the second listing presents an ARXML fragment that specifies the duration of the LET interval; and the third listing presents an ARXML fragment that specifies the

144 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

repeated and the value of the LET interval is the same as the period.

LET interval) of the timing description event chain representing a LET interval.

[gering](#page-94-2) referencing a [TimingDescriptionEvent](#page-275-0) in the role [event](#page-93-4).c*()*

in other words the LET interval is repeated every 10ms.

[scriptionEventChain](#page-276-1).[stimulus](#page-276-3).c*()*

<span id="page-143-0"></span>**3.7.2 Relation between LET Intervals**

between each other.

recurrence of the LET interval.

In Figure [3.81](#page-144-0) a periodic LET interval is specified, but the value of the period is larger than the LET interval. This results in a gap between the *terminate* point of the LET interval and the next *release* point of the LET interval. The corresponding ARXML fragment is shown in listing [A.7.](#page-189-2) The first part of the ARXML fragments specifies the duration of the LET interval which is 6ms by using the latency timing constraint [LatencyTiming-](#page-112-0)[Constraint](#page-112-0). The second part specifies the recurrence of the LET interval which is 10ms by using the periodic event triggering constraint [PeriodicEventTriggering](#page-94-2).

<span id="page-144-0"></span>**Figure 3.81: Specifying Periodic LET Interval with Gap**

In Figure [3.82](#page-144-1) three LET intervals are specified. The duration of the first LET interval 1 is 2.5ms, the duration of the second LET interval 2 is 5ms, and the duration of the third LET interval 3 is 10ms. The very first release of each LET interval takes place at the same point in time and then each of the LET intervals is repeated periodically. This case is modeled using the Offset Timing Constraint [OffsetTimingConstraint](#page-124-0) and the offset between the *release* points of those LET intervals is 0ms, namely no offset.

<span id="page-144-1"></span>**Figure 3.82: Specifying Relationship between Periodic LET Intervals**

The following listing [A.8](#page-190-2) shows an ARXML fragment which specifies two offset timing constraints between the *release* point of LET interval 1 and the two *release* points of

145 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

the LET interval 2 and LET interval 3. In both cases the offset is zero (0ms) specifying

In Figure [3.83](#page-145-0) three LET intervals are specified. The duration of the first LET interval 1 is 2.5ms, the duration of the second LET interval 2 is 5ms, and the duration of the third LET interval 3 is 10ms. The very first release of each LET interval takes place at different points in time and then each LET interval is repeated periodically . This case is modeled using the Offset Timing Constraint [OffsetTimingConstraint](#page-124-0). The offset between the *release* points of the first LET interval 1 and second LET interval 2 is 2.5ms; and the offset between the *release* points of the first LET interval 1 and third

<span id="page-145-0"></span>**Figure 3.83: Specifying Relationship between Periodic LET Intervals With Offsets**

The following listing [A.9](#page-190-3) shows an ARXML fragment which specifies two offset timing constraints between the *release* point of LET interval 1 and the two *release* points of the LET interval 2 and LET interval 3. In the first case the offset between the *release* points of LET interval 1 and LET interval 2 is 2.5ms; and in the second case the offset

In Figure [3.84](#page-146-0) four LET intervals are specified. The first LET interval 1 terminates before the second LET interval 2 is released; the second LET interval 2 terminates before the third LET interval 3 is released; and the third LET interval 3 terminates before the fourth LET interval is released. After the last, the fourth LET interval 4 terminates, the same sequence of LET intervals is repeated. This case is modeled using the Offset Timing Constraint [OffsetTimingConstraint](#page-124-0) to specify the offsets between the *release* point of the first LET interval 1 and the *release* points of each LET interval 2 through 4. The duration of each LET interval is listed in Table [3.78](#page-146-1) along with

The periodic event triggering constraint [PeriodicEventTriggering](#page-94-2) is used to

146 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

between the *release* points of LET interval 1 and LET interval 3 is 7.5ms.

the corresponding offsets between the *release* points of the LET intervals.

specify that the period of the sequence is 32ms.

that all LET intervals are released at the same point in time.

LET interval 3 is 7.5ms.

<span id="page-146-0"></span>**Figure 3.84: Specifying Arbitrary LET Intervals**

Table [3.78](#page-146-1) below summarizes the duration of the LET intervals and the offsets between the release point of the LET interval 1 and the release points of the LET intervals 2

**Table 3.78: Specifying Arbitrary LET Intervals**

The following listing [A.10](#page-191-1) shows an ARXML fragment which specifies the three offsets between the *release* point of the first LET interval 1 and the *release* points of the three

In Figure [3.85](#page-147-0) a similar case as described in Figure [3.84](#page-146-0) is shown but the offset between some LET intervals and the duration of some LET intervals are different which result in some gaps between LET intervals. The duration of each LET interval and the offsets between the LET intervals of this case are listed in Table [3.79](#page-147-1) along with the

Like in the previous example the periodic event triggering constraint [PeriodicEvent-](#page-94-2)

147 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

corresponding offsets between the *release* points of the LET intervals.

[Triggering](#page-94-2) is used to specify that the period of the sequence is 32ms.

<span id="page-146-1"></span>**LET Interval Length Offset** 1 2ms No offset 2 6ms 2ms 3 1ms 8ms 4 9ms 9ms

through 4 as shown in Figure [3.84.](#page-146-0)

LET intervals 2 through 4.

<span id="page-147-0"></span>**Figure 3.85: Specifying Arbitrary LET Intervals with Gaps**

Table [3.79](#page-147-1) below summarizes the duration of the LET intervals and the offsets between the release point of the LET interval 1 and the release points of the LET intervals 2

**Table 3.79: Specifying Arbitrary LET Intervals with Gaps**

The ARXML fragment of this example is the same as shown in listing [A.10](#page-191-1) except the values of the offset timing constraints, and the latency timing constraints, which specify

Considering the development of systems consisting of several electronic control units, each of them most likely equipped with multiple processors, as well as processors containing several independent execution units, also know as *cores*, there is the necessity to be able specify LET intervals supporting the parallel execution of executable entities.

In Figure [3.86](#page-148-1) four LET intervals are specified which overlap. The LET interval 3 and LET interval 4 are overlapping each other and overlapping LET interval 1 and LET

148 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-147-1"></span>**LET Interval Length Offset** 1 2ms No offset 2 4ms 3ms 3 1ms 8ms 4 7ms 9ms

through 4 as shown in Figure [3.85.](#page-147-0)

the duration of the four LET intervals.

interval 2, too.

<span id="page-148-1"></span>**Figure 3.86: Specifying Arbitrary LET Intervals with Overlap**

Table [3.80](#page-148-2) below summarizes the duration of the LET intervals and the offsets between the release point of the LET interval 1 and the release points of the LET intervals 2

**Table 3.80: Specifying Arbitrary LET Intervals with Overlap**

The periodic event triggering constraint [PeriodicEventTriggering](#page-94-2) is used to

The following listing [A.11](#page-192-1) shows an ARXML fragment which specifies three offset timing constraints between the *release* point of LET interval 1 and the three *release* points of the LET interval 2 through LET interval 4. The values of the offsets are selected such that LET interval 3 and LET interval 4 are overlapping the LET interval 1 and LET interval 2. The offset between the *release* points of LET interval 1 and LET interval 2 is 13ms; the offset between the *release* point of LET interval 1 and LET interval 3 is 4ms; and the offset between the *release* point of LET interval 1 and LET interval 4 is 3ms.

During the development of distributed real-time systems there is frequently the case to be capable of grouping executable entities for various purposes, like scheduling,

149 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-148-2"></span>**LET Interval Length Offset** 1 8ms No offset 2 6ms 13ms 3 12ms 4ms 4 14ms 3ms

specify that the period of the sequence is 19ms.

<span id="page-148-0"></span>**3.7.3 Specifying Executable Entities Cluster**

through 4 as shown in Figure [3.86.](#page-148-1)

mapping a number of executable entities to LET intervals, or specifying other constraint

The capability of the execution order constraint [ExecutionOrderConstraint](#page-127-0) to group executable entities — references to the RTE or BSW events of those executable entities — is used to specify clusters of executable entities. In particular, an execution order constraint executable entity reference group [EOCExecutableEntityRef-](#page-128-0)[Group](#page-128-0) (EOCEERG) is used to references all RTE and/or BSW events of the executable entities that are part of an *executable entities cluster*. And in turn an execution order constraint executable entity reference group can reference other groups of executable

The term *Executable Entities Cluster* is a synonym for [EOCExecutableEntityRef-](#page-128-0)[Group](#page-128-0) — also known as *group of executable entities* — and is explained in subsection [3.7.3.](#page-148-0) An executable entities cluster is mapped to a LET interval using the attribute

As an example, assume there are eight atomic software components called *Swc01* through *Swc08* and each of these software components has an internal behavior called *ib\_Swc0#* where the number sign indicates one of the software components 1 through 8. Each software component has one runnable entity called *re\_re01\_Swc0#* and a Timing Event called *te\_re01\_Swc0#* is specified and references the corresponding runnable entity in the software component. The runnable entities have data read and data write access points which read data from the ports of the particular software component and write data to the provided ports of the particular software component. The

For this example three executable entities clusters are defined: The first executable entities cluster consists of the runnable entities *re\_re01\_Swc01*, *re\_re01\_Swc02* and *re\_re01\_Swc04*; the second one consists of the runnable entities *re\_re01\_Swc03* and *re\_re01\_Swc07*; and the third executable entities cluster consists of the runnable entities *re\_re01\_Swc05*, *re\_re01\_Swc06* and *re\_re01\_Swc08*. Three LET intervals are defined in the example and are called *LET interval 1*, *LET interval 2* and *LET interval 3*. The first executable entities cluster is mapped to the first LET interval using the association called [letInterval](#page-128-7) between the element [EOCExecutableEntityRefGroup](#page-128-0)

<span id="page-149-1"></span><sup>2</sup>The term "executable entity" is used to refer to both, AUTOSAR *Runnable Entity* and *Basic Software Module Entity*. Indeed, the AUTOSAR element [ExecutableEntity](#page-247-0) is an abstract class and

150 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

data dependency graph among the runnable entities is shown in Figure [3.87.](#page-150-1)

.

that are imposed on a group of executable entities[2](#page-149-1)

entities to form a hierarchy of executable entities clusters.

and the element [TimingDescriptionEventChain](#page-276-1).

[RunnableEntity](#page-262-0) and [BswModuleEntity](#page-239-0) are specializations of this class.

[letInterval](#page-128-7).

<span id="page-149-0"></span>**3.7.4 Mapping Executable Entities Cluster to LET Interval**

<span id="page-150-1"></span>**Figure 3.87: Data Dependencies among Executable Entities**

The following listing [A.12](#page-193-1) shows an ARXML fragment which specifies that an exe-

An executable entities cluster is mapped to a LET interval by letting the [EOCExe](#page-128-0)[cutableEntityRefGroup](#page-128-0) reference the timing description event chain that plays

<span id="page-150-0"></span>**[TPS\_TIMEX\_00055] Purpose of the attribute [letInterval](#page-128-7)** dThe association [let-](#page-128-7)[Interval](#page-128-7) is used to map executable entities contained in a group of executable enti-

<span id="page-150-2"></span>**[constr\_4554] Usage of optional directed association/reference [letInterval](#page-128-7)** dThis optional directed association/reference shall only be used in the context of Logical Execution Time when an [EOCExecutableEntityRefGroup](#page-128-0) is used to specify

151 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

cutable entities cluster and that it is mapped to the LET interval 1.

clusters of executable entities — executable entities cluster.c*()*

the role of a LET interval.

ties to a LET interval.c*[\(RS\\_TIMEX\\_00022\)](#page-20-7)*

TimingConstraint

Identifiable

ExecutionOrderConstraint

EOCExecutableEntityRefAbstract

+orderedElement 0..\*

TimingDescription

**Figure 3.88: Mapping Executable Entities Cluster to LET Interval by referencing the Timing Description Event Chain by an Execution Order Constraint Executable Entity Refer-**

In the context of logical execution time it is necessary to specify the execution order of executable entities at a later point in time than the point in time the executable entities are mapped to LET intervals. Since the purpose of the execution order constraint is to specify an execution order among a number of given executable entities, it is required to indicate that the executable entities referenced within an execution order constraint are not ordered yet or the order is not relevant. Indeed, later in the development of a

For this purpose the *optional* attribute [ignoreOrderAllowed](#page-127-5) is added to the [Execu](#page-127-0)[tionOrderConstraint](#page-127-0) to indicate that the given order shall/could be ignored. The type of this attribute is boolean: The value FALSE indicates to take the specified order into account; and the value TRUE indicates to ignore the given order. Please note that the execution order is either specified by the successor relationships or the fact that

<span id="page-151-1"></span>**[constr\_4553] Usage of optional attribute [ignoreOrderAllowed](#page-127-5)** dThis optional attribute shall only be used in the context of Logical Execution Time when an [EO-](#page-128-0)[CExecutableEntityRefGroup](#page-128-0) is used to specify clusters of executable entities —

152 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+successor 0..\*

+nestedElement 0..\* {ordered}

TimingDescriptionEventChain + isPipeliningPermitted: Boolean [0..1]

EOCExecutableEntityRefGroup

«invariant» {mutual exclusive}

+stimulus 0..1 +triggeringEvent 0..1 +letInterval 0..\*

> +response 0..1

TimingDescription TimingDescriptionEvent

<span id="page-151-0"></span>**3.7.5 Ignoring Execution Order**

executable entities cluster.c*()*

system the execution order becomes relevant.

the list [nestedElement](#page-128-3) is an *ordered* list of elements.

**ence Group**

AUTOSAR CP R22-11

+directSuccessor 0..\*

<span id="page-152-0"></span>**3.8 System Level Logical Execution Time**

(heterogenous) CP ECUs and/or AP Machines [\[9\]](#page-12-8).

than the period,

*[00026\)](#page-20-8)*

[scriptionEvent](#page-275-0):

c*[\(RS\\_TIMEX\\_00026\)](#page-20-8)*

development process.

runnable entities (and therefore CP only) on a local ECU, SL-LET:

LET must preserve the data flow semantics of the SL-LET model.

<span id="page-152-1"></span>**3.8.1 Modeling of System Level Logical Execution Time**

and the [response](#page-276-2) (see [\[TPS\\_TIMEX\\_00114\]](#page-46-6)).

tributed clocks that have a bounded synchronization accuracy,

<span id="page-152-6"></span><span id="page-152-5"></span>[System Level Logical Execution Time](#page-152-6) ([SL-LET](#page-152-5)) builds upon the concept of [Logical Execution Time](#page-140-3) but targets a system-level view, e.g. between ports on

While the scope of [LET](#page-140-4) in AUTOSAR is to specify a time interval for the execution of

• addresses the data flow on arbitrary ports (e.g., ports of functional blocks, SWCs, services) and allows to specify latencies (resp. SL-LET interval durations) larger

• allows to incorporate distributed communication by explicitly addressing dis-

• can be applied already on the functional level and decomposed throughout the

The assumption of instantaneous SL-LET events for read and write actions implies that those actions take place in logically zero time. A correct implementation of SL-

Modeling of SL-LET starts with a categorized [TimingDescriptionEventChain](#page-276-1).

<span id="page-152-3"></span>**[TPS\_TIMEX\_00125]**{DRAFT} **Representation of an SL-LET interval in a [Tim](#page-276-1)[ingDescriptionEventChain](#page-276-1)** dAn SL-LET Interval shall be described by a [TimingDescriptionEventChain](#page-276-1).[category](#page-254-0)=[SL\\_LET\\_INTERVAL](#page-47-2)c*[\(RS\\_TIMEX\\_-](#page-20-8)*

The [TimingDescriptionEventChain](#page-276-1).[category](#page-254-0)=[SL\\_LET\\_INTERVAL](#page-47-2) shall reference two [TDEventSLLET](#page-273-1)s to represent the [stimulus](#page-276-3) (see [\[TPS\\_TIMEX\\_00111\]](#page-46-5))

<span id="page-152-4"></span>**[TPS\_TIMEX\_00126]**{DRAFT} **Representation of an SL-LET interval in a [Tim](#page-275-0)[ingDescriptionEvent](#page-275-0)** dAn SL-LET Interval shall be described by a [TimingDe-](#page-275-0)

<span id="page-152-2"></span>**[TPS\_TIMEX\_00115]**{DRAFT} **Representation of an SL-LET interval release** dAn SL-LET Interval release shall be described by [stimulus](#page-276-3) referencing a [TDEventCom-](#page-79-1)

153 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

• [TimingDescriptionEvent](#page-275-0).[category](#page-254-0)=[SL\\_LET\\_RELEASE](#page-54-5) or,

• [TimingDescriptionEvent](#page-275-0).[category](#page-254-0)=[SL\\_LET\\_TERMINATE](#page-54-6)

[plex](#page-79-1).[category](#page-254-0)=[SL\\_LET\\_RELEASE](#page-54-5)c*[\(RS\\_TIMEX\\_00022\)](#page-20-7)*

Identifiable

Identifiable

+lower 0..1

TimingClockSyncAccuracy + accuracy: MultidimensionalTime [0..1]

TDLETZoneClock + accuracyExt: MultidimensionalTime [0..1] + accuracyInt: MultidimensionalTime [0..1]

<span id="page-153-0"></span>**[TPS\_TIMEX\_00116]**{DRAFT} **Representation of an SL-LET interval terminate** dAn SL-LET Interval terminate shall be described by [response](#page-276-2) referencing a [TDE-](#page-79-1)

TimingClock

+globalTimeSubDomain 0..\*

FibexElement

<span id="page-153-1"></span>**Figure 3.89: TDLETZoneClock and TimingClockSyncAccuracy**

The attribute [TimingDescriptionEventChain](#page-276-1).[isPipeliningPermitted](#page-276-6) is provided to specify whether the [TimingDescriptionEventChain](#page-276-1).[category](#page-254-0)=[SL\\_-](#page-47-2)

<span id="page-153-2"></span>**[constr\_6816]**{DRAFT} **Restricted usage of [TimingDescriptionEventChain](#page-276-1)[.](#page-276-6) [isPipeliningPermitted](#page-276-6) in [TimingDescriptionEventChain](#page-276-1)** dThe attribute [isPipeliningPermitted](#page-276-6) shall only exist if the [TimingDescription-](#page-276-1)

A [TimingDescriptionEvent](#page-275-0) used in this context may reference an optional [Tim](#page-275-0)[ingDescriptionEvent](#page-275-0).[clockReference](#page-275-4) [\(3.8.2\)](#page-155-0) but shall be locked out for other

<span id="page-153-3"></span>**[constr\_6817]**{DRAFT} **Restricted usage of [TimingDescriptionEvent](#page-275-0).[clock-](#page-275-4)[Reference](#page-275-4)** dThe reference [TimingDescriptionEvent](#page-275-0).[clockReference](#page-275-4) shall

154 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

«atpVariation,atpSplitable»

+upper 0..1

[ventComplex](#page-79-1).[category](#page-254-0)=[SL\\_LET\\_TERMINATE](#page-54-6)c*[\(RS\\_TIMEX\\_00022\)](#page-20-7)*

GlobalTimeDomain

+ debounceTime: TimeValue [0..1] + domainId: PositiveInteger + syncLossTimeout: TimeValue [0..1]

[LET\\_INTERVAL](#page-47-2) **must** use a pipelined execution or not [\[9\]](#page-12-8).

exist if (and only if), the [TimingDescriptionEvent](#page-275-0) has a:

[EventChain](#page-276-1).[category](#page-254-0)=[SL\\_LET\\_INTERVAL](#page-47-2).c*()*

• [category](#page-254-0)=[SL\\_LET\\_RELEASE](#page-54-5) or

• [category](#page-254-0)=[SL\\_LET\\_TERMINATE](#page-54-6)

contexts other than SL-LET.

0..1

+offsetTimeDomain 0..1

TimingDescription TimingDescriptionEvent

+clockReference 0..1

«atpVariation,atpSplitable» +platformTimeBase

tdeB: TDEventComplex category = SLLET\_TERMINATE

> apPortX: PPortPrototype

<span id="page-154-2"></span>apClockRefX: TDLETZoneClock

clockReference

The listing in [A.14](#page-201-2) shows an ARXML which specifies the timing description event chain and timing description events. Pictorially, figure [3.90](#page-154-2) shows a simplified model of an

> chainA: TimingDescriptionEventChain isPipeliningPermitted = false category = SLLET\_INTERVAL

stimulus response

--

 

**Figure 3.90: SL-LET Interval Model**

The timing parameters of an SL-LET interval are specified in the same fashion as an LET interval and shall be specified according to the explanation in [3.7.1.1.](#page-142-0) Example

Figure [3.91](#page-155-1) shows an example regarding *execution order*. The release and terminate event of the SL-LET interval SLLET<sup>1</sup> is related to the required port of Swc01 and the provided port of Swc02. This implies the execution order R<sup>1</sup> → R<sup>2</sup> → R<sup>3</sup> for the

155 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

port port

tdeA: TDEventComplex category = SLLET\_RELEASE

> cpClockRefA: TDLETZoneClock

ARXMLs are shown in [A.14](#page-201-2) (duration) and [A.14](#page-201-2) (recurrence).

runnable entities. The example is platform agnostic.

clockReference

cpPortA: RPortPrototype

<span id="page-154-0"></span>**3.8.1.1 Duration and Recurrence**

<span id="page-154-1"></span>**3.8.1.2 Execution Order**

c*()*

SL-LET interval.

<span id="page-155-1"></span>Swc01 Swc02

**Figure 3.91: Execution order with SL-LET events related to TDEventSLLET**

<span id="page-155-2"></span>([LET Zone](#page-155-2)s) are an extension within the domain of [SL-LET](#page-152-5). The background is that timing description events in a timing event chain *may* have actual different physical time bases ([LET Zone Clock](#page-155-3)s) and therefore need to reference those [LET Zone](#page-155-3)

In a deployment view [LET Zone Clock](#page-155-3)s may be structured in a tree-based hierarchy. As the tree is descended from a high-level to a low-level view, thus the time bases [\(](#page-155-3) [LET Zone Clock](#page-155-3))s move from a logical high-level e.g. vehicle-level to a e.g. logical

Figure [3.92](#page-156-1) shows a graphical example of these concepts. In this example 3 LETzones are used to represent the hierarchy, in principal any number of LET Zones could be possible but the synchronization accuracy is always between the upper and lower

A LET-zone called T Z<sup>A</sup> is represented by a [TDLETZoneClock](#page-274-0). By referencing the corresponding [TimingClock](#page-274-1)s within the [TimingDescriptionEvent](#page-275-0)s, a SL-LET interval can either be specified between the LET zones T Z<sup>1</sup> and T Z<sup>2</sup> or on a higher

The LET-zone T Z<sup>B</sup> is a lower LET-zone of T ZA, if there exists a [TimingClockSyn](#page-274-2)[cAccuracy](#page-274-2).[upper](#page-274-3) referring to a [TDLETZoneClock](#page-274-0) A and a [lower](#page-274-4) pointing to [TDLETZoneClock](#page-274-0) B. This definition can be applied recursively, so if T Z<sup>C</sup> is a lower LET-zone of T Z<sup>B</sup> and T Z<sup>B</sup> is a lower LET-zone of T ZA, then T Z<sup>C</sup> is also a lower LET-

The internal synchronization accuracy requirement 0,int (attribute [accuracyInt](#page-274-5) of [TDLETZoneClock](#page-274-0)) is therefore used as a wrapper to abstract lower LET-zones of

Different LET zone clocks (which can be specified by [TDLETZoneClock](#page-274-0)) are synchronized in a hierarchical manner. This relation can be specified by the element [TimingClockSyncAccuracy](#page-274-2). Figure [3.89](#page-153-1) shows the relation between the elements.

156 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The corresponding ARXML specification is shown in listing [A.14.](#page-201-2)

<span id="page-155-3"></span>[Clock](#page-155-3)s discretely to determine synchronization accuracy for a SL-LET interval.

SL-LET<sup>1</sup>

R3

R2

R1

<span id="page-155-0"></span>**3.8.2 Logical Execution Time Zones**

low-level sensor/actuator-level.

zone of T ZA.

T Z0.

LET zones (timing description event end points).

hierarchical level with respect to LET zone T Z0.

<span id="page-156-1"></span>**Figure 3.92: Exemplary definition of three LET Zones within a vehicle**

In Figure [3.92,](#page-156-1) the internal synchronization accuracy requirement of 0,int = 30µs, which is given as an attribute of [TDLETZoneClock](#page-274-0), is fulfilled, since the worst-case between any two lower LET-zones of T Z<sup>0</sup> is 1,ext + 0,<sup>1</sup> + 0,<sup>2</sup> + 2,ext = 0µs + 10µs + 5µs + 0µs =

Figure [3.93](#page-156-2) shows an example when the LET zone T Z<sup>2</sup> shall include further lower LET zones. At the end, the SL-LET interval SL-LET-1 will reference the zone clock ZC<sup>1</sup> and the - not yet defined - zone clock ZCx. Such a hierarchical concretization can be constrained in advance, by specifying the attributes [accuracyExt](#page-274-6) and [accuracyInt](#page-274-5)

Without knowledge of the specific lower LET zones, a SL-LET interval SL-LET-1 can be specified with respect to ZC2. If both, the release as well as the terminate event of the SL-LET interval relate to ZC2, the internal synchronization accuracy [accuracyInt](#page-274-5) of ZC<sup>2</sup> has to be considered. This abstracts the synchronization between any two lower LET-zones of T Z2. If only one of the two events relates to ZC<sup>2</sup> and the other one for example relates to ZC1, the external synchronization accuracy [accuracyExt](#page-274-6) of ZC<sup>2</sup> has to be considered. This abstracts the synchronization accuracy between a lower

<span id="page-156-2"></span>**Figure 3.93: Exemplary definition of hierarchical LET Zones**

157 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

15µs ≤ 30µs.

of [TDLETZoneClock](#page-274-0).

<span id="page-156-0"></span>**3.8.2.1 Zone Clock**

This section details the [TimingClock](#page-274-1).

LET-zone of T Z<sup>2</sup> and any foreign LET-zone.

<span id="page-157-2"></span>**[TPS\_TIMEX\_00123]**{DRAFT} **Purpose of [TimingClock](#page-274-1)** dThe meta-class [Timing-](#page-274-1)[Clock](#page-274-1) provides and abstract model of a timing extensions time base.c*[\(RS\\_TIMEX\\_-](#page-19-1)*

<span id="page-157-11"></span>**[TPS\_TIMEX\_00119]**{DRAFT} **Purpose of [TDLETZoneClock](#page-274-0)** dThe meta-class [TDLETZoneClock](#page-274-0) is a specialization of [TimingClock](#page-274-1) and represents a [LET Zone](#page-155-3)

<span id="page-157-1"></span>**[TPS\_TIMEX\_00118]**{DRAFT} **Usage of [TimingClock](#page-274-1).[platformTimeBase](#page-274-7)** dThe reference [TimingClock](#page-274-1).[platformTimeBase](#page-274-7) refers to an actual time base [Glob-](#page-249-1)

<span id="page-157-3"></span>**[TPS\_TIMEX\_00100]**{DRAFT} **Optionality of [accuracyInt](#page-274-5)** dIf the attribute [accu](#page-274-5)[racyInt](#page-274-5) is unspecified, it shall be treated as zero. This is the case, if a LET-zone has

<span id="page-157-4"></span>**[TPS\_TIMEX\_00101]**{DRAFT} **Semantics of [accuracyInt](#page-274-5)** dThe attribute [accu](#page-274-5)[racyInt](#page-274-5) constrains an upper-bounds for any combination of two [accuracy](#page-274-8)s of referenced [TimingClockSyncAccuracy](#page-274-2)s plus the [accuracyExt](#page-274-6)s of the [TDLET-](#page-274-0)[ZoneClock](#page-274-0)s, that are referenced by those [TimingClockSyncAccuracy](#page-274-2)s.c*[\(RS\\_-](#page-20-8)*

<span id="page-157-5"></span>**[TPS\_TIMEX\_00103]**{DRAFT} **Optionality of [accuracyExt](#page-274-6)** dIf the attribute [accu](#page-274-6)[racyExt](#page-274-6) is unspecified, it shall be treated as zero. This is the case, if a LET-zone has

<span id="page-157-6"></span>**[TPS\_TIMEX\_00104]**{DRAFT} **Semantics of [accuracyExt](#page-274-6)** dThe attribute [accura](#page-274-6)[cyExt](#page-274-6) constrains an upper-bounds for any [TimingClockSyncAccuracy](#page-274-2).[accuracy](#page-274-8) plus the [accuracyExt](#page-274-6) of the [TDLETZoneClock](#page-274-0), that is referenced by the [Timing-](#page-274-2)

<span id="page-157-7"></span>**[TPS\_TIMEX\_00105]**{DRAFT} **Purpose of [TimingClockSyncAccuracy](#page-274-2)** dA [Tim](#page-274-2)[ingClockSyncAccuracy](#page-274-2) is used to describe the synchronization accuracy between

<span id="page-157-8"></span>**[TPS\_TIMEX\_00106]**{DRAFT} **Purpose of [TimingClockSyncAccuracy](#page-274-2).[upper](#page-274-3)** dThe reference [upper](#page-274-3) is used to refer to a higher level [TimingClock](#page-274-1), from which

<span id="page-157-9"></span>**[TPS\_TIMEX\_00107]**{DRAFT} **Purpose of [TimingClockSyncAccuracy](#page-274-2).[lower](#page-274-4)** dThe reference [lower](#page-274-4) is used to refer a lower level [TimingClock](#page-274-1), which is derived

<span id="page-157-10"></span>**[TPS\_TIMEX\_00108]**{DRAFT} **Usage of the attribute [accuracy](#page-274-8) of [Timing-](#page-274-2)[ClockSyncAccuracy](#page-274-2)** dThe attribute [accuracy](#page-274-8) of [TimingClockSyncAccuracy](#page-274-2) specifies the synchronization accuracy between the higher level [TDLETZoneClock](#page-274-0),

158 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[alTimeDomain](#page-249-1) on CP/AP platform level.c*[\(RS\\_TIMEX\\_00001\)](#page-19-1)*

*[00001\)](#page-19-1)*

*[TIMEX\\_00026\)](#page-20-8)*

[Clock](#page-155-3).c*[\(RS\\_TIMEX\\_00026\)](#page-20-8)*

no lower LET-zones.c*[\(RS\\_TIMEX\\_00026\)](#page-20-8)*

no lower LET-zones.c*[\(RS\\_TIMEX\\_00026\)](#page-20-8)*

[ClockSyncAccuracy](#page-274-2).c*[\(RS\\_TIMEX\\_00026\)](#page-20-8)*

two [TimingClock](#page-274-1)s.c*[\(RS\\_TIMEX\\_00026\)](#page-20-8)*

a lower level [TimingClock](#page-274-1) is derived.c*[\(RS\\_TIMEX\\_00026\)](#page-20-8)*

from a higher level [TimingClock](#page-274-1).c*[\(RS\\_TIMEX\\_00026\)](#page-20-8)*

<span id="page-157-0"></span>**3.8.2.2 Zone Clock Accuracy**

which is referenced by the [upper](#page-274-3) attribute and a lower level [TDLETZoneClock](#page-274-0), which

<span id="page-158-1"></span>**[TPS\_TIMEX\_00109]**{DRAFT} **Optionality of [accuracy](#page-274-8)** dIf the attribute [accuracy](#page-274-8)

This section describes the support for specifying timing models for *software clusters*. The notion of software cluster and its purpose are described in more detail in [\[10\]](#page-12-9).

During system design *software clusters* are defined. Software clusters consist of an arbitrary number of software components as sketched in Figure [3.94.](#page-159-0) The internal structure of those software clusters, like further composition software components and atomic software components, are not known at system design time. Typically, those internals, especially the internal behaviors of the atomic software components along with runnable entities, are the result of further steps taken during the development of the software components. Eventually, the runnable entities need to be assigned to appropriate operating system tasks to ensure the proper execution and therefore a correct provision of the expected functionality realized by the runnable entities. Or, in other words, the operating system being used must provide the needed execution contexts for the runnable entities of a software cluster, if the software cluster is supposed to

159 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

is referenced by the [lower](#page-274-4) attribute.c*[\(RS\\_TIMEX\\_00026\)](#page-20-8)*

provide such temporal and dynamic resources.

<span id="page-158-0"></span>**3.9 Software Cluster**

is not specified, it shall be treated as zero.c*[\(RS\\_TIMEX\\_00026\)](#page-20-8)*

ARElement

«atpVariation,atpSplitable»

**Figure 3.94: Software Cluster Overview**

In order to provide a frame at the beginning and during the system design, the elements available in the AUTOSAR Timing Extensions are used for describing the temporal and dynamic requirements and characteristics imposed on the execution environment that is needed for proper execution of the software cluster's runnable entities. The notion behind the described approach is that the execution contexts needed by possible runnable entities of a software cluster are abstracted using the elements [TimingDe](#page-275-0)[scriptionEvent](#page-275-0), [TimingDescriptionEventChain](#page-276-1), and [TimingConstraint](#page-275-2) to specify the temporal parameters of such execution contexts. The execution context is called *dispatcher* as an abstraction for a system event that occurs to activate the

The way the AUTOSAR elements are utilized is described in the remaining part of this

Since software clusters are defined during system design respectively on the AUTOSAR software system level, the system timing view ([SystemTiming](#page-29-2)) is used

160 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

for creating the corresponding timing models. This is shown in the Figure [3.95.](#page-160-1)

--- 

--

-

-

«atpVariation,atpSplitable»

+rootSoftwareComposition «atpVariation,atpSplitable» 0..1

<span id="page-159-0"></span>SwComponentPrototypeAssignment

 -

+swComposition

 -

 -

!
 

0..\*

+softwareComposition

ARElement AtpStructureElement

CpSoftwareCluster + softwareClusterId: PositiveInteger [0..1]

«atpSplitable,atpVariation» +swCluster 0..\*

+swComponentAssignment 0..\*

execution of a set of runnable entities in the target system.

System + containerIPduHeaderByteOrder: ByteOrderEnum [0..1] + ecuExtractVersion: RevisionLabelString [0..1] + pncVectorLength: PositiveInteger [0..1] + pncVectorOffset: PositiveInteger [0..1] + systemVersion: RevisionLabelString

--- 

--

-

section.

-

 -

 -

 -

AUTOSAR CP R22-11

RootSwCompositionPrototype

AtpPrototype Identifiable

SwComponentType

1 {redefines atpType}

AtpPrototype

CompositionSwComponentType

«isOfType»

SwComponentPrototype

«instanceRef»

«atpVariation,atpSplitable»

+component 0..\*

+swComponent 0..1

ARElement

ARElement

AtpStructureElement

System

«atpSplitable,atpVariation»

+system

0..1

<span id="page-160-1"></span>**Figure 3.95: System timing used to specify the timing for one or more software clusters**

A system timing describing the timing model for a software cluster or a group of software clusters references a system that in turn references one or more software clusters. In the latter case, the scope of the timing model is the set of referenced software clusters. Primarily, the timing model of a system timing for a software cluster contains the definition of the execution context – dispatchers – required for the proper execution

<span id="page-160-6"></span>**[constr\_4566]**{DRAFT} **[SystemTiming](#page-29-2) describing timing of software clusters and category of [System](#page-271-0)** dA [SystemTiming](#page-29-2) used to describe the timing of one or more software clusters shall reference a [System](#page-271-0) with the [category](#page-254-0) set to

<span id="page-160-2"></span>The value of the attribute [category](#page-254-0) of a [TimingDescriptionEvent](#page-275-0) indicates if the timing description represents the entry point or the exit point point of a dispatcher. The value [DISPATCH\\_ENTRY\\_POINT](#page-160-2) indicates the point in time the dispatcher is entered. And the value [DISPATCH\\_EXIT\\_POINT](#page-160-3) indicates the point in time the dispatcher is

<span id="page-160-4"></span>**[constr\_4561]**{DRAFT} **Usage of the category value [DISPATCH\\_ENTRY\\_POINT](#page-160-2) in [TimingDescriptionEvent](#page-275-0)** dThe value [DISPATCH\\_ENTRY\\_POINT](#page-160-2) of the attribute [category](#page-254-0) of a [TimingDescriptionEvent](#page-275-0) shall be set if and only if the timing description event plays the role of a stimulus event and the corresponding timing description event chain, referencing this timing description event, represents a dispatcher in

<span id="page-160-5"></span>**[constr\_4562]**{DRAFT} **Usage of the category value [DISPATCH\\_EXIT\\_POINT](#page-160-3) in [TimingDescriptionEvent](#page-275-0)** dThe value [DISPATCH\\_EXIT\\_POINT](#page-160-3) of the attribute

161 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

of the runnable entities that are later defined in the development.

SW\_CLUSTER\_SYSTEM\_DESCRIPTION (see [TPS\_SYST\_01003])c*()*

the context of describing timing of a software cluster.c*()*

<span id="page-160-0"></span>**3.9.1 Specifying a Dispatcher**

<span id="page-160-3"></span>exited.

CpSoftwareCluster + softwareClusterId: PositiveInteger [0..1]

+swCluster 0..\*

TimingExtension

SystemTiming

[category](#page-254-0) of a [TimingDescriptionEvent](#page-275-0) shall be set if and only if the timing description event plays the role of a response event and the corresponding timing description event chain, referencing this timing description event, represents a dispatcher

As sketched in Figure [3.96](#page-161-0) a dispatcher for a software cluster is specified by a timing description event chain [TimingDescriptionEventChain](#page-276-1). The timing description event chain references two timing description events [TimingDescriptionEvent](#page-275-0)s representing the dispatcher's entry point (stimulus event of the timing description event chain) and the dispatcher's exit point (response event of the timing description event chain). The value of the first element's attribute [category](#page-254-0) is [DISPATCH\\_ENTRY\\_-](#page-160-2) [POINT](#page-160-2); and the value of the latter element's attribute [category](#page-254-0) is [DISPATCH\\_EXIT\\_-](#page-160-3) [POINT](#page-160-3). The complex timing event [TDEventComplex](#page-79-1) is used for the purpose to indicate the event that occurs when the dispatcher is entered and exited. The complex timing event is used because both timing description events are not referencing an *observable* location, like the other types of timing description events. The event occurrence expression of the complex timing event may be used to specify the particular

<span id="page-161-0"></span>**Figure 3.96: Specifying a Dispatcher for a Software Cluster**

The following listing [A.13](#page-194-2) shows an ARXML fragment that matches what is shown in Figure [3.96.](#page-161-0) It specifies a timing description event chain, and two timing description events representing the entry and exit point of this dispatcher. The former timing description event plays the role *stimulus* and the latter timing description event plays the

The attribute [category](#page-254-0) of a [TimingDescriptionEvent](#page-275-0) indicates the use of this element in the context of timing models for software clusters respectively dispatchers.

The value of the attribute [category](#page-254-0) of a [TimingDescriptionEvent](#page-275-0) indicates if the timing description event represents the dispatch entry point of a dispatcher belonging

162 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

role *response* of the timing description event chain representing the dispatcher.

in the context of describing timing of a software cluster.c*()*

event supposed to occur in case of entering and exiting the dispatcher.

to a software cluster or the dispatch exit point of a dispatcher belonging to a software cluster. The value [DISPATCH\\_ENTRY\\_POINT](#page-160-2) indicates the point in time the dispatcher is entered respectively activated. And the value [DISPATCH\\_EXIT\\_POINT](#page-160-3) indicates the point in time the dispatcher is exited respectively terminated. For more details refer to section [3.5.2](#page-53-0) and in particular constraints [\[constr\\_4559\]](#page-54-8), [\[constr\\_4561\]](#page-160-4) and

The timing parameters of a dispatcher are specified in the same fashion as an LET interval and shall be specified according to the explanation in [3.7.1.1](#page-142-0) particularly the

A latency timing constraint is imposed on a timing description event chain representing a dispatcher and the attribute [maximum](#page-112-2) specifies the maximum execution time of the dispatcher, as shown in Figure [3.97.](#page-162-1) The value of the attribute [minimum](#page-112-3) shall be set to zero (0) because it is not expected that a dispatcher *must* execute for a minimum

<span id="page-162-1"></span>**Figure 3.97: Maximum execution time of a dispatcher**

As depicted in Figure [3.97](#page-162-1) the timing parameters of a dispatcher are specified by a latency timing constraint and periodic event triggering constraint. The latency timing constraint specifies the maximum execution time of a dispatcher within the given period

The following listing [A.13](#page-194-2) shows an ARXML fragment which defines a latency timing constraint of 500µs that is imposed on the timing description event chain — dispatcher — defined in listing [A.13.](#page-194-2) In essence, this latency timing constraint specifies the maxi-

The recurrence of a dispatcher is specified using the periodic event triggering constraint [PeriodicEventTriggering](#page-94-2). This timing constraint is imposed on the stimulus event — the entry point of the dispatcher — of the timing description event chain representing a dispatcher. The following listing [A.13](#page-194-2) shows an ARXML fragment which

163 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-162-0"></span>**3.9.2 Specifying Timing Parameters of a Dispatcher**

*maximum execution time* (*duration*) of a dispatcher.

specified by the periodic event triggering constraint.

mum execution time of the dispatcher to be 500µs.

[\[constr\\_4562\]](#page-160-5).

period of time.

defines a periodic event triggering constraint that specifies a recurrence of 10ms; in other words the dispatcher is entered every 10ms. Note that the execution of a dispatcher is supposed to be completed before the dispatcher is started — entered —

Eventually, the executable entities belonging to the internal behavior of atomic software components within the software clusters shall be assigned to temporal and dynamic resources that are provided by the available *host* software cluster. Since the temporal resource is either a dispatcher or a LET interval, the executable entities need to be assigned to either of them. In both cases the capabilities of the element [Execu](#page-127-0)[tionOrderConstraint](#page-127-0) are used for this purpose. To assign executable entities to LET intervals is described in section [3.7.4](#page-149-0) in detail, and assigning executable entities to a dispatcher is described in the following: An [ExecutionOrderConstraint](#page-127-0) is specified consisting of [EOCEventRef](#page-129-0)s which reference the RTE events of the executable entities that shall be assigned to the dispatcher. These [EOCEventRef](#page-129-0)s are specified as nested elements in an [EOCExecutableEntityRefGroup](#page-128-0). The [trig](#page-129-2)[geringEvent](#page-129-2) of the [EOCExecutableEntityRefGroup](#page-128-0) references the [TDEvent-](#page-79-1)

[Complex](#page-79-1) that plays the role of a dispatch entry point respectively dispatcher.

The listing [A.13](#page-194-2) shows an ARXML fragment which specifies that the runnable entity one (1) of application software component five (5), runnable entity one (1) of application software component two (2), runnable entity two (2) of application software component 15, runnable entity two (2) of application software component eight (8), runnable entity one (1) of application software component 13, and runnable entity three (3) of application software component nine (9) are executed in the context of the dispatcher called "Dispatcher10ms". Those runnable entities are all part of application software components that are part of the application software cluster called "SoftwareClusterA".

An important step during the development of AUTOSAR software systems is to specify contracts between various parties that are involved in the development. To specify provided and needed temporal and dynamic resources the *software cluster mappings* are used. The purpose of these mappings are firstly to unequivocally identify a temporal and dynamic resource, and secondly to specify the software cluster providing such resources and specify the software clusters that request such resources. The Figure

164 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-163-0"></span>**3.9.3 Mapping Executable Entities to a Dispatcher**

<span id="page-163-1"></span>**3.9.4 Mappings between Software Clusters**

[3.98](#page-164-1) shows these mapping elements and their relationships.

again.

ARElement

TDCpSoftwareClusterMappingSet

Identifiable

+timingDescription 0..1 +timingDescription 0..1

TDCpSoftwareClusterMapping

«atpVariation,atpSplitable»

0..\*

+tdCpSoftwareClusterToTdMapping

ARElement

+provider 0..1

+requestor 0..\*

software cluster mappings.c*[\(RS\\_TIMEX\\_00025\)](#page-20-9)*

*Class* **TDCpSoftwareClusterMappingSet**

atp.Status=draft

*Element*, *[Referrable](#page-260-0)*

[TDCpSoftwareCluster](#page-166-1) [ResourceMapping](#page-166-1)

[TDCpSoftwareCluster](#page-165-2)

[Mapping](#page-165-2)

*Attribute Type Mult. Kind Note*

**Tags:**

*Aggregated by* ARPackage.element

<span id="page-164-4"></span>tdCpSoftware Cluster ResourceToTd Mapping

<span id="page-164-3"></span>tdCpSoftware ClusterToTd Mapping

CpSoftwareCluster + softwareClusterId: PositiveInteger [0..1]

<span id="page-164-1"></span>TimingDescription

<span id="page-164-2"></span>**Figure 3.98: TimingCpSoftwareClusterMapping**

<span id="page-164-0"></span>**[TPS\_TIMEX\_00066]**{DRAFT} **Purpose of [TDCpSoftwareClusterMappingSet](#page-164-2)** dThe element [TDCpSoftwareClusterMappingSet](#page-164-2) is used to gather a number of

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCpSoftwareCluster

*Base [ARElement](#page-228-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

*Note* This is used to gather of classic platform software cluster mappings.

atp.recommendedPackage=TimingExtensions

AUTOSAR CP R22-11

Identifiable

0..1

+tdCpSoftwareClusterResourceToTdMapping

Identifiable

CpSoftwareClusterResource

TDCpSoftwareClusterResourceMapping

0..\* «atpVariation,atpSplitable»

+resource

Identifiable

\* aggr Maps a CP software cluster resource to a temporal

Mapping.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr Maps a temporal resource to a mapping between a

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=tdCpSoftwareClusterResourceToTd Mapping.shortName, tdCpSoftwareClusterResourceToTd

providing CP software cluster and requesting CP software

atp.Splitkey=tdCpSoftwareClusterToTdMapping.short Name, tdCpSoftwareClusterToTdMapping.variation

resource.

**Tags:**

clusters.

**Tags:**

**Table 3.81: TDCpSoftwareClusterMappingSet**

165 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Point.shortLabel

<span id="page-165-0"></span>**[TPS\_TIMEX\_00067]**{DRAFT} **Purpose of [TDCpSoftwareClusterMapping](#page-165-2)** dThe element [TDCpSoftwareClusterMapping](#page-165-2) is used to specify a mapping between a software cluster that provides a temporal and dynamic resources and the software

*Note* This is used to specify a mapping between a software cluster that provides temporal and dynamic

<span id="page-165-3"></span>provider [CpSoftwareCluster](#page-245-0) 0..1 ref This is the software cluster that provides the temporal and

<span id="page-165-4"></span>requestor [CpSoftwareCluster](#page-245-0) \* ref This is the software cluster that requests the temporal

**Table 3.82: TDCpSoftwareClusterMapping**

<span id="page-165-5"></span>**[constr\_4563]**{DRAFT} **[TDCpSoftwareClusterMapping](#page-165-2) shall reference only dispatchers or LET intervals** dThe element [TDCpSoftwareClusterMapping](#page-165-2) shall reference as timing description either [TDEventComplex](#page-79-1) with the [category](#page-254-0) set to [DIS-](#page-160-2)[PATCH\\_ENTRY\\_POINT](#page-160-2), or [TimingDescriptionEventChain](#page-276-1) with the [category](#page-254-0)

<span id="page-165-6"></span>**[constr\_4567]**{DRAFT} **Reference [provider](#page-165-3) of [TDCpSoftwareClusterMapping](#page-165-2)** dThe reference [provider](#page-165-3) of [TDCpSoftwareClusterMapping](#page-165-2) shall point to a [Cp-](#page-245-0)

<span id="page-165-7"></span>**[constr\_4568]**{DRAFT} **Reference [requestor](#page-165-4) of [TDCpSoftwareClusterMap](#page-165-2)[ping](#page-165-2)** dThe reference [requestor](#page-165-4) of [TDCpSoftwareClusterMapping](#page-165-2) shall point to

<span id="page-165-1"></span>**[TPS\_TIMEX\_00068]**{DRAFT} **Purpose of [TDCpSoftwareClusterResourceMap](#page-166-1)[ping](#page-166-1)** dThe element [TDCpSoftwareClusterResourceMapping](#page-166-1) is used to assign an unequivocal global resource identification to a temporal and dynamic resource.c

166 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

a [CpSoftwareCluster](#page-245-0) which represents an application software cluster.c*()*

[SoftwareCluster](#page-245-0) which represents a host software cluster.c*()*

dynamic resource. **Tags:**atp.Status=draft

dynamic resource. **Tags:**atp.Status=draft

[TimingDescription](#page-275-1) 0..1 ref The timing description representing the temporal and

and dynamic resource. **Tags:**atp.Status=draft

clusters that need this resource.c*[\(RS\\_TIMEX\\_00025\)](#page-20-9)*

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

*Aggregated by* [TDCpSoftwareClusterMappingSet.](#page-164-2)[tdCpSoftwareClusterToTdMapping](#page-164-3)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCpSoftwareCluster

<span id="page-165-2"></span>resources and the software clusters that need these resources.

*Class* **TDCpSoftwareClusterMapping**

timing Description

set to [LET\\_INTERVAL](#page-46-3).c*()*

*[\(RS\\_TIMEX\\_00025\)](#page-20-9)*

**Tags:**atp.Status=draft

*Class* **TDCpSoftwareClusterResourceMapping**

**Tags:**atp.Status=draft

resource CpSoftwareCluster

timing Description Resource

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

[EventChain](#page-276-1) with the [category](#page-254-0) set to [LET\\_INTERVAL](#page-46-3).c*()*

[terResourceMapping](#page-166-1) shall be consistent.c*()*

tion time interval called "Let5msInterval".

<span id="page-166-0"></span>**3.9.5 Example**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCpSoftwareCluster

*Aggregated by* [TDCpSoftwareClusterMappingSet.](#page-164-2)[tdCpSoftwareClusterResourceToTdMapping](#page-164-4)

*Note* This is used to assign an unequivocal global resource identification to a temporal and dynamic resource.

**Table 3.83: TDCpSoftwareClusterResourceMapping**

<span id="page-166-2"></span>**[constr\_4564]**{DRAFT} **[TDCpSoftwareClusterResourceMapping](#page-166-1) shall reference only dispatchers or LET intervals** dThe element [TDCpSoftwareCluster-](#page-166-1)[ResourceMapping](#page-166-1) shall reference as timing description either [TDEventComplex](#page-79-1) with the [category](#page-254-0) set to [DISPATCH\\_ENTRY\\_POINT](#page-160-2), or [TimingDescription-](#page-276-1)

<span id="page-166-3"></span>**[constr\_4565]**{DRAFT} **Consistency of [TDCpSoftwareClusterMapping](#page-165-2) and [TD-](#page-166-1)[CpSoftwareClusterResourceMapping](#page-166-1)** dThe timing descriptions referenced by the element [TDCpSoftwareClusterMapping](#page-165-2) and the element [TDCpSoftwareClus-](#page-166-1)

The following listing [A.13](#page-194-2) shows an ARXML fragment which describes that the *application* software cluster called "SoftwareClusterA" requires two temporal resources provided by the *host* software cluster called "SoftwareClusterHost". The two required temporal resources are the dispatcher called "Dispatcher10ms" and the logical execu-

In the given example, an AUTOSAR software system consists of eleven (11) composition software components. The composition software component *type* called "CSWCT01" plays the role of the root software composition software prototype of this system. The composition software component type contains two composition software component *prototypes* called "cSwcPt02" and "cSwcPt03". The composition software component type "CSWCPT02" contains two composition software component prototypes called "cSwcPt04" and "cSwcPt09"; and the composition software component type called "CSWCT03" contains the composition software component prototypes called "cSwcPt05 and cSwcPt06". The composition software component type called "CSWCT04" contains two composition software component prototypes called "cSwcPt07" and "cSwcPt08". And last but not least, the composition software component type called "CSWCT06" contains two composition software component prototypes

167 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-166-1"></span>0..1 ref The specific resource identification assigned to the temporal and dynamic resource.

**Tags:**atp.Status=draft

dynamic resource. **Tags:**atp.Status=draft

[TimingDescription](#page-275-1) 0..1 ref The timing description representing the temporal and

called "cSwcPt10" and "cSwcPt11". The composition hierarchy of the software compo-

<span id="page-167-0"></span>**Figure 3.99: Example Software Cluster**

Each of the composition software component types called "CSWCT05", "CSWCT07", "CSWCT08", "CSWCT09", "CSWCT10" and "CSWCT11" contain three atomic software component prototypes. The names of these atomic software component prototypes are following the rule "aSwcPt##". The placeholder "##", representing a two digit number with leading zero, ranges from 01 to 18. For example, the composition software component type "CSWCT05" contains the three atomic software component prototypes called "aSwcPt01", "aSwcPt02" and "aSwcPt03". Any of the atomic software component types have an internal behavior and each of those internal behaviors consists of three runnable entities named "re#ASWCT##"; for example, the name "re1ASWCT05" denotes the first runnable entity of the atomic software component type five (5). An RTE Event — Timing Event — is specified for each of the runnable entities, and is

The described software system consists of two software clusters called "Software Cluster A" and "Software Cluster B". This is shown in the Figure [3.100.](#page-168-2) The software cluster A consists of the composition software components "cSwcPt04", "cSwcPt05", "cSwcPt07", "cSwcPt08" and "cSwcPt10". And the software cluster B consists of the

168 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

composition software components "cSwcPt09" and "cSwcPt11".

nents is shown in Figure [3.99.](#page-167-0)

named as follows: "teRe#ASWCT##".

<span id="page-168-2"></span>**Figure 3.100: System consisting of two Software Clusters**

The assumption is that the temporal resources, needed by the software cluster A and software cluster B, are provided by a third software cluster representing the *host* soft-

<span id="page-168-1"></span>**[TPS\_TIMEX\_00040] Blueprinting [VfbTiming](#page-26-0)** d[VfbTiming](#page-26-0) can be blueprinted.c

The primary purpose of blueprinting [VfbTiming](#page-26-0) is to annotate Application Interfaces and attach timing constraints, like age- and periodic event triggering constraints, to events of type [TDEventVfb](#page-55-0) which reference port prototype blueprints. The concept of

169 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ware cluster.

<span id="page-168-0"></span>**3.10 Blueprinting**

Blueprints and its details are described in [\[4\]](#page-12-3).

*[\(RS\\_TIMEX\\_00016\)](#page-20-10)*

TimingDescription

TimingConstraint

ARElement AtpBlueprint AtpStructureElement PortPrototypeBlueprint

ComponentInCompositionInstanceRef

AtpInstanceRef

AtpBlueprintable AtpPrototype

PortPrototype

Identifiable Traceable

AtpBlueprint AtpBlueprintable VfbTiming

TimingExtension Identifiable

«atpVariation,atpSplitable» 0..\*

0..\* «atpVariation,atpSplitable»

**Figure 3.101: VFB Timing Blueprint**

+component 0..1

0..1

+port 0..1

**Figure 3.102: [TDEventVfb](#page-55-0) Blueprint**

<span id="page-169-0"></span>**[constr\_4508] [TDEventVfb](#page-55-0) shall reference [PortPrototypeBlueprint](#page-259-1) only in Blueprints** dAn event type [TDEventVfb](#page-55-0) only shall reference [PortPrototype-](#page-259-1)

<span id="page-169-1"></span>**[constr\_4509] Only [VfbTiming](#page-26-0) shall be a Blueprint** dOnly the [VfbTiming](#page-26-0) is

170 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+portPrototypeBlueprint

«atpVariation,atpSplitable» 0..\*

+timingDescription

+timingGuarantee

+timingRequirement

PackageableElement ARElement

> AtpBlueprint AtpBlueprintable AtpType

TimingDescription TimingDescriptionEvent

SwComponentType

TDEventVfb

TDEventVfbPort + isExternal: Boolean [0..1]

[Blueprint](#page-259-1) in blueprints.c*()*

blueprintable.c*()*

+component 0..1

The AUTOSAR methodology (see [\[3\]](#page-12-2) for a general introduction) provides several welldefined process steps, and furthermore artifacts that are provided or needed by these steps. Figure [3.103](#page-170-2) provides a simplified view of the AUTOSAR methodology, focusing on the process phases which are of interest for the use of the timing extensions. These represented steps and artifacts are grouped by boundaries in different views [3.1.](#page-23-1)

For each of these views a special focus of timing specification can be applied, depending on the availability of necessary information, the role a certain artifact is playing and

<span id="page-170-1"></span>**[TPS\_TIMEX\_00009] Optional use of timing extensions** dThe elements [TimingEx](#page-276-0)[tension](#page-276-0), [TimingDescription](#page-275-1), and [TimingConstraint](#page-275-2) of the timing extensions are derived from the element [ARElement](#page-228-2). This enables one to deliver timing extensions in a separate document. In addition, there are no external references from any

<span id="page-170-2"></span>**Figure 3.103: Overview of the AUTOSAR methodology and timing specification**

171 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

the development phase, which is associated with the view.

template that point to timing extensions elements.c*[\(RS\\_TIMEX\\_00003\)](#page-19-13)*

<span id="page-170-0"></span>**3.11 Methodology**

<span id="page-171-0"></span>**4 Application Notes**

<span id="page-171-1"></span>**4.1 Component integration**

integration scenario.

**ponents**

describes the use of external VFB events in more detail.

for implementing this software component are given, too.

This chapter outlines two application examples describing a potential approach to use the Specification of Timing Extensions in a practical way. Furthermore, chapter [4.3](#page-180-0)

One of the main concerns for the usage of the AUTOSAR development methodology and AUTOSAR exchange formats is the need of OEMs and suppliers to exchange specification data in a machine-readable, reliable and straightforward way in order for example to integrate components in systems. The primary purpose of the "Specification of Timing Extensions" is to facilitate requesting a specific timing behavior of such components. And this topic is described in this section in more detail based on an

Integrating a software component instance delivered by an external party requires the provision of timing information related to this component. As this information can be attached to specific [SwComponentType](#page-267-0), with regards to its communication partners, the according view [VfbTiming](#page-26-0) (see [3.1.1\)](#page-24-0) is used. Additionally, specific timing constraints

<span id="page-171-2"></span>**Figure 4.1: A Sensor ECU connected with a FlexRay Network and three software com-**

172 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Figure [4.1](#page-171-2) outlines the scenario in a demonstrative way. The shown ECU holds three software components: the first one, called "Sensor SW-C", reads data from a hardware sensor; the second one, called "Conditioning SW-C", performs signal data conditioning like filtering and averaging. And last but not least, the third one, called '"Output SW-C", converts internal data representations (like 32bit Float) to ready-to-send data representations (like UInt16). As certain requirements for sensor data conditioning as an input for several other functions within the vehicle exist, the software component "Conditioning SW-C" may be delivered by the OEM, directly. A partial description of

In addition to this, receiving the sensor data by other ECUs, which are not shown in the figure, requires this data to fulfill certain timing requirements regarding their maximum age, for example. Mapped to the figure this means that the blue data path drawn shall has a specific temporal length. This requirement is the other hand side of the actual

The software component "Conditioning SW-C" is delivered by the OEM for the sake of implementing special filtering or averaging algorithms applied on the measured sensor data. Thus, the mapping of software component to this ECU is fixed, already. To fulfill certain non-functional requirements, the implementing [RunnableEntity](#page-262-0) of software component "Conditioning" needs to be executed straight away after [RunnableEntity](#page-262-0) of component "Sensor SW-C" and right before [RunnableEntity](#page-262-0) of component "Output SW-C". In addition, the Tier-1 needs information about the execution times of the runnable entity he has to expect when integrating the software component "Conditioning SW-C". Specifying this can be done by describing the measured (or simulated, estimated, etc.) execution times of the [RunnableEntity](#page-262-0). The following subsections give a brief idea how this can be accomplished by utilizing the capabilities of the AUTOSAR

At first, timing descriptions and constraints on VFB level are defined. The component "Conditioning SW-C" receives data via its required port "UnprocessedSensorData" at a specific point in time. This point is denoted by the event "ConditioningReceived", whereas the event "ConditioningSent" denotes the point in time data is sent via the provided port "ProcessedSensorData". To prescribe a "maximum age" for the reading input the [LatencyTimingConstraint](#page-112-0) is used. For this, the *external* event "Sensor-DataProduced" is defined. Based on this, an event chain between this external event "SensorDataProduced" and the "ConditioningReceived" event is specified — the event "SensorDataProduced" plays the role of the stimulus event and the event "ConditioningReceived" is playing the role of the response event with regard to the specified event chain. The latency timing constraint is pointing to this event chain. The representation of the events, event chain and the corresponding timing constraint is shown in listing

173 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

these components, ports, and interfaces is shown in listing [A.18.](#page-207-3)

scenario.

Specification of Timing Extensions.

<span id="page-172-0"></span>**4.1.1 VFB view**

[A.19.](#page-210-1)

After generating the ECU extract, implementation related details of the ECU are available and execution order constraints for the mapped software components — more precise, their runnable entities — exist. For the sake of easiness, each software component implements one [RunnableEntity](#page-262-0). Constraining their execution order using

Another typical constraint describes the maximum time to be elapsed for sending data on the bus. Therefore, an event "DataTransmitted" representing the point in time the data is sent on the bus is specified using the event type [TDEventFrame](#page-70-0) (listing [A.21\)](#page-213-2). Additionally a [TimingDescriptionEventChain](#page-276-1) is specified having "ConditioningSent" as stimulus event and "DataTransmitted" as response event (see listing

The constraint prescribing the maximum latency between the point in time the stimulus event occurs and the point in time the response event occurs is shown in listing [A.23.](#page-214-4)

This example illustrates an example for the definition of timing constraints in an engine management system. Although the system is simplified to be included within this

The example system is an air mass controlled gasoline internal combustion engine control system. Roughly, the functionality of software components can be categorized

**Sensors** Three [SensorActuatorSwComponentType](#page-266-1)s called "MassAirFlowSen-

**Application Based Calculation** Most [ApplicationSwComponentType](#page-229-1)s calculate

**Actuators** The control of the actuators is encapsulated by the [SensorActuator-](#page-266-1)

**Engine Mode and Control** The engine can be operated in different operation modes.

174 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

sor", "AcceleratorPedalSensor", and "ThrottleSensor" are responsible for reading

the new control factors for the engine. In summary these components are "AcceleratorPedalVoter", "ThrottleController", "ThrottleChange", "BaseFuelMass",

[SwComponentType](#page-266-1)s "ThrottleActuator", "InjectionActuator", and "IgnitionActua-

The [AtomicSwComponentType](#page-230-0) "OperatingMode" includes a state machine

the [ExecutionOrderConstraint](#page-127-0) is shown in listing [A.20.](#page-212-1)

chapter it is based on a real world example in its basic concepts.

"TransientFuelMass", "Ignition", and "TotalFuelMass".

<span id="page-173-0"></span>**4.1.2 ECU view**

[A.22\)](#page-214-3).

<span id="page-173-1"></span>**4.2 Engine control**

as described in the following:

in the most important control factors.

<span id="page-173-2"></span>**4.2.1 Overview**

tor".

which decides what setting for the application based calculation is used depending on the current mode, for example normal drive, idle speed, etc. Similar values are delivered by the "IdleSpeedControl" which determines important inputs

vides the input from the battery voltage sensor. The [AtomicSwComponent-](#page-230-0)[Type](#page-230-0)"CylNumObserver" is checking whether a change in the cylinder number is sensed and afterwards schedules the application based calculation. In this example application it is assumed that the cylinder number is provided externally

**Miscellaneous** The [AtomicSwComponentType](#page-230-0) "InjBatVoltCorrectionSensor" pro-

Since giving a complete overview of the system would result in an highly connected graph, Figure [4.2](#page-174-1) shows a simplified sketch of the [System](#page-271-0) because a detailed presentation of such a system would go far beyond the scope of this section. The blue colored lines show important signal paths that are considered to be important for timing

<span id="page-174-1"></span>**Figure 4.2: Rough sketch of an internal combustion engine control system including**

Assumed the following timing requirements are stated and imposed on the sketched

175 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

analysis and are typically subject to be constrained by timing requirements.

for application calculation during idle speed.

within a rate of 2,5ms.

**important signal flow paths.**

<span id="page-174-0"></span>**4.2.2 Timing Requirements**

engine control application:

1. When the position of the accelerator pedal changes then the throttle shall be

2. The maximum age of the throttle position value tolerated by the application soft-

3. The calculation of ignition timing shall be completed latest 50ms after the a

4. The calculation of the ignition timing shall be completed 3ms after the [BswIn](#page-236-1)[terruptEntity](#page-236-1) of the Basic Software Module called "Camshaft" has been ac-

5. For each cylinder the calculation of the corresponding injection mass shall be activated every 20ms (50Hz) and shall be completed not later than 20ms after its

The listed requirements above need to be transformed into timing requirements captured by the capabilities of the AUTOSAR Specification of Timing Extensions. The following subsections present how the timing models look alike for every of those re-

It should be understood that the requirements from section [4.2.2](#page-174-0) can be mapped to timing constraints that reference different parts of the system. Since a comprehensive and detailed overview of the whole system would go beyond the scope of this section only the important parts of the system and its timing are given to convey the idea behind using the AUTOSAR Specification of Timing Extensions for each presented

The requirements 1 to 3 are expressed in the VFB view respectively VFB Timing [\(](#page-26-0)

Figure [4.3](#page-176-1) shows the simplified signal flow and involved components. It has been identified that the critical path of execution has an effect on four software components. The sensor software component "AcceleratorPedal" is responsible for reading in the signal and passes it to the application software component "AcceleratorPedalVoter". Afterwards the processed signal is further processed in the application software component "ThrottleController" until it is finally sent to the actuator via the actuator software component "ThrottleActuator". For specification of the timing constraint a timing description event chain shall be defined along with the appropriate timing description events. These timing descriptions and timing constraints are presented in listing [A.24](#page-214-5)

176 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-175-0"></span>**4.2.3 Formal description of timing constraints in VFB View**

and cover the whole path from the sensor to the actuator.

change of the position of the accelerator pedal has been detected.

actuated within 30ms.

tivated.

activation.

timing requirement.

<span id="page-175-1"></span>**4.2.3.1 Requirement 1**

[VfbTiming](#page-26-0)).

quirements.

ware shall not exceed 10ms.

<span id="page-176-1"></span>**Figure 4.3: Involved components for signal flow from "AcelleratorPedal" to "ThrottleAc-**

Since a timing constraint is imposed on the "sensor to actuator" communication the chosen constraint is a [LatencyTimingConstraint](#page-112-0) and its type is "Reaction". Also note that the overall timing event chain references all event chain segments the event

Requirement 2 specifies a typical timing constraint concerning the age of data provided by a sensor. For calculation in the [AtomicSwComponentType](#page-230-0) called "BaseFuelMass" — which is here chosen as an example of the application software — a maximum age of input data concerning the throttle angle shall be guaranteed. The sensor value is determined in the [SensorActuatorSwComponentType](#page-266-1) called "ThrottleSensor" and is passed to the application software. Figure [4.4](#page-177-1) shows all involved software components.

177 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**tuator" for timing requirement 1.**

chain consists of.

<span id="page-176-0"></span>**4.2.3.2 Requirement 2**

<span id="page-177-1"></span>**Figure 4.4: Involved components for signal flow from "ThrottleSensor" to application**

Please note that even if the signal flow continuous to other parts of the system, it is possible to specify only this aspect of the desired timing behavior as shown in listing

In requirement 3 a more complex timing description event chain is constrained. The first part of the event chain is already defined in the context of requirement 1. Thus, one can reference the set of defined events as well as the already specified timing description event chains. The second part of the event chain captures the feedback in the system that observes the sensor, in particular "ThrottleSensor". Please note that all events shall have a functional dependency, so it is important to understand that the [SensorActuatorSwComponentType](#page-266-1) "ThrottleSensor" shall utilize up-to-date information of the [SensorActuatorSwComponentType](#page-266-1) "ThrottleActuator". Figure [4.5](#page-178-2) shows the entire signal path and listing [A.26](#page-220-1) presents the entire timing information

178 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**component "BaseFuelMass" for timing requirement 2.**

consisting of timing descriptions and timing constraints.

[A.25.](#page-218-1)

<span id="page-177-0"></span>**4.2.3.3 Requirement 3**

<span id="page-178-2"></span>**Figure 4.5: Involved components for signal flow from sensor software component "AcceleratorPedal" to actuator software component "IgnitionActuator" for timing require-**

Since requirement 4 references to events that are related to basic software modules, namely the interrupt system, the events shall be defined in the scope of the ECU View

The stimulus event of the timing description event chain for this requirements is the start of the [BswInterruptEntity](#page-236-1) of the basic software module called "Camshaft". And as a result the runnable entity of the software component "IgnitionActuator" is activated. The response event of the timing description event chain is the termination of the [RunnableEntity](#page-262-0) belonging to the software component "IgnitionActuator" as

179 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-178-0"></span>**4.2.4 Formal description of timing constraints in ECU View**

respectively ECU Timing ([EcuTiming](#page-32-1)).

<span id="page-178-1"></span>**4.2.4.1 Requirement 4**

shown in Figure [4.6.](#page-179-2)

**ment 3.**

<span id="page-179-2"></span>**Figure 4.6: Involved components and control flow for timing requirement 4.**

The timing description events and event chains for this case are presented in listing

Requirement 5 refers to execution behavior of a software component's [RunnableEn](#page-262-0)[tity](#page-262-0) and therefore the scope is the Software Component (SW-C) View respectively

The SW-C timing references the internal behavior of [RunnableEntity](#page-262-0) of SW-Cs. Here one reference the [RunnableEntity](#page-262-0) of the software component "Ignition" which is a [ComplexDeviceDriverSwComponentType](#page-243-2). In essence, the stated timing requirement requires firstly that the delay between activation and termination of the [RunnableEntity](#page-262-0) is less than or equal 20 ms and secondly that the [RunnableEn](#page-262-0)[tity](#page-262-0) is triggered at a frequency of 50 Hz which means that the runnable entity is

180 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-179-0"></span>**4.2.5 Formal description of timing constraints in SW-C View**

Software Component (SW-C) Timing ([SwcTiming](#page-27-0)).

<span id="page-179-1"></span>**4.2.5.1 Requirement 5**

periodically activated every 20 ms.

[A.27.](#page-223-1)

**Figure 4.7: Involved component and control flow for timing requirement 5.**

Chapter [3.5.2.1](#page-54-0) describes the specification of VFB timing description events and introduces the attribute [isExternal](#page-56-3) of such events. If the attribute is set to TRUE, then the event is considered to be *external*, which means that the event is supposed to occur on the physical sensor and/or actuator a [SensorActuatorSwCompo](#page-266-1)[nentType](#page-266-1), a [ComplexDeviceDriverSwComponentType](#page-243-2) and [EcuAbstraction-](#page-246-1)[SwComponentType](#page-246-1) is dealing with. This chapter describes how this attribute is used to describe events for sensor and actuator timing, how the different events of such kind relate to each other in event chains, and how the timing can be constrained using

One of the important purposes of the Timing Extensions is to specify end-to-end timing constraints already in early development phases. However, in the VFB view there does not exist such elements like physical sensors, physical actuators, or other hardware related elements to attach events to. Therefore, timing description events related to the VFB View can be used to declare "external" events. For sensor and actuator timing four cases can be distinguished: external events can be observed between a [SensorAc](#page-266-1)[tuatorSwComponentType](#page-266-1) and a [ComplexDeviceDriverSwComponentType](#page-243-2), as well as between a [SensorActuatorSwComponentType](#page-266-1) and an [EcuAbstraction-](#page-246-1)

In this case the [SensorActuatorSwComponentType](#page-266-1) receives data from the [EcuAbstractionSwComponentType](#page-246-1) or [ComplexDeviceDriverSwComponent-](#page-243-2)[Type](#page-243-2) through a sender-receiver interface via its required port. Two events [TDEvent-](#page-57-1)[VariableDataPrototype](#page-57-1), indicating the receipt of data, are specified and both referencing the same required port and pointing to the the same [VariableDataProto](#page-279-0)[type](#page-279-0). The attribute [isExternal](#page-56-3) of one of those events is set to TRUE and the same

181 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-180-0"></span>**4.3 Describing and Constraining Sensor and Actuator Timing**

[TimingConstraint](#page-275-2)s.

[SwComponentType](#page-246-1).

<span id="page-180-1"></span>**4.3.1 External Event of a Sensor accessed via S/R**

attribute of the other event is set to FALSE.

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-266-1). And the notion is that the

In this case the [SensorActuatorSwComponentType](#page-266-1) sends data to the [EcuAbstractionSwComponentType](#page-246-1) or [ComplexDeviceDriverSwComponent-](#page-243-2)[Type](#page-243-2) through a S/R interface via its provided port. Two events [TDEventVariable-](#page-57-1)[DataPrototype](#page-57-1), indicating the sending of data, are specified and both referencing the same provided port and pointing to the the same [VariableDataPrototype](#page-279-0). The attribute [isExternal](#page-56-3) of one of those events is set to TRUE and the same attribute of

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the sending of the data via the corresponding provided port of the [SensorActuatorSwComponentType](#page-266-1). And the notion is that the

In this case the [SensorActuatorSwComponentType](#page-266-1) receives data from the [EcuAbstractionSwComponentType](#page-246-1) or [ComplexDeviceDriverSwComponent-](#page-243-2)[Type](#page-243-2) through a C/S interface on its required port. Two events [TDEventOperation](#page-59-1), indicating the receipt of the results of such an operation call, are specified and both referencing the same required port and pointing to the the same [ClientServerOp](#page-242-0)[eration](#page-242-0). The attribute [isExternal](#page-56-3) of one of those events is set to TRUE and the

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-266-1). And the notion is that the external event occurs before the event indicating the receipt of the result of the opera-

In this case the [SensorActuatorSwComponentType](#page-266-1) sends data to the [EcuAbstractionSwComponentType](#page-246-1) or [ComplexDeviceDriverSwComponent-](#page-243-2)

Two events [TDEventOperation](#page-59-1), indicating the invocation of the such an operation call, are specified and both referencing the same required port and pointing to the the

182 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

external event occurs before the event indicating the receipt of data.

event indicating the sending of data occurs before the external event.

<span id="page-181-1"></span>**4.3.3 External Event of a Sensor accessed via C/S**

same attribute of the other event is set to FALSE.

<span id="page-181-2"></span>**4.3.4 External Event of an Actuator accessed via C/S**

[Type](#page-243-2) through a C/S interface on its required port.

<span id="page-181-0"></span>**4.3.2 External Event of an Actuator accessed via S/R**

the other event is set to FALSE.

tion call.

same [ClientServerOperation](#page-242-0). The attribute [isExternal](#page-56-3) of one of those events

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-266-1). And the notion is that the

To express an end-to-end sensor or actuator timing description event chain that also comprises hardware related latencies, already at VFB level, it is necessary to set the attribute [isExternal](#page-56-3) of the stimulus and/or response accordingly. The overall endto-end timing description event chain thus also comprises the "Input Latency" and/or

The input latency is defined as the time latency between the point in time where the data is generated by a hardware I/O (e.g. a physical sensor) and the point in time where it is available for the application component, e.g. a [SensorActuatorSwCom](#page-266-1)[ponentType](#page-266-1). The input latency is the time between the two events described in [4.3.1](#page-180-1)

The output latency is defined as the time latency between the point in time where the data is sent by the application component, e.g. a [SensorActuatorSwComponent-](#page-266-1)[Type](#page-266-1), and the point in time where it is consumed by a hardware I/O (e.g. a physical actuator). The output latency is the time between the two events described in [4.3.2](#page-181-0)

The input or output latency can, for example, be modeled as event chain playing the role of a segment of the overall end-to-end chain. The overall end-to-end chain and also the input and output event chain segments can have attached timing constraints. This way either the overall end-to-end timing behavior or only the input and output

183 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

behavior including hardware delay can be constrained already at VFB-level.

and [4.3.3,](#page-181-1) respectively, depending on the communication type.

and [4.3.4,](#page-181-2) respectively, depending on the communication type.

<span id="page-182-3"></span>**4.3.6 Constraining Input or Output Latency**

event indicating the invocation of the operation occurs before the external event.

<span id="page-182-0"></span>**4.3.5 Considering hardware I/O latency of EventChains at VFB-level**

the "Output Latency".

<span id="page-182-1"></span>**4.3.5.1 Input latency**

<span id="page-182-2"></span>**4.3.5.2 Output latency**

is set to TRUE and the same attribute of the other event is set to FALSE.

<span id="page-183-0"></span>**A Examples**

<span id="page-183-1"></span>**A.1 Timing Sets**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<PORTS>**

**</PORTS>**

<span id="page-183-3"></span><span id="page-183-2"></span>**A.1.1 Timing Sets - SWC description**

**<SHORT-NAME>**TimeSetExample**</SHORT-NAME>**

**<SHORT-NAME>**PlainVanillaSwc**</SHORT-NAME>**

**<SHORT-NAME>**rPortOne**</SHORT-NAME>**

**<SHORT-NAME>**pPortOne**</SHORT-NAME>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ TimeSetExample/srInterfaceOne**</REQUIRED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ TimeSetExample/srInterfaceTwo**</PROVIDED-INTERFACE-TREF>**

**<SHORT-NAME>**InternalBehaviorPlainVanillaSwc**</SHORT-NAME>**

**<SHORT-NAME>**draDataElementOne**</SHORT-NAME>**

**<SHORT-NAME>**dwaDataElementTwo**</SHORT-NAME>**

**<SHORT-NAME>**RunnableEntityOne**</SHORT-NAME>**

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

184 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

**<INTERNAL-BEHAVIORS>**

**<RUNNABLES>**

**<SHORT-NAME>**srInterfaceTwo**</SHORT-NAME>**

**<SHORT-NAME>**dataElementTwo**</SHORT-NAME>**

**Listing A.1: SWC description of the SWC "PlainVanillaSwc"**

**<SHORT-NAME>**RunnableEntityOneActivated**</SHORT-NAME> <RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/TimeSetExample/ PlainVanillaSwc/InternalBehaviorPlainVanillaSwc/

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-ACTIVATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<SHORT-NAME>**RunnableEntityOneTerminated**</SHORT-NAME> <RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/TimeSetExample/ PlainVanillaSwc/InternalBehaviorPlainVanillaSwc/

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-TERMINATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<SHORT-NAME>**CalculateValueOfDataElementTwo**</SHORT-NAME> <STIMULUS-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

CalculateValueOfDataElementTwo**</SEGMENT-REF>**

**<SHORT-NAME>**PeriodicActivationRunnableEntityOne**</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**TimingExtensions**</SHORT-NAME>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<PERIODIC-EVENT-TRIGGERING>**

**<SHORT-NAME>**swctPlainVanillaSwc**</SHORT-NAME>**

RunnableEntityOne**</RUNNABLE-REF>**

RunnableEntityOne**</RUNNABLE-REF>**

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneActivated**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneTerminated**</RESPONSE-REF>**

**<SHORT-LABEL>**VpPetTiming1**</SHORT-LABEL>**

185 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TimingExtensions/swctPlainVanillaSwc/

**</SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

<span id="page-184-1"></span><span id="page-184-0"></span>**A.1.2 Timing Sets - Timing descriptions**

**<TIMING-DESCRIPTIONS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<VARIATION-POINT>**

**</ELEMENTS> </AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<SWC-TIMING>**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<SHORT-NAME>**PeriodicActivationRunnableEntityOne**</SHORT-NAME>**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<SHORT-NAME>**PeriodicActivationRunnableEntityOne**</SHORT-NAME>**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<SHORT-NAME>**ResponseTimeForCalculatingDataElementTwo**</SHORT-**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

ScTimingRunnableEntityOne**</SYSC-REF>**==1)**</SW-SYSCOND>**

ScTimingRunnableEntityOne**</SYSC-REF>**==3)**</SW-SYSCOND>**

ScTimingRunnableEntityOne**</SYSC-REF>**==2)**</SW-SYSCOND>**

ScTimingRunnableEntityOne**</SYSC-REF>**==1)**</SW-SYSCOND>**

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<EVENT-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneActivated**</EVENT-REF>**

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpPetTiming2**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneActivated**</EVENT-REF>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpPetTiming3**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneActivated**</EVENT-REF>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpLtcTiming1**</SHORT-LABEL>**

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

186 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<EVENT-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<EVENT-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**</VARIATION-POINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <PERIODIC-EVENT-TRIGGERING>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <PERIODIC-EVENT-TRIGGERING>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <LATENCY-TIMING-CONSTRAINT>**

**<PERIOD>**

**</PERIOD>**

**<PERIOD>**

**</PERIOD>**

**<PERIOD>**

**</PERIOD>**

**NAME> <VARIATION-POINT>**

**</VARIATION-POINT>**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<SHORT-NAME>**ResponseTimeForCalculatingDataElementTwo**</SHORT-**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<SHORT-NAME>**ResponseTimeForCalculatingDataElementTwo**</SHORT-**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

ScTimingRunnableEntityOne**</SYSC-REF>**==3)**</SW-SYSCOND>**

ScTimingRunnableEntityOne**</SYSC-REF>**==2)**</SW-SYSCOND>**

TimingExtensions/swctPlainVanillaSwc/ CalculateValueOfDataElementTwo**</SCOPE-REF>**

**<CSE-CODE-FACTOR>**490**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**510**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpLtcTiming2**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ CalculateValueOfDataElementTwo**</SCOPE-REF>**

**<CSE-CODE-FACTOR>**1100**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**1300**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpLtcTiming3**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ CalculateValueOfDataElementTwo**</SCOPE-REF>**

**<CSE-CODE-FACTOR>**2000**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**2500**</CSE-CODE-FACTOR>**

187 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**NAME> <VARIATION-POINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**NAME> <VARIATION-POINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**</VARIATION-POINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**</VARIATION-POINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**</TIMING-REQUIREMENTS>**

<span id="page-187-1"></span><span id="page-187-0"></span>**A.1.3 Timing Sets - Timing description variations**

**<SHORT-NAME>**Variants**</SHORT-NAME>**

**<SW-SYSTEMCONSTANT-VALUE-SET>**

**<SW-SYSTEMCONSTANT-VALUES> <SW-SYSTEMCONST-VALUE>**

**range from 1 to 3. -->**

**<VALUE>**1**</VALUE> </SW-SYSTEMCONST-VALUE> </SW-SYSTEMCONSTANT-VALUES> </SW-SYSTEMCONSTANT-VALUE-SET>**

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET>**

**</POST-BUILD-VARIANT-CRITERION-VALUE-SET>**

**<SW-SYSTEMCONSTANT-VALUE-SET-REFS>**

**<SHORT-NAME>**TIMEX\_EXP\_Time\_Set\_Variant**</SHORT-NAME>**

VARIANT-CRITERION-VALUE-SET"**>**/Variants/

**Listing A.3: Description of the timing variations of the given example**

188 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET-REFS>**

**VARIANT-CRITERION-VALUE-SET-REF> </POST-BUILD-VARIANT-CRITERION-VALUE-SET-REFS>**

**SYSTEMCONSTANT-VALUE-SET-REF> </SW-SYSTEMCONSTANT-VALUE-SET-REFS>**

**<SHORT-NAME>**SystemConstants**</SHORT-NAME>**

**</SWC-TIMING>**

**</ELEMENTS> </AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**>**

**<PREDEFINED-VARIANT>**

**</PREDEFINED-VARIANT>**

**</ELEMENTS> </AR-PACKAGE>**

**<SW-SYSTEMCONST>**

**</SW-SYSTEMCONST>**

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/TimeSetExample/

**Listing A.2: SwcTiming description of the SWC "PlainVanillaSwc"**

**<SHORT-NAME>**ScTimingRunnableEntityOne**</SHORT-NAME>**

**<SHORT-NAME>**TIMEX\_EXP\_Time\_Set\_VariantValues**</SHORT-NAME>**

**<!-- The values of the system constant ScTimingRunnableEntityOne may**

ScTimingRunnableEntityOne**</SW-SYSTEMCONST-REF>**

**<SW-SYSTEMCONST-REF DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SHORT-NAME>**TIMEX\_EXP\_Time\_Set\_VariantPostBuildValues**</SHORT-NAME**

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET-REF DEST=**"POST-BUILD-

TIMEX\_EXP\_Time\_Set\_VariantPostBuildValues**</POST-BUILD-**

**<SW-SYSTEMCONSTANT-VALUE-SET-REF DEST=**"SW-SYSTEMCONSTANT-VALUE-SET"**>**/Variants/TIMEX\_EXP\_Time\_Set\_VariantValues**</SW-**

PlainVanillaSwc/InternalBehaviorPlainVanillaSwc**</BEHAVIOR-REF>**

<span id="page-188-0"></span>**A.2 Logical Execution Time**

<span id="page-188-4"></span><span id="page-188-1"></span>**A.2.1 Logical Execution Time - Timing descriptions**

**<TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX> <TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX>**

**REF>**

**REF> <SEGMENT-REFS>**

**</SEGMENT-REFS>**

**TYPE>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<SHORT-NAME>**LetIntervalRelease**</SHORT-NAME>**

**<SHORT-NAME>**LetIntervalTerminate**</SHORT-NAME>**

LogicalExecutionTime/TimingExtensions/

LogicalExecutionTime/TimingExtensions/

LogicalExecutionTime/TimingExtensions/

LogicalExecutionTime02/LetIntervalRelease**</STIMULUS-**

LogicalExecutionTime02/LetIntervalTerminate**</RESPONSE-**

LogicalExecutionTime02/tdecLetInterval**</SEGMENT-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-**

LogicalExecutionTime02/tdecLetInterval**</SCOPE-REF>**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ LogicalExecutionTime/TimingExtensions/

**<SHORT-NAME>**tdecLetInterval**</SHORT-NAME>**

**<STIMULUS-REF DEST=**"TD-EVENT-COMPLEX"**>**/

**<RESPONSE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

**Listing A.4: Specifying LET Interval**

**<SHORT-NAME>**ltcLetInterval**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**Listing A.5: Specifying LET Interval Timing**

189 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<CATEGORY>**LET\_INTERVAL**</CATEGORY>**

**<CATEGORY>**LET\_RELEASE**</CATEGORY>**

**<CATEGORY>**LET\_TERMINATE**</CATEGORY>**

**<CATEGORY>**LET\_INTERVAL**</CATEGORY>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

<span id="page-188-5"></span><span id="page-188-2"></span>**A.2.2 Logical Execution Time - Timing constraints - Latency Timing**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

<span id="page-188-3"></span>**A.2.3 Logical Execution Time - Timing constraints - Event Triggering**

<span id="page-189-1"></span>**<PERIODIC-EVENT-TRIGGERING>**

**<MINIMUM-INTER-ARRIVAL-TIME> <CSE-CODE>**3**</CSE-CODE>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING>**

**<CATEGORY>**LET\_INTERVAL**</CATEGORY>**

tdecLetInterval\_1**</SCOPE-REF>**

**<CSE-CODE-FACTOR>**6**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**6**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**petcLetInterval\_1**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**Listing A.7: Periodic LET Interval with Gap**

190 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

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

**<SHORT-NAME>**petcLetIntervalRecurrence**</SHORT-NAME>**

TimingExtensions/LogicalExecutionTime02/

LetIntervalRelease**</EVENT-REF>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**Listing A.6: Specifying Recurrence of a LET Interval**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

sysTiming\_SpecifyingPeriodicLetIntervalWithGap/

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

<span id="page-189-2"></span><span id="page-189-0"></span>**A.2.4 Logical Execution Time - Timing constraints - Event Triggering - Gap**

**<SHORT-NAME>**ltcLetInterval\_1**</SHORT-NAME>**

SpecifyingPeriodicLetIntervalWithGap/

**<EVENT-REF DEST=**"TD-EVENT-COMPLEX"**>**/LogicalExecutionTime/

<span id="page-190-2"></span><span id="page-190-0"></span>**A.2.5 Logical Execution Time - Timing constraints - Offset Timing - Without**

SpecifyingPeriodicLetIntervalsWithNoOffset/

SpecifyingPeriodicLetIntervalsWithNoOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_2**</TARGET-REF>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_3**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_3**</TARGET-REF>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

<span id="page-190-3"></span><span id="page-190-1"></span>**A.2.6 Logical Execution Time - Timing constraints - Offset Timing - With**

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_2**</TARGET-REF>**

**Listing A.8: Periodic LET Intervals with no Offset**

SpecifyingPeriodicLetIntervalsWithOffset/

SpecifyingPeriodicLetIntervalsWithOffset/

191 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/

SpecifyingPeriodicLetIntervalsWithNoOffset/

SpecifyingPeriodicLetIntervalsWithNoOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/

**<OFFSET-TIMING-CONSTRAINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT>**

**<OFFSET-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT>**

**<OFFSET-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<CSE-CODE-FACTOR>**25**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**25**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_3**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_3**</TARGET-REF>**

**<CSE-CODE-FACTOR>**75**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**75**</CSE-CODE-FACTOR>**

**Listing A.9: Periodic LET Intervals with Offset**

sysTiming\_SpecifyingArbitraryLetIntervals/

sysTiming\_SpecifyingArbitraryLetIntervals/

<span id="page-191-1"></span><span id="page-191-0"></span>**A.2.7 Logical Execution Time - Timing constraints - Offset Timing - Arbitrary**

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_2**</TARGET-REF>**

**<CSE-CODE-FACTOR>**2**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**2**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_3**</SHORT-NAME>**

192 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

SpecifyingPeriodicLetIntervalsWithOffset/

SpecifyingPeriodicLetIntervalsWithOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/

**<SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_3**</TARGET-REF>**

**<CSE-CODE-FACTOR>**8**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**8**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_4**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_4**</TARGET-REF>**

**<CSE-CODE-FACTOR>**9**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**9**</CSE-CODE-FACTOR>**

sysTiming\_SpecifyingArbitraryLetIntervals/

sysTiming\_SpecifyingArbitraryLetIntervals/

**Listing A.10: Arbitrary LET Intervals**

<span id="page-192-1"></span><span id="page-192-0"></span>**A.2.8 Logical Execution Time - Timing constraints - Offset Timing - Arbitrary**

SpecifyingArbitraryLetIntervalsWithOverlap/

SpecifyingArbitraryLetIntervalsWithOverlap/

193 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_2**</TARGET-REF>**

**<CSE-CODE-FACTOR>**13**</CSE-CODE-FACTOR>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT>**

**<OFFSET-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM>**

**Overlap**

sysTiming\_SpecifyingArbitraryLetIntervals/

sysTiming\_SpecifyingArbitraryLetIntervals/

**<MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT>**

**NAME>**

**<LET-INTERVAL-REFS>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**<CSE-CODE-FACTOR>**13**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_3**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_3**</TARGET-REF>**

**<CSE-CODE-FACTOR>**4**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**4**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_4**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_4**</TARGET-REF>**

**<CSE-CODE-FACTOR>**3**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**3**</CSE-CODE-FACTOR>**

<span id="page-193-1"></span><span id="page-193-0"></span>**A.2.9 Logical Execution Time - Timing constraints - Execution Order**

**<EOC-EXECUTABLE-ENTITY-REF-GROUP>**

**/LET-INTERVAL-REF>**

**Listing A.11: Arbitrary LET Intervals with Overlap**

**>**/MappingEecToLetInterval/

194 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

SpecifyingArbitraryLetIntervalsWithOverlap/

SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

**<SHORT-NAME>**eocEerg\_ExecutableEntitiesCluster\_01**</SHORT-**

**<LET-INTERVAL-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"

sysTiming\_MappingEecToLetInterval/tdecLetInterval\_1**<**

SpecifyingArbitraryLetIntervalsWithOverlap/

SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

**</LET-INTERVAL-REFS> <NESTED-ELEMENT-REFS>**

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

sysTiming\_MappingEecToLetInterval/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

sysTiming\_MappingEecToLetInterval/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

sysTiming\_MappingEecToLetInterval/

sysTiming\_MappingEecToLetInterval/

sysTiming\_MappingEecToLetInterval/

eoc\_DefiningAndMappingEecs/eocERef\_te\_re01\_Swc01\_1ms

eoc\_DefiningAndMappingEecs/eocERef\_te\_re01\_Swc02\_1ms

eoc\_DefiningAndMappingEecs/eocERef\_te\_re01\_Swc04\_1ms

eocEerg\_ExecutableEntitiesCluster\_02**</SUCCESSOR-REF> <SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF-GROUP"**>**/

eocEerg\_ExecutableEntitiesCluster\_03**</SUCCESSOR-REF>**

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF-GROUP"**>**/

MappingEecToLetInterval/

MappingEecToLetInterval/

MappingEecToLetInterval/

MappingEecToLetInterval/

MappingEecToLetInterval/

eoc\_DefiningAndMappingEecs/

eoc\_DefiningAndMappingEecs/

**Listing A.12: Mapping Executable Entities Cluster to LET Intervals**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<AR-PACKAGE UUID=**"bdbade53-5890-4e1c-aac0-91d3e71b2e19"**>**

**<SHORT-NAME>**SoftwareClusterA**</SHORT-NAME>**

**<CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**</CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**<CATEGORY>**SW\_CLUSTER\_SYSTEM\_DESCRIPTION**</CATEGORY>**

**<CP-SOFTWARE-CLUSTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

195 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

SoftwareClusters/SoftwareClusterA**</CP-SOFTWARE-CLUSTER-REF**

**</NESTED-ELEMENT-REF>**

**</NESTED-ELEMENT-REF>**

**</NESTED-ELEMENT-REF>**

**</NESTED-ELEMENT-REFS>**

**<SUCCESSOR-REFS>**

**</SUCCESSOR-REFS>**

<span id="page-194-1"></span>**A.3.1 Software Cluster - Timing descriptions**

**<SHORT-NAME>**System**</SHORT-NAME>**

<span id="page-194-2"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00051.xsd"**>**

<span id="page-194-0"></span>**A.3 Software Cluster**

**<AR-PACKAGES>**

**<ELEMENTS>**

**<SYSTEM S=**""**>**

**<SW-CLUSTERS>**

**>**

**</SW-CLUSTERS>**

**</SYSTEM> <SYSTEM S=**""**>**

**</SYSTEM> <SYSTEM S=**""**>**

**</SYSTEM> <SYSTEM>**

**</SYSTEM> </ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<CP-SOFTWARE-CLUSTER>**

**<SW-COMPOSITIONS>**

**<SW-CLUSTERS>**

**>**

**</SW-CLUSTERS>**

**<SW-CLUSTERS>**

**</SW-CLUSTERS>**

**REF>**

**<SHORT-NAME>**SoftwareClusterB**</SHORT-NAME>**

**<CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**</CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**<SHORT-NAME>**SoftwareClusterHost**</SHORT-NAME>**

**<CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**</CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**<CATEGORY>**SYSTEM\_DESCRIPTION**</CATEGORY>**

**<SHORT-NAME>**rscp\_System**</SHORT-NAME>**

**<ROOT-SW-COMPOSITION-PROTOTYPE>**

**</ROOT-SW-COMPOSITION-PROTOTYPE>**

**<SHORT-NAME>**SoftwareClusters**</SHORT-NAME>**

**COMPONENT-TYPE-REF>**

**COMPONENT-TYPE-REF>**

**<SHORT-NAME>**SoftwareClusterA**</SHORT-NAME>**

**<CATEGORY>**APPLICATION\_SOFTWARE\_CLUSTER**</CATEGORY>**

**<COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**</COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL> <COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**</COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL> <COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

196 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<COMPOSITION-SW-COMPONENT-TYPE-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SwComponents/CSWCT04**</COMPOSITION-SW-**

**<COMPOSITION-SW-COMPONENT-TYPE-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SwComponents/CSWCT05**</COMPOSITION-SW-**

**<SHORT-NAME>**System**</SHORT-NAME>**

**<ROOT-SOFTWARE-COMPOSITIONS>**

**</ROOT-SOFTWARE-COMPOSITIONS>**

**<CATEGORY>**SW\_CLUSTER\_SYSTEM\_DESCRIPTION**</CATEGORY>**

**<CATEGORY>**SW\_CLUSTER\_SYSTEM\_DESCRIPTION**</CATEGORY>**

**<CP-SOFTWARE-CLUSTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<CP-SOFTWARE-CLUSTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<SOFTWARE-COMPOSITION-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SwComponents/CSWCT01**</SOFTWARE-COMPOSITION-TREF>**

SoftwareClusters/SoftwareClusterB**</CP-SOFTWARE-CLUSTER-REF**

SoftwareClusters/SoftwareClusterHost**</CP-SOFTWARE-CLUSTER-**

**<COMPOSITION-SW-COMPONENT-TYPE-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SwComponents/CSWCT10**</COMPOSITION-SW-**

**<COMPOSITION-SW-COMPONENT-TYPE-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SwComponents/CSWCT09**</COMPOSITION-SW-**

**<COMPOSITION-SW-COMPONENT-TYPE-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/SwComponents/CSWCT11**</COMPOSITION-SW-**

**</COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**<CATEGORY>**APPLICATION\_SOFTWARE\_CLUSTER**</CATEGORY>**

**<COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**</COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL> <COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**</COMPOSITION-SW-COMPONENT-TYPE-REF-CONDITIONAL>**

**<SHORT-NAME>**SoftwareClusterHost**</SHORT-NAME> <CATEGORY>**HOST\_SOFTWARE\_CLUSTER**</CATEGORY>**

**<SHORT-NAME>**SoftwareClusterMappings**</SHORT-NAME>**

**<TD-CP-SOFTWARE-CLUSTER-MAPPING-SET>**

**<SHORT-NAME>**AtoHostMappingSet**</SHORT-NAME> <TD-CP-SOFTWARE-CLUSTER-TO-TD-MAPPINGS> <TD-CP-SOFTWARE-CLUSTER-MAPPING>**

**<SHORT-NAME>**AToDispatcher10msMapping**</SHORT-NAME>**

**<REQUESTOR-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<TIMING-DESCRIPTION-REF DEST=**"TD-EVENT-COMPLEX"**>**/ TimingExtensions/SoftwareClusterHostTiming/ Dispatcher10msEntry**</TIMING-DESCRIPTION-REF>**

SoftwareClusters/SoftwareClusterHost**</PROVIDER-REF>**

SoftwareClusters/SoftwareClusterA**</REQUESTOR-REF>**

SoftwareClusters/SoftwareClusterHost**</PROVIDER-REF>**

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<SHORT-NAME>**AToLet5msMapping**</SHORT-NAME> <PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

197 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**AtoHost**</SHORT-NAME>**

**<REQUESTOR-REFS>**

**</REQUESTOR-REFS>**

**<REQUESTOR-REFS>**

**</TD-CP-SOFTWARE-CLUSTER-MAPPING> <TD-CP-SOFTWARE-CLUSTER-MAPPING>**

**COMPONENT-TYPE-REF>**

**COMPONENT-TYPE-REF>**

**COMPONENT-TYPE-REF>**

**<SHORT-NAME>**SoftwareClusterB**</SHORT-NAME>**

**</SW-COMPOSITIONS> </CP-SOFTWARE-CLUSTER> <CP-SOFTWARE-CLUSTER>**

**<SW-COMPOSITIONS>**

**</SW-COMPOSITIONS> </CP-SOFTWARE-CLUSTER> <CP-SOFTWARE-CLUSTER>**

**<SW-COMPOSITIONS/> </CP-SOFTWARE-CLUSTER>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS>**

**<REQUESTOR-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

Let5msInterval**</TIMING-DESCRIPTION-REF>**

**</REQUESTOR-REFS>**

**<SHORT-NAME>**BtoHost**</SHORT-NAME>**

**<SHORT-NAME>**TimingExtensions**</SHORT-NAME>**

**<EXECUTION-ORDER-CONSTRAINT>**

**<IS-EVENT>**true**</IS-EVENT>**

**REF>**

**REF>**

**REF>**

**REF>**

**REF>**

**REF>**

**</NESTED-ELEMENT-REFS>**

**<NESTED-ELEMENT-REFS>**

**<ORDERED-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**</AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

**<SYSTEM-TIMING>**

**<TIMING-REQUIREMENTS>**

**<ELEMENTS>**

**</TD-CP-SOFTWARE-CLUSTER-MAPPING> </TD-CP-SOFTWARE-CLUSTER-TO-TD-MAPPINGS>**

**<AR-PACKAGE UUID=**"0fddb17c-de73-447d-a0a6-85b85f5d2449"**>**

**<SHORT-NAME>**SoftwareClusterATiming**</SHORT-NAME>**

**<EOC-EXECUTABLE-ENTITY-REF-GROUP>**

**<SHORT-NAME>**eocDispatcher10ms**</SHORT-NAME>**

**<IGNORE-ORDER-ALLOWED>**false**</IGNORE-ORDER-ALLOWED>**

**<SHORT-NAME>**eoceergDispatcher10ms**</SHORT-NAME>**

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/ TimingExtensions/SoftwareClusterATiming/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/ TimingExtensions/SoftwareClusterATiming/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/ TimingExtensions/SoftwareClusterATiming/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/ TimingExtensions/SoftwareClusterATiming/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/ TimingExtensions/SoftwareClusterATiming/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/ TimingExtensions/SoftwareClusterATiming/

198 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

eocDispatcher10ms/eocerRe1ASWCT05**</NESTED-ELEMENT-**

eocDispatcher10ms/eocerRe1ASWCT02**</NESTED-ELEMENT-**

eocDispatcher10ms/eocerRe2ASWCT15**</NESTED-ELEMENT-**

eocDispatcher10ms/eocerRe2ASWCT08**</NESTED-ELEMENT-**

eocDispatcher10ms/eocerRe1ASWCT13**</NESTED-ELEMENT-**

eocDispatcher10ms/eocerRe3ASWCT09**</NESTED-ELEMENT-**

**</TD-CP-SOFTWARE-CLUSTER-MAPPING-SET>**

SoftwareClusters/SoftwareClusterA**</REQUESTOR-REF>**

**<TIMING-DESCRIPTION-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/TimingExtensions/SoftwareClusterHostTiming/

**<TRIGGERING-EVENT-REF DEST=**"TD-EVENT-COMPLEX"**>**/ TimingExtensions/SoftwareClusterHostTiming/ Dispatcher10msEntry**</TRIGGERING-EVENT-REF>**

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT13/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT02/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT05/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT08/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT15/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT09/

**<LET-INTERVAL-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN" **>**/TimingExtensions/SoftwareClusterHostTiming/

TimingExtensions/SoftwareClusterATiming/eocLet5ms/

TimingExtensions/SoftwareClusterATiming/eocLet5ms/

**<SHORT-NAME>**eocerRe1ASWCT13**</SHORT-NAME>**

ibASWCT13/teRe1ASWCT13**</EVENT-REF>**

**<SHORT-NAME>**eocerRe1ASWCT02**</SHORT-NAME>**

ibASWCT02/teRe1ASWCT02**</EVENT-REF>**

**<SHORT-NAME>**eocerRe1ASWCT05**</SHORT-NAME>**

ibASWCT05/teRe1ASWCT05**</EVENT-REF>**

**<SHORT-NAME>**eocerRe2ASWCT08**</SHORT-NAME>**

ibASWCT08/teRe2ASWCT08**</EVENT-REF>**

**<SHORT-NAME>**eocerRe2ASWCT15**</SHORT-NAME>**

ibASWCT15/teRe2ASWCT15**</EVENT-REF>**

**<SHORT-NAME>**eocerRe3ASWCT09**</SHORT-NAME>**

ibASWCT09/teRe3ASWCT09**</EVENT-REF>**

**<IGNORE-ORDER-ALLOWED>**false**</IGNORE-ORDER-ALLOWED>**

Let5msInterval**</LET-INTERVAL-REF>**

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

eocerRe1ASWCT14**</NESTED-ELEMENT-REF> <NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

eocerRe2ASWCT05**</NESTED-ELEMENT-REF>**

199 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**eoceergLet5ms**</SHORT-NAME>**

**</EOC-EXECUTABLE-ENTITY-REF-GROUP>**

**<EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> </ORDERED-ELEMENTS>**

**<ORDERED-ELEMENTS>**

**</EXECUTION-ORDER-CONSTRAINT> <EXECUTION-ORDER-CONSTRAINT>**

**<IS-EVENT>**true**</IS-EVENT>**

**<LET-INTERVAL-REFS>**

**</LET-INTERVAL-REFS> <NESTED-ELEMENT-REFS>**

**<SHORT-NAME>**eocLet5ms**</SHORT-NAME>**

**<EOC-EXECUTABLE-ENTITY-REF-GROUP>**

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

eocerRe2ASWCT03**</NESTED-ELEMENT-REF> <NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

eocerRe3ASWCT06**</NESTED-ELEMENT-REF>**

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT14/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT03/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT05/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT06/

**<PERMIT-MULTIPLE-REFERENCES-TO-EE>**false**</PERMIT-MULTIPLE-**

**<SYSTEM-REF DEST=**"SYSTEM"**>**/System/SoftwareClusterA**</SYSTEM-REF>**

**<SYSTEM-REF DEST=**"SYSTEM"**>**/System/SoftwareClusterB**</SYSTEM-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/

**<RESPONSE-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ TimingExtensions/SoftwareClusterHostTiming/

SoftwareClusterHostTiming/Dispatcher10msEntry**</STIMULUS-**

SoftwareClusterHostTiming/Dispatcher10msExit**</RESPONSE-REF**

**<SHORT-NAME>**eocerRe1ASWCT14**</SHORT-NAME>**

ibASWCT14/teRe1ASWCT14**</EVENT-REF>**

**<SHORT-NAME>**eocerRe2ASWCT03**</SHORT-NAME>**

ibASWCT03/teRe2ASWCT03**</EVENT-REF>**

**<SHORT-NAME>**eocerRe2ASWCT05**</SHORT-NAME>**

ibASWCT05/teRe2ASWCT05**</EVENT-REF>**

**<SHORT-NAME>**eocerRe3ASWCT06**</SHORT-NAME>**

ibASWCT06/teRe3ASWCT06**</EVENT-REF>**

**<SHORT-NAME>**SoftwareClusterBTiming**</SHORT-NAME>**

**<SHORT-NAME>**SoftwareClusterHostTiming**</SHORT-NAME>**

**<SHORT-NAME>**Dispatcher10ms**</SHORT-NAME>**

Dispatcher10ms**</SEGMENT-REF>**

200 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**</NESTED-ELEMENT-REFS>**

**<EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> </ORDERED-ELEMENTS>**

**</TIMING-REQUIREMENTS>**

**</SYSTEM-TIMING> <SYSTEM-TIMING S=**""**>**

**</SYSTEM-TIMING>**

**<SYSTEM-TIMING UUID=**""**>**

**REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**>**

**<TIMING-DESCRIPTIONS>**

**REFERENCES-TO-EE> </EXECUTION-ORDER-CONSTRAINT>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</EOC-EXECUTABLE-ENTITY-REF-GROUP>**

TimingExtensions/SoftwareClusterATiming/eocLet5ms/

TimingExtensions/SoftwareClusterATiming/eocLet5ms/

**<TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX> <TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX> <TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX> </TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**/SCOPE-REF>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<JITTER>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <PERIODIC-EVENT-TRIGGERING>**

**<MINIMUM-INTER-ARRIVAL-TIME> <CSE-CODE>**3**</CSE-CODE>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<CATEGORY>**LET\_RELEASE**</CATEGORY>**

**<CATEGORY>**LET\_TERMINATE**</CATEGORY>**

**<CATEGORY>**LET\_INTERVAL**</CATEGORY>**

**<SHORT-NAME>**Dispatcher10msEntry**</SHORT-NAME> <CATEGORY>**DISPATCH\_ENTRY\_POINT**</CATEGORY>**

**<SHORT-NAME>**Dispatcher10msExit**</SHORT-NAME> <CATEGORY>**DISPATCH\_EXIT\_POINT**</CATEGORY>**

**<STIMULUS-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/ SoftwareClusterHostTiming/Let5msRelease**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ TimingExtensions/SoftwareClusterHostTiming/

**<SHORT-NAME>**Dispatcher10msMaxExecutionTime**</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

TimingExtensions/SoftwareClusterHostTiming/Dispatcher10ms**<**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

SoftwareClusterHostTiming/Let5msTerminate**</RESPONSE-REF>**

**<SHORT-NAME>**Let5msInterval**</SHORT-NAME>**

Let5msInterval**</SEGMENT-REF>**

**<SHORT-NAME>**Let5msRelease**</SHORT-NAME>**

**<SHORT-NAME>**Let5msTerminate**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**Dispatcher10msPetc**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

201 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<EVENT-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/

SoftwareClusterHostTiming/Dispatcher10msEntry**</EVENT-REF>**

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**Let5msLatency**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**Let5msPetc**</SHORT-NAME>**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<EVENT-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/ SoftwareClusterHostTiming/Let5msRelease**</EVENT-REF>**

**<SYSTEM-REF DEST=**"SYSTEM"**>**/System/SoftwareClusterHost**</SYSTEM-REF**

**Listing A.13: Timing Extensions - Software Cluster Dispatcher Logical Execution Time**

202 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <PERIODIC-EVENT-TRIGGERING>**

**<MINIMUM-INTER-ARRIVAL-TIME> <CSE-CODE>**3**</CSE-CODE>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING>**

<span id="page-201-0"></span>**A.4 System Level Logical Execution Time**

**Purpose: Example ARXML listings for use in**

<span id="page-201-1"></span>**A.4.1 System Level Logical Execution Time**

**TPS\_AbstractPlatformDescription**

<span id="page-201-2"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**> </SYSTEM-TIMING>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

**<!--**

**</TIMING-REQUIREMENTS>**

**Date: First version 2020-August**

schema/r4.0 AUTOSAR\_00051.xsd"**>**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**DataElement1**</SHORT-NAME>**

**<SHORT-NAME>**SystemLevelLogicalExecutionTime**</SHORT-NAME>**

**<SHORT-NAME>**Interface1**</SHORT-NAME>**

**<SHORT-NAME>**Interfaces**</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SENDER-RECEIVER-INTERFACE>**

**</SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>**Components**</SHORT-NAME>**

**<APPLICATION-SW-COMPONENT-TYPE>**

**<P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE> <R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

**</APPLICATION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>**TimingExtensions**</SHORT-NAME>**

**<SHORT-NAME>**SystemTiming**</SHORT-NAME>**

**<CSE-CODE>**0**</CSE-CODE>**

**<SHORT-NAME>**ZoneClock0**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**30**</CSE-CODE-FACTOR>**

203 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**Component1**</SHORT-NAME>**

**<SHORT-NAME>**PPort1**</SHORT-NAME>**

**<SHORT-NAME>**RPort1**</SHORT-NAME>**

Interface1**</PROVIDED-INTERFACE-TREF>**

Interface1**</REQUIRED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **>**/SystemLevelLogicalExecutionTime/Interfaces/

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **>**/SystemLevelLogicalExecutionTime/Interfaces/

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**Author: B.R.**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<PORTS>**

**</PORTS>**

**<SYSTEM-TIMING>**

**<TIMING-CLOCKS>**

**<TDLET-ZONE-CLOCK>**

**<ACCURACY-INT>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<AR-PACKAGES> <AR-PACKAGE>**

**-->**

**</ACCURACY-INT> </TDLET-ZONE-CLOCK> <TDLET-ZONE-CLOCK>**

**</TDLET-ZONE-CLOCK> <TDLET-ZONE-CLOCK>**

**</TDLET-ZONE-CLOCK>**

**<TIMING-CLOCK-SYNC-ACCURACYS> <TIMING-CLOCK-SYNC-ACCURACY>**

**<CSE-CODE>**0**</CSE-CODE>**

**</TIMING-CLOCK-SYNC-ACCURACY> <TIMING-CLOCK-SYNC-ACCURACY>**

**<CSE-CODE>**0**</CSE-CODE>**

**</TIMING-CLOCK-SYNC-ACCURACY> </TIMING-CLOCK-SYNC-ACCURACYS>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-CLOCKS>**

**<ACCURACY>**

**</ACCURACY>**

**<ACCURACY>**

**</ACCURACY>**

**<TIMING-DESCRIPTIONS>**

**<SEGMENT-REFS>**

**REF> </SEGMENT-REFS>**

**<TD-EVENT-SLLET-PORT>**

**<SHORT-NAME>**ZoneClock1**</SHORT-NAME>**

**<SHORT-NAME>**ZoneClock2**</SHORT-NAME>**

**<SHORT-NAME>**SyncAccuracy1**</SHORT-NAME>**

**<LOWER-REF DEST=**"TDLET-ZONE-CLOCK"**>**/

**<UPPER-REF DEST=**"TDLET-ZONE-CLOCK"**>**/

**<SHORT-NAME>**SyncAccuracy2**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

SystemTiming/ZoneClock2**</LOWER-REF>**

SystemTiming/ZoneClock0**</UPPER-REF>**

**<LOWER-REF DEST=**"TDLET-ZONE-CLOCK"**>**/

**<UPPER-REF DEST=**"TDLET-ZONE-CLOCK"**>**/

**<!-- start example sllet tds - line 48 -->**

**<CATEGORY>**SL\_LET\_INTERVAL**</CATEGORY> <STIMULUS-REF DEST=**"TD-EVENT-SLLET"**>**/

**<RESPONSE-REF DEST=**"TD-EVENT-SLLET"**>**/

204 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

SystemTiming/ZoneClock1**</LOWER-REF>**

SystemTiming/ZoneClock0**</UPPER-REF>**

SystemLevelLogicalExecutionTime/TimingExtensions/

SystemLevelLogicalExecutionTime/TimingExtensions/

SystemLevelLogicalExecutionTime/TimingExtensions/

SystemLevelLogicalExecutionTime/TimingExtensions/

**<SHORT-NAME>**TimingDescriptionChainSlLet1**</SHORT-NAME>**

SystemTiming/RPort1\_Release**</STIMULUS-REF>**

SystemLevelLogicalExecutionTime/TimingExtensions/

SystemLevelLogicalExecutionTime/TimingExtensions/ SystemTiming/PPort1\_Terminate**</RESPONSE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ SystemLevelLogicalExecutionTime/TimingExtensions/ SystemTiming/TimingDescriptionChainSlLet1**</SEGMENT-**

**<SHORT-NAME>**RPort1\_Release**</SHORT-NAME> <CATEGORY>**SL\_LET\_RELEASE**</CATEGORY>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

**<!-- end example sllet tds - line 72 -->**

**<EVENT-REF DEST=**"TD-EVENT-SLLET"**>**/

**<MINIMUM-INTER-ARRIVAL-TIME> <CSE-CODE>**3**</CSE-CODE>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**<SHORT-NAME>**PPort1\_Terminate**</SHORT-NAME> <CATEGORY>**SL\_LET\_TERMINATE**</CATEGORY>**

**<CLOCK-REFERENCE-REF DEST=**"TDLET-ZONE-CLOCK"**>**/

**<!-- start example sllet duration/recurrence - line 73 -->**

SystemTiming/RPort1\_Release**</EVENT-REF>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**400**</CSE-CODE-FACTOR>**

205 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

RPort1**</PORT-REF>**

PPort1**</PORT-REF>**

**<PERIODIC-EVENT-TRIGGERING>**

**</TD-EVENT-SLLET-PORT> </TIMING-DESCRIPTIONS>**

**SHORT-NAME>**

**<TIMING-REQUIREMENTS>**

**<SHORT-NAME>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**NAME>**

**TYPE>**

**<MAXIMUM>**

**</MAXIMUM>**

**</TD-EVENT-SLLET-PORT> <TD-EVENT-SLLET-PORT>**

**<CLOCK-REFERENCE-REF DEST=**"TDLET-ZONE-CLOCK"**>**/

SystemLevelLogicalExecutionTime/TimingExtensions/ SystemTiming/ZoneClock0**</CLOCK-REFERENCE-REF>**

SystemLevelLogicalExecutionTime/TimingExtensions/ SystemTiming/ZoneClock1**</CLOCK-REFERENCE-REF>**

SystemLevelLogicalExecutionTime/Components/Component1/

PeriodicEventTriggeringConstraintSlLetRecurrence1**</**

SystemLevelLogicalExecutionTime/TimingExtensions/

**<SHORT-NAME>**LatencyTimingConstraintSlLetDuration1**</SHORT-**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-**

SystemLevelLogicalExecutionTime/TimingExtensions/ SystemTiming/TimingDescriptionChainSlLet1**</SCOPE-REF>**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

SystemLevelLogicalExecutionTime/Components/Component1/

**</TIMING-REQUIREMENTS>**

<span id="page-205-0"></span>**A.5 Timing Description Event Occurrence**

Example/Expression/E2" ) )

Expression/ECX/avi\_DE3" ) ) > 3

<span id="page-205-1"></span>**A.5.1 Timing Description Event Occurrence - Filter Expression**

DATA-PROTOTYPE:/Example/Expression/E1" ) ) -

**</SYSTEM-TIMING>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

<sup>1</sup> // Condition 1

<sup>4</sup> // Condition 2

<sup>6</sup> // Condition 3

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<VFB-TIMING>**

Expression/E1" ) )

<span id="page-205-3"></span>**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00051.xsd"**>**

**<SHORT-NAME>**Example**</SHORT-NAME>**

**<SHORT-NAME-PATTERN /> <TIMING-DESCRIPTIONS>**

**/PORT-REF>**

**<SHORT-NAME>**Expression**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E1**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<!-- end example sllet duration/recurrence - line 101 -->**

**Listing A.14: Timing Extensions - System Level Logical Execution Time**

<sup>2</sup> TIMEX\_occurs( reference( "TD-EVENT-VARIABLE-DATA-PROTOTYPE:/Example/

<sup>7</sup> && abs( TIMEX\_timeSinceLastOccurrence( reference( "TD-EVENT-VARIABLE-

<sup>8</sup> TIMEX\_timeSinceLastOccurrence( reference( "TD-EVENT-VARIABLE-DATA-PROTOTYPE:/Example/Expression/E2" ) ) ) <= 0.0005 **Listing A.15: Event Occurrence Filter**

<sup>3</sup> || TIMEX\_occurs( reference( "TD-EVENT-VARIABLE-DATA-PROTOTYPE:/

<sup>5</sup> && TIMEX\_value( reference( "AUTOSAR-VARIABLE-INSTANCE:/Example/

<span id="page-205-2"></span>**A.5.2 Timing Description Event Occurrence - Filter Expression in ARXML**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Example/Swc1/RequiredPort**<**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Example/ SenderReceiverInterface1/DE1**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

206 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E2**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E3**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**ECX**</SHORT-NAME> <OCCURRENCE-EXPRESSION>**

**/PORT-REF>**

**/PORT-REF>**

**<TD-EVENT-COMPLEX>**

**<FORMULA>**

&&

&&

<= 0.0005)

**</FORMULA> <VARIABLES>**

;) > 3

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Example/Swc1/RequiredPort**<**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Example/Swc1/RequiredPort**<**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Example/ SenderReceiverInterface1/DE3**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

((TIMEX\_occurs(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">/Example/Expression/E1</EVENT-REF>) || TIMEX\_occurs(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">/Example/Expression/E2</EVENT-REF>))

TIMEX\_value(<VARIABLE-REF DEST="AUTOSAR-VARIABLE-INSTANCE ">/Example/Expression/ECX/avi\_DE3 </VARIABLE-REF&gt

abs(TIMEX\_timeSinceLastOccurrence(<EVENT-REF DEST="TD-

**</TARGET-DATA-PROTOYPE-REF>**

207 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

- TIMEX\_timeSinceLastOccurrence(<EVENT-REF DEST="TD-EVENT

**<CONTEXT-PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE" **>**/Example/Swc1/ProvidedPort**</CONTEXT-PORT-**

PROTOTYPE"**>**/Example/SenderReceiverInterface1/DE3

**<TARGET-DATA-PROTOYPE-REF DEST=**"VARIABLE-DATA-

EVENT-VARIABLE-DATA-PROTOTYPE"> /Example/Expression/E1</EVENT-REF>)

/Example/Expression/E2<EVENT-REF>))

**<SHORT-NAME>**avi\_DE3**</SHORT-NAME>**

**PROTOTYPE-REF>**

-VARIABLE-DATA-PROTOTYPE">

**<AUTOSAR-VARIABLE-INSTANCE>**

**<VARIABLE-INSTANCE-IREF>**

**</AUTOSAR-VARIABLE-INSTANCE>**

**</VARIABLE-INSTANCE-IREF>**

**</OCCURRENCE-EXPRESSION>**

**</VARIABLES>**

**</TD-EVENT-COMPLEX> </TIMING-DESCRIPTIONS>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Example/ SenderReceiverInterface1/DE2**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<COMPONENT-REF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/Example/Swc1

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/

**Listing A.16: AUTOSAR ARXML representation of the occurrence expression for the**

'TIMEX\_timeSinceLastOccurrence' | 'TIMEX\_angleSinceLastOccurrence' |

**Listing A.17: AUTOSAR Timing Extensions Occurrence Expression Language**

208 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Example/SenderReceiverInterface1**</REQUIRED-INTERFACE-TREF>**

**<SHORT-NAME>**SenderReceiverInterface1**</SHORT-NAME>**

**</COMPONENT-REF>**

**<SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE> <APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**Swc1**</SHORT-NAME>**

**<P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE> <R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

**ExtUnaryFuncName** : 'TIMEX\_value' |

<span id="page-207-1"></span>**A.6 Application Notes**

**<AR-PACKAGE>**

;

<span id="page-207-3"></span><span id="page-207-2"></span>**A.6.1 Application Notes - VFB Elements**

**</APPLICATION-SW-COMPONENT-TYPE>**

<span id="page-207-0"></span>**A.5.3 Timing Description Event Occurrence - Grammar**

'TIMEX\_occurs' | 'TIMEX\_hasOccurred' |

'TIMEX\_modeActive'

**<SHORT-NAME>**DE1**</SHORT-NAME>**

**<SHORT-NAME>**DE2**</SHORT-NAME>**

**<SHORT-NAME>**DE3**</SHORT-NAME>**

**<SHORT-NAME>**ProvidedPort**</SHORT-NAME>**

**<SHORT-NAME>**RequiredPort**</SHORT-NAME>**

**</VFB-TIMING>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<PORTS>**

**</PORTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

**complex event "ECX"**

**</AUTOSAR>**

**<SHORT-NAME>**Interfaces**</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE>**

Float**</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

Float**</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

Float**</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**InternalSensorData**</SHORT-NAME>**

**<SHORT-NAME>**internValueX**</SHORT-NAME>**

**<SHORT-NAME>**internValueY**</SHORT-NAME>**

**<SHORT-NAME>**internValueZ**</SHORT-NAME>**

**<SHORT-NAME>**OutputSensorData**</SHORT-NAME>**

**<SHORT-NAME>**outValueX**</SHORT-NAME>**

**<SHORT-NAME>**outValueY**</SHORT-NAME>**

**<SHORT-NAME>**outValueZ**</SHORT-NAME>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/Datatypes/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/Datatypes/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/Datatypes/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/Datatypes/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/Datatypes/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/Datatypes/

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ Interfaces/InternalSensorData**</PROVIDED-INTERFACE-TREF>**

**<SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<PORTS>**

**</PORTS>**

**</SENDER-RECEIVER-INTERFACE>**

**<P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE>**

UInt16**</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

UInt16**</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

UInt16**</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**SensorPackage**</SHORT-NAME>**

**<SENSOR-ACTUATOR-SW-COMPONENT-TYPE>**

**<SHORT-NAME>**SensorComponent**</SHORT-NAME>**

**<SHORT-NAME>**InternalSensorData**</SHORT-NAME>**

209 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<ELEMENTS>**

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

**<SHORT-NAME>**OutputComponent**</SHORT-NAME>**

**<INTERNAL-BEHAVIORS>**

**<RUNNABLES>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**<SWC-INTERNAL-BEHAVIOR>**

**<RUNNABLE-ENTITY>**

**<INTERNAL-BEHAVIORS>**

**<RUNNABLES>**

**<PORTS>**

**</PORTS>**

**<PORTS>**

**</PORTS>**

**<SWC-INTERNAL-BEHAVIOR>**

**<RUNNABLE-ENTITY>**

**</RUNNABLE-ENTITY>**

**</SENSOR-ACTUATOR-SW-COMPONENT-TYPE> <APPLICATION-SW-COMPONENT-TYPE>**

**</SWC-INTERNAL-BEHAVIOR>**

**<SHORT-NAME>**SensorBehavior**</SHORT-NAME>**

**<SHORT-NAME>**ConditioningComponent**</SHORT-NAME>**

**<SHORT-NAME>**SensorRunnable**</SHORT-NAME>**

**<SHORT-NAME>**UnprocessedSensorData**</SHORT-NAME>**

**<SHORT-NAME>**ProcessedSensorData**</SHORT-NAME>**

**<SHORT-NAME>**ConditioningBehavior**</SHORT-NAME>**

**<SHORT-NAME>**UnprocessedSensorData**</SHORT-NAME>**

**<SHORT-NAME>**ProcessedSensorData**</SHORT-NAME>**

**<SHORT-NAME>**OutputBehavior**</SHORT-NAME>**

**<SHORT-NAME>**OutputRunnable**</SHORT-NAME>**

210 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ Interfaces/InternalSensorData**</REQUIRED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ Interfaces/OutputSensorData**</PROVIDED-INTERFACE-TREF>**

**<SHORT-NAME>**ConditioningRunnable**</SHORT-NAME>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ Interfaces/InternalSensorData**</REQUIRED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ Interfaces/InternalSensorData**</PROVIDED-INTERFACE-TREF>**

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE>**

**<SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE>**

**<TIMING-DESCRIPTIONS>**

<span id="page-210-1"></span><span id="page-210-0"></span>**A.6.2 Application Notes - VFB Timing - Latency Constraints**

**<SHORT-NAME>**SensorVfbTiming**</SHORT-NAME>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**ConditioningSent**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**TopLevelComposition**</SHORT-NAME>**

**<SHORT-NAME>**sensorComponent**</SHORT-NAME>**

**<SHORT-NAME>**outputComponent**</SHORT-NAME>**

**<SHORT-NAME>**conditioningComponent**</SHORT-NAME> <TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ SensorPackage/ConditioningComponent**</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ SensorPackage/OutputComponent**</TYPE-TREF>**

**Listing A.18: SWC Descriptions and Interface Definitions**

**<SHORT-NAME>**ConditioningReceived**</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/SensorPackage/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/SensorPackage/

211 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ConditioningComponent/UnprocessedSensorData**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ InternalSensorData/internValueX**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

ConditioningComponent/ProcessedSensorData**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ InternalSensorData/internValueX**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<TYPE-TREF DEST=**"SENSOR-ACTUATOR-SW-COMPONENT-TYPE"**>**/ SensorPackage/SensorComponent**</TYPE-TREF>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<COMPONENTS>**

**</COMPONENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<SHORT-NAME>**SensorDataProduced**</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/SensorPackage/

ConditioningComponent/UnprocessedSensorData**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ InternalSensorData/internValueX**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ TimingPackage/SensorVfbTiming/ConditioningReceived**</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<LATENCY-CONSTRAINT-TYPE>**AGE**</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

TimingPackage/SensorVfbTiming/InputVfbChain**</SCOPE-REF>**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/ SensorPackage/TopLevelComposition/sensorComponent**</**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/SensorPackage/ SensorComponent/SensorBehavior/SensorRunnable**</**

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

TimingPackage/SensorVfbTiming/EOC1/ ConditioningRunnableRef**</SUCCESSOR-REF>**

212 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

TimingPackage/SensorVfbTiming/SensorDataProduced**</STIMULUS**

TimingPackage/SensorVfbTiming/InputVfbChain**</SEGMENT-REF**

**<IS-EXTERNAL>**true**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>**InputVfbLatency**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**40**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**50**</CSE-CODE-FACTOR>**

**TARGET-COMPONENT-REF>**

**<SHORT-NAME>**SensorRunnableRef**</SHORT-NAME>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**1**</CSE-CODE>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <EXECUTION-ORDER-CONSTRAINT> <SHORT-NAME>**EOC1**</SHORT-NAME>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**<SUCCESSOR-REFS>**

**EXECUTABLE-REF>**

**<EOC-EXECUTABLE-ENTITY-REF>**

**<ORDERED-ELEMENTS>**

**-REF>**

**<SEGMENT-REFS>**

**> </SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**RESPONSE-REF>**

**<SHORT-NAME>**InputVfbChain**</SHORT-NAME>**

**</SUCCESSOR-REFS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**<SUCCESSOR-REFS>**

**</SUCCESSOR-REFS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**</EXECUTION-ORDER-CONSTRAINT>**

**</ORDERED-ELEMENTS>**

**<ORDERED-ELEMENTS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**<SUCCESSOR-REFS>**

**EXECUTABLE-REF>**

**</TIMING-REQUIREMENTS>**

**</VFB-TIMING> <ECU-TIMING>**

**EXECUTABLE-REF> </EOC-EXECUTABLE-ENTITY-REF>**

**<SHORT-NAME>**SensorEcuTiming**</SHORT-NAME>**

**<EOC-EXECUTABLE-ENTITY-REF>**

<span id="page-212-1"></span><span id="page-212-0"></span>**A.6.3 Application Notes - VFB Timing - Execution Order Constraints**

**TARGET-COMPONENT-REF>**

**</SUCCESSOR-REF>**

**TARGET-COMPONENT-REF>**

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ SensorPackage/TopLevelComposition**</COMPONENT-REF>**

**Listing A.19: LatencyConstraint and related events on VfbTiming view**

**<SHORT-NAME>**SensorRunnableRef**</SHORT-NAME>**

213 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/ SensorPackage/TopLevelComposition/sensorComponent**</**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/SensorPackage/ SensorComponent/SensorBehavior/SensorRunnable**</**

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**<SHORT-NAME>**ConditioningRunnableRef**</SHORT-NAME>**

SensorPackage/TopLevelComposition/

ConditioningRunnable**</EXECUTABLE-REF>**

**<SHORT-NAME>**OutputRunnableRef**</SHORT-NAME>**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/

conditioningComponent**</TARGET-COMPONENT-REF>**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/SensorPackage/ ConditioningComponent/ConditioningBehavior/

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/ SensorPackage/TopLevelComposition/outputComponent**</**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/SensorPackage/ OutputComponent/OutputBehavior/OutputRunnable**</**

TimingPackage/SensorVfbTiming/EOC1/OutputRunnableRef

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/

conditioningComponent**</TARGET-COMPONENT-REF>**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/SensorPackage/ ConditioningComponent/ConditioningBehavior/

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/ SensorPackage/TopLevelComposition/outputComponent**</**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/SensorPackage/ OutputComponent/OutputBehavior/OutputRunnable**</**

**<FRAME-REF DEST=**"FLEXRAY-FRAME"**>**/SystemDescriptionPackage/

SystemDescriptionPackage/SampleFrCluster/FrChannel110MBit**<**

**<PHYSICAL-CHANNEL-REF DEST=**"FLEXRAY-PHYSICAL-CHANNEL"**>**/

**<TD-EVENT-TYPE>**FRAME-TRANSMITTED-ON-BUS**</TD-EVENT-TYPE>**

TimingPackage/SensorVfbTiming/EOC1/OutputRunnableRef

TimingPackage/SensorVfbTiming/EOC1/ ConditioningRunnableRef**</SUCCESSOR-REF>**

**<SHORT-NAME>**ConditioningRunnableRef**</SHORT-NAME>**

SensorPackage/TopLevelComposition/

ConditioningRunnable**</EXECUTABLE-REF>**

**<SHORT-NAME>**OutputRunnableRef**</SHORT-NAME>**

**</SUCCESSOR-REFS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**<SUCCESSOR-REFS>**

**</SUCCESSOR-REFS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**</EXECUTION-ORDER-CONSTRAINT>**

**</ORDERED-ELEMENTS>**

**</TIMING-REQUIREMENTS>**

<span id="page-213-2"></span><span id="page-213-0"></span>**A.6.4 Application Notes - COM Frame Timing**

**</TD-EVENT-FRAME>**

**EXECUTABLE-REF> </EOC-EXECUTABLE-ENTITY-REF>**

SensorFrame**</FRAME-REF>**

**/PHYSICAL-CHANNEL-REF>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>**SensorEcuChain**</SHORT-NAME>**

**Listing A.21: Event describing the point in time where data is sent on the bus**

<span id="page-213-1"></span>**A.6.5 Application Notes - COM Frame Timing - Timing Description Event Chain**

214 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</SUCCESSOR-REF>**

**TARGET-COMPONENT-REF>**

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ SensorPackage/TopLevelComposition**</COMPONENT-REF> Listing A.20: Execution Order Constraint for Three Runnable Entities**

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

<span id="page-214-3"></span>**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<SHORT-NAME>**RAcceleratorPedalPositionSensorReceived**</SHORT-**

AcceleratorPedal/RAcceleratorPedalPositionSensor**</PORT-REF**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/

AcceleratorPedalPositionSensor**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

TimingPackage/SensorEcuTiming/SensorEcuChain**</SCOPE-REF>**

**<RESPONSE-REF DEST=**"TD-EVENT-FRAME"**>**/TimingPackage/ SensorEcuTiming/DataTransmitted**</RESPONSE-REF>**

**Listing A.22: Event chain describing the sending path of data**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**Listing A.23: Latency constraint prescribing the maximum latency of sending path within**

**REF>**

**<SEGMENT-REFS>**

**REF> </SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<MAXIMUM>**

**</MAXIMUM>**

**</ECU-TIMING>**

**<VFB-TIMING>**

**</ELEMENTS>**

**the ECU**

**</TIMING-REQUIREMENTS>**

<span id="page-214-1"></span>**A.7 Application Notes - Engine Control**

**<TIMING-DESCRIPTIONS>**

**NAME>**

**>**

<span id="page-214-5"></span><span id="page-214-2"></span>**A.7.1 Application Notes - Engine Control - Requirement 1**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

<span id="page-214-4"></span><span id="page-214-0"></span>**A.6.6 Application Notes - COM Frame Timing - Latency Constraint**

**<SHORT-NAME>**SensorEcuLatency**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**400**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**EngineControlVfbTiming1**</SHORT-NAME>**

IAcceleratorPedalPositionSensor/

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/

215 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TimingPackage/SensorVfbTiming/ConditioningSent**</STIMULUS-**

TimingPackage/SensorEcuTiming/SensorEcuChain**</SEGMENT-**

**<SHORT-NAME>**PAcceleratorPedalPositionSent**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<SHORT-NAME>**RVotedPedalPositionReceived**</SHORT-NAME>**

ThrottleController/RVotedPedalPosition**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ IVotedPedalPosition/VotedPedalPosition**</DATA-ELEMENT-REF>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<SHORT-NAME>**PUnlimitedThrottlePositionSent**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

216 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/

**<SHORT-NAME>**PVotedPedalPositionSent**</SHORT-NAME>**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/

AcceleratorPedal/PAcceleratorPedalPosition**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ IAcceleratorPedalPosition/AcceleratorPedalPosition**</DATA-**

PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

AcceleratorPedalVoter/RAcceleratorPedalPosition**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ IAcceleratorPedalPosition/AcceleratorPedalPosition**</DATA-**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

AcceleratorPedalVoter/PVotedPedalPosition**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ IVotedPedalPosition/VotedPedalPosition**</DATA-ELEMENT-REF>**

PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

ThrottleController/PUnlimitedThrottlePosition**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ IUnlimitedThrottlePosition/UnlimitedThrottlePosition**</DATA**

PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<SHORT-NAME>**RUnlimitedThrottlePositionReceived**</SHORT-NAME>**

**<SHORT-NAME>**RAcceleratorPedalPositionReceived**</SHORT-NAME>**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**-ELEMENT-REF>**

**ELEMENT-REF>**

**ELEMENT-REF>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/

**-ELEMENT-REF>**

**-ELEMENT-REF>**

**RESPONSE-REF>**

**STIMULUS-REF>**

**</RESPONSE-REF>**

**</STIMULUS-REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**-REF> <SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**NAME>**

**REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

/EngineControlVfbTiming1/

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>**TimingChain1Seg0**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain1Seg1**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain1Seg1\_1**</SHORT-NAME>**

217 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ThrottleActuator/RUnlimitedThrottlePosition**</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ IUnlimitedThrottlePosition/UnlimitedThrottlePosition**</DATA**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

ThrottleActuator/PUnlimitedThrottlePositionActuator**</PORT-**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ IUnlimitedThrottlePosition/UnlimitedThrottlePosition**</DATA**

PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing

RAcceleratorPedalPositionSensorReceived**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming1/PAcceleratorPedalPositionSent**</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg0**</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming1/PAcceleratorPedalPositionSent**</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming1/RAcceleratorPedalPositionReceived

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg1**</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming1/RAcceleratorPedalPositionReceived

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming1/PVotedPedalPositionSent**</RESPONSE**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<SHORT-NAME>**PUnlimitedThrottlePositionActuatorSent**</SHORT-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg1\_1**</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming1/PVotedPedalPositionSent**</STIMULUS**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming1/RVotedPedalPositionReceived**</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg2**</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming1/RVotedPedalPositionReceived**</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming1/PUnlimitedThrottlePositionSent**</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg2\_1**</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming1/PUnlimitedThrottlePositionSent**</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg3**</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing

PUnlimitedThrottlePositionActuatorSent**</RESPONSE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg4**</SEGMENT-REF>**

RUnlimitedThrottlePositionReceived**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing

218 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

RUnlimitedThrottlePositionReceived**</RESPONSE-REF>**

**</SEGMENT-REFS>**

**-REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**RESPONSE-REF>**

**STIMULUS-REF>**

**RESPONSE-REF>**

**STIMULUS-REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

/EngineControlVfbTiming1/

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

/EngineControlVfbTiming1/

/EngineControlVfbTiming1/

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>**TimingChain1Seg2**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain1Seg2\_1**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain1Seg3**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain1Seg4**</SHORT-NAME>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

/EngineControlVfbTiming1/

/EngineControlVfbTiming1/

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**</VFB-TIMING>**

**<VFB-TIMING>**

**</TIMING-REQUIREMENTS>**

**<TIMING-DESCRIPTIONS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>**TimingChain1AllSegLatency**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**28**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**30**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**EngineControlVfbTiming2**</SHORT-NAME>**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1AllSeg**</SCOPE-REF>**

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/Components/

**<SHORT-NAME>**RThrottlePositionSensorReceived**</SHORT-NAME>**

**Listing A.24: Event Definitions and Constraints for Requirement 1**

219 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**1**</CSE-CODE>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

EngineControl**</COMPONENT-REF>**

<span id="page-218-1"></span><span id="page-218-0"></span>**A.7.2 Application Notes - Engine Control - Requirement 2**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**<SHORT-NAME>**TimingChain1AllSeg**</SHORT-NAME>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing

RAcceleratorPedalPositionSensorReceived**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing

PUnlimitedThrottlePositionActuatorSent**</RESPONSE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg0**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg1**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg1\_1**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg2**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg2\_1**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg3**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1Seg4**</SEGMENT-REF>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/ThrottleSensor/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ IThrottlePositionSensor/ThrottlePositionSensor**</DATA-**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/ThrottleSensor/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ IThrottlePosition/ThrottlePosition**</DATA-ELEMENT-REF>**

PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/BaseFuelMass/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ IThrottlePosition/ThrottlePosition**</DATA-ELEMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming2/RThrottlePositionSensorReceived**</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming2/PThrottlePositionSent**</RESPONSE-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming2/TimingChain2Seg0**</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming2/PThrottlePositionSent**</STIMULUS-**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming2/RThrottlePositionReceived**</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming2/TimingChain2Seg1**</SEGMENT-REF>**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<SHORT-NAME>**RThrottlePositionReceived**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<SHORT-NAME>**PThrottlePositionSent**</SHORT-NAME>**

RThrottlePositionSensor**</PORT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**STIMULUS-REF>**

**REF> <SEGMENT-REFS>**

**REF>**

**RESPONSE-REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SHORT-NAME>**TimingChain2Seg0**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain2Seg1**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain2AllSeg**</SHORT-NAME>**

220 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

RThrottlePosition**</PORT-REF>**

PThrottlePosition**</PORT-REF>**

**ELEMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming2/RThrottlePositionSensorReceived**</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming2/RThrottlePositionReceived**</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming2/TimingChain2Seg0**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming2/TimingChain2Seg1**</SEGMENT-REF>**

**<SHORT-NAME>**TimingChain2AllSegLatency**</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>**AGE**</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming2/TimingChain2Seg1**</SCOPE-REF>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**EngineControlVfbTiming3**</SHORT-NAME>**

**<SHORT-NAME>**PMafRateOutSent**</SHORT-NAME>**

**Listing A.25: Event Definitions and Constraints for Requirement 2**

IMafRateOut/MafRateOut**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<SHORT-NAME>**RMafRateOutReceived**</SHORT-NAME>**

IMafRateOut/MafRateOut**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

221 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/BaseFuelMass/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/

PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/Ignition/

**STIMULUS-REF>**

**RESPONSE-REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<MAXIMUM>**

**</MAXIMUM>**

**</VFB-TIMING>**

**<VFB-TIMING>**

**</TIMING-REQUIREMENTS>**

**<TIMING-DESCRIPTIONS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

<span id="page-220-1"></span><span id="page-220-0"></span>**A.7.3 Application Notes - Engine Control - Requirement 3**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

PMafRateOut**</PORT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

RMafRateOut**</PORT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**<SHORT-NAME>**PIgnitionTimingSent**</SHORT-NAME>**

**<SHORT-NAME>**RIgnitionTimingReceived**</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Components/ IngnitionActuator/RIgnitionTiming**</PORT-REF>**

**<SHORT-NAME>**TimingChain3Seg0**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain3Seg1**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain3Seg1\_1**</SHORT-NAME>**

222 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Components/Ignition/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ IIgnitionTiming/IgnitionTiming**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Interfaces/ IIgnitionTiming/IgnitionTiming**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming3/TimingChain3Seg0**</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming3/PMafRateOutSent**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming3/RMafRateOutReceived**</RESPONSE-REF**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming3/TimingChain3Seg1\_1**</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming3/RMafRateOutReceived**</STIMULUS-REF**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming3/PIgnitionTimingSent**</RESPONSE-REF**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming3/TimingChain3Seg1\_1**</SEGMENT-REF>**

RUnlimitedThrottlePositionReceived**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming3/PMafRateOutSent**</RESPONSE-REF>**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

PIgnitionTiming**</PORT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

/EngineControlVfbTiming1/

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**>**

**>**

**>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

/EngineControlVfbTiming1/

**>**

**-REF> <SEGMENT-REFS>**

**-REF> <SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-GUARANTEES>**

**<MAXIMUM>**

**</MAXIMUM>**

**</TIMING-GUARANTEES> <TIMING-REQUIREMENTS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>**TimingChain3AllSegLatency1**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**50**</CSE-CODE-FACTOR>**

223 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming3/TimingChain3AllSeg**</SCOPE-REF>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**<OFFSET-TIMING-CONSTRAINT>**

**<SHORT-NAME>**Otc**</SHORT-NAME>**

**</SEGMENT-REFS>**

**<SHORT-NAME>**TimingChain3Seg2**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain3AllSeg**</SHORT-NAME>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming3/PIgnitionTimingSent**</STIMULUS-REF**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming3/RIgnitionTimingReceived**</RESPONSE**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming3/TimingChain3Seg2**</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing

RAcceleratorPedalPositionSensorReceived**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing /EngineControlVfbTiming3/RIgnitionTimingReceived**</RESPONSE**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming1/TimingChain1AllSeg**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming2/TimingChain2Seg0**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming2/TimingChain2Seg1**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming3/TimingChain3Seg0**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming3/TimingChain3Seg1**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming3/TimingChain3Seg1\_1**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming3/TimingChain3Seg2**</SEGMENT-REF>**

**<SOURCE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/

PUnlimitedThrottlePositionActuatorSent**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/Timing/ EngineControlVfbTiming2/RThrottlePositionReceived**</TARGET-**

EngineControlVfbTiming1/

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

<span id="page-223-1"></span><span id="page-223-0"></span>**A.7.4 Application Notes - Engine Control - Requirement 4**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR>**

**</TD-EVENT-BSW-INTERNAL-BEHAVIOR> <TD-EVENT-BSW-INTERNAL-BEHAVIOR>**

**</TD-EVENT-BSW-INTERNAL-BEHAVIOR> <TD-EVENT-BSW-INTERNAL-BEHAVIOR>**

**</TD-EVENT-BSW-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</OFFSET-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**50**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**EngineControlEcuTiming**</SHORT-NAME>**

**<SHORT-NAME>**CamShaftISRActivated**</SHORT-NAME>**

**<SHORT-NAME>**CamShaftISRStarted**</SHORT-NAME>**

**<SHORT-NAME>**CamShaftIsrTerminated**</SHORT-NAME>**

224 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<BSW-MODULE-ENTITY-REF DEST=**"BSW-INTERRUPT-ENTITY"**>**/Modules/ CamShaft/CamShaftBehavior/CamShaftISR**</BSW-MODULE-ENTITY-**

**<BSW-MODULE-ENTITY-REF DEST=**"BSW-INTERRUPT-ENTITY"**>**/Modules/ CamShaft/CamShaftBehavior/CamShaftISR**</BSW-MODULE-ENTITY-**

**<BSW-MODULE-ENTITY-REF DEST=**"BSW-INTERRUPT-ENTITY"**>**/Modules/ CamShaft/CamShaftBehavior/CamShaftISR**</BSW-MODULE-ENTITY-**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**BSW-MODULE-ENTITY-ACTIVATED**</TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**BSW-MODULE-ENTITY-STARTED**</TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**BSW-MODULE-ENTITY-TERMINATED**</TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**

**Listing A.26: Event Definitions and Constraints for Requirement 3**

**<SHORT-NAME>**TimingChain3AllSegLatency2**</SHORT-NAME>**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlVfbTiming3/TimingChain3AllSeg**</SCOPE-REF>**

**REF> <MAXIMUM>**

**</MAXIMUM>**

**<MAXIMUM>**

**</MAXIMUM>**

**</VFB-TIMING>**

**<ECU-TIMING>**

**</TIMING-REQUIREMENTS>**

**<TIMING-DESCRIPTIONS>**

**REF>**

**REF>**

**REF>**

**<SHORT-NAME>**IgnitionActuatorCalculationActivated**</SHORT-NAME>**

**<SHORT-NAME>**IgnitionActuatorCalculationStarted**</SHORT-NAME>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-STARTED**<**

**<SHORT-NAME>**IgnitionActuatorCalculationTerminated**</SHORT-NAME**

**<STIMULUS-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/Timing/ EngineControlEcuTiming/CamShaftISRStarted**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/Timing/ EngineControlEcuTiming/CamShaftIsrTerminated**</RESPONSE-REF**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlEcuTiming/TimingChain4Seg1**</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/Timing/ EngineControlEcuTiming/CamShaftIsrTerminated**</STIMULUS-REF**

**<RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/Timing/ EngineControlEcuTiming/IgnitionActuatorCalculationStarted**<**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlEcuTiming/TimingChain4Seg2**</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/Timing/ EngineControlEcuTiming/IgnitionActuatorCalculationStarted**<**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/Components/ IngnitionActuator/IgnitionActuatorBehavior/ IngnitionActuatorCalculation**</RUNNABLE-REF> <TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-ACTIVATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/Components/ IngnitionActuator/IgnitionActuatorBehavior/ IngnitionActuatorCalculation**</RUNNABLE-REF>**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/Components/ IngnitionActuator/IgnitionActuatorBehavior/ IngnitionActuatorCalculation**</RUNNABLE-REF> <TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-TERMINATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**/TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<SHORT-NAME>**TimingChain4Seg1**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain4Seg2**</SHORT-NAME>**

**<SHORT-NAME>**TimingChain4Seg3**</SHORT-NAME>**

225 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**>**

**>**

**>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**/RESPONSE-REF>**

**/STIMULUS-REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/Timing/

IgnitionActuatorCalculationTerminated**</RESPONSE-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/Timing/ EngineControlEcuTiming/CamShaftISRStarted**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/Timing/

IgnitionActuatorCalculationTerminated**</RESPONSE-REF>**

**<SHORT-NAME>**TimingChain4AllSegLatency**</SHORT-NAME>**

**Listing A.27: Event Definitions and Constraints for Requirement 4**

**<SHORT-NAME>**EngineControlSwcTimingIgnition**</SHORT-NAME>**

**<SHORT-NAME>**IgnitionTimingCalculationActivated**</SHORT-NAME> <RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/Components/Ignition/

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-ACTIVATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

226 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**IgnitionTimingCalculationStarted**</SHORT-NAME>**

IngnitionBehavior/IgnitionTimingCalculation**</RUNNABLE-REF>**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlEcuTiming/TimingChain4AllSeg**</SCOPE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlEcuTiming/TimingChain4Seg1**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlEcuTiming/TimingChain4Seg2**</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlEcuTiming/TimingChain4Seg3**</SEGMENT-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlEcuTiming/TimingChain4Seg3**</SEGMENT-REF>**

EngineControlEcuTiming/

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

EngineControlEcuTiming/

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

<span id="page-225-0"></span>**A.7.5 Application Notes - Engine Control - Requirement 5**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**<CSE-CODE-FACTOR>**3**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**TimingChain4AllSeg**</SHORT-NAME>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<MAXIMUM>**

**</MAXIMUM>**

**</ECU-TIMING>**

**<SWC-TIMING>**

**</TIMING-REQUIREMENTS>**

**<TIMING-DESCRIPTIONS>**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/Components/Ignition/

**<SHORT-NAME>**IgnitionTimingCalculationTerminated**</SHORT-NAME> <RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/Components/Ignition/

**<STIMULUS-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/Timing/

IgnitionTimingCalculationActivated**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/Timing/

IgnitionTimingCalculationTerminated**</RESPONSE-REF>**

**<SHORT-NAME>**CalculateIgnitionTimingTriggeringConstraint**</**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlSwcTimingIgnition/TimingChain5**</SCOPE-REF>**

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/Components/Ignition/

227 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/Timing/ EngineControlSwcTimingIgnition/TimingChain5**</SEGMENT-REF**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-TERMINATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**/TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<PERIODIC-EVENT-TRIGGERING>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

IngnitionBehavior**</BEHAVIOR-REF>**

**<SEGMENT-REFS>**

**> </SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<MAXIMUM>**

**</MAXIMUM>**

**</SWC-TIMING>**

**</TIMING-REQUIREMENTS>**

**SHORT-NAME>**

**<SHORT-NAME>**TimingChain5**</SHORT-NAME>**

EngineControlSwcTimingIgnition/

EngineControlSwcTimingIgnition/

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**TimingChain5Latency**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

IngnitionBehavior/IgnitionTimingCalculation**</RUNNABLE-REF> <TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-STARTED**<**

IngnitionBehavior/IgnitionTimingCalculation**</RUNNABLE-REF>**

**Listing A.28: Event Definitions and Constraints for Requirement 5**

228 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</ELEMENTS>**

<span id="page-228-0"></span>**B Mentioned Class Tables**

<span id="page-228-2"></span>packages of course).

Set, Unit, UnitGroup, ViewMapSet

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-228-1"></span>**Tags:**xml.globalElement=true

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Class* **AUTOSAR**

*Base ARObject*

*Class ARElement* (abstract)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-260-0) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, ApplicationPartition, *AutosarData*

**Table B.1: ARElement**

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

5

229 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:**xml.sequenceOffset=10

*Type*, *BaseType*, BlueprintMappingSet, BswEntryRelationshipSet, [BswModuleDescription,](#page-236-0) [BswModule](#page-241-0) [Entry,](#page-241-0) BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceTo BswModuleEntryBlueprintMapping, Collection, CompuMethod, ConsistencyNeedsBlueprintSet, Constant Specification, ConstantSpecificationMappingSet, [CpSoftwareCluster,](#page-245-0) CpSoftwareClusterBinaryManifest Descriptor, CpSoftwareClusterMappingSet, CpSoftwareClusterResourcePool, CryptoEllipticCurveProps, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, Crypto SignatureScheme, DataConstr, DataExchangePoint, DataTransformationSet, DataTypeMappingSet, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2EProfileCompatibilityProps, EcucDefinitionCollection, EcucDestinationUriDefSet, EcucModuleConfigurationValues, EcucModuleDef, [EcucValueCollection,](#page-246-0) EndToEndProtectionSet, EthIp Props, EthTcpIpIcmpProps, EthTcpIpProps, EvaluatedVariantSet, FMFeature, FMFeatureMap, FM FeatureModel, FMFeatureSelectionSet, FlatMap, GeneralPurposeConnection, HwCategory, HwElement, HwType, IPSecConfigProps, IPv6ExtHeaderFilterSet, *IdsCommonElement*, IdsDesign, *Implementation*, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, LifeCycleInfoSet, LifeCycle StateDefinitionGroup, LogAndTraceMessageCollectionSet, MacSecGlobalKayProps, MacSecParticipant Set, McFunction, McGroup, ModeDeclarationGroup, ModeDeclarationMappingSet, OsTaskProxy, PhysicalDimension, PhysicalDimensionMappingSet, *PortInterface*, PortInterfaceMappingSet, [Port](#page-259-1) [PrototypeBlueprint,](#page-259-1) PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, SdgDef, SignalServiceTranslationPropsSet, SomeipSdClientEventGroup TimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroupTimingConfig, SomeipSdServerServiceInstanceConfig, SwAddrMethod, SwAxisType, SwComponentMapping Constraints, *[SwComponentType](#page-267-0)*, SwRecordLayout, SwSystemconst, [SwSystemconstantValueSet,](#page-268-1) Swc BswMapping, [System,](#page-271-0) SystemSignal, SystemSignalGroup, [TDCpSoftwareClusterMappingSet,](#page-164-2) Tcp OptionFilterSet, *[TimingExtension](#page-276-0)*, TlsConnectionGroup, TlvDataIdDefinitionSet, TransformationProps

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

intended for example to represent disclaimers and legal

4

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

Point.shortLabel

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

**Tags:**xml.sequenceOffset=20

0..1 ref If the activationReasonRepresentation is referenced from

ExecutableEntityActivationReason.

the enclosing AbstractEvent this shall be taken as an indication that the latter contributes to the activating vector of this ExecutableEntity that owns the referenced

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

<span id="page-229-0"></span>**Table B.2: AUTOSAR**

<span id="page-229-1"></span>**Table B.3: AbstractEvent**

*Base [ARElement](#page-228-2)*, *ARObject*, *[AtomicSwComponentType](#page-230-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

**Table B.4: ApplicationSwComponentType**

230 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Type*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-260-0)*, *[Sw](#page-267-0)*

*Note* This meta-class represents the abstract ability to model an event that can be taken to implement

*Class* **AUTOSAR**

*Class AbstractEvent* (abstract)

*Subclasses [BswEvent](#page-231-2)*, *[RTEEvent](#page-260-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:**atp.recommendedPackage=SwComponentTypes

*Attribute Type Mult. Kind Note*

ExecutableEntity ActivationReason

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-267-0)*

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* ARPackage.element

application software or basic software in AUTOSAR.

fileInfo Comment

activation Reason Representation

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:**atp.Splitkey=symbolProps.shortName

**Stereotypes:** atpAbstract; atpDerived

**Stereotypes:** atpAbstract

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Class AtomicSwComponentType* (abstract)

*Aggregated by* ARPackage.element

*Class AtpInstanceRef* (abstract)

InstanceRef

*Attribute Type Mult. Kind Note*

*Base ARObject*

atpContext Element (ordered)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-230-0"></span>distributed across multiple ECUs.

<span id="page-230-2"></span>Type, ServiceSwComponentType

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::AbstractStructure

a leaf (which is an instance of the target).

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base [ARElement](#page-228-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior [SwcInternalBehavior](#page-268-0) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

<span id="page-230-1"></span>**Table B.5: AtomicSwComponentType**

*Note* An M0 instance of a classifier may be represented as a tree rooted at that instance, where under each node come the sub-trees representing the instances which act as features under that node.

*Subclasses* AnyInstanceRef, ApplicationCompositeElementInPortInterfaceInstanceRef, [ComponentInComposition](#page-243-0)

atpBase AtpClassifier 1 ref This is the base from which the navigaion path starts.

5

231 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

AtpPrototype \* ref This is one particular step in the navigation path.

*[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-260-0)*, *[SwComponentType](#page-267-0) Subclasses* [ApplicationSwComponentType,](#page-229-1) [ComplexDeviceDriverSwComponentType,](#page-243-2) [EcuAbstractionSwComponent](#page-246-1)

[Type,](#page-246-1) NvBlockSwComponentType, [SensorActuatorSwComponentType,](#page-266-1) ServiceProxySwComponent

**Tags:**

ComponentType.

An instance ref specifies a navigation path from any M0 tree-instance of the base (which is a classifier) to

[InstanceRef,](#page-243-0) ComponentInSystemInstanceRef, *DataPrototypeInPortInterfaceInstanceRef*, Data PrototypeInSystemInstanceRef, InnerDataPrototypeGroupInCompositionInstanceRef, InnerPortGroupIn CompositionInstanceRef, InnerRunnableEntityGroupInCompositionInstanceRef, InstanceEventIn CompositionInstanceRef, ModeDeclarationGroupPrototypeInSystemInstanceRef, *ModeGroupInAtomic SwcInstanceRef*, ModeInBswModuleDescriptionInstanceRef, [ModeInSwcInstanceRef,](#page-43-2) Operation ArgumentInComponentInstanceRef, *OperationInAtomicSwcInstanceRef*, OperationInSystemInstance Ref, PModeInSystemInstanceRef, ParameterDataPrototypeInSystemInstanceRef, ParameterInAtomicS WCTypeInstanceRef, PortGroupInSystemInstanceRef, *PortInCompositionTypeInstanceRef*, RModeIn AtomicSwcInstanceRef, RteEventInCompositionInstanceRef, RteEventInEcuInstanceRef, RteEventIn SystemInstanceRef, RunnableEntityInCompositionInstanceRef, SwcServiceDependencyInSystem InstanceRef, *TriggerInAtomicSwcInstanceRef*, TriggerInSystemInstanceRef, VariableAccessInEcu InstanceRef, VariableDataPrototypeInCompositionInstanceRef, VariableDataPrototypeInSystemInstance Ref, VariableInAtomicSWCTypeInstanceRef, *VariableInAtomicSwcInstanceRef*, VariableInComponent

**Stereotypes:** atpSplitable

the terminal of the navigation path.

**Stereotypes:** atpAbstract

4

atpTarget AtpFeature 1 ref This is the target of the instance ref. In other words it is

**Table B.6: AtpInstanceRef**

*Note* A Boolean value denotes a logical condition that is either 'true' or 'false'. It can be one of "0", "1", "true",

**Table B.7: Boolean**

*Note* Base class of various kinds of events which are used to trigger a BswModuleEntity of this BSW module or

intended as an input to configure the required API of the BSW Scheduler.

disabledInMode [ModeDeclaration](#page-256-1) \* iref The modes, in which this event is disabled.

startsOnEvent [BswModuleEntity](#page-239-0) 0..1 ref The entity which is started by the event.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation

**Tags:**atp.recommendedPackage=BswImplementations

<span id="page-231-0"></span>**Table B.8: BswEvent**

*Note* Contains the implementation specific information in addition to the generic specification (BswModule

*Base [ARElement](#page-228-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-253-0)*, *Implementation*, *MultilanguageReferrable*,

5

232 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Description and BswBehavior). It is possible to have several different BswImplementations referring to

<span id="page-231-2"></span>cluster. The event is local to the BSW module or cluster. The short name of the meta-class instance is

\* ref The existence of this reference indicates that the usage of

DistinguishedPartitions.

**Stereotypes:** atpSplitable

DescriptionInstanceRef

the event is limited to the context of the referred Bsw

**Tags:**atp.Splitkey=disabledInMode.contextMode DeclarationGroup, disabledInMode.targetMode **InstanceRef implemented by:**ModeInBswModule

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Class AtpInstanceRef* (abstract)

<span id="page-231-1"></span>"false" **Tags:**

*Class BswEvent* (abstract)

*Aggregated by* [BswInternalBehavior.](#page-233-0)[event](#page-233-1)

*Class* **BswImplementation**

*Aggregated by* ARPackage.element

the same BswBehavior.

*PackageableElement*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

BswDistinguished Partition

context Limitation xml.xsd.customType=BOOLEAN xml.xsd.pattern=0|1|true|false

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Subclasses* BswOperationInvokedEvent, *BswScheduleEvent*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[AbstractEvent](#page-229-0)*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

xml.xsd.type=string

*Primitive* **Boolean**

implementation is based. The numbering contains three levels (major, minor, revision) which are defined by

• since ARElement cannot be splitted, but we want supply the implementation later, the Bsw Implementation is not aggregated in BswBehavior

This relation is made as an association because • it follows the pattern of the SWCT

configuration values for this BswImplementation. If the BswImplementation represents a cluster of several modules, more than one EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at most one such element can be referred.

configuration values for this module or module cluster.

on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a vendor specific name. This parameter is used to specify the vendor specific name. In total, the implementation specific API name is generated as follows: <Module Name>\_<vendorId>\_ <vendorApiInfix>\_<API name from

E.g. assuming that the vendorId of the implementer is 123 and the implementer chose a vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS

This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for modules with

> • the vendor specific EcucModuleDef used in this BswImplementation if it represents a single

• several EcucModuleDefs used in this Bsw Implementation if it represents a cluster of

• one or no EcucModuleDefs used in this Bsw Implementation if it represents a library

will translate to Can\_123\_v11r456\_Write.

\* ref Reference to the set of preconfigured (i.e. fixed)

**Tags:**xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

4

vendorApiInfix Identifier 0..1 attr In driver modules which can be instantiated several times

**Table B.9: BswImplementation**

233 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

SWS>.

upper multiplicity =1.

module

modules

**Tags:**xml.roleWrapperElement=true

See also SWS\_BSW\_00102.

behavior [BswInternalBehavior](#page-233-0) 0..1 ref The behavior of this implementation.

EcucModuleDef \* ref Reference to

RevisionLabelString 0..1 attr Version of the AUTOSAR Release on which this

AUTOSAR.

*Class* **BswImplementation**

EcucModule ConfigurationValues

EcucModule ConfigurationValues

arRelease Version

preconfigured Configuration

recommended Configuration

vendorSpecific ModuleDef

be available for each instance of the Basic Software Module. The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the Basic Software Module's

implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

selects the options of the Schedule Manager API

atp.Splitkey=bswPerInstanceMemoryPolicy, bswPer InstanceMemoryPolicy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

the options of the Schedule Manager API generation.

atp.Splitkey=clientPolicy, clientPolicy.variationPoint.short

atp.Splitkey=entity.shortName, entity.variationPoint.short

atp.Splitkey=event.shortName, event.variationPoint.short

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

enclosing BswModuleEntity can be executed. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=distinguishedPartition.shortName, distinguishedPartition.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Indicates an abstract partition context in which the

xml.sequenceOffset=60

xml.sequenceOffset=5

xml.sequenceOffset=10

\* aggr Policy for a arTypedPerInstanceMemory The policy

*Class* **BswInternalBehavior**

<span id="page-233-3"></span>arTypedPer Instance Memory

bswPerInstance MemoryPolicy

distinguished Partition

Description.

*Referrable*, *[Referrable](#page-260-0)*

BswPerInstance MemoryPolicy

BswDistinguished Partition

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Aggregated by AtpClassifier*.atpFeature, [BswModuleDescription](#page-236-0)[.internalBehavior](#page-237-0)

*Note* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-253-0)*, *[InternalBehavior](#page-255-0)*, *Multilanguage*

<span id="page-233-0"></span>Scheduler. It is possible to have several different BswInternalBehaviors referring to the same BswModule

[VariableDataPrototype](#page-279-0) \* aggr Defines an AUTOSAR typed memory-block that needs to

objects.

**Tags:**

generation.

**Tags:**

**Tags:**

Label

**Tags:**

**Tags:**

Label

**Tags:**

Label

5

234 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

clientPolicy BswClientPolicy \* aggr Policy for a requiredClientServerEntry. The policy selects

<span id="page-233-2"></span>entity [BswModuleEntity](#page-239-0) \* aggr A code entity for which the behavior is described

<span id="page-233-1"></span>event [BswEvent](#page-231-2) \* aggr An event required by this module behavior.

\* aggr Policy for an ExclusiveArea in this BswInternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

**Tags:**atp.Splitkey=includedDataTypeSet

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Policy for an internalTriggeringPoint in this BswInternal

**Stereotypes:** atpSplitable; atpVariation

\* aggr Implementation policy for the reception of mode switches. **Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=modeSenderPolicy, modeSender

Behavior. The policy selects the options of the Schedule

atp.Splitkey=parameterPolicy, parameterPolicy.variation

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=25

xml.sequenceOffset=20

Manager API generation.

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

module for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

xml.sequenceOffset=2

Manager API generation.

\* aggr An internal triggering point.

**Tags:**

**Tags:**

**Tags:**

BswModeSenderPolicy \* aggr Implementation policy for providing a mode group.

parameterPolicy BswParameterPolicy \* aggr Policy for a perInstanceParameter in this BswInternal

5

235 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:**

**Tags:**

Point.shortLabel

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

**Tags:**atp.Splitkey=includedModeDeclarationGroupSet

atp.Splitkey=internalTriggeringPoint.shortName, internal

Behavior.. The policy selects the options of the Schedule

atp.Splitkey=internalTriggeringPointPolicy, internal TriggeringPointPolicy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=modeReceiverPolicy, modeReceiver

API generation.

**Tags:**

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a basic software

The policy selects the options of the Schedule Manager

4

*Class* **BswInternalBehavior**

Policy

BswExclusiveArea

IncludedMode DeclarationGroupSet

Point

BswInternalTriggering

BswInternalTriggering

BswModeReceiver

Policy

PointPolicy

exclusiveArea Policy

includedData TypeSet

includedMode Declaration GroupSet

internal TriggeringPoint

internal TriggeringPoint Policy

modeReceiver Policy

modeSender Policy

4

Behavior.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Label

sendPolicy BswDataSendPolicy \* aggr Policy for a providedData. The policy selects the options

5

236 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* aggr Describes a read only memory object containing

software emulation of calibration data.

\* aggr Data reception policy for inter-partition and/or inter-core

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Optional definition of one or more prefixes to be used for

**Stereotypes:** atpSplitable; atpVariation

NamePrefix.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of the Schedule Manager API generation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Policy for a releasedTrigger. The policy selects the

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

to support implementation variants. **Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=45

xml.sequenceOffset=55

communication.

Point.shortLabel

the BswScheduler.

xml.sequenceOffset=50

characteristic value(s) needed by this BswInternal Behavior. The role name perInstanceParameter is chosen in analogy to the similar role in the context of SwcInternal

In contrast to constantMemory, this object is not allocated locally by the module's code, but by the BSW Scheduler and it is accessed from the BSW module via the BSW Scheduler API. The main use case is the support of

The aggregation is subject to variability with the purpose

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=receptionPolicy, receptionPolicy.variation

options of the Schedule Manager API generation.

atp.Splitkey=releasedTriggerPolicy, releasedTrigger

atp.Splitkey=schedulerNamePrefix.shortName, scheduler

atp.Splitkey=sendPolicy, sendPolicy.variationPoint.short

*Class* **BswInternalBehavior**

receptionPolicy BswDataReception Policy

BswReleasedTrigger

BswSchedulerName

Policy

Prefix

releasedTrigger Policy

schedulerName

Prefix

ParameterData Prototype

perInstance Parameter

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

**Tags:**atp.Splitkey=variationPointProxy.shortName

The aggregation is subject to variability with the purpose to support the conditional existence of ServiceNeeds. The aggregation is splitable in order to support that ServiceNeeds might be provided in later development

particular item.

steps.

**Tags:**

calls.

**Tags:**

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

<span id="page-236-1"></span>**Table B.10: BswInternalBehavior**

*Base ARObject*, *[BswModuleEntity](#page-239-0)*, *[ExecutableEntity](#page-247-0)*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

interruptSource String 0..1 attr Allows a textual documentation of the intended interrupt

<span id="page-236-0"></span>**Table B.11: BswInterruptEntity**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it describes a BSW module, the short name of this element equals the name of the BSW module.

*Base [ARElement](#page-228-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-260-0)*

5

237 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

source.

BswInterruptCategory 0..1 attr Category of the interrupt

4

*Class* **BswInternalBehavior**

BswService Dependency

BswTriggerDirect Implementation

*Class* **BswInterruptEntity**

*Aggregated by* [BswInternalBehavior.](#page-233-0)[entity](#page-233-2)

*Class* **BswModuleDescription**

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* BSW module entity, which is designed to be triggered by an interrupt.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=BswModuleDescriptions

*Attribute Type Mult. Kind Note*

service Dependency

triggerDirect Implementation

variationPoint Proxy

interrupt Category

4

expectedEntry [BswModuleEntry](#page-241-0) \* ref Indicates an entry which is required by this module.

BswModuleDependency \* aggr Describes the dependency to another BSW module.

**Tags:**

**Tags:**

**Tags:**

[BswModuleEntry](#page-241-0) \* ref Specifies an entry provided by this module which can be

**Tags:**

Splitable>>.

Scheduler.

**Tags:**

5

238 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=65

**Tags:**xml.sequenceOffset=5

<span id="page-237-0"></span>internalBehavior [BswInternalBehavior](#page-233-0) \* aggr The various BswInternalBehaviors associated with a Bsw

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by the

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

ModuleDescription can be distributed over several physical files. Therefore the aggregation is <<atp

AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally chosen.

which can be called from another partition or core.This entry is declared locally to this context and will be connected to the requiredClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=providedClientServerEntry.shortName, providedClientServerEntry.variationPoint.shortLabel

atp.Splitkey=internalBehavior.shortName

\* aggr Specifies that this module provides a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=45

*Class* **BswModuleDescription**

SwComponent Documentation

bswModule Dependency

bswModule Documentation

implemented Entry

providedClient ServerEntry

BswModuleClientServer

Entry

order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData of another or the same module via the configuration of the BSW Scheduler.

atp.Splitkey=providedData.shortName, provided

module or cluster. It can be connected to the required ModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via ports by an associated ServiceSwComponentType, EcuAbstraction SwComponentType or ComplexDeviceDriverSw

atp.Splitkey=providedModeGroup.shortName, provided

connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated ServiceSwComponentType, Ecu AbstractionSwComponentType or ComplexDeviceDriver

**Stereotypes:** atpSplitable; atpVariation

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr A set of modes which is owned and provided by this

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module requires a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=35

xml.sequenceOffset=50

atp.Splitkey=releasedTrigger.shortName, released

which can be implemented on another partition or core.This entry is declared locally to this context and will be connected to the providedClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=requiredClientServerEntry.shortName, requiredClientServerEntry.variationPoint.shortLabel

xml.sequenceOffset=55

ComponentType.

xml.sequenceOffset=25

SwComponentType.

**Tags:**

**Tags:**

Scheduler.

**Tags:**

5

239 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-238-1"></span>releasedTrigger [Trigger](#page-278-1) \* aggr A Trigger released by this module or cluster. It can be

4

**Tags:**

<span id="page-238-2"></span>providedData [VariableDataPrototype](#page-279-0) \* aggr Specifies a data prototype provided by this module in

*Class* **BswModuleDescription**

[ModeDeclarationGroup](#page-256-0)

BswModuleClientServer

Entry

[Prototype](#page-256-0)

<span id="page-238-0"></span>providedMode Group

requiredClient ServerEntry

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module or cluster depends on a certain

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* ref A mode group which is accessed via API call by this

required by this module or cluster. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

entity. It shall be a ModeDeclarationGroupPrototype

atp.Splitkey=accessedModeGroup.modeDeclaration GroupPrototype, accessedModeGroup.variation

xml.sequenceOffset=40

atp.Splitkey=requiredTrigger.shortName, required

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=60

xml.sequenceOffset=30

BswScheduler.

BswScheduler.

**Tags:**

**Tags:**

5

240 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Point.shortLabel

**Tags:**

<span id="page-239-2"></span>requiredTrigger [Trigger](#page-278-1) \* aggr Specifies that this module or cluster reacts upon an

<span id="page-239-0"></span>**Table B.12: BswModuleDescription**

*Note* Specifies the smallest code fragment which can be described for a BSW module or cluster within

atp.Splitkey=requiredData.shortName, required

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

atp.Splitkey=requiredModeGroup.shortName, required

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

4

<span id="page-239-3"></span>requiredData [VariableDataPrototype](#page-279-0) \* aggr Specifies a data prototype required by this module in oder

**Tags:**

*Class* **BswModuleDescription**

[ModeDeclarationGroup](#page-256-0)

[Prototype](#page-256-0)

*Class BswModuleEntity* (abstract)

AUTOSAR.

*Aggregated by* [BswInternalBehavior.](#page-233-0)[entity](#page-233-2)

[Prototype](#page-256-0)

accessedMode Group

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Subclasses* BswCalledEntity, [BswInterruptEntity,](#page-236-1) BswSchedulableEntity

*Attribute Type Mult. Kind Note*

[ModeDeclarationGroup](#page-256-0)

*Base ARObject*, *[ExecutableEntity](#page-247-0)*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

<span id="page-239-1"></span>requiredMode Group

\* ref Activation point used by the module entity to activate one

**Stereotypes:** atpSplitable; atpVariation

activationPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref A mode group which is managed by this entity. It shall be

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

with exclusive areas, header file names. Details are defined in the SWS RTE.

0..1 ref A prefix to be used in generated names for the Bsw

atp.Splitkey=dataSendPoint.shortName, dataSend

It shall be a BswTrigger released (i.e. owned) by this

atp.Splitkey=issuedTrigger.trigger, issuedTrigger.variation

a ModeDeclarationGroupPrototype provided by this

atp.Splitkey=managedModeGroup.modeDeclaration GroupPrototype, managedModeGroup.variation

ModuleScheduler in the context of this BswModuleEntity, for example entry point prototypes, macros for dealing

The prefix supersedes default rules for the prefix of those

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=activationPoint.bswInternalTriggeringPoint,

The variability of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which

atp.Splitkey=callPoint.shortName, callPoint.variation

atp.Splitkey=dataReceivePoint.shortName, dataReceive

or more internal triggers.

**Tags:**

doesn't.

**Tags:**

**Tags:**

**Tags:**

[BswModuleEntry](#page-241-0) 0..1 ref The entry which is implemented by this module entity.

**Tags:**

**Tags:**

names.

**Table B.13: BswModuleEntity**

241 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

module or cluster.

Point.shortLabel

module or cluster.

Point.shortLabel

issuedTrigger [Trigger](#page-278-1) \* ref A trigger issued by this entity via BSW Scheduler API call.

BswVariableAccess \* aggr The data is received via the BSW Scheduler.

Point.shortLabel

4

callPoint BswModuleCallPoint \* aggr A call point used in the code of this entity.

dataSendPoint BswVariableAccess \* aggr The data is sent via the BSW Scheduler.

*Class BswModuleEntity* (abstract) activationPoint BswInternalTriggering Point

dataReceive Point

implemented Entry

managedMode Group

schedulerName

Prefix

[ModeDeclarationGroup](#page-256-0)

BswSchedulerName

[Prototype](#page-256-0)

Prefix

*Class* **BswModuleEntry**

*Aggregated by* ARPackage.element

argument (ordered)

execution Context

function Prototype Emitter

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:**atp.recommendedPackage=BswModuleEntrys

*Referrable*, *PackageableElement*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

BswImplementation.

*Note* This class represents a single API entry (C-function prototype) into the BSW module or cluster.

*Base [ARElement](#page-228-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-253-0)*, *Multilanguage*

bswEntryKind BswEntryKindEnum 0..1 attr This describes whether the entry is concrete or abstract.

callType BswCallType 0..1 attr The type of call associated with this service.

isReentrant [Boolean](#page-231-1) 0..1 attr Reentrancy from the viewpoint of function callers:

isSynchronous [Boolean](#page-231-1) 0..1 attr Synchronicity from the viewpoint of function callers:

returnType SwServiceArg 0..1 aggr The return type belonging to this bswModuleEntry.

role Identifier 0..1 attr Specifies the role of the entry in the given context. It shall

5

242 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-241-0"></span>The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules for "infixes" apply, see description of class

SwServiceArg \* aggr An argument belonging to this BswModuleEntry.

**Tags:**

concrete.

BswExecutionContext 0..1 attr Specifies the execution context which is required (in case

NameToken 0..1 attr This attribute is used to control the generation of function

Point.shortLabel

xml.sequenceOffset=45

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=25

**Tags:**xml.sequenceOffset=30

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

vh.latestBindingTime=blueprintDerivationTime

If the attribute is missing the entry is considered as

of entries into this module) or guaranteed (in case of entries called from this module) for this service.

prototypes. If set to "RTE", the RTE generates the function prototypes in the Module Interlink Header File.

before the service has finished.

before is has finished.

**Tags:**xml.sequenceOffset=15

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=10

• true: Enables the service to be invoked again,

• false: It is prohibited to invoke the service again

• true: This calls a synchronous service, i.e. the service is completed when the call returns. • false: The service (on semantical level) may not

be complete when the call returns.

be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one instance).

Interfaces of AUTOSAR basic software. For

0..1 attr Denotes the implementation policy as a standard function

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

diagnostic routines to support the case where input and output arguments are allocated in a shared buffer and might unintentionally overwrite input arguments by tentative write operations to output arguments.

This situation can happen during sliced execution or while output parameters are arrays (call by reference). The value true means that the ClientServerOperation is aware of the usage of a shared buffer and takes precautions to avoid unintentional overwrite of input arguments. If the attribute does not exist or is set to false the Client ServerOperation does not have to consider the usage of a

vh.latestBindingTime=blueprintDerivationTime

proprietary identification. **Tags:**xml.sequenceOffset=5

**Tags:**xml.sequenceOffset=35

non-standardized interfaces, it can optionally be used for

call, inline function or macro. This has to be specified on interface level because it determines the signature of the

4

call.

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

**Tags:**

Point.shortLabel

shared buffer.

operation.

<span id="page-242-0"></span>**Table B.14: BswModuleEntry**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*,

*Aggregated by* ApplicationInterface.command, *AtpClassifier*.atpFeature, ClientServerInterface.operation, Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, ServiceInterface.method

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

diagArgIntegrity [Boolean](#page-231-1) 0..1 attr This attribute shall only be used in the implementation of

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

**Table B.15: ClientServerOperation**

243 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

*Class* **BswModuleEntry**

SwServiceImplPolicy

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

Enum

*Class* **ClientServerOperation**

*[Referrable](#page-260-0)*

swServiceImpl Policy

argument (ordered)

*Class* **ComplexDeviceDriverSwComponentType**

*[ComponentType](#page-267-0)*

*Class* **ComponentInCompositionInstanceRef**

*Base ARObject*, *[AtpInstanceRef](#page-230-1)*

base [CompositionSw](#page-243-1)

[component](#page-55-2)

[ComponentType](#page-243-1)

[SwComponent](#page-267-1) [Prototype](#page-267-1)

[SwComponent](#page-267-1) [Prototype](#page-267-1)

*Class* **CompositionSwComponentType**

*Aggregated by* ARPackage.element

*Attribute Type Mult. Kind Note*

CompositionSwComponentType.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Attribute Type Mult. Kind Note*

structures of software-components can be created. **Tags:**atp.recommendedPackage=SwComponentTypes

*Aggregated by* ARPackage.element

hardware Element

context Component (ordered)

target Component

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:**atp.recommendedPackage=SwComponentTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition::InstanceRefs

*Note* The ComplexDeviceDriverSwComponentType is a special AtomicSwComponentType that has direct

*Base [ARElement](#page-228-2)*, *ARObject*, *[AtomicSwComponentType](#page-230-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

**Table B.16: ComplexDeviceDriverSwComponentType**

*Note* The ComponentInCompositionInstanceRef points to a concrete SwComponentPrototype within a

*Aggregated by* DiagnosticJ1939SwMapping.swComponentPrototype, [EOCEventRef.](#page-129-0)[component,](#page-129-3) [EOCExecutableEntity](#page-129-1)

**Table B.17: ComponentInCompositionInstanceRef**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by Sw

*Base [ARElement](#page-228-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

244 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-260-0)*, *[SwComponentType](#page-267-0)*

[Ref](#page-129-1)[.component,](#page-129-4) [ExecutionTimeConstraint.](#page-138-0)[component,](#page-138-4) *[TDEventSwc](#page-63-4)*[.component,](#page-63-5) *[TDEventVfb](#page-55-0)*[.](#page-55-2)

0..1 ref **Stereotypes:** atpDerived

<span id="page-243-1"></span>0..1 ref **Tags:**xml.sequenceOffset=30

ComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means, hierarchical

**Tags:**xml.sequenceOffset=10

\* ref The context for the scope of this timing event. **Tags:**xml.sequenceOffset=20

ComplexDeviceDriverSwComponentType introduces the possibility to link from the software representation to its hardware description provided by the ECU Resource Template.

access to hardware on an ECU and which is therefore linked to a specific ECU or specific hardware. The

*Type*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-260-0)*, *[Sw](#page-267-0)*

HwDescriptionEntity \* ref Reference from the ComplexDeviceDriverSwComponent

<span id="page-243-2"></span><span id="page-243-0"></span>Type to the description of the used HwElements.

composition. The aggregation of SwComponentPrototype is subject to variability with the purpose to support the conditional existence of a SwComponentPrototype. Please be aware: if the conditional existence of Sw ComponentPrototypes is resolved post-build the deselected SwComponentPrototypes are still contained in the ECUs build but the instances are inactive in that they

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an empty CompositionSwComponentType to e.g. a supplier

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

\* ref Reference to the ConstantSpecificationMapping to be

**Tags:**atp.Splitkey=constantValueMapping

4

\* aggr The instantiated components that are part of this

are not scheduled by the RTE.

for filling the internal structure.

vh.latestBindingTime=postBuild

Details are refined by subclasses.

**Tags:**

**Tags:**

Spec.

5

245 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Point.shortLabel

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

Point.shortLabel

**Stereotypes:** atpSplitable; atpVariation

extract during the ECU integration.

*Class* **CompositionSwComponentType**

<span id="page-244-0"></span>[Prototype](#page-267-1)

component [SwComponent](#page-267-1)

constantValue Mapping

ConstantSpecification MappingSet

used ApplicationDataTypes in PortInterfaces.

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of CompositionSwComponentTypes. In this case it would be reasonable to be able to also provide the intended mapping to the ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementors mainly because the RTE generator is not concerned about the CompositionSwComponent

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner PortPrototype matches then the mapping to ImplementationDataTypes is not impacting

RTE Events, in particular for instance specific scheduling.

atp.Splitkey=instantiationRTEEventProps.shortLabel, instantiationRTEEventProps.variationPoint.shortLabel

4

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

Types.

**Tags:**

integrated and build individually. It defines the sub-set of hierarchical tree(s) of Software Components belonging to this CP Software Cluster. Resources required or provided by this CP Software Cluster are

PositiveInteger 0..1 attr This attribute represents the value of the id of the

Assignments

atp.Status=draft

**Tags:**

5

246 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-245-0"></span>**Table B.18: CompositionSwComponentType**

*Note* This meta class provides the ability to define a CP Software Cluster. Each CP Software Cluster can be

*Base [ARElement](#page-228-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

compatibility.

**Stereotypes:** atpSplitable

**Tags:**atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

corresponding CP software cluster.

**Stereotypes:** atpSplitable; atpVariation

Assignment.variationPoint.shortLabel

vh.latestBindingTime=postBuild

atp.Splitkey=swComponentAssignment, swComponent

\* aggr This is the collection of SwComponentPrototype

*Class* **CompositionSwComponentType**

InstantiationRTEEvent

*Package* M2::AUTOSARTemplates::SystemTemplate::SoftwareCluster

atp.recommendedPackage=CpSoftwareClusters

given in the according mappings.

*Attribute Type Mult. Kind Note*

Props

*Class* **CpSoftwareCluster**

**Tags:**

*Aggregated by* ARPackage.element

softwareCluster

swComponent Assignment

Id

atp.Status=draft

SwComponent PrototypeAssignment

*Element*, *[Referrable](#page-260-0)*

dataType Mapping

instantiation RTEEventProps

\* ref Software Components in the context of a CompositionSw

**Stereotypes:** atpSplitable; atpVariation

<span id="page-246-1"></span>vh.latestBindingTime=systemDesignTime

ComponentType belonging to this CP Software Cluster. This reference can be used to describe the belonging SWCs when the CP Software Cluster is described out of the context of a System, e.g. reusable CP Software

atp.Splitkey=swComposition.compositionSwComponent Type, swComposition.variationPoint.shortLabel

4

**Table B.19: CpSoftwareCluster**

*Note* The ECUAbstraction is a special AtomicSwComponentType that resides between a software-component

*Base [ARElement](#page-228-2)*, *ARObject*, *[AtomicSwComponentType](#page-230-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-246-0"></span>**Table B.20: EcuAbstractionSwComponentType**

*Base [ARElement](#page-228-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

that wants to access ECU periphery and the Microcontroller Abstraction. The EcuAbstractionSw ComponentType introduces the possibility to link from the software representation to its hardware

*Type*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-260-0)*, *[Sw](#page-267-0)*

HwDescriptionEntity \* ref Reference from the EcuAbstractionComponentType to the

**Tags:**

ecuExtract [System](#page-271-0) 0..1 ref Represents the extract of the System Configuration that is

**Table B.21: EcucValueCollection**

247 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

description of the used HwElements.

\* ref References to the configuration of individual software modules that are present on this ECU. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpSplitable; atpVariation

> ecucValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Configuration Description.

relevant for the ECU configured with that ECU

atp.Splitkey=ecucValue.ecucModuleConfigurationValues,

Cluster.

**Tags:**

atp.Status=draft

*Class* **CpSoftwareCluster** swComposition [CompositionSw](#page-243-1)

[ComponentType](#page-243-1)

*Class* **EcuAbstractionSwComponentType**

*[ComponentType](#page-267-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-260-0)*

ConfigurationValues

*Note* This represents the anchor point of the ECU configuration description. **Tags:**atp.recommendedPackage=EcucValueCollections

*Aggregated by* ARPackage.element

*Class* **EcucValueCollection**

*Aggregated by* ARPackage.element

ecucValue EcucModule

hardware Element

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

description provided by the ECU Resource Template. **Tags:**atp.recommendedPackage=SwComponentTypes

<span id="page-247-0"></span>\* aggr If the ExecutableEntity provides at least one activation

executable entity execution.

canEnter ExclusiveArea \* ref This means that the executable entity can enter/leave the

reentrancyLevel ReentrancyLevelEnum 0..1 attr The reentrancy level of this ExecutableEntity. See the

runsInside ExclusiveArea \* ref The executable entity runs completely inside the

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this code entity. Via an

<span id="page-247-1"></span>**Table B.22: ExecutableEntity**

*Note* Base class for several means how to describe the ExecutionTime of software. The required context

*Subclasses* AnalyzedExecutionTime, MeasuredExecutionTime, RoughEstimateOfExecutionTime, Simulated

5

248 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime

information is provided through this class. *Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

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

disabled for this ExecutableEntity.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref This represents the set of ExclusiveAreaNestingOrders recognized by this ExecutableEntity.

Reason element the RTE resp. BSW Scheduler shall provide means to read the activation vector of this

If no activationReason element is provided the feature of being able to determine the activating RTEEvent is

referenced exclusive area through explicit API calls.

starts of an ExecutableEntity are guaranteed to be

documentation of the enumeration type ReentrancyLevel

Please note that nonReentrant interfaces can have also reentrant or multicoreReentrant implementations, and reentrant interfaces can also have multicoreReentrant

atp.Splitkey=canEnter.exclusiveArea, canEnter.variation

*Class ExecutableEntity* (abstract)

*Note* Abstraction of executable code.

*Subclasses [BswModuleEntity](#page-239-0)*, [RunnableEntity](#page-262-0)

ExecutableEntity ActivationReason

ExclusiveAreaNesting

Order

*Class ExecutionTime* (abstract)

ExecutionTime *Aggregated by* [ResourceConsumption.](#page-260-3)[executionTime](#page-261-0)

activation Reason

exclusiveArea NestingOrder

minimumStart Interval

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

4

exclusiveArea ExclusiveArea 0..1 ref Reference to the ExclusiveArea this execution time is

executableEntity [ExecutableEntity](#page-247-0) 0..1 ref The executable entity for which this execution time is

hwElement HwElement 0..1 ref The hardware element (e.g. type of ECU) for which the

includedLibrary DependencyOnArtifact \* ref If this dependency is specified, the execution time of the

softwareContext SoftwareContext 0..1 aggr Provides information on the detailed SoftwareContext

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Note* An instance of Float is an element from the set of real numbers.

*Package* M2::AUTOSARTemplates::GenericStructure::FormulaLanguage

xml.xsd.customType=FLOAT xml.xsd.type=double

*Class* <<atpMixedString>> *FormulaExpression* (abstract)

specified in the specialization.

*Attribute Type Mult. Kind Note*

[ConditionFormula](#page-40-0)

**Table B.23: ExecutionTime**

<span id="page-248-0"></span>**Table B.24: Float**

*Note* This class represents the syntax of the formula language. The class is modeled as an abstract class in

*Subclasses* CompuGenericMath, EcucConditionFormula, EcucParameterDerivationFormula, *FMFormulaByFeatures*

atpReference [Referrable](#page-260-0) \* ref The referable object shall yield a numerical / boolean

order to be specialized into particular use cases. For each use case the referable objects might be

*AndAttributes*, *SwSystemconstDependentFormula*, [TDEventOccurrenceExpressionFormula,](#page-85-1) [Timing](#page-40-0)

value.

[Referrable](#page-260-0) \* ref The referable object shall yield a string value.

**Table B.25: FormulaExpression**

249 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

provided for.

described.

HardwareConfiguration 0..1 aggr Provides information on the HardwareConfiguration used

runnable.

MemorySectionLocation \* aggr Provides information on the MemorySectionLocation

to specify this ExecutionTime.

library code is included in the execution time data for the

which is involved in the ExecutionTime description.

used to provide the ExecutionTime description.

execution time is specified.

*Class ExecutionTime* (abstract)

hardware Configuration

memorySection Location

*Primitive* **Float**

*Base ARObject*

atpString Reference <span id="page-248-1"></span>**Tags:**

*Attribute Type Mult. Kind Note*

Should not be confused with a static byte length reserved for each frame by some platforms (e.g. FlexRay). The frameLength of zero bytes is allowed. Please consider also TPS\_SYST\_02255.

atpVariation: The content of a frame can be variable.

atp.Splitkey=pduToFrameMapping.shortName, pduTo

**Stereotypes:** atpSplitable; atpVariation

FrameMapping.variationPoint.shortLabel vh.latestBindingTime=postBuild

sync messages are transmitted.

management.

Point.shortLabel

another.

**Tags:**

the network messages sent on behalf of global time

GlobalTimeDomain to actively update the global time information as it is routed from one GlobalTimeDomain to

atp.Splitkey=gateway.shortName, gateway.variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

0..1 aggr Defintion of attributes for rate and offset correction.

*Class Frame* (abstract)

*Aggregated by* ARPackage.element

*Class* **GlobalTimeDomain**

*Aggregated by* ARPackage.element

pduToFrame Mapping

globalTime CorrectionProps <span id="page-249-0"></span>frame sent on a channel.

*Subclasses AbstractEthernetFrame*, CanFrame, FlexrayFrame, *LinFrame*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the ability to define a global time domain.

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-260-0)*

GlobalTimeCorrection

Props

**Tags:**atp.recommendedPackage=GlobalTimeDomains

*Element*, *[Referrable](#page-260-0)*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Note* Data frame which is sent over a communication medium. This element describes the pure Layout of a

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

frameLength Integer 0..1 attr The used length (in bytes) of the referencing frame.

PduToFrameMapping \* aggr A frames layout as a sequence of Pdus.

<span id="page-249-1"></span>**Table B.26: Frame**

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

debounceTime TimeValue 0..1 attr Defines the minimum amount of time between two time

domainId PositiveInteger 1 attr This represents the ID of the GlobalTimeDomain used in

5

250 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

gateway GlobalTimeGateway \* aggr A GlobalTimeGateway may exist in the context of a

**Tags:**

4

**Tags:**

GlobalTimeMaster 0..1 aggr This represents the single master of a GlobalTime

receiver.

**Tags:**

[GlobalTimeDomain](#page-249-1) \* ref By this means it is possible to create a hierarchy of sub

**Tags:**

domain.

**Tags:**

**Tags:**

Label

TimeValue 0..1 attr This attribute describes the timeout for the situation that

domain.

**Table B.27: GlobalTimeDomain**

*Note* The IPdu (Interaction Layer Protocol Data Unit) element is used to sum up all Pdus that are routed by the

5

251 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

pduTriggering PduTriggering 0..1 ref This PduTriggering will be taken to transmit the global

slave GlobalTimeSlave \* aggr This represents the collections of slaves of the Global

[GlobalTimeDomain](#page-249-1) 0..1 ref Reference to a synchronized time domain this offset time

time domain.

0..1 aggr Additional properties of the GlobalTimeDomain.

vh.latestBindingTime=postBuild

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

**Stereotypes:** atpSplitable; atpVariation

DomainProperty.variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

0..1 aggr Defines the numerical identification of a GlobalTime sub

atp.Splitkey=globalTimeDomainProperty, globalTime

Domain. A GlobalTimeDomain may have no GlobalTime Domain.master, e.g. when it gets its time from a GPS

atp.Splitkey=globalTimeMaster.shortName, globalTime

Domains where one global time domain can declare one or more other global time domains as its subDomains.

atp.Splitkey=globalTimeSubDomain.globalTimeDomain, globalTimeSubDomain.variationPoint.shortLabel

domain is based on. The reference source is the offset time domain. The reference target is the synchronized

time information from a GlobalTimeMaster to a the

*Class* **GlobalTimeDomain**

AbstractGlobalTime DomainProps

NetworkSegment Identification

globalTime Domain Property

globalTime Master

globalTimeSub Domain

network SegmentId

offsetTime Domain

syncLoss Timeout

*Class IPdu* (abstract)

<span id="page-250-0"></span>PduR.

4

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

*Subclasses* ContainerIPdu, DcmIPdu, GeneralPurposeIPdu, ISignalIPdu, J1939DcmIPdu, MultiplexedIPdu, NPdu,

**Table B.28: IPdu**

*Note* Signal of the Interaction Layer. The RTE supports a "signal fan-out" where the same System Signal is

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

dataTypePolicy DataTypePolicyEnum 1 attr With the aggregation of SwDataDefProps an ISignal

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-251-0"></span>sent in different SignalIPdus to multiple receivers.

**Tags:**atp.recommendedPackage=ISignals

configured Com Stack (see ECUC Parameter Mapping).

ContainedIPduProps 0..1 aggr Defines whether this IPdu may be collected inside a

To support the RTE "signal fan-out" each SignalIPdu contains ISignals. If the same System Signal is to be mapped into several SignalIPdus there is one ISignal needed for each ISignalToIPduMapping. ISignals describe the Interface between the Precompile configured RTE and the potentially Postbuild

In case of the SystemSignalGroup an ISignal shall be created for each SystemSignal contained in the

DataTransformation 0..1 ref Optional reference to a DataTransformation which

**Tags:**

chosen.

5

252 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

represents the transformer chain that is used to transform

the data that shall be placed inside this ISignal. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dataTransformation.dataTransformation, dataTransformation.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

specifies how it is represented on the network. This representation follows a particular policy. Note that this causes some redundancy which is intended and can be used to support flexible development methodology as well

If the policy "networkRepresentationFromComSpec" is chosen the network representation from the ComSpec that is aggregated by the PortPrototype shall be used. If the "override" policy is chosen the requirements specified in the PortInterface and in the ComSpec are not fulfilled by the networkRepresentationProps. In case the System Description doesn't use a complete Software Component Description (VFB View) the "legacy" policy can be

as subsequent integrity checks.

ContainerIPdu.

*Class IPdu* (abstract)

*Aggregated by* ARPackage.element

containedIPdu Props

data

Transformation

*Class* **ISignal**

*Element*, *Pdu*, *[Referrable](#page-260-0)*

SystemSignalGroup.

*Element*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

SecuredIPdu, UserDefinedIPdu

*Attribute Type Mult. Kind Note*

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

**Tags:**atp.Splitkey=networkRepresentationProps

inclusion of legacy system signals.

4

Value".

in different files.

signals.

SwDataDefProps 0..1 aggr Specification of the actual network representation. The

shall not be used.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=iSignalProps

COM configuration or a primitive type.

The ISignal length of zero bits is allowed.

initValue ValueSpecification 0..1 aggr Optional definition of a ISignal's initValue in case the

iSignalProps ISignalProps 0..1 aggr Additional optional ISignal properties that may be stored

iSignalType ISignalTypeEnum 0..1 attr This attribute defines whether this iSignal is an array that

length UnlimitedInteger 1 attr Size of the signal in bits. The size needs to be derived

systemSignal SystemSignal 1 ref Reference to the System Signal that is supposed to be

5

253 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **ISignal**

network Representation Props

timeout Substitution Value

4

**Table B.29: ISignal**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *[AbstractEvent](#page-229-0)*, *AbstractImplementationDataTypeElement*,

5

254 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-253-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, AppOsTask ProxyToEcuTaskProxyMapping, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartition Mapping, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp Feature*, [AutosarOperationArgumentInstance,](#page-86-0) [AutosarVariableInstance,](#page-85-0) *BinaryManifestAddressable Object*, BinaryManifestItemDefinition, *BinaryManifestResource*, BinaryManifestResourceDefinition, BlockState, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, BuildAction Environment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContentConditional, ClientId Definition, [ClientServerOperation,](#page-242-0) Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *CpSoftwareClusterResource*, Cp SoftwareClusterResourceToApplicationPartitionMapping, CpSoftwareClusterToEcuInstanceMapping, Cp SoftwareClusterToResourceMapping, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibitSource, DiagnosticParameter Element, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltLogChannel, DltMessage, DoIp Interface, DoIpLogicAddress, DoIpRoutingActivation, ECUMapping, *[EOCExecutableEntityRefAbstract](#page-128-2)*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumeration LiteralDef, EcucQuery, EcucValidationCondition, EndToEndProtection, EthernetWakeupSleepOnDataline Config, EventHandler, ExclusiveArea, *[ExecutableEntity](#page-247-0)*, *[ExecutionTime](#page-247-1)*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTp Node, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, [ModeDeclaration,](#page-256-1) ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlock Descriptor, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *[PhysicalChannel](#page-257-1)*, PortElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, [ResourceConsumption,](#page-260-3) [RootSwComposition](#page-262-1) [Prototype,](#page-262-1) RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecution Context, RptProfile, RptServicePoint, RteEventInCompositionSeparation, RteEventInCompositionToOs TaskProxyMapping, RteEventInSystemSeparation, RteEventInSystemToOsTaskProxyMapping, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, Secure CommunicationFreshnessProps, SecurityEventContextProps, *ServerCallPoint*, *ServiceNeeds*, Signal ServiceTranslationElementProps, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplication PartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, [TDCpSoftwareCluster](#page-165-2) [Mapping,](#page-165-2) [TDCpSoftwareClusterResourceMapping,](#page-166-1) TcpOptionFilterList, *[TimingClock](#page-274-1)*, [TimingClockSync](#page-274-2) 5

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

\* aggr A transformer chain consists of an ordered list of

**Stereotypes:** atpSplitable

transformers. The ISignal specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignals are described in the TransformationTechnology class.

**Tags:**atp.Splitkey=transformationISignalProps

*Class* **ISignal**

TransformationISignal

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

Props

*Class Identifiable* (abstract)

transformation ISignalProps

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-254-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table B.30: Identifiable**

255 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

uuid String 0..1 attr The purpose of this attribute is to provide a globally

VariationPointProxy, ViewMap, VlanConfig, WaitPoint

*Attribute Type Mult. Kind Note*

4 [Accuracy,](#page-274-2) [TimingCondition,](#page-39-0) *[TimingConstraint](#page-275-2)*, *[TimingDescription](#page-275-1)*, [TimingExtensionResource,](#page-40-1) [Timing](#page-42-0) [ModeInstance,](#page-42-0) TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, [Trigger,](#page-278-1) [VariableAccess,](#page-278-2)

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes. **Tags:**xml.sequenceOffset=-25

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class InternalBehavior* (abstract)

*[Referrable](#page-260-0)*

ParameterData Prototype

*Aggregated by AtpClassifier*.atpFeature

constant Memory

constantValue Mapping

dataType Mapping

exclusiveArea NestingOrder

<span id="page-255-0"></span>modules/clusters.

*Subclasses* [BswInternalBehavior,](#page-233-0) [SwcInternalBehavior](#page-268-0)

ConstantSpecification MappingSet

ExclusiveAreaNesting

Order

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Note* Common base class (abstract) for the internal behavior of both software components and basic software

\* aggr Describes a read only memory object containing

Behavior.

**Tags:**

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

exclusiveArea ExclusiveArea \* aggr This specifies an ExclusiveArea for this InternalBehavior.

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

256 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* ref Reference to the ConstantSpecificationMapping to be applied for the particular InternalBehavior

**Tags:**atp.Splitkey=dataTypeMapping

**Stereotypes:** atpSplitable; atpVariation

\* aggr This represents the set of ExclusiveAreaNestingOrder owned by the InternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Area.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

The exclusiveArea is local to the component resp. module. The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or

atp.Splitkey=exclusiveArea.shortName, exclusive

atp.Splitkey=exclusiveAreaNestingOrder.shortName, exclusiveAreaNestingOrder.variationPoint.shortLabel

**Tags:**atp.Splitkey=constantValueMapping

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*,

representing measurerment variables implemented by this software component. The term "static" is used in the meaning of "non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if supportsMultipleInstantiation is FALSE. The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described variable. The aggregation of staticMemory is subject to variability with the purpose to support variability in the software

Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

generating the source code representation of this Mode

atp.Splitkey=staticMemory.shortName, static

component's implementations.

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:**

Declaration.

[ModeGroup,](#page-239-1) FirewallStateSwitchInterface.firewallStateMachine, FunctionGroupSet.functionGroup, Mode SwitchInterface.modeGroup, Process.processStateMachine, StateManagementStateNotification.state

run-time.

0..1 attr This allows for specifying whether or not the enclosing

Group) supported by a component

**Stereotypes:** isOfType

ModeDeclarationGroupPrototype can be measured at

<span id="page-256-1"></span>**Table B.31: InternalBehavior**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*,

<span id="page-256-0"></span>**Table B.32: ModeDeclaration**

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

*Note* The ModeDeclarationGroupPrototype specifies a set of Modes (ModeDeclarationGroup) which is

*Aggregated by AtpClassifier*.atpFeature, [BswModuleDescription](#page-236-0)[.providedModeGroup,](#page-238-0) [BswModuleDescription](#page-236-0)[.required](#page-239-1)

type ModeDeclarationGroup 0..1 tref The "collection of ModeDeclarations" ( = ModeDeclaration

**Table B.33: ModeDeclarationGroupPrototype**

257 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

4

<span id="page-256-2"></span>staticMemory [VariableDataPrototype](#page-279-0) \* aggr Describes a read and writeable static memory object

*Class InternalBehavior* (abstract)

*Class* **ModeDeclaration**

*[Referrable](#page-260-0)*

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

*Primitive* **Numerical**

**Tags:**

*Class* **PPortPrototype**

*Class PhysicalChannel* (abstract)

the cluster.#

provided Interface

comm Connector xml.xsd.type=string

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

<span id="page-257-2"></span>Hexadecimal, Float. See the xsd pattern for details.

expressed in decimal or float notation.

xml.xsd.customType=NUMERICAL-VALUE

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-258-0)*, *[Referrable](#page-260-0)*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

UserDefinedPhysicalChannel

*Attribute Type Mult. Kind Note*

*Aggregated by CommunicationCluster*.physicalChannel

Communication Connector

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-267-0)*[.port](#page-267-2) *Attribute Type Mult. Kind Note*

*Note* This primitive specifies a numerical value. It can be denoted in different formats such as Decimal, Octal,

<span id="page-257-0"></span>**Table B.34: Numerical**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-253-0)*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-257-1"></span>**Table B.35: PPortPrototype**

*Note* A physical channel is the transmission medium that is used to send and receive information between

*Subclasses AbstractCanPhysicalChannel*, EthernetPhysicalChannel, FlexrayPhysicalChannel, LinPhysicalChannel,

PhysicalChannels that may be used in parallel for redundant communication.

**Stereotypes:** isOfType

communicating ECUs. Each CommunicationCluster has at least one physical channel. Bus systems like CAN and LIN only have exactly one PhysicalChannel. A FlexRay cluster may have more than one

An ECU is part of a cluster if it contains at least one controller that is connected to at least one channel of

this variation.

**Tags:**

5

258 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* ref Reference to the ECUInstance via a Communication Connector to which the channel is connected.

**Stereotypes:** atpSplitable; atpVariation

commConnector.variationPoint.shortLabel

vh.latestBindingTime=postBuild

atpVariation: Variable assignment of Physical Channels to different CommunicationConnectors is expressed with

atp.Splitkey=commConnector.communicationConnector,

The value can be expressed in octal, hexadecimal, binary representation. Negative numbers can only be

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

frameTriggering FrameTriggering \* aggr One frame triggering is defined for exactly one channel.

frame triggerings.

**Tags:**

ISignalTriggering \* aggr One ISignalTriggering is defined for exactly one channel.

**Tags:**

[PhysicalChannel](#page-257-1) \* ref Reference between a channel with role managing

**Tags:**

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 aggr Annotations on this delegated port.

pduTriggering PduTriggering \* aggr One PduTriggering is defined for exactly one channel.

<span id="page-258-0"></span>**Table B.36: PhysicalChannel**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

ModePortAnnotation \* aggr Annotations on this mode port.

5

259 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ISignaltriggerings.

I-Pdu triggerings.

*Class PhysicalChannel* (abstract)

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

Annotation

IoHwAbstractionServer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-267-0)*[.port](#page-267-2) *Attribute Type Mult. Kind Note*

iSignal Triggering

managed Physical Channel

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

4

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Port

*Base [ARElement](#page-228-2)*, *ARObject*, *AtpBlueprint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Collectable Element*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-260-0)*

interface PortInterface 1 ref This is the interface for which the blueprint is defined. It

<span id="page-259-0"></span>**Table B.38: PortPrototypeBlueprint**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-253-0)*,

PortInterface 0..1 tref The interface that this port requires.

**Table B.39: RPortPrototype**

260 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:**atp.recommendedPackage=PortPrototypeBlueprints

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-258-0)*, *[Referrable](#page-260-0)*

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-267-0)*[.port](#page-267-2) *Attribute Type Mult. Kind Note*

<span id="page-259-1"></span>**Table B.37: PortPrototype**

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by referring to a particular

PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized Port

PPortComSpec \* aggr Provided communication attributes per interface element

interface element.

RPortComSpec \* aggr Required communication attributes, one for each

[Boolean](#page-231-1) 0..1 attr If set to true, this attribute indicates that the enclosing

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

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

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

required Interface

*Class RTEEvent* (abstract)

*Class Referrable* (abstract)

*Class* **ResourceConsumption**

*Base ARObject*

shortName Fragment

*Note* Abstract base class for all RTE-related events

*Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-268-0)[event](#page-268-2) *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Description of consumed resources by one implementation of a software.

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

<span id="page-260-2"></span>*Referrable*, *[Referrable](#page-260-0)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

*Base ARObject*, *[AbstractEvent](#page-229-0)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-253-0)*, *Multilanguage*

*Subclasses* AsynchronousServerCallReturnsEvent, BackgroundEvent, DataReceiveErrorEvent, DataReceivedEvent,

disabledMode [ModeDeclaration](#page-256-1) \* iref Reference to the Modes that disable the Event.

startOnEvent [RunnableEntity](#page-262-0) 0..1 ref The referenced RunnableEntity starts when the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-260-0"></span>**Table B.40: RTEEvent**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

DataSendCompletedEvent, DataWriteCompletedEvent, ExternalTriggerOccurredEvent, InitEvent, InternalTriggerOccurredEvent, ModeSwitchedAckEvent, OperationInvokedEvent, OsTaskExecutionEvent, SwcModeManagerErrorEvent, SwcModeSwitchEvent, [TimingEvent,](#page-276-5) TransformerHardErrorEvent

**Stereotypes:** atpSplitable

Mode.targetModeDeclaration

corresponding RTEEvent is raised.

InstanceRef

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-260-3"></span>**Table B.41: Referrable**

*Aggregated by* EcuResourceEstimation.bswResourceEstimation, EcuResourceEstimation.rteResourceEstimation,

5

261 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Implementation*.resourceConsumption, StateDependentStartupConfig.resourceConsumption

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-260-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Tags:**atp.Splitkey=disabledMode.contextPort, disabled Mode.contextModeDeclarationGroupPrototype, disabled

**InstanceRef implemented by:**RModeInAtomicSwc

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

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

**Table B.42: ResourceConsumption**

262 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Point.shortLabel

implementation.

Implementation.

AccessCountSet \* aggr Set of access count values

<span id="page-261-0"></span>executionTime [ExecutionTime](#page-247-1) \* aggr Collection of the execution time descriptions for this

heapUsage HeapUsage \* aggr Collection of the heap memory allocated by this

memorySection MemorySection \* aggr An abstract memory section required by this

*Class* **ResourceConsumption**

accessCount Set

sectionName Prefix

*Class* **RootSwCompositionPrototype**

<span id="page-262-1"></span>given System.

calibration ParameterValue

software Composition

argument (ordered)

Set

*Package* M2::AUTOSARTemplates::SystemTemplate

interconnected using SwConnectorPrototypes.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Aggregated by AtpClassifier*.atpFeature, [System.](#page-271-0)[rootSoftwareComposition](#page-273-2) *Attribute Type Mult. Kind Note*

CalibrationParameter

[CompositionSw](#page-243-1) [ComponentType](#page-243-1)

*Referrable*, *[Referrable](#page-260-0)*

RunnableEntity Argument

*Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-268-0)[runnable](#page-270-0) *Attribute Type Mult. Kind Note*

*Class* **RunnableEntity**

ValueSet

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

flatMap FlatMap 0..1 ref The FlatMap used in the scope of this RootSw

<span id="page-262-0"></span>**Table B.43: RootSwCompositionPrototype**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[ExecutableEntity](#page-247-0)*, *[Identifiable](#page-253-0)*, *Multilanguage*

5

263 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within a

According to the use case of the System, this may for example be a more or less complete VFB description, the software of a System Extract or the software of a flat ECU Extract with only atomic SWCs. Therefore the RootSwComposition will only occasionally contain all atomic software components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level

software composition will often contain empty compositions which represent subsystems.

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port Prototypes, PortInterfaces, VariableDataPrototypes, SwcInternalBehavior etc.), and their ports are

> \* ref Used CalibrationParameterValueSet for instance specific initialization of calibration parameters.

1 tref We assume that there is exactly one top-level composition

\* aggr This represents the formal definition of a an argument to

**Tags:**atp.Splitkey=calibrationParameterValueSet

that includes all Component instances of the system.

**Stereotypes:** atpSplitable

CompositionPrototype. **Stereotypes:** atpSplitable **Tags:**atp.Splitkey=flatMap

**Stereotypes:** isOfType

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

implementation.

Point.shortLabel

form of concurrency.

**Tags:**

[Boolean](#page-231-1) 0..1 attr If the value of this attribute is set to "true" the enclosing

[VariableAccess](#page-278-2) \* aggr RunnableEntity has implicit read access to dataElement

**Tags:**

[VariableAccess](#page-278-2) \* aggr RunnableEntity has explicit read access to dataElement

signature.

**Tags:**

5

264 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

implementation.

PortPrototype.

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

4

*Class* **RunnableEntity**

AsynchronousServer CallResultPoint

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

<span id="page-263-0"></span>dataRead Access

<span id="page-263-1"></span>dataReceive PointBy Argument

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

<span id="page-264-0"></span>[VariableAccess](#page-278-2) \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

PortPrototype.

**Tags:**

**Tags:**

[VariableAccess](#page-278-2) \* aggr RunnableEntity has implicit write access to dataElement

**Tags:**

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

**Tags:**

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

**Tags:**

5

265 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

implementation.

PortPrototype.

<span id="page-264-1"></span>dataSendPoint [VariableAccess](#page-278-2) \* aggr RunnableEntity has explicit write access to dataElement

*Class* **RunnableEntity**

dataReceive PointByValue

<span id="page-264-2"></span>dataWrite Access

external TriggeringPoint

internal TriggeringPoint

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

[VariableAccess](#page-278-2) \* aggr The presence of a readLocalVariable implies that a

**Tags:**

**Tags:**

5

266 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

implementation.

the implementation.

*Class* **RunnableEntity**

modeAccess Point

modeSwitch Point

parameter Access

<span id="page-265-0"></span>readLocal Variable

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

[VariableAccess](#page-278-2) \* aggr The presence of a writtenLocalVariable implies that a

**Tags:**

*DataInterface*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-260-0)*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

*Type*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-260-0)*, *[Sw](#page-267-0)*

<span id="page-266-1"></span>ReceiverInterface

<span id="page-266-3"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

**Table B.45: SenderReceiverInterface**

*Note* The SensorActuatorSwComponentType introduces the possibility to link from the software representation of a sensor/actuator to its hardware description provided by the ECU Resource Template.

*Base [ARElement](#page-228-2)*, *ARObject*, *[AtomicSwComponentType](#page-230-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

sensorActuator HwDescriptionEntity 0..1 ref Reference from the Sensor Actuator Software Component

**Table B.46: SensorActuatorSwComponentType**

267 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-266-0"></span>**Table B.44: RunnableEntity**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-228-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-279-0) \* aggr The data elements of this SenderReceiverInterface.

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

*Class* **SenderReceiverInterface**

*Aggregated by* ARPackage.element

invalidation Policy

Set

metaDataItem

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:**atp.recommendedPackage=SwComponentTypes

*Attribute Type Mult. Kind Note*

*Class* **SensorActuatorSwComponentType**

*[ComponentType](#page-267-0)*

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

<span id="page-266-2"></span>writtenLocal Variable

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

*Aggregated by* ARPackage.element

consistency Needs

swcMapping Constraint

swComponent Documentation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-243-1)[component](#page-244-0)

type [SwComponentType](#page-267-0) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

<span id="page-267-1"></span><span id="page-267-0"></span>**Table B.47: SwComponentPrototype**

*Base [ARElement](#page-228-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-260-0) Subclasses [AtomicSwComponentType](#page-230-0)*, [CompositionSwComponentType,](#page-243-1) ParameterSwComponentType

<span id="page-267-2"></span>port [PortPrototype](#page-258-0) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

**Tags:**

Label

**Tags:**

**Tags:**

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

**Table B.48: SwComponentType**

268 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Point.shortLabel

ComponentType.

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

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

SwComponentMapping

Constraints

SwComponent Documentation

*Class* **SwSystemconstantValueSet**

*Aggregated by* ARPackage.element

*Class* **SwcInternalBehavior**

to.

*Referrable*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

sw

Value

Systemconstant

<span id="page-268-3"></span>arTypedPer Instance Memory

<span id="page-268-1"></span>*Element*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Note* This meta-class represents the ability to specify a set of system constant values. **Tags:**atp.recommendedPackage=SwSystemconstantValueSets

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

*Aggregated by [AtomicSwComponentType](#page-230-0)*[.internalBehavior,](#page-230-2) *AtpClassifier*.atpFeature

*Base [ARElement](#page-228-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

SwSystemconstValue \* aggr This is one particular value of a system constant.

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

[VariableDataPrototype](#page-279-0) \* aggr Defines an AUTOSAR typed memory-block that needs to

**Tags:**

InternalBehavior.

algorithms.

**Tags:**

Label

5

269 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-268-2"></span>event [RTEEvent](#page-260-2) \* aggr This is a RTEEvent specified for the particular Swc

access via permanent blocks.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

atp.Splitkey=event.shortName, event.variationPoint.short

<span id="page-268-0"></span>**Table B.49: SwSystemconstantValueSet**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-253-0)*, *[InternalBehavior](#page-255-0)*, *Multilanguage*

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

When no SwcExclusiveAreaPolicy is specified for an

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

communication among runnables of the same component. The aggregation of explicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 attr This attribute controls the behavior with respect to

atp.Splitkey=explicitInterRunnableVariable.shortName, explicitInterRunnableVariable.variationPoint.shortLabel

stopping and restarting. The corresponding AtomicSw ComponentType may either not support stop and restart, or support only stop, or support both stop and restart.

atp.Splitkey=implicitInterRunnableVariable.shortName, implicitInterRunnableVariable.variationPoint.shortLabel

**Tags:**atp.Splitkey=includedModeDeclarationGroupSet

SwComponentType some data def properties of individual instantiations can be modified. The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of Port Prototypes and component local memories like "per InstanceParameter" or "arTypedPerInstanceMemory".

atp.Splitkey=instantiationDataDefProps, instantiationData

communication among runnables of the same component. The aggregation of implicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=includedDataTypeSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

DefProps.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

4

**Tags:**

[VariableDataPrototype](#page-279-0) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

[VariableDataPrototype](#page-279-0) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

**Tags:**

5

270 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

*Class* **SwcInternalBehavior**

Policy

SwcExclusiveArea

HandleTerminationAnd RestartEnum

IncludedMode DeclarationGroupSet

Props

InstantiationDataDef

exclusiveArea Policy

<span id="page-269-0"></span>explicitInter Runnable Variable

handle TerminationAnd Restart

<span id="page-269-1"></span>implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

instantiation DataDefProps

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

<span id="page-270-0"></span>runnable [RunnableEntity](#page-262-0) \* aggr This is a RunnableEntity specified for the particular Swc

5

271 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **SwcInternalBehavior**

ParameterData Prototype

perInstance Memory

perInstance Parameter

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

Dependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Defines parameter(s) or characteristic value(s) shared

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

Parameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is <<atp

atp.Splitkey=serviceDependency.shortName, service

between SwComponentPrototypes of the same Sw ComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

atp.Splitkey=sharedParameter.shortName, shared

**Tags:**atp.Splitkey=variationPointProxy.shortName

client-server communication in the System.

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

particular item.

ServiceNeeds.

Splitable>>.

**Tags:**

**Tags:**

[Boolean](#page-231-1) 0..1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX description specifying Communication and

ClientIdDefinitionSet \* ref Set of Client Identifiers that are used for inter-ECU

5

272 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-271-0"></span>**Table B.50: SwcInternalBehavior**

*Note* The top level element of the System Description. The System description defines five major elements: Topology, Software, Communication, Mapping and Mapping Constraints.

*Base [ARElement](#page-228-2)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-260-0)*

**Stereotypes:** atpSplitable

4

*Class* **SwcInternalBehavior**

SwcService Dependency

ParameterData Prototype

service Dependency

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

clientId DefinitionSet

*Class* **System**

*Package* M2::AUTOSARTemplates::SystemTemplate

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=Systems

Topology.

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

4

RevisionLabelString 0..1 attr Version number of the Ecu Extract.

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in ContainerIPdus.

**Tags:**

System.

**Tags:**

**Tags:**

PositiveInteger 0..1 attr Length of the partial networking request release

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

5

273 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Point.shortLabel

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of SW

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

*Class* **System**

containerIPdu HeaderByte Order

ecuExtract Version

interpolation Routine MappingSet

j1939Shared AddressCluster

pncVector Length

InterpolationRoutine MappingSet

J1939SharedAddress

Cluster

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Cluster.variationPoint.shortLabel

composed of several chapters.

xml.sequenceOffset=-10

atp.Splitkey=swCluster.cpSoftwareCluster, sw

vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

Documentation.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

defining the System. The System documentation can be

atp.Splitkey=systemDocumentation.shortName, system

4

swCluster [CpSoftwareCluster](#page-245-0) \* ref CP Software Clusters of this System

systemVersion RevisionLabelString 1 attr Version number of the System Description.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

**Table B.51: System**

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingDescription](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

<span id="page-273-1"></span>**Table B.52: TDEventBsw**

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingDescription](#page-275-1)*, *[TimingDescriptionEvent](#page-275-0)*

5

274 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[BswModuleDescription](#page-236-0) 1 ref The scope of this timing event.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

**Tags:**

**Tags:**

Chapter \* aggr Possibility to provide additional documentation while

**Tags:**

atp.Status=draft

*Class* **System**

[RootSwComposition](#page-262-1)

<span id="page-273-2"></span>[Prototype](#page-262-1)

*Class TDEventBsw* (abstract)

<span id="page-273-0"></span>Events::TDEventBsw

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

*Class TDEventSLLET* (abstract)

*Subclasses* [TDEventSLLETPort](#page-80-0)

Events::TDEventSLLET

**Tags:**atp.Status=draft

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

*Note* Used to describe SL-LET (System-Level) timing events.

*Note* This is used to describe timing events related to BSW modules.

*Subclasses* [TDEventBswModeDeclaration,](#page-77-2) [TDEventBswModule](#page-76-1)

*Attribute Type Mult. Kind Note*

rootSoftware Composition

system Documentation

bswModule Description

4

<span id="page-274-0"></span>**Table B.53: TDEventSLLET**

<span id="page-274-6"></span>accuracyExt MultidimensionalTime 0..1 attr External synchronization accuracy within the LET Zone/

<span id="page-274-5"></span>accuracyInt MultidimensionalTime 0..1 attr Internal synchronization accuracy within the LET Zone/

<span id="page-274-1"></span>**Table B.54: TDLETZoneClock**

[GlobalTimeDomain](#page-249-1) 0..1 ref Refers to a physical time base reference on the

<span id="page-274-2"></span>**Table B.55: TimingClock**

<span id="page-274-8"></span>accuracy MultidimensionalTime 0..1 attr Synchronization accuracy, treated as zero if not given.

**Table B.56: TimingClockSyncAccuracy**

275 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:**

respective platform level

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

atp.Splitkey=platformTimeBase.globalTimeDomain, platformTimeBase.variationPoint.shortLabel

Zone Clock.

Zone Clock.

*Class TDEventSLLET* (abstract)

*Class* **TDLETZoneClock**

*Note* Describes a LET zone clock.

*Aggregated by [TimingExtension](#page-276-0)*[.timingClock](#page-277-4)

*Class TimingClock* (abstract)

*Subclasses* [TDLETZoneClock](#page-274-0)

<span id="page-274-7"></span>platformTime Base

*Note* Describes an abstract clock.

*Aggregated by [TimingExtension](#page-276-0)*[.timingClock](#page-277-4)

*Class* **TimingClockSyncAccuracy**

**Tags:**atp.Status=draft

*Aggregated by [TimingExtension](#page-276-0)*[.timingClockSyncAccuracy](#page-277-5)

*Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingClock

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingClock

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingClock *Note* Describes the synchronization accuracy between exactly two TDClocks.

<span id="page-274-4"></span><span id="page-274-3"></span>lower [TimingClock](#page-274-1) 0..1 ref References a target clock upper [TimingClock](#page-274-1) 0..1 ref References a source clock

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingClock](#page-274-1)*

other words it specifies the condition the timing constraint

*Class TimingConstraint* (abstract)

[Constraint](#page-116-0)

*Class TimingDescription* (abstract)

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

*Class TimingDescriptionEvent* (abstract)

*[Swc](#page-63-4)*, *[TDEventVfb](#page-55-0) Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

> <span id="page-275-4"></span><span id="page-275-3"></span>[TDEventOccurrence](#page-84-0) [Expression](#page-84-0)

occurrence Expression

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[Traceable](#page-278-3)*

*Aggregated by [TimingExtension](#page-276-0)*[.timingGuarantee,](#page-277-2) *[TimingExtension](#page-276-0)*[.timingRequirement](#page-277-3)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingDescription](#page-275-1)*

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0) Subclasses [TimingDescriptionEvent](#page-275-0)*, [TimingDescriptionEventChain](#page-276-1)

*Attribute Type Mult. Kind Note* – – – – –

different types of events are defined.

event types use the prefix TD.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* The abstract parent class of different timing constraints supported by the Timing extension.

*Subclasses* [AgeConstraint,](#page-115-0) *[EventTriggeringConstraint](#page-93-2)*, [ExecutionOrderConstraint,](#page-127-0) [ExecutionTimeConstraint,](#page-138-0) [Latency](#page-112-0)

timingCondition [TimingCondition](#page-39-0) 0..1 ref A timing condition the timing constraint depends on. In

<span id="page-275-1"></span>**Table B.57: TimingConstraint**

*Note* The abstract parent class of the model elements that are used to define the scope of a timing constraint.

<span id="page-275-0"></span>**Table B.58: TimingDescription**

*Note* A timing event is the abstract representation of a specific system behavior – that can be observed at

*Subclasses [TDEventBsw](#page-273-0)*, [TDEventBswInternalBehavior,](#page-75-1) *[TDEventCom](#page-67-0)*, [TDEventComplex,](#page-79-1) *[TDEventSLLET](#page-273-1)*, *[TDEvent](#page-63-4)*

clockReference [TimingClock](#page-274-1) 0..1 ref Optional reference to a clock that holds the time base for

**Table B.59: TimingDescriptionEvent**

276 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

runtime – in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on the system, and the level of abstraction

In order to avoid confusion with existing event descriptions in the AUTOSAR templates the timing specific

an TD event.

**Tags:**atp.Status=draft

0..1 aggr The occurrence expression for this event.

<span id="page-275-2"></span>A concrete timing constraint is used to bound the timing behavior of the model elements in its scope.

[TimingConstraint,](#page-112-0) [OffsetTimingConstraint,](#page-124-0) [SynchronizationPointConstraint,](#page-122-0) [SynchronizationTiming](#page-116-0)

holds.

shall use pipelined execution or not i.e. "permitted pipelining property" If TRUE, then the scheduled entities must implement pipelining. If FALSE or undefined, no

*Class* **TimingDescriptionEventChain**

*segments*.

<span id="page-276-4"></span>segment [TimingDescriptionEvent](#page-276-1) [Chain](#page-276-1)

*Class* **TimingEvent**

*Class TimingExtension* (abstract)

*Element*, *[Referrable](#page-260-0)*

<span id="page-276-6"></span>isPipelining Permitted

*Aggregated by [TimingExtension](#page-276-0)*[.timingDescription](#page-277-1)

*Attribute Type Mult. Kind Note*

*Referrable*, *[RTEEvent](#page-260-2)*, *[Referrable](#page-260-0) Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-268-0)[event](#page-268-2) *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*, *[TimingDescription](#page-275-1)*

*Note* An event chain describes the causal order for a set of functionally dependent timing events. Each event

<span id="page-276-2"></span>response [TimingDescriptionEvent](#page-275-0) 0..1 ref The response event representing the point in time where

<span id="page-276-3"></span>stimulus [TimingDescriptionEvent](#page-275-0) 0..1 ref The stimulus event representing the point in time where

<span id="page-276-5"></span>**Table B.60: TimingDescriptionEventChain**

*Base ARObject*, *[AbstractEvent](#page-229-0)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-253-0)*, *Multilanguage*

offset TimeValue 0..1 attr The value makes an assumption about the time offset of

<span id="page-276-0"></span>**Table B.61: TimingEvent**

Depending on the specific timing extension the timing descriptions and timing constraints, that can be

period TimeValue 0..1 attr Period of timing event in seconds. The value of this

*Base [ARElement](#page-228-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*, *Packageable*

*Subclasses* [BswCompositionTiming,](#page-31-0) [BswModuleTiming,](#page-30-2) [EcuTiming,](#page-32-1) [SwcTiming,](#page-27-0) [SystemTiming,](#page-29-2) [VfbTiming](#page-26-0)

5

277 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions *Note* The abstract parent class of the different template specific timing extensions.

used to specify the timing behavior, are restricted.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents *Note* This event is used to start RunnableEntities that shall be executed periodically.

<span id="page-276-1"></span>chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically decomposed into an arbitrary number of sub-chains, so called *event chain*

[Boolean](#page-231-1) 0..1 attr States whether the scheduled entities in an LET interval

pipelining applies. **Tags:**atp.Status=draft

of sub-chains.

the event chain is terminated. **Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

the event chain is activated. **Tags:**xml.sequenceOffset=10

\* ref A composed event chain consists of an arbitrary number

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

<span id="page-277-1"></span>[TimingDescription](#page-275-1) \* aggr The timing descriptions that belong to a specific timing specification.

**Tags:**

<span id="page-277-2"></span>[TimingConstraint](#page-275-2) \* aggr The timing constraints that belong to a specific timing

**Tags:**

<span id="page-277-3"></span>[TimingConstraint](#page-275-2) \* aggr The timing constraints that belong to a specific timing

**Tags:**

5

278 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-277-0"></span>timingCondition [TimingCondition](#page-39-0) \* aggr The timing condition specifies a specific condition.

atp.Status=draft

atp.Status=draft

*Class TimingExtension* (abstract) *Aggregated by* ARPackage.element

> <span id="page-277-5"></span>[TimingClockSync](#page-274-2) [Accuracy](#page-274-2)

timingClock SyncAccuracy

timing Description

timing Guarantee

timing Requirement

*Attribute Type Mult. Kind Note*

<span id="page-277-4"></span>timingClock [TimingClock](#page-274-1) \* aggr A list of abstract model Clocks.

referred from within a timing condition formula of a timing

upstream requirements / constraints. This supports for

ProjectObjectives <- MainRequirements <- Features <-

example the bottom up tracing

RequirementSpecs <- BSW/AI **Tags:**xml.sequenceOffset=20

queued processing of Triggers.

(time or angle) driven external trigger.

**Tags:**atp.Splitkey=timingResource.shortName

0..1 aggr The timing resource contains all instance references

**Stereotypes:** atpSplitable

4

<span id="page-278-3"></span>**Table B.62: TimingExtension**

Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

trace [Traceable](#page-278-3) \* ref This association represents the ability to trace to

**Table B.63: Traceable**

*Note* A trigger which is provided (i.e. released) or required (i.e. used to activate something) in the given

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-253-0)*, *MultilanguageReferrable*,

*Aggregated by AtpClassifier*.atpFeature, [BswModuleDescription](#page-236-0)[.releasedTrigger,](#page-238-1) [BswModuleDescription.](#page-236-0)[required](#page-239-2)

swImplPolicy SwImplPolicyEnum 0..1 attr This attribute, when set to value queued, allows for a

triggerPeriod MultidimensionalTime 0..1 aggr Optional definition of a period in case of a periodically

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements *Note* The presence of a VariableAccess implies that a RunnableEntity needs access to a VariableData

The kind of access is specified by the role in which the class is used.

<span id="page-278-2"></span>**Table B.64: Trigger**

5

279 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

view.

*Class TimingExtension* (abstract)

<span id="page-278-0"></span>[Resource](#page-40-1)

timingResource [TimingExtension](#page-40-1)

*Class Traceable* (abstract)

*Class* **Trigger**

<span id="page-278-1"></span>context.

*Class* **VariableAccess**

Prototype.

*[Referrable](#page-260-0)*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Subclasses* StructuredReq, *[TimingConstraint](#page-275-2)*, TraceableTable, TraceableText

*Package* M2::AUTOSARTemplates::CommonStructure::TriggerDeclaration

*Attribute Type Mult. Kind Note*

[Trigger,](#page-239-2) ServiceInterface.trigger, TriggerInterface.trigger

reference target for all Traceables. *Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

4

*Aggregated by AtpClassifier*.atpFeature, *ReceiverComSpec*.replaceWith, [RunnableEntity](#page-262-0)[.dataReadAccess,](#page-263-0) [Runnable](#page-262-0)

AutosarVariableRef 0..1 aggr This denotes the accessed variable.

<span id="page-279-0"></span>**Table B.65: VariableAccess**

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-253-0)*, *Multilanguage*

*Aggregated by* ApplicationInterface.indication, *AtpClassifier*.atpFeature, [BswInternalBehavior](#page-233-0)[.arTypedPerInstance](#page-233-3)

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table B.66: VariableDataPrototype**

280 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

gives the otherwise generic VariableDataPrototype a dedicated semantics.

the application software layer. VariableDataPrototype is used in various contexts and the specific context

[Memory,](#page-233-3) [BswModuleDescription](#page-236-0)[.providedData,](#page-238-2) [BswModuleDescription](#page-236-0)[.requiredData,](#page-239-3) BulkNvData Descriptor.bulkNvBlock, *[InternalBehavior](#page-255-0)*[.staticMemory,](#page-256-2) NvBlockDescriptor.ramBlock, NvDataInterface. nvData, [SenderReceiverInterface](#page-266-0)[.dataElement,](#page-266-3) ServiceInterface.event, [SwcInternalBehavior](#page-268-0)[.arTypedPer](#page-268-3) [InstanceMemory,](#page-268-3) [SwcInternalBehavior.](#page-268-0)[explicitInterRunnableVariable,](#page-269-0) [SwcInternalBehavior.](#page-268-0)[implicitInter](#page-269-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

[Entity.](#page-262-0)[dataReceivePointByArgument,](#page-263-1) [RunnableEntity.](#page-262-0)[dataReceivePointByValue,](#page-264-0) [RunnableEntity.](#page-262-0)[data](#page-264-1) [SendPoint,](#page-264-1) [RunnableEntity.](#page-262-0)[dataWriteAccess,](#page-264-2) [RunnableEntity.](#page-262-0)[readLocalVariable,](#page-265-0) [RunnableEntity](#page-262-0)[.written](#page-266-2)

0..1 attr This attribute allows for constraining the scope of the

cross the boundary of a single partition.

corresponding communication. For example, it possible to express whether the communication is intended to cross the boundary of an ECU or whether it is intended not to

*Base ARObject*, *AbstractAccessPoint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-253-0)*,

*MultilanguageReferrable*, *[Referrable](#page-260-0)*

*Attribute Type Mult. Kind Note*

*Class* **VariableAccess**

accessed Variable

[LocalVariable](#page-266-2)

scope VariableAccessScope Enum

*Class* **VariableDataPrototype**

*Referrable*, *[Referrable](#page-260-0)*

[RunnableVariable](#page-269-1)

*Attribute Type Mult. Kind Note*

tdCpSoftwareClusterResourceToTdMapping.short Name, tdCpSoftwareClusterResourceToTd Mapping.variationPoint.shortLabel

tdCpSoftwareClusterToTdMapping.shortName, tdCp SoftwareClusterToTdMapping.variationPoint.short

Base.variationPoint.shortLabel

SyncAccuracy.variationPoint.shortLabel

Condition.variationPoint.shortLabel

Description.variationPoint.shortLabel

Guarantee.variationPoint.shortLabel

Requirement.variationPoint.shortLabel

Argument.variationPoint.shortLabel

<span id="page-280-0"></span>**C Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[7\]](#page-12-6).

[TdMapping](#page-164-4)

[Mapping](#page-164-3)

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in the following table consists of the identification of the specific model

For more information about the concept of splitable model elements and how these

[TimingClock](#page-274-1)[.platformTimeBase](#page-274-7) platformTimeBase.globalTimeDomain, platformTime

[TimingExtension](#page-276-0)[.timingClockSyncAccuracy](#page-277-5) timingClockSyncAccuracy.shortName, timingClock

[TimingExtension](#page-276-0)[.timingClock](#page-277-4) timingClock.shortName, timingClock.variation

[TimingExtension](#page-276-0)[.timingCondition](#page-277-0) timingCondition.shortName, timing

[TimingExtension](#page-276-0)[.timingDescription](#page-277-1) timingDescription.shortName, timing

[TimingExtension](#page-276-0)[.timingGuarantee](#page-277-2) timingGuarantee.shortName, timing

[TimingExtension](#page-276-0)[.timingRequirement](#page-277-3) timingRequirement.shortName, timing

[TimingExtensionResource.](#page-40-1)[timingMode](#page-40-3) timingMode.shortName, timingMode.variation

[TimingExtensionResource.](#page-40-1)[timingVariable](#page-41-0) timingVariable.shortName, timingVariable.variation

**Table C.1: Usage of splitable elements**

281 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[TimingExtension](#page-276-0)[.timingResource](#page-278-0) timingResource.shortName [TimingExtensionResource.](#page-40-1)[timingArgument](#page-40-4) timingArgument.shortName, timing

Label

Point.shortLabel

Point.shortLabel

Point.shortLabel

element itself and the applicable value of the tagged value atp.Splitkey.

*Name of splitable element Splitkey*

[TDCpSoftwareClusterMappingSet](#page-164-2)[.tdCpSoftwareClusterResourceTo](#page-164-4)

[TDCpSoftwareClusterMappingSet](#page-164-2)[.tdCpSoftwareClusterToTd](#page-164-3)

<span id="page-281-0"></span>**D Variation Points in the Scope of this Document**

and the applicable value of the tagged value vh.latestBindingTime.

[TDCpSoftwareClusterMappingSet](#page-164-2)[.tdCpSoftwareClusterResourceToTdMapping](#page-164-4) postBuild [TDCpSoftwareClusterMappingSet](#page-164-2)[.tdCpSoftwareClusterToTdMapping](#page-164-3) postBuild [TimingClock](#page-274-1)[.platformTimeBase](#page-274-7) postBuild [TimingExtension](#page-276-0)[.timingClock](#page-277-4) postBuild [TimingExtension](#page-276-0)[.timingClockSyncAccuracy](#page-277-5) postBuild [TimingExtension](#page-276-0)[.timingCondition](#page-277-0) postBuild [TimingExtension](#page-276-0)[.timingDescription](#page-277-1) postBuild [TimingExtension](#page-276-0)[.timingGuarantee](#page-277-2) postBuild [TimingExtension](#page-276-0)[.timingRequirement](#page-277-3) postBuild [TimingExtensionResource.](#page-40-1)[timingArgument](#page-40-4) postBuild [TimingExtensionResource.](#page-40-1)[timingMode](#page-40-3) postBuild [TimingExtensionResource.](#page-40-1)[timingVariable](#page-41-0) postBuild

that contain variation points shall be treated please refer to [\[7\]](#page-12-6).

in the scope of this document.

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the following table consists of the identification of the model element itself

For more information about the concept of variation points and how model elements

**Table D.1: Usage of variation points**

282 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Variation Point Latest Binding Time*

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-282-1"></span>**E.1 Change History of this document according to AUTOSAR Re-**

283 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

specification items do not appear as hyperlinks in the document.

<span id="page-282-0"></span>**E Change History**

**lease R4.0.1**

none

none

none

none

none

none

<span id="page-282-2"></span>**E.1.1 Added Traceables in Release R4.0.1**

<span id="page-282-3"></span>**E.1.2 Changed Traceables in Release R4.0.1**

<span id="page-282-4"></span>**E.1.3 Deleted Traceables in Release R4.0.1**

<span id="page-282-5"></span>**E.1.4 Added Constraints in Release R4.0.1**

<span id="page-282-6"></span>**E.1.5 Changed Constraints in Release R4.0.1**

<span id="page-282-7"></span>**E.1.6 Deleted Constraints in Release R4.0.1**

<span id="page-283-0"></span>**E.2 Change History of this document according to AUTOSAR Re-**

<span id="page-283-7"></span>**E.3 Change History of this document according to AUTOSAR Re-**

[\[TPS\\_TIMEX\\_00003\]](#page-93-1) [EventTriggeringConstraint](#page-93-2) specifies occurrence behavior respectively

284 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[TPS\\_TIMEX\\_00004\]](#page-110-1) [LatencyTimingConstraint](#page-112-0) specifies latency constraints

**lease R4.0.2**

none

none

none

none

none

none

<span id="page-283-1"></span>**E.2.1 Added Traceables in Release R4.0.2**

<span id="page-283-2"></span>**E.2.2 Changed Traceables in Release R4.0.2**

<span id="page-283-3"></span>**E.2.3 Deleted Traceables in Release R4.0.2**

<span id="page-283-4"></span>**E.2.4 Added Constraints in Release R4.0.2**

<span id="page-283-5"></span>**E.2.5 Changed Constraints in Release R4.0.2**

<span id="page-283-6"></span>**E.2.6 Deleted Constraints in Release R4.0.2**

<span id="page-283-8"></span>**E.3.1 Added Traceables in Release R4.0.3**

model

[\[TPS\\_TIMEX\\_00001\]](#page-53-1) Purpose of [TimingDescriptionEvent](#page-275-0) [\[TPS\\_TIMEX\\_00002\]](#page-45-1) Purpose of [TimingDescriptionEventChain](#page-276-1)

[\[TPS\\_TIMEX\\_00005\]](#page-114-1) [AgeConstraint](#page-115-0) to specify age constraints

**lease R4.0.3**

**Number Heading**

[\[TPS\\_TIMEX\\_00006\]](#page-116-1) [SynchronizationTimingConstraint](#page-116-0) specifies synchronicity constraints [\[TPS\\_TIMEX\\_00007\]](#page-124-2) [ExecutionOrderConstraint](#page-127-0) specifies sequence of executing executable

[\[TPS\\_TIMEX\\_00008\]](#page-137-1) [ExecutionTimeConstraint](#page-138-0) to specify execution time constraints

[\[TPS\\_TIMEX\\_00010\]](#page-94-1) [PeriodicEventTriggering](#page-94-2) specifies periodic occurrences of events [\[TPS\\_TIMEX\\_00011\]](#page-99-1) [SporadicEventTriggering](#page-99-2) specifies sporadic occurrences of events [\[TPS\\_TIMEX\\_00012\]](#page-101-1) [ConcretePatternEventTriggering](#page-101-2) specifies concrete pattern of occur-

[\[TPS\\_TIMEX\\_00013\]](#page-104-2) [BurstPatternEventTriggering](#page-104-0) specifies burst of occurrences of events [\[TPS\\_TIMEX\\_00014\]](#page-108-1) [ArbitraryEventTriggering](#page-108-2) specifies arbitrary occurrences of an event [\[TPS\\_TIMEX\\_00015\]](#page-123-1) [OffsetTimingConstraint](#page-124-0) specifies offset between occurrences of events

[\[TPS\\_TIMEX\\_00017\]](#page-57-0) [TDEventVariableDataPrototype](#page-57-1) specifies events observable at

[\[TPS\\_TIMEX\\_00018\]](#page-58-0) [TDEventOperation](#page-59-1) specifies events observable at client/server ports. [\[TPS\\_TIMEX\\_00019\]](#page-59-0) [TDEventModeDeclaration](#page-60-0) specifies events observable at mode ports. [\[TPS\\_TIMEX\\_00020\]](#page-63-1) [TDEventSwcInternalBehavior](#page-64-0) specifies observable events of runnable en-

[\[TPS\\_TIMEX\\_00022\]](#page-68-0) [TDEventISignal](#page-68-2) specifies events related to the exchange of I-Signals [\[TPS\\_TIMEX\\_00023\]](#page-68-1) [TDEventIPdu](#page-69-1) specifies events related to the exchange of I-PDUs

[\[TPS\\_TIMEX\\_00024\]](#page-69-0) [TDEventFrame](#page-70-0) specifies events related to the exchange of network frames [\[TPS\\_TIMEX\\_00025\]](#page-73-0) [TDEventFrClusterCycleStart](#page-73-3) specifies the event related to the start of a

[\[TPS\\_TIMEX\\_00026\]](#page-73-1) [TDEventTTCanCycleStart](#page-74-2) specifies the event related to the start of a

[\[TPS\\_TIMEX\\_00028\]](#page-74-1) [TDEventBswInternalBehavior](#page-75-1) specifies observable events of BSW mod-

[\[TPS\\_TIMEX\\_00030\]](#page-76-0) [TDEventBswModule](#page-76-1) specifies observable events when basic software entries

[\[TPS\\_TIMEX\\_00031\]](#page-77-0) [TDEventBswModeDeclaration](#page-77-2) specifies observable events in case of BSW

**Table E.1: Added Traceables in 4.0.3**

285 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

entities

[\[TPS\\_TIMEX\\_00016\]](#page-54-1) Purpose of [TDEventVfb](#page-55-0)

tities [\[TPS\\_TIMEX\\_00021\]](#page-66-1) Purpose of [TDEventCom](#page-67-0)

[\[TPS\\_TIMEX\\_00027\]](#page-78-1) Purpose of [TDEventComplex](#page-79-1)

[\[TPS\\_TIMEX\\_00029\]](#page-75-0) Purpose of [TDEventBsw](#page-273-0)

[\[TPS\\_TIMEX\\_00032\]](#page-26-2) Purpose of [VfbTiming](#page-26-0) [\[TPS\\_TIMEX\\_00033\]](#page-27-2) Purpose of [SwcTiming](#page-27-0) [\[TPS\\_TIMEX\\_00034\]](#page-28-0) Purpose of [SystemTiming](#page-29-2) [\[TPS\\_TIMEX\\_00035\]](#page-30-1) Purpose of [BswModuleTiming](#page-30-2)

[\[TPS\\_TIMEX\\_00036\]](#page-32-0) Purpose of [EcuTiming](#page-32-1)

none

none

ule entities

are called

mode communication

[\[TPS\\_TIMEX\\_00037\]](#page-139-1) [TimingConstraint](#page-275-2) is a [Traceable](#page-278-3)

<span id="page-284-0"></span>**E.3.2 Changed Traceables in Release R4.0.3**

<span id="page-284-1"></span>**E.3.3 Deleted Traceables in Release R4.0.3**

[\[TPS\\_TIMEX\\_00009\]](#page-170-1) Optional use of timing extensions

rences of events

sender/receiver ports

FlexRay communication cycle

TTCAN communication cycle

<span id="page-285-0"></span>**E.3.4 Added Constraints in Release R4.0.3**

[\[constr\\_4504\]](#page-115-2) Restricted usage of [AgeConstraint](#page-115-0)

<span id="page-285-1"></span>**E.3.5 Changed Constraints in Release R4.0.3**

<span id="page-285-2"></span>**E.3.6 Deleted Constraints in Release R4.0.3**

<span id="page-285-4"></span>**E.4.1 Added Traceables in Release R4.1.1**

[\[TPS\\_TIMEX\\_00040\]](#page-168-1) Blueprinting [VfbTiming](#page-26-0)

[\[TPS\\_TIMEX\\_00044\]](#page-63-2) Purpose of [TDEventSwc](#page-63-4)

[\[TPS\\_TIMEX\\_00042\]](#page-55-1) Purpose of [TDEventVfbPort](#page-56-1) [\[TPS\\_TIMEX\\_00043\]](#page-56-0) Purpose of [TDEventVfbReference](#page-56-2)

<span id="page-285-5"></span>**E.4.2 Changed Traceables in Release R4.1.1**

[\[TPS\\_TIMEX\\_00038\]](#page-130-0) Purpose of [EOCExecutableEntityRefAbstract](#page-128-2)

[\[TPS\\_TIMEX\\_00041\]](#page-130-1) Purpose of [EOCExecutableEntityRefGroup](#page-128-0)

[\[TPS\\_TIMEX\\_00046\]](#page-130-2) Purpose of [EOCExecutableEntityRef](#page-129-1)

[\[TPS\\_TIMEX\\_00039\]](#page-61-0) [TDEventTrigger](#page-62-0) specifies events observable at trigger ports

[\[TPS\\_TIMEX\\_00045\]](#page-66-2) Purpose of [TDEventSwcInternalBehaviorReference](#page-66-3)

**lease R4.1.1**

**Number Heading**

[\[constr\\_4501\]](#page-82-0) Application rule for the occurrence expression [\[constr\\_4502\]](#page-83-2) Use references only as function operands

[\[constr\\_4505\]](#page-106-0) Specifying minimum and maximum number of occurrences [\[constr\\_4506\]](#page-106-1) Specifying minimum inter-arrival time and pattern length [\[constr\\_4507\]](#page-106-2) Specifying pattern length, pattern jitter and patter period

[\[constr\\_4503\]](#page-88-0) Restricted usage of [AutosarOperationArgumentInstance](#page-86-0) for Content Filter

**Table E.2: Added Constraints in R4.0.3**

<span id="page-285-3"></span>**E.4 Change History of this document according to AUTOSAR Re-**

**Table E.3: Added Traceables in 4.1.1**

286 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[constr\\_4500\]](#page-82-1) Restricted usage of functions

**Number Heading**

none

none

none

<span id="page-286-0"></span>**E.4.3 Deleted Traceables in Release R4.1.1**

<span id="page-286-1"></span>**E.4.4 Added Constraints in Release R4.1.1**

[\[constr\\_4509\]](#page-169-1) Only [VfbTiming](#page-26-0) shall be a Blueprint

[\[constr\\_4516\]](#page-47-3) Specifying event chain segments

[\[constr\\_4519\]](#page-102-0) Specifying [patternLength](#page-101-3)

chains

[Group](#page-128-0)

**Number Heading**

[\[constr\\_4511\]](#page-65-3) Validity of referencing [RunnableEntity](#page-262-0) [\[constr\\_4512\]](#page-66-5) Validity of referencing [VariableAccess](#page-278-2)

[\[constr\\_4517\]](#page-47-4) Referencing no further event chain segments

[\[constr\\_4523\]](#page-133-2) Specifying attributes [maxCycles](#page-128-5) and [maxSlots](#page-128-6) [\[constr\\_4524\]](#page-133-3) Referencing [TimingDescriptionEvent](#page-275-0)

[cutableEntityRefGroup](#page-128-0)s

[CExecutableEntityRef](#page-129-1)s

resenting a cycle

<span id="page-286-2"></span>**E.4.5 Changed Constraints in Release R4.1.1**

referenced by the [AgeConstraint](#page-115-0).

[\[constr\\_4520\]](#page-121-2) Specifying attribute [synchronizationConstraintType](#page-116-2) [\[constr\\_4521\]](#page-119-3) Specifying attribute [synchronizationConstraintType](#page-116-2)

[\[constr\\_4508\]](#page-169-0) [TDEventVfb](#page-55-0) shall reference [PortPrototypeBlueprint](#page-259-1) only in Blueprints

[\[constr\\_4513\]](#page-121-1) [SynchronizationTimingConstraint](#page-116-0) shall reference at least two events [\[constr\\_4514\]](#page-119-2) [SynchronizationTimingConstraint](#page-116-0) shall reference at least two event chains

[\[constr\\_4518\]](#page-47-5) Specifying [stimulus](#page-276-3) event and [response](#page-276-2) event of first and last event chain segment

[\[constr\\_4522\]](#page-117-4) [SynchronizationTimingConstraint](#page-116-0) shall either reference events or event

[\[constr\\_4529\]](#page-136-3) Number of nested elements referenced by the *root* [EOCExecutableEntityRef-](#page-128-0)

[\[constr\\_4530\]](#page-136-4) An [EOCExecutableEntityRefGroup](#page-128-0) representing a cycle shall reference only [EO-](#page-129-1)

[\[constr\\_4531\]](#page-136-5) Number of nested elements referenced by [EOCExecutableEntityRefGroup](#page-128-0) rep-

**Table E.4: Added Constraints in R4.1.1**

[\[constr\\_4504\]](#page-115-2) The [AgeConstraint](#page-115-0) is no longer restricted to events of type [TDEventVariable-](#page-57-1)

**Table E.5: Changed Constraints in R4.1.1**

287 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[DataPrototype](#page-57-1) only. All events indicating the receipt and reading of data can be

[\[constr\\_4525\]](#page-130-5) Precedence of successor relationships successor and [directSuccessor](#page-128-4) [\[constr\\_4526\]](#page-136-0) Specifying [maxCycles](#page-128-5) and [maxSlots](#page-128-6) in a Repetitive Execution Order Constraint [\[constr\\_4527\]](#page-136-1) Referencing [TimingDescriptionEvent](#page-275-0) in a Repetitive Execution Order Constraint [\[constr\\_4528\]](#page-136-2) The *root* [EOCExecutableEntityRefGroup](#page-128-0) shall reference only [EOCExe-](#page-128-0)

[\[constr\\_4515\]](#page-46-0) Specifying stimulus and response in [TimingDescriptionEventChain](#page-276-1)

[\[constr\\_4510\]](#page-65-2) Specifying references to [RunnableEntity](#page-262-0) and [VariableAccess](#page-278-2)

none

**Number Heading**

<span id="page-287-0"></span>**E.4.6 Deleted Constraints in Release R4.1.1**

<span id="page-287-2"></span>**E.5.1 Added Traceables in Release R4.1.2**

<span id="page-287-3"></span>**E.5.2 Changed Traceables in Release R4.1.2**

<span id="page-287-4"></span>**E.5.3 Deleted Traceables in Release R4.1.2**

<span id="page-287-5"></span>**E.5.4 Added Constraints in Release R4.1.2**

[\[constr\\_4532\]](#page-130-6) Successor relationship is not self-referencing [\[constr\\_4533\]](#page-130-7) Maximum number of successor relationships

[\[constr\\_4540\]](#page-136-7) [maxCycles](#page-128-5) and [maxSlots](#page-128-6) shall not be zero

Execution Order Constraint

cution Order Constraint

[constr\_4535] Same Mode of any [ExecutableEntity](#page-247-0)

[\[constr\\_4534\]](#page-131-3) Maximum number of [directSuccessor](#page-128-4) relationships

[\[constr\\_4537\]](#page-131-5) References among elements in an [ExecutionOrderConstraint](#page-127-0)

[\[constr\\_4543\]](#page-95-0) Maximum value of the parameter [minimumInterArrivalTime](#page-94-4)

[\[constr\\_4538\]](#page-133-4) Hierarchical Execution Order Constraint: [EOCExecutableEntityRef](#page-129-1) and [EOCEx-](#page-129-1)

[\[constr\\_4539\]](#page-136-6) The successor relationships successor and [directSuccessor](#page-128-4) shall not be used

[\[constr\\_4541\]](#page-132-2) [EOCExecutableEntityRef](#page-129-1) shall reference [ExecutableEntity](#page-247-0) in Ordinary Exe-

[\[constr\\_4542\]](#page-134-1) [EOCExecutableEntityRef](#page-129-1) shall reference [ExecutableEntity](#page-247-0) in Hierarchical

**Table E.6: Added Constraints in R4.1.2**

288 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[ecutableEntityRef](#page-129-1) shall be target or source of a successor relationship

[\[constr\\_4536\]](#page-131-4) Compatible recurrence of any [ExecutableEntity](#page-247-0)

**lease R4.1.2**

<span id="page-287-1"></span>**E.5 Change History of this document according to AUTOSAR Re-**

none

none

none

none

**Number Heading**

<span id="page-288-0"></span>**E.5.5 Changed Constraints in Release R4.1.2**

<span id="page-288-1"></span>**E.5.6 Deleted Constraints in Release R4.1.2**

<span id="page-288-3"></span>**E.6.1 Added Traceables in Release R4.1.3**

<span id="page-288-4"></span>**E.6.2 Changed Traceables in Release R4.1.3**

<span id="page-288-5"></span>**E.6.3 Deleted Traceables in Release R4.1.3**

<span id="page-288-6"></span>**E.6.4 Added Constraints in Release R4.1.3**

<span id="page-288-7"></span>**E.6.5 Changed Constraints in Release R4.1.3**

<span id="page-288-8"></span>**E.6.6 Deleted Constraints in Release R4.1.3**

**lease R4.1.3**

<span id="page-288-2"></span>**E.6 Change History of this document according to AUTOSAR Re-**

289 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

none

none

none

none

none

none

none

<span id="page-289-0"></span>**E.7 Change History of this document according to AUTOSAR Re-**

**Table E.7: Added Traceables in 4.2.1**

[\[TPS\\_TIMEX\\_00007\]](#page-124-2) Added the possibility to reference [RTEEvent](#page-260-2)s and [BswEvent](#page-231-2)s in addi-

**Table E.8: Changed Traceables in 4.2.1**

[\[constr\\_4548\]](#page-132-3) [EOCEventRef](#page-129-0) shall reference [AbstractEvent](#page-229-0) in Ordinary Execution Order Con-

[\[constr\\_4549\]](#page-134-2) [EOCEventRef](#page-129-0) shall reference [AbstractEvent](#page-229-0) in Hierarchical Execution Order Con-

[\[constr\\_4550\]](#page-134-3) A Hierarchical Execution Order Constraint shall have an unambiguous root [EOCExe-](#page-128-0)

**Table E.9: Added Constraints in R4.2.1**

[\[constr\\_4528\]](#page-136-2) The *root* [EOCExecutableEntityRefGroup](#page-128-0) shall reference only [EOCExe-](#page-128-0)

290 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[constr\\_4544\]](#page-102-1) Specifying [patternLength](#page-101-3), [patternJitter](#page-101-6) and [patternPeriod](#page-101-5)

[\[constr\\_4545\]](#page-131-1) Referring either [ExecutableEntity](#page-247-0)s or [AbstractEvent](#page-229-0)s

[\[constr\\_4547\]](#page-131-6) Setting the attribute [permitMultipleReferencesToEE](#page-127-4)

[cutableEntityRefGroup](#page-128-0)

[cutableEntityRefGroup](#page-128-0)s

<span id="page-289-5"></span>**E.7.5 Changed Constraints in Release R4.2.1**

tion to [ExecutableEntity](#page-247-0)s. The optional attributes [executionOrder-](#page-127-2)[ConstraintType](#page-127-2), [isEvent](#page-127-3) and [permitMultipleReferencesToEE](#page-127-4) have been specified to support consistency checking of an execution order con-

[\[TPS\\_TIMEX\\_00047\]](#page-130-3) Purpose of [ExecutionOrderConstraintTypeEnum](#page-128-1)

**lease R4.2.1**

**Number Heading**

**Number Heading**

**Number Heading**

**Number Heading**

none

<span id="page-289-1"></span>**E.7.1 Added Traceables in Release R4.2.1**

[\[TPS\\_TIMEX\\_00048\]](#page-130-4) Purpose of [EOCEventRef](#page-129-0)

<span id="page-289-2"></span>**E.7.2 Changed Traceables in Release R4.2.1**

straint.

<span id="page-289-3"></span>**E.7.3 Deleted Traceables in Release R4.2.1**

<span id="page-289-4"></span>**E.7.4 Added Constraints in Release R4.2.1**

[\[constr\\_4546\]](#page-131-2) Setting the attribute [isEvent](#page-127-3)

straint

straint

[\[constr\\_4530\]](#page-136-4) An [EOCExecutableEntityRefGroup](#page-128-0) representing a cycle shall reference only [EO-](#page-129-1)

[constr\_4535] An [ExecutionOrderConstraint](#page-127-0) needs to be consistent regarding effective modes

**Table E.10: Changed Constraints in R4.2.1**

<span id="page-290-1"></span>**E.8 Change History of this document according to AUTOSAR Re-**

291 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[CExecutableEntityRef](#page-129-1)s respectively [EOCEventRef](#page-129-0)s

[\[constr\\_4537\]](#page-131-5) References among elements in an [ExecutionOrderConstraint](#page-127-0)

[\[constr\\_4533\]](#page-130-7) Maximum number of successor relationships

<span id="page-290-0"></span>**E.7.6 Deleted Constraints in Release R4.2.1**

<span id="page-290-2"></span>**E.8.1 Added Traceables in Release R4.2.2**

<span id="page-290-3"></span>**E.8.2 Changed Traceables in Release R4.2.2**

<span id="page-290-4"></span>**E.8.3 Deleted Traceables in Release R4.2.2**

<span id="page-290-5"></span>**E.8.4 Added Constraints in Release R4.2.2**

<span id="page-290-6"></span>**E.8.5 Changed Constraints in Release R4.2.2**

**lease R4.2.2**

none

none

none

none

none

none

[\[constr\\_4534\]](#page-131-3) Maximum number of [directSuccessor](#page-128-4) relationships

[\[constr\\_4536\]](#page-131-4) Compatible recurrence of any [ExecutableEntity](#page-247-0)

<span id="page-291-0"></span>**E.8.6 Deleted Constraints in Release R4.2.2**

<span id="page-291-2"></span>**E.9.1 Added Traceables in Release R4.3.0**

[\[TPS\\_TIMEX\\_00049\]](#page-38-0) Purpose of [TimingCondition](#page-39-0)

<span id="page-291-3"></span>**E.9.2 Changed Traceables in Release R4.3.0**

<span id="page-291-4"></span>**E.9.3 Added Constraints in Release R4.3.0**

<span id="page-291-5"></span>**E.9.4 Changed Constraints in Release R4.3.0**

<span id="page-291-6"></span>**E.9.5 Deleted Constraints in Release R4.3.0**

[\[constr\\_4501\]](#page-82-0) Application rule for the occurrence expression

[\[constr\\_4551\]](#page-83-0) Use only Numericals in [TDEventOccurrenceExpression](#page-84-0)

[\[constr\\_4552\]](#page-88-1) Restricted usage of [AutosarVariableInstance](#page-85-0) for Content Filter

[\[TPS\\_TIMEX\\_00050\]](#page-38-1) Purpose of [TimingConditionFormula](#page-40-0) [\[TPS\\_TIMEX\\_00051\]](#page-38-2) Purpose of [TimingExtensionResource](#page-40-1) [\[TPS\\_TIMEX\\_00052\]](#page-71-1) Purpose of [TDEventFrameEthernet](#page-71-0)

**lease R4.3.0**

**Number Heading**

**Number Heading**

**Number Heading**

<span id="page-291-1"></span>**E.9 Change History of this document according to AUTOSAR Re-**

**Table E.11: Added Traceables in 4.3.0**

**Table E.12: Added Constraints in R4.3.0**

**Table E.13: Added Constraints in R4.3.0**

292 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

none

none

none

<span id="page-292-0"></span>**E.10 Change History of this document according to AUTOSAR Re-**

<span id="page-292-6"></span>**E.11 Change History of this document according to AUTOSAR Re-**

[\[TPS\\_TIMEX\\_00056\]](#page-54-7) Attribute [category](#page-254-0) used in context of [TimingDescriptionEvent](#page-275-0) and LET [\[TPS\\_TIMEX\\_00057\]](#page-140-2) Attribute [category](#page-254-0) used in context of [TimingDescriptionEventChain](#page-276-1)

**Table E.14: Added Traceables in 4.4.0**

293 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**lease R4.3.1**

none

none

none

none

none

<span id="page-292-1"></span>**E.10.1 Added Traceables in Release R4.3.1**

<span id="page-292-2"></span>**E.10.2 Changed Traceables in Release R4.3.1**

<span id="page-292-3"></span>**E.10.3 Added Constraints in Release R4.3.1**

<span id="page-292-4"></span>**E.10.4 Changed Constraints in Release R4.3.1**

<span id="page-292-5"></span>**E.10.5 Deleted Constraints in Release R4.3.1**

<span id="page-292-7"></span>**E.11.1 Added Traceables in Release R4.4.0**

[\[TPS\\_TIMEX\\_00055\]](#page-150-0) Purpose of [letInterval](#page-128-7)

and LET

[\[TPS\\_TIMEX\\_00053\]](#page-31-2) Purpose of [BswCompositionTiming](#page-31-0)

[\[TPS\\_TIMEX\\_00054\]](#page-122-2) Purpose of [SynchronizationPointConstraint](#page-122-0)

**lease R4.4.0**

**Number Heading**

<span id="page-293-0"></span>**E.11.2 Changed Traceables in Release R4.4.0**

<span id="page-293-1"></span>**E.11.3 Added Constraints in Release R4.4.0**

[\[constr\\_4558\]](#page-140-6) Applicability of LET semantics

<span id="page-293-2"></span>**E.11.4 Changed Constraints in Release R4.4.0**

<span id="page-293-3"></span>**E.11.5 Deleted Constraints in Release R4.4.0**

<span id="page-293-5"></span>**E.12.1 Added Traceables in Release 19-11**

<span id="page-293-6"></span>**E.12.2 Changed Traceables in Release 19-11**

[\[constr\\_4553\]](#page-151-1) Usage of optional attribute [ignoreOrderAllowed](#page-127-5)

[\[constr\\_4554\]](#page-150-2) Usage of optional directed association/reference [letInterval](#page-128-7)

[\[constr\\_4559\]](#page-54-8) [category](#page-254-0) of [TimingDescriptionEvent](#page-275-0) shall not be extended [\[constr\\_4560\]](#page-47-6) [category](#page-254-0) of [TimingDescriptionEventChain](#page-276-1) shall not be extended

[\[constr\\_4555\]](#page-141-3) Usage of the category value [LET\\_RELEASE](#page-54-3) in [TimingDescriptionEvent](#page-275-0) [\[constr\\_4556\]](#page-141-4) Usage of the category value [LET\\_TERMINATE](#page-54-4) in [TimingDescriptionEvent](#page-275-0) [\[constr\\_4557\]](#page-141-5) Usage of the category value [LET\\_INTERVAL](#page-46-3) in [TimingDescriptionEventChain](#page-276-1)

**Table E.15: Added Constraints in R4.4.0**

[constr\_4535] An [ExecutionOrderConstraint](#page-127-0) needs to be consistent regarding effective modes

**Table E.16: Deleted Constraints in R4.4.0**

<span id="page-293-4"></span>**E.12 Change History of this document according to AUTOSAR Re-**

294 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

none

none

none

none

**Number Heading**

**Number Heading**

**lease R19-11**

<span id="page-294-0"></span>**E.12.3 Added Constraints in Release 19-11**

<span id="page-294-1"></span>**E.12.4 Changed Constraints in Release 19-11**

<span id="page-294-2"></span>**E.12.5 Deleted Constraints in Release 19-11**

**lease R20-11**

**Number Heading**

<span id="page-294-4"></span>**E.13.1 Added Traceables in R20-11**

<span id="page-294-5"></span>**E.13.2 Changed Traceables in R20-11**

<span id="page-294-6"></span>**E.13.3 Deleted Traceables in R20-11**

<span id="page-294-7"></span>**E.13.4 Added Constraints in R20-11**

**Number Heading**

<span id="page-294-3"></span>**E.13 Change History of this document according to AUTOSAR Re-**

**Table E.17: Added Traceables in R20-11**

[\[constr\\_4561\]](#page-160-4){DRAFT} Usage of the category value [DISPATCH\\_ENTRY\\_POINT](#page-160-2) in [TimingDe-](#page-275-0)

[\[constr\\_4562\]](#page-160-5){DRAFT} Usage of the category value [DISPATCH\\_EXIT\\_POINT](#page-160-3) in [TimingDe-](#page-275-0)

[\[constr\\_4563\]](#page-165-5){DRAFT} [TDCpSoftwareClusterMapping](#page-165-2) shall reference only dispatcher or LET

295 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[TPS\\_TIMEX\\_00066\]](#page-164-0) Purpose of [TDCpSoftwareClusterMappingSet](#page-164-2) [\[TPS\\_TIMEX\\_00067\]](#page-165-0) Purpose of [TDCpSoftwareClusterMapping](#page-165-2)

[scriptionEvent](#page-275-0)

[scriptionEvent](#page-275-0)

interval

[\[TPS\\_TIMEX\\_00068\]](#page-165-1) Purpose of [TDCpSoftwareClusterResourceMapping](#page-166-1)

none

none

none

none

none

[\[constr\\_4564\]](#page-166-2){DRAFT} [TDCpSoftwareClusterResourceMapping](#page-166-1) shall reference only dis-

[\[constr\\_4565\]](#page-166-3){DRAFT} Consistency of [TDCpSoftwareClusterMapping](#page-165-2) and [TDCpSoft-](#page-166-1)

[\[constr\\_4566\]](#page-160-6){DRAFT} [SystemTiming](#page-29-2) describing timing of software clusters and category of [Sys-](#page-271-0)

**Table E.18: Added Constraints in R20-11**

<span id="page-295-2"></span>**E.14 Change History of this document according to AUTOSAR Re-**

[EventTriggeringConstraint](#page-93-2) specifies occurrence behavior

[SynchronizationTimingConstraint](#page-116-0) specifies synchronicity

[ExecutionOrderConstraint](#page-127-0) specifies sequence of executing executable

[ConcretePatternEventTriggering](#page-101-2) specifies concrete pattern of

[wareClusterResourceMapping](#page-166-1)

[\[constr\\_4567\]](#page-165-6){DRAFT} Reference [provider](#page-165-3) of [TDCpSoftwareClusterMapping](#page-165-2) [\[constr\\_4568\]](#page-165-7){DRAFT} Reference [requestor](#page-165-4) of [TDCpSoftwareClusterMapping](#page-165-2)

patcher or LET interval

[tem](#page-271-0)

<span id="page-295-0"></span>**E.13.5 Changed Constraints in R20-11**

<span id="page-295-1"></span>**E.13.6 Deleted Constraints in R20-11**

**lease R21-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00003\]](#page-93-1)

[\[TPS\\_TIMEX\\_00006\]](#page-116-1)

[\[TPS\\_TIMEX\\_00007\]](#page-124-2)

[\[TPS\\_TIMEX\\_00012\]](#page-101-1)

<span id="page-295-3"></span>**E.14.1 Added Traceables in R21-11**

[\[TPS\\_TIMEX\\_00001\]](#page-53-1) Purpose of [TimingDescriptionEvent](#page-275-0)

respectively model

[\[TPS\\_TIMEX\\_00005\]](#page-114-1) [AgeConstraint](#page-115-0) to specify age constraints

occurrences of events

constraints

entities

[\[TPS\\_TIMEX\\_00009\]](#page-170-1) Optional use of timing extensions

[\[TPS\\_TIMEX\\_00002\]](#page-45-1) Purpose of [TimingDescriptionEventChain](#page-276-1)

[\[TPS\\_TIMEX\\_00004\]](#page-110-1) [LatencyTimingConstraint](#page-112-0) specifies latency constraints

[\[TPS\\_TIMEX\\_00008\]](#page-137-1) [ExecutionTimeConstraint](#page-138-0) to specify execution time constraints

[\[TPS\\_TIMEX\\_00010\]](#page-94-1) [PeriodicEventTriggering](#page-94-2) specifies periodic occurrences of events [\[TPS\\_TIMEX\\_00011\]](#page-99-1) [SporadicEventTriggering](#page-99-2) specifies sporadic occurrences of events

5

296 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

none

none

4

[\[TPS\\_TIMEX\\_00013\]](#page-104-2) [BurstPatternEventTriggering](#page-104-0) specifies burst of occurrences of events [\[TPS\\_TIMEX\\_00014\]](#page-108-1) [ArbitraryEventTriggering](#page-108-2) specifies arbitrary occurrences of an event

[\[TPS\\_TIMEX\\_00018\]](#page-58-0) [TDEventOperation](#page-59-1) specifies events observable at client/server ports. [\[TPS\\_TIMEX\\_00019\]](#page-59-0) [TDEventModeDeclaration](#page-60-0) specifies events observable at mode ports.

[\[TPS\\_TIMEX\\_00022\]](#page-68-0) [TDEventISignal](#page-68-2) specifies events related to the exchange of I-Signals

[\[TPS\\_TIMEX\\_00024\]](#page-69-0) [TDEventFrame](#page-70-0) specifies events related to the exchange of network frames

[\[TPS\\_TIMEX\\_00023\]](#page-68-1) [TDEventIPdu](#page-69-1) specifies events related to the exchange of I-PDUs

a FlexRay communication cycle

TTCAN communication cycle

BSW mode communication

[\[TPS\\_TIMEX\\_00038\]](#page-130-0) Purpose of [EOCExecutableEntityRefAbstract](#page-128-2)

[\[TPS\\_TIMEX\\_00041\]](#page-130-1) Purpose of [EOCExecutableEntityRefGroup](#page-128-0)

[\[TPS\\_TIMEX\\_00039\]](#page-61-0) [TDEventTrigger](#page-62-0) specifies events observable at trigger ports

[\[TPS\\_TIMEX\\_00045\]](#page-66-2) Purpose of [TDEventSwcInternalBehaviorReference](#page-66-3)

5

297 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[OffsetTimingConstraint](#page-124-0) specifies offset between occurrences of

[TDEventVariableDataPrototype](#page-57-1) specifies events observable at

[TDEventSwcInternalBehavior](#page-64-0) specifies observable events of runnable

[TDEventFrClusterCycleStart](#page-73-3) specifies the event related to the start of

[TDEventTTCanCycleStart](#page-74-2) specifies the event related to the start of a

[TDEventBswInternalBehavior](#page-75-1) specifies observable events of BSW

[TDEventBswModule](#page-76-1) specifies observable events when basic software

[TDEventBswModeDeclaration](#page-77-2) specifies observable events in case of

**Number Heading**

events

entities

[\[TPS\\_TIMEX\\_00027\]](#page-78-1) Purpose of [TDEventComplex](#page-79-1)

[\[TPS\\_TIMEX\\_00029\]](#page-75-0) Purpose of [TDEventBsw](#page-273-0)

[\[TPS\\_TIMEX\\_00032\]](#page-26-2) Purpose of [VfbTiming](#page-26-0) [\[TPS\\_TIMEX\\_00033\]](#page-27-2) Purpose of [SwcTiming](#page-27-0) [\[TPS\\_TIMEX\\_00034\]](#page-28-0) Purpose of [SystemTiming](#page-29-2) [\[TPS\\_TIMEX\\_00035\]](#page-30-1) Purpose of [BswModuleTiming](#page-30-2)

[\[TPS\\_TIMEX\\_00036\]](#page-32-0) Purpose of [EcuTiming](#page-32-1)

[\[TPS\\_TIMEX\\_00040\]](#page-168-1) Blueprinting [VfbTiming](#page-26-0)

[\[TPS\\_TIMEX\\_00044\]](#page-63-2) Purpose of [TDEventSwc](#page-63-4)

[\[TPS\\_TIMEX\\_00042\]](#page-55-1) Purpose of [TDEventVfbPort](#page-56-1)

[\[TPS\\_TIMEX\\_00043\]](#page-56-0) Purpose of [TDEventVfbReference](#page-56-2)

module entities

entries are called

[\[TPS\\_TIMEX\\_00037\]](#page-139-1) [TimingConstraint](#page-275-2) is a [Traceable](#page-278-3)

[\[TPS\\_TIMEX\\_00021\]](#page-66-1) Purpose of [TDEventCom](#page-67-0)

sender/receiver ports

[\[TPS\\_TIMEX\\_00016\]](#page-54-1) Purpose of [TDEventVfb](#page-55-0)

[\[TPS\\_TIMEX\\_00015\]](#page-123-1)

[\[TPS\\_TIMEX\\_00017\]](#page-57-0)

[\[TPS\\_TIMEX\\_00020\]](#page-63-1)

[\[TPS\\_TIMEX\\_00025\]](#page-73-0)

[\[TPS\\_TIMEX\\_00026\]](#page-73-1)

[\[TPS\\_TIMEX\\_00028\]](#page-74-1)

[\[TPS\\_TIMEX\\_00030\]](#page-76-0)

[\[TPS\\_TIMEX\\_00031\]](#page-77-0)

4

[TDEventFrameEthernet](#page-71-0) specifies events related to the exchange of

Attribute [category](#page-254-0) used in context of [TimingDescriptionEvent](#page-275-0) and

Attribute [category](#page-254-0) used in context of [TimingDescriptionEventChain](#page-276-1)

[SynchronizationPointConstraint](#page-122-0) explicitly specifies a

synchronization point between executable entities

**Table E.19: Added Traceables in R21-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00052\]](#page-71-1)

[\[TPS\\_TIMEX\\_00054\]](#page-122-2)

[\[TPS\\_TIMEX\\_00056\]](#page-54-7)

[\[TPS\\_TIMEX\\_00057\]](#page-140-2)

none

none

[\[TPS\\_TIMEX\\_00046\]](#page-130-2) Purpose of [EOCExecutableEntityRef](#page-129-1)

[\[TPS\\_TIMEX\\_00050\]](#page-38-1) Purpose of [TimingConditionFormula](#page-40-0) [\[TPS\\_TIMEX\\_00051\]](#page-38-2) Purpose of [TimingExtensionResource](#page-40-1)

Ethernet frames [\[TPS\\_TIMEX\\_00053\]](#page-31-2) Purpose of [BswCompositionTiming](#page-31-0)

[\[TPS\\_TIMEX\\_00055\]](#page-150-0) Purpose of the attribute [letInterval](#page-128-7)

[\[TPS\\_TIMEX\\_00066\]](#page-164-0) Purpose of [TDCpSoftwareClusterMappingSet](#page-164-2) [\[TPS\\_TIMEX\\_00067\]](#page-165-0) Purpose of [TDCpSoftwareClusterMapping](#page-165-2)

[\[TPS\\_TIMEX\\_00068\]](#page-165-1) Purpose of [TDCpSoftwareClusterResourceMapping](#page-166-1)

[\[constr\\_4501\]](#page-82-0) Application rule for the occurrence expression in [TDEventComplex](#page-79-1)

[\[constr\\_4503\]](#page-88-0) Restricted usage of [AutosarOperationArgumentInstance](#page-86-0) for Content Filter 5

298 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

LET

<span id="page-297-0"></span>**E.14.2 Changed Traceables in R21-11**

<span id="page-297-1"></span>**E.14.3 Deleted Traceables in R21-11**

<span id="page-297-2"></span>**E.14.4 Added Constraints in R21-11**

[\[constr\\_4500\]](#page-82-1) Restricted usage of functions

[\[constr\\_4502\]](#page-83-2) Use references only as function operands

**Number Heading**

and LET

[\[TPS\\_TIMEX\\_00048\]](#page-130-4) Purpose of [EOCEventRef](#page-129-0) [\[TPS\\_TIMEX\\_00049\]](#page-38-0) Purpose of [TimingCondition](#page-39-0)

[\[TPS\\_TIMEX\\_00047\]](#page-130-3) Purpose of [ExecutionOrderConstraintTypeEnum](#page-128-1)

4

[\[constr\\_4508\]](#page-169-0) [TDEventVfb](#page-55-0) shall reference [PortPrototypeBlueprint](#page-259-1) only in Blueprints

[\[constr\\_4513\]](#page-121-1) [SynchronizationTimingConstraint](#page-116-0) shall reference at least two events

[\[constr\\_4525\]](#page-130-5) Precedence of successor relationships successor and [directSuccessor](#page-128-4) [\[constr\\_4526\]](#page-136-0) Specifying [maxCycles](#page-128-5) and [maxSlots](#page-128-6) in a Repetitive Execution Order Constraint

[\[constr\\_4515\]](#page-46-0) Specifying stimulus and response in [TimingDescriptionEventChain](#page-276-1)

[\[constr\\_4514\]](#page-119-2) [SynchronizationTimingConstraint](#page-116-0) shall reference at least two event chains

Specifying [stimulus](#page-276-3) event and [response](#page-276-2) event of first and last event chain

[SynchronizationTimingConstraint](#page-116-0) shall either reference events or event

Referencing [TimingDescriptionEvent](#page-275-0) in a Repetitive Execution Order

An [EOCExecutableEntityRefGroup](#page-128-0) representing a cycle shall reference only

Number of nested elements referenced by [EOCExecutableEntityRefGroup](#page-128-0)

The *root* [EOCExecutableEntityRefGroup](#page-128-0) shall reference only

[EOCExecutableEntityRef](#page-129-1)s respectively [EOCEventRef](#page-129-0)s

5

299 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[constr\\_4510\]](#page-65-2) Specifying references to [RunnableEntity](#page-262-0) and [VariableAccess](#page-278-2)

**Number Heading**

[\[constr\\_4518\]](#page-47-5)

[\[constr\\_4522\]](#page-117-4)

[\[constr\\_4527\]](#page-136-1)

[\[constr\\_4528\]](#page-136-2)

[\[constr\\_4529\]](#page-136-3)

[\[constr\\_4530\]](#page-136-4)

[\[constr\\_4531\]](#page-136-5)

[\[constr\\_4504\]](#page-115-2) Restricted usage of [AgeConstraint](#page-115-0)

[\[constr\\_4509\]](#page-169-1) Only [VfbTiming](#page-26-0) shall be a Blueprint

[\[constr\\_4516\]](#page-47-3) Specifying event chain segments

segment [\[constr\\_4519\]](#page-102-0) Specifying [patternLength](#page-101-3)

chains

Constraint

[\[constr\\_4511\]](#page-65-3) Validity of referencing [RunnableEntity](#page-262-0) [\[constr\\_4512\]](#page-66-5) Validity of referencing [VariableAccess](#page-278-2)

[\[constr\\_4517\]](#page-47-4) Referencing no further event chain segments

[\[constr\\_4523\]](#page-133-2) Specifying attributes [maxCycles](#page-128-5) and [maxSlots](#page-128-6)

[EOCExecutableEntityRefGroup](#page-128-0)s

[EOCExecutableEntityRefGroup](#page-128-0)

[\[constr\\_4534\]](#page-131-3) Maximum number of [directSuccessor](#page-128-4) relationships [\[constr\\_4536\]](#page-131-4) Compatible recurrence of any [ExecutableEntity](#page-247-0)

Number of nested elements referenced by the *root*

[\[constr\\_4537\]](#page-131-5) References among elements in an [ExecutionOrderConstraint](#page-127-0)

[\[constr\\_4524\]](#page-133-3) Referencing [TimingDescriptionEvent](#page-275-0)

representing a cycle

[\[constr\\_4532\]](#page-130-6) Successor relationship is not self-referencing [\[constr\\_4533\]](#page-130-7) Maximum number of successor relationships

[\[constr\\_4520\]](#page-121-2) Specifying attribute [synchronizationConstraintType](#page-116-2) [\[constr\\_4521\]](#page-119-3) Specifying attribute [synchronizationConstraintType](#page-116-2)

[\[constr\\_4505\]](#page-106-0) Specifying minimum and maximum number of occurrences [\[constr\\_4506\]](#page-106-1) Specifying minimum inter-arrival time and pattern length [\[constr\\_4507\]](#page-106-2) Specifying pattern length, pattern jitter and patter period

4

[\[constr\\_4539\]](#page-136-6) The successor relationships successor and [directSuccessor](#page-128-4) shall not be used

Hierarchical Execution Order Constraint: [EOCExecutableEntityRef](#page-129-1),

[EOCEventRef](#page-129-0), and [EOCExecutableEntityRefGroup](#page-128-0) shall be target or source

[EOCExecutableEntityRef](#page-129-1) shall reference [ExecutableEntity](#page-247-0) in Ordinary

[EOCEventRef](#page-129-0) shall reference [AbstractEvent](#page-229-0) in Ordinary Execution Order

A Hierarchical Execution Order Constraint shall have an unambiguous root

[EOCEventRef](#page-129-0) shall reference [AbstractEvent](#page-229-0) in Hierarchical Execution Order

[EOCExecutableEntityRef](#page-129-1) shall reference [ExecutableEntity](#page-247-0) in Hierarchical

**Number Heading**

of a successor relationship

[\[constr\\_4540\]](#page-136-7) [maxCycles](#page-128-5) and [maxSlots](#page-128-6) shall not be zero

Execution Order Constraint

Execution Order Constraint

[\[constr\\_4546\]](#page-131-2) Setting the attribute [isEvent](#page-127-3)

Constraint

Constraint

[\[constr\\_4558\]](#page-140-6) Applicability of LET semantics

intervals

LET intervals

[\[constr\\_4543\]](#page-95-0) Maximum value of the parameter [minimumInterArrivalTime](#page-94-4)

[\[constr\\_4545\]](#page-131-1) Referring either [ExecutableEntity](#page-247-0)s or [AbstractEvent](#page-229-0)s

[\[constr\\_4547\]](#page-131-6) Setting the attribute [permitMultipleReferencesToEE](#page-127-4)

[EOCExecutableEntityRefGroup](#page-128-0) [\[constr\\_4551\]](#page-83-0) Use only Numericals in [TDEventOccurrenceExpression](#page-84-0)

[\[constr\\_4553\]](#page-151-1) Usage of optional attribute [ignoreOrderAllowed](#page-127-5)

[TimingDescriptionEventChain](#page-276-1)

[TimingDescriptionEvent](#page-275-0)

[TimingDescriptionEvent](#page-275-0)

[\[constr\\_4544\]](#page-102-1) Specifying [patternLength](#page-101-3), [patternJitter](#page-101-6) and [patternPeriod](#page-101-5)

[\[constr\\_4552\]](#page-88-1) Restricted usage of [AutosarVariableInstance](#page-85-0) for Content Filter

[\[constr\\_4555\]](#page-141-3) Usage of the category value [LET\\_RELEASE](#page-54-3) in [TimingDescriptionEvent](#page-275-0) [\[constr\\_4556\]](#page-141-4) Usage of the category value [LET\\_TERMINATE](#page-54-4) in [TimingDescriptionEvent](#page-275-0)

[\[constr\\_4554\]](#page-150-2) Usage of optional directed association/reference [letInterval](#page-128-7)

Usage of the category value [LET\\_INTERVAL](#page-46-3) in

[\[constr\\_4559\]](#page-54-8) [category](#page-254-0) of [TimingDescriptionEvent](#page-275-0) shall not be extended

[\[constr\\_4560\]](#page-47-6) [category](#page-254-0) of [TimingDescriptionEventChain](#page-276-1) shall not be extended

Usage of the category value [DISPATCH\\_ENTRY\\_POINT](#page-160-2) in

Usage of the category value [DISPATCH\\_EXIT\\_POINT](#page-160-3) in

Consistency of [TDCpSoftwareClusterMapping](#page-165-2) and

[\[constr\\_4566\]](#page-160-6) [SystemTiming](#page-29-2) describing timing of software clusters and category of [System](#page-271-0) 5

300 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[TDCpSoftwareClusterResourceMapping](#page-166-1)

[TDCpSoftwareClusterMapping](#page-165-2) shall reference only dispatchers or LET

[TDCpSoftwareClusterResourceMapping](#page-166-1) shall reference only dispatchers or

[\[constr\\_4538\]](#page-133-4)

[\[constr\\_4541\]](#page-132-2)

[\[constr\\_4542\]](#page-134-1)

[\[constr\\_4548\]](#page-132-3)

[\[constr\\_4549\]](#page-134-2)

[\[constr\\_4550\]](#page-134-3)

[\[constr\\_4557\]](#page-141-5)

[\[constr\\_4561\]](#page-160-4)

[\[constr\\_4562\]](#page-160-5)

[\[constr\\_4563\]](#page-165-5)

[\[constr\\_4564\]](#page-166-2)

[\[constr\\_4565\]](#page-166-3)

4

**Table E.20: Added Constraints in R21-11**

<span id="page-300-2"></span>**E.15 Change History of this document according to AUTOSAR Re-**

Optionality of [LatencyTimingConstraint](#page-112-0).[minimum](#page-112-3) used in an LET

[\[constr\\_4567\]](#page-165-6) Reference [provider](#page-165-3) of [TDCpSoftwareClusterMapping](#page-165-2) [\[constr\\_4568\]](#page-165-7) Reference [requestor](#page-165-4) of [TDCpSoftwareClusterMapping](#page-165-2)

**Number Heading**

none

none

<span id="page-300-0"></span>**E.14.5 Changed Constraints in R21-11**

<span id="page-300-1"></span>**E.14.6 Deleted Constraints in R21-11**

**lease R22-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00102\]](#page-142-2)

<span id="page-300-3"></span>**E.15.1 Added Traceables in R22-11**

[\[TPS\\_TIMEX\\_00100\]](#page-157-3) Optionality of [accuracyInt](#page-274-5) [\[TPS\\_TIMEX\\_00101\]](#page-157-4) Semantics of [accuracyInt](#page-274-5)

interval [\[TPS\\_TIMEX\\_00103\]](#page-157-5) Optionality of [accuracyExt](#page-274-6) [\[TPS\\_TIMEX\\_00104\]](#page-157-6) Semantics of [accuracyExt](#page-274-6)

[\[TPS\\_TIMEX\\_00109\]](#page-158-1) Optionality of [accuracy](#page-274-8)

[\[TPS\\_TIMEX\\_00105\]](#page-157-7) Purpose of [TimingClockSyncAccuracy](#page-274-2)

[\[TPS\\_TIMEX\\_00112\]](#page-141-0) Representation of an LET interval release [\[TPS\\_TIMEX\\_00113\]](#page-141-1) Representation of an LET interval terminate

[\[TPS\\_TIMEX\\_00115\]](#page-152-2) Representation of an SL-LET interval release

[\[TPS\\_TIMEX\\_00106\]](#page-157-8) Purpose of [TimingClockSyncAccuracy](#page-274-2).[upper](#page-274-3) [\[TPS\\_TIMEX\\_00107\]](#page-157-9) Purpose of [TimingClockSyncAccuracy](#page-274-2).[lower](#page-274-4)

[\[TPS\\_TIMEX\\_00108\]](#page-157-10) Usage of the attribute [accuracy](#page-274-8) of [TimingClockSyncAccuracy](#page-274-2)

[\[TPS\\_TIMEX\\_00110\]](#page-46-4) Standardized [category](#page-254-0)s of [TimingDescriptionEventChain](#page-276-1) [\[TPS\\_TIMEX\\_00111\]](#page-46-5) Semantics of [TimingDescriptionEventChain](#page-276-1).[stimulus](#page-276-3)

[\[TPS\\_TIMEX\\_00114\]](#page-46-6) Semantics of [TimingDescriptionEventChain](#page-276-1).[response](#page-276-2)

5

301 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

4

Application of a [PeriodicEventTriggering](#page-94-2) constraint used to specify

Standardized [category](#page-254-0)s of [TimingDescriptionEvent](#page-275-0) in Classic

[\[TPS\\_TIMEX\\_00116\]](#page-153-0) Representation of an SL-LET interval terminate [\[TPS\\_TIMEX\\_00117\]](#page-143-2) Representation of the *recurrence* of an LET interval [\[TPS\\_TIMEX\\_00118\]](#page-157-1) Usage of [TimingClock](#page-274-1).[platformTimeBase](#page-274-7)

[\[TPS\\_TIMEX\\_00121\]](#page-142-3) Representation of the *duration* of an LET interval

the *recurrence* of an LET interval

Representation of an SL-LET interval in a [TimingDescriptionEventChain](#page-276-1)

[\[TPS\\_TIMEX\\_00126\]](#page-152-4) Representation of an SL-LET interval in a [TimingDescriptionEvent](#page-275-0)

**Table E.21: Added Traceables in R22-11**

**Table E.22: Changed Traceables in R22-11**

Restricted usage of [TimingDescriptionEventChain](#page-276-1)[.](#page-276-6)

[\[constr\\_6817\]](#page-153-3) Restricted usage of [TimingDescriptionEvent](#page-275-0).[clockReference](#page-275-4)

[\[constr\\_6818\]](#page-94-6) Existence of [EventTriggeringConstraint](#page-93-2).[event](#page-93-4) [\[constr\\_6819\]](#page-94-7) Existence of [PeriodicEventTriggering](#page-94-2).[jitter](#page-94-3)

[isPipeliningPermitted](#page-276-6) in [TimingDescriptionEventChain](#page-276-1)

5

302 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[TPS\\_TIMEX\\_00119\]](#page-157-11) Purpose of [TDLETZoneClock](#page-274-0) [\[TPS\\_TIMEX\\_00120\]](#page-80-1) Purpose of [TDEventSLLET](#page-273-1)

[\[TPS\\_TIMEX\\_00123\]](#page-157-2) Purpose of [TimingClock](#page-274-1)

<span id="page-301-0"></span>**E.15.2 Changed Traceables in R22-11**

<span id="page-301-1"></span>**E.15.3 Deleted Traceables in R22-11**

<span id="page-301-2"></span>**E.15.4 Added Constraints in R22-11**

**Number Heading**

[\[constr\\_6816\]](#page-153-2)

**Number Heading**

[\[TPS\\_TIMEX\\_00124\]](#page-80-2) Purpose of [TDEventSLLETPort](#page-80-0)

Platform

**Number Heading**

[\[TPS\\_TIMEX\\_00122\]](#page-143-3)

[\[TPS\\_TIMEX\\_00125\]](#page-152-3)

[\[TPS\\_TIMEX\\_00056\]](#page-54-7)

none

4

[\[constr\\_6820\]](#page-95-1) Existence of [PeriodicEventTriggering](#page-94-2).[minimumInterArrivalTime](#page-94-4)

[\[constr\\_6822\]](#page-99-7) Existence of [SporadicEventTriggering](#page-99-2).[maximumInterArrivalTime](#page-99-3) [\[constr\\_6823\]](#page-99-8) Existence of [SporadicEventTriggering](#page-99-2).[minimumInterArrivalTime](#page-99-4) [\[constr\\_6824\]](#page-102-2) Existence of [ConcretePatternEventTriggering](#page-101-2).[patternLength](#page-101-3)

[\[constr\\_6825\]](#page-105-5) Existence of [BurstPatternEventTriggering](#page-104-0).[maxNumberOfOccurrences](#page-104-3) [\[constr\\_6826\]](#page-105-6) Existence of [BurstPatternEventTriggering](#page-104-0).[minimumInterArrivalTime](#page-105-0)

[\[constr\\_6827\]](#page-105-7) Existence of [BurstPatternEventTriggering](#page-104-0).[patternLength](#page-105-1) [\[constr\\_6828\]](#page-109-5) Existence of [ArbitraryEventTriggering](#page-108-2).[minimumDistance](#page-109-1) [\[constr\\_6829\]](#page-109-6) Existence of [ArbitraryEventTriggering](#page-108-2).[maximumDistance](#page-108-3)

[\[constr\\_6833\]](#page-127-6) Existence of [ExecutionOrderConstraint](#page-127-0).[orderedElement](#page-127-1) [\[constr\\_6834\]](#page-129-5) Existence of [EOCExecutableEntityRefGroup](#page-128-0).[nestedElement](#page-128-3) [\[constr\\_6835\]](#page-138-5) Existence of [ExecutionTimeConstraint](#page-138-0).[executionTimeType](#page-138-2)

[\[constr\\_6837\]](#page-113-2) Existence of [LatencyTimingConstraint](#page-112-0).[latencyConstraintType](#page-112-1)

Existence of [SynchronizationTimingConstraint](#page-116-0)[.](#page-116-2)

[\[constr\\_6847\]](#page-117-5) Existence of [SynchronizationTimingConstraint](#page-116-0).[tolerance](#page-116-3)

[\[constr\\_6836\]](#page-138-6) Existence of [ExecutionTimeConstraint](#page-138-0).[executable](#page-138-3)

[\[constr\\_6838\]](#page-113-3) Existence of [LatencyTimingConstraint](#page-112-0).[maximum](#page-112-2) [\[constr\\_6839\]](#page-113-4) Existence of [LatencyTimingConstraint](#page-112-0).[minimum](#page-112-3) [\[constr\\_6840\]](#page-113-5) Existence of [LatencyTimingConstraint](#page-112-0).[nominal](#page-112-4) [\[constr\\_6841\]](#page-113-6) Existence of [LatencyTimingConstraint](#page-112-0).[scope](#page-112-5) [\[constr\\_6842\]](#page-124-7) Existence of [OffsetTimingConstraint](#page-124-0).[maximum](#page-124-3) [\[constr\\_6843\]](#page-124-8) Existence of [OffsetTimingConstraint](#page-124-0).[minimum](#page-124-4) [\[constr\\_6844\]](#page-124-9) Existence of [OffsetTimingConstraint](#page-124-0).[source](#page-124-5) [\[constr\\_6845\]](#page-124-10) Existence of [OffsetTimingConstraint](#page-124-0).[target](#page-124-6)

[synchronizationConstraintType](#page-116-2)

[\[constr\\_6851\]](#page-31-4) Existence of [BswCompositionTiming](#page-31-0).[implementation](#page-31-3)

Existence of [ModeInBswInstanceRef](#page-42-1)[.](#page-43-0)

Existence of [ModeInSwcInstanceRef](#page-43-2)[.](#page-43-3)

[\[constr\\_6856\]](#page-44-3) Existence of [ModeInSwcInstanceRef](#page-43-2).[contextPort](#page-43-4)

[contextModeDeclarationGroupPrototype](#page-43-0) [\[constr\\_6854\]](#page-43-8) Existence of [ModeInBswInstanceRef](#page-42-1).[targetModeDeclaration](#page-43-1)

[contextModeDeclarationGroupPrototype](#page-43-3)

5

303 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[constr\\_6848\]](#page-26-4) Existence of [VfbTiming](#page-26-0).[component](#page-26-3) [\[constr\\_6849\]](#page-29-4) Existence of [SystemTiming](#page-29-2).[system](#page-29-3)

[\[constr\\_6850\]](#page-30-4) Existence of [BswModuleTiming](#page-30-2).[behavior](#page-30-3)

[\[constr\\_6852\]](#page-33-1) Existence of [EcuTiming](#page-32-1).[ecuConfiguration](#page-32-2)

[\[constr\\_6821\]](#page-95-2) Existence of [PeriodicEventTriggering](#page-94-2).[period](#page-94-5)

[\[constr\\_6830\]](#page-109-7) Existence of [ConfidenceInterval](#page-109-0).[lowerBound](#page-109-2) [\[constr\\_6831\]](#page-109-8) Existence of [ConfidenceInterval](#page-109-0).[propability](#page-109-3) [\[constr\\_6832\]](#page-109-9) Existence of [ConfidenceInterval](#page-109-0).[upperBound](#page-109-4)

**Number Heading**

[\[constr\\_6846\]](#page-116-5)

[\[constr\\_6853\]](#page-43-7)

[\[constr\\_6855\]](#page-44-2)

4

[\[constr\\_6857\]](#page-44-4) Existence of [ModeInSwcInstanceRef](#page-43-2).[targetModeDeclaration](#page-43-5)

[\[constr\\_6859\]](#page-75-6) Existence of [TDEventBswInternalBehavior](#page-75-1).[bswModuleEntity](#page-75-4)

Existence of [TDEventBswInternalBehavior](#page-75-1)[.](#page-75-3)

[tdEventBswInternalBehaviorType](#page-75-3)

[\[constr\\_6861\]](#page-76-5) Existence of [TDEventBswModule](#page-76-1).[bswModuleEntry](#page-76-3)

[\[constr\\_6864\]](#page-68-7) Existence of [TDEventISignal](#page-68-2).[tdEventType](#page-68-4) [\[constr\\_6865\]](#page-68-8) Existence of [TDEventISignal](#page-68-2).[iSignal](#page-68-5)

[\[constr\\_6867\]](#page-69-6) Existence of [TDEventIPdu](#page-69-1).[tdEventType](#page-69-3)

[\[constr\\_6869\]](#page-69-8) Existence of [TDEventIPdu](#page-69-1).[physicalChannel](#page-69-5) [\[constr\\_6870\]](#page-70-5) Existence of [TDEventFrame](#page-70-0).[tdEventType](#page-70-2)

[\[constr\\_6872\]](#page-70-7) Existence of [TDEventFrame](#page-70-0).[physicalChannel](#page-70-4) [\[constr\\_6873\]](#page-72-4) Existence of [TDEventFrameEthernet](#page-71-0).[tdEventType](#page-71-2)

[\[constr\\_6874\]](#page-72-5) Existence of [TDHeaderIdRange](#page-72-1).[maxHeaderId](#page-72-2) [\[constr\\_6875\]](#page-72-6) Existence of [TDHeaderIdRange](#page-72-1).[minHeaderId](#page-72-3)

[\[constr\\_6876\]](#page-73-6) Existence of [TDEventCycleStart](#page-73-2).[cycleRepetition](#page-73-4) [\[constr\\_6877\]](#page-73-7) Existence of [TDEventFrClusterCycleStart](#page-73-3).[frCluster](#page-73-5) [\[constr\\_6878\]](#page-74-4) Existence of [TDEventTTCanCycleStart](#page-74-2).[ttCanCluster](#page-74-3) [\[constr\\_6879\]](#page-84-5) Existence of [TDEventOccurrenceExpression](#page-84-0).[formula](#page-84-4)

[operationArgumentInstance](#page-86-1)

[referencedTDEventSwc](#page-66-4) [\[constr\\_6885\]](#page-56-5) Existence of [TDEventVfbPort](#page-56-1).[isExternal](#page-56-3)

[\[constr\\_6890\]](#page-59-6) Existence of [TDEventOperation](#page-59-1).[operation](#page-59-4)

[\[constr\\_6880\]](#page-85-3) Existence of [AutosarVariableInstance](#page-85-0).[variableInstance](#page-85-2)

Existence of [TDEventSwcInternalBehavior](#page-64-0)[.](#page-65-1)

[\[constr\\_6886\]](#page-57-4) Existence of [TDEventVfbReference](#page-56-2).[referencedTDEventVfb](#page-56-4)

[tdEventVariableDataPrototypeType](#page-57-2) [\[constr\\_6888\]](#page-58-2) Existence of [TDEventVariableDataPrototype](#page-57-1).[dataElement](#page-57-3) [\[constr\\_6889\]](#page-59-5) Existence of [TDEventOperation](#page-59-1).[tdEventOperationType](#page-59-3)

Existence of [TDEventVariableDataPrototype](#page-57-1)[.](#page-57-2)

[tdEventSwcInternalBehaviorType](#page-65-1) [\[constr\\_6883\]](#page-65-5) Existence of [TDEventSwcInternalBehavior](#page-64-0).[runnable](#page-64-1)

Existence of [AutosarOperationArgumentInstance](#page-86-0)[.](#page-86-1)

Existence of [TDEventSwcInternalBehaviorReference](#page-66-3)[.](#page-66-4)

[\[constr\\_6891\]](#page-61-2) Existence of [TDEventModeDeclaration](#page-60-0).[tdEventModeDeclarationType](#page-60-1) 5

304 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[constr\\_6868\]](#page-69-7) Existence of [TDEventIPdu](#page-69-1).[iPdu](#page-69-4)

[\[constr\\_6871\]](#page-70-6) Existence of [TDEventFrame](#page-70-0).[frame](#page-70-3)

[\[constr\\_6866\]](#page-68-9) Existence of [TDEventISignal](#page-68-2).[physicalChannel](#page-68-6)

[tdEventBswModeDeclarationType](#page-77-3)

[\[constr\\_6860\]](#page-76-4) Existence of [TDEventBswModule](#page-76-1).[tdEventBswModuleType](#page-76-2)

Existence of [TDEventBswModeDeclaration](#page-77-2)[.](#page-77-3)

[\[constr\\_6863\]](#page-77-6) Existence of [TDEventBswModeDeclaration](#page-77-2).[modeDeclaration](#page-77-4)

**Number Heading**

[\[constr\\_6858\]](#page-75-5)

[\[constr\\_6862\]](#page-77-5)

[\[constr\\_6881\]](#page-86-2)

[\[constr\\_6882\]](#page-65-4)

[\[constr\\_6884\]](#page-66-6)

[\[constr\\_6887\]](#page-57-5)

4

**Table E.23: Added Constraints in R22-11**

**Table E.24: Changed Constraints in R22-11**

305 of 305 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[constr\\_6892\]](#page-61-3) Existence of [TDEventModeDeclaration](#page-60-0).[modeDeclaration](#page-60-2)

[\[constr\\_6893\]](#page-62-3) Existence of [TDEventTrigger](#page-62-0).[tdEventTriggerType](#page-62-1)

[\[constr\\_6895\]](#page-45-2) Existence of [TimingDescriptionEventChain](#page-276-1).[response](#page-276-2) [\[constr\\_6896\]](#page-45-3) Existence of [TimingDescriptionEventChain](#page-276-1).[stimulus](#page-276-3) [\[constr\\_6897\]](#page-45-4) Existence of [TimingDescriptionEventChain](#page-276-1).[segment](#page-276-4) [\[constr\\_6898\]](#page-102-3) Existence of [ConcretePatternEventTriggering](#page-101-2).[offset](#page-101-4)

[\[constr\\_6894\]](#page-62-4) Existence of [TDEventTrigger](#page-62-0).[trigger](#page-62-2)

[\[constr\\_6899\]](#page-44-5) Existence of [ModeInSwcInstanceRef](#page-43-2).[base](#page-43-6)

[\[constr\\_4559\]](#page-54-8) Restriction of [TimingDescriptionEvent](#page-275-0).[category](#page-254-0)

[\[constr\\_4560\]](#page-47-6) Restriction of [TimingDescriptionEventChain](#page-276-1).[category](#page-254-0)

<span id="page-304-0"></span>**E.15.5 Changed Constraints in R22-11**

<span id="page-304-1"></span>**E.15.6 Deleted Constraints in R22-11**

**Number Heading**

**Number Heading**

none