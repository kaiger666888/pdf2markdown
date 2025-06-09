• Removed some obsolete elements • Corrected description of the attribute [ExecutionOrderConstraint](#page-160-0)[.](#page-161-0)

[orderedElement](#page-161-0)

incorrect captions

• Corrected spelling errors and

• Added support for AUTOSAR

Classic Platform Flexibility

Software Clusters and AUTOSAR

**Document Title** Specification of Timing

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 411

Extensions

**Document Change History**

1 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

• Replaced the verb "must" by the verb

terminology, and removed empty

[TDEventFrameEthernet](#page-98-0) to be consistent with changes applied to

Expression Language for Timing Events" to improve understanding of

the purpose of complex timing description event, as well as the

• Changed Document Status from

• Added element [Synchroniza](#page-156-0)[tionPointConstraint](#page-156-0)

[BswCompositionTiming](#page-30-0)

• Removed constraint [constr\_4535]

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

[timingResource](#page-21-0).

timing functions.

Final to published

from specification. • Added element

mode dependency

changes

2 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

Triggering Constraint.

editorial changes; For details please

• Applied editorial changes to section

• Clarified the semantics of jitter and removed ambuiguities in the description of the Periodic Event

• Added AUTOSAR constraints in order to ensure specification of cpnsistent Execution Order

• Added capability to specify logical successor relationships between runnable entities and groups of

functions from "ARTE" to "TIMEX" in

order to be consistend with the AUTOSAR standard definitions. • Clarified the use of event types in the various timing views defined in the

• Changed the prefix of timing

and BSW Events

specify time sets

Constraint"

Constraints.

runnable entities.

specification.

3 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Applied editorial changes in order to

comprehensibility of the contents of

[TDEventTrigger](#page-90-0) and extended [TDEventSwcInternalBehav](#page-93-0)[iorTypeEnum](#page-93-0) to indicate variable

• Extended the capability of [Synchro](#page-150-0)[nizationTimingConstraint](#page-150-0) to reference timing description events

[ExecutionOrderConstraint](#page-160-0) to specify hierarchical and repetitive

timing description events in existing timing models and to support reuse

access of runnable entities

• Revised and extended the

execution order constraints • Added the capability to specify blueprints of [VfbTiming](#page-26-0)s • Added capabilities to reference

of timing models, as well as AUTOSAR methodology

[AgeConstraint](#page-149-0) and

language for

and [SwcTiming](#page-27-0)

• Improved

• Added new timing constraint types

[ExecutionTimeConstraint](#page-172-0) • Added occurrence expression

[TimingDescriptionEvent](#page-81-0)s

[TDEventModeDeclaration](#page-88-0),

• Dropped InstanceRefs and

[OffsetTimingConstraint](#page-158-0) • Parameterize the observable event 'FlexRayClusterCycleStart' by defining the cycle repetition

[sitionInstanceRef](#page-235-0) • Restricted the semantics of

[BurstPatternEventTriggering](#page-140-0)

replaced with [ComponentInCompo-](#page-235-0)

[ExecutionOrderConstraint](#page-160-0) and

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

4 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Initial Release

5 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

2009-12-18 4.0.1

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-12-0) 13

[2 Timing Extensions Overview](#page-18-0) 19

[3 Timing Views](#page-22-0) 23

[4 Timing Extensions Fundamentals](#page-32-0) 33

[5 Timing Description Events](#page-80-0) 81

7 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[5.1 Timing Events Related to the VFB](#page-83-0) . . . . . . . . . . . . . . . . . . . . . 84

[4.1 Formal Specification of Timing Behavior](#page-32-1) . . . . . . . . . . . . . . . . . 33 [4.2 Timing Extensions and Blueprints](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [4.3 Traceability of Constraints](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [4.4 Specifying Time Sets](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [4.4.1 Example](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [4.5 Conditional Timing](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [4.6 Logical Execution Time](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [4.6.1 Specifying LET Interval](#page-50-0) . . . . . . . . . . . . . . . . . . . . . 51 [4.6.2 Relation between LET Intervals](#page-53-0) . . . . . . . . . . . . . . . . 54 [4.6.3 Specifying Executable Entities Cluster](#page-62-0) . . . . . . . . . . . . . 63 [4.6.4 Mapping Executable Entities Cluster to LET Interval](#page-63-0) . . . . . 64 [4.6.5 Ignoring Execution Order](#page-66-0) . . . . . . . . . . . . . . . . . . . . 67 [4.6.6 Categories specified for LET](#page-66-1) . . . . . . . . . . . . . . . . . . 67 [4.7 Software Cluster](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [4.7.1 Specifying a Dispatcher](#page-69-0) . . . . . . . . . . . . . . . . . . . . . 70 [4.7.2 Specifying Timing Parameters of a Dispatcher](#page-71-0) . . . . . . . . 72 [4.7.3 Mapping Executable Entities to a Dispatcher](#page-73-0) . . . . . . . . . 74 [4.7.4 Mappings between Software Clusters](#page-75-0) . . . . . . . . . . . . . 76 [4.7.5 Example](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79

[3.1 Timing in Different Phases of the AUTOSAR Methodology](#page-22-1) . . . . . . . 23 [3.2 VfbTiming](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.3 SwcTiming](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.4 SystemTiming](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.5 BswModuleTiming and BswCompositionTiming](#page-29-0) . . . . . . . . . . . . . 30 [3.5.1 BswModuleTiming](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30 [3.5.2 BswCompositionTiming](#page-30-1) . . . . . . . . . . . . . . . . . . . . . 31 [3.6 EcuTiming](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[1.1 Overview](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.2 Abbreviations](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.3 Glossary of terms](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.4 Template implications](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [1.5 Scope](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [1.6 Document conventions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [1.7 Requirements Traceability](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17

**Table of Contents**

[5.2 Timing Events Related to SwcInternalBehavior](#page-91-0) . . . . . . . . . . . . . 92 [5.3 Timing Events Related to Bus Communication](#page-94-0) . . . . . . . . . . . . . . 95 [5.4 Timing Events Related to the BSW](#page-101-0) . . . . . . . . . . . . . . . . . . . . 102 [5.5 Complex Timing Event](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [5.6 Occurrence Expression Language for Timing Events](#page-106-0) . . . . . . . . . . 107 [5.6.1 Specifying an Occurrence Expression](#page-106-1) . . . . . . . . . . . . . 107 [5.6.2 Occurrence Expression Language Syntax](#page-115-0) . . . . . . . . . . . 116 [5.6.3 Interpreting an Occurrence Expression](#page-116-0) . . . . . . . . . . . . 117 [5.6.3.1 Interpreting a Content Filter](#page-116-1) . . . . . . . . . . . . . . 117 [5.6.3.2 Interpreting a Complex Event](#page-117-0) . . . . . . . . . . . . . 118

[6 Timing Description Event Chains](#page-119-0) 120

[7 Timing Constraints](#page-128-0) 129

[8 Application Notes](#page-172-1) 173

8 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[8.1 Component integration](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 174 [8.1.1 VFB view](#page-177-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [8.1.2 ECU view](#page-179-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 180

[7.1 EventTriggeringConstraint](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . 130 [7.1.1 PeriodicEventTriggering](#page-130-0) . . . . . . . . . . . . . . . . . . . . . 131 [7.1.1.1 Examples](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . 133 [7.1.2 SporadicEventTriggering](#page-135-0) . . . . . . . . . . . . . . . . . . . . 136 [7.1.3 ConcretePatternEventTriggering](#page-136-0) . . . . . . . . . . . . . . . . 137 [7.1.4 BurstPatternEventTriggering](#page-139-0) . . . . . . . . . . . . . . . . . . 140 [7.1.5 ArbitraryEventTriggering](#page-143-0) . . . . . . . . . . . . . . . . . . . . . 144 [7.2 LatencyTimingConstraint](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [7.3 AgeConstraint](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 149 [7.4 SynchronizationTimingConstraint](#page-150-1) . . . . . . . . . . . . . . . . . . . . . 151 [7.4.1 SynchronizationTimingConstraint on Event Chains](#page-152-0) . . . . . . 153 [7.4.2 SynchronizationTimingConstraint on Events](#page-154-0) . . . . . . . . . 155 [7.5 SynchronizationPointConstraint](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . 157 [7.6 OffsetTimingConstraint](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [7.7 ExecutionOrderConstraint](#page-158-1) . . . . . . . . . . . . . . . . . . . . . . . . . 159 [7.7.1 Ordinary Execution Order Constraint](#page-165-0) . . . . . . . . . . . . . . 166 [7.7.2 Hierarchical Execution Order Constraint](#page-166-0) . . . . . . . . . . . . 167 [7.7.3 Repetitive Execution Order Constraint](#page-168-0) . . . . . . . . . . . . . 169 [7.8 ExecutionTimeConstraint](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 172

[6.1 Approach](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [6.1.1 Decomposition](#page-122-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [6.1.2 Composition](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [6.2 Patterns](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [6.2.1 Sequence](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [6.2.2 Fork](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [6.2.3 Join](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [6.2.4 Alternative](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [6.2.5 Cycle](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128

[8.2 Engine control](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 183 [8.2.1 Overview](#page-182-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 183 [8.2.2 Timing Requirements](#page-183-0) . . . . . . . . . . . . . . . . . . . . . . 184 [8.2.3 Formal description of timing constraints in VFB View](#page-184-0) . . . . . 185 [8.2.3.1 Requirement 1](#page-184-1) . . . . . . . . . . . . . . . . . . . . . 185 [8.2.3.2 Requirement 2](#page-190-0) . . . . . . . . . . . . . . . . . . . . . 191 [8.2.3.3 Requirement 3](#page-192-0) . . . . . . . . . . . . . . . . . . . . . 193 [8.2.4 Formal description of timing constraints in ECU View](#page-197-0) . . . . 198 [8.2.4.1 Requirement 4](#page-197-1) . . . . . . . . . . . . . . . . . . . . . 198 [8.2.5 Formal description of timing constraints in SW-C View](#page-200-0) . . . . 201 [8.2.5.1 Requirement 5](#page-200-1) . . . . . . . . . . . . . . . . . . . . . 201

[8.3 Describing and Constraining Sensor and Actuator Timing](#page-202-0) . . . . . . . 203 [8.3.1 External Event of a Sensor accessed via S/R](#page-203-0) . . . . . . . . . 204 [8.3.2 External Event of an Actuator accessed via S/R](#page-203-1) . . . . . . . 204 [8.3.3 External Event of a Sensor accessed via C/S](#page-203-2) . . . . . . . . . 204 [8.3.4 External Event of an Actuator accessed via C/S](#page-204-0) . . . . . . . 205 [8.3.5 Considering hardware I/O latency of EventChains at VFB-level](#page-204-1) 205 [8.3.5.1 Input latency](#page-204-2) . . . . . . . . . . . . . . . . . . . . . . 205 [8.3.5.2 Output latency](#page-204-3) . . . . . . . . . . . . . . . . . . . . . 205 [8.3.6 Constraining Input or Output Latency](#page-205-0) . . . . . . . . . . . . . 206

[A Constraint History](#page-205-1) 206

[to AUTOSAR Release 4.0.1](#page-205-2) . . . . . . . . . . . . . . . . . . . . . . . . 206 [A.1.1 Added Traceables in R4.0.1](#page-205-3) . . . . . . . . . . . . . . . . . . . 206 [A.1.2 Changed Traceables in R4.0.1](#page-205-4) . . . . . . . . . . . . . . . . . 206 [A.1.3 Deleted Traceables in R4.0.1](#page-205-5) . . . . . . . . . . . . . . . . . . 206 [A.1.4 Added Constraints in R4.0.1](#page-205-6) . . . . . . . . . . . . . . . . . . 206 [A.1.5 Changed Constraints in R4.0.1](#page-205-7) . . . . . . . . . . . . . . . . . 206 [A.1.6 Deleted Constraints in R4.0.1](#page-206-0) . . . . . . . . . . . . . . . . . . 207

[to AUTOSAR Release 4.0.2](#page-206-1) . . . . . . . . . . . . . . . . . . . . . . . . 207 [A.2.1 Added Traceables in R4.0.2](#page-206-2) . . . . . . . . . . . . . . . . . . . 207 [A.2.2 Changed Traceables in R4.0.2](#page-206-3) . . . . . . . . . . . . . . . . . 207 [A.2.3 Deleted Traceables in R4.0.2](#page-206-4) . . . . . . . . . . . . . . . . . . 207 [A.2.4 Added Constraints in R4.0.2](#page-206-5) . . . . . . . . . . . . . . . . . . 207 [A.2.5 Changed Constraints in R4.0.2](#page-206-6) . . . . . . . . . . . . . . . . . 207 [A.2.6 Deleted Constraints in R4.0.2](#page-206-7) . . . . . . . . . . . . . . . . . . 207

[to AUTOSAR Release 4.0.3](#page-206-8) . . . . . . . . . . . . . . . . . . . . . . . . 207 [A.3.1 Added Traceables in R4.0.3](#page-206-9) . . . . . . . . . . . . . . . . . . . 207 [A.3.2 Changed Traceables in R4.0.3](#page-207-0) . . . . . . . . . . . . . . . . . 208 [A.3.3 Deleted Traceables in R4.0.3](#page-208-0) . . . . . . . . . . . . . . . . . . 209 [A.3.4 Added Constraints in R4.0.3](#page-208-1) . . . . . . . . . . . . . . . . . . 209 [A.3.5 Changed Constraints in R4.0.3](#page-208-2) . . . . . . . . . . . . . . . . . 209 [A.3.6 Deleted Constraints in R 4.0.3](#page-208-3) . . . . . . . . . . . . . . . . . 209

[A.1 Constraint and Specification Item History of this document according](#page-205-2)

[A.2 Constraint and Specification Item History of this document according](#page-206-1)

[A.3 Constraint and Specification Item History of this document according](#page-206-8)

9 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[A.4 Constraint and Specification Item History of this document according](#page-208-4)

[A.5 Constraint and Specification Item History of this document according](#page-210-1)

[A.6 Constraint and Specification Item History of this document according](#page-211-2)

[A.7 Constraint and Specification Item History of this document according](#page-212-1)

[A.8 Constraint and Specification Item History of this document according](#page-213-2)

[A.9 Constraint and Specification Item History of this document according](#page-214-2)

10 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[to AUTOSAR Release 4.1.1](#page-208-4) . . . . . . . . . . . . . . . . . . . . . . . . 209 [A.4.1 Added Traceables in R4.1.1](#page-208-5) . . . . . . . . . . . . . . . . . . . 209 [A.4.2 Changed Traceables in R4.1.1](#page-209-0) . . . . . . . . . . . . . . . . . 210 [A.4.3 Deleted Traceables in R4.1.1](#page-209-1) . . . . . . . . . . . . . . . . . . 210 [A.4.4 Added Constraints in R4.1.1](#page-209-2) . . . . . . . . . . . . . . . . . . 210 [A.4.5 Changed Constraints in R4.1.1](#page-209-3) . . . . . . . . . . . . . . . . . 210 [A.4.6 Deleted Constraints in R4.1.1](#page-210-0) . . . . . . . . . . . . . . . . . . 211

[to AUTOSAR Release 4.1.2](#page-210-1) . . . . . . . . . . . . . . . . . . . . . . . . 211 [A.5.1 Added Traceables in R4.1.2](#page-210-2) . . . . . . . . . . . . . . . . . . . 211 [A.5.2 Changed Traceables in R4.1.2](#page-210-3) . . . . . . . . . . . . . . . . . 211 [A.5.3 Deleted Traceables in R4.1.2](#page-210-4) . . . . . . . . . . . . . . . . . . 211 [A.5.4 Added Constraints in R4.1.2](#page-210-5) . . . . . . . . . . . . . . . . . . 211 [A.5.5 Changed Constraints in R4.1.2](#page-211-0) . . . . . . . . . . . . . . . . . 212 [A.5.6 Deleted Constraints in R4.1.2](#page-211-1) . . . . . . . . . . . . . . . . . . 212

[to AUTOSAR Release 4.1.3](#page-211-2) . . . . . . . . . . . . . . . . . . . . . . . . 212 [A.6.1 Added Traceables in R4.1.3](#page-211-3) . . . . . . . . . . . . . . . . . . . 212 [A.6.2 Changed Traceables in R4.1.3](#page-211-4) . . . . . . . . . . . . . . . . . 212 [A.6.3 Deleted Traceables in R4.1.3](#page-211-5) . . . . . . . . . . . . . . . . . . 212 [A.6.4 Added Constraints in R4.1.3](#page-211-6) . . . . . . . . . . . . . . . . . . 212 [A.6.5 Changed Constraints in R4.1.3](#page-211-7) . . . . . . . . . . . . . . . . . 212 [A.6.6 Deleted Constraints in R4.1.3](#page-212-0) . . . . . . . . . . . . . . . . . . 213

[to AUTOSAR Release 4.2.1](#page-212-1) . . . . . . . . . . . . . . . . . . . . . . . . 213 [A.7.1 Added Traceables in R4.2.1](#page-212-2) . . . . . . . . . . . . . . . . . . . 213 [A.7.2 Changed Traceables in R4.2.1](#page-212-3) . . . . . . . . . . . . . . . . . 213 [A.7.3 Deleted Traceables in R4.2.1](#page-212-4) . . . . . . . . . . . . . . . . . . 213 [A.7.4 Added Constraints in R4.2.1](#page-212-5) . . . . . . . . . . . . . . . . . . 213 [A.7.5 Changed Constraints in R4.2.1](#page-213-0) . . . . . . . . . . . . . . . . . 214 [A.7.6 Deleted Constraints in R4.2.1](#page-213-1) . . . . . . . . . . . . . . . . . . 214

[to AUTOSAR Release 4.2.2](#page-213-2) . . . . . . . . . . . . . . . . . . . . . . . . 214 [A.8.1 Added Traceables in R4.2.2](#page-213-3) . . . . . . . . . . . . . . . . . . . 214 [A.8.2 Changed Traceables in R4.2.2](#page-213-4) . . . . . . . . . . . . . . . . . 214 [A.8.3 Deleted Traceables in R4.2.2](#page-213-5) . . . . . . . . . . . . . . . . . . 214 [A.8.4 Added Constraints in R4.2.2](#page-213-6) . . . . . . . . . . . . . . . . . . 214 [A.8.5 Changed Constraints in R4.2.2](#page-214-0) . . . . . . . . . . . . . . . . . 215 [A.8.6 Deleted Constraints in R4.2.2](#page-214-1) . . . . . . . . . . . . . . . . . . 215

[to AUTOSAR Release 4.3.0](#page-214-2) . . . . . . . . . . . . . . . . . . . . . . . . 215 [A.9.1 Added Traceables in R4.3.0](#page-214-3) . . . . . . . . . . . . . . . . . . . 215 [A.9.2 Changed Traceables in R4.3.0](#page-214-4) . . . . . . . . . . . . . . . . . 215 [A.9.3 Deleted Traceables in R4.3.0](#page-214-5) . . . . . . . . . . . . . . . . . . 215 [A.9.4 Traceables in R4.3.0](#page-214-6) . . . . . . . . . . . . . . . . . . . . . . . 215

[A.9.5 Added Constraints in R4.3.0](#page-214-7) . . . . . . . . . . . . . . . . . . 215 [A.9.6 Changed Constraints in R4.3.0](#page-215-0) . . . . . . . . . . . . . . . . . 216 [A.9.7 Deleted Constraints in R4.3.0](#page-215-1) . . . . . . . . . . . . . . . . . . 216

[to AUTOSAR Release 4.3.1](#page-215-2) . . . . . . . . . . . . . . . . . . . . . . . . 216 [A.10.1 Added Traceables in R4.3.1](#page-215-3) . . . . . . . . . . . . . . . . . . . 216 [A.10.2 Changed Traceables in R4.3.1](#page-215-4) . . . . . . . . . . . . . . . . . 216 [A.10.3 Deleted Traceables in R4.3.1](#page-215-5) . . . . . . . . . . . . . . . . . . 216 [A.10.4 Added Constraints in R4.3.1](#page-215-6) . . . . . . . . . . . . . . . . . . 216 [A.10.5 Changed Constraints in R4.3.1](#page-215-7) . . . . . . . . . . . . . . . . . 216 [A.10.6 Deleted Constraints in R4.3.1](#page-216-0) . . . . . . . . . . . . . . . . . . 217

[to AUTOSAR Release 4.4.0](#page-216-1) . . . . . . . . . . . . . . . . . . . . . . . . 217 [A.11.1 Added Traceables in R4.4.0](#page-216-2) . . . . . . . . . . . . . . . . . . . 217 [A.11.2 Changed Traceables in R4.4.0](#page-216-3) . . . . . . . . . . . . . . . . . 217 [A.11.3 Deleted Traceables in R4.4.0](#page-216-4) . . . . . . . . . . . . . . . . . . 217 [A.11.4 Added Constraints in R4.4.0](#page-216-5) . . . . . . . . . . . . . . . . . . 217 [A.11.5 Changed Constraints in R4.4.0](#page-217-0) . . . . . . . . . . . . . . . . . 218 [A.11.6 Deleted Constraints in R4.4.0](#page-217-1) . . . . . . . . . . . . . . . . . . 218

[to AUTOSAR Release 19-11](#page-217-2) . . . . . . . . . . . . . . . . . . . . . . . . 218 [A.12.1 Added Traceables in Release 19-11](#page-217-3) . . . . . . . . . . . . . . 218 [A.12.2 Changed Traceables in Release 19-11](#page-217-4) . . . . . . . . . . . . . 218 [A.12.3 Added Constraints in Release 19-11](#page-217-5) . . . . . . . . . . . . . . 218 [A.12.4 Changed Constraints in Release 19-11](#page-217-6) . . . . . . . . . . . . 218 [A.12.5 Deleted Constraints in Release 19-11](#page-217-7) . . . . . . . . . . . . . 218

[to AUTOSAR Release 20-11](#page-218-0) . . . . . . . . . . . . . . . . . . . . . . . . 219 [A.13.1 Added Traceables in Release 20-11](#page-218-1) . . . . . . . . . . . . . . 219 [A.13.2 Changed Traceables in Release 20-11](#page-218-2) . . . . . . . . . . . . . 219 [A.13.3 Deleted Traceables in Release 20-11](#page-218-3) . . . . . . . . . . . . . 219 [A.13.4 Added Constraints in Release 20-11](#page-218-4) . . . . . . . . . . . . . . 219 [A.13.5 Changed Constraints in Release 20-11](#page-218-5) . . . . . . . . . . . . 219 [A.13.6 Deleted Constraints in Release 20-11](#page-219-0) . . . . . . . . . . . . . 220

[to AUTOSAR Release 21-11](#page-219-1) . . . . . . . . . . . . . . . . . . . . . . . . 220 [A.14.1 Added Traceables in R21-11](#page-219-2) . . . . . . . . . . . . . . . . . . 220 [A.14.2 Changed Traceables in R21-11](#page-221-0) . . . . . . . . . . . . . . . . . 222 [A.14.3 Deleted Traceables in R21-11](#page-221-1) . . . . . . . . . . . . . . . . . 222 [A.14.4 Added Constraints in R21-11](#page-221-2) . . . . . . . . . . . . . . . . . . 222 [A.14.5 Changed Constraints in R21-11](#page-223-0) . . . . . . . . . . . . . . . . 224 [A.14.6 Deleted Constraints in R21-11](#page-223-1) . . . . . . . . . . . . . . . . . 224

[A.10 Constraint and Specification Item History of this document according](#page-215-2)

[A.11 Constraint and Specification Item History of this document according](#page-216-1)

[A.12 Constraint and Specification Item History of this document according](#page-217-2)

[A.13 Constraint and Specification Item History of this document according](#page-218-0)

[A.14 Constraint and Specification Item History of this document according](#page-219-1)

[B Mentioned Class Tables](#page-224-0) 225

[C Splitable Elements in the Scope of this Document](#page-260-0) 261

11 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[D Variation Points in the Scope of this Document](#page-261-0) 262

12 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**References**

<span id="page-12-3"></span>[1] Methodology for Classic Platform AUTOSAR\_TR\_Methodology

<span id="page-12-5"></span>[3] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-12-6"></span>[4] Standardization Template

<span id="page-12-7"></span>[5] Generic Structure Template

<span id="page-12-8"></span>[6] System Template

<span id="page-12-0"></span>**1 Introduction**

<span id="page-12-2"></span>**1.2 Abbreviations**

*Abbreviation Meaning* BSW Basic Software

ID Identifier

I/O Input/Output

CAN Controller Area Network CC Communication Controller COM Communication module ECU Electrical Control Unit

ISIGNAL Interaction Layer Signal

IPDU Interaction Layer Protocol Data Unit

LPDU Data Link Layer Protocol Data Unit

<span id="page-12-1"></span>**1.1 Overview**

<span id="page-12-4"></span>[2] Requirements on Timing Extensions AUTOSAR\_RS\_TimingExtensions

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

<span id="page-12-9"></span>[7] Basic Software Module Description Template

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

This AUTOSAR document contains the specification of the AUTOSAR Timing Extensions. Actually, it has been created as a supplement to the formal definition of the Timing Extensions by means of the AUTOSAR meta-model. In other words, this document in addition to the formal definition provides introductory description and rationale for the part of the AUTOSAR meta-model relevant for the creation of timing models.

13 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

AUTOSAR\_TPS\_SystemTemplate

PDU Protocol Data Unit RTE Runtime Environment SW-C Software Component TD Timing Description

<span id="page-13-0"></span>**1.3 Glossary of terms**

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

Timing description The timing description of a system, subsystem, software compo-

14 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

describe their causal relationship.

Response End point of an event chain.

Stimulus Start point of an event chain.

the maximum variation of its period with respect to a predefined

between the occurrence of the stimulus and the occurrence of

event occurrences. In the more general case, this attribute is an array of the maximum latency between two, three, four, ... event

event occurrences. In the more general case, this attribute is an array of the minimum latency between two, three, four, ... event

events. Synchronization of timing events means that they shall

of the system. This includes consideration of timing relevant system behavior like task preemptions, interrupt handling, resource

tives. On the one hand, it may define a restriction for the timing behavior of the system (e.g. minimum (maximum) latency bound for a certain event sequence). In this case, a timing constraint is a requirement which the system shall fulfill. On the other hand, a timing constraint may define a guarantee for the timing behavior of the system. In this case, the system developer guarantees that the system has a certain behavior with respect to timing (e.g. a timing event is guaranteed to occur periodically with a certain

nent or BSW consists of events and event chains. The former one describes events that can be observed and the latter one

occur simultaneously within a certain tolerance interval.

behavior – that can be observed at runtime – in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on the system, and the level of abstraction different types of events

tionally dependent timing events. Each event chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically decomposed into an arbitrary number of sub-chains, so called "event chain segments".

ior – represented by the timing event – can be observed. For example the timing event "RunnableEntityStarted" occurs, when the associated [RunnableEntity](#page-248-0) has entered the state "started"

tation activities of the system, whose timing behavior shall be examined. Timing paths can be expressed by event chains.

aspect within the system (e.g. the execution time bounds for a [RunnableEntity](#page-248-0) or the priority of a task). Thus, a property does not represent a constraint for the system, but a somehow gathered (e.g. measured, estimated or determined) or defined

fulfilled to ensure proper operation of the system. Timing require-

glossary entry for timing analysis) with the expected behavior defined by timing constraints (see glossary entry for timing con-

ments can be expressed by using timing constraints.

Timing event A timing event is the abstract representation of a specific system

Timing event chain A timing event chain describes the causal order for a set of func-

Timing event occurrence A timing event is said to "occur", when a specific system behav-

Timing information Superordinate concept for timing properties and timing con-

Timing path A timing path defines a sequence of communication or compu-

Timing property A timing property defines the state or value of a timing relevant

Timing validation Timing validation compares the result of timing analysis (see

15 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

attribute of the system. Timing requirement A timing requirement defines a restriction on timing that shall be

after its activation.

Timing guarantee see glossary entry for "Timing constraint".

straints.

straints).

are defined.

<span id="page-15-0"></span>**1.4 Template implications**

separate timing template.

<span id="page-15-1"></span>**1.5 Scope**

methodology as well.

All AUTOSAR templates use a common meta-model which is defined by using the Unified Modeling Language (UML). For the integration of timing information into the AUTOSAR meta-model we have to decide between two viable alternatives: on the one hand the extension of existing templates, and on the other hand the definition of a

Several discussions lead to the decision to explicitly NOT defining a separate timing template. The most valuable advantage of such an approach is addressed by the idea behind the current template composition. They are highly adapted to the AUTOSAR methodology (see [\[1\]](#page-12-3) for more details about the AUTOSAR methodology) and the several templates handle specific process steps in the methodology. Since it is not our scope to provide a proposal for a timing augmented development process, it is as well not in our scope to define an isolated, new process step (e.g. a timing process step). For this reason, our project result has an impact to some of the existing templates. Therefore, the augmentation of the existing templates instead of the creation of a new

timing template reduces dependencies in the meta-model among templates.

sis/validations of those systems once they have build up.

The primary purpose of the timing extensions is to support constructing embedded real-time systems that satisfy given timing requirements and to perform timing analy-

The AUTOSAR Timing Extensions provide a timing model as specification basis for a contract based development process, in which the development is carried out by different organizations in different locations and time frames. The constraints entered in the early phase of the project (when corresponding solutions are not developed yet) shall be seen as extra-functional requirements agreed between the development partners. In such way the timing specification supports a top-down design methodology. However, due to the fact that a pure top-down design is not feasible in most of the cases (e.g. because of legacy code), the timing specification allows the bottom-up design

The resulting overall specification (AUTOSAR Model *and* Timing Extensions) shall enable the analysis of a system's timing behavior and the validation of the analysis results against timing constraints. Thus, timing properties required for the analysis shall be contained in the timing augmented system model (such as the priority of a task, the activation behavior of an interrupt, the sender timing of a PDU and frame etc.). Such timing properties can be found all across AUTOSAR. For example the System Template provides means to configure and specify the timing behavior of the communication stack. Furthermore the execution time of executable entities can be specified. In addition, the overall specification shall provide means to describe timing constraints. A timing constraint defines a restriction for the timing behavior of the system (e.g. bounding the maximum latency from sensor sampling to actuator access). Timing constraints

16 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

are added to the system model using the AUTOSAR Timing Extensions. Constraints, together with the result of timing analysis, are considered during the validation of a

Note: The timing specification shall enable the analysis and validation of an AUTOSAR system's timing behavior. However, the specification of analysis and validation **results** (e.g. the maximum resource load of an ECU, etc.) is not addressed in this document.

Technical terms (Meta Class Names) are typeset in monospaced font, e.g.

The following table references the requirements specified in AUTOSAR RS Timing

<span id="page-16-2"></span>**[RS\_TIMEX\_00001]** Timing properties [\[TPS\\_TIMEX\\_00001\]](#page-80-1)

17 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Extensions [\[2\]](#page-12-4) and denotes how each of them are satisfied by the meta-model.

**Requirement Description Satisfied by**

system's timing behavior, when a nominal/actual value comparison is performed.

<span id="page-16-0"></span>**1.6 Document conventions**

<span id="page-16-1"></span>**1.7 Requirements Traceability**

[FrameTriggering](#page-240-0).

AUTOSAR CP R21-11

[\[TPS\\_TIMEX\\_00002\]](#page-119-1) [\[TPS\\_TIMEX\\_00003\]](#page-129-1) [\[TPS\\_TIMEX\\_00004\]](#page-145-1) [\[TPS\\_TIMEX\\_00005\]](#page-148-1) [\[TPS\\_TIMEX\\_00006\]](#page-150-2) [\[TPS\\_TIMEX\\_00007\]](#page-158-2) [\[TPS\\_TIMEX\\_00008\]](#page-171-1) [\[TPS\\_TIMEX\\_00010\]](#page-130-1) [\[TPS\\_TIMEX\\_00011\]](#page-135-1) [\[TPS\\_TIMEX\\_00012\]](#page-136-1) [\[TPS\\_TIMEX\\_00013\]](#page-139-1) [\[TPS\\_TIMEX\\_00014\]](#page-143-1) [\[TPS\\_TIMEX\\_00015\]](#page-157-1) [\[TPS\\_TIMEX\\_00016\]](#page-83-1) [\[TPS\\_TIMEX\\_00017\]](#page-85-0) [\[TPS\\_TIMEX\\_00018\]](#page-86-0) [\[TPS\\_TIMEX\\_00019\]](#page-88-1) [\[TPS\\_TIMEX\\_00020\]](#page-91-1) [\[TPS\\_TIMEX\\_00021\]](#page-94-1) [\[TPS\\_TIMEX\\_00022\]](#page-96-0) [\[TPS\\_TIMEX\\_00023\]](#page-96-1) [\[TPS\\_TIMEX\\_00024\]](#page-97-0) [\[TPS\\_TIMEX\\_00025\]](#page-100-0)

<span id="page-17-3"></span>**[RS\_TIMEX\_00002]** Timing constraints [\[TPS\\_TIMEX\\_00003\]](#page-129-1)

<span id="page-17-4"></span><span id="page-17-2"></span><span id="page-17-1"></span><span id="page-17-0"></span>**[RS\_TIMEX\_00003]** Optionality of timing constraints [\[TPS\\_TIMEX\\_00009\]](#page-33-1) **[RS\_TIMEX\_00004]** Event chains [\[TPS\\_TIMEX\\_00002\]](#page-119-1) **[RS\_TIMEX\_00005]** Structure of event chains [\[TPS\\_TIMEX\\_00002\]](#page-119-1) **[RS\_TIMEX\_00006]** Triggering behavior of event chains [\[TPS\\_TIMEX\\_00003\]](#page-129-1)

<span id="page-17-5"></span>**[RS\_TIMEX\_00007]** Synchronization of event chains [\[TPS\\_TIMEX\\_00006\]](#page-150-2)

18 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

AUTOSAR CP R21-11

[\[TPS\\_TIMEX\\_00026\]](#page-100-1) [\[TPS\\_TIMEX\\_00027\]](#page-105-1) [\[TPS\\_TIMEX\\_00028\]](#page-101-1) [\[TPS\\_TIMEX\\_00029\]](#page-102-0) [\[TPS\\_TIMEX\\_00030\]](#page-103-0) [\[TPS\\_TIMEX\\_00031\]](#page-104-0) [\[TPS\\_TIMEX\\_00032\]](#page-26-2) [\[TPS\\_TIMEX\\_00033\]](#page-26-3) [\[TPS\\_TIMEX\\_00034\]](#page-28-0) [\[TPS\\_TIMEX\\_00035\]](#page-29-2) [\[TPS\\_TIMEX\\_00036\]](#page-31-1) [\[TPS\\_TIMEX\\_00038\]](#page-163-0) [\[TPS\\_TIMEX\\_00039\]](#page-89-0) [\[TPS\\_TIMEX\\_00041\]](#page-163-1) [\[TPS\\_TIMEX\\_00042\]](#page-84-0) [\[TPS\\_TIMEX\\_00043\]](#page-84-1) [\[TPS\\_TIMEX\\_00044\]](#page-91-2) [\[TPS\\_TIMEX\\_00045\]](#page-93-1) [\[TPS\\_TIMEX\\_00046\]](#page-164-0) [\[TPS\\_TIMEX\\_00047\]](#page-163-2) [\[TPS\\_TIMEX\\_00048\]](#page-164-1) [\[TPS\\_TIMEX\\_00052\]](#page-98-1) [\[TPS\\_TIMEX\\_00053\]](#page-30-2)

[\[TPS\\_TIMEX\\_00004\]](#page-145-1) [\[TPS\\_TIMEX\\_00006\]](#page-150-2) [\[TPS\\_TIMEX\\_00007\]](#page-158-2) [\[TPS\\_TIMEX\\_00010\]](#page-130-1) [\[TPS\\_TIMEX\\_00011\]](#page-135-1) [\[TPS\\_TIMEX\\_00012\]](#page-136-1) [\[TPS\\_TIMEX\\_00013\]](#page-139-1) [\[TPS\\_TIMEX\\_00014\]](#page-143-1) [\[TPS\\_TIMEX\\_00015\]](#page-157-1) [\[TPS\\_TIMEX\\_00038\]](#page-163-0) [\[TPS\\_TIMEX\\_00041\]](#page-163-1) [\[TPS\\_TIMEX\\_00046\]](#page-164-0) [\[TPS\\_TIMEX\\_00047\]](#page-163-2) [\[TPS\\_TIMEX\\_00048\]](#page-164-1)

[\[TPS\\_TIMEX\\_00010\]](#page-130-1) [\[TPS\\_TIMEX\\_00011\]](#page-135-1) [\[TPS\\_TIMEX\\_00012\]](#page-136-1) [\[TPS\\_TIMEX\\_00013\]](#page-139-1) [\[TPS\\_TIMEX\\_00014\]](#page-143-1)

<span id="page-18-10"></span>**[RS\_TIMEX\_00008]** Multiple asynchronous time bases [\[TPS\\_TIMEX\\_00003\]](#page-129-1)

<span id="page-18-3"></span><span id="page-18-2"></span>**[RS\_TIMEX\_00010]** Validity of timing properties and constraints [\[TPS\\_TIMEX\\_00037\]](#page-35-3) **[RS\_TIMEX\_00011]** Mode dependency [\[TPS\\_TIMEX\\_00049\]](#page-44-0)

<span id="page-18-12"></span>**[RS\_TIMEX\_00012]** Sensor/actuator delay [\[TPS\\_TIMEX\\_00004\]](#page-145-1)

<span id="page-18-15"></span>**[RS\_TIMEX\_00014]** Sequence of execution of runnable entities [\[TPS\\_TIMEX\\_00007\]](#page-158-2)

<span id="page-18-11"></span>**[RS\_TIMEX\_00015]** Timing-requirements of SW-Components [\[TPS\\_TIMEX\\_00004\]](#page-145-1)

<span id="page-18-13"></span>**[RS\_TIMEX\_00017]** Synchronization constraint on events [\[TPS\\_TIMEX\\_00006\]](#page-150-2)

<span id="page-18-6"></span>**[RS\_TIMEX\_00019]** AUTOSAR Methodology support [\[TPS\\_TIMEX\\_00020\]](#page-91-1)

<span id="page-18-4"></span>**[RS\_TIMEX\_00022]** Support for Logical Execution Time [\[TPS\\_TIMEX\\_00055\]](#page-65-0)

<span id="page-18-14"></span><span id="page-18-5"></span>**[RS\_TIMEX\_00023]** Support for Specifying Synchronization [\[TPS\\_TIMEX\\_00054\]](#page-156-2) **[RS\_TIMEX\_00025]** Support for Software Cluster [\[TPS\\_TIMEX\\_00066\]](#page-75-1)

**Table 1.1: Requirements Tracing**

The AUTOSAR Timing Extensions provide some basic means to describe and specify timing information: Timing descriptions, expressed by *events* and *event chains*, and

19 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

software-component description

<span id="page-18-9"></span>**[RS\_TIMEX\_00009]** Loop-back signal flow in sender-receiver communication

<span id="page-18-16"></span>**[RS\_TIMEX\_00013]** Specification of timing resources for

<span id="page-18-1"></span>**[RS\_TIMEX\_00016]** Some elements of the Timing Extensions shall be blueprintable

<span id="page-18-7"></span>**[RS\_TIMEX\_00018]** Predefined events for port interfaces at VFB

level

<span id="page-18-0"></span>**2 Timing Extensions Overview**

<span id="page-18-8"></span>**[RS\_TIMEX\_00020]** Support for events indicating variable accesses

AUTOSAR CP R21-11

[\[TPS\\_TIMEX\\_00006\]](#page-150-2) [\[TPS\\_TIMEX\\_00010\]](#page-130-1) [\[TPS\\_TIMEX\\_00011\]](#page-135-1) [\[TPS\\_TIMEX\\_00012\]](#page-136-1) [\[TPS\\_TIMEX\\_00013\]](#page-139-1) [\[TPS\\_TIMEX\\_00014\]](#page-143-1) [\[TPS\\_TIMEX\\_00015\]](#page-157-1)

[\[TPS\\_TIMEX\\_00002\]](#page-119-1) [\[TPS\\_TIMEX\\_00005\]](#page-148-1)

[\[TPS\\_TIMEX\\_00050\]](#page-44-1) [\[TPS\\_TIMEX\\_00051\]](#page-45-0)

[\[TPS\\_TIMEX\\_00008\]](#page-171-1)

[\[TPS\\_TIMEX\\_00038\]](#page-163-0) [\[TPS\\_TIMEX\\_00041\]](#page-163-1) [\[TPS\\_TIMEX\\_00046\]](#page-164-0) [\[TPS\\_TIMEX\\_00047\]](#page-163-2) [\[TPS\\_TIMEX\\_00048\]](#page-164-1)

[\[TPS\\_TIMEX\\_00010\]](#page-130-1)

[\[TPS\\_TIMEX\\_00040\]](#page-33-2)

[\[TPS\\_TIMEX\\_00039\]](#page-89-0)

[\[TPS\\_TIMEX\\_00042\]](#page-84-0) [\[TPS\\_TIMEX\\_00043\]](#page-84-1) [\[TPS\\_TIMEX\\_00044\]](#page-91-2) [\[TPS\\_TIMEX\\_00045\]](#page-93-1)

[\[TPS\\_TIMEX\\_00020\]](#page-91-1) [\[TPS\\_TIMEX\\_00044\]](#page-91-2)

[\[TPS\\_TIMEX\\_00056\]](#page-82-0) [\[TPS\\_TIMEX\\_00057\]](#page-121-0)

[\[TPS\\_TIMEX\\_00067\]](#page-76-0) [\[TPS\\_TIMEX\\_00068\]](#page-77-0)

*timing constraints* that are imposed on these events and event chains. Both means, timing descriptions and timing constraints, are organized in *timing views* for specific purposes. By and large, the purpose of the Timing Extensions are two folded: The first purpose is to provide timing requirements that guide the construction of systems which eventually shall satisfy those timing requirements. And the second purpose is to provide sufficient timing information to analyze and validate the temporal behavior of a

**Events.** Events refer to locations in systems at which the *occurrences* of events are observed. The AUTOSAR Specification of Timing Extensions defines a set of predefined event types for such *observable locations*. Those event types are used in different *timing views* and each of these timing views correspond to one of the AUTOSAR views: *VFB Timing* and Virtual Functional Bus VFB View; *SW-C Timing* and Software Component View; *System Timing* and System View; *BSW Module Timing* and Basic Software

In particular, one uses these events to specify the reading and writing of data from and to specific ports of software components, calling of services and receiving their responses (VFB, SW-C, System and ECU Timing); sending and receiving data via networks and through communication stacks (System and ECU Timing); activating, starting and terminating executable entities (SW-C Timing and Basic SW Module Timing); and last but not least calling basic software services and receiving their responses

**Event Chains.** Event chains specify a causal relationship between events and their temporal occurrences. The notion of event chain enables one to specify the relationship between two events, for example when an event A occurs then the event B occurs, or in other words, the event B occurs if and only if the event A occurred before. In the context of an event chain the event A plays the role of the *stimulus* and the event B plays the role of the *response*. Event chains can be composed of existing event chains and decomposed into further event chains — in both cases the event chains play the

**Timing Constraints imposed on Events.** The notion of Event is used to describe that in a system specific events occur and also at which locations in this system the occurrences are observed. In addition, an Event Triggering Constraint imposes a constraint on the occurrences of an event, which means that the event triggering constraint specifies the way an event occurs in the temporal space. The AUTOSAR Specification of Timing Extensions provides means to specify periodic and sporadic event occurrences, as well as event occurrences that follow a specific pattern (burst, concrete,

**Timing Constraints imposed on Event Chains.** Like event triggering constraints impose timing constraints on events and their occurrences; the latency and synchronization timing constraints impose constraints on event chains. In the former case, a constraint is used to specify a reaction and age, for example if a stimulus event occurs then the corresponding response event shall occur not later than a given amount of time. And in the latter case, the constraint is used to specify that stimuli or response

20 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Module View; as well as *ECU Timing* and ECU View.

(ECU Timing and Basic SW Module Timing).

role of *event chain segments*.

and arbitrary pattern).

system.

MultilanguageReferrable Traceable

BswCompositionTiming

+implementation 1..\*

Implementation BswImplementation

events shall occur within a given time interval (tolerance) to be said to occur simulta-

**Additional Timing Constraints.** In addition to the timing constraints that are imposed on events and event chains, the AUTOSAR Timing Extensions provide timing constraints which are imposed on *Executable Entities*, namely the *Execution Order Con-*

The concepts sketched so far are represented by the metamodel shown in Figure [2.1.](#page-20-0)

+timingDescription

+timingRequirement

+timingGuarantee

AtpStructureElement System

<span id="page-20-0"></span>**Figure 2.1: Overview of the Timing Extensions including Timing Descriptions, Timing**

21 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TimingConstraint

MultilanguageReferrable Identifiable + category: CategoryString [0..1] + uuid: String [0..1]

EcuTiming

EcucValueCollection

+ecuConfiguration 1

BswModuleTiming

InternalBehavior BswInternalBehavior

+behavior 1

+behavior 1

And every part is described in the subsequent chapters and sections.

TimingExtension TimingDescription

«atpVariation,atpSplitable» 0..\*

«atpVariation,atpSplitable» 0..\*

«atpVariation,atpSplitable» 0..\*

 -

SwcTiming SystemTiming

InternalBehavior SwcInternalBehavior

neous and synchronous respectively.

*straint* and *Execution Time Constraint*.

--- 

-

PackageableElement ARElement

> AtpBlueprint AtpBlueprintable AtpType

**Constraints, and Timing Views.**

+component 1 +system 1

+behavior 0..1

AtpBlueprint AtpBlueprintable VfbTiming

SwComponentType

*Class TimingExtension* (abstract)

timing Description

timing Guarantee

timing Requirement

timingResource [TimingExtension](#page-46-1)

<span id="page-21-0"></span>[Resource](#page-46-1)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Attribute Type Mult. Kind Note*

<span id="page-21-2"></span>*Element*, *Referrable*

*Note* The abstract parent class of the different template specific timing extensions.

*Base [ARElement](#page-224-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Packageable*

*Subclasses* [BswCompositionTiming,](#page-30-0) [BswModuleTiming,](#page-29-3) [EcuTiming,](#page-32-2) [SwcTiming,](#page-27-0) [SystemTiming,](#page-28-1) [VfbTiming](#page-26-0)

timingCondition [TimingCondition](#page-46-0) \* aggr The timing condition specifies a specific condition.

used to specify the timing behavior, are restricted.

<span id="page-21-1"></span>Depending on the specific timing extension the timing descriptions and timing constraints, that can be

**Tags:**

<span id="page-21-3"></span>[TimingDescription](#page-22-2) \* aggr The timing descriptions that belong to a specific timing specification.

**Tags:**

<span id="page-21-4"></span>[TimingConstraint](#page-22-3) \* aggr The timing constraints that belong to a specific timing

**Tags:**

<span id="page-21-5"></span>[TimingConstraint](#page-22-3) \* aggr The timing constraints that belong to a specific timing

**Tags:**

view.

**Table 2.1: TimingExtension**

22 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

other words it specifies the condition the timing constraint

*Class TimingDescription* (abstract)

*Class TimingConstraint* (abstract)

[Constraint](#page-150-0)

<span id="page-22-0"></span>**3 Timing Views**

including the timing views.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[Traceable](#page-259-0)*

*Note* The abstract parent class of different timing constraints supported by the Timing extension.

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable Subclasses [TimingDescriptionEvent](#page-81-0)*, [TimingDescriptionEventChain](#page-120-0) *Attribute Type Mult. Kind Note* – – – – –

*Note* The abstract parent class of the model elements that are used to define the scope of a timing constraint.

<span id="page-22-3"></span><span id="page-22-2"></span>**Table 2.2: TimingDescription**

*Subclasses* [AgeConstraint,](#page-149-0) *[EventTriggeringConstraint](#page-129-2)*, [ExecutionOrderConstraint,](#page-160-0) [ExecutionTimeConstraint,](#page-172-0) [Latency](#page-147-0)

timingCondition [TimingCondition](#page-46-0) 0..1 ref A timing condition the timing constraint depends on. In

**Table 2.3: TimingConstraint**

The AUTOSAR Timing Extensions define five distinct timing views. Each of these views is associated with one of the AUTOSAR views, namely Virtual Functional Bus- , Software Component-, System-, Basic Software Module- and ECU view. Figure [2.1](#page-20-0) provides an overview of the AUTOSAR Timing Extensions and its basic elements

This chapter outlines the timing views that are used in the different phases of the

The AUTOSAR methodology (see [\[1\]](#page-12-3) for a general introduction) provides several welldefined process steps, and furthermore artifacts that are provided or needed by these steps. Figure [3.1](#page-24-1) provides a simplified view of the AUTOSAR methodology, focusing on the process phases which are of interest for the use of the timing extensions. These

23 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-22-1"></span>**3.1 Timing in Different Phases of the AUTOSAR Methodology**

AUTOSAR methodology in order to create appropriate timing models.

represented steps and artifacts are grouped by boundaries in five views:

A concrete timing constraint is used to bound the timing behavior of the model elements in its scope.

[TimingConstraint,](#page-147-0) [OffsetTimingConstraint,](#page-158-0) [SynchronizationPointConstraint,](#page-156-0) [SynchronizationTiming](#page-150-0)

holds.

**VfbTiming** This view deals with timing information related to the interaction of [SwCom-](#page-252-0)

**SwcTiming** This view deals with timing information related to the [SwcInternalBe-](#page-253-0)

**SystemTiming** This view deals with timing information related to a [System](#page-257-0), utilizing information about topology, software deployment, and signal mapping.

**BswModuleTiming and BswCompositionTiming** The first perspective deals with

**EcuTiming** This view deals with timing information related to the [EcucValueCol-](#page-238-0)

For each of these views a special focus of timing specification can be applied, depending on the availability of necessary information, the role a certain artifact is playing and

The following sections give a detailed overview of every timing view and their relevance for timing specification. For each view it is explained what kind of timing description and timing constraints can be applied and to which AUTOSAR specification documents

24 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

timing information related to the [BswInternalBehavior](#page-227-0) of a single [BswMod](#page-230-0)[uleDescription](#page-230-0). Whereas the latter perspective deals with timing information related to [BswInternalBehavior](#page-227-0) of more than one implementation of a

[lection](#page-238-0) covering the entire software on an ECU with application software and

[ponentType](#page-252-0)s at VFB level.

[BswModuleDescription](#page-230-0).

configured basic software.

these can be attached to.

[havior](#page-253-0) of [AtomicSwComponentType](#page-225-0)s.

the development phase, which is associated with the view.

<span id="page-24-1"></span>**Figure 3.1: Overview of the AUTOSAR methodology and timing specification**

AUTOSAR defines the *Virtual Functional Bus* [\[3\]](#page-12-5) as a composition of [SwComponent-](#page-252-1)[Prototype](#page-252-1)s at a logical level, regardless of their physical distribution. On this logical level a special view can be applied for timing specification. This section describes what kind of timing specification can be applied at VFB level for a system or sub-system. Typically, end-to-end timing constraints, including (physical) sensors and actuators, shall

Neglecting the physical distribution means that the [VfbTiming](#page-26-0) view does not deal with the question, in which system context the prototype of a [CompositionSwCom](#page-236-0)[ponentType](#page-236-0) shall be implemented. An additional restriction of the [VfbTiming](#page-26-0) view raises due to the black box treatment of software components. The [SwcInternal-](#page-253-0)[Behavior](#page-253-0) of [AtomicSwComponentType](#page-225-0)s is not considered. For these mentioned restrictions (irrelevance of the physical distribution, black box view), [TimingDescrip](#page-22-2)[tion](#page-22-2)s at VFB level should only refer to [SwComponentType](#page-252-0)s, [PortPrototype](#page-244-0)s and

25 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

be captured in this view, allowing an early formalization of those constraints.

their connections, but not the [InternalBehavior](#page-242-0).

<span id="page-24-0"></span>**3.2 VfbTiming**

**Figure 3.2: Example: Data flow in the scope of the VfbTiming view**

The [VfbTiming](#page-26-0) view is applicable for different system granularities. The smallest granularity is the investigation of a single [SwComponentType](#page-252-0) without any contextual embedding. Here, a timing description can only refer to relations between a compo-

<span id="page-25-0"></span>**Figure 3.3: Example: Latency requirement**

As an example, consider the timing constraint illustrated in Figure [3.3:](#page-25-0) "From the point in time, where the value *in* is received by the Software Component named *SW-C*, until the point in time, where the newly calculated value *out* is sent, there shall be a maximum latency of 2 ms". This would be attached to the timing description that refers

In case of a [CompositionSwComponentType](#page-236-0) that itself contains other [SwCom](#page-252-1)[ponentPrototype](#page-252-1)s, the timing interrelation between different components, e.g. from one component's [PPortPrototype](#page-244-1) to another component's [RPortPrototype](#page-245-0),

26 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

to an [AtomicSwComponentType](#page-225-0) *SW-C* (see Figure [3.1\)](#page-24-1).

could be of interest.

nent's [RPortPrototype](#page-245-0)s and the same component's [PPortPrototype](#page-244-1)s.

timing descriptions and constraints shall be defined within

<span id="page-26-2"></span>**[TPS\_TIMEX\_00032] Purpose of [VfbTiming](#page-26-0)** dThe element [VfbTiming](#page-26-0) aggregates all timing information, timing descriptions and timing constraints, that is related to the

*Base [ARElement](#page-224-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-241-0)*, *Multilanguage*

component [SwComponentType](#page-252-0) 1 ref This defines the scope of a VfbTiming. All corresponding

**Table 3.1: VfbTiming**

In contrast to the [VfbTiming](#page-26-0) view, a specification engineer might especially be interested in the [SwcInternalBehavior](#page-253-0) of [AtomicSwComponentType](#page-225-0)s that are represented as black boxes at VFB level. The [SwcInternalBehavior](#page-253-0) specifies a component's behavioral decomposition into runnable entities, which are executed at runtime. Thus, in [SwcTiming](#page-27-0) view, a timing description is attached to the [SwcInternalBe](#page-253-0)[havior](#page-253-0) of a [SwComponentType](#page-252-0) (see Figure [3.1\)](#page-24-1). It can refer to the activation, start,

**Figure 3.4: Example: Data flow in the scope of the SW-C Timing view**

<span id="page-26-3"></span>**[TPS\_TIMEX\_00033] Purpose of [SwcTiming](#page-27-0)** dThe element [SwcTiming](#page-27-0) aggregates all timing information, timing descriptions and timing constraints, that is related to the

27 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

and termination (see section [5.2\)](#page-91-0) of the execution of a [RunnableEntity](#page-248-0).

<span id="page-26-0"></span>TimingDescriptions aggregated by VfbTiming are restricted to event chains referring to events which are

this scope.

VFB View.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

derived from the class TDEventVfb.

*Attribute Type Mult. Kind Note*

Software Component View.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

*Note* A model element used to define timing descriptions and constraints at VFB level.

*Referrable*, *PackageableElement*, *Referrable*, *[TimingExtension](#page-21-1)*

**Tags:**atp.recommendedPackage=TimingExtensions

*Class* **VfbTiming**

<span id="page-26-1"></span>**3.3 SwcTiming**

timing descriptions and constraints shall be defined within

Note! The reason for the cardinality of 0..1 is to ensure

*Class* **SwcTiming**

<span id="page-27-1"></span>**3.4 SystemTiming**

the [System](#page-257-0) description (see Figure [3.1\)](#page-24-1).

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Element*, *Referrable*, *[TimingExtension](#page-21-1) Attribute Type Mult. Kind Note*

*Note* The SwcTiming is used to describe the timing of an atomic software component.

**Tags:**atp.recommendedPackage=TimingExtensions

derived from the classes TDEventVfb and TDEventSwcInternalBehavior.

*Base [ARElement](#page-224-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Packageable*

behavior [SwcInternalBehavior](#page-253-0) 0..1 ref This defines the scope of a SwcTiming. All corresponding

**Table 3.2: SwcTiming**

At system level a special prototype of a [CompositionSwComponentType](#page-236-0)—the [RootSwCompositionPrototype](#page-247-0)—is instantiated. This prototype, the chosen hardware topology and other artifacts are used as input to the task dealing with the deployment of software components onto ECUs in order to configure the system. The main configuration result is the mapping of software components to ECUs and in further steps the resulting communication matrix is created. This information is aggregated in

The [SystemTiming](#page-28-1) view is used to provide timing informations at system level. As an extension, it can be attached to a [System](#page-257-0). As the [System](#page-257-0) description aggregates all the information about [SwComponentType](#page-252-0)s and their corresponding [SwcInter](#page-253-0)[nalBehavior](#page-253-0), it is possible to use the same concepts that are available in the views [VfbTiming](#page-26-0) and [SwcTiming](#page-27-0) also in this timing view. The difference is the specific system context that defines the validity of timing informations at system level. Without knowledge of the mapping of software components to a target hardware respectively

28 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ECU, only a generic platform independent description can be provided.

<span id="page-27-0"></span>TimingDescriptions aggregated by SwcTiming are restricted to event chains referring to events which are

this scope.

backward compatibility.

<span id="page-28-2"></span>**Figure 3.5: Example: Data flow in the scope of System Timing view**

In addition, a timing description in system view refers to the concrete communication of software components that only was represented as abstract connectors in [VfbTiming](#page-26-0) view. Due to the software mapping, now communication is either local communication over the RTE (both software components on same ECU) or remote communication over the RTE, through the communication stack of the BSW and a communication bus. A system-specific timing description thus can refer to signals (RTE), I-PDUs (COM)

<span id="page-28-0"></span>**[TPS\_TIMEX\_00034] Purpose of [SystemTiming](#page-28-1)** dThe element [SystemTiming](#page-28-1) aggregates all timing information, timing descriptions and timing constraints, that is re-

*Note* A model element used to refine timing descriptions and constraints (from a VfbTiming) at System level,

class TDEventVfb, TDEventSwcInternalBehavior and TDEventCom.

*Base [ARElement](#page-224-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Packageable*

5

29 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:**atp.recommendedPackage=TimingExtensions

<span id="page-28-1"></span>utilizing information about topology, software deployment, and signal mapping described in the System

TimingDescriptions aggregated by SystemTiming are restricted to events which are derived from the

and frames (communication driver and bus).

lated to the System View.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Element*, *Referrable*, *[TimingExtension](#page-21-1) Attribute Type Mult. Kind Note*

*Class* **SystemTiming**

Template.

corresponding timing descriptions and constraints shall

be defined within this scope.

4

**Table 3.3: SystemTiming**

The Basic Software Timing consists of two perspectives, which are described in the

According to Figure [3.1,](#page-24-1) a [BswModuleDescription](#page-230-0) is generated for each BSW module as part of the ECU configuration phase. For every module its internals, the [BswIn](#page-227-0)[ternalBehavior](#page-227-0), shall be defined, i.e. structuring any [BswModuleEntity](#page-233-0). Similar to the timing view on the [SwcInternalBehavior](#page-253-0) of an [AtomicSwComponentType](#page-225-0) as described in section [3.3,](#page-26-1) the BSW module timing view focuses on the activation, start and end of the execution of any [BswModuleEntity](#page-233-0). The timing description for

**Figure 3.6: Example: Data flow in scope of BSW Module Timing view**

<span id="page-29-2"></span>**[TPS\_TIMEX\_00035] Purpose of [BswModuleTiming](#page-29-3)** dThe element [BswModule-](#page-29-3)[Timing](#page-29-3) aggregates all timing information, timing descriptions and timing constraints,

<span id="page-29-3"></span>5

30 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

that is related to the Basic Software Module View.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

system [System](#page-257-0) 1 ref This defines the scope of a SystemTiming. All

<span id="page-29-0"></span>**3.5 BswModuleTiming and BswCompositionTiming**

each module can be attached to the [BswModuleDescription](#page-230-0).

*Class* **SystemTiming**

following subsections.

<span id="page-29-1"></span>**3.5.1 BswModuleTiming**

*Class* **BswModuleTiming**

corresponding timing descriptions and constraints shall

corresponding timing descriptions and constraints shall

be defined within this scope.

be defined within this scope.

4

*Note* A model element used to define timing descriptions and constraints for the BswInternalBehavior of one BSW Module. Thereby, for each BswInternalBehavior a separate timing can be specified. A constraint defined at this level holds true for all Implementations of that BswInternalBehavior. TimingDescriptions aggregated by BswModuleTiming are restricted to event chains referring to events

*Base [ARElement](#page-224-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Packageable*

behavior [BswInternalBehavior](#page-227-0) 1 ref This defines the scope of a BswModuleTiming. All

**Table 3.4: BswModuleTiming**

In contrast to the element [BswModuleTiming](#page-29-3), which describes the timing information of a single [BswInternalBehavior](#page-227-0), the [BswCompositionTiming](#page-30-0) describes the timing information for more than one implementation of a basic software module a *composition* of basic software modules. Typically, this is the case when the timing information of a basic software stack, consisting of several basic software modules, shall be described or the timing information of a basic software module that is deployed onto

<span id="page-30-2"></span>**[TPS\_TIMEX\_00053] Purpose of [BswCompositionTiming](#page-30-0)** dThe element [BswCom](#page-30-0)[positionTiming](#page-30-0) describes the timing information related to [BswInternalBehav](#page-227-0)[ior](#page-227-0) of more than one implementation of a [BswModuleDescription](#page-230-0).c*[\(RS\\_TIMEX\\_-](#page-16-2)*

*Note* A model element used to define timing descriptions and constraints for a set of BswImplementations

*Base [ARElement](#page-224-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Packageable*

implementation BswImplementation 1..\* ref This defines the scope of a BswCompositionTiming. All

**Table 3.5: BswCompositionTiming**

31 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-30-0"></span>representing a BSW composition. A constraint defined at this level holds true for all referenced Bsw Implementations. Note, that multiple implementations of the same basic software module could be

TimingDescriptions aggregated by BswCompositionTiming are restricted to event chains referring to

events which are derived from the class TDEventBswInternalBehavior and TDEventBsw.

which are derived from the class TDEventBswInternalBehavior.

**Tags:**atp.recommendedPackage=TimingExtensions

*Element*, *Referrable*, *[TimingExtension](#page-21-1) Attribute Type Mult. Kind Note*

*Class* **BswModuleTiming**

<span id="page-30-1"></span>**3.5.2 BswCompositionTiming**

different cores shall be described.

*Class* **BswCompositionTiming**

involved.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

**Tags:**atp.recommendedPackage=TimingExtensions

*Element*, *Referrable*, *[TimingExtension](#page-21-1) Attribute Type Mult. Kind Note*

*[00001\)](#page-16-2)*

A result of the ECU configuration phase is the complete [EcucValueCollection](#page-238-0) representing the ECU's configuration description (see Figure [3.1\)](#page-24-1). During ECU configura-

• ... the ECU Extract of System Configuration, where the needed part of the overall

• ... references to information about all BSW modules present on the ECU. Such BSW modules are described by [BswModuleDescription](#page-230-0)s, providing for in-

stance information about the interfaces that the modules offer or require.

**Figure 3.7: An example of data flow, whose timing behavior is in scope of ECU view**

In this view, timing can reference all the ECU-relevant information: The deployed software component instances, the ECU related interactions including bus communication, Basic Software, etc. In other words, the [EcuTiming](#page-32-2) has the same expressivity as the System Timing view but only focusing on one specific ECU in the system's topology. In addition, the entire BSW can be considered during timing modeling, because the complete composition and internal structure of the BSW modules are known. The internals of BSW modules and the inter-relations between BS modules are of interest in

<span id="page-31-1"></span>**[TPS\_TIMEX\_00036] Purpose of [EcuTiming](#page-32-2)** dThe element [EcuTiming](#page-32-2) aggregates all timing information, timing descriptions and timing constraints, that is related to the

32 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

this timing view. The information is attached to the [EcucValueCollection](#page-238-0).

ECU View.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

<span id="page-31-0"></span>**3.6 EcuTiming**

tion, this artifact is filled amongst others with ...

system description for the respective ECU is extracted.

corresponding timing descriptions and constraints shall

be defined within this scope.

*Class* **EcuTiming**

ecu Configuration

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Element*, *Referrable*, *[TimingExtension](#page-21-1) Attribute Type Mult. Kind Note*

<span id="page-32-0"></span>**4 Timing Extensions Fundamentals**

<span id="page-32-1"></span>**4.1 Formal Specification of Timing Behavior**

timing events are defined and linked to the different views.

**Tags:**atp.recommendedPackage=TimingExtensions

<span id="page-32-2"></span>configuration.

following sections, are based upon.

at a certain point in time.

DescriptionEvent.

*Note* A model element used to define timing descriptions and constraints within the scope of one ECU

*Base [ARElement](#page-224-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Packageable*

[EcucValueCollection](#page-238-0) 1 ref This defines the scope of an EcuTiming. All

**Table 3.6: EcuTiming**

This section explains the fundamentals that the timing extensions, described in the

Compared to the specification of a system's functional behavior, the specification of its timing behavior requires additional information to be captured. Not only the eventual occurrence of events but also their exact timing or the concurrency of various events become important. Therefore, in the specification of timing extensions for AUTOSAR, the *event* is the basic entity. This event is used to refer to an observable behavior within a system (e.g. the activation of a [RunnableEntity](#page-248-0), the transmission of a frame etc.)

Having to deal with different abstraction levels and views (see chapter [3\)](#page-22-0), and in order to avoid semantic confusion with existing concepts, a new abstract type [TimingDe](#page-81-0)[scriptionEvent](#page-81-0) (see section [5\)](#page-80-0) is introduced as a formal basis for the timing extensions. Depending on the model entity and the associated observable behavior, specific

For the analysis of a system's timing behavior usually not only single events but also the correlation of different events is of fundamental importance. To relate timing events to each other, a further concept called [TimingDescriptionEventChain](#page-120-0) (see section [6\)](#page-119-0) is introduced. Hereby, it is important to note that for the events referred to within an event chain a functional dependency is implicitly assumed. This means that an event of a chain somehow causes subsequent chain events. An example for an endto-end event chain with bus communication is depicted in Figure [3.5](#page-28-2) in chapter [3.](#page-22-0) This

33 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TimingDescriptions aggregated by EcuTiming are allowed to use all events derived from the class Timing

event chain describes the path from software component instance "SWC1" to software

Based on events and event chains, it is possible to express various specific timing constraints derived from the abstract type [TimingConstraint](#page-22-3). These timing constraints specify the expected timing behavior. As timing constraints shall be valid independently from implementation details, they are also expressed on a abstract level by referencing the above introduced formal basis of [TimingDescriptionEvent](#page-81-0)s and [TimingDe-](#page-120-0)

Thus, by means of events, event chains and timing constraints defined on top of these, a separate central timing specification can be provided, decoupling the expected timing behavior from the actually implemented behavior. This approach supports timing

<span id="page-33-1"></span>**[TPS\_TIMEX\_00009] Optional use of timing extensions** dThe elements [TimingEx](#page-21-1)[tension](#page-21-1), [TimingDescription](#page-22-2), and [TimingConstraint](#page-22-3) of the timing extensions are derived from the element [ARElement](#page-224-1). This enables one to deliver timing extensions in a separate document. In addition, there are no external references from any

<span id="page-33-2"></span>**[TPS\_TIMEX\_00040] Blueprinting [VfbTiming](#page-26-0)** d[VfbTiming](#page-26-0) can be blueprinted.c

The primary purpose of blueprinting [VfbTiming](#page-26-0) is to annotate Application Interfaces and attach timing constraints, like age- and periodic event triggering constraints, to events of type [TDEventVfb](#page-84-2) which reference port prototype blueprints. The concept of

34 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

contracts for AUTOSAR systems in a top-down as well as bottom-up approach.

template that point to timing extensions elements.c*[\(RS\\_TIMEX\\_00003\)](#page-17-0)*

<span id="page-33-0"></span>**4.2 Timing Extensions and Blueprints**

Blueprints and its details are described in [\[4\]](#page-12-6).

component instance "SWC3".

[scriptionEventChain](#page-120-0)s.

*[\(RS\\_TIMEX\\_00016\)](#page-18-1)*

TimingDescription

TimingConstraint +timingGuarantee

ARElement AtpBlueprint AtpStructureElement PortPrototypeBlueprint

ComponentInCompositionInstanceRef

AtpInstanceRef

AtpBlueprintable AtpPrototype

PortPrototype

Identifiable Traceable

AtpBlueprint AtpBlueprintable VfbTiming

TimingExtension Identifiable

«atpVariation,atpSplitable» 0..\*

+timingDescription

+timingRequirement

0..\* «atpVariation,atpSplitable»

**Figure 4.1: VFB Timing Blueprint**

+component 0..1

0..1

+port 0..1

**Figure 4.2: [TDEventVfb](#page-84-2) Blueprint**

<span id="page-34-0"></span>**[constr\_4508] [TDEventVfb](#page-84-2) shall reference [PortPrototypeBlueprint](#page-245-1) only in Blueprints** dAn event type [TDEventVfb](#page-84-2) only shall reference [PortPrototype-](#page-245-1)

<span id="page-34-1"></span>**[constr\_4509] Only [VfbTiming](#page-26-0) shall be a Blueprint** dOnly the [VfbTiming](#page-26-0) is

35 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+portPrototypeBlueprint

«atpVariation,atpSplitable» 0..\*

PackageableElement ARElement

> AtpBlueprint AtpBlueprintable AtpType

TimingDescription TimingDescriptionEvent

SwComponentType

TDEventVfb

TDEventVfbPort + isExternal: Boolean

[Blueprint](#page-245-1) in blueprints.c*()*

blueprintable.c*()*

+component 1

<span id="page-35-0"></span>**4.3 Traceability of Constraints**

traceable.c*[\(RS\\_TIMEX\\_00010\)](#page-18-2)*

<span id="page-35-1"></span>**4.4 Specifying Time Sets**

<span id="page-35-2"></span>**4.4.1 Example**

the right hand side in Figure [4.3.](#page-36-0)

<span id="page-35-3"></span>**[TPS\_TIMEX\_00037] [TimingConstraint](#page-22-3) is a [Traceable](#page-259-0)** dThe element [Timing-](#page-22-3)[Constraint](#page-22-3) and all of its specializations, commonly called timing constraints, are

The support for traceability [\[4\]](#page-12-6) enables one to specify for example a relationship between an RTE event activating a runnable entity and a given timing constraint. A system integrator has chosen the RTE event [TimingEvent](#page-259-1) with a period of 20ms, because of a given timing requirement respectively constraint [PeriodicEventTriggering](#page-130-2) requiring the periodic activation of a runnable entity every 20ms. In this case, a trace from the RTE event's document section to the corresponding timing constraint can be set. In addition this capability ensures validity between constraints and properties.

Sometimes one likes to specify that there are several alternatives with regard to timing requirements. For example, quite often it is reasonable to specify that a runnable entity shall be periodically activated either at 1ms, 2ms, 5ms, 8ms, or 10ms. In other words, it is perfectly fine to decide that the runnable entity is activated every 8ms. Indeed, it is allowed to activate the runnable entity either at 1ms, 2ms, 5ms, 8ms, or 10ms. Hence, there should be a means to specify such time sets which contain all allowed timings,

For the purpose of specifying time sets the timing extensions utilize the "Variant Handling" capabilities specified and described in [\[5\]](#page-12-7). In the following sub-section an exam-

As shown in Figure [4.3](#page-36-0) a software component called "PlainVanillaSwc" consists of one runnable entity named "RunnableEntityOne". This runnable entity calculates the value of the variable "DataElementTwo" based on the value of the variable "DataElementOne". The latter variable is received via the required port called "rPortOne" and the former one is written to the provided port named "pPortOne". In the example three alternatives for activating the runnable entity are specified and shown in the table on

36 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ple is given describing how to specify time sets with the mentioned capabilities.

like in case of activating a runnable entity at {1, 2, 5, 8, 10} ms.

<span id="page-36-0"></span>**Figure 4.3: Example of a set of timings specified for a Runnable Entity.**

In listing [4.1](#page-36-1) the part of the AUTOSAR XML is given representing the software component description. It describes the software component including ports, interfaces, data elements, and its internal behavior respectively the runnable entity and the data

<span id="page-36-1"></span>**Listing 4.1: Software component description of the software component "PlainVanil-**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ TimeSetExample/srInterfaceOne**</REQUIRED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ TimeSetExample/srInterfaceTwo**</PROVIDED-INTERFACE-TREF>**

**<SHORT-NAME>**InternalBehaviorPlainVanillaSwc**</SHORT-NAME>**

37 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

accesses carried out by the runnable entity; as shown in Figure [4.3.](#page-36-0)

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

**<INTERNAL-BEHAVIORS>**

**<RUNNABLES>**

**laSwc"**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<PORTS>**

**</PORTS>**

**<RUNNABLE-ENTITY>**

**<DATA-READ-ACCESSS> <VARIABLE-ACCESS>**

**</VARIABLE-ACCESS> </DATA-READ-ACCESSS> <DATA-WRITE-ACCESSS> <VARIABLE-ACCESS>**

**</VARIABLE-ACCESS> </DATA-WRITE-ACCESSS>**

**<SHORT-NAME>**srInterfaceOne**</SHORT-NAME>**

**<SHORT-NAME>**srInterfaceTwo**</SHORT-NAME>**

**<SHORT-NAME>**dataElementOne**</SHORT-NAME>**

**<SHORT-NAME>**dataElementTwo**</SHORT-NAME>**

The second part of the AUTOSAR XML, shown in listing [4.2,](#page-38-0) represents the software component timing called "swctPlainVanillaSwc". It specifies the timing descriptions and timing requirements. The timing descriptions describe the events that are related to the runnable entity of the software component "PlainVanillaSwc", in particular the activation event "RunnableEntityOneActivated", start event "RunnableEntityOneStarted" and termination event "RunnableEntityOneTerminated" of the runnable entity "RunnableEntity-One". In addition, a timing description event chain "CalculateValueOfDataElementTwo" is specified that describes the causal relationship between the events "RunnableEnti-

The timing requirements specify three variants of the periodic event triggering constraint named "PeriodicActivationRunnableEntityOne" describing the *periodic* activation of the runnable entity "RunnableEntityOne". The following alternatives are specified: 1ms, 5ms and 10ms. In addition, three alternatives for latency timing constraints, named "ResponseTimeForCalculatingDataElementTwo", are specified that are imposed on the response time of the runnable entity. Technically, the scope of

38 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE> <SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</SENDER-RECEIVER-INTERFACE>**

tyOneActivated" and "RunnableEntityOneTerminated".

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE>** **<SHORT-NAME>**RunnableEntityOne**</SHORT-NAME>**

**<SHORT-NAME>**draDataElementOne**</SHORT-NAME>**

**<SHORT-NAME>**dwaDataElementTwo**</SHORT-NAME>**

this timing constraint is the event chain "CalculateValueOfDataElementTwo" mentioned

<span id="page-38-0"></span>**Listing 4.2: Software component timing of the software component "PlainVanillaSwc"**

**<SHORT-NAME>**RunnableEntityOneActivated**</SHORT-NAME> <RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/TimeSetExample/ PlainVanillaSwc/InternalBehaviorPlainVanillaSwc/

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-ACTIVATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<SHORT-NAME>**RunnableEntityOneTerminated**</SHORT-NAME> <RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/TimeSetExample/ PlainVanillaSwc/InternalBehaviorPlainVanillaSwc/

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-TERMINATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<SHORT-NAME>**CalculateValueOfDataElementTwo**</SHORT-NAME> <STIMULUS-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

CalculateValueOfDataElementTwo**</SEGMENT-REF>**

**<SHORT-NAME>**PeriodicActivationRunnableEntityOne**</SHORT-NAME>**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

ScTimingRunnableEntityOne**</SYSC-REF>**==1)**</SW-SYSCOND>**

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

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneActivated**</EVENT-REF>**

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<EVENT-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

39 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TimingExtensions/swctPlainVanillaSwc/

before.

**<AR-PACKAGE>**

**<ELEMENTS>**

**<SWC-TIMING>**

**<TIMING-DESCRIPTIONS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**<PERIOD>**

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpPetTiming2**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneActivated**</EVENT-REF>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpPetTiming3**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneActivated**</EVENT-REF>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpLtcTiming1**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ CalculateValueOfDataElementTwo**</SCOPE-REF>**

**<CSE-CODE-FACTOR>**490**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**510**</CSE-CODE-FACTOR>**

40 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<EVENT-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<EVENT-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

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

**</PERIOD>**

**<PERIOD>**

**</PERIOD>**

**<PERIOD>**

**</PERIOD>**

**NAME> <VARIATION-POINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**</VARIATION-POINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <PERIODIC-EVENT-TRIGGERING>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <PERIODIC-EVENT-TRIGGERING>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <LATENCY-TIMING-CONSTRAINT>**

**</LATENCY-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**NAME> <VARIATION-POINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**NAME> <VARIATION-POINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**</SWC-TIMING>**

**</ELEMENTS> </AR-PACKAGE>**

**</TIMING-REQUIREMENTS>**

**</VARIATION-POINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**</VARIATION-POINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**<SHORT-NAME>**ResponseTimeForCalculatingDataElementTwo**</SHORT-**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<SHORT-NAME>**ResponseTimeForCalculatingDataElementTwo**</SHORT-**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

ScTimingRunnableEntityOne**</SYSC-REF>**==3)**</SW-SYSCOND>**

ScTimingRunnableEntityOne**</SYSC-REF>**==2)**</SW-SYSCOND>**

**<SHORT-LABEL>**VpLtcTiming2**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ CalculateValueOfDataElementTwo**</SCOPE-REF>**

**<CSE-CODE-FACTOR>**1100**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**1300**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpLtcTiming3**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ CalculateValueOfDataElementTwo**</SCOPE-REF>**

**<CSE-CODE-FACTOR>**2000**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**2500**</CSE-CODE-FACTOR>**

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/TimeSetExample/

The third and last part of the AUTOSAR XML, shown in listing [4.3,](#page-41-0) specifies the system constant called "ScTimingRunnableEntityOne" that eventually is used to select the specific variant of the required timing—the activation frequency and response time of

41 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

PlainVanillaSwc/InternalBehaviorPlainVanillaSwc**</BEHAVIOR-REF>**

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

the runnable entity. The selected variant is specified by the system constant's value in the [SwSystemconstantValueSet](#page-253-1). In the given example the first variant "Timing1" is

**Listing 4.3: Description of the timing variations of the given example**

**<SHORT-NAME>**TIMEX\_EXP\_Time\_Set\_VariantValues**</SHORT-NAME>**

**<!-- The values of the system constant ScTimingRunnableEntityOne may**

ScTimingRunnableEntityOne**</SW-SYSTEMCONST-REF>**

**<SW-SYSTEMCONST-REF DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SHORT-NAME>**TIMEX\_EXP\_Time\_Set\_VariantPostBuildValues**</SHORT-NAME**

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET-REF DEST=**"POST-BUILD-

TIMEX\_EXP\_Time\_Set\_VariantPostBuildValues**</POST-BUILD-**

**<SW-SYSTEMCONSTANT-VALUE-SET-REF DEST=**"SW-SYSTEMCONSTANT-VALUE-SET"**>**/Variants/TIMEX\_EXP\_Time\_Set\_VariantValues**</SW-**

**<SHORT-NAME>**ScTimingRunnableEntityOne**</SHORT-NAME>**

**<SHORT-NAME>**SystemConstants**</SHORT-NAME>**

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

42 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET-REFS>**

**VARIANT-CRITERION-VALUE-SET-REF> </POST-BUILD-VARIANT-CRITERION-VALUE-SET-REFS>**

**SYSTEMCONSTANT-VALUE-SET-REF> </SW-SYSTEMCONSTANT-VALUE-SET-REFS>**

<span id="page-41-0"></span>selected.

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

<span id="page-42-0"></span>**4.5 Conditional Timing**

as described in this section.

timing constraints.

**Start and Stop".**

In almost all cases, systems, and the application software executed in those systems, operate under various conditions, like normal condition, error condition, start-up condition, etc. During the operation of such systems the conditions may change at any time. As a consequence timing constraints imposed on the system may vary depending on these conditions, too. The AUTOSAR Timing Extensions provide means to support the description of timing constraints depending on such conditions by *Conditional Timing*

In the following some examples are given that demonstrate the necessity for conditional

Almost all software management systems controlling an internal combustion engine shall maintain a constant temperature of the coolant to ensure the optimal operation under specific conditions. For example, critical thermal conditions may occur that may lead to severe damage of the engine's mechanical components. In order to prevent the engine's mechanical components from being damaged the software application shall respond faster than in the nominal case. Therefore, different timing constraints are

<span id="page-42-1"></span>**Figure 4.4: Rough sketch of an AUTOSAR software component (SW-C) controlling the coolant temperature (TCO) of an internal combustion engine. This SW-C shall consider various modes of operation as shown in the lower left corner of the components, namely the mode ports called "Ignition Key Position", "Engine Operating States", and "Engine**

As shown in Figure [4.4](#page-42-1) the software component controlling the coolant temperature requires information on the current operating conditions of the internal combustion engine. Depending on these conditions different timing constraints are imposed on an event chain requiring different reaction time constraints. In one situation, the reaction

43 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

imposed on a given event chain depending on a known condition.

time shall be much faster than in other situation. For example, the mode port called "Engine Operating States" indicates a specific condition respectively *mode* the internal combustion engine operates in. In this specific mode it may happen that the internal combustion engine faces a critical thermal condition. In order to prevent the engine from being damaged the Electronically Controlled Thermostat (ETC) shall be actuated much faster (client port called "ECT Actuator") than in other cases. This is accomplished by specifying a tighter reaction time for this condition; and under any other condition the reaction time may be more relaxed. Besides this particular example, there are a lot more cases where the timing constraints imposed on given event chains

In dependable systems an application is typically designed in a fault tolerant manner. It either operates under normal condition — normal mode — or under failure condition — failure mode. As sketched in the upper part of Figure [4.5](#page-43-0) in such an application a number of runnable entities process the values of three sensors. In a first step the sensor values are corrected by a runnable entity and are passed to another runnable entity of the application that utilizes a control algorithm to calculate an output. This output value is used to control an actuator or is processed by other runnable entities in the system. In the same application another runnable entity checks the plausibility of the values received from the sensors. The purpose of this runnable entity is to determine any unexpected and implausible deviation from the expected values of each sensor. If such an deviation is detected by the runnable entity checking the plausibility of the sensor values then a runnable entity correcting the sensor values is notified about this condition, namely indicating a failure of one of the sensors. The runnable entity correcting the sensor values is capable of deriving the value of the erroneous sensor based on the values of the other sensors which monitor other physical properties. Thus, the application is operating under different conditions — normal and failure mode — and with regard to the software implementation this results in different worst case execution

<span id="page-43-0"></span>**Figure 4.5: Generic fault tolerant control application**

44 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

change depending on the internal combustion engines mode.

times of the runnable entity correcting the sensor values.

Identifiable

Assumed the application executing the three runnable entities is mapped to an ECU executing already runnable entities of another application. The runnable entities of these two applications are executed in the context of two tasks called "Task Control" and "Task Application". The former task executes the runnable entities of the given fault tolerant application and the latter task executes the application already being mapped to the ECU and consisting of a number of runnable entities. Both tasks respectively applications are activated periodically every 9ms. The task "Task Control" has a deadline of 7ms and the task "Task Application" has a deadline of 4ms. As mentioned above the first application operates under two different conditions: Under normal condition the execution time of the runnable entities does not exceed 5ms, and under failure condition the execution time of the runnable entities increases to 7ms due to the additional time required for executing the algorithm to derive the value of the erroneous sensor.

A rough sketch of the task schedule containing both tasks is given in the lower part of Figure [4.5.](#page-43-0) On the left hand side the fault tolerant application is operating under normal conditions and on the right hand side this application is operating under failure condition. In this case — failure condition — the execution time (3ms) of the task "Task Application" leads to a violation of the schedule, which means that the two applications cannot be integrated onto the same ECU unless both applications are mapped onto a more powerful ECU — resulting in a decrease of execution times. Another possibility would be that the application executed by the task "Task Application" provides capabilities to operate under degraded conditions resulting in a shorter execution time, for

However, in the cases described above timing constraints imposed on timing properties of software components and/or runnable entities depend on specific conditions a system shall operate properly. The AUTOSAR Timing Extensions are capable of specifying timing constraints for specific conditions as shown in Figure [4.6.](#page-44-2) Such a timing

**Figure 4.6: Conditional Timing Constraint**

Since a [TimingConstraint](#page-22-3) plays either the role of a timing requirement or timing guarantee the dependency on a condition can be specified on both types of timing

<span id="page-44-0"></span>**[TPS\_TIMEX\_00049] Purpose of [TimingCondition](#page-46-0)** dThe purpose of the [Timing-](#page-46-0)[Condition](#page-46-0) is to describe a condition a timing constraint is depending on.c*[\(RS\\_-](#page-18-3)*

<span id="page-44-1"></span>**[TPS\_TIMEX\_00050] Purpose of [TimingConditionFormula](#page-46-2)** dThe purpose of the [TimingConditionFormula](#page-46-2) is to specify an expression describing a dependency on

45 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-44-2"></span>TimingCondition +timingCondition

0..1

constraint is valid if and only if the given timing condition holds.

Identifiable Traceable

TimingConstraint

information, namely timing constraint and timing property.

a specific condition.c*[\(RS\\_TIMEX\\_00011\)](#page-18-3)*

example 2ms.

*[TIMEX\\_00011\)](#page-18-3)*

<span id="page-45-0"></span>**[TPS\_TIMEX\_00051] Purpose of [TimingExtensionResource](#page-46-1)** dThe purpose of the [TimingExtensionResource](#page-46-1) is to subsume a number of re-usable elements, like instance references to various timing relevant elements, that are referenced from within a [TimingConditionFormula](#page-46-2). These elements of a [TimingExtensionResource](#page-46-1) are related to the context of the aggregating — *parent* — [TimingExtension](#page-21-1).c*[\(RS\\_-](#page-18-3)*

AtpInstanceRef

**Figure 4.7: Conditional Timing**

46 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

*[TIMEX\\_00011\)](#page-18-3)*

+timingCondition

0..1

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

TimingCondition

«atpVariation,atpSplitable»

TimingExtension

AUTOSAR CP R21-11

Identifiable

«atpVariation,atpSplitable

TimingExtensionResource

«atpVariation,atpSplitable»

0..1 aggr This is the expression describing the dependency on a

0..1 ref This refers to an argument of an operation call.

condition.

0..1 ref This refers to a variable.

operation call.

declaration.

**Tags:**

5

47 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:**

<span id="page-46-1"></span>**Table 4.2: TimingConditionFormula**

*Note* A TimingExtensionResource provides the capability to contain instance references referred from within a

<span id="page-46-4"></span>timingMode [TimingModeInstance](#page-48-0) \* aggr This refers to an instance reference of a mode

expression describing the dependency on a specific

\* aggr This refers to an instance reference of an argument of an

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Mode.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=timingMode.shortName, timing

Argument.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=timingArgument.shortName, timing

<span id="page-46-2"></span>specific condition.

*Class* **TimingCondition**

timingCondition Formula

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

timingEvent [TimingDescriptionEvent](#page-81-0) 0..1 ref This refers to a timing event. timingMode [TimingModeInstance](#page-48-0) 0..1 ref This refers to a mode declaration.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

<span id="page-46-0"></span>which describes the timing condition dependency.

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

> [TimingCondition](#page-46-2) [Formula](#page-46-2)

*Base ARObject*, *[FormulaExpression](#page-240-1)*

[ArgumentInstance](#page-113-0)

timingArgument [AutosarOperation](#page-113-0)

timingVariable [AutosarVariable](#page-113-1)

timingArgument [AutosarOperation](#page-113-0)

[Instance](#page-113-1)

*Class* **TimingExtensionResource**

timing condition formula.

<span id="page-46-3"></span>[ArgumentInstance](#page-113-0)

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

*Class* <<atpMixedString>> **TimingConditionFormula**

*Attribute Type Mult. Kind Note*

*Note* A TimingCondition describes a dependency on a specific condition. The element owns an expression

**Table 4.1: TimingCondition**

*Note* A TimingConditionFormula describes a specific dependency. The expression shall be a boolean expression addressing modes, variables, arguments, and/or events.

timingCondition [TimingCondition](#page-46-0) 0..1 ref This refers to a timing condition that is part of an

\* aggr This refers to an instance reference of a variable. **Stereotypes:** atpSplitable; atpVariation

> Variable.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=timingVariable.shortName, timing

+ arReleaseVersion: RevisionLabelString + vendorApiInfix: Identifier [0..1]

4

**Table 4.3: TimingExtensionResource**

+contextBswImplementation

«atpVariation»

**Figure 4.8: Instance Reference Mode for Basic Software Module**

Since the notion of "Type and Prototype" is not supported by the Basic Software Module Description Template, the element [ModeInBswInstanceRef](#page-49-1) is not a specialization of

48 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+contextModeDeclarationGroupPrototype

+modeDeclaration

+initialMode

0..\*

0..1

**Tags:**

0..1

*Class* **TimingExtensionResource**

<span id="page-47-0"></span>[Instance](#page-113-1)

ModeInSwcBswInstanceRef

AtpStructureElement Identifiable

ModeDeclaration

1

+targetModeDeclaration

ModeInBswInstanceRef

timingVariable [AutosarVariable](#page-113-1)

AUTOSAR CP R21-11

AtpPrototype

+providedModeGroup 0..\*

«atpVariation,atpSplitable»

InternalBehavior

Implementation

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

ARElement AtpBlueprint AtpBlueprintable AtpType

ModeDeclarationGroupPrototype

«isOfType»

0..1 {redefines atpType}

+type

BswModuleDescription

+ moduleId: PositiveInteger [0..1]

«atpVariation,atpSplitable»

1

+requiredModeGroup 0..\*

BswInternalBehavior

«atpSplitable»

+behavior 1

+internalBehavior 0..\*

BswImplementation

ModeDeclarationGroup

[AtpInstanceRef](#page-225-1). Therefore, the directed association playing the role of "base" is not

«atpDerived»

+contextModeDeclarationGroupPrototype 1 {subsets

0..\* {subsets

1 {subsets

«atpVariation»

**Figure 4.9: Instance Reference Mode for Software Component**

*Note* This class specifies the mode declaration to be checked in a specific instance of a mode declaration

**Table 4.4: TimingModeInstance**

49 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

group. This is used in a timing condition formula as an operand of the unary timing function TIMEX\_mode Active to check whether the mode declaration is active at the point in time this expression is evaluated.

context.

0..1 aggr This refers to a specific mode declaration in the given

atpType} +targetModeDeclaration

+modeDeclaration

+initialMode

0..\*

<span id="page-48-0"></span>0..1

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

atpContextElement}

+/base

1 {redefines atpBase}

+contextPort

atpContextElement}

+contextComponent

atpContextElement}

AtpInstanceRef

AtpStructureElement Identifiable

ModeDeclaration::ModeDeclaration

*Class* **TimingModeInstance**

modeInstance ModeInSwcBsw

InstanceRef

1 {redefines atpTarget}

ModeInSwcBswInstanceRef

ModeInSwcInstanceRef

present.

AUTOSAR CP R21-11

Components::SwComponentType

Components::PortPrototype

«atpVariation,atpSplitable» +port 0..\*

Composition::SwComponentPrototype

ModeDeclaration:: ModeDeclarationGroupPrototype

«isOfType»

0..1 {redefines

+type

ModeDeclaration::ModeDeclarationGroup

ARElement AtpBlueprint AtpBlueprintable AtpType

AtpBlueprintable AtpPrototype

AtpPrototype

AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

*Class* **ModeInBswInstanceRef**

contextBsw Implementation

contextMode Declaration GroupPrototype

targetMode Declaration

context Component

contextMode Declaration GroupPrototype

targetMode Declaration

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Base ARObject*, *[AtpInstanceRef](#page-225-1)*, *ModeInSwcBswInstanceRef Attribute Type Mult. Kind Note*

<span id="page-49-1"></span>Prototype utilized in a BSW module.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *ModeInSwcBswInstanceRef*

ModeDeclarationGroup

Prototype

*Class* **ModeInSwcInstanceRef**

SW-C.

[SwComponent](#page-252-1) [Prototype](#page-252-1)

Prototype

<span id="page-49-0"></span>**4.6 Logical Execution Time**

ModeDeclarationGroup

*Note* Instance reference to be capable of referencing a specific ModeDeclaration of a ModeDeclarationGroup

BswImplementation 0..1 ref Specifies the BSW implementation that manifests the context.

ModeDeclaration 1 ref Specifies the specific mode declaration in the given context.

<span id="page-49-2"></span>**Table 4.5: ModeInBswInstanceRef**

*Note* Instance reference to be capable of referencing a ModeDeclaration at a specific Mode Switch Port of a

base [SwComponentType](#page-252-0) 1 ref Specifies the SW component representing the base of the

contextPort [PortPrototype](#page-244-0) 1 ref Specifies the port prototype representing the context.

**Table 4.6: ModeInSwcInstanceRef**

The *Logical Execution Time* (LET) is a real-time programming *abstraction*. It abstracts from actual — *physical* — execution time of a real-time program. LET determines the time it takes from reading program input to writing program output regardless of the time it takes to execute the program which processes the input and writes output. LET is motivated by the observation that the relevant behavior of real-time programs

50 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

context.

context.

ModeDeclaration 1 ref Specifies the specific mode declaration in the given context.

**Stereotypes:** atpDerived **Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=50

manifests the context. **Tags:**xml.sequenceOffset=40

1 ref Specifies the mode declaration group prototype that

\* ref Specifies the SW component prototype representing the

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=30

manifests the context. **Tags:**xml.sequenceOffset=20

1 ref Specifies the mode declaration group prototype that

is determined by when input is read and output is written and not when programs just execute any code. This *logical* notion is shown in the upper part of Figure [4.10.](#page-50-1) At the *Release* point input is read and at the *Terminate* point output is written. Between these two points — the logical execution time — the program is executed, and writing output is delayed until the logical execution time elapsed even if the program completes execution before the logical execution time elapsed. This is sketched in the lower part

<span id="page-50-1"></span>**Figure 4.10: LET Approach**

<span id="page-50-2"></span>**[constr\_4558] Applicability of LET semantics** dThe LET semantics applies only to

As sketched in Figure [4.11](#page-51-0) a LET Interval is specified by a timing description event chain [TimingDescriptionEventChain](#page-120-0) and the value of the element's attribute [category](#page-242-1) is [LET\\_INTERVAL](#page-121-1). The timing description event chain references two timing description events [TimingDescriptionEvent](#page-81-0) representing the release point (stimulus event of the timing description event chain) and the terminate point (response event of the timing description event chain). The value of the first element's attribute [category](#page-242-1) is [LET\\_RELEASE](#page-82-1); and the value of the latter element's attribute [category](#page-242-1) is [LET\\_TERMINATE](#page-82-2). The complex timing event [TDEventComplex](#page-105-2) is used for the purpose to indicate the release and terminate point. The complex timing event is used because both timing description events are not referencing an *observable* location, like the other types of timing description events. The event occurrence expression of the complex timing event may be used to specify the particular event supposed to occur in

51 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*implicit* sender-receiver communication.c*()*

case of the release and terminate point respectively.

<span id="page-50-0"></span>**4.6.1 Specifying LET Interval**

of Figure [4.10](#page-50-1) and shows the *physical* — actual — execution of a program.

<span id="page-51-0"></span>**Figure 4.11: Specifying LET Interval**

<span id="page-51-1"></span>The following listing [4.4](#page-51-1) shows an XML fragment that matches what is shown in Figure [4.11.](#page-51-0) It specifies a timing description event chain, and two timing description events representing the release and terminate point of this LET interval. The former timing description event plays the role *stimulus* and the latter timing description event plays the role *response* of the timing description event chain representing the LET interval.

**Listing 4.4: Specifying LET Interval**

**<CATEGORY>**LET\_RELEASE**</CATEGORY>**

**<CATEGORY>**LET\_TERMINATE**</CATEGORY>**

**<CATEGORY>**LET\_INTERVAL**</CATEGORY>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>**LetIntervalRelease**</SHORT-NAME>**

**<SHORT-NAME>**LetIntervalTerminate**</SHORT-NAME>**

LogicalExecutionTime/TimingExtensions/

LogicalExecutionTime/TimingExtensions/

LogicalExecutionTime/TimingExtensions/

LogicalExecutionTime02/LetIntervalRelease**</STIMULUS-**

LogicalExecutionTime02/LetIntervalTerminate**</RESPONSE-**

<span id="page-51-2"></span>LogicalExecutionTime02/tdecLetInterval**</SEGMENT-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<SHORT-NAME>**tdecLetInterval**</SHORT-NAME>**

**<STIMULUS-REF DEST=**"TD-EVENT-COMPLEX"**>**/

**<RESPONSE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

The timing parameters of a LET interval are specified using timing constraints as described in the following. The latency timing constraint [LatencyTimingConstraint](#page-147-0) is used to specify the *length* of a LET interval, as shown in Figure [4.12.](#page-52-0) The type of the latency timing constraint shall be set to [REACTION](#page-51-2). The recurrence of a LET interval

52 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX> <TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX>**

**REF>**

**REF> <SEGMENT-REFS>**

**</SEGMENT-REFS>**

is specified by the periodic event triggering constraint [PeriodicEventTriggering](#page-130-2)

<span id="page-52-0"></span>**Figure 4.12: Specifying LET Interval Timing**

For example, a latency timing constraint is imposed on a timing description event chain representing a LET interval and the attribute [maximum](#page-147-1) specifies the length of the LET interval. Since the value of the attribute [minimum](#page-147-2) has no meaning in the context of a LET interval it is defined that it shall be the same as the value of the attribute maximum.

The following listing [4.5](#page-52-1) shows an XML fragment which defines a latency timing constraint of 10ms that is imposed on the timing description event chain — LET interval defined in listing [4.5.](#page-52-1) In essence, this latency timing constraint specifies the length of

**Listing 4.5: Specifying LET Interval Timing**

**<SHORT-NAME>**ltcLetInterval**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

53 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-**

LogicalExecutionTime02/tdecLetInterval**</SCOPE-REF>**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ LogicalExecutionTime/TimingExtensions/

**<CATEGORY>**LET\_INTERVAL**</CATEGORY>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**TYPE>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

which is described later in this section.

<span id="page-52-1"></span>the LET interval to be 10ms.

The recurrence of a LET interval is specified using the periodic event triggering constraint [PeriodicEventTriggering](#page-130-2). This timing constraint is imposed on the stimulus event — the release point of the LET interval — of the timing description event chain representing a LET interval. The following listing [4.6](#page-53-1) shows an XML fragment which defines a periodic event triggering constraint that specifies a recurrence of 10ms; in

**Listing 4.6: Specifying Recurrence of a LET Interval**

LetIntervalRelease**</EVENT-REF>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

This section describes the most prominent cases for describing LET intervals and possible relationships among them. These cases are frequently occurring in developing systems. The section describes various ways to use the AUTOSAR elements [Peri](#page-130-2)[odicEventTriggering](#page-130-2) and [OffsetTimingConstraint](#page-158-0) to specify the length of LET intervals and offsets between LET intervals. Offsets between LET intervals result in overlapping LET intervals or LET intervals in subsequent order with and without gaps

In Figure [4.13](#page-53-2) a periodic LET interval is specified. The LET interval is periodically

<span id="page-53-2"></span>**Figure 4.13: Specifying Periodic LET Interval**

54 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**petcLetIntervalRecurrence**</SHORT-NAME>**

TimingExtensions/LogicalExecutionTime02/

**<EVENT-REF DEST=**"TD-EVENT-COMPLEX"**>**/LogicalExecutionTime/

<span id="page-53-1"></span>other words the LET interval is repeated every 10ms.

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

<span id="page-53-0"></span>**4.6.2 Relation between LET Intervals**

between each other.

**<PERIODIC-EVENT-TRIGGERING>**

**<MINIMUM-INTER-ARRIVAL-TIME> <CSE-CODE>**3**</CSE-CODE>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING>**

repeated and the value of the LET interval is the same as the period.

The corresponding XML fragments that describe this pattern are shown in listing [4.4,](#page-51-1) [4.5](#page-52-1) and [4.6.](#page-53-1) The first listing presents an XML fragment that specifies the LET interval; the second listing presents an XML fragment that specifies the length of the LET interval; and the third listing presents an XML fragment that specifies the recurrence of the

In Figure [4.14](#page-54-0) a periodic LET interval is specified, but the value of the period is larger than the LET interval. This results in a gap between the *terminate* point of the LET interval and the next *release* point of the LET interval. The corresponding XML fragment is shown in listing [4.7.](#page-54-1) The first part of the XML fragments specifies the length of the LET interval which is 6ms by using the latency timing constraint [LatencyTiming-](#page-147-0)[Constraint](#page-147-0). The second part specifies the recurrence of the LET interval which is 10ms by using the periodic event triggering constraint [PeriodicEventTriggering](#page-130-2).

**Figure 4.14: Specifying Periodic LET Interval with Gap**

<span id="page-54-0"></span>**Listing 4.7: Periodic LET Interval with Gap**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

sysTiming\_SpecifyingPeriodicLetIntervalWithGap/

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<SHORT-NAME>**ltcLetInterval\_1**</SHORT-NAME>**

SpecifyingPeriodicLetIntervalWithGap/

**<CATEGORY>**LET\_INTERVAL**</CATEGORY>**

tdecLetInterval\_1**</SCOPE-REF>**

**<CSE-CODE-FACTOR>**6**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**6**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**petcLetInterval\_1**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

55 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-54-1"></span>**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <PERIODIC-EVENT-TRIGGERING>**

**<MINIMUM-INTER-ARRIVAL-TIME> <CSE-CODE>**3**</CSE-CODE>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<JITTER>**

LET interval.

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

In Figure [4.15](#page-55-0) three LET intervals are specified. The length of the first LET interval 1 is 2.5ms, the length of the second LET interval 2 is 5ms, and the length of the third LET interval 3 is 10ms. The very first release of each LET interval takes place at the same point in time and then each of the LET intervals is repeated periodically. This case is modeled using the Offset Timing Constraint [OffsetTimingConstraint](#page-158-0) and the offset between the *release* points of those LET intervals is 0ms, namely no offset.

<span id="page-55-0"></span>**Figure 4.15: Specifying Relationship between Periodic LET Intervals**

The following listing [4.8](#page-55-1) shows an XML fragment which specifies two offset timing constraints between the *release* point of LET interval 1 and the two *release* points of the LET interval 2 and LET interval 3. In both cases the offset is zero (0ms) specifying that

**Listing 4.8: Periodic LET Intervals with no Offset**

SpecifyingPeriodicLetIntervalsWithNoOffset/

SpecifyingPeriodicLetIntervalsWithNoOffset/

56 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_2**</TARGET-REF>**

<span id="page-55-1"></span>all LET intervals are released at the same point in time.

**<OFFSET-TIMING-CONSTRAINT>**

**<MINIMUM>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

LET interval 3 is 7.5ms.

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_3**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_3**</TARGET-REF>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

In Figure [4.16](#page-56-0) three LET intervals are specified. The length of the first LET interval 1 is 2.5ms, the length of the second LET interval 2 is 5ms, and the length of the third LET interval 3 is 10ms. The very first release of each LET interval takes place at different points in time and then each LET interval is repeated periodically . This case is modeled using the Offset Timing Constraint [OffsetTimingConstraint](#page-158-0). The offset between the *release* points of the first LET interval 1 and second LET interval 2 is 2.5ms; and the offset between the *release* points of the first LET interval 1 and third

<span id="page-56-0"></span>**Figure 4.16: Specifying Relationship between Periodic LET Intervals With Offsets**

57 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

SpecifyingPeriodicLetIntervalsWithNoOffset/

SpecifyingPeriodicLetIntervalsWithNoOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/

The following listing [4.9](#page-57-0) shows an XML fragment which specifies two offset timing constraints between the *release* point of LET interval 1 and the two *release* points of the LET interval 2 and LET interval 3. In the first case the offset between the *release* points of LET interval 1 and LET interval 2 is 2.5ms; and in the second case the offset

**Listing 4.9: Periodic LET Intervals with Offset**

SpecifyingPeriodicLetIntervalsWithOffset/

SpecifyingPeriodicLetIntervalsWithOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_2**</TARGET-REF>**

**<CSE-CODE-FACTOR>**25**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**25**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_3**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_3**</TARGET-REF>**

**<CSE-CODE-FACTOR>**75**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**75**</CSE-CODE-FACTOR>**

In Figure [4.17](#page-58-0) four LET intervals are specified. The first LET interval 1 terminates before the second LET interval 2 is released; the second LET interval 2 terminates before the third LET interval 3 is released; and the third LET interval 3 terminates before the fourth LET interval is released. After the last, the fourth LET interval 4 terminates, the same sequence of LET intervals is repeated. This case is modeled using the Offset Timing Constraint [OffsetTimingConstraint](#page-158-0) to specify the offsets between the *release* point of the first LET interval 1 and the *release* points of each LET

58 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

SpecifyingPeriodicLetIntervalsWithOffset/

SpecifyingPeriodicLetIntervalsWithOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/

<span id="page-57-0"></span>between the *release* points of LET interval 1 and LET interval 3 is 7.5ms.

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

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

interval 2 through 4. The length of each LET interval is listed in Table [4.7](#page-58-1) along with

The periodic event triggering constraint [PeriodicEventTriggering](#page-130-2) is used to

<span id="page-58-0"></span>**Figure 4.17: Specifying Arbitrary LET Intervals**

Table [4.7](#page-58-1) below summarizes the length of the LET intervals and the offsets between the release point of the LET interval 1 and the release points of the LET intervals 2

*LET Interval Length Offset*

**Table 4.7: Specifying Arbitrary LET Intervals**

The following listing [4.10](#page-58-2) shows an XML fragment which specifies the three offsets between the *release* point of the first LET interval 1 and the *release* points of the three

**Listing 4.10: Arbitrary LET Intervals**

sysTiming\_SpecifyingArbitraryLetIntervals/

sysTiming\_SpecifyingArbitraryLetIntervals/

59 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_2**</TARGET-REF>**

**<OFFSET-TIMING-CONSTRAINT>**

**<MINIMUM>**

1 2ms No offset 2 6ms 2ms 3 1ms 8ms 4 9ms 9ms

the corresponding offsets between the *release* points of the LET intervals.

specify that the period of the sequence is 32ms.

<span id="page-58-1"></span>through 4 as shown in Figure [4.17.](#page-58-0)

<span id="page-58-2"></span>LET intervals 2 through 4.

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT>**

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

**<CSE-CODE-FACTOR>**2**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**2**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_3**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_3**</TARGET-REF>**

**<CSE-CODE-FACTOR>**8**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**8**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_4**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_4**</TARGET-REF>**

**<CSE-CODE-FACTOR>**9**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**9**</CSE-CODE-FACTOR>**

corresponding offsets between the *release* points of the LET intervals.

[Triggering](#page-130-2) is used to specify that the period of the sequence is 32ms.

sysTiming\_SpecifyingArbitraryLetIntervals/

sysTiming\_SpecifyingArbitraryLetIntervals/

In Figure [4.18](#page-60-0) a similar case as described in Figure [4.17](#page-58-0) is shown but the offset between some LET intervals and the length of some LET intervals are different which result in some gaps between LET intervals. The length of each LET interval and the offsets between the LET intervals of this case are listed in Table [4.8](#page-60-1) along with the

Like in the previous example the periodic event triggering constraint [PeriodicEvent-](#page-130-2)

60 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

sysTiming\_SpecifyingArbitraryLetIntervals/

sysTiming\_SpecifyingArbitraryLetIntervals/

<span id="page-60-0"></span>**Figure 4.18: Specifying Arbitrary LET Intervals with Gaps**

Table [4.8](#page-60-1) below summarizes the length of the LET intervals and the offsets between the release point of the LET interval 1 and the release points of the LET intervals 2

*LET Interval Length Offset*

**Table 4.8: Specifying Arbitrary LET Intervals with Gaps**

The XML fragment of this example is the same as shown in listing [4.10](#page-58-2) except the values of the offset timing constraints, and the latency timing constraints, which specify

Considering the development of systems consisting of several electronic control units, each of them most likely equipped with multiple processors, as well as processors containing several independent execution units, also know as *cores*, there is the necessity to be able specify LET intervals supporting the parallel execution of executable entities.

In Figure [4.19](#page-61-0) four LET intervals are specified which overlap. The LET interval 3 and LET interval 4 are overlapping each other and overlapping LET interval 1 and LET

61 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

1 2ms No offset 2 4ms 3ms 3 1ms 8ms 4 7ms 9ms

<span id="page-60-1"></span>through 4 as shown in Figure [4.18.](#page-60-0)

the length of the four LET intervals.

interval 2, too.

<span id="page-61-0"></span>**Figure 4.19: Specifying Arbitrary LET Intervals with Overlap**

Table [4.9](#page-61-1) below summarizes the length of the LET intervals and the offsets between the release point of the LET interval 1 and the release points of the LET intervals 2

*LET Interval Length Offset*

**Table 4.9: Specifying Arbitrary LET Intervals with Overlap**

The periodic event triggering constraint [PeriodicEventTriggering](#page-130-2) is used to

The following listing [4.11](#page-61-2) shows an XML fragment which specifies three offset timing constraints between the *release* point of LET interval 1 and the three *release* points of the LET interval 2 through LET interval 4. The values of the offsets are selected such that LET interval 3 and LET interval 4 are overlapping the LET interval 1 and LET interval 2. The offset between the *release* points of LET interval 1 and LET interval 2 is 13ms; the offset between the *release* point of LET interval 1 and LET interval 3 is 4ms; and the offset between the *release* point of LET interval 1 and LET interval 4 is 3ms.

**Listing 4.11: Arbitrary LET Intervals with Overlap**

SpecifyingArbitraryLetIntervalsWithOverlap/

SpecifyingArbitraryLetIntervalsWithOverlap/

62 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_2**</TARGET-REF>**

1 8ms No offset 2 6ms 13ms 3 12ms 4ms 4 14ms 3ms

<span id="page-61-1"></span>through 4 as shown in Figure [4.19.](#page-61-0)

specify that the period of the sequence is 19ms.

<span id="page-61-2"></span>**<OFFSET-TIMING-CONSTRAINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

<span id="page-62-0"></span>**4.6.3 Specifying Executable Entities Cluster**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</OFFSET-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <OFFSET-TIMING-CONSTRAINT>**

**<CSE-CODE-FACTOR>**13**</CSE-CODE-FACTOR>**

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

During the development of distributed real-time systems there is frequently the case to be capable of grouping executable entities for various purposes, like scheduling,

63 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

SpecifyingArbitraryLetIntervalsWithOverlap/

SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

SpecifyingArbitraryLetIntervalsWithOverlap/

SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

mapping a number of executable entities to LET intervals, or specifying other constraint

The capability of the execution order constraint [ExecutionOrderConstraint](#page-160-0) to group executable entities — references to the RTE or BSW events of those executable entities — is used to specify clusters of executable entities. In particular, an execution order constraint executable entity reference group [EOCExecutableEntityRef-](#page-162-0)[Group](#page-162-0) (EOCEERG) is used to references all RTE and/or BSW events of the executable entities that are part of an *executable entities cluster*. And in turn an execution order constraint executable entity reference group can reference other groups of executable

The term *Executable Entities Cluster* is a synonym for [EOCExecutableEntityRef-](#page-162-0)[Group](#page-162-0) — also known as *group of executable entities* — and is explained in subsection [4.6.3.](#page-62-0) An executable entities cluster is mapped to a LET interval using the attribute

As an example, assume there are eight atomic software components called *Swc01* through *Swc08* and each of these software components has an internal behavior called *ib\_Swc0#* where the number sign indicates one of the software components 1 through 8. Each software component has one runnable entity called *re\_re01\_Swc0#* and a Timing Event called *te\_re01\_Swc0#* is specified and references the corresponding runnable entity in the software component. The runnable entities have data read and data write access points which read data from the ports of the particular software component and write data to the provided ports of the particular software component. The

For this example three executable entities clusters are defined: The first executable entities cluster consists of the runnable entities *re\_re01\_Swc01*, *re\_re01\_Swc02* and *re\_re01\_Swc04*; the second one consists of the runnable entities *re\_re01\_Swc03* and *re\_re01\_Swc07*; and the third executable entities cluster consists of the runnable entities *re\_re01\_Swc05*, *re\_re01\_Swc06* and *re\_re01\_Swc08*. Three LET intervals are defined in the example and are called *LET interval 1*, *LET interval 2* and *LET interval 3*. The first executable entities cluster is mapped to the first LET interval using the association called [letInterval](#page-162-1) between the element [EOCExecutableEntityRefGroup](#page-162-0)

<span id="page-63-1"></span><sup>1</sup>The term "executable entity" is used to refer to both, AUTOSAR *Runnable Entity* and *Basic Software Module Entity*. Indeed, the AUTOSAR element [ExecutableEntity](#page-238-1) is an abstract class and

64 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

data dependency graph among the runnable entities is shown in Figure [4.20.](#page-64-0)

.

that are imposed on a group of executable entities[1](#page-63-1)

entities to form a hierarchy of executable entities clusters.

and the element [TimingDescriptionEventChain](#page-120-0).

[RunnableEntity](#page-248-0) and [BswModuleEntity](#page-233-0) are specializations of this class.

[letInterval](#page-162-1).

<span id="page-63-0"></span>**4.6.4 Mapping Executable Entities Cluster to LET Interval**

<span id="page-64-0"></span>**Figure 4.20: Data Dependencies among Executable Entities**

The following listing [4.12](#page-64-1) shows an XML fragment which specifies that an executable

**Listing 4.12: Mapping Executable Entities Cluster to LET Intervals**

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

sysTiming\_MappingEecToLetInterval/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

sysTiming\_MappingEecToLetInterval/

65 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**eocEerg\_ExecutableEntitiesCluster\_01**</SHORT-**

eoc\_DefiningAndMappingEecs/eocERef\_te\_re01\_Swc01\_1ms

eoc\_DefiningAndMappingEecs/eocERef\_te\_re01\_Swc02\_1ms

**<EOC-EXECUTABLE-ENTITY-REF-GROUP>**

MappingEecToLetInterval/

MappingEecToLetInterval/

**</NESTED-ELEMENT-REF>**

**</NESTED-ELEMENT-REF>**

<span id="page-64-1"></span>entities cluster and that it is mapped to the LET interval 1.

**NAME>**

**<NESTED-ELEMENT-REFS>**

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

sysTiming\_MappingEecToLetInterval/

sysTiming\_MappingEecToLetInterval/

sysTiming\_MappingEecToLetInterval/

eoc\_DefiningAndMappingEecs/eocERef\_te\_re01\_Swc04\_1ms

eocEerg\_ExecutableEntitiesCluster\_02**</SUCCESSOR-REF> <SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF-GROUP"**>**/

eocEerg\_ExecutableEntitiesCluster\_03**</SUCCESSOR-REF>**

sysTiming\_MappingEecToLetInterval/tdecLetInterval\_1**<**

**<LET-INTERVAL-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF-GROUP"**>**/

MappingEecToLetInterval/

MappingEecToLetInterval/

MappingEecToLetInterval/

eoc\_DefiningAndMappingEecs/

eoc\_DefiningAndMappingEecs/

**>**/MappingEecToLetInterval/

An executable entities cluster is mapped to a LET interval by letting the [EOCExe](#page-162-0)[cutableEntityRefGroup](#page-162-0) reference the timing description event chain that plays

<span id="page-65-0"></span>**[TPS\_TIMEX\_00055] Purpose of the attribute [letInterval](#page-162-1)** dThe association [let-](#page-162-1)[Interval](#page-162-1) is used to map executable entities contained in a group of executable enti-

<span id="page-65-1"></span>**[constr\_4554] Usage of optional directed association/reference [letInterval](#page-162-1)** dThis optional directed association/reference shall only be used in the context of Logical Execution Time when an [EOCExecutableEntityRefGroup](#page-162-0) is used to specify

66 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**/LET-INTERVAL-REF>**

**</EOC-EXECUTABLE-ENTITY-REF-GROUP>**

**</NESTED-ELEMENT-REF>**

**</NESTED-ELEMENT-REFS>**

**<SUCCESSOR-REFS>**

**</SUCCESSOR-REFS> <LET-INTERVAL-REFS>**

**</LET-INTERVAL-REFS>**

clusters of executable entities — executable entities cluster.c*()*

the role of a LET interval.

ties to a LET interval.c*[\(RS\\_TIMEX\\_00022\)](#page-18-4)*

TimingConstraint ExecutionOrderConstraint

EOCExecutableEntityRefAbstract

+orderedElement 1..\*

EOCExecutableEntityRefGroup

«invariant» {mutual exclusive}

> +response 1

+stimulus 1

TimingDescription TimingDescriptionEvent

+triggeringEvent 0..1

<span id="page-66-0"></span>**4.6.5 Ignoring Execution Order**

executable entities cluster.c*()*

ecution Time.

<span id="page-66-1"></span>**4.6.6 Categories specified for LET**

system the execution order becomes relevant.

the list [nestedElement](#page-162-2) is an *ordered* list of elements.

**ence Group**

TimingDescription TimingDescriptionEventChain

**Figure 4.21: Mapping Executable Entities Cluster to LET Interval by referencing the Timing Description Event Chain by an Execution Order Constraint Executable Entity Refer-**

In the context of logical execution time it is necessary to specify the execution order of executable entities at a later point in time than the point in time the executable entities are mapped to LET intervals. Since the purpose of the execution order constraint is to specify an execution order among a number of given executable entities, it is required to indicate that the executable entities referenced within an execution order constraint are not ordered yet or the order is not relevant. Indeed, later in the development of a

For this purpose the *optional* attribute [ignoreOrderAllowed](#page-161-1) is added to the [Execu](#page-160-0)[tionOrderConstraint](#page-160-0) to indicate that the given order shall/could be ignored. The type of this attribute is boolean: The value FALSE indicates to take the specified order into account; and the value TRUE indicates to ignore the given order. Please note that the execution order is either specified by the successor relationships or the fact that

<span id="page-66-2"></span>**[constr\_4553] Usage of optional attribute [ignoreOrderAllowed](#page-161-1)** dThis optional attribute shall only be used in the context of Logical Execution Time when an [EO-](#page-162-0)[CExecutableEntityRefGroup](#page-162-0) is used to specify clusters of executable entities —

The attribute [category](#page-242-1) of a [TimingDescriptionEventChain](#page-120-0) and [TimingDe](#page-81-0)[scriptionEvent](#page-81-0) indicates the use of these elements in the context of Logical Ex-

67 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+letInterval 0..\*

+successor 0..\*

+nestedElement 1..\* {ordered}

Identifiable

AUTOSAR CP R21-11

+directSuccessor 0..\*

The value of the attribute [category](#page-242-1) of a [TimingDescriptionEventChain](#page-120-0) indicates that the timing description event chain plays the role of a LET interval. The value [LET\\_INTERVAL](#page-121-1) specifies that the timing description event chain plays the role of a LET interval. For more details refer to section [6](#page-119-0) and in particular constraints [\[constr\\_4560\]](#page-121-2)

The value of the attribute [category](#page-242-1) of a [TimingDescriptionEvent](#page-81-0) indicates if the timing description event represents the release point of a LET interval or the terminate point of a LET interval. The value [LET\\_RELEASE](#page-82-1) indicates the point in time the LET interval is released respectively started. And the value [LET\\_TERMINATE](#page-82-2) indicates the point in time the LET interval is terminated respectively stopped. For more details refer to section [5](#page-80-0) and in particular constraints [\[constr\\_4555\]](#page-82-3), [\[constr\\_4556\]](#page-82-4) and

This section describes the support for specifying timing models for *software clusters*.

During system design *software clusters* are defined. Software clusters consist of an arbitrary number of software components as sketched in Figure [4.22.](#page-68-0) The internal structure of those software clusters, like further composition software components and atomic software components, are not known at system design time. Typically, those internals, especially the internal behaviors of the atomic software components along with runnable entities, are the result of further steps taken during the development of the software components. Eventually, the runnable entities need to be assigned to appropriate operating system tasks to ensure the proper execution and therefore a correct provision of the expected functionality realized by the runnable entities. Or, in other words, the operating system being used must provide the needed execution contexts for the runnable entities of a software cluster, if the software cluster is supposed to

68 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The notion of software cluster and its purpose are described in more detail in [\[6\]](#page-12-8).

and [\[constr\\_4557\]](#page-122-2).

[\[constr\\_4559\]](#page-82-5).

<span id="page-67-0"></span>**4.7 Software Cluster**

provide such temporal and dynamic resources.

ARElement

--- 

--

**Figure 4.22: Software Cluster Overview**

In order to provide a frame at the beginning and during the system design, the elements available in the AUTOSAR Timing Extensions are used for describing the temporal and dynamic requirements and characteristics imposed on the execution environment that is needed for proper execution of the software cluster's runnable entities. The notion behind the described approach is that the execution contexts needed by possible runnable entities of a software cluster are abstracted using the elements [TimingDe](#page-81-0)[scriptionEvent](#page-81-0), [TimingDescriptionEventChain](#page-120-0), and [TimingConstraint](#page-22-3) to specify the temporal parameters of such execution contexts. The execution context is called *dispatcher* as an abstraction for a system event that occurs to activate the

The way the AUTOSAR elements are utilized is described in the remaining part of this

Since software clusters are defined during system design respectively on the AUTOSAR software system level, the system timing view ([SystemTiming](#page-28-1)) is used

69 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

for creating the corresponding timing models. This is shown in the Figure [4.23.](#page-69-1)

-

-

ARElement AtpStructureElement

System + containerIPduHeaderByteOrder: ByteOrderEnum [0..1] + ecuExtractVersion: RevisionLabelString [0..1] + pncVectorLength: PositiveInteger [0..1] + pncVectorOffset: PositiveInteger [0..1] + systemVersion: RevisionLabelString

--- 

--

section.

-

-

 -

 -

 -

+swComponentAssignment 0..\*

CpSoftwareCluster

+swCluster 0..\*

«atpSplitable,atpVariation»

«atpVariation,atpSplitable»

execution of a set of runnable entities in the target system.

AUTOSAR CP R21-11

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

<span id="page-68-0"></span>SwComponentPrototypeAssignment

 -

+rootSoftwareComposition «atpVariation,atpSplitable» 0..1

> -

!
 

«atpVariation,atpSplitable»

 -

+swComposition

0..\*

+softwareComposition

ARElement

ARElement

AtpStructureElement

System

«atpSplitable,atpVariation»

+system

<span id="page-69-1"></span>**Figure 4.23: System timing used to specify the timing for one or more software clusters**

A system timing describing the timing model for a software cluster or a group of software clusters references a system that in turn references one or more software clusters. In the latter case, the scope of the timing model is the set of referenced software clusters. Primarily, the timing model of a system timing for a software cluster contains the definition of the execution context – dispatchers – required for the proper execution

<span id="page-69-2"></span>**[constr\_4566]**{DRAFT} **[SystemTiming](#page-28-1) describing timing of software clusters and category of [System](#page-257-0)** dA [SystemTiming](#page-28-1) used to describe the timing of one or more software clusters shall reference a [System](#page-257-0) with the category set to SW\_CLUS-

As sketched in Figure [4.24](#page-70-0) a dispatcher for a software cluster is specified by a timing description event chain [TimingDescriptionEventChain](#page-120-0). The timing description event chain references two timing description events [TimingDescriptionEvent](#page-81-0)s representing the dispatcher's entry point (stimulus event of the timing description event chain) and the dispatcher's exit point (response event of the timing description event chain). The value of the first element's attribute [category](#page-242-1) is [DISPATCH\\_ENTRY\\_-](#page-82-6) [POINT](#page-82-6); and the value of the latter element's attribute [category](#page-242-1) is [DISPATCH\\_EXIT\\_-](#page-82-7) [POINT](#page-82-7). The complex timing event [TDEventComplex](#page-105-2) is used for the purpose to indicate the event that occurs when the dispatcher is entered and exited. The complex timing event is used because both timing description events are not referencing an *observable* location, like the other types of timing description events. The event occurrence expression of the complex timing event may be used to specify the particular

70 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

event supposed to occur in case of entering and exiting the dispatcher.

of the runnable entities that are later defined in the development.

TER\_SYSTEM\_DESCRIPTIONc*()*

<span id="page-69-0"></span>**4.7.1 Specifying a Dispatcher**

1

CpSoftwareCluster

+swCluster 0..\*

TimingExtension

SystemTiming

<span id="page-70-0"></span>**Figure 4.24: Specifying a Dispatcher for a Software Cluster**

The following listing [4.13](#page-70-1) shows an XML fragment that matches what is shown in Figure [4.24.](#page-70-0) It specifies a timing description event chain, and two timing description events representing the entry and exit point of this dispatcher. The former timing description event plays the role *stimulus* and the latter timing description event plays the role

**Listing 4.13: Specifying a Dispatcher for a Software Cluster**

**<STIMULUS-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/

**<RESPONSE-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ TimingExtensions/SoftwareClusterHostTiming/

SoftwareClusterHostTiming/Dispatcher10msEntry**</STIMULUS-**

SoftwareClusterHostTiming/Dispatcher10msExit**</RESPONSE-REF**

<span id="page-70-1"></span>*response* of the timing description event chain representing the dispatcher.

**<SHORT-NAME>**Dispatcher10ms**</SHORT-NAME>**

Dispatcher10ms**</SEGMENT-REF>**

**<SHORT-NAME>**Dispatcher10msEntry**</SHORT-NAME> <CATEGORY>**DISPATCH\_ENTRY\_POINT**</CATEGORY>**

**<SHORT-NAME>**Dispatcher10msExit**</SHORT-NAME> <CATEGORY>**DISPATCH\_EXIT\_POINT**</CATEGORY>**

The attribute [category](#page-242-1) of a [TimingDescriptionEvent](#page-81-0) indicates the use of this element in the context of timing models for software clusters respectively dispatchers.

71 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX> <TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX>**

**>**

The value of the attribute [category](#page-242-1) of a [TimingDescriptionEvent](#page-81-0) indicates if the timing description event represents the dispatch entry point of a dispatcher belonging to a software cluster or the dispatch exit point of a dispatcher belonging to a software cluster. The value [DISPATCH\\_ENTRY\\_POINT](#page-82-6) indicates the point in time the dispatcher is entered respectively activated. And the value [DISPATCH\\_EXIT\\_POINT](#page-82-7) indicates the point in time the dispatcher is exited respectively terminated. For more details refer to section [5](#page-80-0) and in particular constraints [\[constr\\_4559\]](#page-82-5), [\[constr\\_4561\]](#page-82-8) and [\[constr\\_4562\]](#page-82-9).

The timing parameters of a dispatcher are specified using timing constraints as described in the following. The latency timing constraint [LatencyTimingConstraint](#page-147-0) is used to specify the *maximum execution time* of a dispatcher, as shown in Figure [4.25.](#page-71-1) The type of the latency timing constraint shall be set to [REACTION](#page-51-2). The recurrence of a dispatcher is specified by the event triggering constraint [EventTriggeringCon](#page-129-2)[straint](#page-129-2), in particular the [PeriodicEventTriggering](#page-130-2), which is described later in

<span id="page-71-1"></span>**Figure 4.25: Specifying Timing Parameters of Software Clusters, in particular Dispatch-**

A latency timing constraint is imposed on a timing description event chain representing a dispatcher and the attribute [maximum](#page-147-1) specifies the maximum execution time of the dispatcher, as shown in Figure [4.26.](#page-72-0) The value of the attribute [minimum](#page-147-2) shall be set to zero (0) because it is not expected that a dispatcher *must* execute for a minimum

72 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-71-0"></span>**4.7.2 Specifying Timing Parameters of a Dispatcher**

this section.

**ers**

period of time.

<span id="page-72-0"></span>**Figure 4.26: Maximum execution time of a dispatcher**

As depicted in Figure [4.26](#page-72-0) the timing parameters of a dispatcher are specified by a latency timing constraint and periodic event triggering constraint. The latency timing constraint specifies the maximum execution time of a dispatcher within the given period

The following listing [4.14](#page-72-1) shows an XML fragment which defines a latency timing constraint of 500µs that is imposed on the timing description event chain — dispatcher defined in listing [4.13.](#page-70-1) In essence, this latency timing constraint specifies the maximum

**Listing 4.14: Specifying the maximum execution time of a dispatcher**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

<span id="page-72-2"></span>supposed to be completed before the dispatcher is started — entered — again.

The recurrence of a dispatcher is specified using the periodic event triggering constraint [PeriodicEventTriggering](#page-130-2). This timing constraint is imposed on the stimulus event — the entry point of the dispatcher — of the timing description event chain representing a dispatcher. The following listing [4.15](#page-72-2) shows an XML fragment which defines a periodic event triggering constraint that specifies a recurrence of 10ms; in other words the dispatcher is entered every 10ms. Note that the execution of a dispatcher is

**Listing 4.15: Specifying Recurrence of a dispatcher**

73 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**Dispatcher10msMaxExecutionTime**</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

TimingExtensions/SoftwareClusterHostTiming/Dispatcher10ms**<**

specified by the periodic event triggering constraint.

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**/SCOPE-REF>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

<span id="page-72-1"></span>execution time of the dispatcher to be 500µs.

**<PERIODIC-EVENT-TRIGGERING>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<MINIMUM-INTER-ARRIVAL-TIME> <CSE-CODE>**3**</CSE-CODE>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING>**

<span id="page-73-0"></span>**4.7.3 Mapping Executable Entities to a Dispatcher**

**<SHORT-NAME>**Dispatcher10msPetc**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

Eventually, the executable entities belonging to the internal behavior of atomic software components within the software clusters shall be assigned to temporal and dynamic resources that are provided by the available *host* software cluster. Since the temporal resource is either a dispatcher or a LET interval, the executable entities need to be assigned to either of them. In both cases the capabilities of the element [Execu](#page-160-0)[tionOrderConstraint](#page-160-0) are used for this purpose. To assign executable entities to LET intervals is described in section [4.6.4](#page-63-0) in detail, and assigning executable entities to a dispatcher is described in the following: An [ExecutionOrderConstraint](#page-160-0) is specified consisting of [EOCEventRef](#page-163-3)s which reference the RTE events of the executable entities that shall be assigned to the dispatcher. These [EOCEventRef](#page-163-3)s are specified as nested elements in an [EOCExecutableEntityRefGroup](#page-162-0). The [trig](#page-162-3)[geringEvent](#page-162-3) of the [EOCExecutableEntityRefGroup](#page-162-0) references the [TDEvent-](#page-105-2)

[Complex](#page-105-2) that plays the role of a dispatch entry point respectively dispatcher.

The listing [4.16](#page-73-1) shows an XML fragment which specifies that the runnable entity one (1) of application software component five (5), runnable entity one (1) of application software component two (2), runnable entity two (2) of application software component 15, runnable entity two (2) of application software component eight (8), runnable entity one (1) of application software component 13, and runnable entity three (3) of application software component nine (9) are executed in the context of the dispatcher called "Dispatcher10ms". Those runnable entities are all part of application software components that are part of the application software cluster called "SoftwareClusterA".

**Listing 4.16: Assigning executable entities to a dispatcher**

**<IGNORE-ORDER-ALLOWED>**false**</IGNORE-ORDER-ALLOWED>**

74 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**eocDispatcher10ms**</SHORT-NAME>**

<span id="page-73-1"></span>**<EXECUTION-ORDER-CONSTRAINT>**

**<IS-EVENT>**true**</IS-EVENT>**

**<ORDERED-ELEMENTS>**

**<EVENT-REF DEST=**"TD-EVENT-COMPLEX"**>**/TimingExtensions/

SoftwareClusterHostTiming/Dispatcher10msEntry**</EVENT-REF>**

**<EOC-EXECUTABLE-ENTITY-REF-GROUP>**

**<NESTED-ELEMENT-REFS>**

**REF>**

**REF>**

**REF>**

**REF>**

**REF>**

**REF>**

**<EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</NESTED-ELEMENT-REFS>**

**</EOC-EXECUTABLE-ENTITY-REF-GROUP>**

**<SHORT-NAME>**eoceergDispatcher10ms**</SHORT-NAME>**

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/ TimingExtensions/SoftwareClusterATiming/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/ TimingExtensions/SoftwareClusterATiming/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/ TimingExtensions/SoftwareClusterATiming/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/ TimingExtensions/SoftwareClusterATiming/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/ TimingExtensions/SoftwareClusterATiming/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/ TimingExtensions/SoftwareClusterATiming/

**<TRIGGERING-EVENT-REF DEST=**"TD-EVENT-COMPLEX"**>**/ TimingExtensions/SoftwareClusterHostTiming/ Dispatcher10msEntry**</TRIGGERING-EVENT-REF>**

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT13/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT02/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT05/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT08/

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT15/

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

75 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

eocDispatcher10ms/eocerRe1ASWCT05**</NESTED-ELEMENT-**

eocDispatcher10ms/eocerRe1ASWCT02**</NESTED-ELEMENT-**

eocDispatcher10ms/eocerRe2ASWCT15**</NESTED-ELEMENT-**

eocDispatcher10ms/eocerRe2ASWCT08**</NESTED-ELEMENT-**

eocDispatcher10ms/eocerRe1ASWCT13**</NESTED-ELEMENT-**

eocDispatcher10ms/eocerRe3ASWCT09**</NESTED-ELEMENT-**

**</EOC-EVENT-REF> <EOC-EVENT-REF>**

**</EOC-EVENT-REF> </ORDERED-ELEMENTS>**

<span id="page-75-0"></span>**4.7.4 Mappings between Software Clusters**

**</EXECUTION-ORDER-CONSTRAINT>**

[4.27](#page-75-2) shows these mapping elements and their relationships.

**<SHORT-NAME>**eocerRe3ASWCT09**</SHORT-NAME>**

ibASWCT09/teRe3ASWCT09**</EVENT-REF>**

An important step during the development of AUTOSAR software systems is to specify contracts between various parties that are involved in the development. To specify provided and needed temporal and dynamic resources the *software cluster mappings* are used. The purpose of these mappings are firstly to unequivocally identify a temporal and dynamic resource, and secondly to specify the software cluster providing such resources and specify the software clusters that request such resources. The Figure

ARElement

TDCpSoftwareClusterResourceMapping

0..\*

«atpVariation,atpSplitable»

Identifiable

+tdCpSoftwareClusterResourceToTdMapping

+resource 0..1

Identifiable

TDCpSoftwareClusterMappingSet

<span id="page-75-2"></span>TimingDescription

**Figure 4.27: TimingCpSoftwareClusterMapping**

<span id="page-75-1"></span>**[TPS\_TIMEX\_00066]**{DRAFT} **Purpose of [TDCpSoftwareClusterMappingSet](#page-75-3)** dThe element [TDCpSoftwareClusterMappingSet](#page-75-3) is used to gather a number of

<span id="page-75-3"></span>5

76 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+timingDescription 0..1

Identifiable

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCpSoftwareCluster

TDCpSoftwareClusterMapping

«atpVariation,atpSplitable»

0..\*

+timingDescription 0..1

software cluster mappings.c*[\(RS\\_TIMEX\\_00025\)](#page-18-5)*

*Class* **TDCpSoftwareClusterMappingSet**

ARElement CpSoftwareCluster

+tdCpSoftwareClusterToTdMapping

+requestor 0..\*

+provider 0..1

**<EVENT-REF DEST=**"TIMING-EVENT"**>**/SwComponents/ASWCT09/

AUTOSAR CP R21-11

Identifiable

CpSoftwareClusterResource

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

**Table 4.10: TDCpSoftwareClusterMappingSet**

<span id="page-76-0"></span>**[TPS\_TIMEX\_00067]**{DRAFT} **Purpose of [TDCpSoftwareClusterMapping](#page-76-1)** dThe element [TDCpSoftwareClusterMapping](#page-76-1) is used to specify a mapping between a software cluster that provides a temporal and dynamic resources and the software

*Note* This is used to specify a mapping between a software cluster that provides temporal and dynamic

<span id="page-76-2"></span>provider [CpSoftwareCluster](#page-237-0) 0..1 ref This is the software cluster that provides the temporal and

<span id="page-76-3"></span>requestor [CpSoftwareCluster](#page-237-0) \* ref This is the software cluster that requests the temporal

**Table 4.11: TDCpSoftwareClusterMapping**

77 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-76-1"></span>dynamic resource. **Tags:**atp.Status=draft

dynamic resource. **Tags:**atp.Status=draft

[TimingDescription](#page-22-2) 0..1 ref The timing description representing the temporal and

and dynamic resource. **Tags:**atp.Status=draft

Point.shortLabel

4

*Base [ARElement](#page-224-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Packageable*

*Class* **TDCpSoftwareClusterMappingSet**

atp.Status=draft

*Element*, *Referrable*

[TDCpSoftwareCluster](#page-77-1) [ResourceMapping](#page-77-1)

[TDCpSoftwareCluster](#page-76-1)

clusters that need this resource.c*[\(RS\\_TIMEX\\_00025\)](#page-18-5)*

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCpSoftwareCluster

resources and the software clusters that need these resources.

[Mapping](#page-76-1)

*Class* **TDCpSoftwareClusterMapping**

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

**Tags:**

<span id="page-76-4"></span>tdCpSoftware Cluster ResourceToTd Mapping

<span id="page-76-5"></span>tdCpSoftware ClusterToTd Mapping

timing Description

*Note* This is used to gather of classic platform software cluster mappings.

atp.recommendedPackage=TimingExtensions

<span id="page-77-3"></span>**[constr\_4563]**{DRAFT} **[TDCpSoftwareClusterMapping](#page-76-1) shall reference only dispatchers or LET intervals** dThe element [TDCpSoftwareClusterMapping](#page-76-1) shall reference as timing description either [TDEventComplex](#page-105-2) with the [category](#page-242-1) set to [DISPATCH\\_ENTRY\\_POINT](#page-82-6), or [TimingDescriptionEventChain](#page-120-0) with the [cate-](#page-242-1)

<span id="page-77-6"></span>**[constr\_4567]**{DRAFT} **Reference [provider](#page-76-2) of [TDCpSoftwareClusterMapping](#page-76-1)** dThe reference [provider](#page-76-2) of [TDCpSoftwareClusterMapping](#page-76-1) shall point to a [Cp-](#page-237-0)

<span id="page-77-7"></span>**[constr\_4568]**{DRAFT} **Reference [requestor](#page-76-3) of [TDCpSoftwareClusterMap](#page-76-1)[ping](#page-76-1)** dThe reference [requestor](#page-76-3) of [TDCpSoftwareClusterMapping](#page-76-1) shall point to

<span id="page-77-0"></span>**[TPS\_TIMEX\_00068]**{DRAFT} **Purpose of [TDCpSoftwareClusterRe](#page-77-1)[sourceMapping](#page-77-1)** dThe element [TDCpSoftwareClusterResourceMapping](#page-77-1) is used to assign an unequivocal global resource identification to a temporal and

*Note* This is used to assign an unequivocal global resource identification to a temporal and dynamic resource.

**Table 4.12: TDCpSoftwareClusterResourceMapping**

<span id="page-77-4"></span>**[constr\_4564]**{DRAFT} **[TDCpSoftwareClusterResourceMapping](#page-77-1) shall reference only dispatchers or LET intervals** dThe element [TDCpSoftwareCluster-](#page-77-1)[ResourceMapping](#page-77-1) shall reference as timing description either [TDEventComplex](#page-105-2) with the [category](#page-242-1) set to [DISPATCH\\_ENTRY\\_POINT](#page-82-6), or [TimingDescription-](#page-120-0)

<span id="page-77-5"></span>**[constr\_4565]**{DRAFT} **Consistency of [TDCpSoftwareClusterMapping](#page-76-1) and [TDCpSoftwareClusterResourceMapping](#page-77-1)** dThe timing descriptions referenced by the element [TDCpSoftwareClusterMapping](#page-76-1) and the element [TDCpSoft-](#page-77-1)

The following listing [4.17](#page-77-2) shows an XML fragment which describes that the *application* software cluster called "SoftwareClusterA" requires two temporal resources provided by the *host* software cluster called "SoftwareClusterHost". The two required temporal resources are the dispatcher called "Dispatcher10ms" and the logical execution time

78 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-77-1"></span>0..1 ref The specific resource identification assigned to the temporal and dynamic resource.

**Tags:**atp.Status=draft

dynamic resource. **Tags:**atp.Status=draft

[TimingDescription](#page-22-2) 0..1 ref The timing description representing the temporal and

a [CpSoftwareCluster](#page-237-0) which represents an application software cluster.c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCpSoftwareCluster

[SoftwareCluster](#page-237-0) which represents a host software cluster.c*()*

[gory](#page-242-1) set to [LET\\_INTERVAL](#page-121-1).c*()*

dynamic resource.c*[\(RS\\_TIMEX\\_00025\)](#page-18-5)*

*Class* **TDCpSoftwareClusterResourceMapping**

**Tags:**atp.Status=draft

resource CpSoftwareCluster

<span id="page-77-2"></span>interval called "Let5msInterval".

timing Description Resource

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

[EventChain](#page-120-0) with the [category](#page-242-1) set to [LET\\_INTERVAL](#page-121-1).c*()*

[wareClusterResourceMapping](#page-77-1) shall be consistent.c*()*

**Listing 4.17: Specifying needed temporal resources between software clusters**

**<SHORT-NAME>**AToDispatcher10msMapping**</SHORT-NAME>**

**<TIMING-DESCRIPTION-REF DEST=**"TD-EVENT-COMPLEX"**>**/ TimingExtensions/SoftwareClusterHostTiming/ Dispatcher10msEntry**</TIMING-DESCRIPTION-REF>**

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/SoftwareClusters/

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/SoftwareClusters/

**<REQUESTOR-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/SoftwareClusters

**<TIMING-DESCRIPTION-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"

**>**/TimingExtensions/SoftwareClusterHostTiming/

**<REQUESTOR-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/SoftwareClusters

**<TD-CP-SOFTWARE-CLUSTER-MAPPING-SET>**

**<TD-CP-SOFTWARE-CLUSTER-MAPPING>**

**</TD-CP-SOFTWARE-CLUSTER-MAPPING> <TD-CP-SOFTWARE-CLUSTER-MAPPING>**

**</TD-CP-SOFTWARE-CLUSTER-MAPPING>**

**</TD-CP-SOFTWARE-CLUSTER-MAPPING-SET>**

**</TD-CP-SOFTWARE-CLUSTER-TO-TD-MAPPINGS>**

**<REQUESTOR-REFS>**

**</REQUESTOR-REFS>**

**<REQUESTOR-REFS>**

**</REQUESTOR-REFS>**

<span id="page-78-0"></span>**4.7.5 Example**

nents is shown in Figure [4.28.](#page-79-0)

**<SHORT-NAME>**AtoHostMappingSet**</SHORT-NAME> <TD-CP-SOFTWARE-CLUSTER-TO-TD-MAPPINGS>**

SoftwareClusterHost**</PROVIDER-REF>**

/SoftwareClusterA**</REQUESTOR-REF>**

**<SHORT-NAME>**AToLet5msMapping**</SHORT-NAME>**

SoftwareClusterHost**</PROVIDER-REF>**

/SoftwareClusterA**</REQUESTOR-REF>**

Let5msInterval**</TIMING-DESCRIPTION-REF>**

In the given example, an AUTOSAR software system consists of eleven (11) composition software components. The composition software component *type* called "CSWCT01" plays the role of the root software composition software prototype of this system. The composition software component type contains two composition software component *prototypes* called "cSwcPt02" and "cSwcPt03". The composition software component type "CSWCPT02" contains two composition software component prototypes called "cSwcPt04" and "cSwcPt09"; and the composition software component type called "CSWCT03" contains the composition software component prototypes called "cSwcPt05 and cSwcPt06". The composition software component type called "CSWCT04" contains two composition software component prototypes called "cSwcPt07" and "cSwcPt08". And last but not least, the composition software component type called "CSWCT06" contains two composition software component prototypes called "cSwcPt10" and "cSwcPt11". The composition hierarchy of the software compo-

79 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-79-0"></span>**Figure 4.28: Example Software Cluster**

Each of the composition software component types called "CSWCT05", "CSWCT07", "CSWCT08", "CSWCT09", "CSWCT10" and "CSWCT11" contain three atomic software component prototypes. The names of these atomic software component prototypes are following the rule "aSwcPt##". The placeholder "##", representing a two digit number with leading zero, ranges from 01 to 18. For example, the composition software component type "CSWCT05" contains the three atomic software component prototypes called "aSwcPt01", "aSwcPt02" and "aSwcPt03". Any of the atomic software component types have an internal behavior and each of those internal behaviors consists of three runnable entities named "re#ASWCT##"; for example, the name "re1ASWCT05" denotes the first runnable entity of the atomic software component type five (5). An RTE Event — Timing Event — is specified for each of the runnable entities, and is

The described software system consists of two software clusters called "Software Cluster A" and "Software Cluster B". This is shown in the Figure [4.29.](#page-80-2) The software cluster A consists of the composition software components "cSwcPt04", "cSwcPt05", "cSwcPt07", "cSwcPt08" and "cSwcPt10". And the software cluster B consists of the

80 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

composition software components "cSwcPt09" and "cSwcPt11".

named as follows: "teRe#ASWCT##".

<span id="page-80-2"></span>**Figure 4.29: System consisting of two Software Clusters**

The assumption is that the temporal resources, needed by the software cluster A and software cluster B, are provided by a third software cluster representing the *host* soft-

<span id="page-80-1"></span>**[TPS\_TIMEX\_00001] Purpose of [TimingDescriptionEvent](#page-81-0)** dThe element [Tim](#page-81-0)[ingDescriptionEvent](#page-81-0) and its specializations are used to describe the occurrences of an event which are observed at a specific location in a system during runtime re-

For example, this can be the start of a [RunnableEntity](#page-248-0) or storing a frame in the

An overview of the different event types is given in Figure [5.1.](#page-81-1) These are described in

81 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ware cluster.

<span id="page-80-0"></span>**5 Timing Description Events**

hardware buffer of a communication controller.

more detail in the following.

spectively the operation of the system.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

+occurrenceExpression

0..1

TimingDescriptionEvent

TimingDescription

Identifiable

TDEventVfb TDEventCom TDEventBswInternalBehavior TDEventBsw

*Note* A timing event is the abstract representation of a specific system behavior – that can be observed at

*Subclasses [TDEventBsw](#page-258-0)*, [TDEventBswInternalBehavior,](#page-101-2) *[TDEventCom](#page-95-0)*, [TDEventComplex,](#page-105-2) *[TDEventSwc](#page-91-3)*, *[TDEvent](#page-84-2)*

**Table 5.1: TimingDescriptionEvent**

Table [5.2](#page-81-2) lists all allowed values of the attribute [category](#page-242-1) of the [TimingDescrip-](#page-81-0)

empty No specific semantics is imposed on the [TimingDescription-](#page-81-0)

STANDARD No specific semantics is imposed on the [TimingDescription-](#page-81-0)

[LET\\_RELEASE](#page-82-1) The [TimingDescriptionEvent](#page-81-0) marks the *release point* of a

[LET\\_TERMINATE](#page-82-2) The [TimingDescriptionEvent](#page-81-0) marks the *terminate point* of

[DISPATCH\\_ENTRY\\_POINT](#page-82-6) The [TimingDescriptionEvent](#page-81-0) marks the *dispatcher entry*

82 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[Event](#page-81-0). It indicates the standard behavior.

[Event](#page-81-0). It indicates the standard behavior.

runtime – in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on the system, and the level of abstraction

In order to avoid confusion with existing event descriptions in the AUTOSAR templates the timing specific

0..1 aggr The occurrence expression for this event.

*point* of a timing description event chain describing a dispatcher associated with a software cluster. Refer to section [4.7](#page-67-0) for more

<span id="page-81-0"></span>**Figure 5.1: Overview of the different types of timing events**

<span id="page-81-1"></span>TDEventSwc TDEventComplex

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-22-2)*

LET interval.

a LET interval.

details.

different types of events are defined.

event types use the prefix TD.

*Attribute Type Mult. Kind Note*

[tionEvent](#page-81-0) and describes the corresponding semantics.

[TDEventOccurrence](#page-112-0) [Expression](#page-112-0)

<span id="page-81-2"></span>*Category Description*

*Class TimingDescriptionEvent* (abstract)

*[Vfb](#page-84-2)*

occurrence Expression AUTOSAR CP R21-11

TDEventOccurrenceExpression

[DISPATCH\\_EXIT\\_POINT](#page-82-7) The [TimingDescriptionEvent](#page-81-0) marks the *dispatcher exit*

**Table 5.2: Categories of [TimingDescriptionEvent](#page-81-0)**

The value of the attribute [category](#page-242-1) of a [TimingDescriptionEvent](#page-81-0) indicates if the timing description event represents the release point of a LET interval or the terminate point of a LET interval. The value [LET\\_RELEASE](#page-82-1) indicates the point in time the LET interval is released respectively started. And the value [LET\\_TERMINATE](#page-82-2) indicates the

<span id="page-82-0"></span>**[TPS\_TIMEX\_00056] Attribute [category](#page-242-1) used in context of [TimingDescrip](#page-81-0)[tionEvent](#page-81-0) and LET** dThe attribute [category](#page-242-1) is used to indicate that the timing description event represents the release point of a LET interval or the terminate point of

<span id="page-82-5"></span>**[constr\_4559] [category](#page-242-1) of [TimingDescriptionEvent](#page-81-0) shall not be extended** dIn contrast to the general rule that [category](#page-242-1) can be extended by user-specific values it is not allowed to extend the meaning of the attribute [category](#page-242-1) of meta-class [Tim-](#page-81-0)

<span id="page-82-3"></span>**[constr\_4555] Usage of the category value [LET\\_RELEASE](#page-82-1) in [TimingDescrip](#page-81-0)[tionEvent](#page-81-0)** dThe value [LET\\_RELEASE](#page-82-1) of the attribute [category](#page-242-1) of a [TimingDe](#page-81-0)[scriptionEvent](#page-81-0) shall be set if and only if the timing description event plays the role of a stimulus event and the corresponding timing description event chain, referencing

<span id="page-82-4"></span>**[constr\_4556] Usage of the category value [LET\\_TERMINATE](#page-82-2) in [TimingDescrip](#page-81-0)[tionEvent](#page-81-0)** dThe value [LET\\_TERMINATE](#page-82-2) of the attribute [category](#page-242-1) of a [TimingDe](#page-81-0)[scriptionEvent](#page-81-0) shall be set if and only if the timing description event plays the role of a response event and the corresponding timing description event chain, referencing

<span id="page-82-6"></span>The value of the attribute [category](#page-242-1) of a [TimingDescriptionEvent](#page-81-0) indicates if the timing description represents the entry point or the exit point point of a dispatcher. The value [DISPATCH\\_ENTRY\\_POINT](#page-82-6) indicates the point in time the dispatcher is entered. And the value [DISPATCH\\_EXIT\\_POINT](#page-82-7) indicates the point in time the dispatcher is

<span id="page-82-8"></span>**[constr\_4561]**{DRAFT} **Usage of the category value [DISPATCH\\_ENTRY\\_POINT](#page-82-6) in [TimingDescriptionEvent](#page-81-0)** dThe value [DISPATCH\\_ENTRY\\_POINT](#page-82-6) of the attribute [category](#page-242-1) of a [TimingDescriptionEvent](#page-81-0) shall be set if and only if the timing description event plays the role of a stimulus event and the corresponding timing description event chain, referencing this timing description event, represents a dispatcher in

<span id="page-82-9"></span>**[constr\_4562]**{DRAFT} **Usage of the category value [DISPATCH\\_EXIT\\_POINT](#page-82-7) in [TimingDescriptionEvent](#page-81-0)** dThe value [DISPATCH\\_EXIT\\_POINT](#page-82-7) of the attribute

83 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-82-2"></span><span id="page-82-1"></span>details.

point in time the LET interval is terminated respectively stopped.

this timing description event, plays the role of a LET interval.c*()*

this timing description event, plays the role of a LET interval.c*()*

the context of describing timing of a software cluster.c*()*

a LET interval.c*[\(RS\\_TIMEX\\_00022\)](#page-18-4)*

[ingDescriptionEvent](#page-81-0).c*()*

<span id="page-82-7"></span>exited.

*point* of a timing description event chain describing a dispatcher associated with a software cluster. Refer to section [4.7](#page-67-0) for more

[category](#page-242-1) of a [TimingDescriptionEvent](#page-81-0) shall be set if and only if the timing description event plays the role of a response event and the corresponding timing description event chain, referencing this timing description event, represents a dispatcher

Also note that information regarding the occurrence of a [TimingDescriptionEvent](#page-81-0)

<span id="page-83-1"></span>**[TPS\_TIMEX\_00016] Purpose of [TDEventVfb](#page-84-2)** dThe element [TDEventVfb](#page-84-2) and its specializations are used to describe the occurrences of an event which are observed

> TimingDescription TimingDescriptionEvent

> > TDEventVfb

TDEventVariableDataPrototype TDEventOperation TDEventModeDeclaration TDEventTrigger

**Figure 5.2: VFB events**

84 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TDEventVfbPort + isExternal: Boolean TDEventVfbReference AtpBlueprintable

AtpPrototype PortPrototype

+port 0..1

in the context of describing timing of a software cluster.c*()*

at a specific location in the VFB view.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

Events related to the VFB can be used during the specification of:

<span id="page-83-0"></span>**5.1 Timing Events Related to the VFB**

+referencedTDEventVfb

1

is described separately in section [7.1.](#page-129-0)

• [VfbTiming](#page-26-0) [3.2](#page-24-0)

• [SwcTiming](#page-27-0) [3.3](#page-26-1)

• [EcuTiming](#page-32-2) [3.6](#page-31-0)

• [SystemTiming](#page-28-1) [3.4](#page-27-1)

**InstanceRef implemented by:**[ComponentInComposition](#page-235-0)

related to hardware I/O, like physical sensors and actuators, at Virtual Functional Bus (VFB) level.

*Class TDEventVfb* (abstract)

component [SwComponent](#page-252-1)

*[00019\)](#page-18-6)*

portPrototype Blueprint

<span id="page-84-2"></span>Events::TDEventVfb

*Subclasses [TDEventVfbPort](#page-84-3)*, [TDEventVfbReference](#page-85-1)

[Prototype](#page-252-1)

*Class TDEventVfbPort* (abstract)

level.

<span id="page-84-3"></span>Events::TDEventVfb

*[DescriptionEvent](#page-81-0)*

sary to specify the attribute [isExternal](#page-84-4).

corresponding hardware I/O.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events at Virtual Functional Bus (VFB) level.

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-22-2)*, *[TimingDescriptionEvent](#page-81-0)*

**Table 5.3: TDEventVfb**

<span id="page-84-0"></span>**[TPS\_TIMEX\_00042] Purpose of [TDEventVfbPort](#page-84-3)** dThe element [TDEventVfb-](#page-84-3)[Port](#page-84-3) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the VFB view.c*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_-](#page-18-6)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe specific timing event types at Virtual Functional Bus (VFB)

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-84-2)*, *[TimingDescription](#page-22-2)*, *[Timing](#page-81-0)*

<span id="page-84-4"></span>isExternal [Boolean](#page-226-0) 1 attr This attribute is used to refer to external events that are

**Table 5.4: TDEventVfbPort**

In order to support the description of timing events for hardware I/O already at VFBlevel (e.g. in order to refer to the point in time where data is generated by a physical sensor) without having the need to specify the concrete sensor hardware, it is neces-

If for a timing event of type [TDEventVfbPort](#page-84-3) the attribute is set to "TRUE", then the timing event refers to the point in time where the data is generated/processed by the

If the attribute is set to "FALSE", then the timing event refers to the point in time where

<span id="page-84-1"></span>**[TPS\_TIMEX\_00043] Purpose of [TDEventVfbReference](#page-85-1)** dThe element [TDE](#page-85-1)[ventVfbReference](#page-85-1) is used to reference timing description events already specified

85 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

the data enters or leaves the respective port of the component at VFB-level.

[PortPrototypeBlueprint](#page-245-1) 0..1 ref The PortPrototypeBlueprint is the scope of the timing event.

*Subclasses* [TDEventModeDeclaration,](#page-88-0) [TDEventOperation,](#page-87-0) [TDEventTrigger,](#page-90-0) [TDEventVariableDataPrototype](#page-85-2)

port [PortPrototype](#page-244-0) 0..1 ref The port scope of the timing event.

0..1 iref The context for the scope of this timing event.

[InstanceRef](#page-235-0)

«enumeration» TDEventVariableDataPrototypeTypeEnum

 variableDataPrototypeSent variableDataPrototypeReceived

AtpBlueprintable AtpPrototype PortPrototype

in other timing views. In other words, it enables one to re-use existing timing models.c

*Note* This is used to reference timing description events related to the Virtual Functional Bus (VFB) view which

[TDEventVfb](#page-84-2) 1 ref The referenced timing description event.

**Table 5.5: TDEventVfbReference**

<span id="page-85-0"></span>**[TPS\_TIMEX\_00017] [TDEventVariableDataPrototype](#page-85-2) specifies events observable at sender/receiver ports** dThe element [TDEventVariableDataProto](#page-85-2)[type](#page-85-2) is used to specify events, namely the receipt and sending of veriable data prototypes, observable at required and provided sender/receiver ports.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

> +port 0..1

<span id="page-85-2"></span>**Figure 5.3: Variable Data Prototype**

5

86 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to sender-receiver communication at VFB level. *Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-84-2)*, *[TDEventVfbPort](#page-84-3)*, *[Timing](#page-22-2)*

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-84-2)*, *[TimingDescription](#page-22-2)*, *[Timing](#page-81-0)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00019\)](#page-18-6)*

<span id="page-85-1"></span>Events::TDEventVfb

*[DescriptionEvent](#page-81-0)*

are specified in other timing views.

*Attribute Type Mult. Kind Note*

TDEventVariableDataPrototype + tdEventVariableDataPrototypeType: TDEventVariableDataPrototypeTypeEnum

TDEventVfbPort + isExternal: Boolean

> AutosarDataPrototype VariableDataPrototype

Events::TDEventVfb::VariableDataPrototype

*[Description](#page-22-2)*, *[TimingDescriptionEvent](#page-81-0) Attribute Type Mult. Kind Note*

+dataElement 1

*Class* **TDEventVariableDataPrototype**

TimingDescriptionEvent TDEventVfb

*Class* **TDEventVfbReference**

referenced TDEventVfb

4

**Table 5.6: TDEventVariableDataPrototype**

available in the related communication buffer (of the RTE) for the receiving SWC.

**Table 5.7: TDEventVariableDataPrototypeTypeEnum**

<span id="page-86-0"></span>**[TPS\_TIMEX\_00018] [TDEventOperation](#page-87-0) specifies events observable at client/server ports.** dThe element [TDEventOperation](#page-87-0) is used to specify events, namely the invokation of operations and their completion, observable at required and provided

87 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventVariableDataPrototype

Events::TDEventVfb::VariableDataPrototype

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

<span id="page-86-1"></span>1 attr The specific type of this timing event.

A point in time where the referenced variable data prototype has been successfully transmitted and is

A point in time where the referenced variable data prototype has been successfully sent out by the sending SWC, so that it is available in the related communication buffer (of the RTE) for transmission.

dataElement [VariableDataPrototype](#page-260-1) 1 ref The referenced VariableDataPrototype

*Class* **TDEventVariableDataPrototype**

*Literal Description*

[TDEventVariableData](#page-86-1) [PrototypeTypeEnum](#page-86-1)

*Enumeration* **TDEventVariableDataPrototypeTypeEnum**

client/server ports.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

tdEventVariable DataPrototype Type

variableData PrototypeReceived

variableData PrototypeSent

«enumeration» TDEventOperationTypeEnum

 operationCalled operationCallReceived operationCallResponseSent operationCallResponseReceived

AtpBlueprintable AtpPrototype PortPrototype

+port

0..1

TimingDescriptionEvent TDEventVfb

TDEventOperation + tdEventOperationType: TDEventOperationTypeEnum

TDEventVfbPort

+ isExternal: Boolean

ClientServerOperation + diagArgIntegrity: Boolean [0..1]

Events::TDEventVfb::Operation

[TDEventOperationType](#page-87-1)

[Enum](#page-87-1)

*Literal Description*

*Enumeration* **TDEventOperationTypeEnum**

*[Description](#page-22-2)*, *[TimingDescriptionEvent](#page-81-0) Attribute Type Mult. Kind Note*

Events::TDEventVfb::Operation

**Tags:**atp.EnumerationLiteralIndex=0

operation [ClientServerOperation](#page-234-0) 1 ref The referenced operation.

*Note* This is used to describe the specific event type of a TDEventOperation.

operationCalled A point in time where the referenced operation is called by the client SWC.

+operation 1

*Class* **TDEventOperation**

tdEvent OperationType AtpStructureElement

Identifiable

<span id="page-87-0"></span>**Figure 5.4: Operation**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to client-server communication at VFB level.

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-84-2)*, *[TDEventVfbPort](#page-84-3)*, *[Timing](#page-22-2)*

<span id="page-87-1"></span>**Table 5.8: TDEventOperation**

5

88 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

1 attr The specific type of this timing event.

«enumeration» TDEventModeDeclarationTypeEnum modeDeclarationSwitchInitiated modeDeclarationSwitchCompleted

4

**Table 5.9: TDEventOperationTypeEnum**

<span id="page-88-1"></span>**[TPS\_TIMEX\_00019] [TDEventModeDeclaration](#page-88-0) specifies events observable at mode ports.** dThe element [TDEventModeDeclaration](#page-88-0) is used to specify events, namely initiation and propagation of mode changes, observable at required and pro-

+port

0..1

A point in time where the call of the referenced operation is received by the server SWC.

A point in time where the client SWC has received the response of the referenced operation call.

A point in time where the server SWC has terminated with the execution of the referenced operation,

AtpBlueprintable AtpPrototype PortPrototype

*Enumeration* **TDEventOperationTypeEnum**

vided mode ports.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

TimingDescriptionEvent TDEventVfb

TDEventModeDeclaration + tdEventModeDeclarationType: TDEventModeDeclarationTypeEnum

TDEventVfbPort

+ isExternal: Boolean

ModeDeclarationGroupPrototype

Events::TDEventVfb::ModeDeclaration

*[Description](#page-22-2)*, *[TimingDescriptionEvent](#page-81-0) Attribute Type Mult. Kind Note*

+modeDeclaration 1

*Class* **TDEventModeDeclaration**

AtpPrototype

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to mode switch communication at VFB level.

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-84-2)*, *[TDEventVfbPort](#page-84-3)*, *[Timing](#page-22-2)*

5

89 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-88-0"></span>**Figure 5.5: Mode Declaration**

and has sent out a response. **Tags:**atp.EnumerationLiteralIndex=3

operationCall Received

operationCall ResponseReceived

operationCall ResponseSent

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the referenced ModeDeclaration.

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the referenced ModeDeclaration.

1 ref The referenced mode declaration group prototype.

<span id="page-89-1"></span>1 attr The specific type of this timing event.

4

**Table 5.10: TDEventModeDeclaration**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

**Table 5.11: TDEventModeDeclarationTypeEnum**

<span id="page-89-0"></span>**[TPS\_TIMEX\_00039] [TDEventTrigger](#page-90-0) specifies events observable at trigger ports** dThe element [TDEventTrigger](#page-90-0) is used to specify events, namely the activation and release of triggers, observable at required and provided trigger ports.c*[\(RS\\_-](#page-16-2)*

90 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **TDEventModeDeclaration**

Prototype

*Literal Description*

[TDEventMode](#page-89-1) [DeclarationTypeEnum](#page-89-1)

ModeDeclarationGroup

*Enumeration* **TDEventModeDeclarationTypeEnum**

completed.

initiated.

*[TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00018\)](#page-18-7)*

Events::TDEventVfb::ModeDeclaration

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Note* This is used to describe the specific event type of a TDEventModeDeclaration

entryMode Declaration

exitMode Declaration

mode Declaration

tdEventMode DeclarationType

modeDeclaration SwitchCompleted

modeDeclaration SwitchInitiated

«enumeration» TDEventTriggerTypeEnum

 triggerReleased triggerActivated

AtpBlueprintable AtpPrototype PortPrototype

+port

0..1

<span id="page-90-0"></span>**Figure 5.6: Trigger**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-84-2)*, *[TDEventVfbPort](#page-84-3)*, *[Timing](#page-22-2)*

trigger Trigger 1 ref The trigger which is provided (released) or required

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

triggerActivated A point in time where the referenced trigger has been successfully released and is activating

triggerReleased A point in time where the referenced trigger has been successfully released by the emitting SW-C.

**Table 5.13: TDEventTriggerTypeEnum**

91 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-90-1"></span>**Table 5.12: TDEventTrigger**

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

[TDEventTriggerType](#page-90-1)

[Enum](#page-90-1)

*Enumeration* **TDEventTriggerTypeEnum**

*Literal Description*

*[Description](#page-22-2)*, *[TimingDescriptionEvent](#page-81-0) Attribute Type Mult. Kind Note*

Events::TDEventVfb::Trigger

*Note* This is used to describe the specific event type of a TDEventTrigger.

runnable entities of the receiving SW-C. **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Class* **TDEventTrigger**

tdEventTrigger Type

TimingDescriptionEvent TDEventVfb

<span id="page-91-0"></span>**5.2 Timing Events Related to SwcInternalBehavior**

*[TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00019,](#page-18-6) [RS\\_TIMEX\\_00020\)](#page-18-8)*

<span id="page-91-3"></span>Events::TDEventSwcInternalBehavior

*Attribute Type Mult. Kind Note*

*Subclasses* [TDEventSwcInternalBehavior,](#page-92-0) [TDEventSwcInternalBehaviorReference](#page-93-2)

*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00019,](#page-18-6) [RS\\_TIMEX\\_00020\)](#page-18-8)*

*Class TDEventSwc* (abstract)

component [SwComponent](#page-252-1)

• [SwcTiming](#page-27-0) [3.3](#page-26-1)

• [EcuTiming](#page-32-2) [3.6](#page-31-0)

• [SystemTiming](#page-28-1) [3.4](#page-27-1)

[Prototype](#page-252-1)

<span id="page-91-2"></span>**[TPS\_TIMEX\_00044] Purpose of [TDEventSwc](#page-91-3)** dThe element [TDEventSwc](#page-91-3) is used to specify events, namely the activation, start, termination of runnable entities, as well as variable accesses, which are observable in the Software Component view.c*[\(RS\\_-](#page-16-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events at Software Component (SW-C) level.

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-22-2)*, *[TimingDescriptionEvent](#page-81-0)*

**Table 5.14: TDEventSwc**

<span id="page-91-1"></span>**[TPS\_TIMEX\_00020] [TDEventSwcInternalBehavior](#page-92-0) specifies observable events of runnable entities** dThe element [TDEventSwcInternalBehavior](#page-92-0) is used to specify events, namely the activation, start, termination of runnable entities, as well as variable accesses, which are observable in the Software Component view.c

Events related to [SwcInternalBehavior](#page-253-0) can be used during the specification of:

92 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1 iref The context for the scope of this timing event.

[InstanceRef](#page-235-0)

**InstanceRef implemented by:**[ComponentInComposition](#page-235-0)

«enumeration» TDEventSwcInternalBehaviorTypeEnum

> AbstractAccessPoint AtpStructureElement Identifiable

VariableAccess

+variableAccess 0..1

 runnableEntityActivated runnableEntityStarted runnableEntityTerminated runnableEntityVariableAccess

AtpInstanceRef

TDEventSwcInternalBehavior

«atpVariation,atpSplitable»

<span id="page-92-0"></span>«atpVariation,atpSplitable»

1 attr The specific type of this timing event.

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +dataReceivePointByArgument

«atpVariation,atpSplitable» +dataReceivePointByValue

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+writtenLocalVariable

+dataSendPoint

+readLocalVariable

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

+ tdEventSwcInternalBehaviorType: TDEventSwcInternalBehaviorTypeEnum

AtpStructureElement ExecutableEntity RunnableEntity

**Figure 5.7: Event of type "SwcInternalBehavior"**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

runnable [RunnableEntity](#page-248-0) 1 ref The scope of this timing event.

*Note* This is used to describe timing events related to the SwcInternalBehavior of an AtomicSwComponent

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventSwc](#page-91-3)*, *[TimingDescription](#page-22-2)*, *[Timing](#page-81-0)*

5

93 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+runnable 1

+component 0..1

TimingDescription TimingDescriptionEvent

TDEventSwc

TDEventSwcInternalBehaviorReference

*Class* **TDEventSwcInternalBehavior**

*[DescriptionEvent](#page-81-0)*

<span id="page-92-1"></span>[TDEventSwcInternal](#page-93-0) [BehaviorTypeEnum](#page-93-0)

Type.

tdEventSwc Internal BehaviorType Events::TDEventSwcInternalBehavior

*Attribute Type Mult. Kind Note*

1

+referencedTDEventSwc

<span id="page-93-0"></span>4

**Table 5.15: TDEventSwcInternalBehavior**

A point in time where the associated RunnableEntity has been activated, which means that it has

A point in time where the associated RunnableEntity has entered the state "started" after its

A point in time where the associated RunnableEntity has terminated and entered the state

**Table 5.16: TDEventSwcInternalBehaviorTypeEnum**

<span id="page-93-3"></span>**[constr\_4510] Specifying references to [RunnableEntity](#page-248-0) and [VariableAccess](#page-259-2)** dA [RunnableEntity](#page-248-0) and [VariableAccess](#page-259-2) shall be referenced at the same time if and only if the value of [tdEventSwcInternalBehaviorType](#page-92-1) is "runnableEntity-

<span id="page-93-4"></span>**[constr\_4511] Validity of referencing [RunnableEntity](#page-248-0)** dA [RunnableEntity](#page-248-0) shall be referenced if and only if the value of [tdEventSwcInternalBehaviorType](#page-92-1) is "runnableEntityActivated", "runnableEntityStarted", "runnableEntityTerminated", or

<span id="page-93-5"></span>**[constr\_4512] Validity of referencing [VariableAccess](#page-259-2)** dA [VariableAccess](#page-259-2) shall be referenced if and only if the value of [tdEventSwcInternalBehaviorType](#page-92-1) is

<span id="page-93-1"></span>**[TPS\_TIMEX\_00045] Purpose of [TDEventSwcInternalBehaviorReference](#page-93-2)** dThe element [TDEventSwcInternalBehaviorReference](#page-93-2) is used to reference timing description events already specified in other timing views. In other words, it enables

one to re-use existing timing models.c*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00019\)](#page-18-6)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to reference timing description events related to the Software Component (SW-C) view

<span id="page-93-2"></span>5

94 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventSwcInternalBehavior.

A point in time where the associated variable is accessed.

VariableAccess". These two references are not mutual exclusive.c*()*

variableAccess [VariableAccess](#page-259-2) 0..1 ref The scope of this timing event.

*Class* **TDEventSwcInternalBehavior**

*Literal Description*

runnableEntity Activated

runnableEntity Started

runnableEntity Terminated

runnableEntity VariableAccess

*Enumeration* **TDEventSwcInternalBehaviorTypeEnum**

activation.

"suspended".

"runnableEntityVariableAccess".c*()*

"runnableEntityVariableAccess".c*()*

*Class* **TDEventSwcInternalBehaviorReference**

Events::TDEventSwcInternalBehavior

which are specified in other timing views.

Events::TDEventSwcInternalBehavior

entered the state "to be started". **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=3

4

[TDEventSwc](#page-91-3) 1 ref The referenced timing description event.

**Table 5.17: TDEventSwcInternalBehaviorReference**

<span id="page-94-1"></span>**[TPS\_TIMEX\_00021] Purpose of [TDEventCom](#page-95-0)** dThe element [TDEventCom](#page-95-0) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the System view, in particular any event related to communica-

95 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventSwc](#page-91-3)*, *[TimingDescription](#page-22-2)*, *[Timing](#page-81-0)*

*Class* **TDEventSwcInternalBehaviorReference**

*Attribute Type Mult. Kind Note*

<span id="page-94-0"></span>**5.3 Timing Events Related to Bus Communication**

Events related to communication can be used during the specification of:

*[DescriptionEvent](#page-81-0)*

tions.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

• [SystemTiming](#page-28-1) [3.3](#page-26-1)

• [EcuTiming](#page-32-2) [3.6](#page-31-0)

referenced TDEventSwc

EcuInstance

TimingDescription TimingDescriptionEvent

TDEventISignal + tdEventType: TDEventISignalTypeEnum

> «enumeration» TDEventISignalTypeEnum iSignalSentToCOM iSignalAvailableForRTE

FibexElement ISignal

+iSignal 1

1+physicalChannel

TDEventCom

TDEventIPdu + tdEventType: TDEventIPduTypeEnum

> TDEventFrame + tdEventType: TDEventFrameTypeEnum

> > «enumeration» TDEventFrameTypeEnum frameQueuedForTransmission frameTransmittedOnBus frameReceivedByIf

> > > CommunicationCluster FlexrayCluster

+frCluster 1

optional, because the EcuInstance can not be defined for

events of type TDEventCycleStart.

TDEventFrClusterCycleStart

+ecuInstance 0..1

FibexElement Frame

+managedPhysicalChannel 0..\*

«enumeration» TDEventIPduTypeEnum iPduSentToIf iPduReceivedByCOM

Pdu

+iPdu 1 +frame 1

Identifiable

<span id="page-95-0"></span>**Figure 5.8: Events regarding communication**

*Note* This is the abstract parent class to describe timing events related to communication including the physical

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-22-2)*, *[TimingDescriptionEvent](#page-81-0)*

ecuInstance EcuInstance 0..1 ref The ECU context for a particular timing event. The link is

**Table 5.18: TDEventCom**

96 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+physicalChannel 1

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Subclasses [TDEventCycleStart](#page-100-2)*, [TDEventFrame,](#page-97-1) [TDEventFrameEthernet,](#page-98-0) [TDEventIPdu,](#page-96-2) [TDEventISignal](#page-96-3)

IPdu

PhysicalChannel

Events::TDEventCom

*Attribute Type Mult. Kind Note*

+physicalChannel 1

*Class TDEventCom* (abstract)

layer.

AUTOSAR CP R21-11

TDEventCycleStart + cycleRepetition: Integer

TDEventTTCanCycleStart

AbstractCanCluster TtcanCluster

+ttCanCluster 1

FibexElement

<span id="page-96-0"></span>**[TPS\_TIMEX\_00022] [TDEventISignal](#page-96-3) specifies events related to the exchange of I-Signals** dThe element [TDEventISignal](#page-96-3) is used to specify events, namely the exchange of I-Signals, observable between the RTE and the AUTOSAR Com.c*[\(RS\\_-](#page-16-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

iSignal ISignal 1 ref The scope of this timing event.

*Note* This is used to describe the specific event type of a TDEventISignal.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Note* This is used to describe timing events related to the exchange of I-Signals between COM and RTE. *Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-95-0)*, *[TimingDescription](#page-22-2)*, *[Timing](#page-81-0)*

<span id="page-96-4"></span>**Table 5.19: TDEventISignal**

RTE and the corresponding Rx Indication callout is generated (if configured).

**Table 5.20: TDEventISignalTypeEnum**

<span id="page-96-1"></span>**[TPS\_TIMEX\_00023] [TDEventIPdu](#page-96-2) specifies events related to the exchange of I-PDUs** dThe element [TDEventIPdu](#page-96-2) is used to specify events, namely the exchange of I-PDUs, observable between the bus specific BSW modules (CANbus, FlexRay, LIN)

*Note* This is used to describe timing events related to the exchange of I-PDUs between the bus specific (Flex

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-95-0)*, *[TimingDescription](#page-22-2)*, *[Timing](#page-81-0)*

5

97 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

PhysicalChannel 1 ref The PhysicalChannel on which the IPdu is transmitted.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

Ray / CAN / LIN) Interface BSW module and COM.

iPdu IPdu 1 ref The scope of this timing event.

iSignalSentToCOM A point in time, where a transmission request call is issued by the RTE on a named COM signal / signal group and the new value is stored to the carrier COM I-PDU buffer.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

PhysicalChannel 1 ref The PhysicalChannel on which the ISignal is transmitted.

A point in time, where the COM module makes the contained signal / signal group available for the

1 attr The specific type of this timing event.

*[TIMEX\\_00001\)](#page-16-2)*

physical Channel

*Class* **TDEventISignal**

tdEventType [TDEventISignalType](#page-96-4) [Enum](#page-96-4)

*Literal Description*

*Class* **TDEventIPdu**

iSignalAvailableFor

RTE

physical Channel

*Enumeration* **TDEventISignalTypeEnum**

<span id="page-96-3"></span>Events::TDEventCom

*Attribute Type Mult. Kind Note*

Events::TDEventCom

and the AUTOSAR Com.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

<span id="page-96-2"></span>Events::TDEventCom

*[DescriptionEvent](#page-81-0)*

*Attribute Type Mult. Kind Note*

*[DescriptionEvent](#page-81-0)*

4

<span id="page-97-2"></span>**Table 5.21: TDEventIPdu**

A point in time where the received frame is processed by the corresponding (FlexRay / CAN / LIN) Interface BSW module, routed through the PDUR and the contained PDUs are pushed to the COM

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

iPduSentToIf A point in time where the carrier COM I-PDU is routed through the PDUR and is pushed to the bus

**Table 5.22: TDEventIPduTypeEnum**

<span id="page-97-0"></span>**[TPS\_TIMEX\_00024] [TDEventFrame](#page-97-1) specifies events related to the exchange of network frames** dThe element [TDEventFrame](#page-97-1) is used to specify events, namely the exchange of Frames, observable between the communication controller and the bus specific BSW modules (CANbus, FlexRay, LIN) and observable at the physical layer.c

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

frame Frame 1 ref The scope of this timing event.

*Note* This is used to describe the specific event type of a TDEventFrame.

*Note* This is used to describe timing events related to the exchange of frames between the communication controller and the bus specific (FlexRay / CAN / LIN) Interface BSW module. *Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-95-0)*, *[TimingDescription](#page-22-2)*, *[Timing](#page-81-0)*

<span id="page-97-3"></span>**Table 5.23: TDEventFrame**

5

98 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

PhysicalChannel 1 ref The PhysicalChannel on which the Frame is transmitted.

1 attr The specific type of this timing event.

tdEventType [TDEventIPduTypeEnum](#page-97-2) 1 attr The specific type of this timing event.

*Class* **TDEventIPdu**

*Literal Description*

iPduReceivedBy

*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

physical Channel

*Class* **TDEventFrame**

tdEventType [TDEventFrameType](#page-97-3) [Enum](#page-97-3)

*Literal Description*

*Enumeration* **TDEventFrameTypeEnum**

<span id="page-97-1"></span>Events::TDEventCom

*[DescriptionEvent](#page-81-0)*

*Attribute Type Mult. Kind Note*

Events::TDEventCom

COM

*Enumeration* **TDEventIPduTypeEnum**

module.

Events::TDEventCom

*Note* This is used to describe the specific event type of a TDEventIPdu.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

specific (FlexRay / CAN / LIN) Interface BSW module.

TDHeaderIdRange

PduTriggering

StaticSocketConnection + tcpConnectTimeout: TimeValue [0..1] + tcpRole: TcpRoleEnum [0..1]

+ maxHeaderId: Integer + minHeaderId: Integer

4

frameReceivedByIf A point in time where the frame is pushed from the subscriber's communication controller to the

**Table 5.24: TDEventFrameTypeEnum**

corresponding (FlexRay / CAN / LIN) Interface BSW module.

communication controller receives the frame from the bus.

A point in time where the frame containing the named signal / I-PDU is queued for transmission within

A point in time where the transmission of the frame completes successfully, and the subscriber's

+tdPduTriggeringFilter

+staticSocketConnection

+tdHeaderIdFilter

**Figure 5.9: Events regarding Ethernet communication**

<span id="page-98-1"></span>**[TPS\_TIMEX\_00052] [TDEventFrameEthernet](#page-98-0) specifies events related to the exchange of Ethernet frames** dThe element [TDEventFrameEthernet](#page-98-0) is used to specify events, namely the exchange of Ethernet frames, observable between the Ethernet communication controller and the Ethernet specific BSW modules, as well as observ-

<span id="page-98-0"></span>5

99 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

0..\*

0..1

0..\*

*Enumeration* **TDEventFrameTypeEnum**

TDEventFrameEthernet + tdEventType: TDEventFrameEthernetTypeEnum

«enumeration» TDEventFrameEthernetTypeEnum

frameEthernetQueuedForTransmission

 frameEthernetSentOnBus frameEthernetReceivedOnBus frameEthernetReceivedByIf

the related Communication Driver. **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

TDEventCom

able at the physical layer.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

Events::TDEventCom

*Class* **TDEventFrameEthernet**

frameQueuedFor Transmission

frameTransmitted

OnBus

AUTOSAR CP R21-11

Identifiable

Identifiable

Physical Data Units (PDU) are transmitted or received

identifiers that if contained in the Ethernet frame let the

4

*Note* This is used to describe timing description events related to the exchange of Ethernet frames between an Ethernet communication controller and the BSW Ethernet interface and driver module. *Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-95-0)*, *[TimingDescription](#page-22-2)*, *[Timing](#page-81-0)*

tdHeaderIdFilter [TDHeaderIdRange](#page-99-1) \* aggr Specifies the header identifier or a range of header

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventFrameEthernet.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=3

packet has been received.

packet has been sent.

Events::TDEventCom

*Attribute Type Mult. Kind Note*

to the BSW Ethernet communication interface.

within the corresponding Ethernet Communication Driver.

**Table 5.25: TDEventFrameEthernet**

StaticSocketConnection 0..1 ref Specifies the SocketConnection by the means of which

PduTriggering \* ref Specifies the PDU that if contained in the Ethernet frame

A point in time where the Ethernet frame containing the specified PDUs is queued for transmission

A point in time where the frame is pushed from the corresponding Ethernet communication controller

A point in time where the receipt of the Ethernet frame/packet completes successfully on the recipient's Ethernet communication controller. In other words, the Ethernet frame/packet has entered the recipient's Ethernet communication controller which means the last bit of the Ethernet frame/

A point in time where the transmission of the Ethernet frame/packet completes successfully on the physical Ethernet communication network. In other words, the Ethernet frame/packet has left the sender's Ethernet communication controller, which means that the last bit of the Ethernet frame/

identifier; and the maximum header identifier shall be greater than or equal the minimum header identifier.

<span id="page-99-1"></span>**Table 5.26: TDEventFrameEthernetTypeEnum**

*Note* Specifies a range of PDU header identifiers. This range is specified by a minimum and maximum header

5

100 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

within an Ethernet Frame.

1 attr This is used to describe the specific event type of a TDEventFrameEthernet.

TDEventFrameEthernet occur.

<span id="page-99-0"></span>let the TDEventFrameEthernet occur.

*Class* **TDEventFrameEthernet**

tdEventType [TDEventFrameEthernet](#page-99-0) [TypeEnum](#page-99-0)

*Literal Description*

*Class* **TDHeaderIdRange**

*Base ARObject*

staticSocket Connection

tdPduTriggering

frameEthernet QueuedFor Transmission

frameEthernet ReceivedByIf

frameEthernet ReceivedOnBus

frameEthernetSent

OnBus

Filter

*[DescriptionEvent](#page-81-0)*

*Enumeration* **TDEventFrameEthernetTypeEnum**

Events::TDEventCom

*Attribute Type Mult. Kind Note*

words the upper bound of a range of PDU header

words the lower bound of a range of PDU header

4

identifiers.

identifiers.

this event.

maxHeaderId Integer 1 attr Specifies the maximum PDU header identifier, in other

minHeaderId Integer 1 attr Specifies the minimum PDU header identifier, in other

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events related to a point in time where a

Via the attribute "cycleRepetition", a filtered view to the cycle start can be defined. *Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-95-0)*, *[TimingDescription](#page-22-2)*, *[Timing](#page-81-0)*

cycleRepetition Integer 1 attr The start of every <cycleRepetition> cycle is targeted by

<span id="page-100-3"></span>**Table 5.28: TDEventCycleStart**

<span id="page-100-0"></span>**[TPS\_TIMEX\_00025] [TDEventFrClusterCycleStart](#page-100-3) specifies the event related to the start of a FlexRay communication cycle** dThe element [TDEventFrCluster-](#page-100-3)[CycleStart](#page-100-3) is used to specify events, namely the start of a communication cycle,

*Note* This is used to describe the timing event related to a point in time where a communication cycle starts on

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-95-0)*, *[TDEventCycleStart](#page-100-2)*, *[Timing](#page-22-2)*

**Table 5.29: TDEventFrClusterCycleStart**

<span id="page-100-1"></span>**[TPS\_TIMEX\_00026] [TDEventTTCanCycleStart](#page-101-3) specifies the event related to the start of a TTCAN communication cycle** dThe element [TDEventTTCanCy](#page-101-3)[cleStart](#page-101-3) is used to specify events, namely the start of a communication cycle, ob-

101 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

observable at the physical layer of the FlexRay bus.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

frCluster FlexrayCluster 1 ref The scope of this timing event.

servable at the physical layer of the TTCAN bus.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

<span id="page-100-2"></span>**Table 5.27: TDHeaderIdRange**

*Class* **TDHeaderIdRange**

*Class TDEventCycleStart* (abstract)

Events::TDEventCom

*[DescriptionEvent](#page-81-0)*

*Class* **TDEventFrClusterCycleStart**

Events::TDEventCom

*[Description](#page-22-2)*, *[TimingDescriptionEvent](#page-81-0) Attribute Type Mult. Kind Note*

a FlexRay cluster.

communication cycle starts.

*Subclasses* [TDEventFrClusterCycleStart,](#page-100-3) [TDEventTTCanCycleStart](#page-101-3) *Attribute Type Mult. Kind Note*

«enumeration» TDEventBswInternalBehaviorTypeEnum

 bswModuleEntityActivated bswModuleEntityStarted bswModuleEntityTerminated

*Class* **TDEventTTCanCycleStart**

• [BswModuleTiming](#page-29-3) [3.5.1](#page-29-1)

*Class* **TDEventBswInternalBehavior**

• [EcuTiming](#page-32-2) [3.6](#page-31-0)

<span id="page-101-3"></span>Events::TDEventCom

*[Description](#page-22-2)*, *[TimingDescriptionEvent](#page-81-0) Attribute Type Mult. Kind Note*

<span id="page-101-0"></span>**5.4 Timing Events Related to the BSW**

a TTCAN cluster.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

ttCanCluster TtcanCluster 1 ref The scope of this timing event.

Events related to the BSW can be used during the specification of:

TDEventBswInternalBehavior + tdEventBswInternalBehaviorType: TDEventBswInternalBehaviorTypeEnum

+bswModuleEntity 1

Events::TDEventBswInternalBehavior

*Attribute Type Mult. Kind Note*

TimingDescriptionEvent

ExecutableEntity BswModuleEntity

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to the BswInternalBehavior of a BSW module.

*Note* This is used to describe the timing event related to a point in time where a communication cycle starts on

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-95-0)*, *[TDEventCycleStart](#page-100-2)*, *[Timing](#page-22-2)*

**Table 5.30: TDEventTTCanCycleStart**

<span id="page-101-1"></span>**[TPS\_TIMEX\_00028] [TDEventBswInternalBehavior](#page-101-2) specifies observable events of BSW module entities** dThe element [TDEventBswInternalBehavior](#page-101-2) is used to specify events, namely the activation, start and termination of BSW module entities, which are observable in the Basic Software Module view.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

TimingDescription

**Figure 5.10: Events related to the internal structure of a BSW module**

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-22-2)*, *[TimingDescriptionEvent](#page-81-0)*

<span id="page-101-2"></span>5

102 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

4

**Table 5.31: TDEventBswInternalBehavior**

Please note: For every [TDEventBswInternalBehavior](#page-101-2) its scope is defined by the *bswModuleEntity* reference. It points to the BSW module entity for which the event can be observed. This scope definition assumes that every BSW module exists only once on each ECU. Otherwise the scope would not be precise enough because every

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventBswInternalBehavior.

1 attr The specific type of this timing event.

A point in time where the associated BswModuleEntity has been activated, which means that it has

A point in time where the associated BswModuleEntity has entered the state "started" after its

A point in time where the associated BswModuleEntity has terminated and entered the state

**Table 5.32: TDEventBswInternalBehaviorTypeEnum**

<span id="page-102-0"></span>**[TPS\_TIMEX\_00029] Purpose of [TDEventBsw](#page-258-0)** dThe element [TDEventBsw](#page-258-0) is used to specify events which are observable in the Basic Software Module view, which means that the occurrences of such events are observable between the Basic Soft-

103 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[BswModuleEntity](#page-233-0) 1 ref The scope of this timing event.

*Class* **TDEventBswInternalBehavior**

[TDEventBswInternal](#page-102-1) [BehaviorTypeEnum](#page-102-1)

module instance would bring the same BSW module entities.

<span id="page-102-1"></span>Events::TDEventBswInternalBehavior

entered the state "to be started". **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

*Enumeration* **TDEventBswInternalBehaviorTypeEnum**

activation.

"suspended"

ware Modules.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

*Literal Description*

bswModuleEntity Activated

bswModuleEntity Started

bswModuleEntity Terminated

bswModule Entity

tdEventBsw Internal BehaviorType

«enumeration» TDEventBswModeDeclarationTypeEnum

> AtpStructureElement Identifiable

+exitModeDeclaration 0..1

ModeDeclaration + value: PositiveInteger [0..1]

TDEventBsw

TimingDescriptionEvent

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

«atpVariation,atpSplitable»

AtpPrototype

<span id="page-103-2"></span>1 attr The specific type of this timing event.

1 +modeDeclaration

+entryModeDeclaration 0..1

TDEventBswModeDeclaration + tdEventBswModeDeclarationType: TDEventBswModeDeclarationTypeEnum

Attributes + modeDeclarationRequested + modeDeclarationSwitchInitiated + modeDeclarationSwitchCompleted

TimingDescription

BswModuleDescription + moduleId: PositiveInteger [0..1]

«atpVariation,atpSplitable»

+bswModuleDescription 1

+providedModeGroup 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +implementedEntry 0..\*

> ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1]

**Figure 5.11: Events dealing with inter BSW module relations and mode communications**

<span id="page-103-0"></span>**[TPS\_TIMEX\_00030] [TDEventBswModule](#page-103-1) specifies observable events when basic software entries are called** dThe element [TDEventBswModule](#page-103-1) is used to specify events, namely the calling of and return from called basic software module entries, observable when such entries are called within the Basic Software.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventBsw](#page-258-0)*, *[TimingDescription](#page-22-2)*, *[Timing](#page-81-0)*

BswModuleEntry 1 ref The scope of this timing event.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventBswModule.

bswMEntryCalled A point in time where the associated BswModuleEntry has been called.

**Tags:**atp.EnumerationLiteralIndex=0

**Table 5.33: TDEventBswModule**

5

104 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* This is used to describe timing events related to the interaction between BSW modules.

+requiredModeGroup 0..\*

«enumeration» TDEventBswModuleTypeEnum bswMEntryCalled bswMEntryCallReturned

> ARElement AtpBlueprint AtpBlueprintable BswModuleEntry

+bswModuleEntry 1

*Class* **TDEventBswModule**

<span id="page-103-1"></span>Events::TDEventBsw

*[DescriptionEvent](#page-81-0)*

[TDEventBswModule](#page-103-2) [TypeEnum](#page-103-2)

*Enumeration* **TDEventBswModuleTypeEnum**

*Literal Description*

Events::TDEventBsw

*Attribute Type Mult. Kind Note*

**on BSW level**

bswModule Entry

tdEventBsw ModuleType

TDEventBswModule + tdEventBswModuleType: TDEventBswModuleTypeEnum

> +expectedEntry 0..\*

<span id="page-104-1"></span>TDEventBswModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the referenced ModeDeclaration.

TDEventBswModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the referenced ModeDeclaration.

4

A point in time where the call of the associated BswModuleEntry has returned.

**Table 5.34: TDEventBswModuleTypeEnum**

<span id="page-104-0"></span>**[TPS\_TIMEX\_00031] [TDEventBswModeDeclaration](#page-104-1) specifies observable events in case of BSW mode communication** dThe element [TDEventBswMod](#page-104-1)[eDeclaration](#page-104-1) is used to specify events that are observable when mode changes

are initiated and propagated in the Basic Software.c*[\(RS\\_TIMEX\\_00001\)](#page-16-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventBsw](#page-258-0)*, *[TimingDescription](#page-22-2)*, *[Timing](#page-81-0)*

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

A point in time where the associated ModeDeclarationGroupPrototype has been requested.

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been initiated

**Table 5.35: TDEventBswModeDeclaration**

**Table 5.36: TDEventBswModeDeclarationTypeEnum**

105 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventBswModeDeclaration.

1 ref The scope of this timing event.

<span id="page-104-2"></span>1 attr The specific type of this timing event.

*Note* This is used to describe timing events related to the mode communication on BSW level.

*Enumeration* **TDEventBswModuleTypeEnum**

*Class* **TDEventBswModeDeclaration**

Events::TDEventBsw

*[DescriptionEvent](#page-81-0)*

ModeDeclarationGroup

*Enumeration* **TDEventBswModeDeclarationTypeEnum**

Events::TDEventBsw

completed.

by the BswM.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

[TDEventBswMode](#page-104-2) [DeclarationTypeEnum](#page-104-2)

Prototype

*Literal Description*

*Attribute Type Mult. Kind Note*

**Tags:**atp.EnumerationLiteralIndex=1

bswMEntryCall Returned

entryMode Declaration

exitMode Declaration

mode Declaration

tdEventBsw Mode

DeclarationType

modeDeclaration Requested

modeDeclaration SwitchCompleted

modeDeclaration SwitchInitiated

TDEventOccurrenceExpression

«atpMixedString» TDEventOccurrenceExpressionFormula

+formula 1

<span id="page-105-0"></span>**5.5 Complex Timing Event**

• [VfbTiming](#page-26-0) [3.2](#page-24-0)

• [SwcTiming](#page-27-0) [3.3](#page-26-1)

• [EcuTiming](#page-32-2) [3.6](#page-31-0)

TDEventComplex

*Class* **TDEventComplex**

TimingDescription TimingDescriptionEvent

• [SystemTiming](#page-28-1) [3.4](#page-27-1)

• [BswModuleTiming](#page-29-3) [3.5.1](#page-29-1)

+event 0..1

{subsets atpReference}

Events::TDEventComplex *Note* This is used to describe complex timing events.

*Attribute Type Mult. Kind Note* – – – – –

*[00001\)](#page-16-2)*

<span id="page-105-1"></span>**[TPS\_TIMEX\_00027] Purpose of [TDEventComplex](#page-105-2)** dThe element [TDEventCom](#page-105-2)[plex](#page-105-2) is used to specify relationships between occurrences of events.c*[\(RS\\_TIMEX\\_-](#page-16-2)*

Complex timing events can be used during the specification of:

+occurrenceExpression

0..1

<span id="page-105-2"></span>**Figure 5.12: Complex timing event**

The context of a complex timing event either is described informally, e.g. using the documentation block,

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

or is described formally by the associated TDEventOccurrenceExpression.

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-22-2)*, *[TimingDescriptionEvent](#page-81-0)*

**Table 5.37: TDEventComplex**

106 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

AUTOSAR CP R21-11

FormulaExpression

A complex timing event is a special observable event. In comparison to the "atomic" events described above a complex event does not contain information about the context it references, like [VariableDataPrototype](#page-260-1) in [TDEventVariableDataPro](#page-85-2)[totype](#page-85-2). Instead, a complex event uses the occurrence expression to specify the context with regard to occurrences of [TimingDescriptionEvent](#page-81-0)s as describe in

The [TimingDescriptionEvent](#page-81-0)s mentioned in the previous sections allow to specify observable events with a well-defined context. However, sometimes the context information of the events is not sufficient, because additional conditions, like a value filter or additional stimuli, influence the occurrence. Thus, the occurrence expression provides

The occurrence expression provides the ability to refine the context specification of a

**Content Filter** filters occurrences of an atomic event based on the *value* of exchanged

**Complex Event** combines any number of atomic and complex event to specify a new

+argument 0..\*

+variable 0..\*

> +mode 0..\*

+formula 1

<span id="page-106-2"></span>**Figure 5.13: The occurrence expression**

107 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TDEventOccurrenceExpression

<span id="page-106-0"></span>**5.6 Occurrence Expression Language for Timing Events**

means to overcome the limitations of atomic events.

timing event for the following cases:

timing event.

TimingDescription TimingDescriptionEvent

> {subsets atpReference}

+event 0..1

data or operation arguments.

<span id="page-106-1"></span>**5.6.1 Specifying an Occurrence Expression**

0..1

+occurrenceExpression

the following section.

AUTOSAR CP R21-11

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

As shown in Figure [5.13,](#page-106-2) each [TimingDescriptionEvent](#page-81-0) aggregates a [TDE](#page-112-0)[ventOccurrenceExpression](#page-112-0) as optional parameter. A [TDEventOccurrenceEx](#page-112-0)[pression](#page-112-0) is a container for all information required to formulate the expression. The expression itself is defined via [TDEventOccurrenceExpressionFormula](#page-112-1) which is derived from [FormulaExpression](#page-240-1) (see Generic Structure Template [\[5\]](#page-12-7)). The [TDE](#page-112-1)[ventOccurrenceExpressionFormula](#page-112-1) uses the capabilities of the [FormulaEx-](#page-240-1)

• The function *TIMEX\_value*, which requires as operand either a reference to an [AutosarVariableInstance](#page-113-1) or a reference to an [AutosarOperationArgu](#page-113-0)[mentInstance](#page-113-0) whose value shall be evaluated. The return type of this function

• The function *TIMEX\_occurs*, which requires as operand a reference to the [Tim](#page-81-0)[ingDescriptionEvent](#page-81-0) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-226-0). It returns TRUE if the referenced timing event occurs

• The function *TIMEX\_hasOccurred*, which requires as operand a reference to the [TimingDescriptionEvent](#page-81-0) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-226-0). It returns TRUE if the referenced timing event has occurred *at least once* before or at the same point in time the expression is

• The function *TIMEX\_timeSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-81-0) whose occurrence shall be evaluated. The return type of this function is [Float](#page-240-2) and the unit is seconds. It returns the time difference between the point in time of the last occurrence of the refer-

• The function *TIMEX\_angleSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-81-0) whose occurrence shall be evaluated. The return type of this function is [Float](#page-240-2) and the unit is degree. It returns the angle of the crank shaft between the point in time of the last occurrence of

• The function *TIMEX\_modeActive* queries the [TimingModeInstance](#page-48-0) specified as argument. The return type of this function is [Boolean](#page-226-0). It returns TRUE if the specified mode declaration is *active* at the point in time the expression is

The starting point of the time interval considered by the TIMEX functions is the point in

All operands required by the functions are references to model elements. Thus, [TDEventOccurrenceExpressionFormula](#page-112-1) requires references to the respective elements of type [TimingDescriptionEvent](#page-81-0), [AutosarVariableInstance](#page-113-1), [Au](#page-113-0)[tosarOperationArgumentInstance](#page-113-0), and [TimingModeInstance](#page-48-0). Due to the atpMixedString nature of the [TDEventOccurrenceExpressionFormula](#page-112-1) several

108 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

the referenced event and the point in time the expression is evaluated.

enced event and the point in time the expression is evaluated.

[pression](#page-240-1) and adds the following functions to the expression language:

is [Numerical](#page-244-2) (see constraint [\[constr\\_4551\]](#page-108-0)).

at the point in time the expression is evaluated.

evaluated, otherwise it returns FALSE.

time the measurement of the event occurrences has been started.

references can be used within the occurrence expression.

evaluated.

<span id="page-108-2"></span>**[constr\_4500] Restricted usage of functions** dThe functions *TIMEX\_occurs*, *TIMEX\_hasOccurred*, *TIMEX\_timeSinceLastOccurrence*, *TIMEX\_angleSinceLastOccurrence*, and *TIMEX\_modeActive* can only be used for occurrence expressions, which are applied to events of type [TDEventComplex](#page-105-2).c*()*

<span id="page-108-1"></span>**[constr\_4501] Application rule for the occurrence expression in [TDEventCom](#page-105-2)[plex](#page-105-2)** dThe occurrence expression shall be specified such that it describes an *event* rather than a state. As a consequence the occurrence expression shall ensure that a complex timing event *could* only occur at the occurrence time of one of the referenced

<span id="page-108-3"></span>**[constr\_4502] Use references only as function operands** dThe references to model elements (e.g. the *timing event* reference targeting [TimingDescriptionEvent](#page-81-0)) do have specific semantics. The usage of these references within the expression is *only*

<span id="page-108-0"></span>**[constr\_4551] Use only Numericals in [TDEventOccurrenceExpression](#page-112-0)** dThe target data prototype of the instance references of [variable](#page-112-2) and [argument](#page-112-3) shall

The example given in the following demonstrates how to combine the functions introduced above in order to specify an occurrence expression for a complex event called "ECX". This complex event expresses that the two data elements "DE1" and "DE2" are becoming available at the required port "RequiredPort" of a software component "Swc1" within an interval of maximum 0.5 ms *and* that the value of the data element

Figure [5.14](#page-109-0) sketches the AUTOSAR software component model used for this example. A software component named "Swc1" has a required port, called "RequiredPort", and a provided port, called "ProvidedPort". Both ports are sender-receiver ports. The senderreceiver port interface of the required port is called "SenderReceiverInterface1", and consists of three data elements: The first data element is called "DE1", the second data element is called "DE2", and the third data element is called "DE3". Note, that alternatively it would be also possible to define three required sender-receiver ports and the port interface of each of those ports consists of one of the data elements.

109 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[TimingDescriptionEvent](#page-81-0)s.c*()*

be [Numerical](#page-244-2).c*()*

allowed as operand of the functions mentioned above.c*()*

"DE3" is larger than three (3) at this point in time.

<span id="page-109-0"></span>**Figure 5.14: The software component model used by the Occurrence Expression Exam-**

The corresponding timing model for the given example is shown in listing [5.2.](#page-110-0) Since the timing is described for a software component in the Virtual Functional Bus view, the [VfbTiming](#page-26-0) is used for specifying the corresponding timing model, namely the Virtual Functional Bus Timing View. And this timing model shall only contain timing description events related to the Virtual Functional Bus as described in section [5.1.](#page-83-0) For this example, a complex event "ECX" is specified that occurs when the following

**Condition1** Either atomic timing event "E1" or "E2" shall occur. In this example, "E1"

**Condition2** The value of the [VariableDataPrototype](#page-260-1) called "DE3" shall be

**Condition3** The [VariableDataPrototype](#page-260-1)s called "DE1" and "DE2" shall become

**Listing 5.1: Event Occurrence Filter**

<sup>2</sup> TIMEX\_occurs( reference( "TD-EVENT-VARIABLE-DATA-PROTOTYPE:/Example/

<sup>5</sup> && TIMEX\_value( reference( "AUTOSAR-VARIABLE-INSTANCE:/Example/

DATA-PROTOTYPE:/Example/Expression/E1" ) ) -

<sup>3</sup> || TIMEX\_occurs( reference( "TD-EVENT-VARIABLE-DATA-PROTOTYPE:/Example/

<sup>7</sup> && abs( TIMEX\_timeSinceLastOccurrence( reference( "TD-EVENT-VARIABLE-

110 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The complex event "ECX" is specified by the following occurrence expression:

available at the *required* [PortPrototype](#page-244-0) called "RequiredPort" within a time

and "E2" are atomic timing events [TDEventVariableDataPrototype](#page-85-2) which occur when the [VariableDataPrototype](#page-260-1)s called "DE1" and "DE2" are becoming available at the *required* [PortPrototype](#page-244-0) called "RequiredPort" of the

**ple**

conditions are fulfilled:

greater than 3.

<sup>1</sup> // Condition 1

<sup>4</sup> // Condition 2

<sup>6</sup> // Condition 3

Expression/E1" ) )

Expression/E2" ) )

software component called "Swc1".

interval of maximum 0.5 milliseconds.

Expression/ECX/avi\_DE3" ) ) > 3

<sup>8</sup> TIMEX\_timeSinceLastOccurrence( reference( "TD-EVENT-VARIABLE-DATA-PROTOTYPE:/Example/Expression/E2" ) ) ) <= 0.0005

Due to the first condition the complex event "ECX" can only occur when one of the atomic timing events [TDEventVariableDataPrototype](#page-85-2) "E1" or "E2" occurs at the point in time of evaluation. Thus, this expression satisfies the semantics constraint defined in [\[constr\\_4501\]](#page-108-1). Figure [5.17](#page-118-0) shows a measurement of the event occurrences.

The corresponding AUTOSAR XML file fragment for the defined complex event "ECX"

<span id="page-110-0"></span>**Listing 5.2: AUTOSAR XML representation of the occurrence expression for the complex**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Example/Swc1/

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Example/Swc1/

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/Example/Swc1/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Example /SenderReceiverInterface1/DE1**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Example /SenderReceiverInterface1/DE2**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Example /SenderReceiverInterface1/DE3**</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

**<SHORT-NAME>**Example**</SHORT-NAME>**

**<SHORT-NAME-PATTERN /> <TIMING-DESCRIPTIONS>**

**TYPE>**

**TYPE>**

**TYPE>**

**<TD-EVENT-COMPLEX>**

**<FORMULA>**

**<SHORT-NAME>**Expression**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E1**</SHORT-NAME>**

RequiredPort**</PORT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E2**</SHORT-NAME>**

RequiredPort**</PORT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E3**</SHORT-NAME>**

RequiredPort**</PORT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

111 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**ECX**</SHORT-NAME> <OCCURRENCE-EXPRESSION>**

has the following appearance:

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<VFB-TIMING>**

**event "ECX"**

((TIMEX\_occurs(<EVENT-REF DEST="TD-EVENT-VARIABLE-

|| TIMEX\_occurs(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">/Example/Expression/E2</EVENT-

TIMEX\_value(<VARIABLE-REF DEST="AUTOSAR-VARIABLE-INSTANCE">/Example/Expression/ECX/avi\_DE3 </

-EVENT-VARIABLE-DATA-PROTOTYPE"> /Example/Expression/E1</EVENT-REF>)

EVENT-VARIABLE-DATA-PROTOTYPE"> /Example/Expression/E2<EVENT-REF>))

**<SHORT-NAME>**avi\_DE3**</SHORT-NAME>**

**PROTOYPE-REF>**

**<SHORT-NAME>**SenderReceiverInterface1**</SHORT-NAME>**

112 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

abs(TIMEX\_timeSinceLastOccurrence(<EVENT-REF DEST="TD

- TIMEX\_timeSinceLastOccurrence(<EVENT-REF DEST="TD-

**<CONTEXT-PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**/Example/Swc1/ProvidedPort**</**

**<TARGET-DATA-PROTOYPE-REF DEST=**"VARIABLE-DATA-

SenderReceiverInterface1/DE3**</TARGET-DATA-**

**CONTEXT-PORT-PROTOTYPE-REF>**

**<COMPONENT-REF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/Example/

PROTOTYPE"**>**/Example/

REF>)

REF>))

VARIABLE-REF>) > 3

**<AUTOSAR-VARIABLE-INSTANCE>**

**<VARIABLE-INSTANCE-IREF>**

**</AUTOSAR-VARIABLE-INSTANCE>**

**</VARIABLE-INSTANCE-IREF>**

**</OCCURRENCE-EXPRESSION>**

**</VARIABLES>**

**</VFB-TIMING>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<PORTS>**

**</TD-EVENT-COMPLEX> </TIMING-DESCRIPTIONS>**

**<SENDER-RECEIVER-INTERFACE>**

Swc1**</COMPONENT-REF>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE> <APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**Swc1**</SHORT-NAME>**

**<SHORT-NAME>**DE1**</SHORT-NAME>**

**<SHORT-NAME>**DE2**</SHORT-NAME>**

**<SHORT-NAME>**DE3**</SHORT-NAME>**

&&

&&

<= 0.0005)

**</FORMULA> <VARIABLES>**

DATA-PROTOTYPE">/Example/Expression/E1</EVENT-

**<P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE> <R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

Events::TDEventOccurrenceExpression

*Attribute Type Mult. Kind Note*

*Class* <<atpMixedString>> **TDEventOccurrenceExpressionFormula**

Events::TDEventOccurrenceExpression

AUTOSAR Timing Extensions.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[FormulaExpression](#page-240-1)*

**</PORTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

*Class* **TDEventOccurrenceExpression**

timing events.

[ArgumentInstance](#page-113-0)

[ExpressionFormula](#page-112-1)

*Base ARObject*

<span id="page-112-3"></span>argument [AutosarOperation](#page-113-0)

formula [TDEventOccurrence](#page-112-1)

<span id="page-112-2"></span>variable [AutosarVariable](#page-113-1)

[Instance](#page-113-1)

**INTERFACE-TREF>**

**</APPLICATION-SW-COMPONENT-TYPE>**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to specify a filter on the occurrences of TimingDescriptionEvents by means of a TDEvent

mode [TimingModeInstance](#page-48-0) \* aggr An occurrence expression can reference an arbitrary

**Table 5.38: TDEventOccurrenceExpression**

timing event occurrences in correlation with specific variable and argument values.

5

113 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is an extension of the FormulaExpression for the AUTOSAR Timing Extensions.

OccurrenceExpressionFormula. Filter criteria can be variable and argument values, i.e. the timing event only occurs for specific values, as well as the temporal characteristics of the occurrences of arbitrary

<span id="page-112-0"></span>\* aggr An occurrence expression can reference an arbitrary

be referenced in the expression.

the occurrence expression.

<span id="page-112-1"></span>expression.

A TDEventOccurrenceExpressionFormula provides the means to express the temporal characteristics of

The formal definition of the extended functions (ExtUnaryFunctions) is described in detail in the

1 aggr This is the expression formula which is used to describe

\* aggr An occurrence expression can reference an arbitrary

number of OperationArgumentPrototypes in its expression. This association aggregates instance references to OperationArgumentPrototypes which can

number of TimingModeInstances in its expression. This association aggregates instance references to Mode Declaration which can be referenced in the expression.

number of VariableDataPrototypes in its expression. This association aggregates instance references to Variable DataPrototypes which can be referenced in the

**<SHORT-NAME>**ProvidedPort**</SHORT-NAME>**

**<SHORT-NAME>**RequiredPort**</SHORT-NAME>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **>**/Example/SenderReceiverInterface1**</REQUIRED-**

4

event [TimingDescriptionEvent](#page-81-0) 0..1 ref This is one particular timing description event used in the

**Table 5.39: TDEventOccurrenceExpressionFormula**

mode [TimingModeInstance](#page-48-0) 0..1 ref This is one particular mode used in the expression

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This class represents a reference to a variable instance within AUTOSAR. This way it is possible to

variableInstance DataPrototype 1 iref This is the reference to the instanceRef definition.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This class represents a reference to an argument instance. This way it is possible to reference an

Events::TDEventOccurrenceExpression::InstanceRefsUsage

The [TimingModeInstance](#page-48-0) is described in detail in section [4.5.](#page-42-0)

• an element inside of a composite variable provided via a PortPrototype

**Table 5.40: AutosarVariableInstance**

Events::TDEventOccurrenceExpression::InstanceRefsUsage

• a variable provided via a PortPrototype as whole

0..1 ref This is one particular argument value used in the

<span id="page-113-1"></span>0..1 ref This is one particular variable value used in the expression formula.

**InstanceRef implemented by:**VariableInComponent

**InstanceRef implemented by:**OperationArgumentIn

expression formula.

expression formula.

formula.

reference a variable instance in the occurrence expression formula. The variable instance can target to

<span id="page-113-0"></span>InstanceRef

argument instance in the occurrence expression formula. The argument instance can target to one of the

• an element inside of a composite argument used in an operation of a PortPrototype with Client

ComponentInstanceRef

• a whole argument used in an operation of a PortPrototype with ClientServerInterface

DataPrototype 1 iref This is the reference to the instanceRef definition.

**Table 5.41: AutosarOperationArgumentInstance**

114 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* <<atpMixedString>> **TDEventOccurrenceExpressionFormula**

argument [AutosarOperation](#page-113-0)

variable [AutosarVariable](#page-113-1)

[Instance](#page-113-1)

*Class* **AutosarVariableInstance**

one of the following variables:

*Class* **AutosarOperationArgumentInstance**

following arguments:

operation Argument Instance

ServerInterface *Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

[ArgumentInstance](#page-113-0)

«isOfType» +type

«atpDerived» +base 1 {redefines atpBase}

+contextPortPrototype

1 {subsets

0..1 {redefines atpType}

Identifiable

VariableInComponentInstanceRef

AutosarDataPrototype ApplicationCompositeElementDataPrototype

AtpPrototype

DataPrototype

1 {redefines atpTarget}

+variableInstance 1

+targetDataProtoype

**AUTOSAR.**

AtpInstanceRef

{ordered, subsets atpContextElement}

+contextComponent 0..\*

+rootVariableDataPrototype

0..\* {ordered, subsets atpContextElement}

AtpPrototype SwComponentPrototype

VariableDataPrototype

**Figure 5.15: The required context information to reference a variable instance within**

115 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1 {subsets atpContextElement}

atpContextElement} +contextDataPrototype

AutosarVariableInstance

AUTOSAR CP R21-11

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

AtpBlueprintable AtpPrototype PortPrototype

+port 0..\*

«atpVariation,atpSplitable»

+contextPortPrototype

«isOfType»

0..1 {redefines atpType}

+contextOperation 1

{subsets atpContextElement}

0..1 {subsets atpContextElement}

1 {subsets atpContextElement}

+type

Identifiable

OperationArgumentInComponentInstanceRef

AutosarDataPrototype ApplicationCompositeElementDataPrototype

<span id="page-115-0"></span>**5.6.2 Occurrence Expression Language Syntax**

**ExtUnaryFuncName** : 'TIMEX\_value' |

;

+contextDataPrototype

AtpPrototype

DataPrototype

1 {redefines atpTarget}

+operationArgumentInstance 1

**stance within AUTOSAR.**

functions and references.

AutosarOperationArgumentInstance AtpPrototype

+contextComponent 0..\*

SwComponentPrototype

{ordered, subsets atpContextElement}

AtpInstanceRef

+targetDataPrototype +port 0..\*

ArgumentDataPrototype

+rootArgumentDataPrototype

0..\* {ordered, subsets atpContextElement}

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

**Figure 5.16: The required context information to reference an operation argument in-**

The occurrence expression language is based on the syntax of the formula language defined in the Generic Structure Template [\[5\]](#page-12-7). It extends the language by additional functions and additional references to model elements. In the following, the implications of the extensions to the syntax are presented based on the grammar definition.

Note: The grammar defined for the formula language is not part of the listing below. It presents only the timing specific extensions of the formula language and the enhanced

**Listing 5.3: AUTOSAR Timing Extensions Occurrence Expression Language**

116 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

'TIMEX\_timeSinceLastOccurrence' | 'TIMEX\_angleSinceLastOccurrence' |

'TIMEX\_occurs' | 'TIMEX\_hasOccurred' |

'TIMEX\_modeActive'

+ direction: ArgumentDirectionEnum [0..1]

AUTOSAR CP R21-11

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

AtpBlueprintable AtpPrototype PortPrototype

«atpVariation,atpSplitable»

AtpStructureElement Identifiable

ClientServerOperation + diagArgIntegrity: Boolean [0..1]

+argument «atpVariation»

0..\* {ordered}

<span id="page-116-0"></span>**5.6.3 Interpreting an Occurrence Expression**

filter or as a complex event.

[DataPrototype](#page-260-1).c*()*

RECEIVED).c*()*

<span id="page-116-1"></span>**5.6.3.1 Interpreting a Content Filter**

in time the atomic event occurs.

Based on the specification mechanism described in the previous sections it is possible to use the occurrence expression formula to refine the timing specification to the intended precision. This section describes how such an occurrence expression has to be interpreted. The duty of the interpreter is to determine the occurrences of the [Tim](#page-81-0)[ingDescriptionEvent](#page-81-0) for which the occurrence expression is defined. This is done in two ways, depending on whether the occurrence expression is used as a content

In this case, the occurrence expression is defined for an atomic event. Only the unary timing function *TIMEX\_value(<reference to argument or variable>)* is allowed to be used for the content filter. On each occurrence of the atomic event the interpreter checks whether the content filter defined by the expression is fulfilled. This is done by

**AutosarVariableInstance** the value of the referenced variable is evaluated at the point

**AutosarOperationArgumentInstance** the value of the referenced argument is evalu-

<span id="page-116-3"></span>**[constr\_4552] Restricted usage of [AutosarVariableInstance](#page-113-1) for Content Filter** dIf a content filter is defined for an atomic event then references to [Autosar-](#page-113-1)[VariableInstance](#page-113-1)s are only allowed if the atomic event is of type [TDEventVari](#page-85-2)[ableDataPrototype](#page-85-2). Only if such an atomic event occurs, the value of the variables can be evaluated. Thus, also the scope of the atomic event shall be the same as the [AutosarVariableInstance](#page-113-1), meaning that they shall point to the same [Variable-](#page-260-1)

<span id="page-116-2"></span>**[constr\_4503] Restricted usage of [AutosarOperationArgumentInstance](#page-113-0) for Content Filter** dIf a content filter is defined for an atomic event then references to [AutosarOperationArgumentInstance](#page-113-0)s are only allowed if the atomic event is of type [TDEventOperation](#page-87-0). Only if such an atomic event occurs, the value of the operation arguments can be evaluated. Thus, also the scope of the atomic event shall be the same as the [AutosarOperationArgumentInstance](#page-113-0), meaning that they shall point to the same [ClientServerOperation](#page-234-0). Finally, references to an [Autosar-](#page-113-0)[OperationArgumentInstance](#page-113-0) with argument direction "out" are only allowed, if the atomic event of type [TDEventOperation](#page-87-0) refers either to the point in time when the operation call response has been sent (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-SENT) or to the point in time when the operation call response has been received (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-

117 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

evaluating the function *TIMEX\_value* based on its operand type:

ated at the point in time the atomic event occurs.

<span id="page-117-0"></span>**5.6.3.2 Interpreting a Complex Event**

( TIMEX\_occurs( t, /Example/Expression/E1 )

|| TIMEX\_occurs( t, /Example/Expression/E2 ) ) && TIMEX\_value( t, /Example/Expression/ECX/avi\_DE3 ) > 3

event has occurred.

ECX(t) =

event ECX occurs at time *t*:

pression can return TRUE.

tevaluate respectively tE1, is FALSE.

In this case, the occurrence expression is defined for a complex event. All features of the occurrence expression language can be used for this expression type. At a specific point in time *t*, the interpreter evaluates the expression to determine if the complex

Considering the occurrence expression defined for the example given in Section [5.6.1,](#page-106-1) the interpreter "implements" a function *ECX(t)* which returns TRUE, if the complex

TIMEX\_timeSinceLastOccurrence( t, /Example/Expression/E2 ) ) <= 0.0005

Since the expression satisfies [\[constr\\_4501\]](#page-108-1), it shall only be evaluated at occurrence times of *E1* or *E2*, because only then the complex event *ECX* can occur and the ex-

As shown in the sketched trace in Figure [5.17](#page-118-0) the timing description events called *E1* and *E2* occur at different times. On the left hand side of this figure the two events occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E2* occurs. The result of the occurrence expression at this point in time, tevaluate respectively tE2, is TRUE. On the right hand side of this figure the two events do not occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E1* occurs. The result of the occurrence expression at this point in time,

118 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

&& abs( TIMEX\_timeSinceLastOccurrence( t, /Example/Expression/E1 ) -

<span id="page-118-0"></span>**Figure 5.17: Trace showing various occurrences of the timing description events** *E1* **and**

Based on the several functions provided by the occurrence expression language, the

• the value of a referenced [AutosarOperationArgumentInstance](#page-113-0) at time *t*.

• the occurrences of a referenced [TimingDescriptionEvent](#page-81-0) at time *t* and be-

• Model analysis and simulation: In a deterministic system environment, occurrences of [TimingDescriptionEvent](#page-81-0)s can be determined offline, for example the point in time a frame will be transmitted in the static segment of a FlexRay

• Target trace: The required information can be gathered from a running system by recording the points in time a [TimingDescriptionEvent](#page-81-0) has occurred. For example, an ECU trace for [TDEventSwcInternalBehavior](#page-92-0) may contain a marker for each point in time a [RunnableEntity](#page-248-0) is activated, started or ter-

If the interpreter has the required information as input, the different functions provided

• TIMEX\_value(t, <reference to an [AutosarVariableInstance](#page-113-1)>) returns the

• TIMEX\_value(t, <reference to an [AutosarOperationArgumentInstance](#page-113-0)>)

119 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

by the occurrence expression language can be interpreted as follows:

returns the operation argument value at time *t*.

• the value of a referenced [AutosarVariableInstance](#page-113-1) at time *t*.

*E2***, as well as the value of the variable** *DE3***.**

fore.

network.

minated.

variable value at time *t*.

interpreter requires the following information from the system:

There are different ways to gather the required information:

• TIMEX\_occurs(t, <reference to a [TimingDescriptionEvent](#page-81-0)>) returns TRUE (or 1) if the referenced event has occurred at time *t*, else it returns FALSE (or 0).

• TIMEX\_hasOccurred(t, <reference to a [TimingDescriptionEvent](#page-81-0)>) returns TRUE (or 1) if the referenced event has occurred *at least once* before or at time

• TIMEX\_timeSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-81-0)[Event](#page-81-0)>) returns the time difference between *t* and the point in time of the last

• TIMEX\_angleSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-81-0)[Event](#page-81-0)>) returns the angle difference between *t* and the point in time of the last

• TIMEX\_modeActive(t, <reference to a [TimingModeInstance](#page-48-0)>) returns TRUE (or 1) if the referenced mode is active at time *t*, else it returns FALSE (or 0).

<span id="page-119-1"></span>**[TPS\_TIMEX\_00002] Purpose of [TimingDescriptionEventChain](#page-120-0)** dThe element [TimingDescriptionEventChain](#page-120-0) is used to specify a causal relationship between timing description events and their occurrences during the runtime of a system.c*[\(RS\\_-](#page-16-2)*

A timing event chain describes a causal order for a set of functionally dependent timing events. Each event chain defines at least the relationship between two differing events, its *stimulus* and *response* [\[constr\\_4515\]](#page-121-3). This means that if the stimulus event occurs then the response event occurs after or in other words the response event follows if

> Identifiable TimingDescription

TimingDescriptionEventChain TimingDescriptionEvent

**Figure 6.1: TimingDescriptionEventChain**

120 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+segment 1..\*

+response

+stimulus

1

1

occurrence of the referenced event. The unit of time is seconds.

occurrence of the referenced event. The unit of angle is degree.

*[TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00004,](#page-17-1) [RS\\_TIMEX\\_00005,](#page-17-2) [RS\\_TIMEX\\_00009\)](#page-18-9)*

<span id="page-119-0"></span>**6 Timing Description Event Chains**

and only if the stimulus event occurred before.

*t*.

*Class* **TimingDescriptionEventChain**

*segments*.

<span id="page-120-4"></span>segment [TimingDescriptionEvent](#page-120-0) [Chain](#page-120-0)

**access**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-22-2)*

*Note* An event chain describes the causal order for a set of functionally dependent timing events. Each event

<span id="page-120-3"></span>response [TimingDescriptionEvent](#page-81-0) 1 ref The response event representing the point in time where

<span id="page-120-2"></span>stimulus [TimingDescriptionEvent](#page-81-0) 1 ref The stimulus event representing the point in time where

**Table 6.1: TimingDescriptionEventChain**

Thus, by means of an event chain, the correlation between a stimulation of a system and its corresponding response can be explicitly described, and used as a formalized definition of the scope for timing constraints. This is important, because timing constraints refer to a specific part of the overall system's timing and need clear validity semantics. Figure [6.2](#page-120-1) shows an event chain "End-to-End Timing" describing the causal dependency between "Sensor" and "Actuator". The sequence of event chain segments shows the details of "End-to-End Timing" according to the AUTOSAR timing views.

<span id="page-120-1"></span>**Figure 6.2: Example of an end-to-end event chain between sensor sampling and actuator**

121 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-120-0"></span>chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically decomposed into an arbitrary number of sub-chains, so called *event chain*

of sub-chains.

the event chain is terminated. **Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

the event chain is activated. **Tags:**xml.sequenceOffset=10

1..\* ref A composed event chain consists of an arbitrary number

<span id="page-121-3"></span>**[constr\_4515] Specifying stimulus and response in [TimingDescription-](#page-120-0)[EventChain](#page-120-0)** dThe references between [TimingDescriptionEventChain](#page-120-0) and [TimingDescriptionEvent](#page-81-0) playing the role [stimulus](#page-120-2) and [response](#page-120-3) shall not ref-

<span id="page-121-5"></span>**[constr\_4516] Specifying event chain segments** dIf a [TimingDescription-](#page-120-0)[EventChain](#page-120-0) consists of further event chain segments then at least one sequence of event chain segments shall exists from the event chain's [stimulus](#page-120-2) to the [response](#page-120-3).c

<span id="page-121-6"></span>**[constr\_4517] Referencing no further event chain segments** dIf a [TimingDe](#page-120-0)[scriptionEventChain](#page-120-0) is not subdivided in further event chain segments, then the reference playing the role of [segment](#page-120-4) shall reference this [TimingDescription-](#page-120-0)[EventChain](#page-120-0). In other words, an event chain without any event chain segment shall

<span id="page-121-7"></span>**[constr\_4518] Specifying [stimulus](#page-120-2) event and [response](#page-120-3) event of first and last event chain segment** dThe [stimulus](#page-120-2) event of the first event chain segment and the [response](#page-120-3) event of the last event chain segment shall reference the [stimulus](#page-120-2) and [response](#page-120-3) of the parent event chain the event chain segments directly belong to.c*()*

Table [6.2](#page-121-4) lists all allowed values of the attribute [category](#page-242-1) of the [TimingDescrip-](#page-120-0)

empty No specific semantics is imposed on the [TimingDescription-](#page-120-0)[EventChain](#page-120-0). It indicates the standard behavior. STANDARD No specific semantics is imposed on the [TimingDescription-](#page-120-0)[EventChain](#page-120-0). It indicates the standard behavior. [LET\\_INTERVAL](#page-121-1) The [TimingDescriptionEventChain](#page-120-0) plays the role of a LET

**Table 6.2: Categories of [TimingDescriptionEventChain](#page-120-0)**

<span id="page-121-0"></span>**[TPS\_TIMEX\_00057] Attribute [category](#page-242-1) used in context of [TimingDescrip](#page-120-0)[tionEventChain](#page-120-0) and LET** dThe attribute [category](#page-242-1) is used to indicate that the tim-

The value of the attribute [category](#page-242-1) of a [TimingDescriptionEventChain](#page-120-0) indicates that the timing description event chain plays the role of a LET interval. The value [LET\\_INTERVAL](#page-121-1) specifies that the timing description event chain plays the role of a

<span id="page-121-2"></span>**[constr\_4560] [category](#page-242-1) of [TimingDescriptionEventChain](#page-120-0) shall not be extended** dIn contrast to the general rule that [category](#page-242-1) can be extended by userspecific values it is not allowed to extend the meaning of the attribute [category](#page-242-1) of

122 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ing description event chain plays the role of a LET interval.c*[\(RS\\_TIMEX\\_00022\)](#page-18-4)*

interval. Any *implict* sender-receiver communication of executable entities mapped to the LET interval follow the LET se-

<span id="page-121-4"></span>[tionEventChain](#page-120-0) and describes the corresponding semantics.

mantics.

meta-class [TimingDescriptionEventChain](#page-120-0).c*()*

*Category Description*

erence the same [TimingDescriptionEvent](#page-81-0).c*()*

*()*

reference itself.c*()*

<span id="page-121-1"></span>LET interval.

<span id="page-122-2"></span>**[constr\_4557] Usage of the category value [LET\\_INTERVAL](#page-121-1) in [TimingDescrip](#page-120-0)[tionEventChain](#page-120-0)** dThe value [LET\\_INTERVAL](#page-121-1) of the attribute [category](#page-242-1) of a [Tim](#page-120-0)[ingDescriptionEventChain](#page-120-0) shall be set if and only if the timing description event chain references 1) a timing description event playing the role stimulus and the value of the [category](#page-242-1) of this referenced [TimingDescriptionEvent](#page-81-0) is set to [LET\\_RE-](#page-82-1)[LEASE](#page-82-1); and 2) a timing description event playing the role response and the value of the [category](#page-242-1) of this referenced [TimingDescriptionEvent](#page-81-0) is set to [LET\\_TERMI-](#page-82-2)

The following subsections describe how to structure event chains for systems. Depending on the pre-conditions two different approaches can be distinguished: top-down

The decomposition respectively composition of event chains can be performed according to the software component hierarchy, but does not necessarily have to follow this hierarchy. The primary purpose is to increase respectively decrease granularity of the

Note that event chains are used in all AUTOSAR timing views and any composition and decomposition of event chains can be done across various AUTOSAR timing views.

In a first step the time critical path in the system is identified. This means that a causal relationship between a stimulus event and response event is described by an event chain. For this event chain a timing constraint is specified describing the time budget. The second step is to decompose this event chain into event chain segments which

Since event chain segments are event chains as well, these event chain segments can

Figure [6.3](#page-124-2) shows a time critical path between the event "requesting the brake pedal position" (*Stimulus*) and the event "making available the determined vehicle speed" (*Response*). This event chain (*EC*) is subject to a timing constraint, namely a [Laten](#page-147-0)[cyTimingConstraint](#page-147-0), and is budgeted accordingly. For example, the time budget

In subsequent steps of the development and with deeper knowledge about the system's dynamics, this event chain and its time budget can be split across the system's components. This results in the event chain segments *EC1*, *EC2* and *EC3* and their appropriate time budgets. The sum of these time budgets shall not exceed the given

123 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

implies that the given time budget gets split — decomposed —, too.

for the event chain *EC* is constrained by a maximum latency of 2 ms.

[NATE](#page-82-2).c*()*

<span id="page-122-0"></span>**6.1 Approach**

timing descriptions.

<span id="page-122-1"></span>**6.1.1 Decomposition**

time budget of 2 ms.

be subject to further decomposition.

(decomposition) and bottom-up (composition).

In the first step the system is build up based on available software components including timing descriptions. In the second step available event chains are connected with each other. This results in a sequence of event chains where the response event of one event chain plays the role of the stimulus event of the subsequent event chain. In the third step, a high-level event chain is specified based on a sequence of available event chains which play the role of event chain *segments*. For this high-level event chain a time budget shall be specified. Finally, the aggregated time budget needs to be assessed if acceptable which means that the aggregated time budget shall be equal or

Figure [6.3](#page-124-2) shows the connected event chains *EC1*, *EC2* and *EC3*. For each event chain a time budget, using a [LatencyTimingConstraint](#page-147-0), is specified: The time budget of event chain *EC1* is 0.5 ms, of event chain *EC2* is 0.6 ms and of event chain *EC3* is 0.7 ms. The high-level event chain *EC* is a composition of the event chains *EC1*, *EC2* and *EC3*. The stimulus event of the high-level event chain is the event "requesting the brake pedal position" (*Stimulus*) and the response event of the high-level event chain is the event "making available the determined vehicle speed" (*Response*). Eventually, a time budget is assigned to the high-level event chain using a [Latency-](#page-147-0)[TimingConstraint](#page-147-0), for example 2 ms. This value is consistent with the aggregated

time budget of the event chain segments (0.5 ms + 0.6 ms + 0.7 ms = 1.8 ms).

124 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

less than the time budget of the high-level event chain.

<span id="page-123-0"></span>**6.1.2 Composition**

<span id="page-124-2"></span>**Figure 6.3: Example of a composed and decomposed event chain**

A sequence or hierarchy of event chains can form complex structures. However, if one of the aforementioned approaches is correctly followed then there is only a handful of patterns applicable. These patterns are introduced in the following with a simple

The most frequently used pattern is the sequence of events. Such a sequence de-

125 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

scribes a succession of causally related events without an alternative path.

<span id="page-124-0"></span>**6.2 Patterns**

<span id="page-124-1"></span>**6.2.1 Sequence**

example.

<span id="page-125-1"></span>**Figure 6.4: Example of the "Sequence" pattern**

An example for this pattern is depicted in Figure [6.4.](#page-125-1) The event chains *EC1* through *EC3* define a causal relationship of events observed at a port of the software component called *Brake Pedal* and a port of the software component called *Vehicle Speed*

The "Fork" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [6.5,](#page-126-2) which shows a path that forks because the SW-C *Brake Controller* calculates the brake force value for each wheel (*EC5* through

126 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

common stimulus event and different response events.

*Determination*.

<span id="page-125-0"></span>**6.2.2 Fork**

*EC8*).

<span id="page-126-2"></span>**Figure 6.5: Example of the "Fork" and "Join" pattern**

The "Join" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [6.5](#page-126-2) which shows a path that joins because the SW-C *Vehicle Speed Determination* aggregates the wheel speed values from individual

The "Alternative" pattern describes the constellation where more than one path between a stimulus and response event exists. This implies that at least one "Fork" is

The pattern is illustrated in Figure [6.6](#page-127-1) which shows that an event observed at a required port of the SW-C *Motion Arbiter* leads to an occurrence of an event either at the required port called *Deceleration* of the SW-C *Brake Controller*, or at the required port called *Acceleration* of the SW-C *Engine*. These alternative causal relationships are described by the event chains *EC2* and *EC4* in this figure. In either case, the deceleration or acceleration of the vehicle leads to the occurrence of an event at the provided port called *Vehicle Speed* of the SW-C *Vehicle Speed Determination* reporting the vehicle's speed. These alternative causal relationships are described by the event chains *EC3* and *EC5* which both reference the same response event. To fulfill the overall event

127 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

chain, only one of the alternative paths shall have been occurred.

common response event and different stimulus events.

<span id="page-126-0"></span>**6.2.3 Join**

wheels (*EC13* through *EC16*).

followed by at least one "Join".

<span id="page-126-1"></span>**6.2.4 Alternative**

<span id="page-127-1"></span>**Figure 6.6: Example of the "Alternative" pattern**

The "Cycle" pattern describes the constellation where a path from the response event

The pattern is illustrated in Figure [6.7](#page-128-1) which shows three event chains *EC8*, *EC12* and *EC17* forming a cycle. The stimulus event of event chain *EC8* is the response event of event chain *EC17*; and the response event of event chain *EC12* is the stimulus event of event chain *EC17*. Event chain *EC8* and *EC12* reference the same event in different roles, namely response event from event chain *EC8* perspective and stimulus event

Note that an event chain referencing the same event for its stimulus and its response is forbidden according to the constraint [\[constr\\_4515\]](#page-121-3). As a consequence a cycle con-

128 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

of an event chain leads to the stimulus of this event chain.

from the event chain *EC12* perspective.

sists of at least two event chains.

<span id="page-127-0"></span>**6.2.5 Cycle**

<span id="page-128-1"></span>**Figure 6.7: Example of the "Cycle" pattern**

Timing constraints can be applied either on Timing Description Events, on Timing Description Event Chains, or on an ordered list of Executable Entities. Applied to Timing Description Events a Timing Constraint classifies a single event or a group of events with a temporal restriction, for example a period, a latency or a time interval considered as synchronous. Also the direction has to be considered, which means in the semantics of the constraint it matters whether an event source (forward semantics) or an event sink (backward semantics) is considered. Applied to Timing Description Event Chains a condition or property for this event chain is set. As the event chain has a semantic of a directed acyclic graph, the direction is obvious, but it matters whether a single event chain or a group of event chains are constraint. Applied to an ordered list of Executable Entities, a Timing Constraint is a property, which means either the execution order or

Mentioned in context of a requirement specification, Timing Constraints can be used as functional requirements and therefore can be tested. For usage in context of a performance specification, Timing Constraints can be used as system properties or timing guarantees. The following table gives an overview over scope and usage of the

Event Triggering [TimingDescriptionEvent](#page-81-0) Specification of an activation

129 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Model

different types of Timing Constraints described in the following chapters:

*Constraint Imposed on Use Case*

<span id="page-128-0"></span>**7 Timing Constraints**

an execution time.

reaction or max age seman-

joins of event chains

tics)

[TimingDescriptionEventChain](#page-120-0) Restrictions for forks and

Latency Timing [TimingDescriptionEventChain](#page-120-0) End-to-End path latency (in

**Table 7.1: Constraints**

<span id="page-129-1"></span>**[TPS\_TIMEX\_00003] [EventTriggeringConstraint](#page-129-2) specifies occurrence behavior respectively model** dThe element [EventTriggeringConstraint](#page-129-2) is used to specify the particular occurrences of a given timing description event.c*[\(RS\\_TIMEX\\_-](#page-16-2)*

EventTriggeringConstraint

Identifiable Traceable TimingConstraint

PeriodicEventTriggering SporadicEventTriggering ConcretePatternEventTriggering ArbitraryEventTriggering

**Figure 7.1: The different types of event triggerings**

The occurrence behavior can only be determined when a mapping from the timing events to the implementation can be obtained. However, such an occurrence behavior can also be described by the

<span id="page-129-3"></span><span id="page-129-2"></span>BurstPatternEventTriggering

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

modeler as an assumption or as a requirement about the occurrence of the event. 5

130 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[TimingDescriptionEvent](#page-81-0) Restriction

Age [TimingDescriptionEvent](#page-81-0) Restriction

Offset Timing [TimingDescriptionEvent](#page-81-0) Restriction Execution Order [ExecutableEntity](#page-238-1) Restriction Execution Time [ExecutableEntity](#page-238-1) Restriction

*[00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00006,](#page-17-4) [RS\\_TIMEX\\_00008\)](#page-18-10)*

AUTOSAR offers five basic types of event triggering as depicted in Figure [7.1.](#page-129-3)

Synchronization Tim-

Synchronization Tim-

<span id="page-129-0"></span>**7.1 EventTriggeringConstraint**

*Class EventTriggeringConstraint* (abstract)

*Note* Describes the occurrence behavior of the referenced timing event.

ing

ing

AUTOSAR CP R21-11

TimingDescription TimingDescriptionEvent

+event 1

4

*Subclasses* [ArbitraryEventTriggering,](#page-143-2) [BurstPatternEventTriggering,](#page-140-0) [ConcretePatternEventTriggering,](#page-137-0) [PeriodicEvent](#page-130-2)

**Table 7.2: EventTriggeringConstraint**

<span id="page-130-1"></span>**[TPS\_TIMEX\_00010] [PeriodicEventTriggering](#page-130-2) specifies periodic occurrences of events** dThe element [PeriodicEventTriggering](#page-130-2) is used to specify the characteristics of a timing description event which occurs periodic.c*[\(RS\\_TIMEX\\_-](#page-16-2) [00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00006,](#page-17-4) [RS\\_TIMEX\\_00008,](#page-18-10) [RS\\_TIMEX\\_-](#page-18-11)*

PeriodicEventTriggering

MultidimensionalTime

<span id="page-130-2"></span>**Figure 7.2: PeriodicEventTriggering**

Additionally, it is possible to soften the strictness of the periodic occurrence behavior by specifying a jitter,

<span id="page-130-5"></span>MultidimensionalTime 1 aggr The minimum time distance between two consecutive

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

occurrences of the associated event. **Tags:**xml.sequenceOffset=10

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The PeriodicEventTriggering describes the behavior of an event with a strict periodic occurrence pattern,

<span id="page-130-4"></span>jitter MultidimensionalTime 1 aggr The maximum jitter of the periodic event occurrence.

**Table 7.3: PeriodicEventTriggering**

131 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

so that there can be a deviation from the period up to the size of the jitter. *Base ARObject*, *[EventTriggeringConstraint](#page-129-2)*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-22-3)*

<span id="page-130-3"></span>period MultidimensionalTime 1 aggr The period of the event occurrence.

+period 1 +jitter 1 +minimumInterArrivalTime 1

EventTriggeringConstraint

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-22-3)*, *[Traceable](#page-259-0)*

event [TimingDescriptionEvent](#page-81-0) 1 ref The referenced timing event

*Class EventTriggeringConstraint* (abstract)

<span id="page-130-0"></span>**7.1.1 PeriodicEventTriggering**

*Class* **PeriodicEventTriggering**

*[00015\)](#page-18-11)*

minimumInter ArrivalTime

[Triggering,](#page-130-2) [SporadicEventTriggering](#page-135-2) *Attribute Type Mult. Kind Note*

> + cseCode: CseCodeType + cseCodeFactor: Integer

given by the period attribute.

*Attribute Type Mult. Kind Note*

*[Constraint](#page-22-3)*, *[Traceable](#page-259-0)*

The Periodic Event Triggering is characterized by the following parameters:

The listed parameters are required ones and are described in the following.

**Period** This parameter [period](#page-130-3) specifies the periodic distance between subsequent

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-130-5) speci-

<span id="page-131-0"></span>**[constr\_4543] Maximum value of the parameter [minimumInterArrivalTime](#page-130-5)** dThe value of the parameter [minimumInterArrivalTime](#page-130-5) shall be less than or equal

Let t<sup>n</sup> be the point-in-time of the n-th occurrence of the event. A Periodic Event Triggering Constraint is satisfied if, and only if at least one reference point-in-time treference exists such that for every occurrence of the event at t<sup>n</sup> the following holds true: treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter and for all of those event occurrences the minimum distance shall be less than or equal to [mini-](#page-130-5)

∃treference | ∀n : treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter

of [jitter](#page-130-4) is greater than or equal the value of the parameter [period](#page-130-3).

Figure [7.3](#page-132-1) illustrates the parameters of the [PeriodicEventTriggering](#page-130-2). The upper part of this figure shows the case that the value of [jitter](#page-130-4) is less than the value of the parameter [period](#page-130-3); whereas the lower part of this figure shows the case that the value

132 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

fies the minimum distance between subsequent occurrences of the event. Note, that if the value of the parameter [minimumInterArrivalTime](#page-130-5) is less than the value of the parameter [period](#page-130-3) minus the value of the parameter [jitter](#page-130-4), then the parameter [minimumInterArrivalTime](#page-130-5) has no effect on the properties of

**Jitter** This parameter [jitter](#page-130-4) specifies the maximum deviation from the period.

• Period

• Jitter

• Minimum Inter-Arrival Time

occurrences of the event.

the value of the parameter [period](#page-130-3).c*()*

[mumInterArrivalTime](#page-130-5).

the periodic event triggering constraints.

AND ∀n : tn+1 − t<sup>n</sup> ≤ minimumInterArrivalT ime

<span id="page-132-1"></span>**Figure 7.3: Parameters characterizing the Periodic Event Triggering**

A Periodic Event Triggering Constraint is specified with the following parameters: [pe](#page-130-3)[riod](#page-130-3) is six milliseconds (6ms) and [jitter](#page-130-4) is two milliseconds (2ms). In other words, one imposes a timing constraint on an event to occur every six milliseconds and specifies that a deviation of two milliseconds is tolerable. In addition, it is assumed that the [minimumInterArrivalTime](#page-130-5) is one millisecond (1ms) and therefore has no impact on the timing of the event's occurrences. This timing constraint is shown in Figure [7.4.](#page-132-2) The repeating gray-colored rectangles in this figure indicate the time intervals during which the event may occur; in other words it marks the subsequent time intervals the

<span id="page-132-2"></span>**Figure 7.4: Example of a Periodic Event Triggering Constraint**

133 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-132-0"></span>**7.1.1.1 Examples**

event is expected to occur.

The following figures show various event occurrences recorded during the observation of a system subject to analysis. The time interval for the observation is given by tend−observation−tstart−observation. In the given example the system is observed for a period

The subsequent event occurrences shown in Figure [7.5](#page-133-0) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-130-3) and

<span id="page-133-0"></span>**Figure 7.5: Event occurrences satisfying the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [7.6](#page-133-1) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-130-3) and [jitter](#page-130-4). In contrast to the example shown in Figure [7.5](#page-133-0) the reference point-in-time is

<span id="page-133-1"></span>**Figure 7.6: Event occurrences satisfying the given Period Event Triggering Constraint shown in the example at the beginning of this subsection, but with another reference**

134 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**shown in the example at the beginning of this subsection.**

of 33.6 milliseconds.

[jitter](#page-130-4).

another one.

**point-in-time** treference**.**

The subsequent event occurrences shown in Figure [7.7](#page-134-0) violate the given periodic event triggering constraint, because the fifth occurrence of the event does not happen in its corresponding time interval given by [period](#page-130-3) and [jitter](#page-130-4). In other words, there does not exist a reference point-in-time that ensures that all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-130-3) and [jitter](#page-130-4). And this results in a violation of the parameters [period](#page-130-3)

<span id="page-134-0"></span>**Figure 7.7: Event occurrences violating the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [7.8](#page-134-1) violate the given periodic event triggering constraint, because the fourth occurrence of the event does not happen in its corresponding time interval given by [period](#page-130-3) and [jitter](#page-130-4). In other words, the fourth occurrence of the event happens in the time interval the fifth occurrence of the event

<span id="page-134-1"></span>**Figure 7.8: Event occurrences satisfying the given Period Event Triggering Constraint**

135 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**shown in the example at the beginning of this subsection.**

happens and therefore violates the specified [jitter](#page-130-4).

**shown in the example at the beginning of this subsection.**

and [jitter](#page-130-4).

EventTriggeringConstraint

Jitter=max |nthPeriod - standardPeriod|

occurrences of the associated event. **Tags:**xml.sequenceOffset=20

occurrences of the associated event. **Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=40

<span id="page-135-3"></span>MultidimensionalTime 1 aggr The maximum time distance between two consecutive

<span id="page-135-4"></span>MultidimensionalTime 1 aggr The minimum time distance between two consecutive

<span id="page-135-0"></span>**7.1.2 SporadicEventTriggering**

+ cseCode: CseCodeType + cseCodeFactor: Integer

*Class* **SporadicEventTriggering**

• Minimum Inter-Arrival Time

maximumInter ArrivalTime

minimumInter ArrivalTime

*[Constraint](#page-22-3)*, *[Traceable](#page-259-0)*

*Attribute Type Mult. Kind Note*

<span id="page-135-1"></span>**[TPS\_TIMEX\_00011] [SporadicEventTriggering](#page-135-2) specifies sporadic occurrences of events** dThe element [SporadicEventTriggering](#page-135-2) is used to specify the characteristics of a timing description event which occurs sporadic.c*[\(RS\\_TIMEX\\_-](#page-16-2)*

SporadicEventTriggering

MultidimensionalTime

<span id="page-135-2"></span>**Figure 7.9: SporadicEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The SporadicEventTriggering describes the behavior of an event which occurs occasionally or singly. *Base ARObject*, *[EventTriggeringConstraint](#page-129-2)*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-22-3)*

<span id="page-135-6"></span>jitter MultidimensionalTime 0..1 aggr The maximum jitter of the sporadic event occurrence.

**Table 7.4: SporadicEventTriggering**

This is a generalization of the periodic event triggering described in subsection [7.1.1.](#page-130-0) The difference is that the event can, but not necessarily shall occur. For this reason, there is one additional parameter required for the specification of the [Spo](#page-135-2)[radicEventTriggering](#page-135-2), namely the [maximumInterArrivalTime](#page-135-3), which spec-

136 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-135-5"></span>period MultidimensionalTime 0..1 aggr The period of the event occurrence.

ifies the largest possible time distance between two event occurrences.

The Sporadic Event Triggering is characterized by the following parameters:

+jitter 0..1 +minimumInterArrivalTime 1 +maximumInterArrivalTime 1 +period 0..1

*[00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00006,](#page-17-4) [RS\\_TIMEX\\_00008\)](#page-18-10)*

• Maximum Inter-Arrival Time

eters of the [SporadicEventTriggering](#page-135-2).

sequent occurrences of the event.

<span id="page-136-0"></span>**7.1.3 ConcretePatternEventTriggering**

This describes events which occur following a known pattern.

*[RS\\_TIMEX\\_00008\)](#page-18-10)*

The first two parameters are required ones and the last two parameters are optional. These parameters are described in the following and Figure [7.10](#page-136-2) illustrates the param-

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-135-4) specifies the minimum distance between subsequent occurrences of the event.

**Maximum Inter-Arrival Time** This parameter [maximumInterArrivalTime](#page-135-3) specifies the maximum distance between subsequent occurrences of the event.

**Period** This optional parameter [period](#page-135-5) specifies the periodic distance between sub-

**Jitter** This optional parameter [jitter](#page-135-6) specifies the maximum deviation from the pe-

<span id="page-136-2"></span>**Figure 7.10: Parameters characterizing the Sporadic Event Triggering**

<span id="page-136-1"></span>**[TPS\_TIMEX\_00012] [ConcretePatternEventTriggering](#page-137-0) specifies concrete pattern of occurrences of events** dThe element [ConcretePatternEventTrig](#page-137-0)[gering](#page-137-0) is used to specify the characteristics of a timing description event which occurs as a concrete pattern.c*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00006,](#page-17-4)*

137 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

• Period

• Jitter

riod.

EventTriggeringConstraint

ConcretePatternEventTriggering

<span id="page-137-0"></span>MultidimensionalTime

**Figure 7.11: ConcretePatternEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The ConcretePatternEventTriggering describes the behavior of an event, which occurs following a

*Base ARObject*, *[EventTriggeringConstraint](#page-129-2)*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-22-3)*

<span id="page-137-2"></span>offset MultidimensionalTime 1..\* aggr The offset for each occurrence of the event in the

<span id="page-137-4"></span>patternJitter MultidimensionalTime 0..1 aggr The optional parameter "Pattern Jitter" specifies the

<span id="page-137-3"></span>patternPeriod MultidimensionalTime 0..1 aggr The optional parameter "Pattern Period" specifies the

**Table 7.5: ConcretePatternEventTriggering**

The Concrete Pattern Event Triggering is characterized by the following parameters:

The first two parameters are required ones, whereas the two last parameters are optional. The parameters are described in the following and are illustrated in Figure [7.12](#page-138-0)

138 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-137-1"></span>patternLength MultidimensionalTime 1 aggr The length of the observed time interval.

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

*[Constraint](#page-22-3)*, *[Traceable](#page-259-0)*

• Pattern Length

• Pattern Period

• Pattern Jitter

• Offset

and Figure [7.13.](#page-139-2)

**Pattern Length** This parameter [patternLength](#page-137-1) specifies the time interval the pat-

**Offset** This parameter [offset](#page-137-2) specifies a list of point-in-times in the time interval

**Pattern Period** This optional parameter [patternPeriod](#page-137-3) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-137-4) specifies the maximum devi-

The constraints listed below apply to the [ConcretePatternEventTriggering](#page-137-0) and

<span id="page-138-1"></span>**[constr\_4519] Specifying [patternLength](#page-137-1)** dThe [patternLength](#page-137-1) shall be specified

<span id="page-138-2"></span>**[constr\_4544] Specifying [patternLength](#page-137-1), [patternJitter](#page-137-4) and [patternPe](#page-137-3)[riod](#page-137-3)** dThe pattern length, pattern jitter and pattern period shall be specified such that the following holds: [patternLength](#page-137-1) + [patternJitter](#page-137-4) < [patternPeriod](#page-137-3).c*()*

<span id="page-138-0"></span>**Figure 7.12: Parameters characterizing the Concrete Pattern Event Triggering**

139 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

shall be considered when using this event triggering constraint.

such that the following holds: 0 ≤ max([offset](#page-137-2)) ≤ [patternLength](#page-137-1).c*()*

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-137-3)

given by the parameter [patternLength](#page-137-1) at which the event occurs.

tern occurs in.

[riod](#page-137-3).

<span id="page-139-2"></span>**Figure 7.13: Parameters characterizing the Concrete Pattern Event Triggering when pe-**

<span id="page-139-1"></span>**[TPS\_TIMEX\_00013] [BurstPatternEventTriggering](#page-140-0) specifies burst of occurrences of events** dThe element [BurstPatternEventTriggering](#page-140-0) is used to specify the characteristics of a timing description event which occurs as a burst.c*[\(RS\\_-](#page-16-2)*

The purpose of the [BurstPatternEventTriggering](#page-140-0) is to describe a burst of occurrences of one and the same event. The Burst Pattern Event Triggering is characterized

The first three parameters are required ones, whereas the last three parameters are

140 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*[TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00006,](#page-17-4) [RS\\_TIMEX\\_00008\)](#page-18-10)*

**riodically being repeated**

by the following parameters:

• Minimum Inter Arrival Time

• Maximum Number of Occurrences

• Minimum Number of Occurrences

• Pattern Length

• Pattern Period

• Pattern Jitter

optional.

<span id="page-139-0"></span>**7.1.4 BurstPatternEventTriggering**

EventTriggeringConstraint

BurstPatternEventTriggering

MultidimensionalTime

<span id="page-140-0"></span>**Figure 7.14: BurstPatternEventTriggering**

<span id="page-140-3"></span>PositiveInteger 1 attr The maximum number of event occurrences within the

<span id="page-140-4"></span>PositiveInteger 0..1 attr The minimum number of event occurrences within the

Period".

<span id="page-140-2"></span>MultidimensionalTime 1 aggr The parameter "Minimum Inter-Arrival Time" specifies the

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

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* A BurstPatternEventTriggering describes the maximum number of occurrences of the same event in a given time interval. This is typically used to model a worst case activation scenario. *Base ARObject*, *[EventTriggeringConstraint](#page-129-2)*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-22-3)*

<span id="page-140-6"></span>patternJitter MultidimensionalTime 0..1 aggr The optional parameter "Pattern Jitter" specifies the

<span id="page-140-1"></span>patternLength MultidimensionalTime 1 aggr The parameter "Pattern Length" specifies the duration of

<span id="page-140-5"></span>patternPeriod MultidimensionalTime 0..1 aggr The optional parameter "Pattern Period" specifies the

**Table 7.6: BurstPatternEventTriggering**

The parameters are described in the following and are illustrated in Figure [7.15](#page-142-0) and

**Pattern Length** This parameter [patternLength](#page-140-1) specifies the duration of the time

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-140-2) speci-

141 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

interval within which the event repeatedly occurs. The event occurs at arbitrary

fies the minimum distance between subsequent occurrences of the event within

+patternLength 1 +minimumInterArrivalTime 1 +patternPeriod 0..1 +patternJitter 0..1

+ maxNumberOfOccurrences: PositiveInteger + minNumberOfOccurrences: PositiveInteger [0..1]

+ cseCode: CseCodeType + cseCodeFactor: Integer

*[Constraint](#page-22-3)*, *[Traceable](#page-259-0)*

*Attribute Type Mult. Kind Note*

points in time within the given time interval.

the given time interval.

*Class* **BurstPatternEventTriggering**

maxNumberOf Occurrences

minimumInter ArrivalTime

minNumberOf Occurrences

Figure [7.16.](#page-142-1)

**Maximum Number of Occurrences** This parameter [maxNumberOfOccurrences](#page-140-3)

**Minimum Number of Occurrences** This optional parameter [minNumberOfOccur-](#page-140-4)

**Pattern Period** This optional parameter [patternPeriod](#page-140-5) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-140-6) specifies the maximum devi-

The constraints listed below apply to the [BurstPatternEventTriggering](#page-140-0) and shall

<span id="page-141-0"></span>**[constr\_4505] Specifying minimum and maximum number of occurrences** dThe minimum and maximum number of occurrences shall be specified such that the follow-

<span id="page-141-1"></span>**[constr\_4506] Specifying minimum inter-arrival time and pattern length** dThe minimum inter-arrival time and pattern length shall be specified such that the following

<span id="page-141-2"></span>**[constr\_4507] Specifying pattern length, pattern jitter and patter period** dThe pattern length, pattern jitter and pattern period shall be specified such that the following

142 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ing holds: 0 ≤ [minNumberOfOccurrences](#page-140-4) ≤ [maxNumberOfOccurrences](#page-140-3).c*()*

be considered when using this event triggering constraint.

holds: 0 < [minimumInterArrivalTime](#page-140-2) ≤ [patternLength](#page-140-1).c*()*

holds: [patternLength](#page-140-1) + [patternJitter](#page-140-6) < [patternPeriod](#page-140-5).c*()*

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-140-5)

[rences](#page-140-4) specifies the minimum number of times the event occurs within the given time interval. In other words, this parameter specifies the least number of times the event occurs in the given time interval. The value zero (0) for this parameter

[maxNumberOfOccurrences](#page-140-3).

is permitted.

[riod](#page-140-5).

specifies the maximum number of times the event can occur within the time interval. In other words, the event may never occur or any number of times between one (1) and the specified maximum number of occurrences. If the parameter [minNumberOfOccurrences](#page-140-4) is specified then the event occurs at least the number of times specified by [minNumberOfOccurrences](#page-140-4) and at maximum by

<span id="page-142-0"></span>**Figure 7.15: Parameters characterizing the Burst Pattern Event Triggering**

<span id="page-142-1"></span>**Figure 7.16: Parameters characterizing the Burst Pattern Event Triggering when periodi-**

143 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**cally being repeated**

ConfidenceInterval

+ propability: Float

<span id="page-143-0"></span>**7.1.5 ArbitraryEventTriggering**

<span id="page-143-1"></span>**[TPS\_TIMEX\_00014] [ArbitraryEventTriggering](#page-143-2) specifies arbitrary occurrences of an event** dThe element [ArbitraryEventTriggering](#page-143-2) is used to specify the characteristics of a timing description event which occurs arbitrary.c*[\(RS\\_TIMEX\\_-](#page-16-2)*

MultidimensionalTime

The primary purpose of this event triggering is to abstract event occurrences captured by data acquisition

MultidimensionalTime 1..\* aggr The nth array element describes the maximum distance

**Tags:**

5

144 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

occurrences.

**Tags:**xml.sequenceOffset=30

for the minimumDistance.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=20 xml.typeElement=false

that can be observed for a sample of n+1 event

This is an array with an identical number of elements as

<span id="page-143-2"></span>**Figure 7.17: ArbitraryEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The ArbitraryEventTriggering describes that an event occurs occasionally, singly, irregularly or randomly.

tools (background debugger, trace analyzer, etc.) during system runtime. *Base ARObject*, *[EventTriggeringConstraint](#page-129-2)*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-22-3)*

[ConfidenceInterval](#page-144-0) \* aggr List of confidence intervals.

+confidenceInterval

+maximumDistance 1..\* +upperBound 1

0..\*

*[00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00006,](#page-17-4) [RS\\_TIMEX\\_00008\)](#page-18-10)*

EventTriggeringConstraint

+minimumDistance 1..\* +lowerBound 1

This describes the occasional occurrence of a timing event.

ArbitraryEventTriggering

+ cseCode: CseCodeType + cseCodeFactor: Integer

*Class* **ArbitraryEventTriggering**

confidence Interval

<span id="page-143-3"></span>maximum Distance

*[Constraint](#page-22-3)*, *[Traceable](#page-259-0)*

*Attribute Type Mult. Kind Note*

that can be observed for a sample of n+1 event

This is an array with an identical number of elements as

4

<span id="page-144-0"></span>**Table 7.7: ArbitraryEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* Additionally to the list of measured distances of event occurrences, a confidence interval can be specified for the expected distance of two consecutive event occurrences with a given probability.

lowerBound MultidimensionalTime 1 aggr The lower bound of the expected distance of two

upperBound MultidimensionalTime 1 aggr The upper bound of the expected distance of two

The Arbitrary Event Triggering is characterized by the following parameters:

illustrates the parameters of the [ArbitraryEventTriggering](#page-143-2).

propability [Float](#page-240-2) 1 attr The probability for the measured lower and upper bound

**Table 7.8: ConfidenceInterval**

In contrast to the [ConcretePatternEventTriggering](#page-137-0), this event triggering is not as strict to the occurrence of an event, but generally describes event occurrences.

These parameters are required ones and are described in the following. Figure [7.18](#page-145-2)

**Minimum Distance** The parameter [minimumDistance](#page-144-1) specifies the minimum dis-

**Maximum Distance** The parameter [maximumDistance](#page-143-3) specifies the maximum dis-

145 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

<span id="page-144-1"></span>minimum Distance

is used to specify the amount of time

<span id="page-145-2"></span>**Figure 7.18: Parasmeters characterizing the Arbitrary Event Triggering**

<span id="page-145-1"></span>**[TPS\_TIMEX\_00004] [LatencyTimingConstraint](#page-147-0) specifies latency constraints**

that elapses between the occurrence of any two timing description events.c*[\(RS\\_-](#page-16-2)*

For example, this can be the time it takes for a packet of data on a bus network to get from one designated point to another, or the time it takes for a task to be executed on

In the timing specification a [LatencyTimingConstraint](#page-147-0) is associated with one [TimingDescriptionEventChain](#page-120-0), and specifies the minimum and/or maximum time duration between the occurrence of the stimulus and the occurrence of the corresponding response of that chain. However, in multi-rate networks, data can get lost or get duplicated because of potential different producer and consumer periods. Data loss occurs, if the consumer's period is greater than the producer's period (undersampling). Accordingly, data duplication occurs, if the consumer's period is smaller than

146 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*[TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00012,](#page-18-12) [RS\\_TIMEX\\_00015\)](#page-18-11)*

the producer's period (oversampling). This is depicted in figure [7.19.](#page-146-0)

<span id="page-145-0"></span>**7.2 LatencyTimingConstraint**

a processor.

<span id="page-145-3"></span><sup>1</sup>A synonym for delay

dThe element [LatencyTimingConstraint](#page-147-0)[1](#page-145-3)

<span id="page-146-0"></span>**Figure 7.19: Loss and duplication of data due to under- and oversampling.**

Considering under- and oversampling, two end-to-end latency semantics are of interest for automotive systems and can thus be expressed with the AUTOSAR timing extensions. These are the *age* of a certain response and the *reaction* to a certain stimulus.

The *data age timing constraint* is mainly important in control engineering, but may appear in all domains. Here the focus is from the response perspective rather than from the stimulus perspective. In other words, the assumption is that last is best, i.e., it is accepted/tolerated that a value is overwritten along the path from stimulus to response. When for example an actuator value is periodically updated, it is of importance that the corresponding input values are not too old. In this case the constrained time of

The *reaction time constraint* is utilized when the first reaction to a stimulus is of importance. This is usually the case in body electronics, but may also be the case in other domains. One example is the time it takes from a button is pressed to the light is switched on. Another example, from the chassis domain, is the time from the brake pedal is pressed until the brakes are activated. In both cases the constrained time of importance is the delay from a given stimulus to the first corresponding response.

147 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

importance is the delay from the latest stimulus to a given response.

TimingDescription

TimingDescription

TimingDescriptionEventChain

+segment 1..\*

+scope 1

+maximum 1 +response 1

<span id="page-147-0"></span>**Figure 7.20: Latency constraint**

Two latency constraint types are of interest for automotive systems. These are the age of a certain

In contrast to OffsetTimingConstraint, a causal dependency between the stimulus and response event of

1 attr The specific type of this latency constraint.

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=30

1 ref The event chain that defines the scope of the constraint.

stimulus and the occurrence of the corresponding response of the associated event chain.

stimulus and the occurrence of the corresponding response of the associated event chain.

stimulus and the occurrence of the corresponding response of the associated event chain.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint *Note* This constraint type restricts the time duration between the occurrence of the stimulus and the

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-22-3)*, *[Traceable](#page-259-0)*

<span id="page-147-1"></span>maximum MultidimensionalTime 1 aggr The maximum latency between the occurrence of the

<span id="page-147-2"></span>minimum MultidimensionalTime 1 aggr The minimum latency between the occurrence of the

<span id="page-147-3"></span>nominal MultidimensionalTime 1 aggr The nominal latency between the occurrence of the

**Table 7.9: LatencyTimingConstraint**

148 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TimingDescriptionEvent

Identifiable Traceable TimingConstraint

+minimum 1 +stimulus 1

occurrence of the corresponding response of that chain.

response and the reaction to a certain stimulus.

the associated event chain is required.

*Attribute Type Mult. Kind Note*

[LatencyConstraintType](#page-148-2)

+nominal 1

LatencyTimingConstraint + latencyConstraintType: LatencyConstraintTypeEnum

MultidimensionalTime

«enumeration» LatencyConstraintTypeEnum

> + cseCode: CseCodeType + cseCodeFactor: Integer

*Class* **LatencyTimingConstraint**

[Enum](#page-148-2)

scope [TimingDescriptionEvent](#page-120-0) [Chain](#page-120-0)

 reaction age

latency ConstraintType

*Enumeration* **LatencyConstraintTypeEnum**

constrained.

latency of the event chain in the scope.

semantics has to be specified.

equal.

<span id="page-148-0"></span>**7.3 AgeConstraint**

shall have the specified data age.

*Literal Description*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint

reaction In this case, the latency constraint is seen from the perspective of the stimulus event of the associated

**Table 7.10: LatencyConstraintTypeEnum**

The attributes [minimum](#page-147-2), [maximum](#page-147-1), and [nominal](#page-147-3) of a [LatencyTimingConstraint](#page-147-0) can be used to define a lower and upper bound, as well as a nominal value for the

• In systems without over- and undersampling, *age* and *reaction* are the same. But timing constraints are implementation-independent. Thus, at specification time when the implementation is not necessarily known, the correct latency constraint

• The minimum reaction and the minimum age latency of an event chain are always

Sometimes it is necessary to specify the age of data, when it arrives at a component on its required port with [SenderReceiverInterface](#page-251-0). If the sender of the data is known, a [TimingDescriptionEventChain](#page-120-0) can be defined from the sender to the receiver port and a [LatencyTimingConstraint](#page-147-0) with *age* semantic represents the specification of the data age. However, the actual sender of the data may be unknown. In this case the definition of a [TimingDescriptionEventChain](#page-120-0) is not possible.

<span id="page-148-1"></span>**[TPS\_TIMEX\_00005] [AgeConstraint](#page-149-0) to specify age constraints** dThe element [AgeConstraint](#page-149-0) is used to specify a minimum and maximum age that is tolerated when a variable data prototypes is received.c*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00009\)](#page-18-9)*

Instead of an event chain, the scope of an age constraint is a [TDEventVariableDat](#page-85-2)[aPrototype](#page-85-2). Every time the scoped event occurs, the [VariableDataPrototype](#page-260-1)

At a later stage during the development, when the refined software architecture exposes the relation between the actual sender of the data and the receiver, an event chain between the sending and receiving point in time shall be defined and associated

149 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The application of latency constraints leads to some interesting observations:

<span id="page-148-2"></span>associated event chain. Given a certain response event, the age interval of the latest stimulus is

event chain. Given a certain stimulus event, the reaction interval of the first response is constrained.

age In this case, the latency constraint is seen from the perspective of the response event of the

*Note* This is used to describe the type of the latency timing constraint.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

TimingDescription

TimingDescriptionEvent

+scope 0..1

with a [LatencyTimingConstraint](#page-147-0) (see [7.2\)](#page-145-0) in order to refine the previous defined

Typically, the age constraint restricts the time interval between the physical creation of the original sensor data by the corresponding sensor hardware and the availability of

**Figure 7.21: Age constraint**

An [AgeConstraint](#page-149-0) can define a minimum and maximum age for the [VariableDat-](#page-260-1)

<span id="page-149-1"></span>**[constr\_4504] Restricted usage of [AgeConstraint](#page-149-0)** dAn [AgeConstraint](#page-149-0) shall only be defined for events of type [TimingDescriptionEvent](#page-81-0) associated with the

[aPrototype](#page-260-1) referenced by the [TDEventVariableDataPrototype](#page-85-2) scope.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::AgeConstraint

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-22-3)*, *[Traceable](#page-259-0)*

A minimum and a maximum age can be specified.

maximum MultidimensionalTime 0..1 aggr The maximum age. minimum MultidimensionalTime 0..1 aggr The minimum age.

*Attribute Type Mult. Kind Note*

*Note* The AgeConstraint is used to impose a constraint on an Timing Description Event referenced by the

scope [TimingDescriptionEvent](#page-81-0) 0..1 ref The scope of an AgeConstraint is any TimingDescription

**Table 7.11: AgeConstraint**

150 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Event that indicates any receipt of data.

the data in the communication buffer (of the RTE) of the receiving SWC.

Identifiable Traceable

TimingConstraint

AgeConstraint

MultidimensionalTime

+minimum 0..1 +maximum 0..1

+ cseCode: CseCodeType + cseCodeFactor: Integer

receipt and reading of data.c*()*

<span id="page-149-0"></span>scope.

*Class* **AgeConstraint**

age constraint.

<span id="page-150-1"></span>**7.4 SynchronizationTimingConstraint**

synchronization constraints are used.

*[RS\\_TIMEX\\_00008,](#page-18-10) [RS\\_TIMEX\\_00017\)](#page-18-13)*

*Class* **SynchronizationTimingConstraint**

with regard to synchronization.

two scenarios are supported:

*Attribute Type Mult. Kind Note*

[EventOccurrenceKind](#page-151-0)

[SynchronizationType](#page-151-1)

<span id="page-150-0"></span>Constraint

supported:

interval.

<span id="page-150-4"></span>[Enum](#page-151-0)

<span id="page-150-5"></span>[Enum](#page-151-1)

scope [TimingDescriptionEvent](#page-120-0) [Chain](#page-120-0)

event

OccurrenceKind

synchronization ConstraintType

event chains [\(7.4.1\)](#page-152-0).

The objective of synchronization in a distributed environment is to establish and maintain a consistent time base for the interaction between different subsystems, in order to obtain correct runtime order and avoid unexpected race conditions. While mechanisms to establish synchronization need to be provided at the implementation level, the necessity for synchronization needs to be expressed at design level. For this purpose,

<span id="page-150-2"></span>**[TPS\_TIMEX\_00006] [SynchronizationTimingConstraint](#page-150-0) specifies synchronicity constraints** dThe element [SynchronizationTimingConstraint](#page-150-0) is used to specify a synchronization constraint among the occurrences of two or more timing description events.c*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00007,](#page-17-5)*

A [SynchronizationTimingConstraint](#page-150-0) is imposed either on events [\(7.4.2\)](#page-154-0) or on

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

*Note* This constraint is used to restrict the timing behavior of different, but correlated events or event chains,

stimuli, where the stimuli shall occur synchronously with respect to a predefined tolerance. In case of imposing a synchronization timing constraint on events the following two scenarios are

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-22-3)*, *[Traceable](#page-259-0)*

scopeEvent [TimingDescriptionEvent](#page-81-0) \* ref The events that are in the scope of the constraint.

**Table 7.12: SynchronizationTimingConstraint**

151 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-150-3"></span>tolerance MultidimensionalTime 1 aggr The maximum time interval, within which the

Thereby, in case of imposing a synchronization timing constraint on events or event chains the following

1) [synchronizationConstraintType=responseSynchronization] Events: An arbitrary number of correlated events which play the role of responses shall occur synchronously with respect to a predefined tolerance. Event Chains: An arbitrary number of correlated event chains with a common stimulus, but different responses, where the responses shall occur synchronously with respect to a predefined tolerance. 2) [synchronizationConstraintType=stimulusSynchronization] Events: An arbitrary number of correlated events which play the role of stimuli shall occur synchronously with respect to a predefined tolerance. Event Chains: An arbitrary number of correlated event chains with a common response, but different

1) [eventOccurrenceKind=singleOccurrence] Any of the events shall occur only once in the given time

2) [eventOccurrenceKind=multipleOccurrences] Any of the events may occur more than once in the given time interval. In other words multiple occurrences of an event within the given time interval are permitted.

0..1 attr The specific occurrence kind of an event occurring within

\* ref The event chains that are in the scope of the constraint.

1 attr The specific type of this synchronization constraint.

synchronized events shall occur.

the given time interval.

*Enumeration* **EventOccurrenceKindEnum**

*Enumeration* **SynchronizationTypeEnum**

Constraint

*Literal Description*

*Literal Description*

multiple Occurrences

response Synchronization

stimulus Synchronization

the same time.c*()*

<span id="page-151-0"></span>Constraint

**Tags:**atp.EnumerationLiteralIndex=0 singleOccurrence Specifies that an event shall occur only once in a given time interval. **Tags:**atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

Specifies that an event may occur more than once in a given time interval.

<span id="page-151-1"></span>**Table 7.13: EventOccurrenceKindEnum**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

<span id="page-151-2"></span>In case that the Synchronization Timing Constraint is specified for event chains, the response events of the associated event chains shall occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events shall occur synchronously with respect to the specified tolerance. All associated events represent the response events of a common stimulus event, even such a stimulus event is not known yet or not

<span id="page-151-3"></span>In case that the Synchronization Timing Constraint is specified for event chains, the stimulus events of the associated event chains shall occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events shall occur synchronously with respect to the specified tolerance. All associated events represent the stimulus events of a common response event, even such a response event is not known yet or not

*Note* This is used to describe the type of the synchronization timing constraint.

available in the scope of the model. **Tags:**atp.EnumerationLiteralIndex=0

available in the scope of the model. **Tags:**atp.EnumerationLiteralIndex=1

associated event chains shall have the same stimulus event.

associated event chains shall have the same response event.

**Table 7.14: SynchronizationTypeEnum**

<span id="page-151-4"></span>**[constr\_4522] [SynchronizationTimingConstraint](#page-150-0) shall either reference events or event chains** dThe [SynchronizationTimingConstraint](#page-150-0) shall either reference timing description events or timing description event chains, but not both at

152 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* This is used to describe the type of the occurrence of an event within a given time interval.

<span id="page-152-0"></span>**7.4.1 SynchronizationTimingConstraint on Event Chains**

SynchronizationTimingConstraint

MultidimensionalTime + cseCode: CseCodeType + cseCodeFactor: Integer

synchronization) they shall have the same stimulus event (fork).

**Figure 7.22: Synchronization Timing Constraint on Event Chains**

The purpose of the [SynchronizationTimingConstraint](#page-150-0) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. In the former case (stimulus synchronization) the referenced event chains shall have the same response event (join), or in the latter case (response

The [SynchronizationTimingConstraint](#page-150-0) is characterized by the following pa-

The parameters are described in the following and are illustrated in Figure [7.23](#page-153-0) and

**Tolerance** The parameter [tolerance](#page-150-3) specifies the time interval within which the ref-

153 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

+ eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum

+tolerance 1

«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

«enumeration» EventOccurrenceKindEnum

 singleOccurrence multipleOccurrences

rameters:

Figure [7.24.](#page-153-1)

• Tolerance

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

Identifiable Traceable TimingConstraint

AUTOSAR CP R21-11

TimingDescription

TimingDescriptionEventChain

+scope

0..\*

**Event Occurrence Kind** The optional parameter [eventOccurrenceKind](#page-150-4) specifies

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-150-5)

<span id="page-153-2"></span>**[constr\_4514] [SynchronizationTimingConstraint](#page-150-0) shall reference at least two event chains** dIn the case, that the [SynchronizationTimingConstraint](#page-150-0) is imposed on event chains then at least two (2) timing description event chains shall be

<span id="page-153-3"></span>**[constr\_4521] Specifying attribute [synchronizationConstraintType](#page-150-5)** dThe attribute [synchronizationConstraintType](#page-150-5) shall be specified if the [Synchroniza-](#page-150-0)

<span id="page-153-0"></span>**Figure 7.23: Parameters characterizing the Synchronization Timing Constraint imposed**

<span id="page-153-1"></span>**Figure 7.24: Parameters characterizing the Synchronization Timing Constraint imposed**

154 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[tionTimingConstraint](#page-150-0) is imposed on event chains.c*()*

**on the stimulus events of event chains.**

**on the response events of event chains.**

occur multiple times (multiple occurrences) in the given time interval.

referenced.c*()*

whether the referenced events shall occur only once (single occurrence) or may

[straintType](#page-150-5) specifies whether the [SynchronizationTimingConstraint](#page-150-0) is imposed on the stimulus or response events of the referenced event chains.

An example for synchronizing on *stimuli* of event chains would be an adaptive cruise control that expects data from different sensors, which shall be sampled (quasi) simul-

An example for synchronizing on *responses* of event chains would be the blinking of different indicator lights, which shall occur (quasi) simultaneously with respect to a

As mentioned above, the purpose of the [SynchronizationTimingConstraint](#page-150-0) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. However, in some cases the complete event chains are not entirely known, or not available in the scope of the model, at the point in time the timing constraint shall be specified. For this purpose, the AUTOSAR Timing Extensions allow the specification of synchronization constraints on events. In this case, the events referenced by the constraint are related implicitly, because they have a common stimulus (in case of constraint type [responseSynchronization](#page-151-2) or a common response (in case of constraint type [stimulusSynchronization](#page-151-3) not known

At a later stage during the development, when the refined software architecture exposes the complete event chains (e.g. because the common stimulus gets known), the respective event chains shall be specified and associated with a [Synchroniza](#page-150-0)[tionTimingConstraint](#page-150-0) on event chains (see [7.4.1\)](#page-152-0) in order to refine the previously

**Figure 7.25: Synchronization Timing Constraint on Events**

155 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

taneously with respect to a predefined tolerance.

<span id="page-154-0"></span>**7.4.2 SynchronizationTimingConstraint on Events**

yet, or not available in the scope of the model.

defined [SynchronizationTimingConstraint](#page-150-0) on events.

SynchronizationTimingConstraint

MultidimensionalTime + cseCode: CseCodeType + cseCodeFactor: Integer

+ eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum

+tolerance 1

Identifiable Traceable TimingConstraint

predefined tolerance.

«enumeration» EventOccurrenceKindEnum

«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

 singleOccurrence multipleOccurrences AUTOSAR CP R21-11

TimingDescription

TimingDescriptionEvent

+scopeEvent

0..\*

The purpose of the [SynchronizationTimingConstraint](#page-150-0) is to impose a synchronization constraint among the occurrences of two or more events. The [Synchroniza-](#page-150-0)

[tionTimingConstraint](#page-150-0) is characterized by the following parameters:

The parameters are described in the following and are illustrated in Figure [7.26.](#page-155-0)

**Tolerance** The parameter [tolerance](#page-150-3) specifies the time interval within which the ref-

**Event Occurrence Kind** The parameter [eventOccurrenceKind](#page-150-4) specifies whether

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-150-5)

<span id="page-155-1"></span>**[constr\_4513] [SynchronizationTimingConstraint](#page-150-0) shall reference at least two events** dIn the case, that the [SynchronizationTimingConstraint](#page-150-0) is imposed on events then at least two (2) timing description events shall be referenced.c

<span id="page-155-2"></span>**[constr\_4520] Specifying attribute [synchronizationConstraintType](#page-150-5)** dThe attribute [synchronizationConstraintType](#page-150-5) shall be specified if the [Synchroniza-](#page-150-0)

<span id="page-155-0"></span>**Figure 7.26: Parameter characterizing the Synchronization Constraint**

156 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[nizationTimingConstraint](#page-150-0) have a common stimulus or response.

multiple times (multiple occurrences) in the given time interval.

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

the referenced events shall occur only once (single occurrence) or may occur

[straintType](#page-150-5) specifies whether the associated events of the [Synchro-](#page-150-0)

• Tolerance

*()*

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

[tionTimingConstraint](#page-150-0) is imposed on events.c*()*

<span id="page-156-1"></span>**7.5 SynchronizationPointConstraint**

by the [EOCExecutableEntityRefGroup](#page-162-0)s.

[cutableEntity](#page-238-1)s.c*[\(RS\\_TIMEX\\_00023\)](#page-18-14)*

<span id="page-156-0"></span>+targetEec 0..\*

+sourceEec 0..\*

EOCExecutableEntityRefAbstract EOCExecutableEntityRefGroup

*Class* **SynchronizationPointConstraint**

sourceEec [EOCExecutableEntity](#page-162-0) [RefGroup](#page-162-0)

targetEec [EOCExecutableEntity](#page-162-0) [RefGroup](#page-162-0)

*Attribute Type Mult. Kind Note*

The purpose of the execution order constraint is to specify an order of execution among a number of executable entities. The capabilities of the execution order constraint are not sufficient to *explicitly* express that the execution of one or more executable entities shall be started if and only if one or more other executable entities finished execution. In other words, one or more executable entities shall succeed the execution of one or more other executable entities when those executable entities have all finished their execution. In order to specify this behavior the [SynchronizationPointConstraint](#page-156-0) is used which specifies synchronization points between executable entities, referenced by their corresponding RTE or BSW events, or groups of executable entities specified

<span id="page-156-2"></span>**[TPS\_TIMEX\_00054] [SynchronizationPointConstraint](#page-156-0) explicitly specifies a synchronization point between executable entities** dThe element [Synchroniza](#page-156-0)[tionPointConstraint](#page-156-0) is used to specify synchronization points between [Exe-](#page-238-1)

SynchronizationPointConstraint

**Figure 7.27: Synchronization Point Constraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationPointConstraint *Note* This constraint is used to specify a synchronization point either between groups of executable entities or individual executable entities referenced via their corresponding RTE or BSW events.

sourceEvent [AbstractEvent](#page-224-2) \* ref The executable entities — referenced by their events —

targetEvent [AbstractEvent](#page-224-2) \* ref The executable entities — referenced by their events —

**Table 7.15: SynchronizationPointConstraint**

Note that the element [SynchronizationTimingConstraint](#page-150-0) is also related to synchronization, but this element imposes *temporal* constraints on the occurrence of events, like the occurrence of activation, start and termination of an executable entity. For example, a number of executable entities shall terminate and a number of executable entities shall start within a given time interval. But it is not possible to specify that the executable entities shall terminate in this time interval *before* the executable

157 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

point.

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-22-3)*, *[Traceable](#page-259-0)*

TimingConstraint

AUTOSAR CP R21-11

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

entities start in this time interval. Therefore, this capability is not sufficient to express a

Indeed, it is possible to combine the two constraints, [SynchronizationPointCon](#page-156-0)[straint](#page-156-0) and [SynchronizationTimingConstraint](#page-150-0) in order to specify that a synchronization point between a number of executable entities is mandatory and these

<span id="page-157-1"></span>**[TPS\_TIMEX\_00015] [OffsetTimingConstraint](#page-158-0) specifies offset between occurrences of events** dThe element [OffsetTimingConstraint](#page-158-0) is used to specify an offset between the occurrences of two timing description events.c*[\(RS\\_TIMEX\\_00001,](#page-16-2)*

An [OffsetTimingConstraint](#page-158-0) bounds the time offset between the occurrence of two timing events, without requiring a direct functional dependency between the source

This constraint type is frequently used in combination with the timing event [TDE](#page-100-2)[ventCycleStart](#page-100-2) as source. In this case, the target event (e.g. the start of a [RunnableEntity](#page-248-0)) is in most of the cases functional independent from the the source

**Figure 7.28: Offset Timing Constraint**

158 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+source 1

+target 1

executable entities shall terminate and start within a given time interval.

synchronization point.

and the target.

event.

<span id="page-157-0"></span>**7.6 OffsetTimingConstraint**

*[RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00008\)](#page-18-10)*

OffsetTimingConstraint

Identifiable Traceable TimingConstraint

MultidimensionalTime

+maximum 1

+ cseCode: CseCodeType + cseCodeFactor: Integer

+minimum 1

AUTOSAR CP R21-11

TimingDescription

TimingDescriptionEvent

*Class* **OffsetTimingConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::OffsetConstraint

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-22-3)*, *[Traceable](#page-259-0)*

source [TimingDescriptionEvent](#page-81-0) 1 ref The timing event that the target event is to be

maximum MultidimensionalTime 1 aggr The maximum offset the target event occurs relatively

minimum MultidimensionalTime 1 aggr The mimum offset the target event occurs relatively after

target [TimingDescriptionEvent](#page-81-0) 1 ref The timing event which is expected to occur timely after

**Table 7.16: OffsetTimingConstraint**

<span id="page-158-2"></span>**[TPS\_TIMEX\_00007] [ExecutionOrderConstraint](#page-160-0) specifies sequence of executing executable entities** dThe element [ExecutionOrderConstraint](#page-160-0) is used to specify the order of execution of a number of [ExecutableEntity](#page-238-1)s.c*[\(RS\\_TIMEX\\_-](#page-16-2)*

An [ExecutionOrderConstraint](#page-160-0) can be used in any of the timing views specified by the AUTOSAR Timing Extensions, as long as the [ExecutableEntity](#page-238-1)s and/or the [AbstractEvent](#page-224-2)s to be referenced are available in other AUTOSAR models, namely the Software Component Description and the Basic Software Module Description.

159 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-158-0"></span>dependency between the source and the target.

be followed by a target event occurrence.

source and target event.

<span id="page-158-1"></span>**7.7 ExecutionOrderConstraint**

*[00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00014\)](#page-18-15)*

*Attribute Type Mult. Kind Note*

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

+directSuccessor

ExecutionOrderConstraint + executionOrderConstraintType: ExecutionOrderConstraintTypeEnum [0..1]

EOCExecutableEntityRefAbstract

+orderedElement 1..\*

+nestedElement 0..\*

Identifiable Traceable TimingConstraint

EOCExecutableEntityRef

ExecutableEntity

**Figure 7.29: Specification of execution order constraints using Executable Entities.**

160 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

BswModuleEntity

Identifiable

SwComponentPrototype +executable 0..1

+component 0..1

0..1

«instanceRef» +component

AtpStructureElement RunnableEntity

Identifiable

+ ignoreOrderAllowed: Boolean [0..1] + isEvent: Boolean [0..1]

EOCExecutableEntityRefGroup + maxCycles: Integer [0..1] + maxSlots: Integer [0..1]

+triggeringEvent 0..1

TimingDescriptionEvent

TimingDescription

Implementation

+bswModuleInstance

1..\* {ordered}

+successor

0..\*

0..1

BswImplementation

+ permitMultipleReferencesToEE: Boolean [0..1]

+successor 0..\*

AUTOSAR CP R21-11

AtpInstanceRef

«atpDerived»

+base 0..1

{redefines atpBase}

AtpPrototype

SwComponentType

ComponentInCompositionInstanceRef

0..\* {ordered, subsets atpContextElement}

+contextComponent

CompositionSwComponentType

+baseComposition 0..1

«enumeration» ExecutionOrderConstraintTypeEnum

 ordinaryEOC hierarchicalEOC repetitiveEOC

+directSuccessor 0..\*

ExecutionOrderConstraint + executionOrderConstraintType: ExecutionOrderConstraintTypeEnum [0..1]

Identifiable Traceable TimingConstraint

EOCExecutableEntityRefAbstract

+orderedElement 1..\*

Identifiable

EOCEventRef

AbstractEvent

**Figure 7.30: Specification of execution order constraints using RTE and BSW events.**

161 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint 5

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

<span id="page-160-0"></span>BswEvent

EOCExecutableEntityRefGroup + maxCycles: Integer [0..1] + maxSlots: Integer [0..1]

+triggeringEvent 0..1

TimingDescriptionEvent

TimingDescription

ExecutableEntity BswModuleEntity

Implementation BswImplementation

+bswModuleInstance

+successor

+nestedElement

1..\* {ordered}

0..\*

+successor 0..\*

0..1

+startsOnEvent

1

*Class* **ExecutionOrderConstraint**

+ permitMultipleReferencesToEE: Boolean [0..1]

AUTOSAR CP R21-11

AtpInstanceRef

AtpPrototype

SwComponentType

{redefines atpBase}

ComponentInCompositionInstanceRef

0..\* {ordered, subsets atpContextElement}

«atpDerived»

+base 0..1

SwComponentPrototype

+contextComponent

CompositionSwComponentType

+baseComposition 0..1

AtpStructureElement ExecutableEntity RunnableEntity

4

The various scopes for ExecutionOrderConstraint are described below. Generally, each ExecutionOrder Constraint has a scope of software components and can reference all executable entities available in the corresponding internal behavior (RunnableEntity and BswModuleEntity) either directly or by the events

On VFB level an ExecutionOrderConstraint can be specified for RunnableEntities part of the composition hierarchy referenced by the VfbTiming. The ExecutionOrderConstraint is aggregated by the VfbTiming. On SW-C level an ExecutionOrderConstraint can be specified for RunnableEntities part of the Internal Behavior referenced by the SwcTiming. The ExecutionOrderConstraint is aggregated by the SwcTiming.

On System level an ExecutionOrderConstraint can be specified for RunnableEntities part of the composition hierarchy of the system referenced by the SystemTiming. The ExecutionOrderConstraint is

On BSW Module level, an ExectionOrderConstraint can be specified for BswModuleEntities part of an BswInternalBehavior referenced by the BswModuleTiming. The ExecutionOrderConstraint is aggregated

[Boolean](#page-226-0) 0..1 attr Controls whether the order of execution specified by this

[Boolean](#page-226-0) 0..1 attr Indicates that the ExecutionOrderConstraints permits that

respected (FALSE).

and/or BSW Events (TRUE).

1..\* aggr This aggregation represents an unordered collection of

<span id="page-161-2"></span>or only once (FALSE) in the constraint.

0..1 ref Specifies the composition SW-C type playing the role of a

scope of the Execution Order Constraint.

0..1 attr Specifies the specific type of ExecutionOrderConstraint.

SW-C containing further SW-Cs and represents the

constraint can be intentionally ignored (TRUE), or shall be

referring to Executable Entities (FALSE) or only to RTE

references to RunnableEntities which shall be considered in the ExecutionOrderConstraint. The role does not imply that the collection of references itself shall be ordered.

an Executable Entity is referenced multiple times (TRUE)

On ECU level an ExecutionOrderConstraint can be specified for all ExecutableEntities and Events available via the EcucValueCollection, covering ECU Extract and BSW Module Configuration, referenced

by the EcuTiming. The ExecutionOrderConstraint is aggregated by the EcuTiming.

<span id="page-161-3"></span>isEvent [Boolean](#page-226-0) 0..1 attr Indicates whether the ExecutionOrderConstraint is only

**Table 7.17: ExecutionOrderConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint

hierarchicalEOC Specifies that the Execution Order Constraint specifies a hierarchical execution order constraint.

ordinaryEOC Specifies that the Execution Order Constraint specifies an ordinary execution order constraint.

5

162 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* This is used to describe the specific type of the ExecutionOrderConstraint.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-22-3)*, *[Traceable](#page-259-0)*

*Note* This constraint is used to restrict the order of execution for a set of ExecutableEntities. The Execution

OrderConstraint can be used in any timing view.

aggregated by the SystemTiming.

*Attribute Type Mult. Kind Note*

[CompositionSw](#page-236-0) [ComponentType](#page-236-0)

<span id="page-161-5"></span>[ExecutionOrder](#page-161-2) [ConstraintTypeEnum](#page-161-2)

orderedElement [EOCExecutableEntity](#page-162-4)

*Literal Description*

<span id="page-161-0"></span>[RefAbstract](#page-162-4)

*Enumeration* **ExecutionOrderConstraintTypeEnum**

base Composition

executionOrder ConstraintType

<span id="page-161-1"></span>ignoreOrder Allowed

permitMultiple ReferencesTo

<span id="page-161-4"></span>EE

by the BswModuleTiming.

activating respectively starting them (RteEvent and BswEvent).

*Class* **ExecutionOrderConstraint**

<span id="page-162-0"></span>\* ref The direct successor of an executable entity or a group of

\* ref This association references the TimingDescriptionEvent

entities in the group are assigned to.

Order Constraint is considering.

1..\* ref This association is used to establish hierarchies of EOCEER Groups and References.

of executable entities.

triggering every cycle.

Chain that plays the role of a LET interval the executable

attribute specifies the number of cycles the Execution

attribute specifies the number of slots every cycle of the

association references the timing description event

Execution Order Constraint is consisting of.

\* ref The logical successor of an executable entity or a group

executable entities.

<span id="page-162-4"></span>4

**Table 7.18: ExecutionOrderConstraintTypeEnum**

**Table 7.19: EOCExecutableEntityRefAbstract**

References (leaves) and/or further Execution Order Constraint Executable Entity Reference Groups

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint *Note* This is used to specify a group (composite) consisting of Execution Order Constraint Executable Entity

*Base ARObject*, *[EOCExecutableEntityRefAbstract](#page-162-4)*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

<span id="page-162-7"></span>maxCycles Integer 0..1 attr In case of a Repetitive Execution Order Constraint this

<span id="page-162-8"></span>maxSlots Integer 0..1 attr In case of a Repetitive Execution Order Constraint this

triggeringEvent [TimingDescriptionEvent](#page-81-0) 0..1 ref In case of a Repetitive Execution Order Constraint this

<span id="page-162-5"></span>**Table 7.20: EOCExecutableEntityRefGroup**

5

163 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

If the ExecutionOrderConstraint is defined on VFB, System or ECU level, a reference to the Sw ComponentPrototype, via the ComponentInCompositionInstanceRef, the referenced ExecutableEntity

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint

repetitiveEOC Specifies that the Execution Order Constraint specifies a repetitive execution order constraint.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint *Note* This is the abstractions for Execution Order Constraint Executable Entity References (leaves) and Execution Order Constraint Executable Entity Reference Groups (composites).

*Enumeration* **ExecutionOrderConstraintTypeEnum**

*Class EOCExecutableEntityRefAbstract* (abstract)

**Tags:**atp.EnumerationLiteralIndex=2

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

<span id="page-162-2"></span>[EOCExecutableEntity](#page-162-4) [RefAbstract](#page-162-4)

*Note* This is used to define a reference to an ExecutableEntity

belongs to, shall be provided as context information.

directSuccessor [EOCExecutableEntity](#page-162-4)

<span id="page-162-6"></span>[RefAbstract](#page-162-4)

*Class* **EOCExecutableEntityRefGroup**

(composite).

<span id="page-162-1"></span>letInterval [TimingDescriptionEvent](#page-120-0) [Chain](#page-120-0)

successor [EOCExecutableEntity](#page-162-4)

<span id="page-162-3"></span>[RefAbstract](#page-162-4)

*Class* **EOCExecutableEntityRef**

nestedElement (ordered)

*Subclasses* [EOCEventRef,](#page-163-3) [EOCExecutableEntityRef,](#page-162-5) [EOCExecutableEntityRefGroup](#page-162-0)

4

executable [ExecutableEntity](#page-238-1) 0..1 ref The ExecutableEntity whose execution order is restricted

<span id="page-163-3"></span>**Table 7.21: EOCExecutableEntityRef**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint

event [AbstractEvent](#page-224-2) 0..1 ref The AbstractEvent (event) whose execution order is

**Table 7.22: EOCEventRef**

<span id="page-163-0"></span>**[TPS\_TIMEX\_00038] Purpose of [EOCExecutableEntityRefAbstract](#page-162-4)** dThe element [EOCExecutableEntityRefAbstract](#page-162-4) is an abstract class that represents *both* primitives [EOCExecutableEntityRef](#page-162-5)/[EOCEventRef](#page-163-3) and their composites [EOCEx](#page-162-0)[ecutableEntityRefGroup](#page-162-0). Essentially, it is used to compose [EOCExecutableEn](#page-162-0)[tityRefGroup](#page-162-0)s, [EOCExecutableEntityRef](#page-162-5)s and [EOCEventRef](#page-163-3)s into tree structures to represent part-whole hierarchies.c*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3)*

<span id="page-163-2"></span>**[TPS\_TIMEX\_00047] Purpose of [ExecutionOrderConstraintTypeEnum](#page-161-2)** dThe element [ExecutionOrderConstraintTypeEnum](#page-161-2) is used to specify the type of the execution order constraint and indicates whether it is an *ordinary*, *hierarchical*, or *repet-*

<span id="page-163-1"></span>**[TPS\_TIMEX\_00041] Purpose of [EOCExecutableEntityRefGroup](#page-162-0)** dThe element [EOCExecutableEntityRefGroup](#page-162-0) is used to define composites of [EOCEx](#page-162-0)[ecutableEntityRefGroup](#page-162-0)s, [EOCExecutableEntityRef](#page-162-5)s and [EOCEventRef](#page-163-3)s.c

164 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*itive* one.c*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00014\)](#page-18-15)*

*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00014\)](#page-18-15)*

*Base ARObject*, *[EOCExecutableEntityRefAbstract](#page-162-4)*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

BswImplementation 0..1 ref Specifies the BSW module instance the BSW module

entity belongs to.

SW-C prototype.

by the contraint.

of executable entities.

[InstanceRef](#page-235-0)

BswImplementation 0..1 ref Specifies the BSW module instance the BSW event is related to.

SW-C prototype.

restricted by the contraint.

of executable entities.

[InstanceRef](#page-235-0)

0..1 iref This association references the specific instance of the

\* ref The logical successor of an executable entity or a group

0..1 iref This association references the specific instance of the

\* ref The logical successor of an executable entity or a group

**InstanceRef implemented by:**[ComponentInComposition](#page-235-0)

**InstanceRef implemented by:**[ComponentInComposition](#page-235-0)

*Base ARObject*, *[EOCExecutableEntityRefAbstract](#page-162-4)*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

*Class* **EOCExecutableEntityRef**

[Prototype](#page-252-1)

[RefAbstract](#page-162-4)

component [SwComponent](#page-252-1)

successor [EOCExecutableEntity](#page-162-4)

*Class* **EOCEventRef**

component [SwComponent](#page-252-1)

successor [EOCExecutableEntity](#page-162-4)

*[RS\\_TIMEX\\_00014\)](#page-18-15)*

[Prototype](#page-252-1)

[RefAbstract](#page-162-4)

bswModule Instance

bswModule Instance

*Attribute Type Mult. Kind Note*

*Note* This is used to define a reference to an RTE or BSW Event.

*Attribute Type Mult. Kind Note*

<span id="page-164-0"></span>**[TPS\_TIMEX\_00046] Purpose of [EOCExecutableEntityRef](#page-162-5)** dThe element [EO-](#page-162-5)[CExecutableEntityRef](#page-162-5) is used to reference executable entities ([ExecutableEn](#page-238-1)[tity](#page-238-1)) which shall be executed in a specific order.c*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_-](#page-17-3)*

<span id="page-164-1"></span>**[TPS\_TIMEX\_00048] Purpose of [EOCEventRef](#page-163-3)** dThe element [EOCEventRef](#page-163-3) is used to reference [RTEEvent](#page-246-0)s and [BswEvent](#page-226-1)s in order to specify an execution order of executable entities.c*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_TIMEX\\_00002,](#page-17-3) [RS\\_TIMEX\\_00014\)](#page-18-15)*

The elements described above can be used for creating different patterns of Execution Order Constraints for various purposes. These patterns are described in the following

<span id="page-164-2"></span>**[constr\_4525] Precedence of successor relationships successor and [direct-](#page-162-6)[Successor](#page-162-6)** dThe successor relationships successor and [directSuccessor](#page-162-6) take always precedence over the ordered multiplicity of the association [nestedEle-](#page-162-2)

<span id="page-164-3"></span>**[constr\_4532] Successor relationship is not self-referencing** dThe target and source of the successor relationships successor and [directSuccessor](#page-162-6) shall not be the same. In other words an [EOCExecutableEntityRef](#page-162-5) and [EOCExe](#page-162-0)[cutableEntityRefGroup](#page-162-0) shall not reference itself as its logical or direct successor.c

<span id="page-164-4"></span>**[constr\_4533] Maximum number of successor relationships** dThe maximum number of successor relationships, namely successor or [directSuccessor](#page-162-6), between two [EOCExecutableEntityRef](#page-162-5)s, between two [EOCEventRef](#page-163-3)s, between two [EO-](#page-162-0)[CExecutableEntityRefGroup](#page-162-0)s, between an [EOCExecutableEntityRef](#page-162-5) and an [EOCExecutableEntityRefGroup](#page-162-0), or between an [EOCEventRef](#page-163-3) and an [EOCExe-](#page-162-0)

<span id="page-164-5"></span>**[constr\_4534] Maximum number of [directSuccessor](#page-162-6) relationships** dThe number of [directSuccessor](#page-162-6) relationships of an [EOCExecutableEntityRef](#page-162-5), an [EO-](#page-163-3)[CEventRef](#page-163-3), or an [EOCExecutableEntityRefGroup](#page-162-0) shall not exceed the number

<span id="page-164-6"></span>**[constr\_4536] Compatible recurrence of any [ExecutableEntity](#page-238-1)** dIn an [Exe](#page-160-0)[cutionOrderConstraint](#page-160-0) the [ExecutableEntity](#page-238-1)s, referenced by all [EOCExe](#page-162-5)[cutableEntityRef](#page-162-5)s respectively all [EOCEventRef](#page-163-3)s, shall be compatible with re-

<span id="page-164-7"></span>**[constr\_4537] References among elements in an [ExecutionOrderConstraint](#page-160-0)** dAn [EOCExecutableEntityRef](#page-162-5) respectively [EOCEventRef](#page-163-3) or an [EOCExe](#page-162-0)[cutableEntityRefGroup](#page-162-0) shall reference only [EOCExecutableEntityRef](#page-162-5)s, respectively all [EOCEventRef](#page-163-3)s, or [EOCExecutableEntityRefGroup](#page-162-0)s which are part

165 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

subsections. The constraints listed below applied to all of these patterns.

*[00002,](#page-17-3) [RS\\_TIMEX\\_00014\)](#page-18-15)*

[cutableEntityRefGroup](#page-162-0) is one (1).c*()*

gard to their recurrence.c*()*

of independent execution units available in a system.c*()*

of the same [ExecutionOrderConstraint](#page-160-0).c*()*

[ment](#page-162-2).c*()*

*()*

<span id="page-165-1"></span>**[constr\_4545] Referring either [ExecutableEntity](#page-238-1)s or [AbstractEvent](#page-224-2)s** dAn [ExecutionOrderConstraint](#page-160-0) shall contain either only [EOCExecutableEnti](#page-162-5)[tyRef](#page-162-5) or only [EOCEventRef](#page-163-3), but not both. In the former case [ExecutableEntity](#page-238-1)s

<span id="page-165-2"></span>**[constr\_4546] Setting the attribute [isEvent](#page-161-3)** dThe value of the attribute [isEvent](#page-161-3) shall be set to "TRUE" if and only if the execution order constraint refers to events only (refer to [\[constr\\_4545\]](#page-165-1)). The value of the attribute [isEvent](#page-161-3) shall be set to "FALSE" if and only if the execution order constraint refers to executable entities only (refer to

<span id="page-165-4"></span>**[constr\_4547] Setting the attribute [permitMultipleReferencesToEE](#page-161-4)** dThe value of the attribute [permitMultipleReferencesToEE](#page-161-4) shall be specified if and only if the value of the attribute [isEvent](#page-161-3) (refer to [\[constr\\_4546\]](#page-165-2)) is set to "FALSE". In other words specifying whether an executable entity is permitted to be referenced more than once in an execution order constraint is only allowed in case of an execution

The *Ordinary* Execution Order Constraint is used to specify an order of execution of executable entities. As sketched in Figure [7.31](#page-165-3) the execution order constraint contains a number of execution entity references which reference the executable entities the execution order is imposed on. The associations successor and [directSucces](#page-162-6)[sor](#page-162-6) are used to specify the type of successor relationship and enforce the order of

<span id="page-165-3"></span>**Figure 7.31: Example of an Ordinary Execution Order Constraint**

In Figure [7.32](#page-166-1) the execution order constraint contains a number of event references which reference the specific events—RTE events or BSW events—the execution order

166 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

are referenced and in the latter case [AbstractEvent](#page-224-2)s are referenced.c*()*

order constraint refering to executable entities only.c*()*

<span id="page-165-0"></span>**7.7.1 Ordinary Execution Order Constraint**

[\[constr\\_4545\]](#page-165-1)).c*()*

execution.

is imposed on.

<span id="page-166-1"></span>**Figure 7.32: Example of an Ordinary Execution Order Constraint referencing events—**

<span id="page-166-2"></span>**[constr\_4541] [EOCExecutableEntityRef](#page-162-5) shall reference [ExecutableEntity](#page-238-1) in Ordinary Execution Order Constraint** dIn an Ordinary Execution Order Constraint

<span id="page-166-3"></span>**[constr\_4548] [EOCEventRef](#page-163-3) shall reference [AbstractEvent](#page-224-2) in Ordinary Execution Order Constraint** dIn an Ordinary Execution Order Constraint all [EOCEventRef](#page-163-3)s

The *Hierarchical* Execution Order Constraint is used to specify an order of execution of executable entities using the capability of creating groups of executable entities. In other words, it enables to specify tree-like structures of executable entity references respectively event references and executable entity reference groups. As sketched in Figure [7.33](#page-167-0) the execution order constraint contains a number of execution entity references and one executable entity reference group, which in turn references a number of executable entity references referencing executable entities. The associations successor and [directSuccessor](#page-162-6) between these references and the group are used

to specify the type of successor relationship and enforce the order of execution.

167 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

all [EOCExecutableEntityRef](#page-162-5)s shall reference an [ExecutableEntity](#page-238-1).c*()*

**RTE Events or BSW Events**

shall reference an [AbstractEvent](#page-224-2).c*()*

<span id="page-166-0"></span>**7.7.2 Hierarchical Execution Order Constraint**

<span id="page-167-0"></span>**Figure 7.33: Example of a Hierarchical Execution Order Constraint**

The following constraints shall be considered when creating Hierarchical Execution

<span id="page-167-1"></span>**[constr\_4523] Specifying attributes [maxCycles](#page-162-7) and [maxSlots](#page-162-8)** dThe optional attributes [maxCycles](#page-162-7) and [maxSlots](#page-162-8) shall never be specified in any element [EOCEx](#page-162-0)[ecutableEntityRefGroup](#page-162-0) that is part of a hierarchical execution order constraint.c

<span id="page-167-2"></span>**[constr\_4524] Referencing [TimingDescriptionEvent](#page-81-0)** dAny element [EOCExe](#page-162-0)[cutableEntityRefGroup](#page-162-0) that is part of a hierarchical execution order constraint shall not reference any timing description event [TimingDescriptionEvent](#page-81-0).c*()*

<span id="page-167-3"></span>**[constr\_4538] Hierarchical Execution Order Constraint: [EOCExecutableEnti](#page-162-5)[tyRef](#page-162-5), [EOCEventRef](#page-163-3), and [EOCExecutableEntityRefGroup](#page-162-0) shall be target or source of a successor relationship** dIn a given Hierarchical Execution Order Constraint, each [EOCExecutableEntityRef](#page-162-5), [EOCEventRef](#page-163-3), and [EOCExecutableEn](#page-162-0)[tityRefGroup](#page-162-0) which is not part of an [EOCExecutableEntityRefGroup](#page-162-0) shall be

<span id="page-167-4"></span>**[constr\_4542] [EOCExecutableEntityRef](#page-162-5) shall reference [ExecutableEntity](#page-238-1) in Hierarchical Execution Order Constraint** dIn an Hierarchical Execution Order Constraint all [EOCExecutableEntityRef](#page-162-5)s shall reference an [ExecutableEntity](#page-238-1).c*()*

<span id="page-167-5"></span>**[constr\_4549] [EOCEventRef](#page-163-3) shall reference [AbstractEvent](#page-224-2) in Hierarchical Execution Order Constraint** dIn an Hierarchical Execution Order Constraint all [EOCEven-](#page-163-3)

168 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

target or source of at least one successor relationship.c*()*

[tRef](#page-163-3)s shall reference an [AbstractEvent](#page-224-2).c*()*

Order Constraints:

*()*

<span id="page-168-1"></span>**[constr\_4550] A Hierarchical Execution Order Constraint shall have an unambiguous root [EOCExecutableEntityRefGroup](#page-162-0)** dA Hierarchical Execution Order Constraint may contain multiple [orderedElement](#page-161-0)s, which may be any combination of any number of [EOCExecutableEntityRef](#page-162-5)s respectively [EOCEventRef](#page-163-3)s and [EO-](#page-162-0)[CExecutableEntityRefGroup](#page-162-0)s. Among these needs to be exactly one [EOCExe](#page-162-0)[cutableEntityRefGroup](#page-162-0) being neither target nor source of any successor or [directSuccessor](#page-162-6) relationship. This [EOCExecutableEntityRefGroup](#page-162-0) is the *root*

The *Repetitive* Execution Order Constraint is used to specify *varying* execution order constraints depending on subsequent occurrences of a specific event. This enables one to specify that specific execution order constraints are imposed on a given number of executable entities whenever the particular timing description event occurs. For example, if the event A occurs the first time then the executable entities one (1), two (2) and three (3) shall be executed in this given order; if the event occurs the second time then the executable entities one (1), four (4) and five (5) shall be executed in this given order. And if the event A occurs a third time then the executable entities one (1), two (2) and three (3) shall be executed in this order again. And if the event A occurs a fourth time then the executable entities one (1), four (4) and five (5) shall be executed in this given order; and so forth. The occurrences of the specified event are called *cycles* and the order of the executable entities within a cycle is arranged by *slots*.

As sketched in Figure [7.34](#page-169-0) the Repetitive Execution Order Constraints follows a spe-

169 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

of the Hierarchical Execution Order Constraint.c*()*

<span id="page-168-0"></span>**7.7.3 Repetitive Execution Order Constraint**

cific pattern.

<span id="page-169-0"></span>**Figure 7.34: Example of a Repetitive Execution Order Constraint**

The Repetitive Execution Order Constraint follows the pattern of the Hierarchical Execution Order Constraint, but some restrictions apply to the use and structure of groups of executable entity references. The execution order constraint consist of one group of executable entity references, called the *root* group, which references only other groups of executable entity references. And these groups in turn reference executable entity references respectively event references which eventually reference the specific executable entities respectively events. The *root* group specifies the maximum number of cycles [maxCycles](#page-162-7) and the maximum number of slots [maxSlots](#page-162-8). The maximum number of cycles specifies the number of subsequent event occurrences after which the execution order constraint repeats, hence the name Repetitive Execution Order Constraint. And the maximum number of slots specifies the number of executable

Please note that the term [maxCycles](#page-162-7), respectively *cycle*, is a synonym for the term

The table below presents the repetitive execution order constraint sketched in Figure

Cycle 1 RE1 RE2 RE3 Cycle 2 RE1 RE4 RE5

170 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Slots 1 2 3

entities that are executed in a given order within a cycle.

*maxRepetitions*, respectively *repetition*.

[7.34](#page-169-0) in a tabular way.

Cycle 3 RE7 RE8 RE9 Cycle 4 RE1 RE8 RE6

**Table 7.23: Example Repetitive Execution Order Constraint**

The following constraints shall be considered when creating Repetitive Execution Order

<span id="page-170-0"></span>**[constr\_4526] Specifying [maxCycles](#page-162-7) and [maxSlots](#page-162-8) in a Repetitive Execution Order Constraint** dThe optional attributes [maxCycles](#page-162-7) and [maxSlots](#page-162-8) shall be specified only by the *root* group of executable entity references [EOCExecutableEntityRef-](#page-162-0)

<span id="page-170-1"></span>**[constr\_4527] Referencing [TimingDescriptionEvent](#page-81-0) in a Repetitive Execution Order Constraint** dThe [TimingDescriptionEvent](#page-81-0) shall be specified only by the *root* group of executable entity references [EOCExecutableEntityRefGroup](#page-162-0).c*()*

<span id="page-170-2"></span>**[constr\_4528] The** *root* **[EOCExecutableEntityRefGroup](#page-162-0) shall reference only [EOCExecutableEntityRefGroup](#page-162-0)s** dThe *root* [EOCExecutableEntityRefGroup](#page-162-0) shall reference only groups of executable entity references respectively event refer-

<span id="page-170-3"></span>**[constr\_4529] Number of nested elements referenced by the** *root* **[EOCExe](#page-162-0)[cutableEntityRefGroup](#page-162-0)** dThe number of nested elements referenced by the *root* [EOCExecutableEntityRefGroup](#page-162-0) shall be exactly the number given by the attribute

<span id="page-170-4"></span>**[constr\_4530] An [EOCExecutableEntityRefGroup](#page-162-0) representing a cycle shall reference only [EOCExecutableEntityRef](#page-162-5)s respectively [EOCEventRef](#page-163-3)s** dThe [EOCExecutableEntityRefGroup](#page-162-0) representing a cycle shall reference only executable entity references [EOCExecutableEntityRef](#page-162-5)s respectively event references

<span id="page-170-5"></span>**[constr\_4531] Number of nested elements referenced by [EOCExecutableEnti](#page-162-0)[tyRefGroup](#page-162-0) representing a cycle** dThe number of nested elements referenced by a [EOCExecutableEntityRefGroup](#page-162-0) representing a cycle shall be exactly the number

<span id="page-170-6"></span>**[constr\_4539] The successor relationships successor and [directSuccessor](#page-162-6) shall not be used** dThe successor relationships successor and [directSuccessor](#page-162-6)

<span id="page-170-7"></span>**[constr\_4540] [maxCycles](#page-162-7) and [maxSlots](#page-162-8) shall not be zero** dIf the optional attributes [maxCycles](#page-162-7) and [maxSlots](#page-162-8) are used, then the values of the optional attributes [max-](#page-162-7)

171 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

shall not be used in a Repetitive Execution Order Constraint.c*()*

[Cycles](#page-162-7) and [maxSlots](#page-162-8) shall be greater than zero (0).c*()*

ences grouped by the element [EOCExecutableEntityRefGroup](#page-162-0)s.c*()*

Constraints:

[Group](#page-162-0).c*()*

[maxCycles](#page-162-7).c*()*

[EOCEventRef](#page-163-3)s.c*()*

given by the attribute [maxSlots](#page-162-8).c*()*

<span id="page-171-0"></span>**7.8 ExecutionTimeConstraint**

ExecutionTimeConstraint + executionTimeType: ExecutionTimeTypeEnum

MultidimensionalTime

+maximum 0..1

+ cseCode: CseCodeType + cseCodeFactor: Integer

+minimum 0..1

is omitted).

Identifiable Traceable

TimingConstraint

system.

*[TIMEX\\_00013\)](#page-18-16)*

The AUTOSAR model provides a method to describe the execution time of an [Ex](#page-238-1)[ecutableEntity](#page-238-1). Therefore the package [ResourceConsumption](#page-246-1) contains the class [ExecutionTime](#page-239-0). The concept is described in the Basic Software Module Template document [\[7\]](#page-12-9). This execution time description represents a timing property of the

<span id="page-171-1"></span>**[TPS\_TIMEX\_00008] [ExecutionTimeConstraint](#page-172-0) to specify execution time constraints** dThe element [ExecutionTimeConstraint](#page-172-0) is used to specify minimum and maximum execution time constraints of executable entities.c*[\(RS\\_TIMEX\\_00001,](#page-16-2) [RS\\_-](#page-18-16)*

«instanceRef»

+targetComponent 0..1

1

+component

+executable

**Figure 7.35: Execution time constraint**

An [ExecutionTimeConstraint](#page-172-0) references the [ExecutableEntity](#page-238-1), whose execution time shall be constrained. The [ComponentInCompositionInstanceRef](#page-235-0) referenced by *component* defines the component instance, which contains the [RunnableEntity](#page-248-0) (in case of a BSW [ExecutableEntity](#page-238-1), the *component* reference

172 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+component

1

0..1

AUTOSAR CP R21-11

Identifiable

atpContextElement}

AtpInstanceRef

AtpPrototype

{ordered, subsets

ExecutableEntity + minimumStartInterval: TimeValue [0..1] + reentrancyLevel: ReentrancyLevelEnum [0..1]

ComponentInCompositionInstanceRef

SwComponentPrototype

+contextComponent 0..\*

{redefines atpTarget}

«enumeration» ExecutionTimeTypeEnum

 net gross

*Class* **ExecutionTimeConstraint**

component [SwComponent](#page-252-1)

executionTime Type

[Prototype](#page-252-1)

[Enum](#page-172-2)

*Enumeration* **ExecutionTimeTypeEnum**

*Literal Description*

<span id="page-172-1"></span>**8 Application Notes**

[ExecutionTimeType](#page-172-2)

executionTimeType:

and without external calls.

*Attribute Type Mult. Kind Note*

including external calls to other entities.

maximum MultidimensionalTime 0..1 aggr The maximum execution time. minimum MultidimensionalTime 0..1 aggr The minimum execution time.

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-22-3)*, *[Traceable](#page-259-0)*

executable [ExecutableEntity](#page-238-1) 1 ref The referenced ExecutableEntity for the ExecutionTime

<span id="page-172-2"></span>**Table 7.24: ExecutionTimeConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionTimeConstraint

gross Indicates that the given execution time is the time used to execute the ExecutableEntity without any

net Indicates that the given execution time is the time used to execute the ExecutableEntity without any

**Table 7.25: ExecutionTimeTypeEnum**

This chapter outlines two application examples describing a potential approach to use the Specification of Timing Extensions in a practical way. Furthermore, chapter [8.3](#page-202-0)

173 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* Specifies the type of the execution time constrained by ExecutionTimeConstraint.

interruption and and including external calls. **Tags:**atp.EnumerationLiteralIndex=0

interruption and without any external calls. **Tags:**atp.EnumerationLiteralIndex=1

describes the use of external VFB events in more detail.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionTimeConstraint *Note* An ExecutionTimeConstraint is used to specify the execution time of the referenced ExecutableEntity in the referenced component. A minimum and maximum execution time can be defined.

Two types of execution time semantics can be used. The desired semantics can be set by the attribute

The time to execute the ExecutableEntity including interruptions by other entities and including external calls is commonly called "response time". The TimingExtensions provide the concept of event chains and latency constraints for that purpose. An event chain from the start of the entity to the termination of the entity with according latency constraint represents a response time constraint for that executable entity.

[InstanceRef](#page-235-0)

Constraint.

<span id="page-172-0"></span>• The "net" execution time is the time used to execute the ExecutableEntity without interruption

• The "gross" execution time is the time used to execute the ExecutableEntity without interruption

0..1 iref The component that containts the referenced Executable

1 attr Specifies the type of the execution time constrained by

ExecutionTimeConstraint,

Entity for the ExecutionTimeConstraint. If the entity is in a basic software module no component shall be provided. **InstanceRef implemented by:**[ComponentInComposition](#page-235-0)

<span id="page-173-0"></span>**8.1 Component integration**

integration scenario.

**ponents**

One of the main concerns for the usage of the AUTOSAR development methodology and AUTOSAR exchange formats is the need of OEMs and suppliers to exchange specification data in a machine-readable, reliable and straightforward way in order for example to integrate components in systems. The primary purpose of the "Specification of Timing Extensions" is to facilitate requesting a specific timing behavior of such components. And this topic is described in this section in more detail based on an

Integrating a software component instance delivered by an external party requires the provision of timing information related to this component. As this information can be attached to specific [SwComponentType](#page-252-0), with regards to its communication partners, the according view [VfbTiming](#page-26-0) (see [3.2\)](#page-24-0) is used. Additionally, specific timing constraints

<span id="page-173-1"></span>**Figure 8.1: A Sensor ECU connected with a FlexRay Network and three software com-**

Figure [8.1](#page-173-1) outlines the scenario in a demonstrative way. The shown ECU holds three software components: the first one, called "Sensor SW-C", reads data from a hardware sensor; the second one, called "Conditioning SW-C", performs signal data conditioning like filtering and averaging. And last but not least, the third one, called '"Output SW-C", converts internal data representations (like 32bit Float) to ready-to-send data representations (like UInt16). As certain requirements for sensor data conditioning as an input for several other functions within the vehicle exist, the software component

174 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

for implementing this software component are given, too.

"Conditioning SW-C" may be delivered by the OEM, directly. A partial description of

**Listing 8.1: Software Component Descriptions and Interface Definitions**

**<SHORT-NAME>InternalSensorData</SHORT-NAME>**

**<SHORT-NAME>internValueX</SHORT-NAME>**

**<SHORT-NAME>internValueY</SHORT-NAME>**

**<SHORT-NAME>internValueZ</SHORT-NAME>**

**Datatypes**/**Float</TYPE-TREF>**

**Datatypes**/**Float</TYPE-TREF>**

**Datatypes**/**Float</TYPE-TREF>**

**<SHORT-NAME>OutputSensorData</SHORT-NAME>**

**<SHORT-NAME>outValueX</SHORT-NAME>**

**Datatypes**/**UInt16</TYPE-TREF>**

**<SHORT-NAME>outValueY</SHORT-NAME>**

**Datatypes**/**UInt16</TYPE-TREF>**

**<SHORT-NAME>outValueZ</SHORT-NAME>**

**Datatypes**/**UInt16</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/

<span id="page-174-0"></span>these components, ports, and interfaces is shown in listing [8.1.](#page-174-0)

**<SHORT-NAME>Interfaces</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>SensorPackage</SHORT-NAME>**

**<SENSOR-ACTUATOR-SW-COMPONENT-TYPE>**

**<SHORT-NAME>SensorComponent</SHORT-NAME>**

175 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</SENDER-RECEIVER-INTERFACE>**

**</DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**<SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<CATEGORY /> <DATA-ELEMENTS>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<PORTS>**

**</PORTS>**

**<PORTS>**

**</PORTS>**

**<PORTS>**

**<P-PORT-PROTOTYPE>**

**TREF> </P-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS>**

**<RUNNABLES>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<R-PORT-PROTOTYPE>**

**TREF> </R-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**TREF> </P-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS>**

**<RUNNABLES>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<R-PORT-PROTOTYPE>**

**TREF> </R-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**<SWC-INTERNAL-BEHAVIOR>**

**<RUNNABLE-ENTITY>**

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE> <APPLICATION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>OutputComponent</SHORT-NAME>**

**<SWC-INTERNAL-BEHAVIOR>**

**<RUNNABLE-ENTITY>**

**</RUNNABLE-ENTITY>**

**</SENSOR-ACTUATOR-SW-COMPONENT-TYPE> <APPLICATION-SW-COMPONENT-TYPE>**

**</SWC-INTERNAL-BEHAVIOR>**

**<SHORT-NAME>InternalSensorData</SHORT-NAME>**

**<SHORT-NAME>SensorBehavior</SHORT-NAME>**

**<SHORT-NAME>ConditioningComponent</SHORT-NAME>**

**<SHORT-NAME>SensorRunnable</SHORT-NAME>**

**<SHORT-NAME>UnprocessedSensorData</SHORT-NAME>**

**<SHORT-NAME>ProcessedSensorData</SHORT-NAME>**

**<SHORT-NAME>ConditioningBehavior</SHORT-NAME>**

**<SHORT-NAME>UnprocessedSensorData</SHORT-NAME>**

176 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **>**/**Interfaces**/**InternalSensorData</REQUIRED-INTERFACE-**

**<SHORT-NAME>ConditioningRunnable</SHORT-NAME>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **>**/**Interfaces**/**InternalSensorData</REQUIRED-INTERFACE-**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **>**/**Interfaces**/**InternalSensorData</PROVIDED-INTERFACE-**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **>**/**Interfaces**/**InternalSensorData</PROVIDED-INTERFACE-**

**<SHORT-NAME>ProcessedSensorData</SHORT-NAME>**

**<SHORT-NAME>OutputBehavior</SHORT-NAME>**

**<SHORT-NAME>TopLevelComposition</SHORT-NAME>**

**<SHORT-NAME>sensorComponent</SHORT-NAME>**

**<SHORT-NAME>outputComponent</SHORT-NAME>**

In addition to this, receiving the sensor data by other ECUs, which are not shown in the figure, requires this data to fulfill certain timing requirements regarding their maximum age, for example. Mapped to the figure this means that the blue data path drawn shall has a specific temporal length. This requirement is the other hand side of the actual

The software component "Conditioning SW-C" is delivered by the OEM for the sake of implementing special filtering or averaging algorithms applied on the measured sensor data. Thus, the mapping of software component to this ECU is fixed, already. To fulfill certain non-functional requirements, the implementing [RunnableEntity](#page-248-0) of software component "Conditioning" needs to be executed straight away after [RunnableEntity](#page-248-0) of component "Sensor SW-C" and right before [RunnableEntity](#page-248-0) of component "Output SW-C". In addition, the Tier-1 needs information about the execution times of the

177 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>conditioningComponent</SHORT-NAME> <TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ **SensorPackage**/**ConditioningComponent</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ **SensorPackage**/**OutputComponent</TYPE-TREF>**

**<TYPE-TREF DEST=**"SENSOR-ACTUATOR-SW-COMPONENT-TYPE"**>**/ **SensorPackage**/**SensorComponent</TYPE-TREF>**

**<SHORT-NAME>OutputRunnable</SHORT-NAME>**

**TREF> </P-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS>**

**<RUNNABLES>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<COMPONENTS>**

**</COMPONENTS>**

**</ELEMENTS> </AR-PACKAGE>**

scenario.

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

**</PORTS>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **>**/**Interfaces**/**OutputSensorData</PROVIDED-INTERFACE-**

runnable entity he has to expect when integrating the software component "Conditioning SW-C". Specifying this can be done by describing the measured (or simulated, estimated, etc.) execution times of the [RunnableEntity](#page-248-0). The following subsections give a brief idea how this can be accomplished by utilizing the capabilities of the AUTOSAR

At first, timing descriptions and constraints on VFB level are defined. The component "Conditioning SW-C" receives data via its required port "UnprocessedSensorData" at a specific point in time. This point is denoted by the event "ConditioningReceived", whereas the event "ConditioningSent" denotes the point in time data is sent via the provided port "ProcessedSensorData". To prescribe a "maximum age" for the reading input the [LatencyTimingConstraint](#page-147-0) is used. For this, the *external* event "Sensor-DataProduced" is defined. Based on this, an event chain between this external event "SensorDataProduced" and the "ConditioningReceived" event is specified — the event "SensorDataProduced" plays the role of the stimulus event and the event "ConditioningReceived" is playing the role of the response event with regard to the specified event chain. The latency timing constraint is pointing to this event chain. The representation of the events, event chain and the corresponding timing constraint is shown in listing

**Listing 8.2: LatencyConstraint and related events on VfbTiming view**

**<SHORT-NAME>ConditioningReceived</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**SensorPackage**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**SensorPackage**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/

**ConditioningComponent**/**UnprocessedSensorData</PORT-REF**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

**ConditioningComponent**/**ProcessedSensorData</PORT-REF>**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE**

**Interfaces**/**InternalSensorData**/**internValueX</DATA-**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**Interfaces**/**InternalSensorData**/**internValueX</DATA-**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>SensorVfbTiming</SHORT-NAME>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**<SHORT-NAME>ConditioningSent</SHORT-NAME>**

178 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

Specification of Timing Extensions.

**<VFB-TIMING>**

**<TIMING-DESCRIPTIONS>**

**ELEMENT-REF>**

**ELEMENT-REF>**

**>**

**>**

**TYPE>**

<span id="page-177-0"></span>**8.1.1 VFB view**

<span id="page-177-1"></span>[8.2.](#page-177-1)

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>true</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>InputVfbChain</SHORT-NAME>**

**>**

**TYPE>**

**<CATEGORY />**

**ELEMENT-REF>**

**STIMULUS-REF>**

**RESPONSE-REF>**

**SEGMENT-REF>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**1**</CSE-CODE>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <EXECUTION-ORDER-CONSTRAINT> <SHORT-NAME>EOC1</SHORT-NAME>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**<EOC-EXECUTABLE-ENTITY-REF>**

179 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<ORDERED-ELEMENTS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>InputVfbLatency</SHORT-NAME>**

**<CSE-CODE-FACTOR>**40**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**50**</CSE-CODE-FACTOR>**

**<SHORT-NAME>SensorRunnableRef</SHORT-NAME>**

**>**/**SensorPackage**/**TopLevelComposition**/ **sensorComponent</TARGET-COMPONENT-REF>**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

> **REF> <MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<SHORT-NAME>SensorDataProduced</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**SensorPackage**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/

**ConditioningComponent**/**UnprocessedSensorData</PORT-REF**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

**Interfaces**/**InternalSensorData**/**internValueX</DATA-**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **TimingPackage**/**SensorVfbTiming**/**SensorDataProduced</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **TimingPackage**/**SensorVfbTiming**/**ConditioningReceived</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **TimingPackage**/**SensorVfbTiming**/**InputVfbChain</**

**<LATENCY-CONSTRAINT-TYPE>AGE</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**TimingPackage**/**SensorVfbTiming**/**InputVfbChain</SCOPE-**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage** /**SensorComponent**/**SensorBehavior**/**SensorRunnable</**

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"

**conditioningComponent</TARGET-COMPONENT-REF>**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage** /**ConditioningComponent**/**ConditioningBehavior**/

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage** /**OutputComponent**/**OutputBehavior**/**OutputRunnable</**

**TimingPackage**/**SensorVfbTiming**/**EOC1**/ **ConditioningRunnableRef</SUCCESSOR-REF>**

**<SHORT-NAME>ConditioningRunnableRef</SHORT-NAME>**

**>**/**SensorPackage**/**TopLevelComposition**/

**ConditioningRunnable</EXECUTABLE-REF>**

**TimingPackage**/**SensorVfbTiming**/**EOC1**/ **OutputRunnableRef</SUCCESSOR-REF>**

**<SHORT-NAME>OutputRunnableRef</SHORT-NAME>**

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ **SensorPackage**/**TopLevelComposition</COMPONENT-REF>**

After generating the ECU extract, implementation related details of the ECU are available and execution order constraints for the mapped software components — more precise, their runnable entities — exist. For the sake of easiness, each software component implements one [RunnableEntity](#page-248-0). Constraining their execution order using

**Listing 8.3: Execution Order Constraint for Three Runnable Entities**

180 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**>**/**SensorPackage**/**TopLevelComposition**/ **outputComponent</TARGET-COMPONENT-REF>**

**EXECUTABLE-REF>**

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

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

**</TIMING-REQUIREMENTS>**

<span id="page-179-1"></span>the [ExecutionOrderConstraint](#page-160-0) is shown in listing [8.3.](#page-179-1)

**</VFB-TIMING>**

<span id="page-179-0"></span>**8.1.2 ECU view**

**EXECUTABLE-REF> </EOC-EXECUTABLE-ENTITY-REF>**

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**<EXECUTION-ORDER-CONSTRAINT> <SHORT-NAME>EOC1</SHORT-NAME>**

**<COMPONENT-IREF>**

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

**EXECUTABLE-REF> </EOC-EXECUTABLE-ENTITY-REF>**

Another typical constraint describes the maximum time to be elapsed for sending data on the bus. Therefore, an event "DataTransmitted" representing the point in time the [d](#page-181-0)ata is sent on the bus is specified using the event type [TDEventFrame](#page-97-1) (listing

181 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**EXECUTABLE-REF>**

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**<EOC-EXECUTABLE-ENTITY-REF>**

**<SHORT-NAME>SensorRunnableRef</SHORT-NAME>**

**>**/**SensorPackage**/**TopLevelComposition**/ **sensorComponent</TARGET-COMPONENT-REF>**

**TimingPackage**/**SensorVfbTiming**/**EOC1**/ **ConditioningRunnableRef</SUCCESSOR-REF>**

**<SHORT-NAME>ConditioningRunnableRef</SHORT-NAME>**

**>**/**SensorPackage**/**TopLevelComposition**/

**ConditioningRunnable</EXECUTABLE-REF>**

**TimingPackage**/**SensorVfbTiming**/**EOC1**/ **OutputRunnableRef</SUCCESSOR-REF>**

**<SHORT-NAME>OutputRunnableRef</SHORT-NAME>**

**>**/**SensorPackage**/**TopLevelComposition**/ **outputComponent</TARGET-COMPONENT-REF>**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage** /**SensorComponent**/**SensorBehavior**/**SensorRunnable</**

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"

**conditioningComponent</TARGET-COMPONENT-REF>**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage** /**ConditioningComponent**/**ConditioningBehavior**/

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage** /**OutputComponent**/**OutputBehavior**/**OutputRunnable</**

**<ORDERED-ELEMENTS>**

[8.4\)](#page-181-0). Additionally a [TimingDescriptionEventChain](#page-120-0) is specified having "ConditioningSent" as stimulus event and "DataTransmitted" as response event (see listing

**Listing 8.4: Event describing the point in time where data is sent on the bus**

**<SHORT-NAME>DataTransmitted</SHORT-NAME>**

<span id="page-181-1"></span>**Listing 8.5: Event chain describing the sending path of data**

**<SHORT-NAME>SensorEcuChain</SHORT-NAME>**

/**SensorFrame</FRAME-REF>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**STIMULUS-REF>**

**SEGMENT-REF>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

The constraint prescribing the maximum latency between the point in time the stimulus event occurs and the point in time the response event occurs is shown in listing [8.6.](#page-181-2)

<span id="page-181-2"></span>**Listing 8.6: Latency constraint prescribing the maximum latency of sending path within**

**<SHORT-NAME>SensorEcuLatency</SHORT-NAME>**

**<CSE-CODE-FACTOR>**400**</CSE-CODE-FACTOR>**

182 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-**

**TimingPackage**/**SensorEcuTiming**/**SensorEcuChain</SCOPE-**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<TIMING-REQUIREMENTS>**

**TYPE>**

**REF> <MAXIMUM>**

**</MAXIMUM>**

**</TIMING-REQUIREMENTS>**

**<FRAME-REF DEST=**"FLEXRAY-FRAME"**>**/**SystemDescriptionPackage**

**<PHYSICAL-CHANNEL-REF DEST=**"FLEXRAY-PHYSICAL-CHANNEL"**>**/

**<TD-EVENT-TYPE>FRAME**-**TRANSMITTED**-**ON**-**BUS</TD-EVENT-TYPE>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **TimingPackage**/**SensorVfbTiming**/**ConditioningSent</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **TimingPackage**/**SensorEcuTiming**/**SensorEcuChain</**

**<RESPONSE-REF DEST=**"TD-EVENT-FRAME"**>**/**TimingPackage**/ **SensorEcuTiming**/**DataTransmitted</RESPONSE-REF>**

**SystemDescriptionPackage**/**SampleFrCluster**/ **FrChannel110MBit</PHYSICAL-CHANNEL-REF>**

**<TD-EVENT-FRAME>**

**</TD-EVENT-FRAME>**

<span id="page-181-0"></span>[8.5\)](#page-181-1).

**the ECU**

This example illustrates an example for the definition of timing constraints in an engine management system. Although the system is simplified to be included within this

The example system is an air mass controlled gasoline internal combustion engine control system. Roughly, the functionality of software components can be categorized

**Sensors** Three [SensorActuatorSwComponentType](#page-252-2)s called "MassAirFlowSen-

**Application Based Calculation** Most [ApplicationSwComponentType](#page-225-2)s calculate

**Actuators** The control of the actuators is encapsulated by the [SensorActuator-](#page-252-2)

**Engine Mode and Control** The engine can be operated in different operation modes.

**Miscellaneous** The [AtomicSwComponentType](#page-225-0) "InjBatVoltCorrectionSensor" pro-

Since giving a complete overview of the system would result in an highly connected graph, Figure [8.2](#page-183-1) shows a simplified sketch of the [System](#page-257-0) because a detailed presentation of such a system would go far beyond the scope of this section. The blue colored lines show important signal paths that are considered to be important for timing

183 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

analysis and are typically subject to be constrained by timing requirements.

vides the input from the battery voltage sensor. The [AtomicSwComponent-](#page-225-0)[Type](#page-225-0)"CylNumObserver" is checking whether a change in the cylinder number is sensed and afterwards schedules the application based calculation. In this example application it is assumed that the cylinder number is provided externally

sor", "AcceleratorPedalSensor", and "ThrottleSensor" are responsible for reading

the new control factors for the engine. In summary these components are "AcceleratorPedalVoter", "ThrottleController", "ThrottleChange", "BaseFuelMass",

[SwComponentType](#page-252-2)s "ThrottleActuator", "InjectionActuator", and "IgnitionAcuta-

The [AtomicSwComponentType](#page-225-0) "OperatingMode" includes a state machine which decides what setting for the application based calculation is used depending on the current mode, for example normal drive, idle speed, etc. Similar values are delivered by the "IdleSpeedControl" which determines important inputs

chapter it is based on a real world example in its basic concepts.

"TransientFuelMass", "Ignition", and "TotalFuelMass".

for application calculation during idle speed.

within a rate of 2,5ms.

<span id="page-182-0"></span>**8.2 Engine control**

as described in the following:

in the most important control factors.

<span id="page-182-1"></span>**8.2.1 Overview**

tor".

<span id="page-183-1"></span>**Figure 8.2: Rough sketch of an internal combustion engine control system including**

Assumed the following timing requirements are stated and imposed on the sketched

1. When the position of the accelerator pedal changes then the throttle shall be

2. The maximum age of the throttle position value tolerated by the application soft-

3. The calculation of ignition timing shall be completed latest 50ms after the a

4. The calculation of the ignition timing shall be completed 3ms after the [BswIn](#page-230-1)[terruptEntity](#page-230-1) of the Basic Software Module called "Camshaft" has been ac-

5. For each cylinder the calculation of the corresponding injection mass shall be activated every 20ms (50Hz) and shall be completed not later than 20ms after its

184 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

change of the position of the accelerator pedal has been detected.

**important signal flow paths.**

<span id="page-183-0"></span>**8.2.2 Timing Requirements**

actuated within 30ms.

ware shall not exceed 10ms.

engine control application:

tivated.

activation.

The listed requirements above need to be transformed into timing requirements captured by the capabilities of the AUTOSAR Specification of Timing Extensions. The following subsections present how the timing models look alike for every of those re-

It should be understood that the requirements from section [8.2.2](#page-183-0) can be mapped to timing constraints that reference different parts of the system. Since a comprehensive and detailed overview of the whole system would go beyond the scope of this section only the important parts of the system and its timing are given to convey the idea behind using the AUTOSAR Specification of Timing Extensions for each presented

The requirements 1 to 3 are expressed in the VFB view respectively VFB Timing [\(](#page-26-0)

Figure [8.3](#page-185-0) shows the simplified signal flow and involved components. It has been identified that the critical path of execution has an effect on four software components. The sensor software component "AccelleratorPedal" is responsible for reading in the signal and passes it to the application software component "AccelleratorPedalVoter". Afterwards the processed signal is further processed in the application software component "ThrottleController" until it is finally sent to the actuator via the actuator software component "ThrottleActuator". For specification of the timing constraint a timing description event chain shall be defined along with the appropriate timing description events. These timing descriptions and timing constraints are presented in listing [8.7](#page-185-1) and cover

185 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-184-0"></span>**8.2.3 Formal description of timing constraints in VFB View**

quirements.

timing requirement.

<span id="page-184-1"></span>**8.2.3.1 Requirement 1**

the whole path from the sensor to the actuator.

[VfbTiming](#page-26-0)).

<span id="page-185-0"></span>**Figure 8.3: Involved components for signal flow from "AcelleratorPedal" to "ThrottleAc-**

Since a timing constraint is imposed on the "sensor to actuator" communication the chosen constraint is a [LatencyTimingConstraint](#page-147-0) and its type is "Reaction". Also note that the overall timing event chain references all event chain segments the event

**Listing 8.7: Event Definitions and Constraints for Requirement 1**

**<SHORT-NAME>EngineControlVfbTiming1</SHORT-NAME>**

**<SHORT-NAME>RAcceleratorPedalPositionSensorReceived</**

**AcceleratorPedal**/**RAcceleratorPedalPositionSensor</**

**AcceleratorPedalPositionSensor</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>PAcceleratorPedalPositionSent</SHORT-NAME>**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/

**Interfaces**/**IAcceleratorPedalPosition**/

186 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/

**AcceleratorPedalPosition</DATA-ELEMENT-REF>**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

**AcceleratorPedal**/**PAcceleratorPedalPosition</PORT-REF>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/ **Interfaces**/**IAcceleratorPedalPositionSensor**/

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**tuator" for timing requirement 1.**

**<VFB-TIMING>**

**<TIMING-DESCRIPTIONS>**

**SHORT-NAME>**

**PORT-REF>**

**TYPE>**

<span id="page-185-1"></span>chain consists of.

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/

**Interfaces**/**IAcceleratorPedalPosition**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/

**AcceleratorPedalPosition</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>PVotedPedalPositionSent</SHORT-NAME>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>RVotedPedalPositionReceived</SHORT-NAME>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>PUnlimitedThrottlePositionSent</SHORT-NAME>**

**ThrottleController**/**PUnlimitedThrottlePosition</PORT-**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE**

**ThrottleController**/**RVotedPedalPosition</PORT-REF>**

**Interfaces**/**IVotedPedalPosition**/**VotedPedalPosition</**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/ **Interfaces**/**IUnlimitedThrottlePosition**/

**UnlimitedThrottlePosition</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/

**>**

**>**

**-REF>**

**TYPE>**

**>**

**TYPE>**

**REF>**

**>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

187 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**DATA-ELEMENT-REF>**

**DATA-ELEMENT-REF>**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE**

**<SHORT-NAME>RAcceleratorPedalPositionReceived</SHORT-NAME**

**AcceleratorPedalVoter**/**RAcceleratorPedalPosition</PORT**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

**AcceleratorPedalVoter**/**PVotedPedalPosition</PORT-REF>**

**Interfaces**/**IVotedPedalPosition**/**VotedPedalPosition</**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE**

**<SHORT-NAME>RUnlimitedThrottlePositionReceived</SHORT-**

**ThrottleActuator**/**RUnlimitedThrottlePosition</PORT-REF**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

**<SHORT-NAME>PUnlimitedThrottlePositionActuatorSent</SHORT**

**ThrottleActuator**/**PUnlimitedThrottlePositionActuator</**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE**

**RAcceleratorPedalPositionSensorReceived</STIMULUS-REF**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg0</**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**RAcceleratorPedalPositionReceived</RESPONSE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg1</**

**PAcceleratorPedalPositionSent</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**PAcceleratorPedalPositionSent</RESPONSE-REF>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/ **Interfaces**/**IUnlimitedThrottlePosition**/

**UnlimitedThrottlePosition</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/ **Interfaces**/**IUnlimitedThrottlePosition**/

**UnlimitedThrottlePosition</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**NAME>**

**TYPE>**

**-NAME>**

**PORT-REF>**

**>**

**>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**SEGMENT-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**SEGMENT-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>TimingChain1Seg0</SHORT-NAME>**

**Timing**/**EngineControlVfbTiming1**/

**Timing**/**EngineControlVfbTiming1**/

**<SHORT-NAME>TimingChain1Seg1</SHORT-NAME>**

**Timing**/**EngineControlVfbTiming1**/

**Timing**/**EngineControlVfbTiming1**/

188 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**SEGMENT-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**SEGMENT-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**SEGMENT-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**SEGMENT-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>TimingChain1Seg1\_1</SHORT-NAME>**

**PVotedPedalPositionSent</RESPONSE-REF>**

**<SHORT-NAME>TimingChain1Seg2</SHORT-NAME>**

**PVotedPedalPositionSent</STIMULUS-REF>**

**<SHORT-NAME>TimingChain1Seg2\_1</SHORT-NAME>**

**Timing**/**EngineControlVfbTiming1**/

**Timing**/**EngineControlVfbTiming1**/

**<SHORT-NAME>TimingChain1Seg3</SHORT-NAME>**

**Timing**/**EngineControlVfbTiming1**/

**Timing**/**EngineControlVfbTiming1**/

189 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**RVotedPedalPositionReceived</RESPONSE-REF>**

**Timing**/**EngineControlVfbTiming1**/

**Timing**/**EngineControlVfbTiming1**/

**Timing**/**EngineControlVfbTiming1**/

**Timing**/**EngineControlVfbTiming1**/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**RAcceleratorPedalPositionReceived</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg2</**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**RUnlimitedThrottlePositionReceived</RESPONSE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg3</**

**PUnlimitedThrottlePositionSent</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg2\_1</**

**PUnlimitedThrottlePositionSent</RESPONSE-REF>**

**RVotedPedalPositionReceived</STIMULUS-REF>**

**Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg1\_1</**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**>**

**<SEGMENT-REFS>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**<LATENCY-TIMING-CONSTRAINT>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**TYPE>**

**>**

**SEGMENT-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>TimingChain1Seg4</SHORT-NAME>**

**Timing**/**EngineControlVfbTiming1**/

**Timing**/**EngineControlVfbTiming1**/

**<SHORT-NAME>TimingChain1AllSeg</SHORT-NAME>**

**Timing**/**EngineControlVfbTiming1**/

**Timing**/**EngineControlVfbTiming1**/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**RUnlimitedThrottlePositionReceived</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg4</**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg0</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg1</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg2</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg3</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg4</**

**<SHORT-NAME>TimingChain1AllSegLatency</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-**

190 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1AllSeg</SCOPE-REF**

**Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg1\_1</**

**Timing**/**EngineControlVfbTiming1**/**TimingChain1Seg2\_1</**

**RAcceleratorPedalPositionSensorReceived</STIMULUS-REF**

**PUnlimitedThrottlePositionActuatorSent</RESPONSE-REF>**

**PUnlimitedThrottlePositionActuatorSent</RESPONSE-REF>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**</VFB-TIMING>**

<span id="page-190-0"></span>**8.2.3.2 Requirement 2**

<span id="page-190-2"></span>[8.8.](#page-190-2)

**</TIMING-REQUIREMENTS>**

**<CSE-CODE>**1**</CSE-CODE>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE-FACTOR>**28**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**30**</CSE-CODE-FACTOR>**

**Components**/**EngineControl</COMPONENT-REF>**

Requirement 2 specifies a typical timing constraint concerning the age of data provided by a sensor. For calculation in the [AtomicSwComponentType](#page-225-0) called "BaseFuelMass" — which is here chosen as an example of the application software — a maximum age of input data concerning the throttle angle shall be guaranteed. The sensor value is determined in the [SensorActuatorSwComponentType](#page-252-2) called "ThrottleSensor" and is passed to the application software. Figure [8.4](#page-190-1) shows all involved software components.

<span id="page-190-1"></span>**Figure 8.4: Involved components for signal flow from "ThrottleSensor" to application**

Please note that even if the signal flow continuous to other parts of the system, it is possible to specify only this aspect of the desired timing behavior as shown in listing

**Listing 8.8: Event Definitions and Constraints for Requirement 2**

191 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**component "BaseFuelMass" for timing requirement 2.**

**<VFB-TIMING>**

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/

**<SHORT-NAME>EngineControlVfbTiming2</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/

**Interfaces**/**IThrottlePositionSensor**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/

**ThrottlePositionSensor</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>PThrottlePositionSent</SHORT-NAME>**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/ **ThrottleSensor**/**PThrottlePosition</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/

**<SHORT-NAME>RThrottlePositionSensorReceived</SHORT-NAME>**

**ThrottleSensor**/**RThrottlePositionSensor</PORT-REF>**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

**Interfaces**/**IThrottlePosition**/**ThrottlePosition</DATA-**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE**

**Interfaces**/**IThrottlePosition**/**ThrottlePosition</DATA-**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming2**/**TimingChain2Seg0</**

**RThrottlePositionSensorReceived</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **Timing**/**EngineControlVfbTiming2**/**PThrottlePositionSent<**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>RThrottlePositionReceived</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/ **BaseFuelMass**/**RThrottlePosition</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>TimingChain2Seg0</SHORT-NAME>**

**<SHORT-NAME>TimingChain2Seg1</SHORT-NAME>**

192 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Timing**/**EngineControlVfbTiming2**/

**<TIMING-DESCRIPTIONS>**

**TYPE>**

**ELEMENT-REF>**

**ELEMENT-REF>**

**/RESPONSE-REF>**

**SEGMENT-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**TYPE>**

**>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **Timing**/**EngineControlVfbTiming2**/**PThrottlePositionSent<**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming2**/**TimingChain2Seg1</**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming2**/**TimingChain2Seg0</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming2**/**TimingChain2Seg1</**

**<SHORT-NAME>TimingChain2AllSegLatency</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>AGE</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming2**/**TimingChain2Seg1</SCOPE-REF>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

In requirement 3 a more complex timing description event chain is constrained. The first part of the event chain is already defined in the context of requirement 1. Thus, one can reference the set of defined events as well as the already specified timing description event chains. The second part of the event chain captures the feedback in the system that observes the sensor, in particular "ThrottleSensor". Please note that all events shall have a functional dependency, so it is important to understand that

193 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**RThrottlePositionSensorReceived</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**RThrottlePositionReceived</RESPONSE-REF>**

**Timing**/**EngineControlVfbTiming2**/

**RThrottlePositionReceived</RESPONSE-REF>**

**<SHORT-NAME>TimingChain2AllSeg</SHORT-NAME>**

**Timing**/**EngineControlVfbTiming2**/

**Timing**/**EngineControlVfbTiming2**/

**/STIMULUS-REF>**

**SEGMENT-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<MAXIMUM>**

**</MAXIMUM>**

**</VFB-TIMING>**

<span id="page-192-0"></span>**8.2.3.3 Requirement 3**

**</TIMING-REQUIREMENTS>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

the [SensorActuatorSwComponentType](#page-252-2) "ThrottleSensor" shall utilize up-to-date information of the [SensorActuatorSwComponentType](#page-252-2) "ThrottleActuator". Figure [8.5](#page-193-0) shows the entire signal path and listing [8.9](#page-193-1) presents the entire timing information con-

<span id="page-193-0"></span>**Figure 8.5: Involved components for signal flow from sensor software component "AccelleratorPedal" to actuator software component "IgnitionActuator" for timing require-**

**Listing 8.9: Event Definitions and Constraints for Requirement 3**

**<SHORT-NAME>EngineControlVfbTiming3</SHORT-NAME>**

**<SHORT-NAME>PMafRateOutSent</SHORT-NAME>**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/ **BaseFuelMass**/**PMafRateOut</PORT-REF>**

**<SHORT-NAME>RMafRateOutReceived</SHORT-NAME>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/**Ignition**/

**Interfaces**/**IMafRateOut**/**MafRateOut</DATA-ELEMENT-REF>**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

194 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**RMafRateOut</PORT-REF>**

sisting of timing descriptions and timing constraints.

**<VFB-TIMING>**

**<TIMING-DESCRIPTIONS>**

**>**

<span id="page-193-1"></span>**ment 3.**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/

**<SHORT-NAME>PIgnitionTimingSent</SHORT-NAME>**

**TYPE>**

**ELEMENT-REF>**

**ELEMENT-REF>**

**RESPONSE-REF>**

**SEGMENT-REF>**

**STIMULUS-REF>**

**RESPONSE-REF>**

**SEGMENT-REF>**

**<SEGMENT-REFS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**TYPE>**

**>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**PIgnitionTiming</PORT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>TimingChain3Seg0</SHORT-NAME>**

**<SHORT-NAME>TimingChain3Seg1</SHORT-NAME>**

195 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Timing**/**EngineControlVfbTiming1**/

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/**Ignition**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/ **Interfaces**/**IIgnitionTiming**/**IgnitionTiming</DATA-**

**<SHORT-NAME>RIgnitionTimingReceived</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/ **IngnitionActuator**/**RIgnitionTiming</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/ **Interfaces**/**IIgnitionTiming**/**IgnitionTiming</DATA-**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**RUnlimitedThrottlePositionReceived</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **Timing**/**EngineControlVfbTiming3**/**PMafRateOutSent</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming3**/**TimingChain3Seg0</**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **Timing**/**EngineControlVfbTiming3**/**PMafRateOutSent</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **Timing**/**EngineControlVfbTiming3**/**RMafRateOutReceived</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**Timing**/**EngineControlVfbTiming3**/**TimingChain3Seg1\_1</**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE**

**Interfaces**/**IMafRateOut**/**MafRateOut</DATA-ELEMENT-REF>**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-**

**</SEGMENT-REFS>**

**STIMULUS-REF>**

**RESPONSE-REF>**

**SEGMENT-REF>**

**STIMULUS-REF>**

**SEGMENT-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**>**

**<SEGMENT-REFS>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>TimingChain3Seg1\_1</SHORT-NAME>**

**<SHORT-NAME>TimingChain3Seg2</SHORT-NAME>**

**Timing**/**EngineControlVfbTiming3**/

**RIgnitionTimingReceived</RESPONSE-REF>**

**<SHORT-NAME>TimingChain3AllSeg</SHORT-NAME>**

**RIgnitionTimingReceived</RESPONSE-REF>**

**Timing**/**EngineControlVfbTiming1**/

**Timing**/**EngineControlVfbTiming3**/

196 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **Timing**/**EngineControlVfbTiming3**/**RMafRateOutReceived</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **Timing**/**EngineControlVfbTiming3**/**PIgnitionTimingSent</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **Timing**/**EngineControlVfbTiming3**/**PIgnitionTimingSent</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming3**/**TimingChain3Seg2</**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming2**/**TimingChain2Seg0</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming2**/**TimingChain2Seg1</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming3**/**TimingChain3Seg0</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming3**/**TimingChain3Seg1</**

**Timing**/**EngineControlVfbTiming1**/**TimingChain1AllSeg</**

**RAcceleratorPedalPositionSensorReceived</STIMULUS-REF**

**Timing**/**EngineControlVfbTiming3**/**TimingChain3Seg1\_1</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlVfbTiming3**/**TimingChain3Seg2</**

**<SHORT-NAME>TimingChain3AllSegLatency</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-**

**<CSE-CODE-FACTOR>**50**</CSE-CODE-FACTOR>**

**Timing**/**EngineControlVfbTiming1**/

**Timing**/**EngineControlVfbTiming2**/

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**50**</CSE-CODE-FACTOR>**

197 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**RThrottlePositionReceived</TARGET-REF>**

**<SHORT-NAME>TimingChain3AllSegLatency</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming3**/**TimingChain3AllSeg</SCOPE-REF**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming3**/**TimingChain3AllSeg</SCOPE-REF**

**<SOURCE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**PUnlimitedThrottlePositionActuatorSent</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**SEGMENT-REF>**

**SEGMENT-REF>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**<OFFSET-TIMING-CONSTRAINT>**

**<SHORT-NAME>Otc</SHORT-NAME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**</OFFSET-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-GUARANTEES>**

**TYPE>**

**> <MAXIMUM>**

**</MAXIMUM>**

**<MAXIMUM>**

**</MAXIMUM>**

**TYPE>**

**> <MAXIMUM>**

**</MAXIMUM>**

**</VFB-TIMING>**

**</TIMING-REQUIREMENTS>**

**</TIMING-GUARANTEES> <TIMING-REQUIREMENTS>**

**Timing**/**EngineControlVfbTiming3**/**TimingChain3Seg1\_1</**

<span id="page-197-0"></span>**8.2.4 Formal description of timing constraints in ECU View**

respectively ECU Timing ([EcuTiming](#page-32-2)).

<span id="page-197-1"></span>**8.2.4.1 Requirement 4**

shown in Figure [8.6.](#page-197-2)

<span id="page-197-3"></span>[8.10.](#page-197-3)

**<ECU-TIMING>**

**<TIMING-DESCRIPTIONS>**

Since requirement 4 references to events that are related to basic software modules, namely the interrupt system, the events shall be defined in the scope of the ECU View

The stimulus event of the timing description event chain for this requirements is the start of the [BswInterruptEntity](#page-230-1) of the basic software module called "Camshaft". And as a result the runnable entity of the software component "IgnitionActuator" is activated. The response event of the timing description event chain is the termination of the [RunnableEntity](#page-248-0) belonging to the software component "IgnitionActuator" as

<span id="page-197-2"></span>**Figure 8.6: Involved components and control flow for timing requirement 4.**

The timing description events and event chains for this case are presented in listing

**Listing 8.10: Event Definitions and Constraints for Requirement 4**

**<SHORT-NAME>EngineControlEcuTiming</SHORT-NAME>**

198 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>CamShaftISRActivated</SHORT-NAME>**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR>**

**<BSW-MODULE-ENTITY-REF DEST=**"BSW-INTERRUPT-ENTITY"**>**/

**<BSW-MODULE-ENTITY-REF DEST=**"BSW-INTERRUPT-ENTITY"**>**/

**<BSW-MODULE-ENTITY-REF DEST=**"BSW-INTERRUPT-ENTITY"**>**/

**<SHORT-NAME>CamShaftISRStarted</SHORT-NAME>**

**<SHORT-NAME>CamShaftIsrTerminated</SHORT-NAME>**

**MODULE-ENTITY-REF>**

**MODULE-ENTITY-REF>**

**MODULE-ENTITY-REF>**

**NAME>**

**NAME>**

**NAME>**

**</TD-EVENT-BSW-INTERNAL-BEHAVIOR> <TD-EVENT-BSW-INTERNAL-BEHAVIOR>**

**</TD-EVENT-BSW-INTERNAL-BEHAVIOR> <TD-EVENT-BSW-INTERNAL-BEHAVIOR>**

**</TD-EVENT-BSW-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**STIMULUS-REF>**

**Modules**/**CamShaft**/**CamShaftBehavior**/**CamShaftISR</BSW-**

**Modules**/**CamShaft**/**CamShaftBehavior**/**CamShaftISR</BSW-**

**Modules**/**CamShaft**/**CamShaftBehavior**/**CamShaftISR</BSW-**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>BSW**-**MODULE**-**ENTITY**-**TERMINATED</TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**

**<SHORT-NAME>IgnitionActuatorCalculationActivated</SHORT-**

**<SHORT-NAME>IgnitionActuatorCalculationStarted</SHORT-**

**<SHORT-NAME>IgnitionActuatorCalculationTerminated</SHORT-**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**Components**/ **IngnitionActuator**/**IgnitionActuatorBehavior**/ **IngnitionActuatorCalculation</RUNNABLE-REF> <TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>RUNNABLE**-**ENTITY**-**STARTED</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**Components**/ **IngnitionActuator**/**IgnitionActuatorBehavior**/ **IngnitionActuatorCalculation</RUNNABLE-REF> <TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>RUNNABLE**-**ENTITY**-**TERMINATED</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<STIMULUS-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/ **Timing**/**EngineControlEcuTiming**/**CamShaftISRStarted</**

**<SHORT-NAME>TimingChain4Seg1</SHORT-NAME>**

199 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**Components**/ **IngnitionActuator**/**IgnitionActuatorBehavior**/ **IngnitionActuatorCalculation</RUNNABLE-REF> <TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>RUNNABLE**-**ENTITY**-**ACTIVATED</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>BSW**-**MODULE**-**ENTITY**-**STARTED</TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>BSW**-**MODULE**-**ENTITY**-**ACTIVATED</TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**

**<RESPONSE-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/

**RESPONSE-REF>**

**SEGMENT-REF>**

**STIMULUS-REF>**

**SEGMENT-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**SEGMENT-REF>**

**STIMULUS-REF>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**SEGMENT-REF>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>TimingChain4Seg2</SHORT-NAME>**

**<SHORT-NAME>TimingChain4Seg3</SHORT-NAME>**

**<SHORT-NAME>TimingChain4AllSeg</SHORT-NAME>**

**Timing**/**EngineControlEcuTiming**/

200 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Timing**/**EngineControlEcuTiming**/

**Timing**/**EngineControlEcuTiming**/

**Timing**/**EngineControlEcuTiming**/

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**Timing**/**EngineControlEcuTiming**/**CamShaftIsrTerminated</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlEcuTiming**/**TimingChain4Seg1</**

**<STIMULUS-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/

**<RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**IgnitionActuatorCalculationStarted</RESPONSE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlEcuTiming**/**TimingChain4Seg2</**

**<STIMULUS-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**IgnitionActuatorCalculationStarted</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**IgnitionActuatorCalculationTerminated</RESPONSE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlEcuTiming**/**TimingChain4Seg3</**

**<STIMULUS-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/ **Timing**/**EngineControlEcuTiming**/**CamShaftISRStarted</**

**<RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**IgnitionActuatorCalculationTerminated</RESPONSE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlEcuTiming**/**TimingChain4Seg1</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlEcuTiming**/**TimingChain4Seg2</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/ **Timing**/**EngineControlEcuTiming**/**TimingChain4Seg3</**

**Timing**/**EngineControlEcuTiming**/**CamShaftIsrTerminated</**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>TimingChain4AllSegLatency</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlEcuTiming**/**TimingChain4AllSeg</SCOPE-REF>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

<span id="page-200-0"></span>**8.2.5 Formal description of timing constraints in SW-C View**

**<CSE-CODE-FACTOR>**3**</CSE-CODE-FACTOR>**

Requirement 5 refers to execution behavior of a software component's [RunnableEn](#page-248-0)[tity](#page-248-0) and therefore the scope is the Software Component (SW-C) View respectively

The SW-C timing references the internal behavior of [RunnableEntity](#page-248-0) of SW-Cs. Here one reference the [RunnableEntity](#page-248-0) of the software component "Ignition" which is a [ComplexDeviceDriverSwComponentType](#page-235-1). In essence, the stated timing requirement requires firstly that the delay between activation and termination of the [RunnableEntity](#page-248-0) is less than or equal 20 ms and secondly that the [RunnableEn](#page-248-0)[tity](#page-248-0) is triggered at a frequency of 50 Hz which means that the runnable entity is

**Figure 8.7: Involved component and control flow for timing requirement 5.**

**Listing 8.11: Event Definitions and Constraints for Requirement 5**

201 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**TYPE>**

**<MAXIMUM>**

**</MAXIMUM>**

Software Component (SW-C) Timing ([SwcTiming](#page-27-0)).

<span id="page-200-1"></span>**8.2.5.1 Requirement 5**

periodically activated every 20 ms.

**<SWC-TIMING>**

**</ECU-TIMING>**

**</TIMING-REQUIREMENTS>**

**<SHORT-NAME>EngineControlSwcTimingIgnition</SHORT-NAME>**

**<SHORT-NAME>IgnitionTimingCalculationActivated</SHORT-**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>RUNNABLE**-**ENTITY**-**ACTIVATED</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>RUNNABLE**-**ENTITY**-**STARTED</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<SHORT-NAME>IgnitionTimingCalculationTerminated</SHORT-**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>RUNNABLE**-**ENTITY**-**TERMINATED</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<STIMULUS-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**IgnitionTimingCalculationActivated</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**IgnitionTimingCalculationTerminated</RESPONSE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<SHORT-NAME>CalculateIgnitionTimingTriggeringConstraint</**

**Timing**/**EngineControlSwcTimingIgnition**/**TimingChain5<**

**Timing**/**EngineControlSwcTimingIgnition**/

**Timing**/**EngineControlSwcTimingIgnition**/

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**Components**/**Ignition** /**IngnitionBehavior**/**IgnitionTimingCalculation</**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**Components**/**Ignition** /**IngnitionBehavior**/**IgnitionTimingCalculation</**

**<SHORT-NAME>IgnitionTimingCalculationStarted</SHORT-NAME> <RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**Components**/**Ignition** /**IngnitionBehavior**/**IgnitionTimingCalculation</**

**<CATEGORY />**

**<TIMING-DESCRIPTIONS>**

**NAME>**

**RUNNABLE-REF>**

**RUNNABLE-REF>**

**RUNNABLE-REF>**

**NAME>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**SHORT-NAME>**

**/SEGMENT-REF>**

**<PERIODIC-EVENT-TRIGGERING>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

202 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>TimingChain5</SHORT-NAME>**

**</PERIODIC-EVENT-TRIGGERING> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**TYPE>**

**REF> <MAXIMUM>**

**</MAXIMUM>**

**</SWC-TIMING>**

[TimingConstraint](#page-22-3)s.

[SwComponentType](#page-238-2).

**</TIMING-REQUIREMENTS>**

**<SHORT-NAME>TimingChain5Latency</SHORT-NAME>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

**Ignition**/**IngnitionBehavior</BEHAVIOR-REF>**

<span id="page-202-0"></span>**8.3 Describing and Constraining Sensor and Actuator Timing**

Chapter [5.1](#page-83-0) describes the specification of VFB timing description events and introduces the attribute [isExternal](#page-84-4) of such events. If the attribute is set to TRUE, then the event is considered to be *external*, which means that the event is supposed to occur on the physical sensor and/or actuator a [SensorActuatorSwCompo](#page-252-2)[nentType](#page-252-2), a [ComplexDeviceDriverSwComponentType](#page-235-1) and [EcuAbstraction-](#page-238-2)[SwComponentType](#page-238-2) is dealing with. This chapter describes how this attribute is used to describe events for sensor and actuator timing, how the different events of such kind relate to each other in event chains, and how the timing can be constrained using

One of the important purposes of the Timing Extensions is to specify end-to-end timing constraints already in early development phases. However, in the VFB view there does not exist such elements like physical sensors, physical actuators, or other hardware related elements to attach events to. Therefore, timing description events related to the VFB View can be used to declare "external" events. For sensor and actuator timing four cases can be distinguished: external events can be observed between a [SensorAc](#page-252-2)[tuatorSwComponentType](#page-252-2) and a [ComplexDeviceDriverSwComponentType](#page-235-1), as well as between a [SensorActuatorSwComponentType](#page-252-2) and an [EcuAbstraction-](#page-238-2)

203 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/**Components**/

**<LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlSwcTimingIgnition**/**TimingChain5</SCOPE-**

<span id="page-203-0"></span>**8.3.1 External Event of a Sensor accessed via S/R**

attribute of the other event is set to FALSE.

the other event is set to FALSE.

tion call.

In this case the [SensorActuatorSwComponentType](#page-252-2) receives data from the [EcuAbstractionSwComponentType](#page-238-2) or [ComplexDeviceDriverSwComponent-](#page-235-1)[Type](#page-235-1) through a sender-receiver interface via its required port. Two events [TDEvent-](#page-85-2)[VariableDataPrototype](#page-85-2), indicating the receipt of data, are specified and both referencing the same required port and pointing to the the same [VariableDataProto](#page-260-1)[type](#page-260-1). The attribute [isExternal](#page-84-4) of one of those events is set to TRUE and the same

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-252-2). And the notion is that the

In this case the [SensorActuatorSwComponentType](#page-252-2) sends data to the [EcuAbstractionSwComponentType](#page-238-2) or [ComplexDeviceDriverSwComponent-](#page-235-1)[Type](#page-235-1) through a S/R interface via its provided port. Two events [TDEventVariable-](#page-85-2)[DataPrototype](#page-85-2), indicating the sending of data, are specified and both referencing the same provided port and pointing to the the same [VariableDataPrototype](#page-260-1). The attribute [isExternal](#page-84-4) of one of those events is set to TRUE and the same attribute of

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the sending of the data via the corresponding provided port of the [SensorActuatorSwComponentType](#page-252-2). And the notion is that the

In this case the [SensorActuatorSwComponentType](#page-252-2) receives data from the [EcuAbstractionSwComponentType](#page-238-2) or [ComplexDeviceDriverSwComponent-](#page-235-1)[Type](#page-235-1) through a C/S interface on its required port. Two events [TDEventOperation](#page-87-0), indicating the receipt of the results of such an operation call, are specified and both referencing the same required port and pointing to the the same [ClientServerOp](#page-234-0)[eration](#page-234-0). The attribute [isExternal](#page-84-4) of one of those events is set to TRUE and the

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-252-2). And the notion is that the external event occurs before the event indicating the receipt of the result of the opera-

204 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

external event occurs before the event indicating the receipt of data.

event indicating the sending of data occurs before the external event.

<span id="page-203-2"></span>**8.3.3 External Event of a Sensor accessed via C/S**

same attribute of the other event is set to FALSE.

<span id="page-203-1"></span>**8.3.2 External Event of an Actuator accessed via S/R**

<span id="page-204-0"></span>**8.3.4 External Event of an Actuator accessed via C/S**

[Type](#page-235-1) through a C/S interface on its required port.

the "Output Latency".

<span id="page-204-2"></span>**8.3.5.1 Input latency**

<span id="page-204-3"></span>**8.3.5.2 Output latency**

In this case the [SensorActuatorSwComponentType](#page-252-2) sends data to the [EcuAbstractionSwComponentType](#page-238-2) or [ComplexDeviceDriverSwComponent-](#page-235-1)

Two events [TDEventOperation](#page-87-0), indicating the invocation of the such an operation call, are specified and both referencing the same required port and pointing to the the same [ClientServerOperation](#page-234-0). The attribute [isExternal](#page-84-4) of one of those events

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-252-2). And the notion is that the

To express an end-to-end sensor or actuator timing description event chain that also comprises hardware related latencies, already at VFB level, it is necessary to set the attribute [isExternal](#page-84-4) of the stimulus and/or response accordingly. The overall endto-end timing description event chain thus also comprises the "Input Latency" and/or

The input latency is defined as the time latency between the point in time where the data is generated by a hardware I/O (e.g. a physical sensor) and the point in time where it is available for the application component, e.g. a [SensorActuatorSwCom](#page-252-2)[ponentType](#page-252-2). The input latency is the time between the two events described in [8.3.1](#page-203-0)

The output latency is defined as the time latency between the point in time where the data is sent by the application component, e.g. a [SensorActuatorSwComponent-](#page-252-2)[Type](#page-252-2), and the point in time where it is consumed by a hardware I/O (e.g. a physical actuator). The output latency is the time between the two events described in [8.3.2](#page-203-1)

205 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

and [8.3.3,](#page-203-2) respectively, depending on the communication type.

and [8.3.4,](#page-204-0) respectively, depending on the communication type.

event indicating the invocation of the operation occurs before the external event.

<span id="page-204-1"></span>**8.3.5 Considering hardware I/O latency of EventChains at VFB-level**

is set to TRUE and the same attribute of the other event is set to FALSE.

<span id="page-205-0"></span>**8.3.6 Constraining Input or Output Latency**

<span id="page-205-1"></span>**A Constraint History**

<span id="page-205-3"></span>**A.1.1 Added Traceables in R4.0.1**

<span id="page-205-4"></span>**A.1.2 Changed Traceables in R4.0.1**

<span id="page-205-5"></span>**A.1.3 Deleted Traceables in R4.0.1**

<span id="page-205-6"></span>**A.1.4 Added Constraints in R4.0.1**

<span id="page-205-7"></span>**A.1.5 Changed Constraints in R4.0.1**

none

none

none

none

none

The input or output latency can, for example, be modeled as event chain playing the role of a segment of the overall end-to-end chain. The overall end-to-end chain and also the input and output event chain segments can have attached timing constraints. This way either the overall end-to-end timing behavior or only the input and output

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-205-2"></span>**A.1 Constraint and Specification Item History of this document**

206 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

behavior including hardware delay can be constrained already at VFB-level.

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release 4.0.1**

<span id="page-206-0"></span>**A.1.6 Deleted Constraints in R4.0.1**

<span id="page-206-2"></span>**A.2.1 Added Traceables in R4.0.2**

<span id="page-206-3"></span>**A.2.2 Changed Traceables in R4.0.2**

<span id="page-206-4"></span>**A.2.3 Deleted Traceables in R4.0.2**

<span id="page-206-5"></span>**A.2.4 Added Constraints in R4.0.2**

<span id="page-206-6"></span>**A.2.5 Changed Constraints in R4.0.2**

<span id="page-206-7"></span>**A.2.6 Deleted Constraints in R4.0.2**

<span id="page-206-9"></span>**A.3.1 Added Traceables in R4.0.3**

**Number Heading**

<span id="page-206-1"></span>**A.2 Constraint and Specification Item History of this document**

<span id="page-206-8"></span>**A.3 Constraint and Specification Item History of this document**

207 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**according to AUTOSAR Release 4.0.3**

**according to AUTOSAR Release 4.0.2**

none

none

none

none

none

none

none

[\[TPS\\_TIMEX\\_00001\]](#page-80-1) Purpose of [TimingDescriptionEvent](#page-81-0) [\[TPS\\_TIMEX\\_00002\]](#page-119-1) Purpose of [TimingDescriptionEventChain](#page-120-0)

[\[TPS\\_TIMEX\\_00005\]](#page-148-1) [AgeConstraint](#page-149-0) to specify age constraints

model

entities

[\[TPS\\_TIMEX\\_00016\]](#page-83-1) Purpose of [TDEventVfb](#page-84-2)

tities [\[TPS\\_TIMEX\\_00021\]](#page-94-1) Purpose of [TDEventCom](#page-95-0)

[\[TPS\\_TIMEX\\_00027\]](#page-105-1) Purpose of [TDEventComplex](#page-105-2)

[\[TPS\\_TIMEX\\_00029\]](#page-102-0) Purpose of [TDEventBsw](#page-258-0)

[\[TPS\\_TIMEX\\_00032\]](#page-26-2) Purpose of [VfbTiming](#page-26-0) [\[TPS\\_TIMEX\\_00033\]](#page-26-3) Purpose of [SwcTiming](#page-27-0) [\[TPS\\_TIMEX\\_00034\]](#page-28-0) Purpose of [SystemTiming](#page-28-1) [\[TPS\\_TIMEX\\_00035\]](#page-29-2) Purpose of [BswModuleTiming](#page-29-3)

[\[TPS\\_TIMEX\\_00036\]](#page-31-1) Purpose of [EcuTiming](#page-32-2)

<span id="page-207-0"></span>**A.3.2 Changed Traceables in R4.0.3**

none

ule entities

are called

mode communication

[\[TPS\\_TIMEX\\_00037\]](#page-35-3) [TimingConstraint](#page-22-3) is a [Traceable](#page-259-0)

[\[TPS\\_TIMEX\\_00009\]](#page-33-1) Optional use of timing extensions

rences of events

sender/receiver ports

FlexRay communication cycle

TTCAN communication cycle

[\[TPS\\_TIMEX\\_00003\]](#page-129-1) [EventTriggeringConstraint](#page-129-2) specifies occurrence behavior respectively

[\[TPS\\_TIMEX\\_00006\]](#page-150-2) [SynchronizationTimingConstraint](#page-150-0) specifies synchronicity constraints [\[TPS\\_TIMEX\\_00007\]](#page-158-2) [ExecutionOrderConstraint](#page-160-0) specifies sequence of executing executable

[\[TPS\\_TIMEX\\_00008\]](#page-171-1) [ExecutionTimeConstraint](#page-172-0) to specify execution time constraints

[\[TPS\\_TIMEX\\_00010\]](#page-130-1) [PeriodicEventTriggering](#page-130-2) specifies periodic occurrences of events [\[TPS\\_TIMEX\\_00011\]](#page-135-1) [SporadicEventTriggering](#page-135-2) specifies sporadic occurrences of events [\[TPS\\_TIMEX\\_00012\]](#page-136-1) [ConcretePatternEventTriggering](#page-137-0) specifies concrete pattern of occur-

[\[TPS\\_TIMEX\\_00013\]](#page-139-1) [BurstPatternEventTriggering](#page-140-0) specifies burst of occurrences of events [\[TPS\\_TIMEX\\_00014\]](#page-143-1) [ArbitraryEventTriggering](#page-143-2) specifies arbitrary occurrences of an event [\[TPS\\_TIMEX\\_00015\]](#page-157-1) [OffsetTimingConstraint](#page-158-0) specifies offset between occurrences of events

[\[TPS\\_TIMEX\\_00017\]](#page-85-0) [TDEventVariableDataPrototype](#page-85-2) specifies events observable at

[\[TPS\\_TIMEX\\_00018\]](#page-86-0) [TDEventOperation](#page-87-0) specifies events obeservable at client/server ports. [\[TPS\\_TIMEX\\_00019\]](#page-88-1) [TDEventModeDeclaration](#page-88-0) specifies events obeservable at mode ports. [\[TPS\\_TIMEX\\_00020\]](#page-91-1) [TDEventSwcInternalBehavior](#page-92-0) specifies observable events of runnable en-

[\[TPS\\_TIMEX\\_00022\]](#page-96-0) [TDEventISignal](#page-96-3) specifies events related to the exchange of I-Signals [\[TPS\\_TIMEX\\_00023\]](#page-96-1) [TDEventIPdu](#page-96-2) specifies events related to the exchange of I-PDUs

[\[TPS\\_TIMEX\\_00024\]](#page-97-0) [TDEventFrame](#page-97-1) specifies events related to the exchange of network frames [\[TPS\\_TIMEX\\_00025\]](#page-100-0) [TDEventFrClusterCycleStart](#page-100-3) specifies the event related to the start of a

[\[TPS\\_TIMEX\\_00026\]](#page-100-1) [TDEventTTCanCycleStart](#page-101-3) specifies the event related to the start of a

[\[TPS\\_TIMEX\\_00028\]](#page-101-1) [TDEventBswInternalBehavior](#page-101-2) specifies observable events of BSW mod-

[\[TPS\\_TIMEX\\_00030\]](#page-103-0) [TDEventBswModule](#page-103-1) specifies observable events when basic software entries

[\[TPS\\_TIMEX\\_00031\]](#page-104-0) [TDEventBswModeDeclaration](#page-104-1) specifies observable events in case of BSW

**Table A.1: Added Traceables in 4.0.3**

208 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[TPS\\_TIMEX\\_00004\]](#page-145-1) [LatencyTimingConstraint](#page-147-0) specifies latency constraints

<span id="page-208-0"></span>**A.3.3 Deleted Traceables in R4.0.3**

<span id="page-208-1"></span>**A.3.4 Added Constraints in R4.0.3**

[\[constr\\_4500\]](#page-108-2) Restricted usage of functions

<span id="page-208-2"></span>**A.3.5 Changed Constraints in R4.0.3**

<span id="page-208-3"></span>**A.3.6 Deleted Constraints in R 4.0.3**

<span id="page-208-5"></span>**A.4.1 Added Traceables in R4.1.1**

[\[TPS\\_TIMEX\\_00040\]](#page-33-2) Blueprinting [VfbTiming](#page-26-0)

[\[TPS\\_TIMEX\\_00044\]](#page-91-2) Purpose of [TDEventSwc](#page-91-3)

[\[TPS\\_TIMEX\\_00042\]](#page-84-0) Purpose of [TDEventVfbPort](#page-84-3) [\[TPS\\_TIMEX\\_00043\]](#page-84-1) Purpose of [TDEventVfbReference](#page-85-1)

**Number Heading**

[\[constr\\_4501\]](#page-108-1) Application rule for the occurrence expression [\[constr\\_4502\]](#page-108-3) Use references only as function operands

[\[constr\\_4504\]](#page-149-1) Restricted usage of [AgeConstraint](#page-149-0)

**Number Heading**

The constraints listed in the table below were added in this release.

[\[constr\\_4505\]](#page-141-0) Specifying minimum and maximum number of occurrences [\[constr\\_4506\]](#page-141-1) Specifying minimum inter-arrival time and pattern length [\[constr\\_4507\]](#page-141-2) Specifying pattern length, pattern jitter and patter period

**according to AUTOSAR Release 4.1.1**

[\[TPS\\_TIMEX\\_00038\]](#page-163-0) Purpose of [EOCExecutableEntityRefAbstract](#page-162-4)

[\[TPS\\_TIMEX\\_00041\]](#page-163-1) Purpose of [EOCExecutableEntityRefGroup](#page-162-0)

[\[TPS\\_TIMEX\\_00046\]](#page-164-0) Purpose of [EOCExecutableEntityRef](#page-162-5)

[\[TPS\\_TIMEX\\_00039\]](#page-89-0) [TDEventTrigger](#page-90-0) specifies events observable at trigger ports

[\[TPS\\_TIMEX\\_00045\]](#page-93-1) Purpose of [TDEventSwcInternalBehaviorReference](#page-93-2)

[\[constr\\_4503\]](#page-116-2) Restricted usage of [AutosarOperationArgumentInstance](#page-113-0) for Content Filter

**Table A.2: Added Constraints in R4.0.3**

<span id="page-208-4"></span>**A.4 Constraint and Specification Item History of this document**

**Table A.3: Added Traceables in 4.1.1**

209 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

none

none

none

<span id="page-209-0"></span>**A.4.2 Changed Traceables in R4.1.1**

<span id="page-209-1"></span>**A.4.3 Deleted Traceables in R4.1.1**

<span id="page-209-2"></span>**A.4.4 Added Constraints in R4.1.1**

[\[constr\\_4509\]](#page-34-1) Only [VfbTiming](#page-26-0) shall be a Blueprint

[\[constr\\_4516\]](#page-121-5) Specifying event chain segments

[\[constr\\_4519\]](#page-138-1) Specifying [patternLength](#page-137-1)

chains

[Group](#page-162-0)

[\[constr\\_4511\]](#page-93-4) Validity of referencing [RunnableEntity](#page-248-0) [\[constr\\_4512\]](#page-93-5) Validity of referencing [VariableAccess](#page-259-2)

[\[constr\\_4517\]](#page-121-6) Referencing no further event chain segments

[\[constr\\_4523\]](#page-167-1) Specifying attributes [maxCycles](#page-162-7) and [maxSlots](#page-162-8) [\[constr\\_4524\]](#page-167-2) Referencing [TimingDescriptionEvent](#page-81-0)

[cutableEntityRefGroup](#page-162-0)s

[CExecutableEntityRef](#page-162-5)s

resenting a cycle

<span id="page-209-3"></span>**A.4.5 Changed Constraints in R4.1.1**

[\[constr\\_4520\]](#page-155-2) Specifying attribute [synchronizationConstraintType](#page-150-5) [\[constr\\_4521\]](#page-153-3) Specifying attribute [synchronizationConstraintType](#page-150-5)

**Number Heading**

The constraints listed in the table below were added in this release.

[\[constr\\_4508\]](#page-34-0) [TDEventVfb](#page-84-2) shall reference [PortPrototypeBlueprint](#page-245-1) only in Blueprints

[\[constr\\_4513\]](#page-155-1) [SynchronizationTimingConstraint](#page-150-0) shall reference at least two events [\[constr\\_4514\]](#page-153-2) [SynchronizationTimingConstraint](#page-150-0) shall reference at least two event chains

[\[constr\\_4518\]](#page-121-7) Specifying [stimulus](#page-120-2) event and [response](#page-120-3) event of first and last event chain segment

[\[constr\\_4522\]](#page-151-4) [SynchronizationTimingConstraint](#page-150-0) shall either reference events or event

[\[constr\\_4529\]](#page-170-3) Number of nested elements referenced by the *root* [EOCExecutableEntityRef-](#page-162-0)

[\[constr\\_4530\]](#page-170-4) An [EOCExecutableEntityRefGroup](#page-162-0) representing a cycle shall reference only [EO-](#page-162-5)

[\[constr\\_4531\]](#page-170-5) Number of nested elements referenced by [EOCExecutableEntityRefGroup](#page-162-0) rep-

**Table A.4: Added Constraints in R4.1.1**

210 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The constraints listed in the table below were changed in this release.

[\[constr\\_4525\]](#page-164-2) Precedence of successor relationships successor and [directSuccessor](#page-162-6) [\[constr\\_4526\]](#page-170-0) Specifying [maxCycles](#page-162-7) and [maxSlots](#page-162-8) in a Repetitive Execution Order Constraint [\[constr\\_4527\]](#page-170-1) Referencing [TimingDescriptionEvent](#page-81-0) in a Repetitive Execution Order Constraint [\[constr\\_4528\]](#page-170-2) The *root* [EOCExecutableEntityRefGroup](#page-162-0) shall reference only [EOCExe-](#page-162-0)

[\[constr\\_4515\]](#page-121-3) Specifying stimulus and response in [TimingDescriptionEventChain](#page-120-0)

[\[constr\\_4510\]](#page-93-3) Specifying references to [RunnableEntity](#page-248-0) and [VariableAccess](#page-259-2)

none

none

[\[constr\\_4504\]](#page-149-1) The [AgeConstraint](#page-149-0) is no longer restricted to events of type [TDEventVariable-](#page-85-2)

**Table A.5: Changed Constraints in R4.1.1**

<span id="page-210-1"></span>**A.5 Constraint and Specification Item History of this document**

referenced by the [AgeConstraint](#page-149-0).

**according to AUTOSAR Release 4.1.2**

The constraints listed in the table below were added in this release.

[\[constr\\_4537\]](#page-164-7) References among elements in an [ExecutionOrderConstraint](#page-160-0)

[\[constr\\_4538\]](#page-167-3) Hierarchical Execution Order Constraint: [EOCExecutableEntityRef](#page-162-5) and [EOCEx-](#page-162-5)

[\[constr\\_4539\]](#page-170-6) The successor relationships successor and [directSuccessor](#page-162-6) shall not be used

211 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[ecutableEntityRef](#page-162-5) shall be target or source of a successor relationship

[\[constr\\_4534\]](#page-164-5) Maximum number of [directSuccessor](#page-162-6) relationships

[\[constr\\_4536\]](#page-164-6) Compatible recurrence of any [ExecutableEntity](#page-238-1)

[\[constr\\_4532\]](#page-164-3) Successor relationship is not self-referencing [\[constr\\_4533\]](#page-164-4) Maximum number of successor relationships

[\[constr\\_4540\]](#page-170-7) [maxCycles](#page-162-7) and [maxSlots](#page-162-8) shall not be zero

[constr\_4535] Same Mode of any [ExecutableEntity](#page-238-1)

[DataPrototype](#page-85-2) only. All events indicating the receipt and reading of data can be

**Number Heading**

none

none

none

none

<span id="page-210-0"></span>**A.4.6 Deleted Constraints in R4.1.1**

<span id="page-210-2"></span>**A.5.1 Added Traceables in R4.1.2**

<span id="page-210-3"></span>**A.5.2 Changed Traceables in R4.1.2**

<span id="page-210-4"></span>**A.5.3 Deleted Traceables in R4.1.2**

<span id="page-210-5"></span>**A.5.4 Added Constraints in R4.1.2**

**Number Heading**

[\[constr\\_4541\]](#page-166-2) [EOCExecutableEntityRef](#page-162-5) shall reference [ExecutableEntity](#page-238-1) in Ordinary Exe-

[\[constr\\_4542\]](#page-167-4) [EOCExecutableEntityRef](#page-162-5) shall reference [ExecutableEntity](#page-238-1) in Hierarchical

**Table A.6: Added Constraints in R4.1.2**

<span id="page-211-2"></span>**A.6 Constraint and Specification Item History of this document**

212 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**according to AUTOSAR Release 4.1.3**

cution Order Constraint

<span id="page-211-0"></span>**A.5.5 Changed Constraints in R4.1.2**

<span id="page-211-1"></span>**A.5.6 Deleted Constraints in R4.1.2**

<span id="page-211-3"></span>**A.6.1 Added Traceables in R4.1.3**

<span id="page-211-4"></span>**A.6.2 Changed Traceables in R4.1.3**

<span id="page-211-5"></span>**A.6.3 Deleted Traceables in R4.1.3**

<span id="page-211-6"></span>**A.6.4 Added Constraints in R4.1.3**

<span id="page-211-7"></span>**A.6.5 Changed Constraints in R4.1.3**

none

none

none

none

none

none

none

Execution Order Constraint

[\[constr\\_4543\]](#page-131-0) Maximum value of the parameter [minimumInterArrivalTime](#page-130-5)

<span id="page-212-0"></span>**A.6.6 Deleted Constraints in R4.1.3**

<span id="page-212-2"></span>**A.7.1 Added Traceables in R4.2.1**

[\[TPS\\_TIMEX\\_00048\]](#page-164-1) Purpose of [EOCEventRef](#page-163-3)

straint.

<span id="page-212-3"></span>**A.7.2 Changed Traceables in R4.2.1**

<span id="page-212-4"></span>**A.7.3 Deleted Traceables in R4.2.1**

<span id="page-212-5"></span>**A.7.4 Added Constraints in R4.2.1**

[\[constr\\_4546\]](#page-165-2) Setting the attribute [isEvent](#page-161-3)

straint

straint

**Number Heading**

**Number Heading**

**Number Heading**

<span id="page-212-1"></span>**A.7 Constraint and Specification Item History of this document**

**Table A.7: Added Traceables in 4.2.1**

[\[TPS\\_TIMEX\\_00007\]](#page-158-2) Added the possibility to reference [RTEEvent](#page-246-0)s and [BswEvent](#page-226-1)s in addi-

**Table A.8: Changed Traceables in 4.2.1**

tion to [ExecutableEntity](#page-238-1)s. The optional attributes [executionOrder-](#page-161-5)[ConstraintType](#page-161-5), [isEvent](#page-161-3) and [permitMultipleReferencesToEE](#page-161-4) have been specified to support consistency checking of an execution order con-

**according to AUTOSAR Release 4.2.1**

[\[TPS\\_TIMEX\\_00047\]](#page-163-2) Purpose of [ExecutionOrderConstraintTypeEnum](#page-161-2)

The constraints listed in the table below were added in this release.

[\[constr\\_4545\]](#page-165-1) Referring either [ExecutableEntity](#page-238-1)s or [AbstractEvent](#page-224-2)s

[\[constr\\_4547\]](#page-165-4) Setting the attribute [permitMultipleReferencesToEE](#page-161-4)

[cutableEntityRefGroup](#page-162-0)

[\[constr\\_4544\]](#page-138-2) Specifying [patternLength](#page-137-1), [patternJitter](#page-137-4) and [patternPeriod](#page-137-3)

[\[constr\\_4548\]](#page-166-3) [EOCEventRef](#page-163-3) shall reference [AbstractEvent](#page-224-2) in Ordinary Execution Order Con-

[\[constr\\_4549\]](#page-167-5) [EOCEventRef](#page-163-3) shall reference [AbstractEvent](#page-224-2) in Hierarchical Execution Order Con-

[\[constr\\_4550\]](#page-168-1) A Hierarchical Execution Order Constraint shall have an unambiguous root [EOCExe-](#page-162-0)

**Table A.9: Added Constraints in R4.2.1**

213 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

none

none

<span id="page-213-0"></span>**A.7.5 Changed Constraints in R4.2.1**

<span id="page-213-1"></span>**A.7.6 Deleted Constraints in R4.2.1**

<span id="page-213-3"></span>**A.8.1 Added Traceables in R4.2.2**

<span id="page-213-4"></span>**A.8.2 Changed Traceables in R4.2.2**

<span id="page-213-5"></span>**A.8.3 Deleted Traceables in R4.2.2**

<span id="page-213-6"></span>**A.8.4 Added Constraints in R4.2.2**

**Number Heading**

none

none

none

none

none

The constraints listed in the table below were changed in this release.

[cutableEntityRefGroup](#page-162-0)s

[\[constr\\_4533\]](#page-164-4) Maximum number of successor relationships

[\[constr\\_4534\]](#page-164-5) Maximum number of [directSuccessor](#page-162-6) relationships

[\[constr\\_4536\]](#page-164-6) Compatible recurrence of any [ExecutableEntity](#page-238-1)

**according to AUTOSAR Release 4.2.2**

[\[constr\\_4528\]](#page-170-2) The *root* [EOCExecutableEntityRefGroup](#page-162-0) shall reference only [EOCExe-](#page-162-0)

[\[constr\\_4530\]](#page-170-4) An [EOCExecutableEntityRefGroup](#page-162-0) representing a cycle shall reference only [EO-](#page-162-5)

[constr\_4535] An [ExecutionOrderConstraint](#page-160-0) needs to be consistent regarding effective modes

**Table A.10: Changed Constraints in R4.2.1**

<span id="page-213-2"></span>**A.8 Constraint and Specification Item History of this document**

214 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[CExecutableEntityRef](#page-162-5)s respectively [EOCEventRef](#page-163-3)s

[\[constr\\_4537\]](#page-164-7) References among elements in an [ExecutionOrderConstraint](#page-160-0)

<span id="page-214-0"></span>**A.8.5 Changed Constraints in R4.2.2**

<span id="page-214-1"></span>**A.8.6 Deleted Constraints in R4.2.2**

<span id="page-214-3"></span>**A.9.1 Added Traceables in R4.3.0**

<span id="page-214-4"></span>**A.9.2 Changed Traceables in R4.3.0**

<span id="page-214-5"></span>**A.9.3 Deleted Traceables in R4.3.0**

<span id="page-214-7"></span>**A.9.5 Added Constraints in R4.3.0**

The constraints listed in the table below were added in this release.

[\[constr\\_4551\]](#page-108-0) Use only Numericals in [TDEventOccurrenceExpression](#page-112-0)

[\[constr\\_4552\]](#page-116-3) Restricted usage of [AutosarVariableInstance](#page-113-1) for Content Filter

**Table A.12: Added Constraints in R4.3.0**

215 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-214-6"></span>**A.9.4 Traceables in R4.3.0**

**Number Heading**

[\[TPS\\_TIMEX\\_00049\]](#page-44-0) Purpose of [TimingCondition](#page-46-0)

[\[TPS\\_TIMEX\\_00050\]](#page-44-1) Purpose of [TimingConditionFormula](#page-46-2) [\[TPS\\_TIMEX\\_00051\]](#page-45-0) Purpose of [TimingExtensionResource](#page-46-1) [\[TPS\\_TIMEX\\_00052\]](#page-98-1) Purpose of [TDEventFrameEthernet](#page-98-0)

**Number Heading**

<span id="page-214-2"></span>**A.9 Constraint and Specification Item History of this document**

**Table A.11: Added Traceables in 4.3.0**

**according to AUTOSAR Release 4.3.0**

none

none

none

none

none

<span id="page-215-0"></span>**A.9.6 Changed Constraints in R4.3.0**

<span id="page-215-1"></span>**A.9.7 Deleted Constraints in R4.3.0**

<span id="page-215-3"></span>**A.10.1 Added Traceables in R4.3.1**

<span id="page-215-4"></span>**A.10.2 Changed Traceables in R4.3.1**

<span id="page-215-5"></span>**A.10.3 Deleted Traceables in R4.3.1**

<span id="page-215-6"></span>**A.10.4 Added Constraints in R4.3.1**

<span id="page-215-7"></span>**A.10.5 Changed Constraints in R4.3.1**

**Number Heading**

none

none

none

none

none

none

The constraints listed in the table below were changed in this release.

**according to AUTOSAR Release 4.3.1**

**Table A.13: Added Constraints in R4.3.0**

<span id="page-215-2"></span>**A.10 Constraint and Specification Item History of this document**

216 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[constr\\_4501\]](#page-108-1) Application rule for the occurrence expression

<span id="page-216-0"></span>**A.10.6 Deleted Constraints in R4.3.1**

<span id="page-216-2"></span>**A.11.1 Added Traceables in R4.4.0**

[\[TPS\\_TIMEX\\_00055\]](#page-65-0) Purpose of [letInterval](#page-162-1)

<span id="page-216-3"></span>**A.11.2 Changed Traceables in R4.4.0**

<span id="page-216-4"></span>**A.11.3 Deleted Traceables in R4.4.0**

<span id="page-216-5"></span>**A.11.4 Added Constraints in R4.4.0**

[\[constr\\_4558\]](#page-50-2) Applicability of LET semantics

**Number Heading**

and LET

**Number Heading**

<span id="page-216-1"></span>**A.11 Constraint and Specification Item History of this document**

[\[TPS\\_TIMEX\\_00056\]](#page-82-0) Attribute [category](#page-242-1) used in context of [TimingDescriptionEvent](#page-81-0) and LET [\[TPS\\_TIMEX\\_00057\]](#page-121-0) Attribute [category](#page-242-1) used in context of [TimingDescriptionEventChain](#page-120-0)

**Table A.14: Added Traceables in 4.4.0**

**according to AUTOSAR Release 4.4.0**

[\[TPS\\_TIMEX\\_00054\]](#page-156-2) Purpose of [SynchronizationPointConstraint](#page-156-0)

The constraints listed in the table below were added in this release.

[\[constr\\_4554\]](#page-65-1) Usage of optional directed association/reference [letInterval](#page-162-1)

[\[constr\\_4559\]](#page-82-5) [category](#page-242-1) of [TimingDescriptionEvent](#page-81-0) shall not be extended [\[constr\\_4560\]](#page-121-2) [category](#page-242-1) of [TimingDescriptionEventChain](#page-120-0) shall not be extended

[\[constr\\_4555\]](#page-82-3) Usage of the category value [LET\\_RELEASE](#page-82-1) in [TimingDescriptionEvent](#page-81-0) [\[constr\\_4556\]](#page-82-4) Usage of the category value [LET\\_TERMINATE](#page-82-2) in [TimingDescriptionEvent](#page-81-0) [\[constr\\_4557\]](#page-122-2) Usage of the category value [LET\\_INTERVAL](#page-121-1) in [TimingDescriptionEventChain](#page-120-0)

**Table A.15: Added Constraints in R4.4.0**

217 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[constr\\_4553\]](#page-66-2) Usage of optional attribute [ignoreOrderAllowed](#page-161-1)

[\[TPS\\_TIMEX\\_00053\]](#page-30-2) Purpose of [BswCompositionTiming](#page-30-0)

none

none

none

<span id="page-217-0"></span>**A.11.5 Changed Constraints in R4.4.0**

<span id="page-217-1"></span>**A.11.6 Deleted Constraints in R4.4.0**

<span id="page-217-3"></span>**A.12.1 Added Traceables in Release 19-11**

<span id="page-217-4"></span>**A.12.2 Changed Traceables in Release 19-11**

<span id="page-217-5"></span>**A.12.3 Added Constraints in Release 19-11**

<span id="page-217-6"></span>**A.12.4 Changed Constraints in Release 19-11**

<span id="page-217-7"></span>**A.12.5 Deleted Constraints in Release 19-11**

**Number Heading**

The constraints listed in the table below were deleted in this release.

**according to AUTOSAR Release 19-11**

[constr\_4535] An [ExecutionOrderConstraint](#page-160-0) needs to be consistent regarding effective modes

**Table A.16: Deleted Constraints in R4.4.0**

<span id="page-217-2"></span>**A.12 Constraint and Specification Item History of this document**

218 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

none

none

none

none

none

none

<span id="page-218-0"></span>**A.13 Constraint and Specification Item History of this document**

**Table A.17: Added Traceables in R20-11**

[\[constr\\_4561\]](#page-82-8){DRAFT} Usage of the category value [DISPATCH\\_ENTRY\\_POINT](#page-82-6) in [TimingDe-](#page-81-0)

[\[constr\\_4562\]](#page-82-9){DRAFT} Usage of the category value [DISPATCH\\_EXIT\\_POINT](#page-82-7) in [TimingDe-](#page-81-0)

[\[constr\\_4563\]](#page-77-3){DRAFT} [TDCpSoftwareClusterMapping](#page-76-1) shall reference only dispatcher or LET

[\[constr\\_4564\]](#page-77-4){DRAFT} [TDCpSoftwareClusterResourceMapping](#page-77-1) shall reference only dis-

[\[constr\\_4565\]](#page-77-5){DRAFT} Consistency of [TDCpSoftwareClusterMapping](#page-76-1) and [TDCpSoft-](#page-77-1)

[\[constr\\_4566\]](#page-69-2){DRAFT} [SystemTiming](#page-28-1) describing timing of software clusters and category of [Sys-](#page-257-0)

**Table A.18: Added Constraints in R20-11**

219 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[wareClusterResourceMapping](#page-77-1)

[\[constr\\_4567\]](#page-77-6){DRAFT} Reference [provider](#page-76-2) of [TDCpSoftwareClusterMapping](#page-76-1) [\[constr\\_4568\]](#page-77-7){DRAFT} Reference [requestor](#page-76-3) of [TDCpSoftwareClusterMapping](#page-76-1)

**according to AUTOSAR Release 20-11**

[\[TPS\\_TIMEX\\_00066\]](#page-75-1) Purpose of [TDCpSoftwareClusterMappingSet](#page-75-3) [\[TPS\\_TIMEX\\_00067\]](#page-76-0) Purpose of [TDCpSoftwareClusterMapping](#page-76-1)

[\[TPS\\_TIMEX\\_00068\]](#page-77-0) Purpose of [TDCpSoftwareClusterResourceMapping](#page-77-1)

The constraints listed in the table below were added in this release.

[scriptionEvent](#page-81-0)

[scriptionEvent](#page-81-0)

patcher or LET interval

interval

[tem](#page-257-0)

<span id="page-218-5"></span>**A.13.5 Changed Constraints in Release 20-11**

<span id="page-218-1"></span>**A.13.1 Added Traceables in Release 20-11**

<span id="page-218-2"></span>**A.13.2 Changed Traceables in Release 20-11**

<span id="page-218-3"></span>**A.13.3 Deleted Traceables in Release 20-11**

<span id="page-218-4"></span>**A.13.4 Added Constraints in Release 20-11**

**Number Heading**

**Number Heading**

none

none

none

<span id="page-219-0"></span>**A.13.6 Deleted Constraints in Release 20-11**

<span id="page-219-2"></span>**A.14.1 Added Traceables in R21-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00003\]](#page-129-1)

[\[TPS\\_TIMEX\\_00006\]](#page-150-2)

[\[TPS\\_TIMEX\\_00007\]](#page-158-2)

[\[TPS\\_TIMEX\\_00012\]](#page-136-1)

[\[TPS\\_TIMEX\\_00015\]](#page-157-1)

[\[TPS\\_TIMEX\\_00017\]](#page-85-0)

[\[TPS\\_TIMEX\\_00020\]](#page-91-1)

<span id="page-219-1"></span>**A.14 Constraint and Specification Item History of this document**

[EventTriggeringConstraint](#page-129-2) specifies occurrence behavior

[SynchronizationTimingConstraint](#page-150-0) specifies synchronicity

[ExecutionOrderConstraint](#page-160-0) specifies sequence of executing executable

[ConcretePatternEventTriggering](#page-137-0) specifies concrete pattern of

[OffsetTimingConstraint](#page-158-0) specifies offset between occurrences of

[TDEventVariableDataPrototype](#page-85-2) specifies events observable at

[TDEventSwcInternalBehavior](#page-92-0) specifies observable events of runnable

**according to AUTOSAR Release 21-11**

[\[TPS\\_TIMEX\\_00001\]](#page-80-1) Purpose of [TimingDescriptionEvent](#page-81-0)

respectively model

[\[TPS\\_TIMEX\\_00005\]](#page-148-1) [AgeConstraint](#page-149-0) to specify age constraints

occurrences of events

sender/receiver ports

constraints

entities

[\[TPS\\_TIMEX\\_00009\]](#page-33-1) Optional use of timing extensions

events

entities

[\[TPS\\_TIMEX\\_00021\]](#page-94-1) Purpose of [TDEventCom](#page-95-0)

[\[TPS\\_TIMEX\\_00016\]](#page-83-1) Purpose of [TDEventVfb](#page-84-2)

[\[TPS\\_TIMEX\\_00002\]](#page-119-1) Purpose of [TimingDescriptionEventChain](#page-120-0)

[\[TPS\\_TIMEX\\_00004\]](#page-145-1) [LatencyTimingConstraint](#page-147-0) specifies latency constraints

[\[TPS\\_TIMEX\\_00008\]](#page-171-1) [ExecutionTimeConstraint](#page-172-0) to specify execution time constraints

[\[TPS\\_TIMEX\\_00010\]](#page-130-1) [PeriodicEventTriggering](#page-130-2) specifies periodic occurrences of events [\[TPS\\_TIMEX\\_00011\]](#page-135-1) [SporadicEventTriggering](#page-135-2) specifies sporadic occurrences of events

[\[TPS\\_TIMEX\\_00013\]](#page-139-1) [BurstPatternEventTriggering](#page-140-0) specifies burst of occurrences of events [\[TPS\\_TIMEX\\_00014\]](#page-143-1) [ArbitraryEventTriggering](#page-143-2) specifies arbitrary occurrences of an event

[\[TPS\\_TIMEX\\_00018\]](#page-86-0) [TDEventOperation](#page-87-0) specifies events observable at client/server ports. [\[TPS\\_TIMEX\\_00019\]](#page-88-1) [TDEventModeDeclaration](#page-88-0) specifies events observable at mode ports.

[\[TPS\\_TIMEX\\_00022\]](#page-96-0) [TDEventISignal](#page-96-3) specifies events related to the exchange of I-Signals

[\[TPS\\_TIMEX\\_00024\]](#page-97-0) [TDEventFrame](#page-97-1) specifies events related to the exchange of network frames 5

220 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[TPS\\_TIMEX\\_00023\]](#page-96-1) [TDEventIPdu](#page-96-2) specifies events related to the exchange of I-PDUs

none

4

a FlexRay communication cycle

TTCAN communication cycle

BSW mode communication

[\[TPS\\_TIMEX\\_00038\]](#page-163-0) Purpose of [EOCExecutableEntityRefAbstract](#page-162-4)

[\[TPS\\_TIMEX\\_00041\]](#page-163-1) Purpose of [EOCExecutableEntityRefGroup](#page-162-0)

[\[TPS\\_TIMEX\\_00039\]](#page-89-0) [TDEventTrigger](#page-90-0) specifies events observable at trigger ports

[\[TPS\\_TIMEX\\_00045\]](#page-93-1) Purpose of [TDEventSwcInternalBehaviorReference](#page-93-2)

[\[TPS\\_TIMEX\\_00047\]](#page-163-2) Purpose of [ExecutionOrderConstraintTypeEnum](#page-161-2)

[\[TPS\\_TIMEX\\_00027\]](#page-105-1) Purpose of [TDEventComplex](#page-105-2)

[\[TPS\\_TIMEX\\_00029\]](#page-102-0) Purpose of [TDEventBsw](#page-258-0)

[\[TPS\\_TIMEX\\_00032\]](#page-26-2) Purpose of [VfbTiming](#page-26-0) [\[TPS\\_TIMEX\\_00033\]](#page-26-3) Purpose of [SwcTiming](#page-27-0) [\[TPS\\_TIMEX\\_00034\]](#page-28-0) Purpose of [SystemTiming](#page-28-1) [\[TPS\\_TIMEX\\_00035\]](#page-29-2) Purpose of [BswModuleTiming](#page-29-3)

[\[TPS\\_TIMEX\\_00036\]](#page-31-1) Purpose of [EcuTiming](#page-32-2)

[\[TPS\\_TIMEX\\_00040\]](#page-33-2) Blueprinting [VfbTiming](#page-26-0)

[\[TPS\\_TIMEX\\_00044\]](#page-91-2) Purpose of [TDEventSwc](#page-91-3)

[\[TPS\\_TIMEX\\_00048\]](#page-164-1) Purpose of [EOCEventRef](#page-163-3) [\[TPS\\_TIMEX\\_00049\]](#page-44-0) Purpose of [TimingCondition](#page-46-0)

[\[TPS\\_TIMEX\\_00042\]](#page-84-0) Purpose of [TDEventVfbPort](#page-84-3)

[\[TPS\\_TIMEX\\_00043\]](#page-84-1) Purpose of [TDEventVfbReference](#page-85-1)

[\[TPS\\_TIMEX\\_00046\]](#page-164-0) Purpose of [EOCExecutableEntityRef](#page-162-5)

[\[TPS\\_TIMEX\\_00050\]](#page-44-1) Purpose of [TimingConditionFormula](#page-46-2) [\[TPS\\_TIMEX\\_00051\]](#page-45-0) Purpose of [TimingExtensionResource](#page-46-1)

Ethernet frames [\[TPS\\_TIMEX\\_00053\]](#page-30-2) Purpose of [BswCompositionTiming](#page-30-0)

[\[TPS\\_TIMEX\\_00055\]](#page-65-0) Purpose of the attribute [letInterval](#page-162-1)

LET

module entities

entries are called

[\[TPS\\_TIMEX\\_00037\]](#page-35-3) [TimingConstraint](#page-22-3) is a [Traceable](#page-259-0)

[TDEventFrClusterCycleStart](#page-100-3) specifies the event related to the start of

[TDEventTTCanCycleStart](#page-101-3) specifies the event related to the start of a

[TDEventBswInternalBehavior](#page-101-2) specifies observable events of BSW

[TDEventBswModule](#page-103-1) specifies observable events when basic software

[TDEventBswModeDeclaration](#page-104-1) specifies observable events in case of

[TDEventFrameEthernet](#page-98-0) specifies events related to the exchange of

Attribute [category](#page-242-1) used in context of [TimingDescriptionEvent](#page-81-0) and

[SynchronizationPointConstraint](#page-156-0) explicitly specifies a

synchronization point between executable entities

5

221 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Number Heading**

[\[TPS\\_TIMEX\\_00025\]](#page-100-0)

[\[TPS\\_TIMEX\\_00026\]](#page-100-1)

[\[TPS\\_TIMEX\\_00028\]](#page-101-1)

[\[TPS\\_TIMEX\\_00030\]](#page-103-0)

[\[TPS\\_TIMEX\\_00031\]](#page-104-0)

[\[TPS\\_TIMEX\\_00052\]](#page-98-1)

[\[TPS\\_TIMEX\\_00054\]](#page-156-2)

[\[TPS\\_TIMEX\\_00056\]](#page-82-0)

4

**Table A.19: Added Traceables in R21-11**

Attribute [category](#page-242-1) used in context of [TimingDescriptionEventChain](#page-120-0)

**Number Heading**

and LET

<span id="page-221-0"></span>**A.14.2 Changed Traceables in R21-11**

<span id="page-221-1"></span>**A.14.3 Deleted Traceables in R21-11**

<span id="page-221-2"></span>**A.14.4 Added Constraints in R21-11**

[\[constr\\_4500\]](#page-108-2) Restricted usage of functions

[\[constr\\_4502\]](#page-108-3) Use references only as function operands

[\[constr\\_4504\]](#page-149-1) Restricted usage of [AgeConstraint](#page-149-0)

[\[constr\\_4509\]](#page-34-1) Only [VfbTiming](#page-26-0) shall be a Blueprint

[\[constr\\_4516\]](#page-121-5) Specifying event chain segments

[\[constr\\_4511\]](#page-93-4) Validity of referencing [RunnableEntity](#page-248-0) [\[constr\\_4512\]](#page-93-5) Validity of referencing [VariableAccess](#page-259-2)

[\[constr\\_4517\]](#page-121-6) Referencing no further event chain segments

**Number Heading**

[\[TPS\\_TIMEX\\_00066\]](#page-75-1) Purpose of [TDCpSoftwareClusterMappingSet](#page-75-3) [\[TPS\\_TIMEX\\_00067\]](#page-76-0) Purpose of [TDCpSoftwareClusterMapping](#page-76-1)

[\[TPS\\_TIMEX\\_00068\]](#page-77-0) Purpose of [TDCpSoftwareClusterResourceMapping](#page-77-1)

[\[constr\\_4501\]](#page-108-1) Application rule for the occurrence expression in [TDEventComplex](#page-105-2)

[\[constr\\_4505\]](#page-141-0) Specifying minimum and maximum number of occurrences [\[constr\\_4506\]](#page-141-1) Specifying minimum inter-arrival time and pattern length [\[constr\\_4507\]](#page-141-2) Specifying pattern length, pattern jitter and patter period

[\[constr\\_4503\]](#page-116-2) Restricted usage of [AutosarOperationArgumentInstance](#page-113-0) for Content Filter

[\[constr\\_4508\]](#page-34-0) [TDEventVfb](#page-84-2) shall reference [PortPrototypeBlueprint](#page-245-1) only in Blueprints

[\[constr\\_4513\]](#page-155-1) [SynchronizationTimingConstraint](#page-150-0) shall reference at least two events

[\[constr\\_4515\]](#page-121-3) Specifying stimulus and response in [TimingDescriptionEventChain](#page-120-0)

[\[constr\\_4514\]](#page-153-2) [SynchronizationTimingConstraint](#page-150-0) shall reference at least two event chains

5

222 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[constr\\_4510\]](#page-93-3) Specifying references to [RunnableEntity](#page-248-0) and [VariableAccess](#page-259-2)

[\[TPS\\_TIMEX\\_00057\]](#page-121-0)

none

none

4

[\[constr\\_4525\]](#page-164-2) Precedence of successor relationships successor and [directSuccessor](#page-162-6) [\[constr\\_4526\]](#page-170-0) Specifying [maxCycles](#page-162-7) and [maxSlots](#page-162-8) in a Repetitive Execution Order Constraint

[\[constr\\_4520\]](#page-155-2) Specifying attribute [synchronizationConstraintType](#page-150-5) [\[constr\\_4521\]](#page-153-3) Specifying attribute [synchronizationConstraintType](#page-150-5)

[\[constr\\_4523\]](#page-167-1) Specifying attributes [maxCycles](#page-162-7) and [maxSlots](#page-162-8)

[EOCExecutableEntityRefGroup](#page-162-0)s

[EOCExecutableEntityRefGroup](#page-162-0)

[\[constr\\_4534\]](#page-164-5) Maximum number of [directSuccessor](#page-162-6) relationships [\[constr\\_4536\]](#page-164-6) Compatible recurrence of any [ExecutableEntity](#page-238-1)

Number of nested elements referenced by the *root*

[\[constr\\_4537\]](#page-164-7) References among elements in an [ExecutionOrderConstraint](#page-160-0)

[\[constr\\_4543\]](#page-131-0) Maximum value of the parameter [minimumInterArrivalTime](#page-130-5)

[\[constr\\_4545\]](#page-165-1) Referring either [ExecutableEntity](#page-238-1)s or [AbstractEvent](#page-224-2)s

[\[constr\\_4547\]](#page-165-4) Setting the attribute [permitMultipleReferencesToEE](#page-161-4)

[\[constr\\_4544\]](#page-138-2) Specifying [patternLength](#page-137-1), [patternJitter](#page-137-4) and [patternPeriod](#page-137-3)

[\[constr\\_4524\]](#page-167-2) Referencing [TimingDescriptionEvent](#page-81-0)

representing a cycle

[\[constr\\_4532\]](#page-164-3) Successor relationship is not self-referencing [\[constr\\_4533\]](#page-164-4) Maximum number of successor relationships

of a successor relationship

[\[constr\\_4540\]](#page-170-7) [maxCycles](#page-162-7) and [maxSlots](#page-162-8) shall not be zero

Execution Order Constraint

Execution Order Constraint

[\[constr\\_4546\]](#page-165-2) Setting the attribute [isEvent](#page-161-3)

Constraint

Specifying [stimulus](#page-120-2) event and [response](#page-120-3) event of first and last event chain

[SynchronizationTimingConstraint](#page-150-0) shall either reference events or event

Referencing [TimingDescriptionEvent](#page-81-0) in a Repetitive Execution Order

An [EOCExecutableEntityRefGroup](#page-162-0) representing a cycle shall reference only

Number of nested elements referenced by [EOCExecutableEntityRefGroup](#page-162-0)

Hierarchical Execution Order Constraint: [EOCExecutableEntityRef](#page-162-5),

[\[constr\\_4539\]](#page-170-6) The successor relationships successor and [directSuccessor](#page-162-6) shall not be used

[EOCEventRef](#page-163-3), and [EOCExecutableEntityRefGroup](#page-162-0) shall be target or source

[EOCExecutableEntityRef](#page-162-5) shall reference [ExecutableEntity](#page-238-1) in Ordinary

[EOCEventRef](#page-163-3) shall reference [AbstractEvent](#page-224-2) in Ordinary Execution Order

5

223 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[EOCExecutableEntityRef](#page-162-5) shall reference [ExecutableEntity](#page-238-1) in Hierarchical

The *root* [EOCExecutableEntityRefGroup](#page-162-0) shall reference only

[EOCExecutableEntityRef](#page-162-5)s respectively [EOCEventRef](#page-163-3)s

**Number Heading**

segment [\[constr\\_4519\]](#page-138-1) Specifying [patternLength](#page-137-1)

chains

Constraint

[\[constr\\_4518\]](#page-121-7)

[\[constr\\_4522\]](#page-151-4)

[\[constr\\_4527\]](#page-170-1)

[\[constr\\_4528\]](#page-170-2)

[\[constr\\_4529\]](#page-170-3)

[\[constr\\_4530\]](#page-170-4)

[\[constr\\_4531\]](#page-170-5)

[\[constr\\_4538\]](#page-167-3)

[\[constr\\_4541\]](#page-166-2)

[\[constr\\_4542\]](#page-167-4)

[\[constr\\_4548\]](#page-166-3)

4

[EOCEventRef](#page-163-3) shall reference [AbstractEvent](#page-224-2) in Hierarchical Execution Order

A Hierarchical Execution Order Constraint shall have an unambiguous root

**Number Heading**

Constraint

[\[constr\\_4558\]](#page-50-2) Applicability of LET semantics

intervals

LET intervals

<span id="page-223-0"></span>**A.14.5 Changed Constraints in R21-11**

<span id="page-223-1"></span>**A.14.6 Deleted Constraints in R21-11**

[EOCExecutableEntityRefGroup](#page-162-0) [\[constr\\_4551\]](#page-108-0) Use only Numericals in [TDEventOccurrenceExpression](#page-112-0)

[\[constr\\_4553\]](#page-66-2) Usage of optional attribute [ignoreOrderAllowed](#page-161-1)

[TimingDescriptionEventChain](#page-120-0)

[TimingDescriptionEvent](#page-81-0)

[TimingDescriptionEvent](#page-81-0)

[\[constr\\_4552\]](#page-116-3) Restricted usage of [AutosarVariableInstance](#page-113-1) for Content Filter

[\[constr\\_4555\]](#page-82-3) Usage of the category value [LET\\_RELEASE](#page-82-1) in [TimingDescriptionEvent](#page-81-0) [\[constr\\_4556\]](#page-82-4) Usage of the category value [LET\\_TERMINATE](#page-82-2) in [TimingDescriptionEvent](#page-81-0)

[\[constr\\_4554\]](#page-65-1) Usage of optional directed association/reference [letInterval](#page-162-1)

Usage of the category value [LET\\_INTERVAL](#page-121-1) in

[\[constr\\_4559\]](#page-82-5) [category](#page-242-1) of [TimingDescriptionEvent](#page-81-0) shall not be extended

[\[constr\\_4560\]](#page-121-2) [category](#page-242-1) of [TimingDescriptionEventChain](#page-120-0) shall not be extended

Usage of the category value [DISPATCH\\_ENTRY\\_POINT](#page-82-6) in

Usage of the category value [DISPATCH\\_EXIT\\_POINT](#page-82-7) in

Consistency of [TDCpSoftwareClusterMapping](#page-76-1) and

[\[constr\\_4566\]](#page-69-2) [SystemTiming](#page-28-1) describing timing of software clusters and category of [System](#page-257-0)

**Table A.20: Added Constraints in R21-11**

224 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[TDCpSoftwareClusterResourceMapping](#page-77-1)

[\[constr\\_4567\]](#page-77-6) Reference [provider](#page-76-2) of [TDCpSoftwareClusterMapping](#page-76-1) [\[constr\\_4568\]](#page-77-7) Reference [requestor](#page-76-3) of [TDCpSoftwareClusterMapping](#page-76-1)

[TDCpSoftwareClusterMapping](#page-76-1) shall reference only dispatchers or LET

[TDCpSoftwareClusterResourceMapping](#page-77-1) shall reference only dispatchers or

[\[constr\\_4549\]](#page-167-5)

[\[constr\\_4550\]](#page-168-1)

[\[constr\\_4557\]](#page-122-2)

[\[constr\\_4561\]](#page-82-8)

[\[constr\\_4562\]](#page-82-9)

[\[constr\\_4563\]](#page-77-3)

[\[constr\\_4564\]](#page-77-4)

[\[constr\\_4565\]](#page-77-5)

none

none

<span id="page-224-0"></span>**B Mentioned Class Tables**

<span id="page-224-1"></span>packages of course).

*Class ARElement* (abstract)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

DefinitionSet, TransformationPropsSet, Unit, UnitGroup, ViewMapSet

<span id="page-224-2"></span>**Table B.1: ARElement**

**Table B.2: AbstractEvent**

225 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1 ref If the activationReasonRepresentation is referenced from

ExecutableEntityActivationReason.

the enclosing AbstractEvent this shall be taken as an indication that the latter contributes to the activating vector of this ExecutableEntity that owns the referenced

*Note* This meta-class represents the abstract ability to model an event that can be taken to implement

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

ExecutableEntity ActivationReason

application software or basic software in AUTOSAR.

*Class AbstractEvent* (abstract)

*Subclasses [BswEvent](#page-226-1)*, *[RTEEvent](#page-246-0)*

activation Reason Representation

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, ApplicationPartition, *AutosarData*

> *Type*, *BaseType*, BlueprintMappingSet, BswEntryRelationshipSet, [BswModuleDescription,](#page-230-0) BswModule Entry, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceTo BswModuleEntryBlueprintMapping, Collection, CompuMethod, ConsistencyNeedsBlueprintSet, Constant Specification, ConstantSpecificationMappingSet, [CpSoftwareCluster,](#page-237-0) CpSoftwareClusterBinaryManifest Descriptor, CpSoftwareClusterMappingSet, CpSoftwareClusterResourcePool, CryptoEllipticCurveProps, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, Crypto SignatureScheme, DataConstr, DataExchangePoint, DataTransformationSet, DataTypeMappingSet, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2EProfileCompatibilityProps, EcucDefinitionCollection, EcucDestinationUriDefSet, EcucModuleConfigurationValues, EcucModuleDef, [EcucValueCollection,](#page-238-0) EndToEndProtectionSet, EthIp Props, EthTcpIpIcmpProps, EthTcpIpProps, EvaluatedVariantSet, FMFeature, FMFeatureMap, FM FeatureModel, FMFeatureSelectionSet, FlatMap, GeneralPurposeConnection, HwCategory, HwElement, HwType, IPSecConfigProps, IPv6ExtHeaderFilterSet, *IdsCommonElement*, IdsDesign, *Implementation*, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, LifeCycleInfoSet, LifeCycle StateDefinitionGroup, LogAndTraceMessageCollectionSet, McFunction, McGroup, ModeDeclaration Group, ModeDeclarationMappingSet, OsTaskProxy, PhysicalDimension, PhysicalDimensionMappingSet, *PortInterface*, PortInterfaceMappingSet, [PortPrototypeBlueprint,](#page-245-1) PostBuildVariantCriterion, PostBuild VariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, SdgDef, SignalService TranslationPropsSet, SomeipSdClientEventGroupTimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroupTimingConfig, SomeipSdServerServiceInstanceConfig, SwAddrMethod, Sw AxisType, SwComponentMappingConstraints, *[SwComponentType](#page-252-0)*, SwRecordLayout, SwSystemconst, [SwSystemconstantValueSet,](#page-253-1) SwcBswMapping, [System,](#page-257-0) SystemSignal, SystemSignalGroup, [TDCp](#page-75-3) [SoftwareClusterMappingSet,](#page-75-3) TcpOptionFilterSet, *[TimingExtension](#page-21-1)*, TlsConnectionGroup, TlvDataId

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:**atp.Splitkey=symbolProps.shortName

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-252-0)*

*Class AtomicSwComponentType* (abstract)

*Class AtpInstanceRef* (abstract)

*Base ARObject*

*Attribute Type Mult. Kind Note* – – – – –

distributed across multiple ECUs.

Type, ServiceSwComponentType *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::AbstractStructure

a leaf (which is an instance of the target).

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:**atp.recommendedPackage=SwComponentTypes

*Base [ARElement](#page-224-1)*, *ARObject*, *[AtomicSwComponentType](#page-225-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-225-0"></span>**Table B.3: ApplicationSwComponentType**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base [ARElement](#page-224-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior [SwcInternalBehavior](#page-253-0) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

<span id="page-225-1"></span>**Table B.4: AtomicSwComponentType**

*Note* An M0 instance of a classifier may be represented as a tree rooted at that instance, where under each node come the sub-trees representing the instances which act as features under that node.

5

226 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-252-0) Subclasses* [ApplicationSwComponentType,](#page-225-2) [ComplexDeviceDriverSwComponentType,](#page-235-1) [EcuAbstractionSwComponent](#page-238-2)

[Type,](#page-238-2) NvBlockSwComponentType, [SensorActuatorSwComponentType,](#page-252-2) ServiceProxySwComponent

**Tags:**

ComponentType.

An instance ref specifies a navigation path from any M0 tree-instance of the base (which is a classifier) to

**Stereotypes:** atpSplitable

<span id="page-225-2"></span>*Type*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[Sw](#page-252-0)*

4

*Subclasses* AnyInstanceRef, ApplicationCompositeElementInPortInterfaceInstanceRef, [ComponentInComposition](#page-235-0)

atpBase AtpClassifier 1 ref This is the base from which the navigaion path starts.

atpTarget AtpFeature 1 ref This is the target of the instance ref. In other words it is

**Table B.5: AtpInstanceRef**

*Note* A Boolean value denotes a logical condition that is either 'true' or 'false'. It can be one of "0", "1", "true",

**Table B.6: Boolean**

*Note* Base class of various kinds of events which are used to trigger a BswModuleEntity of this BSW module or

5

227 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

intended as an input to configure the required API of the BSW Scheduler.

<span id="page-226-1"></span>cluster. The event is local to the BSW module or cluster. The short name of the meta-class instance is

\* ref The existence of this reference indicates that the usage of

DistinguishedPartitions.

the event is limited to the context of the referred Bsw

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

AtpPrototype \* ref This is one particular step in the navigation path.

**Stereotypes:** atpAbstract; atpDerived

the terminal of the navigation path.

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

[InstanceRef,](#page-235-0) ComponentInSystemInstanceRef, *DataPrototypeInPortInterfaceInstanceRef*, Data PrototypeInSystemInstanceRef, InnerDataPrototypeGroupInCompositionInstanceRef, InnerPortGroupIn CompositionInstanceRef, InnerRunnableEntityGroupInCompositionInstanceRef, InstanceEventIn CompositionInstanceRef, ModeDeclarationGroupPrototypeInSystemInstanceRef, *ModeGroupInAtomic SwcInstanceRef*, ModeInBswModuleDescriptionInstanceRef, [ModeInSwcInstanceRef,](#page-49-2) Operation ArgumentInComponentInstanceRef, *OperationInAtomicSwcInstanceRef*, OperationInSystemInstance Ref, PModeInSystemInstanceRef, ParameterDataPrototypeInSystemInstanceRef, ParameterInAtomicS WCTypeInstanceRef, PortGroupInSystemInstanceRef, *PortInCompositionTypeInstanceRef*, RModeIn AtomicSwcInstanceRef, RteEventInCompositionInstanceRef, RteEventInEcuInstanceRef, RteEventIn SystemInstanceRef, RunnableEntityInCompositionInstanceRef, SwcServiceDependencyInSystem InstanceRef, *TriggerInAtomicSwcInstanceRef*, TriggerInSystemInstanceRef, VariableAccessInEcu InstanceRef, VariableDataPrototypeInCompositionInstanceRef, VariableDataPrototypeInSystemInstance Ref, VariableInAtomicSWCTypeInstanceRef, *VariableInAtomicSwcInstanceRef*, VariableInComponent

*Class AtpInstanceRef* (abstract)

InstanceRef

atpContext Element (ordered)

context Limitation

*Primitive* **Boolean**

<span id="page-226-0"></span>"false" **Tags:**

*Class BswEvent* (abstract)

*Attribute Type Mult. Kind Note*

xml.xsd.customType=BOOLEAN xml.xsd.pattern=0|1|true|false

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Subclasses* BswOperationInvokedEvent, *BswScheduleEvent Attribute Type Mult. Kind Note*

> BswDistinguished Partition

*Base ARObject*, *[AbstractEvent](#page-224-2)*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

xml.xsd.type=string

4

<span id="page-227-0"></span>**Table B.7: BswEvent**

*Note* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-241-0)*, *[InternalBehavior](#page-242-0)*, *Multilanguage*

**Stereotypes:** atpSplitable

DescriptionInstanceRef

Scheduler. It is possible to have several different BswInternalBehaviors referring to the same BswModule

[VariableDataPrototype](#page-260-1) \* aggr Defines an AUTOSAR typed memory-block that needs to

objects.

**Tags:**

generation.

**Tags:**

**Tags:**

Label

**Tags:**

clientPolicy BswClientPolicy \* aggr Policy for a requiredClientServerEntry. The policy selects

5

228 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:**atp.Splitkey=disabledInMode.contextMode DeclarationGroup, disabledInMode.targetMode **InstanceRef implemented by:**ModeInBswModule

be available for each instance of the Basic Software Module. The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the Basic Software Module's

implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

selects the options of the Schedule Manager API

atp.Splitkey=bswPerInstanceMemoryPolicy, bswPer InstanceMemoryPolicy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

the options of the Schedule Manager API generation.

atp.Splitkey=clientPolicy, clientPolicy.variationPoint.short

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

enclosing BswModuleEntity can be executed. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=distinguishedPartition.shortName, distinguishedPartition.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Indicates an abstract partition context in which the

xml.sequenceOffset=60

\* aggr Policy for a arTypedPerInstanceMemory The policy

disabledInMode ModeDeclaration \* iref The modes, in which this event is disabled.

startsOnEvent [BswModuleEntity](#page-233-0) 1 ref The entity which is started by the event.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Class BswEvent* (abstract)

*Class* **BswInternalBehavior**

arTypedPer Instance Memory

bswPerInstance MemoryPolicy

distinguished Partition

Description.

*Referrable*, *Referrable*

BswPerInstance MemoryPolicy

BswDistinguished Partition

*Attribute Type Mult. Kind Note*

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Policy for an ExclusiveArea in this BswInternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

**Tags:**atp.Splitkey=includedDataTypeSet

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Policy for an internalTriggeringPoint in this BswInternal

**Stereotypes:** atpSplitable; atpVariation

\* aggr Implementation policy for the reception of mode switches. **Stereotypes:** atpSplitable; atpVariation

> Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=25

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

5

229 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

**Tags:**atp.Splitkey=includedModeDeclarationGroupSet

atp.Splitkey=internalTriggeringPoint.shortName, internal

Behavior.. The policy selects the options of the Schedule

atp.Splitkey=internalTriggeringPointPolicy, internal TriggeringPointPolicy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=modeReceiverPolicy, modeReceiver

xml.sequenceOffset=5

xml.sequenceOffset=10

API generation.

atp.Splitkey=entity.shortName, entity.variationPoint.short

atp.Splitkey=event.shortName, event.variationPoint.short

The policy selects the options of the Schedule Manager

4

**Tags:**

Label

**Tags:**

Label

**Tags:**

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a basic software

entity [BswModuleEntity](#page-233-0) \* aggr A code entity for which the behavior is described

event [BswEvent](#page-226-1) \* aggr An event required by this module behavior.

*Class* **BswInternalBehavior**

BswExclusiveArea

IncludedMode DeclarationGroupSet

Point

BswInternalTriggering

BswInternalTriggering

BswModeReceiver

Policy

PointPolicy

Policy

exclusiveArea Policy

includedData TypeSet

includedMode Declaration GroupSet

internal TriggeringPoint

internal TriggeringPoint Policy

modeReceiver Policy

4

parameterPolicy BswParameterPolicy \* aggr Policy for a perInstanceParameter in this BswInternal

BswModeSenderPolicy \* aggr Implementation policy for providing a mode group.

**Tags:**

**Tags:**

Behavior.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

5

230 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Point.shortLabel

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

software emulation of calibration data.

\* aggr Data reception policy for inter-partition and/or inter-core

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Optional definition of one or more prefixes to be used for

**Stereotypes:** atpSplitable; atpVariation

NamePrefix.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Policy for a releasedTrigger. The policy selects the

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

to support implementation variants. **Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=45

xml.sequenceOffset=55

communication.

Point.shortLabel

the BswScheduler.

xml.sequenceOffset=50

\* aggr Describes a read only memory object containing

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=20

Manager API generation.

atp.Splitkey=modeSenderPolicy, modeSender

Behavior. The policy selects the options of the Schedule

atp.Splitkey=parameterPolicy, parameterPolicy.variation

In contrast to constantMemory, this object is not allocated locally by the module's code, but by the BSW Scheduler and it is accessed from the BSW module via the BSW Scheduler API. The main use case is the support of

The aggregation is subject to variability with the purpose

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=receptionPolicy, receptionPolicy.variation

options of the Schedule Manager API generation.

atp.Splitkey=releasedTriggerPolicy, releasedTrigger

atp.Splitkey=schedulerNamePrefix.shortName, scheduler

characteristic value(s) needed by this BswInternal Behavior. The role name perInstanceParameter is chosen in analogy to the similar role in the context of SwcInternal

*Class* **BswInternalBehavior**

ParameterData Prototype

receptionPolicy BswDataReception Policy

BswReleasedTrigger

BswSchedulerName

Policy

Prefix

releasedTrigger Policy

schedulerName

Prefix

modeSender Policy

perInstance Parameter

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

**Tags:**atp.Splitkey=variationPointProxy.shortName

atp.Splitkey=sendPolicy, sendPolicy.variationPoint.short

The aggregation is subject to variability with the purpose to support the conditional existence of ServiceNeeds. The aggregation is splitable in order to support that ServiceNeeds might be provided in later development

4

sendPolicy BswDataSendPolicy \* aggr Policy for a providedData. The policy selects the options

**Tags:**

Label

steps.

**Tags:**

calls.

**Tags:**

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

<span id="page-230-1"></span>**Table B.8: BswInternalBehavior**

*Base ARObject*, *[BswModuleEntity](#page-233-0)*, *[ExecutableEntity](#page-238-1)*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

interruptSource String 1 attr Allows a textual documentation of the intended interrupt

<span id="page-230-0"></span>**Table B.9: BswInterruptEntity**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it describes a BSW module, the short name of this element equals the name of the BSW module.

5

231 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

source.

BswInterruptCategory 1 attr Category of the interrupt

particular item.

*Class* **BswInternalBehavior**

BswService Dependency

BswTriggerDirect Implementation

*Class* **BswInterruptEntity**

*Class* **BswModuleDescription**

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* BSW module entity, which is designed to be triggered by an interrupt.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

**Tags:**atp.recommendedPackage=BswModuleDescriptions

*Attribute Type Mult. Kind Note*

service Dependency

triggerDirect Implementation

variationPoint Proxy

interrupt Category

4

*Base [ARElement](#page-224-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

expectedEntry BswModuleEntry \* ref Indicates an entry which is required by this module.

BswModuleDependency \* aggr Describes the dependency to another BSW module.

**Tags:**

**Tags:**

**Tags:**

BswModuleEntry \* ref Specifies an entry provided by this module which can be

**Tags:**

Splitable>>.

Scheduler.

**Tags:**

5

232 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=65

**Tags:**xml.sequenceOffset=5

internalBehavior [BswInternalBehavior](#page-227-0) \* aggr The various BswInternalBehaviors associated with a Bsw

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

*Attribute Type Mult. Kind Note*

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

233 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

releasedTrigger Trigger \* aggr A Trigger released by this module or cluster. It can be

4

**Tags:**

providedData [VariableDataPrototype](#page-260-1) \* aggr Specifies a data prototype provided by this module in

*Class* **BswModuleDescription**

ModeDeclarationGroup

BswModuleClientServer

Entry

Prototype

providedMode Group

requiredClient ServerEntry

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module or cluster depends on a certain

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* ref A mode group which is accessed via API call by this

required by this module or cluster. **Stereotypes:** atpVariation

or more internal triggers. **Stereotypes:** atpVariation

entity. It shall be a ModeDeclarationGroupPrototype

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

\* ref Activation point used by the module entity to activate one

xml.sequenceOffset=40

atp.Splitkey=requiredTrigger.shortName, required

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=60

xml.sequenceOffset=30

BswScheduler.

BswScheduler.

**Tags:**

**Tags:**

requiredTrigger Trigger \* aggr Specifies that this module or cluster reacts upon an

<span id="page-233-0"></span>**Table B.10: BswModuleDescription**

5

234 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* Specifies the smallest code fragment which can be described for a BSW module or cluster within

atp.Splitkey=requiredData.shortName, required

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

atp.Splitkey=requiredModeGroup.shortName, required

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

4

requiredData [VariableDataPrototype](#page-260-1) \* aggr Specifies a data prototype required by this module in oder

**Tags:**

*Class* **BswModuleDescription**

ModeDeclarationGroup

Prototype

*Class BswModuleEntity* (abstract)

AUTOSAR.

Prototype

activationPoint BswInternalTriggering Point

ModeDeclarationGroup

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Subclasses* BswCalledEntity, [BswInterruptEntity,](#page-230-1) BswSchedulableEntity *Attribute Type Mult. Kind Note*

*Base ARObject*, *[ExecutableEntity](#page-238-1)*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

requiredMode Group

accessedMode Group

The variability of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

with exclusive areas, header file names. Details are defined in the SWS RTE.

\* ref A mode group which is managed by this entity. It shall be

It shall be a BswTrigger released (i.e. owned) by this

a ModeDeclarationGroupPrototype provided by this

ModuleScheduler in the context of this BswModuleEntity, for example entry point prototypes, macros for dealing

The prefix supersedes default rules for the prefix of those

**Tags:**vh.latestBindingTime=blueprintDerivationTime

4

doesn't.

BswModuleEntry 1 ref The entry which is implemented by this module entity.

BswVariableAccess \* aggr The data is received via the BSW Scheduler.

issuedTrigger Trigger \* ref A trigger issued by this entity via BSW Scheduler API call.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

0..1 ref A prefix to be used in generated names for the Bsw

module or cluster.

module or cluster.

names.

<span id="page-234-0"></span>**Table B.11: BswModuleEntity**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*,

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

5

235 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

callPoint BswModuleCallPoint \* aggr A call point used in the code of this entity.

dataSendPoint BswVariableAccess \* aggr The data is sent via the BSW Scheduler.

*Class BswModuleEntity* (abstract)

ModeDeclarationGroup

BswSchedulerName

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

Prototype

Prefix

*Class* **ClientServerOperation**

*Referrable*

dataReceive Point

implemented Entry

managedMode Group

schedulerName

Prefix

argument (ordered)

diagnostic routines to support the case where input and output arguments are allocated in a shared buffer and might unintentionally overwrite input arguments by tentative write operations to output arguments.

This situation can happen during sliced execution or while output parameters are arrays (call by reference). The value true means that the ClientServerOperation is aware of the usage of a shared buffer and takes precautions to avoid unintentional overwrite of input arguments. If the attribute does not exist or is set to false the Client ServerOperation does not have to consider the usage of a

4

diagArgIntegrity [Boolean](#page-226-0) 0..1 attr This attribute shall only be used in the implementation of

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

**Table B.12: ClientServerOperation**

*Note* The ComplexDeviceDriverSwComponentType is a special AtomicSwComponentType that has direct

*Base [ARElement](#page-224-1)*, *ARObject*, *[AtomicSwComponentType](#page-225-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

**Table B.13: ComplexDeviceDriverSwComponentType**

**Table B.14: ComponentInCompositionInstanceRef**

236 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* The ComponentInCompositionInstanceRef points to a concrete SwComponentPrototype within a

ComplexDeviceDriverSwComponentType introduces the possibility to link from the software representation to its hardware description provided by the ECU Resource Template.

shared buffer.

<span id="page-235-1"></span>operation.

access to hardware on an ECU and which is therefore linked to a specific ECU or specific hardware. The

*Type*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[Sw](#page-252-0)*

HwDescriptionEntity \* ref Reference from the ComplexDeviceDriverSwComponent

0..1 ref **Stereotypes:** atpDerived

0..1 ref **Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=10

\* ref The context for the scope of this timing event. **Tags:**xml.sequenceOffset=20

<span id="page-235-0"></span>Type to the description of the used HwElements.

*Class* **ClientServerOperation**

*Class* **ComplexDeviceDriverSwComponentType**

*[ComponentType](#page-252-0)*

*Class* **ComponentInCompositionInstanceRef**

*Base ARObject*, *[AtpInstanceRef](#page-225-1)*

[ComponentType](#page-236-0)

[SwComponent](#page-252-1) [Prototype](#page-252-1)

[SwComponent](#page-252-1) [Prototype](#page-252-1)

base [CompositionSw](#page-236-0)

hardware Element

context Component (ordered)

target Component

*Attribute Type Mult. Kind Note*

CompositionSwComponentType.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:**atp.recommendedPackage=SwComponentTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition::InstanceRefs

*Class* **CompositionSwComponentType**

component [SwComponent](#page-252-1)

constantValue Mapping

dataType Mapping

ConstantSpecification MappingSet

[Prototype](#page-252-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Attribute Type Mult. Kind Note*

structures of software-components can be created. **Tags:**atp.recommendedPackage=SwComponentTypes

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by Sw

*Base [ARElement](#page-224-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-252-0)*

ComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means, hierarchical

<span id="page-236-0"></span>\* aggr The instantiated components that are part of this

are not scheduled by the RTE.

for filling the internal structure.

vh.latestBindingTime=postBuild

Details are refined by subclasses.

**Tags:**

**Tags:**

Spec.

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

5

237 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Point.shortLabel

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

Point.shortLabel

**Stereotypes:** atpSplitable; atpVariation

extract during the ECU integration.

composition. The aggregation of SwComponentPrototype is subject to variability with the purpose to support the conditional existence of a SwComponentPrototype. Please be aware: if the conditional existence of Sw ComponentPrototypes is resolved post-build the deselected SwComponentPrototypes are still contained in the ECUs build but the instances are inactive in that they

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an empty CompositionSwComponentType to e.g. a supplier

atp.Splitkey=component.shortName, component.variation

connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType.

The aggregation of SwConnectors is subject to variability

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with AssemblySw Connectors between ApplicationSwComponentTypes and ServiceSwComponentTypes during the ECU integration.

atp.Splitkey=connector.shortName, connector.variation

applied for initValues of PPortComSpecs and RPortCom

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of CompositionSwComponentTypes. In this case it would be reasonable to be able to also provide the intended 5

with the purpose to support variant data flow.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

\* ref Reference to the ConstantSpecificationMapping to be

**Tags:**atp.Splitkey=constantValueMapping

used ApplicationDataTypes in PortInterfaces.

4 mapping to the ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementors mainly because the RTE generator is not concerned about the CompositionSwComponent

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner PortPrototype matches then the mapping to ImplementationDataTypes is not impacting

RTE Events, in particular for instance specific scheduling.

atp.Splitkey=instantiationRTEEventProps.shortLabel, instantiationRTEEventProps.variationPoint.shortLabel

4

Types.

**Tags:**

integrated and build individually. It defines the sub-set of hierarchical tree(s) of Software Components belonging to this CP Software Cluster. Resources required or provided by this CP Software Cluster are

Assignments

atp.Status=draft

**Tags:**

Cluster.

**Tags:**

**Table B.16: CpSoftwareCluster**

238 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

atp.Status=draft

<span id="page-237-0"></span>**Table B.15: CompositionSwComponentType**

*Note* This meta class provides the ability to define a CP Software Cluster. Each CP Software Cluster can be

*Base [ARElement](#page-224-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Packageable*

compatibility.

**Stereotypes:** atpSplitable

**Tags:**atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

\* aggr This is the collection of SwComponentPrototype

**Stereotypes:** atpSplitable; atpVariation

Assignment.variationPoint.shortLabel

\* ref Software Components in the context of a CompositionSw

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

vh.latestBindingTime=postBuild

atp.Splitkey=swComponentAssignment, swComponent

ComponentType belonging to this CP Software Cluster. This reference can be used to describe the belonging SWCs when the CP Software Cluster is described out of the context of a System, e.g. reusable CP Software

atp.Splitkey=swComposition.compositionSwComponent Type, swComposition.variationPoint.shortLabel

*Class* **CompositionSwComponentType**

InstantiationRTEEvent

*Package* M2::AUTOSARTemplates::SystemTemplate::SoftwareCluster

atp.recommendedPackage=CpSoftwareClusters

given in the according mappings.

*Attribute Type Mult. Kind Note*

Props

*Class* **CpSoftwareCluster**

**Tags:**

swComposition [CompositionSw](#page-236-0)

atp.Status=draft

SwComponent PrototypeAssignment

[ComponentType](#page-236-0)

*Element*, *Referrable*

instantiation RTEEventProps

swComponent Assignment

*Class* **EcuAbstractionSwComponentType**

*[ComponentType](#page-252-0)*

*Class* **EcucValueCollection**

ecucValue EcucModule

hardware Element

activation Reason

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Element*, *Referrable*

ConfigurationValues

*Class ExecutableEntity* (abstract)

*Note* Abstraction of executable code.

*Subclasses [BswModuleEntity](#page-233-0)*, [RunnableEntity](#page-248-0)

ExecutableEntity ActivationReason

*Note* This represents the anchor point of the ECU configuration description. **Tags:**atp.recommendedPackage=EcucValueCollections

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

description provided by the ECU Resource Template. **Tags:**atp.recommendedPackage=SwComponentTypes

*Note* The ECUAbstraction is a special AtomicSwComponentType that resides between a software-component

*Base [ARElement](#page-224-1)*, *ARObject*, *[AtomicSwComponentType](#page-225-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-238-0"></span>**Table B.17: EcuAbstractionSwComponentType**

*Base [ARElement](#page-224-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Packageable*

ecuExtract [System](#page-257-0) 0..1 ref Represents the extract of the System Configuration that is

<span id="page-238-1"></span>**Table B.18: EcucValueCollection**

canEnter ExclusiveArea \* ref This means that the executable entity can enter/leave the

5

239 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-238-2"></span>that wants to access ECU periphery and the Microcontroller Abstraction. The EcuAbstractionSw ComponentType introduces the possibility to link from the software representation to its hardware

*Type*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[Sw](#page-252-0)*

HwDescriptionEntity \* ref Reference from the EcuAbstractionComponentType to the

description of the used HwElements.

\* ref References to the configuration of individual software modules that are present on this ECU. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpVariation

Configuration Description.

**Tags:**vh.latestBindingTime=preCompileTime

relevant for the ECU configured with that ECU

\* aggr If the ExecutableEntity provides at least one activation

executable entity execution.

**Stereotypes:** atpVariation

disabled for this ExecutableEntity.

Reason element the RTE resp. BSW Scheduler shall provide means to read the activation vector of this

If no activationReason element is provided the feature of being able to determine the activating RTEEvent is

referenced exclusive area through explicit API calls.

**Tags:**vh.latestBindingTime=preCompileTime

referenced exclusive area through explicit API calls.

starts of an ExecutableEntity are guaranteed to be

documentation of the enumeration type ReentrancyLevel

Please note that nonReentrant interfaces can have also reentrant or multicoreReentrant implementations, and reentrant interfaces can also have multicoreReentrant

**Tags:**vh.latestBindingTime=preCompileTime

association to the same SwAddrMethod, it can be specified that several code entities (even of different modules or components) shall be located in the same memory without already specifying the memory section

4

reentrancyLevel ReentrancyLevelEnum 0..1 attr The reentrancy level of this ExecutableEntity. See the

runsInside ExclusiveArea \* ref The executable entity runs completely inside the

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this code entity. Via an

<span id="page-239-0"></span>**Table B.19: ExecutableEntity**

*Note* Base class for several means how to describe the ExecutionTime of software. The required context

*Subclasses* AnalyzedExecutionTime, MeasuredExecutionTime, RoughEstimateOfExecutionTime, Simulated

exclusiveArea ExclusiveArea 0..1 ref Reference to the ExclusiveArea this execution time is

executableEntity [ExecutableEntity](#page-238-1) 0..1 ref The executable entity for which this execution time is

hwElement HwElement 0..1 ref The hardware element (e.g. type of ECU) for which the

includedLibrary DependencyOnArtifact \* ref If this dependency is specified, the execution time of the

5

240 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime

information is provided through this class. *Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

ExclusiveArea \* ref This means that the executable entity can enter/leave the

TimeValue 0..1 attr Specifies the time in seconds by which two consecutive

separated.

Enum for details.

implementations.

ExclusiveArea \* ref The executable entity runs completely inside the

itself.

provided for.

described.

HardwareConfiguration 1 aggr Provides information on the HardwareConfiguration used

runnable.

MemorySectionLocation \* aggr Provides information on the MemorySectionLocation

to specify this ExecutionTime.

library code is included in the execution time data for the

which is involved in the ExecutionTime description.

execution time is specified.

referenced exclusive area. **Stereotypes:** atpVariation

referenced exclusive area. **Tags:**atp.Status=obsolete

**Tags:**atp.Status=obsolete

\* ref This represents the set of ExclusiveAreaNestingOrders recognized by this ExecutableEntity.

*Class ExecutableEntity* (abstract)

Order

*Class ExecutionTime* (abstract)

ExecutionTime

ExclusiveAreaNesting

canEnter ExclusiveArea

exclusiveArea NestingOrder

minimumStart Interval

runsInside ExclusiveArea

hardware Configuration

memorySection Location

used to provide the ExecutionTime description.

4

**Table B.20: ExecutionTime**

<span id="page-240-1"></span>**Table B.21: Float**

*Note* This class represents the syntax of the formula language. The class is modeled as an abstract class in

*Subclasses* CompuGenericMath, EcucConditionFormula, EcucParameterDerivationFormula, *FMFormulaByFeatures*

atpReference Referrable \* ref The referable object shall yield a numerical / boolean

order to be specialized into particular use cases. For each use case the referable objects might be

*AndAttributes*, *SwSystemconstDependentFormula*, [TDEventOccurrenceExpressionFormula,](#page-112-1) [Timing](#page-46-2)

value.

Referrable \* ref The referable object shall yield a string value.

triggering (timing information) and identification of a frame on the channel, on which it is sent.

For the same frame, if FrameTriggerings exist on more than one channel of the same cluster the fan-out/

<span id="page-240-0"></span>**Table B.22: FormulaExpression**

*Note* The FrameTriggering describes the instance of a frame sent on a channel and defines the manner of

*Subclasses* CanFrameTriggering, EthernetFrameTriggering, FlexrayFrameTriggering, LinFrameTriggering

frame Frame 1 ref One frame can be triggered several times, e.g. on

framePort FramePort \* ref References to the FramePort on every ECU of the system

5

241 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

different channels. If a frame has no frame triggering, it won't be sent at all. A frame triggering has assigned

References for both the sender and the receiver side shall be included when the system is completely defined.

exactly one frame, which it triggers.

which sends and/or receives the frame.

softwareContext SoftwareContext 1 aggr Provides information on the detailed SoftwareContext

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Note* An instance of Float is an element from the set of real numbers.

*Package* M2::AUTOSARTemplates::GenericStructure::FormulaLanguage

xml.xsd.customType=FLOAT xml.xsd.type=double

*Class* <<atpMixedString>> *FormulaExpression* (abstract)

specified in the specialization.

*Attribute Type Mult. Kind Note*

in is handled by the Bus interface. *Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

[ConditionFormula](#page-46-2)

*Class FrameTriggering* (abstract)

*Class ExecutionTime* (abstract)

<span id="page-240-2"></span>**Tags:**

*Primitive* **Float**

*Base ARObject*

atpString Reference

Triggerings that are implemented by the FrameTriggering. The reference is optional since no PduTriggering can be

defined for NmPdus and XCP Pdus.

**Tags:**vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

4

<span id="page-241-0"></span>**Table B.23: FrameTriggering**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *[AbstractEvent](#page-224-2)*, *AbstractImplementationDataTypeElement*,

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, AppOsTask ProxyToEcuTaskProxyMapping, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartition Mapping, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp Feature*, [AutosarOperationArgumentInstance,](#page-113-0) [AutosarVariableInstance,](#page-113-1) *BinaryManifestAddressable Object*, BinaryManifestItemDefinition, *BinaryManifestResource*, BinaryManifestResourceDefinition, Block State, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContentConditional, ClientIdDefinition, [ClientServerOperation,](#page-234-0) Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEvent Group, CouplingPort, *CouplingPortStructuralElement*, *CpSoftwareClusterResource*, CpSoftwareCluster ResourceToApplicationPartitionMapping, CpSoftwareClusterToEcuInstanceMapping, CpSoftwareCluster ToResourceMapping, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, Dependency OnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibitSource, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltLogChannel, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp RoutingActivation, ECUMapping, *[EOCExecutableEntityRefAbstract](#page-162-4)*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidation Condition, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *[ExecutableEntity](#page-238-1)*, *[ExecutionTime](#page-239-0)*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, F MFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstance Descriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *[Frame](#page-240-0) [Triggering](#page-240-0)*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignal ToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, Mc DataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, Network Endpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *Physical Channel*, PortElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, Possible ErrorReaction, [ResourceConsumption,](#page-246-1) [RootSwCompositionPrototype,](#page-247-0) RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, Rte EventInCompositionSeparation, RteEventInCompositionToOsTaskProxyMapping, RteEventInSystem Separation, RteEventInSystemToOsTaskProxyMapping, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, SecurityEvent ContextProps, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslationElementProps, SignalService TranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *Spec ElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcTo ImplMapping, SystemMapping, [TDCpSoftwareClusterMapping,](#page-76-1) [TDCpSoftwareClusterResourceMapping,](#page-77-1) TcpOptionFilterList, [TimingCondition,](#page-46-0) *[TimingConstraint](#page-22-3)*, *[TimingDescription](#page-22-2)*, [TimingExtensionResource,](#page-46-1) [TimingModeInstance,](#page-48-0) TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, Topic1, TpAddress, Traceable Table, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, [Variable](#page-259-2)

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

[Access,](#page-259-2) VariationPointProxy, ViewMap, VlanConfig, WaitPoint

5

242 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

pduTriggering PduTriggering \* ref This reference provides the relationship to the Pdu

*Class FrameTriggering* (abstract)

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-242-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-242-0"></span>**Table B.24: Identifiable**

5

243 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**

**Stereotypes:** atpSplitable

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

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Attribute Type Mult. Kind Note*

4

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

staticMemory [VariableDataPrototype](#page-260-1) \* aggr Describes a read and writeable static memory object

5

244 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

representing measurerment variables implemented by this software component. The term "static" is used in the meaning of "non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if supportsMultipleInstantiation is FALSE. 5

**Tags:**atp.Splitkey=constantValueMapping

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*,

*Class InternalBehavior* (abstract)

*Referrable*

ParameterData Prototype

constant Memory

constantValue Mapping

dataType Mapping

exclusiveArea NestingOrder

modules/clusters.

*Subclasses* [BswInternalBehavior,](#page-227-0) [SwcInternalBehavior](#page-253-0)

ConstantSpecification MappingSet

ExclusiveAreaNesting

Order

*Attribute Type Mult. Kind Note*

4 The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described variable. The aggregation of staticMemory is subject to variability with the purpose to support variability in the software

Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=staticMemory.shortName, static

component's implementations.

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

<span id="page-244-2"></span>**Table B.25: InternalBehavior**

*Note* This primitive specifies a numerical value. It can be denoted in different formats such as Decimal, Octal,

<span id="page-244-1"></span>**Table B.26: Numerical**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-241-0)*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-244-0"></span>**Table B.27: PPortPrototype**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

5

245 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

**Stereotypes:** isOfType

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

Hexadecimal, Float. See the xsd pattern for details.

expressed in decimal or float notation.

xml.xsd.customType=NUMERICAL-VALUE

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *[PortPrototype](#page-244-0)*, *Referrable*

*Note* Component port providing a certain port interface.

*Attribute Type Mult. Kind Note*

**Tags:**

The value can be expressed in octal, hexadecimal, binary representation. Negative numbers can only be

*Class InternalBehavior* (abstract)

*Primitive* **Numerical**

**Tags:**

*Class* **PPortPrototype**

*Class PortPrototype* (abstract)

existence of ports.

provided Interface xml.xsd.type=string

4

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Port

*Base [ARElement](#page-224-1)*, *ARObject*, *AtpBlueprint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Collectable Element*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

interface PortInterface 1 ref This is the interface for which the blueprint is defined. It

<span id="page-245-0"></span>**Table B.29: PortPrototypeBlueprint**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-241-0)*,

5

246 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:**atp.recommendedPackage=PortPrototypeBlueprints

<span id="page-245-1"></span>**Table B.28: PortPrototype**

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by referring to a particular

PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized Port

PPortComSpec \* aggr Provided communication attributes per interface element

interface element.

RPortComSpec \* aggr Required communication attributes, one for each

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

**Tags:**atp.Status=draft

\* aggr Annotations on this parameter port.

communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 ref Reference to a collection of Log or Trace messages that will be used by the application.

\* aggr Collection of annotations of this ports sender/receiver

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

(data element or operation).

may be a blueprint itself or a standardized PortInterface

0..1 aggr Annotations on this delegated port.

*Class PortPrototype* (abstract)

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

ProtoypeBlueprint

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-244-0)*, *Referrable*

*Note* Component port requiring a certain port interface.

Interfaces.

initValue PortPrototypeBlueprint InitValue

*Class* **RPortPrototype**

*Class* **PortPrototypeBlueprint**

Annotation

IoHwAbstractionServer

LogAndTraceMessage CollectionSet

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

logAndTrace Message CollectionSet

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

providedCom Spec

requiredCom Spec

RPortPrototype may be left unconnected and that this

**Tags:**atp.Splitkey=disabledMode.contextPort, disabled Mode.contextModeDeclarationGroupPrototype, disabled

**InstanceRef implemented by:**RModeInAtomicSwc

aspect has explicitly been considered in the

software-component's design.

**Stereotypes:** isOfType

**Stereotypes:** atpSplitable

Mode.targetModeDeclaration

corresponding RTEEvent is raised.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

conditional existence of runnable entities. **Stereotypes:** atpSplitable; atpVariation

Time.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=accessCountSet, accessCountSet.variation

implementation. The aggregation of executionTime is subject to variability with the purpose to support the

atp.Splitkey=executionTime.shortName, execution

InstanceRef

**Tags:**

**Tags:**

Point.shortLabel

4

PortInterface 0..1 tref The interface that this port requires.

<span id="page-246-0"></span>**Table B.30: RPortPrototype**

*Base ARObject*, *[AbstractEvent](#page-224-2)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-241-0)*, *Multilanguage*

*Subclasses* AsynchronousServerCallReturnsEvent, BackgroundEvent, DataReceiveErrorEvent, DataReceivedEvent,

disabledMode ModeDeclaration \* iref Reference to the Modes that disable the Event.

startOnEvent [RunnableEntity](#page-248-0) 0..1 ref The referenced RunnableEntity starts when the

AccessCountSet \* aggr Set of access count values

executionTime [ExecutionTime](#page-239-0) \* aggr Collection of the execution time descriptions for this

5

247 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Description of consumed resources by one implementation of a software.

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

<span id="page-246-1"></span>**Table B.31: RTEEvent**

DataSendCompletedEvent, DataWriteCompletedEvent, ExternalTriggerOccurredEvent, InitEvent, InternalTriggerOccurredEvent, ModeSwitchedAckEvent, OperationInvokedEvent, OsTaskExecutionEvent, SwcModeManagerErrorEvent, SwcModeSwitchEvent, [TimingEvent,](#page-259-1) TransformerHardErrorEvent

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

[Boolean](#page-226-0) 0..1 attr If set to true, this attribute indicates that the enclosing

*Class* **RPortPrototype**

*Class RTEEvent* (abstract)

*Class* **ResourceConsumption**

accessCount Set

mayBe Unconnected

required Interface

*Attribute Type Mult. Kind Note*

*Note* Abstract base class for all RTE-related events

*Attribute Type Mult. Kind Note*

*Referrable*, *Referrable*

4

implementation.

Implementation.

**Tags:**

**Tags:**

SectionNamePrefix \* aggr A prefix to be used for the memory section symbol in the code.

**Tags:**

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=memorySection.shortName, memory

**Tags:**vh.latestBindingTime=preCompileTime

the conditional existence of runnable entities. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=stackUsage.shortName, stack

\* ref Used CalibrationParameterValueSet for instance specific initialization of calibration parameters.

**Tags:**atp.Splitkey=calibrationParameterValueSet

**Stereotypes:** atpSplitable

Usage.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

entity of this implementation. The aggregation of Stack Usage is subject to variability with the purpose to support

Usage.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Section.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

atp.Splitkey=heapUsage.shortName, heap

heapUsage HeapUsage \* aggr Collection of the heap memory allocated by this

memorySection MemorySection \* aggr An abstract memory section required by this

stackUsage StackUsage \* aggr Collection of the stack memory usage for each runnable

<span id="page-247-0"></span>**Table B.32: ResourceConsumption**

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within a

According to the use case of the System, this may for example be a more or less complete VFB description, the software of a System Extract or the software of a flat ECU Extract with only atomic SWCs. Therefore the RootSwComposition will only occasionally contain all atomic software components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level

software composition will often contain empty compositions which represent subsystems.

5

248 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port Prototypes, PortInterfaces, VariableDataPrototypes, SwcInternalBehavior etc.), and their ports are

*Class* **ResourceConsumption**

*Class* **RootSwCompositionPrototype**

given System.

*Package* M2::AUTOSARTemplates::SystemTemplate

interconnected using SwConnectorPrototypes.

*Attribute Type Mult. Kind Note*

CalibrationParameter

ValueSet

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

sectionName Prefix

calibration ParameterValue

Set

4

<span id="page-248-0"></span>**Table B.33: RootSwCompositionPrototype**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[ExecutableEntity](#page-238-1)*, *[Identifiable](#page-241-0)*, *Multilanguage*

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

Point.shortLabel

form of concurrency.

**Tags:**

[Boolean](#page-226-0) 0..1 attr If the value of this attribute is set to "true" the enclosing

[VariableAccess](#page-259-2) \* aggr RunnableEntity has implicit read access to dataElement

**Tags:**

5

249 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

PortPrototype.

CompositionPrototype. **Stereotypes:** atpSplitable **Tags:**atp.Splitkey=flatMap

**Stereotypes:** isOfType

1 tref We assume that there is exactly one top-level composition

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

atp.Splitkey=asynchronousServerCallResultPoint.short Name, asynchronousServerCallResultPoint.variation

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataReadAccess.shortName, dataRead

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

that includes all Component instances of the system.

flatMap FlatMap 0..1 ref The FlatMap used in the scope of this RootSw

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Class* **RootSwCompositionPrototype**

[CompositionSw](#page-236-0) [ComponentType](#page-236-0)

*Referrable*, *Referrable*

AsynchronousServer CallResultPoint

RunnableEntity Argument

*Attribute Type Mult. Kind Note*

*Class* **RunnableEntity**

software Composition

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

dataRead Access

of a sender-receiver PortPrototype or nv data of a nv data

PortPrototype. The result is passed back to the application by means of an argument in the function

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

atp.Splitkey=dataReceivePointByArgument.shortName, dataReceivePointByArgument.variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointBy Value is subject to variability with the purpose to support the conditional existence of sender receiver ports or the

atp.Splitkey=dataReceivePointByValue.shortName, data ReceivePointByValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

atp.Splitkey=dataSendPoint.shortName, dataSend

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataWriteAccess.shortName, dataWrite

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

variant existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

[VariableAccess](#page-259-2) \* aggr RunnableEntity has explicit read access to dataElement

signature.

**Tags:**

[VariableAccess](#page-259-2) \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

PortPrototype.

**Tags:**

**Tags:**

[VariableAccess](#page-259-2) \* aggr RunnableEntity has implicit write access to dataElement

**Tags:**

5

250 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

PortPrototype.

dataSendPoint [VariableAccess](#page-259-2) \* aggr RunnableEntity has explicit write access to dataElement

implementation.

*Class* **RunnableEntity**

dataReceive PointBy Argument

dataReceive PointByValue

dataWrite Access

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

atp.Splitkey=externalTriggeringPoint.ident.shortName, externalTriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalTriggeringPoint.shortName, internal

of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode access points in

atp.Splitkey=modeAccessPoint.ident.shortName, mode

of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode switch points in the

atp.Splitkey=modeSwitchPoint.shortName, modeSwitch

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

atp.Splitkey=parameterAccess.shortName, parameter

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

variability with the purpose to support the variant existence of internal triggering points in the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

AccessPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

**Tags:**

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

**Tags:**

ModeAccessPoint \* aggr The runnable has a mode access point. The aggregation

**Tags:**

ModeSwitchPoint \* aggr The runnable has a mode switch point. The aggregation

**Tags:**

ParameterAccess \* aggr The presence of a ParameterAccess implies that a

Prototype.

**Tags:**

5

251 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

implementation.

the implementation.

implementation.

*Class* **RunnableEntity**

external TriggeringPoint

internal TriggeringPoint

modeAccess Point

modeSwitch Point

parameter Access

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=readLocalVariable.shortName, readLocal

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of server

atp.Splitkey=serverCallPoint.shortName, serverCall

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

atp.Splitkey=writtenLocalVariable.shortName, written

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

LocalVariable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

Variable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

required during the RTE contract phase.

4

[VariableAccess](#page-259-2) \* aggr The presence of a readLocalVariable implies that a

**Tags:**

**Tags:**

[VariableAccess](#page-259-2) \* aggr The presence of a writtenLocalVariable implies that a

**Tags:**

*DataInterface*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

<span id="page-251-0"></span>**Table B.34: RunnableEntity**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-224-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-260-1) \* aggr The data elements of this SenderReceiverInterface.

5

252 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

symbol CIdentifier 0..1 attr The symbol describing this RunnableEntity's entry point.

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

readLocal Variable

writtenLocal Variable

invalidation Policy

*Class* **SenderReceiverInterface**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

associated with dataElements of the enclosing Sender

Type to the description of the actual hardware.

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=consistencyNeeds.shortName, consistency

4

**Table B.35: SenderReceiverInterface**

*Note* The SensorActuatorSwComponentType introduces the possibility to link from the software representation of a sensor/actuator to its hardware description provided by the ECU Resource Template.

*Base [ARElement](#page-224-1)*, *ARObject*, *[AtomicSwComponentType](#page-225-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

sensorActuator HwDescriptionEntity 0..1 ref Reference from the Sensor Actuator Software Component

<span id="page-252-1"></span>**Table B.36: SensorActuatorSwComponentType**

<span id="page-252-0"></span>**Table B.37: SwComponentPrototype**

*Base [ARElement](#page-224-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses [AtomicSwComponentType](#page-225-0)*, [CompositionSwComponentType,](#page-236-0) ParameterSwComponentType

5

253 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

*Type*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[Sw](#page-252-0)*

**Stereotypes:** isOfType

<span id="page-252-2"></span>ReceiverInterface

*Class* **SenderReceiverInterface**

*Class* **SensorActuatorSwComponentType**

*[ComponentType](#page-252-0)*

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

consistency Needs

*Attribute Type Mult. Kind Note*

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

type [SwComponentType](#page-252-0) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*

**Tags:**atp.recommendedPackage=SwComponentTypes

metaDataItem

Set

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

relevant in the context of referencing SwComponentType.

4

Type can communicate.

**Stereotypes:** atpVariation

xml.sequenceOffset=-10

ComponentType.

\* ref Reference to constraints that are valid for this Sw

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

PortPrototypes.

**Tags:**

Label

**Tags:**

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

<span id="page-253-1"></span>**Table B.38: SwComponentType**

port [PortPrototype](#page-244-0) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

*Class SwComponentType* (abstract)

SwComponentMapping

Constraints

*Class* **SwSystemconstantValueSet**

*Class* **SwcInternalBehavior**

to.

*Element*, *Referrable*

*Referrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Note* This meta-class represents the ability to specify a set of system constant values. **Tags:**atp.recommendedPackage=SwSystemconstantValueSets

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

*Base [ARElement](#page-224-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Packageable*

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

SwSystemconstValue \* aggr This is one particular value of a system constant.

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

<span id="page-253-0"></span>**Table B.39: SwSystemconstantValueSet**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-241-0)*, *[InternalBehavior](#page-242-0)*, *Multilanguage*

5

254 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

SwComponent Documentation

swcMapping Constraint

swComponent Documentation

sw

Value

Systemconstant

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

atp.Splitkey=event.shortName, event.variationPoint.short

When no SwcExclusiveAreaPolicy is specified for an

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

communication among runnables of the same component. The aggregation of explicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 attr This attribute controls the behavior with respect to

atp.Splitkey=explicitInterRunnableVariable.shortName, explicitInterRunnableVariable.variationPoint.shortLabel

stopping and restarting. The corresponding AtomicSw ComponentType may either not support stop and restart, or support only stop, or support both stop and restart.

4

[VariableDataPrototype](#page-260-1) \* aggr Defines an AUTOSAR typed memory-block that needs to

**Tags:**

InternalBehavior.

algorithms.

**Tags:**

Label

**Tags:**

[VariableDataPrototype](#page-260-1) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

5

255 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

event [RTEEvent](#page-246-0) \* aggr This is a RTEEvent specified for the particular Swc

access via permanent blocks.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Class* **SwcInternalBehavior**

arTypedPer Instance Memory

exclusiveArea Policy

explicitInter Runnable Variable

handle TerminationAnd Restart

SwcExclusiveArea

HandleTerminationAnd RestartEnum

Policy

communication among runnables of the same component. The aggregation of implicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=includedDataTypeSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

number of memory objects.

DefProps.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

atp.Splitkey=implicitInterRunnableVariable.shortName, implicitInterRunnableVariable.variationPoint.shortLabel

**Tags:**atp.Splitkey=includedModeDeclarationGroupSet

SwComponentType some data def properties of individual instantiations can be modified. The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of Port Prototypes and component local memories like "per InstanceParameter" or "arTypedPerInstanceMemory".

atp.Splitkey=instantiationDataDefProps, instantiationData

software component. The aggregation of PerInstance Memory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=perInstanceMemory.shortName, perInstance

4

[VariableDataPrototype](#page-260-1) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

**Tags:**

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

objects.

**Tags:**

**Tags:**

5

256 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

*Class* **SwcInternalBehavior**

IncludedMode DeclarationGroupSet

Props

InstantiationDataDef

ParameterData Prototype

implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

instantiation DataDefProps

perInstance Memory

perInstance Parameter

from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of ports.

atp.Splitkey=portAPIOption, portAPIOption.variation

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

atp.Splitkey=runnable.shortName, runnable.variation

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is <<atp

atp.Splitkey=serviceDependency.shortName, service

between SwComponentPrototypes of the same Sw ComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

atp.Splitkey=sharedParameter.shortName, shared

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

Dependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Defines parameter(s) or characteristic value(s) shared

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

Parameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

runnable [RunnableEntity](#page-248-0) \* aggr This is a RunnableEntity specified for the particular Swc

**Tags:**

**Tags:**

Point.shortLabel

InternalBehavior.

Point.shortLabel

particular item.

ServiceNeeds.

Splitable>>.

**Tags:**

**Tags:**

[Boolean](#page-226-0) 0..1 attr Indicate whether the corresponding software-component

handle).

5

257 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **SwcInternalBehavior**

SwcService Dependency

ParameterData Prototype

service Dependency

shared Parameter

supports Multiple Instantiation

4

<span id="page-257-0"></span>**Table B.40: SwcInternalBehavior**

*Note* The top level element of the System Description. The System description defines five major elements: Topology, Software, Communication, Mapping and Mapping Constraints.

RevisionLabelString 0..1 attr Version number of the Ecu Extract.

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

*Base [ARElement](#page-224-1)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX description specifying Communication and

ClientIdDefinitionSet \* ref Set of Client Identifiers that are used for inter-ECU

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in ContainerIPdus.

System.

**Tags:**

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of SW

5

258 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Stereotypes:** atpSplitable

**Tags:**atp.Splitkey=variationPointProxy.shortName

client-server communication in the System.

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

Sets that are relevant in the context of the enclosing

atp.Splitkey=j1939SharedAddressCluster.shortName, j1939SharedAddressCluster.variationPoint.shortLabel

components to ECUs, mapping of data elements to

In order to support OEM / Tier 1 interaction and shared development for one common System this aggregation is atpSplitable and atpVariation. The content of System Mapping can be provided by several parties using different names for the SystemMapping.

This element is not required when the System description

5

Communication and Topology.

Elements can be optional. **Stereotypes:** atpVariation

be referenced from the System Element.

**Tags:**vh.latestBindingTime=postBuild

\* aggr Collection of J1939Clusters that share a common

vh.latestBindingTime=postBuild

signals, and mapping constraints).

is used for a network-only use-case.

\* ref This reference identifies the InterpolationRoutineMapping

address space for the routing of messages. **Stereotypes:** atpSplitable; atpVariation

*Class* **SwcInternalBehavior**

*Package* M2::AUTOSARTemplates::SystemTemplate

**Tags:**atp.recommendedPackage=Systems

*Attribute Type Mult. Kind Note*

InterpolationRoutine MappingSet

J1939SharedAddress

Cluster

Topology.

variationPoint Proxy

clientId DefinitionSet

containerIPdu HeaderByte Order

ecuExtract Version

interpolation Routine MappingSet

j1939Shared AddressCluster

*Class* **System**

4

partial networking request release information vector that

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

defining the System. The System documentation can be

atp.Splitkey=systemDocumentation.shortName, system

is defined in bytes as an index starting with 0.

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

atp.Splitkey=mapping.shortName, mapping.variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

4

**Tags:**

**Tags:**

**Tags:**

Chapter \* aggr Possibility to provide additional documentation while

**Tags:**

atp.Status=draft

PositiveInteger 0..1 attr Length of the partial networking request release

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

swCluster [CpSoftwareCluster](#page-237-0) \* ref CP Software Clusters of this System

systemVersion RevisionLabelString 1 attr Version number of the System Description.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

**Table B.41: System**

*Base ARObject*, *[Identifiable](#page-241-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-22-2)*, *[TimingDescriptionEvent](#page-81-0)*

**Table B.42: TDEventBsw**

259 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[BswModuleDescription](#page-230-0) 1 ref The scope of this timing event.

Point.shortLabel

*Class* **System**

[RootSwComposition](#page-247-0)

[Prototype](#page-247-0)

*Class TDEventBsw* (abstract)

<span id="page-258-0"></span>Events::TDEventBsw

*Note* This is used to describe timing events related to BSW modules.

*Subclasses* [TDEventBswModeDeclaration,](#page-104-1) [TDEventBswModule](#page-103-1) *Attribute Type Mult. Kind Note*

pncVector Length

rootSoftware Composition

system Documentation

bswModule Description

the first activation of the RunnableEntity triggered by the mapped TimingEvent relative to the periodic activation of the time base of this TimingEvent. Unit: second.

upstream requirements / constraints. This supports for

ProjectObjectives <- MainRequirements <- Features <-

example the bottom up tracing

RequirementSpecs <- BSW/AI **Tags:**xml.sequenceOffset=20

0..1 attr This attribute allows for constraining the scope of the

cross the boundary of a single partition.

corresponding communication. For example, it possible to express whether the communication is intended to cross the boundary of an ECU or whether it is intended not to

attribute shall be greater than zero.

<span id="page-259-1"></span>*Class* **TimingEvent**

*Class Traceable* (abstract)

*Class* **VariableAccess**

accessed Variable

Prototype.

scope VariableAccessScope Enum

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents *Note* This event is used to start RunnableEntities that shall be executed periodically.

*Referrable*, *[RTEEvent](#page-246-0)*, *Referrable Attribute Type Mult. Kind Note*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Subclasses* StructuredReq, *[TimingConstraint](#page-22-3)*, TraceableTable, TraceableText

reference target for all Traceables. *Base ARObject*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

*Base ARObject*, *[AbstractEvent](#page-224-2)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-241-0)*, *Multilanguage*

offset TimeValue 0..1 attr The value makes an assumption about the time offset of

**Table B.43: TimingEvent**

<span id="page-259-0"></span>Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

period TimeValue 0..1 attr Period of timing event in seconds. The value of this

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

trace [Traceable](#page-259-0) \* ref This association represents the ability to trace to

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements *Note* The presence of a VariableAccess implies that a RunnableEntity needs access to a VariableData

The kind of access is specified by the role in which the class is used. *Base ARObject*, *AbstractAccessPoint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-241-0)*,

<span id="page-259-2"></span>**Table B.44: Traceable**

AutosarVariableRef 0..1 aggr This denotes the accessed variable.

**Table B.45: VariableAccess**

260 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

tdCpSoftwareClusterResourceToTdMapping.short Name, tdCpSoftwareClusterResourceToTd Mapping.variationPoint.shortLabel

tdCpSoftwareClusterToTdMapping.shortName, tdCp SoftwareClusterToTdMapping.variationPoint.short

Condition.variationPoint.shortLabel

Description.variationPoint.shortLabel

Guarantee.variationPoint.shortLabel

Requirement.variationPoint.shortLabel

Argument.variationPoint.shortLabel

Point.shortLabel

Point.shortLabel

*Class* **VariableDataPrototype**

executes.

in the scope of this document.

shall be treated please refer to [\[5\]](#page-12-7).

[TdMapping](#page-76-4)

[Mapping](#page-76-5)

*Referrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-241-0)*, *Multilanguage*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table B.46: VariableDataPrototype**

<span id="page-260-0"></span>**C Splitable Elements in the Scope of this Document**

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in the following table consists of the identification of the specific model

For more information about the concept of splitable model elements and how these

Label

element itself and the applicable value of the tagged value atp.Splitkey.

[TimingExtension](#page-21-1)[.timingCondition](#page-21-2) timingCondition.shortName, timing

[TimingExtension](#page-21-1)[.timingDescription](#page-21-3) timingDescription.shortName, timing

[TimingExtension](#page-21-1)[.timingGuarantee](#page-21-4) timingGuarantee.shortName, timing

[TimingExtension](#page-21-1)[.timingRequirement](#page-21-5) timingRequirement.shortName, timing

[TimingExtensionResource.](#page-46-1)[timingMode](#page-46-4) timingMode.shortName, timingMode.variation

[TimingExtensionResource.](#page-46-1)[timingVariable](#page-47-0) timingVariable.shortName, timingVariable.variation

**Table C.1: Usage of splitable elements**

261 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[TimingExtension](#page-21-1)[.timingResource](#page-21-0) timingResource.shortName [TimingExtensionResource.](#page-46-1)[timingArgument](#page-46-3) timingArgument.shortName, timing

*Name of splitable element Splitkey*

[TDCpSoftwareClusterMappingSet](#page-75-3)[.tdCpSoftwareClusterResourceTo](#page-76-4)

[TDCpSoftwareClusterMappingSet](#page-75-3)[.tdCpSoftwareClusterToTd](#page-76-5)

might lead to a situation where the memory allocation can be avoided.

<span id="page-260-1"></span>VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

<span id="page-261-0"></span>**D Variation Points in the Scope of this Document**

and the applicable value of the tagged value vh.latestBindingTime.

[TDCpSoftwareClusterMappingSet](#page-75-3)[.tdCpSoftwareClusterResourceToTdMapping](#page-76-4) postBuild [TDCpSoftwareClusterMappingSet](#page-75-3)[.tdCpSoftwareClusterToTdMapping](#page-76-5) postBuild [TimingExtension](#page-21-1)[.timingCondition](#page-21-2) postBuild [TimingExtension](#page-21-1)[.timingDescription](#page-21-3) postBuild [TimingExtension](#page-21-1)[.timingGuarantee](#page-21-4) postBuild [TimingExtension](#page-21-1)[.timingRequirement](#page-21-5) postBuild [TimingExtensionResource.](#page-46-1)[timingArgument](#page-46-3) postBuild [TimingExtensionResource.](#page-46-1)[timingMode](#page-46-4) postBuild [TimingExtensionResource.](#page-46-1)[timingVariable](#page-47-0) postBuild

that contain variation points shall be treated please refer to [\[5\]](#page-12-7).

in the scope of this document.

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the following table consists of the identification of the model element itself

For more information about the concept of variation points and how model elements

**Table D.1: Usage of variation points**

262 of 262 Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Variation Point Latest Binding Time*