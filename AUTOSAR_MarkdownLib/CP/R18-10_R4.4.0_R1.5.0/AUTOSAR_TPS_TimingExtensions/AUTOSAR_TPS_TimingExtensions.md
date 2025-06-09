• Added support for Logical Execution

• Added element [Synchroniza](#page-138-0)[tionPointConstraint](#page-138-0)

[BswCompositionTiming](#page-28-0)

from specification. • Added element

mode dependency

changes

— AUTOSAR CONFIDENTIAL —

• Removed constraint [constr\_4535]

• Editorial changes in chapter 6 and 7.

• Added support for conditional timing • Added support for timing constraints

for Ethernet communications • Added timing function to support

• Minor corrections / clarifications /

• Minor corrections and editorial

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

• Added appendices C and D

editorial changes; For details please refer to the ChangeDocumentation

**Document Title** Specification of Timing

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 411

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

1 of 230

Extensions

**Document Change History**

Time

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

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

• Changed the prefix of timing

and BSW Events

specify time sets

Constraint"

Constraints.

runnable entities.

specification.

— AUTOSAR CONFIDENTIAL —

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2 of 230

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Applied editorial changes in order to

comprehensibility of the contents of

[TDEventTrigger](#page-74-0) and extended [TDEventSwcInternalBehav](#page-77-0)[iorTypeEnum](#page-77-0) to indicate variable

• Extended the capability of [Synchro](#page-132-0)[nizationTimingConstraint](#page-132-0) to reference timing description events

[ExecutionOrderConstraint](#page-143-0) to specify hierarchical and repetitive

timing description events in existing timing models and to support reuse

access of runnable entities

• Revised and extended the

execution order constraints • Added the capability to specify blueprints of [VfbTiming](#page-24-0)s • Added capabilities to reference

of timing models, as well as AUTOSAR methodology

[AgeConstraint](#page-131-0) and

language for

and [SwcTiming](#page-25-0)

• Improved

• Added new timing constraint types

[ExecutionTimeConstraint](#page-154-0) • Added occurrence expression

[TimingDescriptionEvent](#page-66-0)s

[TDEventModeDeclaration](#page-72-0),

• Dropped InstanceRefs and

[OffsetTimingConstraint](#page-140-0) • Parameterize the observable event 'FlexRayClusterCycleStart' by defining the cycle repetition

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[sitionInstanceRef](#page-206-0) • Restricted the semantics of

[BurstPatternEventTriggering](#page-122-0)

replaced with [ComponentInCompo-](#page-206-0)

[ExecutionOrderConstraint](#page-143-0) and

improve readability and

• Added VFB event type

the document

capabilities of

2013-03-15 4.1.1

2011-12-22 4.0.3

2011-04-15 4.0.2

3 of 230

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

2009-12-18 4.0.1

4 of 230

AUTOSAR Release Management

5 of 230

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

6 of 230

writing from the publisher.

[1 Introduction](#page-10-0) 11

[2 Timing Extensions Overview](#page-17-0) 18

[3 Timing Views](#page-21-0) 22

[4 Timing Extensions Fundamentals](#page-30-0) 31

[5 Timing Description Events](#page-65-0) 66

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[5.1 Timing Events Related to the VFB](#page-67-0) . . . . . . . . . . . . . . . . . . . . . 68 [5.2 Timing Events Related to SwcInternalBehavior](#page-75-0) . . . . . . . . . . . . . 76 [5.3 Timing Events Related to Bus Communication](#page-78-0) . . . . . . . . . . . . . . 79 [5.4 Timing Events Related to the BSW](#page-85-0) . . . . . . . . . . . . . . . . . . . . 86 [5.5 Complex Timing Event](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [5.6 Occurrence Expression Language for Timing Events](#page-90-0) . . . . . . . . . . 91 [5.6.1 Specifying an Occurrence Expression](#page-90-1) . . . . . . . . . . . . . 91

[4.1 Formal Specification of Timing Behavior](#page-30-1) . . . . . . . . . . . . . . . . . 31 [4.2 Timing Extensions and Blueprints](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32 [4.3 Traceability of Constraints](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [4.4 Specifying Time Sets](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [4.4.1 Example](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [4.5 Conditional Timing](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [4.6 Logical Execution Time](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [4.6.1 Specifying LET Interval](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [4.6.2 Relation between LET Intervals](#page-51-0) . . . . . . . . . . . . . . . . 52 [4.6.3 Specifying Executable Entities Cluster](#page-60-0) . . . . . . . . . . . . . 61 [4.6.4 Mapping Executable Entities Cluster to LET Interval](#page-61-0) . . . . . 62 [4.6.5 Ignoring Execution Order](#page-64-0) . . . . . . . . . . . . . . . . . . . . 65 [4.6.6 Categories specified for LET](#page-64-1) . . . . . . . . . . . . . . . . . . 65

[3.1 Timing in Different Phases of the AUTOSAR Methodology](#page-21-1) . . . . . . . 22 [3.2 VfbTiming](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.3 SwcTiming](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.4 SystemTiming](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [3.5 BswModuleTiming and BswCompositionTiming](#page-27-0) . . . . . . . . . . . . . 28 [3.5.1 BswModuleTiming](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.5.2 BswCompositionTiming](#page-28-1) . . . . . . . . . . . . . . . . . . . . . 29 [3.6 EcuTiming](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[1.1 Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.2 Abbreviations](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.3 Glossary of terms](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.4 Template implications](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.5 Scope](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.6 Document conventions](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [1.7 Requirements Traceability](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Table of Contents**

7 of 230

[5.6.2 Occurrence Expression Language Syntax](#page-97-0) . . . . . . . . . . . 98 [5.6.3 Interpreting an Occurrence Expression](#page-98-0) . . . . . . . . . . . . 99 [5.6.3.1 Interpreting a Content Filter](#page-98-1) . . . . . . . . . . . . . . 99 [5.6.3.2 Interpreting a Complex Event](#page-99-0) . . . . . . . . . . . . . 100

[6 Timing Description Event Chains](#page-101-0) 102

[7 Timing Constraints](#page-110-0) 111

[8 Application Notes](#page-154-1) 155

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

8 of 230

[8.1 Component integration](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [8.1.1 VFB view](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 160 [8.1.2 ECU view](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [8.2 Engine control](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [8.2.1 Overview](#page-163-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [8.2.2 Timing Requirements](#page-165-0) . . . . . . . . . . . . . . . . . . . . . . 166 [8.2.3 Formal description of timing constraints in VFB View](#page-166-0) . . . . . 167 [8.2.3.1 Requirement 1](#page-166-1) . . . . . . . . . . . . . . . . . . . . . 167 [8.2.3.2 Requirement 2](#page-171-0) . . . . . . . . . . . . . . . . . . . . . 172

[7.1 EventTriggeringConstraint](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . 112 [7.1.1 PeriodicEventTriggering](#page-112-0) . . . . . . . . . . . . . . . . . . . . . 113 [7.1.1.1 Examples](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . 115 [7.1.2 SporadicEventTriggering](#page-117-0) . . . . . . . . . . . . . . . . . . . . 118 [7.1.3 ConcretePatternEventTriggering](#page-118-0) . . . . . . . . . . . . . . . . 119 [7.1.4 BurstPatternEventTriggering](#page-121-0) . . . . . . . . . . . . . . . . . . 122 [7.1.5 ArbitraryEventTriggering](#page-125-0) . . . . . . . . . . . . . . . . . . . . . 126 [7.2 LatencyTimingConstraint](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [7.3 AgeConstraint](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [7.4 SynchronizationTimingConstraint](#page-132-1) . . . . . . . . . . . . . . . . . . . . . 133 [7.4.1 SynchronizationTimingConstraint on Event Chains](#page-134-0) . . . . . . 135 [7.4.2 SynchronizationTimingConstraint on Events](#page-136-0) . . . . . . . . . 137 [7.5 SynchronizationPointConstraint](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . 139 [7.6 OffsetTimingConstraint](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 140 [7.7 ExecutionOrderConstraint](#page-140-1) . . . . . . . . . . . . . . . . . . . . . . . . . 141 [7.7.1 Ordinary Execution Order Constraint](#page-147-0) . . . . . . . . . . . . . . 148 [7.7.2 Hierarchical Execution Order Constraint](#page-148-0) . . . . . . . . . . . . 149 [7.7.3 Repetitive Execution Order Constraint](#page-150-0) . . . . . . . . . . . . . 151 [7.8 ExecutionTimeConstraint](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 154

[6.1 Approach](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [6.1.1 Decomposition](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [6.1.2 Composition](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [6.2 Patterns](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [6.2.1 Sequence](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [6.2.2 Fork](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [6.2.3 Join](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [6.2.4 Alternative](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [6.2.5 Cycle](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110

[8.2.3.3 Requirement 3](#page-174-0) . . . . . . . . . . . . . . . . . . . . . 175 [8.2.4 Formal description of timing constraints in ECU View](#page-177-0) . . . . 178 [8.2.4.1 Requirement 4](#page-178-0) . . . . . . . . . . . . . . . . . . . . . 179 [8.2.5 Formal description of timing constraints in SW-C View](#page-181-0) . . . . 182 [8.2.5.1 Requirement 5](#page-181-1) . . . . . . . . . . . . . . . . . . . . . 182

[8.3 Describing and Constraining Sensor and Actuator Timing](#page-182-0) . . . . . . . 183 [8.3.1 External Event of a Sensor accessed via S/R](#page-183-0) . . . . . . . . . 184 [8.3.2 External Event of an Actuator accessed via S/R](#page-183-1) . . . . . . . 184 [8.3.3 External Event of a Sensor accessed via C/S](#page-184-0) . . . . . . . . . 185 [8.3.4 External Event of an Actuator accessed via C/S](#page-184-1) . . . . . . . 185 [8.3.5 Considering hardware I/O latency of EventChains at VFB-level](#page-184-2) 185 [8.3.5.1 Input latency](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . 186 [8.3.5.2 Output latency](#page-185-1) . . . . . . . . . . . . . . . . . . . . . 186 [8.3.6 Constraining Input or Output Latency](#page-185-2) . . . . . . . . . . . . . 186

[A History of Constraints and Specification Items](#page-185-3) 186

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

9 of 230

[A.1 Constraint History of this Document related to AUTOSAR R4.0.1](#page-185-4) . . . 186 [A.1.1 Changed Constraints in R4.0.1](#page-185-5) . . . . . . . . . . . . . . . . . 186 [A.1.2 Added Constraints in R4.0.1](#page-185-6) . . . . . . . . . . . . . . . . . . 186 [A.1.3 Deleted Constraints in R4.0.1](#page-186-0) . . . . . . . . . . . . . . . . . . 187 [A.2 Constraint History of this Document related to AUTOSAR R4.0.2](#page-186-1) . . . 187 [A.2.1 Changed Constraints in R4.0.2](#page-186-2) . . . . . . . . . . . . . . . . . 187 [A.2.2 Added Constraints in R4.0.2](#page-186-3) . . . . . . . . . . . . . . . . . . 187 [A.2.3 Deleted Constraints in R4.0.2](#page-186-4) . . . . . . . . . . . . . . . . . . 187 [A.3 Constraint History of this Document related to AUTOSAR R4.0.3](#page-186-5) . . . 187 [A.3.1 Changed Constraints in R4.0.3](#page-186-6) . . . . . . . . . . . . . . . . . 187 [A.3.2 Added Constraints in R4.0.3](#page-186-7) . . . . . . . . . . . . . . . . . . 187 [A.3.3 Deleted Constraints in R 4.0.3](#page-187-0) . . . . . . . . . . . . . . . . . 188 [A.4 Constraint History of this Document related to AUTOSAR R4.1.1](#page-187-1) . . . 188 [A.4.1 Changed Constraints in R4.1.1](#page-187-2) . . . . . . . . . . . . . . . . . 188 [A.4.2 Added Constraints in R4.1.1](#page-187-3) . . . . . . . . . . . . . . . . . . 188 [A.4.3 Deleted Constraints in R4.1.1](#page-188-0) . . . . . . . . . . . . . . . . . . 189 [A.5 Constraint History of this Document related to AUTOSAR R4.1.2](#page-188-1) . . . 189 [A.5.1 Changed Constraints in R4.1.2](#page-188-2) . . . . . . . . . . . . . . . . . 189 [A.5.2 Added Constraints in R4.1.2](#page-188-3) . . . . . . . . . . . . . . . . . . 189 [A.5.3 Deleted Constraints in R4.1.2](#page-188-4) . . . . . . . . . . . . . . . . . . 189 [A.6 Constraint History of this Document related to AUTOSAR R4.1.3](#page-189-0) . . . 190 [A.6.1 Changed Constraints in R4.1.3](#page-189-1) . . . . . . . . . . . . . . . . . 190 [A.6.2 Added Constraints in R4.1.3](#page-189-2) . . . . . . . . . . . . . . . . . . 190 [A.6.3 Deleted Constraints in R4.1.3](#page-189-3) . . . . . . . . . . . . . . . . . . 190 [A.7 Constraint History of this Document related to AUTOSAR R4.2.1](#page-189-4) . . . 190 [A.7.1 Changed Constraints in R4.2.1](#page-189-5) . . . . . . . . . . . . . . . . . 190 [A.7.2 Added Constraints in R4.2.1](#page-189-6) . . . . . . . . . . . . . . . . . . 190 [A.7.3 Deleted Constraints in R4.2.1](#page-190-0) . . . . . . . . . . . . . . . . . . 191 [A.8 Constraint History of this Document related to AUTOSAR R4.2.2](#page-190-1) . . . 191 [A.8.1 Changed Constraints in R4.2.2](#page-190-2) . . . . . . . . . . . . . . . . . 191

[A.8.2 Added Constraints in R4.2.2](#page-190-3) . . . . . . . . . . . . . . . . . . 191 [A.8.3 Deleted Constraints in R4.2.2](#page-190-4) . . . . . . . . . . . . . . . . . . 191 [A.9 Constraint History of this Document related to AUTOSAR R4.3.0](#page-190-5) . . . 191 [A.9.1 Changed Constraints in R4.3.0](#page-190-6) . . . . . . . . . . . . . . . . . 191 [A.9.2 Added Constraints in R4.3.0](#page-191-0) . . . . . . . . . . . . . . . . . . 192 [A.9.3 Deleted Constraints in R4.3.0](#page-191-1) . . . . . . . . . . . . . . . . . . 192 [A.10 Constraint History of this Document related to AUTOSAR R4.3.1](#page-191-2) . . . 192 [A.10.1 Changed Constraints in R4.3.1](#page-191-3) . . . . . . . . . . . . . . . . . 192 [A.10.2 Added Constraints in R4.3.1](#page-191-4) . . . . . . . . . . . . . . . . . . 192 [A.10.3 Deleted Constraints in R4.3.1](#page-191-5) . . . . . . . . . . . . . . . . . . 192 [A.11 Constraint History of this Document related to AUTOSAR R4.4.0](#page-191-6) . . . 192 [A.11.1 Changed Constraints in R4.4.0](#page-191-7) . . . . . . . . . . . . . . . . . 192 [A.11.2 Added Constraints in R4.4.0](#page-191-8) . . . . . . . . . . . . . . . . . . 192 [A.11.3 Deleted Constraints in R4.4.0](#page-192-0) . . . . . . . . . . . . . . . . . . 193 [A.12 Added Specification Items in R4.0.3](#page-192-1) . . . . . . . . . . . . . . . . . . . 193 [A.13 Added Specification Items in R4.1.1](#page-193-0) . . . . . . . . . . . . . . . . . . . 194 [A.14 Added Specification Items in R4.1.2](#page-193-1) . . . . . . . . . . . . . . . . . . . 194 [A.15 Added Specification Items in R4.1.3](#page-193-2) . . . . . . . . . . . . . . . . . . . 194 [A.16 Added Specification Items in R4.2.1](#page-193-3) . . . . . . . . . . . . . . . . . . . 194 [A.17 Changed Specification Items in R4.2.1](#page-194-0) . . . . . . . . . . . . . . . . . . 195 [A.18 Added Specification Items in R4.2.2](#page-194-1) . . . . . . . . . . . . . . . . . . . 195 [A.19 Changed Specification Items in R4.2.2](#page-194-2) . . . . . . . . . . . . . . . . . . 195 [A.20 Added Specification Items in R4.3.0](#page-194-3) . . . . . . . . . . . . . . . . . . . 195 [A.21 Changed Specification Items in R4.3.0](#page-194-4) . . . . . . . . . . . . . . . . . . 195 [A.22 Added Specification Items in R4.3.1](#page-194-5) . . . . . . . . . . . . . . . . . . . 195 [A.23 Changed Specification Items in R4.3.1](#page-195-0) . . . . . . . . . . . . . . . . . . 196 [A.24 Added Specification Items in R4.4.0](#page-195-1) . . . . . . . . . . . . . . . . . . . 196 [A.25 Changed Specification Items in R4.4.0](#page-195-2) . . . . . . . . . . . . . . . . . . 196

[B Mentioned Class Tables](#page-195-3) 196

[C Splitable Elements in the Scope of this Document](#page-228-0) 229

[D Variation Points in the Scope of this Document](#page-229-0) 230

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

10 of 230

**References**

<span id="page-10-3"></span>[1] Methodology

<span id="page-10-5"></span>[3] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-10-6"></span>[4] Standardization Template

<span id="page-10-7"></span>[5] Generic Structure Template

<span id="page-10-0"></span>**1 Introduction**

<span id="page-10-2"></span>**1.2 Abbreviations**

11 of 230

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

12 of 230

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

ior – represented by the timing event – can be observed. For example the timing event "RunnableEntityStarted" occurs, when the associated [RunnableEntity](#page-217-0) has entered the state "started"

tation activities of the system, whose timing behavior shall be examined. Timing paths can be expressed by event chains.

aspect within the system (e.g. the execution time bounds for a [RunnableEntity](#page-217-0) or the priority of a task). Thus, a property does not represent a constraint for the system, but a somehow gathered (e.g. measured, estimated or determined) or defined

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

13 of 230

<span id="page-13-0"></span>**1.4 Template implications**

separate timing template.

<span id="page-13-1"></span>**1.5 Scope**

methodology as well.

14 of 230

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

[\[TPS\\_TIMEX\\_00002\]](#page-101-1) [\[TPS\\_TIMEX\\_00003\]](#page-111-1) [\[TPS\\_TIMEX\\_00004\]](#page-127-1) [\[TPS\\_TIMEX\\_00005\]](#page-130-1) [\[TPS\\_TIMEX\\_00006\]](#page-132-2) [\[TPS\\_TIMEX\\_00007\]](#page-140-2) [\[TPS\\_TIMEX\\_00008\]](#page-153-1) [\[TPS\\_TIMEX\\_00010\]](#page-112-1) [\[TPS\\_TIMEX\\_00011\]](#page-117-1) [\[TPS\\_TIMEX\\_00012\]](#page-118-1) [\[TPS\\_TIMEX\\_00013\]](#page-121-1) [\[TPS\\_TIMEX\\_00014\]](#page-125-1) [\[TPS\\_TIMEX\\_00015\]](#page-139-1) [\[TPS\\_TIMEX\\_00016\]](#page-67-1) [\[TPS\\_TIMEX\\_00017\]](#page-69-0) [\[TPS\\_TIMEX\\_00018\]](#page-70-0) [\[TPS\\_TIMEX\\_00019\]](#page-72-1) [\[TPS\\_TIMEX\\_00020\]](#page-75-1) [\[TPS\\_TIMEX\\_00021\]](#page-78-1) [\[TPS\\_TIMEX\\_00022\]](#page-79-0) [\[TPS\\_TIMEX\\_00023\]](#page-80-0) [\[TPS\\_TIMEX\\_00024\]](#page-81-0) [\[TPS\\_TIMEX\\_00025\]](#page-84-0)

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Extensions [\[2\]](#page-10-4) and denotes how each of them are satisfied by the meta-model.

**Requirement Description Satisfied by**

<span id="page-14-2"></span>**[RS\_TIMEX\_00001]** Timing properties [\[TPS\\_TIMEX\\_00001\]](#page-65-1)

system's timing behavior, when a nominal/actual value comparison is performed.

<span id="page-14-0"></span>**1.6 Document conventions**

<span id="page-14-1"></span>**1.7 Requirements Traceability**

[FrameTriggering](#page-210-0).

15 of 230

[\[TPS\\_TIMEX\\_00026\]](#page-84-1) [\[TPS\\_TIMEX\\_00027\]](#page-89-1) [\[TPS\\_TIMEX\\_00028\]](#page-85-1) [\[TPS\\_TIMEX\\_00029\]](#page-86-0) [\[TPS\\_TIMEX\\_00030\]](#page-87-0) [\[TPS\\_TIMEX\\_00031\]](#page-88-0) [\[TPS\\_TIMEX\\_00032\]](#page-24-2) [\[TPS\\_TIMEX\\_00033\]](#page-25-2) [\[TPS\\_TIMEX\\_00034\]](#page-26-0) [\[TPS\\_TIMEX\\_00035\]](#page-27-2) [\[TPS\\_TIMEX\\_00036\]](#page-30-2) [\[TPS\\_TIMEX\\_00038\]](#page-145-0) [\[TPS\\_TIMEX\\_00039\]](#page-73-0) [\[TPS\\_TIMEX\\_00041\]](#page-145-1) [\[TPS\\_TIMEX\\_00042\]](#page-68-0) [\[TPS\\_TIMEX\\_00043\]](#page-68-1) [\[TPS\\_TIMEX\\_00044\]](#page-75-2) [\[TPS\\_TIMEX\\_00045\]](#page-77-1) [\[TPS\\_TIMEX\\_00046\]](#page-145-2) [\[TPS\\_TIMEX\\_00047\]](#page-145-3) [\[TPS\\_TIMEX\\_00048\]](#page-145-4) [\[TPS\\_TIMEX\\_00052\]](#page-82-0) [\[TPS\\_TIMEX\\_00053\]](#page-28-2)

[\[TPS\\_TIMEX\\_00004\]](#page-127-1) [\[TPS\\_TIMEX\\_00006\]](#page-132-2) [\[TPS\\_TIMEX\\_00007\]](#page-140-2) [\[TPS\\_TIMEX\\_00010\]](#page-112-1) [\[TPS\\_TIMEX\\_00011\]](#page-117-1) [\[TPS\\_TIMEX\\_00012\]](#page-118-1) [\[TPS\\_TIMEX\\_00013\]](#page-121-1) [\[TPS\\_TIMEX\\_00014\]](#page-125-1) [\[TPS\\_TIMEX\\_00015\]](#page-139-1) [\[TPS\\_TIMEX\\_00038\]](#page-145-0) [\[TPS\\_TIMEX\\_00041\]](#page-145-1) [\[TPS\\_TIMEX\\_00046\]](#page-145-2) [\[TPS\\_TIMEX\\_00047\]](#page-145-3) [\[TPS\\_TIMEX\\_00048\]](#page-145-4)

[\[TPS\\_TIMEX\\_00009\]](#page-31-1)

[\[TPS\\_TIMEX\\_00003\]](#page-111-1) [\[TPS\\_TIMEX\\_00010\]](#page-112-1) [\[TPS\\_TIMEX\\_00011\]](#page-117-1) [\[TPS\\_TIMEX\\_00012\]](#page-118-1) [\[TPS\\_TIMEX\\_00013\]](#page-121-1) [\[TPS\\_TIMEX\\_00014\]](#page-125-1)

[\[TPS\\_TIMEX\\_00006\]](#page-132-2)

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-15-3"></span>**[RS\_TIMEX\_00002]** Timing constraints [\[TPS\\_TIMEX\\_00003\]](#page-111-1)

<span id="page-15-2"></span><span id="page-15-1"></span>**[RS\_TIMEX\_00004]** Event chains [\[TPS\\_TIMEX\\_00002\]](#page-101-1) **[RS\_TIMEX\_00005]** Structure of event chains [\[TPS\\_TIMEX\\_00002\]](#page-101-1)

— AUTOSAR CONFIDENTIAL —

<span id="page-15-0"></span>**[RS\_TIMEX\_00003]** Optionality of timing

constraints

<span id="page-15-4"></span>**[RS\_TIMEX\_00006]** Triggering behavior of event chains

<span id="page-15-5"></span>**[RS\_TIMEX\_00007]** Synchronization of event chains

16 of 230

[\[TPS\\_TIMEX\\_00003\]](#page-111-1) [\[TPS\\_TIMEX\\_00006\]](#page-132-2) [\[TPS\\_TIMEX\\_00010\]](#page-112-1) [\[TPS\\_TIMEX\\_00011\]](#page-117-1) [\[TPS\\_TIMEX\\_00012\]](#page-118-1) [\[TPS\\_TIMEX\\_00013\]](#page-121-1) [\[TPS\\_TIMEX\\_00014\]](#page-125-1) [\[TPS\\_TIMEX\\_00015\]](#page-139-1)

[\[TPS\\_TIMEX\\_00002\]](#page-101-1) [\[TPS\\_TIMEX\\_00005\]](#page-130-1)

[\[TPS\\_TIMEX\\_00037\]](#page-33-3)

[\[TPS\\_TIMEX\\_00050\]](#page-42-1) [\[TPS\\_TIMEX\\_00051\]](#page-42-2)

[\[TPS\\_TIMEX\\_00008\]](#page-153-1)

[\[TPS\\_TIMEX\\_00007\]](#page-140-2) [\[TPS\\_TIMEX\\_00038\]](#page-145-0) [\[TPS\\_TIMEX\\_00041\]](#page-145-1) [\[TPS\\_TIMEX\\_00046\]](#page-145-2) [\[TPS\\_TIMEX\\_00047\]](#page-145-3) [\[TPS\\_TIMEX\\_00048\]](#page-145-4)

[\[TPS\\_TIMEX\\_00004\]](#page-127-1) [\[TPS\\_TIMEX\\_00010\]](#page-112-1)

[\[TPS\\_TIMEX\\_00040\]](#page-31-2)

[\[TPS\\_TIMEX\\_00006\]](#page-132-2)

[\[TPS\\_TIMEX\\_00039\]](#page-73-0)

[\[TPS\\_TIMEX\\_00020\]](#page-75-1) [\[TPS\\_TIMEX\\_00042\]](#page-68-0) [\[TPS\\_TIMEX\\_00043\]](#page-68-1) [\[TPS\\_TIMEX\\_00044\]](#page-75-2) [\[TPS\\_TIMEX\\_00045\]](#page-77-1)

[\[TPS\\_TIMEX\\_00020\]](#page-75-1) [\[TPS\\_TIMEX\\_00044\]](#page-75-2)

[\[TPS\\_TIMEX\\_00055\]](#page-63-0) [\[TPS\\_TIMEX\\_00056\]](#page-66-1) [\[TPS\\_TIMEX\\_00057\]](#page-103-0)

[\[TPS\\_TIMEX\\_00054\]](#page-138-2)

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Table 1.1: RequirementsTracing**

— AUTOSAR CONFIDENTIAL —

<span id="page-16-8"></span>**[RS\_TIMEX\_00008]** Multiple asynchronous time bases

<span id="page-16-7"></span>**[RS\_TIMEX\_00009]** Loop-back signal flow in

<span id="page-16-1"></span>**[RS\_TIMEX\_00010]** Validity of timing properties

<span id="page-16-14"></span>**[RS\_TIMEX\_00013]** Specification of timing

<span id="page-16-13"></span>**[RS\_TIMEX\_00014]** Sequence of execution of

<span id="page-16-9"></span>**[RS\_TIMEX\_00015]** Timing-requirements of

<span id="page-16-0"></span>**[RS\_TIMEX\_00016]** Some elements of the Timing

<span id="page-16-11"></span>**[RS\_TIMEX\_00017]** Synchronization constraint on events

<span id="page-16-5"></span>**[RS\_TIMEX\_00018]** Predefined events for port

<span id="page-16-4"></span>**[RS\_TIMEX\_00019]** AUTOSAR Methodology support

<span id="page-16-6"></span>**[RS\_TIMEX\_00020]** Support for events indicating

<span id="page-16-3"></span>**[RS\_TIMEX\_00022]** Support for Logical Execution Time

<span id="page-16-12"></span>**[RS\_TIMEX\_00023]** Support for Specifying

17 of 230

sender-receiver communication

and constraints

resources for software-component

runnable entities

SW-Components

Extensions shall be blueprintable

interfaces at VFB level

variable accesses

Synchronization

description

<span id="page-16-2"></span>**[RS\_TIMEX\_00011]** Mode dependency [\[TPS\\_TIMEX\\_00049\]](#page-42-0)

<span id="page-16-10"></span>**[RS\_TIMEX\_00012]** Sensor/actuator delay [\[TPS\\_TIMEX\\_00004\]](#page-127-1)

<span id="page-17-0"></span>**2 Timing Extensions Overview**

Module View; as well as *ECU Timing* and ECU View.

(ECU Timing and Basic SW Module Timing).

role of *event chain segments*.

and arbitrary pattern).

18 of 230

system.

The AUTOSAR Timing Extensions provide some basic means to describe and specify timing information: Timing descriptions, expressed by *events* and *event chains*, and *timing constraints* that are imposed on these events and event chains. Both means, timing descriptions and timing constraints, are organized in *timing views* for specific purposes. By and large, the purpose of the Timing Extensions are two folded: The first purpose is to provide timing requirements that guide the construction of systems which eventually shall satisfy those timing requirements. And the second purpose is to provide sufficient timing information to analyze and validate the temporal behavior of a

**Events.** Events refer to locations in systems at which the *occurrences* of events are observed. The AUTOSAR Specification of Timing Extensions defines a set of predefined event types for such *observable locations*. Those event types are used in different *timing views* and each of these timing views correspond to one of the AUTOSAR views: *VFB Timing* and Virtual Function Bus VFB View; *SW-C Timing* and Software Component View; *System Timing* and System View; *BSW Module Timing* and Basic Software

In particular, one uses these events to specify the reading and writing of data from and to specific ports of software components, calling of services and receiving their responses (VFB, SW-C, System and ECU Timing); sending and receiving data via networks and through communication stacks (System and ECU Timing); activating, starting and terminating executable entities (SW-C Timing and Basic SW Module Timing); and last but not least calling basic software services and receiving their responses

**Event Chains.** Event chains specify a causal relationship between events and their temporal occurrences. The notion of event chain enables one to specify the relationship between two events, for example when an event A occurs then the event B occurs, or in other words, the event B occurs if and only if the event A occurred before. In the context of an event chain the event A plays the role of the *stimulus* and the event B plays the role of the *response*. Event chains can be composed of existing event chains and decomposed into further event chains — in both cases the event chains play the

**Timing Constraints imposed on Events.** The notion of Event is used to describe that in a system specific events occur and also at which locations in this system the occurrences are observed. In addition, an Event Triggering Constraint imposes a constraint on the occurrences of an event, which means that the event triggering constraint specifies the way an event occurs in the temporal space. The AUTOSAR Specification of Timing Extensions provides means to specify periodic and sporadic event occurrences, as well as event occurrences that follow a specific pattern (burst, concrete,

**Timing Constraints imposed on Event Chains.** Like event triggering constraints impose timing constraints on events and their occurrences; the latency and synchro-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

nization timing constraints impose constraints on event chains. In the former case, a constraint is used to specify a reaction and age, for example if a stimulus event occurs then the corresponding response event shall occur not later than a given amount of time. And in the latter case, the constraint is used to specify that stimuli or response events must occur within a given time interval (tolerance) to be said to occur simulta-

**Additional Timing Constraints.** In addition to the timing constraints that are imposed on events and event chains, the AUTOSAR Timing Extensions provide timing constraints which are imposed on *Executable Entities*, namely the *Execution Order Con-*

The concepts sketched so far are represented by the metamodel shown in Figure [2.1.](#page-19-0)

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

And every part is described in the subsequent chapters and sections.

neous and synchronous respectively.

*straint* and *Execution Time Constraint*.

19 of 230

MultilanguageReferrable Identifiable + category: CategoryString [0..1] + uuid: String [0..1]

PackageableElement ARElement

> ---

-

AtpBlueprint AtpBlueprintable AtpType

**Constraints, and Timing Views.**

20 of 230

*Class TimingExtension* (abstract)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

behavior, are restricted.

*Note* The abstract parent class of the different template specific timing extensions.

AtpBlueprint AtpBlueprintable VfbTiming

SwComponentType

+component 1

TimingExtension TimingDescription

 -

SwcTiming SystemTiming

«atpVariation,atpSplitable» 0..\*

«atpVariation,atpSplitable» 0..\*

«atpVariation,atpSplitable» 0..\*

InternalBehavior SwcInternalBehavior

AtpStructureElement System

<span id="page-19-0"></span>**Figure 2.1: Overview of the Timing Extensions including Timing Descriptions, Timing**

5

— AUTOSAR CONFIDENTIAL —

<span id="page-19-1"></span>Depending on the specific timing extension (VfbTiming, SwcTiming, SystemTiming, BswModuleTiming, EcuTiming) the timing descriptions and timing constraints, that can be used to specify the timing

+behavior 0..1 +system 1 +ecuConfiguration 1

+timingGuarantee

+timingRequirement

+timingDescription

TimingConstraint

EcuTiming

EcucValueCollection

BswModuleTiming

InternalBehavior BswInternalBehavior

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+behavior 1

+behavior 1

AUTOSAR CP Release 4.4.0

MultilanguageReferrable Traceable

BswCompositionTiming

+implementation 1..\*

Implementation BswImplementation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

with the stereotype "atpVariation". **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

with the stereotype "atpVariation". **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

with the stereotype "atpVariation". **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

0..1 aggr The timing resource contains all instance references

<span id="page-20-2"></span>[TimingDescription](#page-20-0) \* aggr The timing descriptions that belong to a specific timing specification.

<span id="page-20-3"></span>[TimingConstraint](#page-21-2) \* aggr The timing constraints that belong to a specific timing

<span id="page-20-4"></span>[TimingConstraint](#page-21-2) \* aggr The timing constraints that belong to a specific timing

view.

<span id="page-20-0"></span>**Table 2.1: TimingExtension**

*Note* The abstract parent class of the model elements that are used to define the scope of a timing constraint.

**Table 2.2: TimingDescription**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

In order to support different timing description variants within a timing specification, the aggregation is marked

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

referred from within a timing condition formula of a timing

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

specification in the role of a timing guarantee. In order to support different timing constraint variants within a timing specification, the aggregation is marked

specification in the role of a timing requirement. In order to support different timing constraint variants within a timing specification, the aggregation is marked

4

*Base [ARElement](#page-195-4)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Packageable*

*Subclasses* [BswCompositionTiming,](#page-28-0) [BswModuleTiming,](#page-28-3) [EcuTiming,](#page-30-3) [SwcTiming,](#page-25-0) [SystemTiming,](#page-27-3) [VfbTiming](#page-24-0)

timingCondition [TimingCondition](#page-44-0) \* aggr The timing condition specifies a specific condition.

*Class TimingExtension* (abstract)

timing Description

timing Guarantee

timing Requirement

21 of 230

timingResource [TimingExtension](#page-44-1)

<span id="page-20-5"></span>[Resource](#page-44-1)

*Class TimingDescription* (abstract)

**Tags:** xml.sequenceOffset=10

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable Subclasses [TimingDescriptionEvent](#page-66-0)*, [TimingDescriptionEventChain](#page-102-0) *Attribute Type Mul. Kind Note* – – – – –

<span id="page-20-1"></span>*Element*, *Referrable*

*Attribute Type Mul. Kind Note*

other words it specifies the condition the timing constraint

*Class TimingConstraint* (abstract)

[Constraint](#page-132-0)

[ponentType](#page-221-0)s at VFB level.

[havior](#page-222-0) of [AtomicSwComponentType](#page-196-0)s.

<span id="page-21-0"></span>**3 Timing Views**

timing views.

22 of 230

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[Traceable](#page-227-0)*

**Tags:** xml.sequenceOffset=20

*Attribute Type Mul. Kind Note*

*Note* The abstract parent class of different timing constraints supported by the Timing extension.

*Subclasses* [AgeConstraint,](#page-131-0) *[EventTriggeringConstraint](#page-112-2)*, [ExecutionOrderConstraint,](#page-143-0) [ExecutionTimeConstraint,](#page-154-0) [Latency](#page-129-0)

timingCondition [TimingCondition](#page-44-0) 0..1 ref A timing condition the timing constraint depends on. In

**Table 2.3: TimingConstraint**

The AUTOSAR Timing Extensions define five distinct timing views. Each of these views is associated with one of the AUTOSAR views, namely Virtual Function Bus-, Software Component-, System-, Basic Software Module- and ECU view. Figure [2.1](#page-19-0) provides an overview of the AUTOSAR Timing Extensions and its basic elements including the

This chapter outlines the timing views that are used in the different phases of the

The AUTOSAR methodology (see [\[1\]](#page-10-3) for a general introduction) provides several welldefined process steps, and furthermore artifacts that are provided or needed by these steps. Figure [3.1](#page-22-1) provides a simplified view of the AUTOSAR methodology, focusing on the process phases which are of interest for the use of the timing extensions. These

**VfbTiming** This view deals with timing information related to the interaction of [SwCom-](#page-221-0)

**SwcTiming** This view deals with timing information related to the [SwcInternalBe-](#page-222-0)

**SystemTiming** This view deals with timing information related to a [System](#page-225-0), utilizing information about topology, software deployment, and signal mapping.

**BswModuleTiming and BswCompositionTiming** The first perspective deals with

— AUTOSAR CONFIDENTIAL —

timing information related to the [BswInternalBehavior](#page-198-0) of a single [BswMod](#page-201-0)[uleDescription](#page-201-0). Whereas the latter perspective deals with timing informa-

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-21-1"></span>**3.1 Timing in Different Phases of the AUTOSAR Methodology**

AUTOSAR methodology in order to create appropriate timing models.

represented steps and artifacts are grouped by boundaries in five views:

<span id="page-21-2"></span>A concrete timing constraint is used to bound the timing behavior of the model elements in its scope.

[TimingConstraint,](#page-129-0) [OffsetTimingConstraint,](#page-140-0) [SynchronizationPointConstraint,](#page-138-0) [SynchronizationTiming](#page-132-0)

holds.

tion related to [BswInternalBehavior](#page-198-0) of more than one implementation of a

[lection](#page-208-0) covering the entire software on an ECU with application software and

**EcuTiming** This view deals with timing information related to the [EcucValueCol-](#page-208-0)

For each of these views a special focus of timing specification can be applied, depending on the availability of necessary information, the role a certain artifact is playing and

The following sections give a detailed overview of every timing view and their relevance for timing specification. For each view it is explained what kind of timing description and timing constraints can be applied and to which AUTOSAR specification documents

<span id="page-22-1"></span>**Figure 3.1: Overview of the AUTOSAR methodology and timing specification**

AUTOSAR defines the *Virtual Functional Bus* [\[3\]](#page-10-5) as a composition of [SwComponent-](#page-221-1)[Prototype](#page-221-1)s at a logical level, regardless of their physical distribution. On this logical level a special view can be applied for timing specification. This section describes what kind of timing specification can be applied at VFB level for a system or sub-system. Typ-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[BswModuleDescription](#page-201-0).

configured basic software.

these can be attached to.

<span id="page-22-0"></span>**3.2 VfbTiming**

23 of 230

the development phase, which is associated with the view.

ically, end-to-end timing constraints, including (physical) sensors and actuators, shall

Neglecting the physical distribution means that the [VfbTiming](#page-24-0) view does not deal with the question, in which system context the prototype of a [CompositionSwCom](#page-206-1)[ponentType](#page-206-1) shall be implemented. An additional restriction of the [VfbTiming](#page-24-0) view raises due to the black box treatment of software components. The [SwcInternal-](#page-222-0)[Behavior](#page-222-0) of [AtomicSwComponentType](#page-196-0)s is not considered. For these mentioned restrictions (irrelevance of the physical distribution, black box view), [TimingDescrip](#page-20-0)[tion](#page-20-0)s at VFB level should only refer to [SwComponentType](#page-221-0)s, [PortPrototype](#page-214-0)s and

**Figure 3.2: Example: Data flow in the scope of the VfbTiming view**

The [VfbTiming](#page-24-0) view is applicable for different system granularities. The smallest granularity is the investigation of a single [SwComponentType](#page-221-0) without any contextual embedding. Here, a timing description can only refer to relations between a compo-

<span id="page-23-0"></span>**Figure 3.3: Example: Latency requirement**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

24 of 230

nent's [RPortPrototype](#page-215-0)s and the same component's [PPortPrototype](#page-214-1)s.

be captured in this view, allowing an early formalization of those constraints.

their connections, but not the [InternalBehavior](#page-213-0).

timing descriptions and constraints must be defined within

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

As an example, consider the timing constraint illustrated in Figure [3.3:](#page-23-0) "From the point in time, where the value *in* is received by the Software Component named *SW-C*, until the point in time, where the newly calculated value *out* is sent, there shall be a maximum latency of 2 ms". This would be attached to the timing description that refers

In case of a [CompositionSwComponentType](#page-206-1) that itself contains other SwComponent Prototypes, the timing interrelation between different components, e.g. from one component's [PPortPrototype](#page-214-1) to another component's [RPortPrototype](#page-215-0),

**[TPS\_TIMEX\_00032] Purpose of [VfbTiming](#page-24-0)** d The element [VfbTiming](#page-24-0) aggregates all timing information, timing descriptions and timing constraints, that is related to the

*Base [ARElement](#page-195-4)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-211-0)*, *Multilanguage*

component [SwComponentType](#page-221-0) 1 ref This defines the scope of a VfbTiming. All corresponding

**Table 3.1: VfbTiming**

In contrast to the [VfbTiming](#page-24-0) view, a specification engineer might especially be interested in the [SwcInternalBehavior](#page-222-0) of [AtomicSwComponentType](#page-196-0)s that are represented as black boxes at VFB level. The [SwcInternalBehavior](#page-222-0) specifies a component's behavioral decomposition into runnable entities, which are executed at runtime. Thus, in [SwcTiming](#page-25-0) view, a timing description is attached to the [SwcInternalBe](#page-222-0)[havior](#page-222-0) of a [SwComponentType](#page-221-0) (see Figure [3.1\)](#page-22-1). It can refer to the activation, start,

— AUTOSAR CONFIDENTIAL —

and termination (see section [5.2\)](#page-75-0) of the execution of a [RunnableEntity](#page-217-0).

<span id="page-24-0"></span>TimingDescriptions aggregated by VfbTiming are restricted to event chains referring to events which are

this scope.

to an [AtomicSwComponentType](#page-196-0) *SW-C* (see Figure [3.1\)](#page-22-1).

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

derived from the class TDEventVfb.

*Attribute Type Mul. Kind Note*

*Note* A model element used to define timing descriptions and constraints at VFB level.

*Referrable*, *PackageableElement*, *Referrable*, *[TimingExtension](#page-19-1)*

**Tags:** atp.recommendedPackage=TimingExtensions

<span id="page-24-2"></span>could be of interest.

*Class* **VfbTiming**

<span id="page-24-1"></span>**3.3 SwcTiming**

25 of 230

VFB View. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

**Figure 3.4: Example: Data flow in the scope of the SW-C Timing view**

<span id="page-25-2"></span>**[TPS\_TIMEX\_00033] Purpose of [SwcTiming](#page-25-0)** d The element [SwcTiming](#page-25-0) aggregates all timing information, timing descriptions and timing constraints, that is related to the

<span id="page-25-0"></span>TimingDescriptions aggregated by SwcTiming are restricted to event chains referring to events which are

this scope.

backward compatibility.

timing descriptions and constraints must be defined within

Note! The reason for the cardinality of 0..1 is to ensure

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Software Component View. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Element*, *Referrable*, *[TimingExtension](#page-19-1) Attribute Type Mul. Kind Note*

*Note* The SwcTiming is used to describe the timing of an atomic software component.

**Tags:** atp.recommendedPackage=TimingExtensions

derived from the classes TDEventVfb and TDEventSwcInternalBehavior.

*Base [ARElement](#page-195-4)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Packageable*

behavior [SwcInternalBehavior](#page-222-0) 0..1 ref This defines the scope of a SwcTiming. All corresponding

**Table 3.2: SwcTiming**

At system level a special prototype of a [CompositionSwComponentType](#page-206-1)—the [RootSwCompositionPrototype](#page-217-1)—is instantiated. This prototype, the chosen hardware topology and other artifacts are used as input to the task dealing with the deployment of software components onto ECUs in order to configure the system. The main configuration result is the mapping of software components to ECUs and in further steps the resulting communication matrix is created. This information is aggregated in

The [SystemTiming](#page-27-3) view is used to provide timing informations at system level. As an extension, it can be attached to a [System](#page-225-0). As the [System](#page-225-0) description aggregates [a](#page-222-0)ll the information about [SwComponentType](#page-221-0)s and their corresponding [SwcInter-](#page-222-0)

— AUTOSAR CONFIDENTIAL —

*Class* **SwcTiming**

<span id="page-25-1"></span>**3.4 SystemTiming**

26 of 230

the [System](#page-225-0) description (see Figure [3.1\)](#page-22-1).

[nalBehavior](#page-222-0), it is possible to use the same concepts that are available in the views [VfbTiming](#page-24-0) and [SwcTiming](#page-25-0) also in this timing view. The difference is the specific system context that defines the validity of timing informations at system level. Without knowledge of the mapping of software components to a target hardware respectively

<span id="page-26-1"></span>**Figure 3.5: Example: Data flow in the scope of System Timing view**

In addition, a timing description in system view refers to the concrete communication of software components that only was represented as abstract connectors in [VfbTiming](#page-24-0) view. Due to the software mapping, now communication is either local communication over the RTE (both software components on same ECU) or remote communication over the RTE, through the communication stack of the BSW and a communication bus. A system-specific timing description thus can refer to signals (RTE), I-PDUs (COM)

**[TPS\_TIMEX\_00034] Purpose of [SystemTiming](#page-27-3)** d The element [SystemTiming](#page-27-3) aggregates all timing information, timing descriptions and timing constraints, that is re-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-26-0"></span>and frames (communication driver and bus).

lated to the System View. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

27 of 230

ECU, only a generic platform independent description can be provided.

corresponding timing descriptions and constraints must

be defined within this scope.

*Class* **SystemTiming**

following subsections.

<span id="page-27-2"></span>28 of 230

<span id="page-27-1"></span>**3.5.1 BswModuleTiming**

Template.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Element*, *Referrable*, *[TimingExtension](#page-19-1) Attribute Type Mul. Kind Note*

*Note* A model element used to refine timing descriptions and constraints (from a VfbTiming) at System level,

class TDEventVfb, TDEventSwcInternalBehavior and TDEventCom.

*Base [ARElement](#page-195-4)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Packageable*

system [System](#page-225-0) 1 ref This defines the scope of a SystemTiming. All

**Table 3.3: SystemTiming**

The Basic Software Timing consists of two perspectives, which are described in the

According to Figure [3.1,](#page-22-1) a [BswModuleDescription](#page-201-0) is generated for each BSW module as part of the ECU configuration phase. For every module its internals, the [BswIn](#page-198-0)[ternalBehavior](#page-198-0), must be defined, i.e. structuring any [BswModuleEntity](#page-204-0). Similar to the timing view on the [SwcInternalBehavior](#page-222-0) of an [AtomicSwComponentType](#page-196-0) as described in section [3.3,](#page-24-1) the BSW module timing view focuses on the activation, start and end of the execution of any [BswModuleEntity](#page-204-0). The timing description for

**Figure 3.6: Example: Data flow in scope of BSW Module Timing view**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:** atp.recommendedPackage=TimingExtensions

<span id="page-27-0"></span>**3.5 BswModuleTiming and BswCompositionTiming**

each module can be attached to the [BswModuleDescription](#page-201-0).

<span id="page-27-3"></span>utilizing information about topology, software deployment, and signal mapping described in the System

TimingDescriptions aggregated by SystemTiming are restricted to events which are derived from the

corresponding timing descriptions and constraints must

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

be defined within this scope.

**[TPS\_TIMEX\_00035] Purpose of [BswModuleTiming](#page-28-3)** d The element [BswModule-](#page-28-3)[Timing](#page-28-3) aggregates all timing information, timing descriptions and timing constraints,

*Note* A model element used to define timing descriptions and constraints for the BswInternalBehavior of one BSW Module. Thereby, for each BswInternalBehavior a separate timing can be specified. A constraint defined at this level holds true for all Implementations of that BswInternalBehavior. TimingDescriptions aggregated by BswModuleTiming are restricted to event chains referring to events

*Base [ARElement](#page-195-4)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Packageable*

behavior [BswInternalBehavior](#page-198-0) 1 ref This defines the scope of a BswModuleTiming. All

**Table 3.4: BswModuleTiming**

In contrast to the element [BswModuleTiming](#page-28-3), which describes the timing information of a single [BswInternalBehavior](#page-198-0), the [BswCompositionTiming](#page-28-0) describes the timing information for more than one implementation of a basic software module a *composition* of basic software modules. Typically, this is the case when the timing information of a basic software stack, consisting of several basic software modules, shall be described or the timing information of a basic software module that is deployed onto

**[TPS\_TIMEX\_00053] Purpose of [BswCompositionTiming](#page-28-0)** d The element [BswCom](#page-28-0)[positionTiming](#page-28-0) describes the timing information related to [BswInternalBe](#page-198-0)[havior](#page-198-0) of more than one implementation of a [BswModuleDescription](#page-201-0). c

*Note* A model element used to define timing descriptions and constraints for a set of BswImplementations

*Base [ARElement](#page-195-4)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-28-0"></span>representing a BSW composition. A constraint defined at this level holds true for all referenced Bsw Implementations. Note, that multiple implementations of the same basic software module could be

TimingDescriptions aggregated by BswCompositionTiming are restricted to event chains referring to

events which are derived from the class TDEventBswInternalBehavior and TDEventBsw.

5

— AUTOSAR CONFIDENTIAL —

that is related to the Basic Software Module View. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

<span id="page-28-3"></span>which are derived from the class TDEventBswInternalBehavior.

**Tags:** atp.recommendedPackage=TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Element*, *Referrable*, *[TimingExtension](#page-19-1) Attribute Type Mul. Kind Note*

*Class* **BswModuleTiming**

<span id="page-28-1"></span>**3.5.2 BswCompositionTiming**

<span id="page-28-2"></span>different cores shall be described.

*Class* **BswCompositionTiming**

involved.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

**Tags:** atp.recommendedPackage=TimingExtensions

*Element*, *Referrable*, *[TimingExtension](#page-19-1)*

*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

29 of 230

corresponding timing descriptions and constraints must

be defined within this scope.

4

implementation BswImplementation 1..\* ref This defines the scope of a BswCompositionTiming. All

**Table 3.5: BswCompositionTiming**

A result of the ECU configuration phase is the complete [EcucValueCollection](#page-208-0) representing the ECU's configuration description (see Figure [3.1\)](#page-22-1). During ECU configura-

• ... the ECU Extract of System Configuration, where the needed part of the overall

• ... references to information about all BSW modules present on the ECU. Such BSW modules are described by [BswModuleDescription](#page-201-0)s, providing for in-

stance information about the interfaces that the modules offer or require.

**Figure 3.7: An example of data flow, whose timing behavior is in scope of ECU view**

In this view, timing can reference all the ECU-relevant information: The deployed software component instances, the ECU related interactions including bus communication, Basic Software, etc. In other words, the [EcuTiming](#page-30-3) has the same expressivity as the System Timing view but only focusing on one specific ECU in the system's topology. In addition, the entire BSW can be considered during timing modeling, because the

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **BswCompositionTiming**

<span id="page-29-0"></span>**3.6 EcuTiming**

30 of 230

*Attribute Type Mul. Kind Note*

tion, this artifact is filled amongst others with ...

system description for the respective ECU is extracted.

corresponding timing descriptions and constraints must

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

be defined within this scope.

complete composition and internal structure of the BSW modules are known. The internals of BSW modules and the inter-relations between BS modules are of interest in

**[TPS\_TIMEX\_00036] Purpose of [EcuTiming](#page-30-3)** d The element [EcuTiming](#page-30-3) aggregates all timing information, timing descriptions and timing constraints, that is related to the

<span id="page-30-2"></span>this timing view. The information is attached to the [EcucValueCollection](#page-208-0).

*Note* A model element used to define timing descriptions and constraints within the scope of one ECU

*Base [ARElement](#page-195-4)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Packageable*

[EcucValueCollection](#page-208-0) 1 ref This defines the scope of an EcuTiming. All

**Table 3.6: EcuTiming**

This section explains the fundamentals that the timing extensions, described in the

Compared to the specification of a system's functional behavior, the specification of its timing behavior requires additional information to be captured. Not only the eventual occurrence of events but also their exact timing or the concurrency of various events become important. Therefore, in the specification of timing extensions for AUTOSAR, the *event* is the basic entity. This event is used to refer to an observable behavior within a system (e.g. the activation of a [RunnableEntity](#page-217-0), the transmission of a frame etc.)

Having to deal with different abstraction levels and views (see chapter [3\)](#page-21-0), and in order to avoid semantic confusion with existing concepts, a new abstract type [TimingDe](#page-66-0)[scriptionEvent](#page-66-0) (see section [5\)](#page-65-0) is introduced as a formal basis for the timing extensions. Depending on the model entity and the associated observable behavior, specific

— AUTOSAR CONFIDENTIAL —

TimingDescriptions aggregated by EcuTiming are allowed to use all events derived from the class Timing

ECU View. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

<span id="page-30-3"></span>configuration.

following sections, are based upon.

at a certain point in time.

31 of 230

DescriptionEvent.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Element*, *Referrable*, *[TimingExtension](#page-19-1) Attribute Type Mul. Kind Note*

<span id="page-30-0"></span>**4 Timing Extensions Fundamentals**

<span id="page-30-1"></span>**4.1 Formal Specification of Timing Behavior**

timing events are defined and linked to the different views.

**Tags:** atp.recommendedPackage=TimingExtensions

*Class* **EcuTiming**

ecu Configuration

For the analysis of a system's timing behavior usually not only single events but also the correlation of different events is of fundamental importance. To relate timing events to each other, a further concept called [TimingDescriptionEventChain](#page-102-0) (see section [6\)](#page-101-0) is introduced. Hereby, it is important to note that for the events referred to within an event chain a functional dependency is implicitly assumed. This means that an event of a chain somehow causes subsequent chain events. An example for an endto-end event chain with bus communication is depicted in Figure [3.5](#page-26-1) in chapter [3.](#page-21-0) This event chain describes the path from software component instance "SWC1" to software

Based on events and event chains, it is possible to express various specific timing constraints derived from the abstract type [TimingConstraint](#page-21-2). These timing constraints specify the expected timing behavior. As timing constraints shall be valid independently from implementation details, they are also expressed on a abstract level by referencing the above introduced formal basis of [TimingDescriptionEvent](#page-66-0)s and [TimingDe-](#page-102-0)

Thus, by means of events, event chains and timing constraints defined on top of these, a separate central timing specification can be provided, decoupling the expected timing behavior from the actually implemented behavior. This approach supports timing

**[TPS\_TIMEX\_00009] Optional use of timing extensions** d The elements [TimingExtension](#page-19-1), [TimingDescription](#page-20-0), and [TimingConstraint](#page-21-2) of the timing extensions are derived from the element [ARElement](#page-195-4). This enables one to deliver timing extensions in a separate document. In addition, there are no external references from any template that point to timing extensions elements. c*[\(RS\\_TIMEX\\_00003\)](#page-15-0)*

<span id="page-31-2"></span>**[TPS\_TIMEX\_00040] Blueprinting [VfbTiming](#page-24-0)** d [VfbTiming](#page-24-0) can be blueprinted. c

The primary purpose of blueprinting [VfbTiming](#page-24-0) is to annotate Application Interfaces and attach timing constraints, like age- and periodic event triggering constraints, to events of type [TDEventVfb](#page-68-2) which reference port prototype blueprints. The concept of

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-31-1"></span>contracts for AUTOSAR systems in a top-down as well as bottom-up approach.

component instance "SWC3".

[scriptionEventChain](#page-102-0)s.

*[\(RS\\_TIMEX\\_00016\)](#page-16-0)*

32 of 230

<span id="page-31-0"></span>**4.2 Timing Extensions and Blueprints**

Blueprints and its details are described in [\[4\]](#page-10-6).

TimingDescription

TimingConstraint:: TimingConstraint

ARElement AtpBlueprint AtpStructureElement PortPrototypeBlueprint

ComponentInCompositionInstanceRef

AtpInstanceRef

AtpBlueprintable AtpPrototype

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

PortPrototype

Identifiable Traceable

AtpBlueprint AtpBlueprintable Timing::VfbTiming

Timing::TimingExtension Identifiable

«atpVariation,atpSplitable» 0..\*

«atpVariation,atpSplitable» 0..\*

0..\* «atpVariation,atpSplitable»

**Figure 4.1: VFB Timing Blueprint**

+component 0..1

0..1

+port 0..1

**Figure 4.2: [TDEventVfb](#page-68-2) Blueprint**

<span id="page-32-0"></span>**[constr\_4508] [TDEventVfb](#page-68-2) shall reference [PortPrototypeBlueprint](#page-215-1) only in Blueprints** d An event type [TDEventVfb](#page-68-2) only shall reference [PortPrototype-](#page-215-1)

<span id="page-32-1"></span>**[constr\_4509] Only [VfbTiming](#page-24-0) shall be a Blueprint** d Only the [VfbTiming](#page-24-0) is

— AUTOSAR CONFIDENTIAL —

+portPrototypeBlueprint

+timingRequirement

+timingDescription

+timingGuarantee

PackageableElement ARPackage::ARElement

> AtpBlueprint AtpBlueprintable AtpType

TimingDescription TimingDescriptionEvent

Components:: SwComponentType

TDEventVfb

TDEventVfbPort + isExternal: Boolean

[Blueprint](#page-215-1) in blueprints. c*()*

blueprintable. c*()*

33 of 230

+component 1

<span id="page-33-0"></span>**4.3 Traceability of Constraints**

traceable. c*[\(RS\\_TIMEX\\_00010\)](#page-16-1)*

<span id="page-33-1"></span>**4.4 Specifying Time Sets**

<span id="page-33-2"></span>**4.4.1 Example**

34 of 230

the right hand side in Figure [4.3.](#page-34-0)

<span id="page-33-3"></span>**[TPS\_TIMEX\_00037] [TimingConstraint](#page-21-2) is a [Traceable](#page-227-0)** d The element [Timing-](#page-21-2)[Constraint](#page-21-2) and all of its specializations, commonly called timing constraints, are

The support for traceability [\[4\]](#page-10-6) enables one to specify for example a relationship between an RTE event activating a runnable entity and a given timing constraint. A system integrator has chosen the RTE event [TimingEvent](#page-227-1) with a period of 20ms, because of a given timing requirement respectively constraint [PeriodicEventTriggering](#page-112-3) requiring the periodic activation of a runnable entity every 20ms. In this case, a trace from the RTE event's document section to the corresponding timing constraint can be set. In addition this capability ensures validity between constraints and properties.

Sometimes one likes to specify that there are several alternatives with regard to timing requirements. For example, quite often it is reasonable to specify that a runnable entity shall be periodically activated either at 1ms, 2ms, 5ms, 8ms, or 10ms. In other words, it is perfectly fine to decide that the runnable entity is activated every 8ms. Indeed, it is allowed to activate the runnable entity either at 1ms, 2ms, 5ms, 8ms, or 10ms. Hence, there should be a means to specify such time sets which contain all allowed timings,

For the purpose of specifying time sets the timing extensions utilize the "Variant Handling" capabilities specified and described in [\[5\]](#page-10-7). In the following sub-section an exam-

As shown in Figure [4.3](#page-34-0) a software component called "PlainVanillaSwc" consists of one runnable entity named "RunnableEntityOne". This runnable entity calculates the value of the variable "DataElementTwo" based on the value of the variable "DataElementOne". The latter variable is received via the required port called "rPortOne" and the former one is written to the provided port named "pPortOne". In the example three alternatives for activating the runnable entity are specified and shown in the table on

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ple is given describing how to specify time sets with the mentioned capabilities.

like in case of activating a runnable entity at {1, 2, 5, 8, 10} ms.

<span id="page-34-0"></span>**Figure 4.3: Example of a set of timings specified for a Runnable Entity.**

In listing [4.1](#page-34-1) the part of the AUTOSAR XML is given representing the software component description. It describes the software component including ports, interfaces, data elements, and its internal behavior respectively the runnable entity and the data

<span id="page-34-1"></span>**Listing 4.1: Software component description of the software component "PlainVanil-**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ TimeSetExample/srInterfaceOne**</REQUIRED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ TimeSetExample/srInterfaceTwo**</PROVIDED-INTERFACE-TREF>**

**<SHORT-NAME>**InternalBehaviorPlainVanillaSwc**</SHORT-NAME>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

— AUTOSAR CONFIDENTIAL —

accesses carried out by the runnable entity; as shown in Figure [4.3.](#page-34-0)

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

35 of 230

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

The second part of the AUTOSAR XML, shown in listing [4.2,](#page-36-0) represents the software component timing called "swctPlainVanillaSwc". It specifies the timing descriptions and timing requirements. The timing descriptions describe the events that are related to the runnable entity of the software component "PlainVanillaSwc", in particular the activation event "RunnableEntityOneActivated", start event "RunnableEntityOneStarted" and termination event "RunnableEntityOneTerminated" of the runnable entity "RunnableEntity-One". In addition, a timing description event chain "CalculateValueOfDataElementTwo" is specified that describes the causal relationship between the events "RunnableEnti-

The timing requirements specify three variants of the periodic event triggering constraint named "PeriodicActivationRunnableEntityOne" describing the *periodic* activation of the runnable entity "RunnableEntityOne". The following alternatives are specified: 1ms, 5ms and 10ms. In addition, three alternatives for latency timing constraints, named "ResponseTimeForCalculatingDataElementTwo", are specified that are imposed on the response time of the runnable entity. Technically, the scope of

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

**</ELEMENTS> </AR-PACKAGE>**

36 of 230

**<SHORT-NAME>**RunnableEntityOne**</SHORT-NAME>**

**<SHORT-NAME>**draDataElementOne**</SHORT-NAME>**

**<SHORT-NAME>**dwaDataElementTwo**</SHORT-NAME>**

this timing constraint is the event chain "CalculateValueOfDataElementTwo" mentioned

<span id="page-36-0"></span>**Listing 4.2: Software component timing of the software component "PlainVanillaSwc"**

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

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

— AUTOSAR CONFIDENTIAL —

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

37 of 230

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

— AUTOSAR CONFIDENTIAL —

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

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

38 of 230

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

39 of 230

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

The third and last part of the AUTOSAR XML, shown in listing [4.3,](#page-39-0) specifies the system constant called "ScTimingRunnableEntityOne" that eventually is used to select the specific variant of the required timing—the activation frequency and response time of

— AUTOSAR CONFIDENTIAL —

PlainVanillaSwc/InternalBehaviorPlainVanillaSwc**</BEHAVIOR-REF>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

the runnable entity. The selected variant is specified by the system constant's value in the [SwSystemconstantValueSet](#page-222-1). In the given example the first variant "Timing1" is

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

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET-REFS>**

**VARIANT-CRITERION-VALUE-SET-REF> </POST-BUILD-VARIANT-CRITERION-VALUE-SET-REFS>**

**SYSTEMCONSTANT-VALUE-SET-REF> </SW-SYSTEMCONSTANT-VALUE-SET-REFS>**

<span id="page-39-0"></span>selected.

**<AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**>**

**<PREDEFINED-VARIANT>**

**</PREDEFINED-VARIANT>**

**</ELEMENTS> </AR-PACKAGE>**

40 of 230

**<SW-SYSTEMCONST>**

**</SW-SYSTEMCONST>**

<span id="page-40-0"></span>**4.5 Conditional Timing**

as described in this section.

timing constraints.

**Start and Stop".**

41 of 230

In almost all cases, systems, and the application software executed in those systems, operate under various conditions, like normal condition, error condition, start-up condition, etc. During the operation of such systems the conditions may change at any time. As a consequence timing constraints imposed on the system may vary depending on these conditions, too. The AUTOSAR Timing Extensions provide means to support the description of timing constraints depending on such conditions by *Conditional Timing*

In the following some examples are given that demonstrate the necessity for conditional

Almost all software management systems controlling an internal combustion engine must maintain a constant temperature of the coolant to ensure the optimal operation under specific conditions. For example, critical thermal conditions may occur that may lead to severe damage of the engine's mechanical components. In order to prevent the engine's mechanical components from being damaged the software application shall respond faster than in the nominal case. Therefore, different timing constraints are

<span id="page-40-1"></span>**Figure 4.4: Rough sketch of an AUTOSAR software component (SW-C) controlling the coolant temperature (TCO) of an internal combustion engine. This SW-C must consider various modes of operation as shown in the lower left corner of the components, namely the mode ports called "Ignition Key Position", "Engine Operating States", and "Engine**

As shown in Figure [4.4](#page-40-1) the software component controlling the coolant temperature requires information on the current operating conditions of the internal combustion engine. Depending on these conditions different timing constraints are imposed on an event chain requiring different reaction time constraints. In one situation, the reac-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

imposed on a given event chain depending on a known condition.

tion time must be much faster than in other situation. For example, the mode port called "Engine Operating States" indicates a specific condition respectively *mode* the internal combustion engine operates in. In this specific mode it may happen that the internal combustion engine faces a critical thermal condition. In order to prevent the engine from being damaged the Electronically Controlled Thermostat (ETC) must be actuated much faster (client port called "ECT Actuator") than in other cases. This is accomplished by specifying a tighter reaction time for this condition; and under any other condition the reaction time may be more relaxed. Besides this particular example, there are a lot more cases where the timing constraints imposed on given event

In dependable systems an application is typically designed in a fault tolerant manner. It either operates under normal condition — normal mode — or under failure condition — failure mode. As sketched in the upper part of Figure [4.5](#page-41-0) in such an application a number of runnable entities process the values of three sensors. In a first step the sensor values are corrected by a runnable entity and are passed to another runnable entity of the application that utilizes a control algorithm to calculate an output. This output value is used to control an actuator or is processed by other runnable entities in the system. In the same application another runnable entity checks the plausibility of the values received from the sensors. The purpose of this runnable entity is to determine any unexpected and implausible deviation from the expected values of each sensor. If such an deviation is detected by the runnable entity checking the plausibility of the sensor values then a runnable entity correcting the sensor values is notified about this condition, namely indicating a failure of one of the sensors. The runnable entity correcting the sensor values is capable of deriving the value of the erroneous sensor based on the values of the other sensors which monitor other physical properties. Thus, the application is operating under different conditions — normal and failure mode — and with regard to the software implementation this results in different worst case execution

**Figure 4.5: Generic fault tolerant control application**

<span id="page-41-0"></span>— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

chains change depending on the internal combustion engines mode.

times of the runnable entity correcting the sensor values.

42 of 230

Identifiable

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Assumed the application executing the three runnable entities is mapped to an ECU executing already runnable entities of another application. The runnable entities of these two applications are executed in the context of two tasks called "Task Control" and "Task Application". The former task executes the runnable entities of the given fault tolerant application and the latter task executes the application already being mapped to the ECU and consisting of a number of runnable entities. Both tasks respectively applications are activated periodically every 9ms. The task "Task Control" has a deadline of 7ms and the task "Task Application" has a deadline of 4ms. As mentioned above the first application operates under two different conditions: Under normal condition the execution time of the runnable entities does not exceed 5ms, and under failure condition the execution time of the runnable entities increases to 7ms due to the additional time required for executing the algorithm to derive the value of the erroneous sensor.

A rough sketch of the task schedule containing both tasks is given in the lower part of Figure [4.5.](#page-41-0) On the left hand side the fault tolerant application is operating under normal conditions and on the right hand side this application is operating under failure condition. In this case — failure condition — the execution time (3ms) of the task "Task Application" leads to a violation of the schedule, which means that the two applications cannot be integrated onto the same ECU unless both applications are mapped onto a more powerful ECU — resulting in a decrease of execution times. Another possibility would be that the application executed by the task "Task Application" provides capabilities to operate under degraded conditions resulting in a shorter execution time, for

However, in the cases described above timing constraints imposed on timing properties of software components and/or runnable entities depend on specific conditions a system must operate properly. The AUTOSAR Timing Extensions are capable of specifying timing constraints for specific conditions as shown in Figure [4.6.](#page-42-3) Such a timing

**Figure 4.6: Conditional Timing Constraint**

Since a [TimingConstraint](#page-21-2) plays either the role of a timing requirement or timing guarantee the dependency on a condition can be specified on both types of timing

**[TPS\_TIMEX\_00049] Purpose of [TimingCondition](#page-44-0)** d The purpose of the [Tim](#page-44-0)[ingCondition](#page-44-0) is to describe a condition a timing constraint is depending on. c

**[TPS\_TIMEX\_00050] Purpose of [TimingConditionFormula](#page-44-2)** d The purpose of the [TimingConditionFormula](#page-44-2) is to specify an expression describing a dependency on

— AUTOSAR CONFIDENTIAL —

<span id="page-42-3"></span>TimingCondition +timingCondition

0..1

constraint is valid if and only if the given timing condition holds.

Identifiable Traceable

TimingConstraint:: TimingConstraint

<span id="page-42-0"></span>information, namely timing constraint and timing property.

<span id="page-42-2"></span>a specific condition. c*[\(RS\\_TIMEX\\_00011\)](#page-16-2)*

example 2ms.

<span id="page-42-1"></span>*[\(RS\\_TIMEX\\_00011\)](#page-16-2)*

43 of 230

**[TPS\_TIMEX\_00051] Purpose of [TimingExtensionResource](#page-44-1)** d The purpose of the [TimingExtensionResource](#page-44-1) is to subsume a number of re-usable elements, like instance references to various timing relevant elements, that are referenced from within a [TimingConditionFormula](#page-44-2). These elements of a [TimingExtensionRe](#page-44-1)[source](#page-44-1) are related to the context of the aggregating — *parent* — [TimingExtension](#page-19-1).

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

**Figure 4.7: Conditional Timing**

— AUTOSAR CONFIDENTIAL —

AutosarVariableInstance

TimingDescriptionEvent

«atpSplitable»

AutosarOperationArgumentInstance

ModeInSwcInstanceRef

+timingMode

+timingVariable

+timingEvent

+timingArgument

0..1

0..1

0..1

0..1

c*[\(RS\\_TIMEX\\_00011\)](#page-16-2)*

Identifiable

0..\* +timingCondition

0..1 +timingConditionFormula

ARElement

FormulaExpression «atpMixedString» TimingConditionFormula

TimingCondition

+timingCondition 0..1

44 of 230

TimingExtension

«atpVariation,atpSplitable»

AUTOSAR CP Release 4.4.0

Identifiable

«atpVariation,atpSplitable»

TimingExtensionResource

«atpVariation,atpSplitable»

+timingResource 0..1

0..1 aggr This is the expression describing the dependency on a

0..1 ref This refers to an argument of an operation call.

condition.

0..1 ref This refers to a variable.

operation call.

declaration.

<span id="page-44-1"></span>**Table 4.2: TimingConditionFormula**

*Note* A TimingExtensionResource provides the capability to contain instance references referred from within a

<span id="page-44-4"></span>timingMode [TimingModeInstance](#page-46-0) \* aggr This refers to an instance reference of a mode

**Table 4.3: TimingExtensionResource**

— AUTOSAR CONFIDENTIAL —

expression describing the dependency on a specific

\* aggr This refers to an instance reference of an argument of an

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

\* aggr This refers to an instance reference of a variable. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-44-2"></span>specific condition.

*Class* **TimingCondition**

timingCondition Formula

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

timingEvent [TimingDescriptionEvent](#page-66-0) 0..1 ref This refers to a timing event. timingMode [TimingModeInstance](#page-46-0) 0..1 ref This refers to a mode declaration.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

<span id="page-44-0"></span>which describes the timing condition dependency.

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

> [TimingCondition](#page-44-2) [Formula](#page-44-2)

*Base ARObject*, *[FormulaExpression](#page-210-1)*

[ArgumentInstance](#page-95-0)

timingArgument [AutosarOperation](#page-95-0)

timingVariable [AutosarVariable](#page-95-1)

timingArgument [AutosarOperation](#page-95-0)

timingVariable [AutosarVariable](#page-95-1)

45 of 230

<span id="page-44-5"></span>[Instance](#page-95-1)

[Instance](#page-95-1)

*Class* **TimingExtensionResource**

timing condition formula.

<span id="page-44-3"></span>[ArgumentInstance](#page-95-0)

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

*Class* «atpMixedString» **TimingConditionFormula**

*Attribute Type Mul. Kind Note*

*Note* A TimingCondition describes a dependency on a specific condition. The element owns an expression

**Table 4.1: TimingCondition**

*Note* A TimingConditionFormula describes a specific dependency. The expression shall be a boolean expression addressing modes, variables, arguments, and/or events.

timingCondition [TimingCondition](#page-44-0) 0..1 ref This refers to a timing condition that is part of an

BswBehavior::BswInternalBehavior

+behavior 1

«atpSplitable»

+internalBehavior 0..\*

BswImplementation::BswImplementation

+ arReleaseVersion: RevisionLabelString + vendorApiInfix: Identifier [0..1]

ModeInSwcBswInstanceRef

AtpStructureElement Identifiable

+initialMode

+modeDeclaration

1..\* «atpVariation»

1

ModeDeclaration::ModeDeclaration

1

+targetModeDeclaration

present.

46 of 230

ModeInBswInstanceRef

AUTOSAR CP Release 4.4.0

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

+ moduleId: PositiveInteger [0..1]

«atpVariation,atpSplitable»

1

+requiredModeGroup 0..\*

+contextModeDeclarationGroupPrototype

**Figure 4.8: Instance Reference Mode for Basic Software Module**

Since the notion of "Type and Prototype" is not supported by the Basic Sofware Module Description Template, the element [ModeInBswInstanceRef](#page-47-1) is not a specialization of [AtpInstanceRef](#page-197-0). Therefore, the directed association playing the role of "base" is not

— AUTOSAR CONFIDENTIAL —

+contextBswImplementation

0..1

ModeDeclaration::ModeDeclarationGroup

AtpInstanceRef

AtpStructureElement Identifiable

+initialMode

+modeDeclaration

1..\* «atpVariation»

**Figure 4.9: Instance Reference Mode for Software Component**

*Note* This class specifies the mode declaration to be checked in a specific instance of a mode declaration

**Table 4.4: TimingModeInstance**

— AUTOSAR CONFIDENTIAL —

This is used in a timing condition formula as an operand of the unary timing function TIMEX\_modeActive to check whether the mode declaration is active at the point in time this expression is evaluated.

context.

0..1 aggr This refers to a specific mode declaration in the given

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-46-0"></span>1

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

ModeDeclaration::ModeDeclaration

*Class* **TimingModeInstance**

group.

InstanceRef

modeInstance ModeInSwcBsw

47 of 230

1 {redefines atpTarget}

+targetModeDeclaration

ModeInSwcBswInstanceRef

ModeInSwcInstanceRef

AUTOSAR CP Release 4.4.0

Components::SwComponentType

Components::PortPrototype

+port 0..\* «atpVariation,atpSplitable»

Composition::SwComponentPrototype

+contextComponent

+/base

1 {redefines atpBase}

+contextPort

atpContextElement}

atpContextElement}

atpContextElement}

0..\* {subsets

1 {subsets

+contextModeDeclarationGroupPrototype 1 {subsets

«atpDerived»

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

*Class* **ModeInBswInstanceRef**

contextBsw Implementation

contextMode Declaration GroupPrototype

targetMode Declaration

context Component

contextMode Declaration GroupPrototype

targetMode Declaration

48 of 230

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Base ARObject*, *[AtpInstanceRef](#page-197-0)*, *ModeInSwcBswInstanceRef Attribute Type Mul. Kind Note*

<span id="page-47-1"></span>Prototype utilized in a BSW module.

*Attribute Type Mul. Kind Note*

*Base ARObject*, *ModeInSwcBswInstanceRef*

ModeDeclarationGroup

Prototype

*Class* **ModeInSwcInstanceRef**

SW-C.

[SwComponent](#page-221-1) [Prototype](#page-221-1)

Prototype

<span id="page-47-0"></span>**4.6 Logical Execution Time**

ModeDeclarationGroup

*Note* Instance reference to be capable of referencing a specific ModeDeclaration of a ModeDeclarationGroup

BswImplementation 0..1 ref Specifies the BSW implementation that manifests the context.

ModeDeclaration 1 ref Specifies the specific mode declaration in the given context.

<span id="page-47-2"></span>**Table 4.5: ModeInBswInstanceRef**

*Note* Instance reference to be capable of referencing a ModeDeclaration at a specific Mode Switch Port of a

base [SwComponentType](#page-221-0) 1 ref Specifies the SW component representing the base of the

contextPort [PortPrototype](#page-214-0) 1 ref Specifies the port prototype representing the context.

**Table 4.6: ModeInSwcInstanceRef**

The *Logical Execution Time* (LET) is a real-time programming *abstraction*. It abstracts from actual — *physical* — execution time of a real-time program. LET determines the time it takes from reading program input to writing program output regardless of the time it takes to execute the program which processes the input and writes output. LET is motivated by the observation that the relevant behavior of real-time programs

— AUTOSAR CONFIDENTIAL —

context.

context.

ModeDeclaration 1 ref Specifies the specific mode declaration in the given context.

**Stereotypes:** atpDerived **Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=50

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

manifests the context.

1 ref Specifies the mode declaration group prototype that

\* ref Specifies the SW component prototype representing the

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

manifests the context.

1 ref Specifies the mode declaration group prototype that

is determined by when input is read and output is written and not when programs just execute any code. This *logical* notion is shown in the upper part of Figure [4.10.](#page-48-1) At the *Release* point input is read and at the *Terminate* point output is written. Between these two points — the logical execution time — the program is executed, and writing output is delayed until the logical execution time elapsed even if the program completes execution before the logical execution time elapsed. This is sketched in the lower part

<span id="page-48-1"></span>**Figure 4.10: LET Approach**

<span id="page-48-2"></span>**[constr\_4558] Applicability of LET semantics** d The LET semantics applies only to

As sketched in Figure [4.11](#page-49-0) a LET Interval is specified by a timing description event chain [TimingDescriptionEventChain](#page-102-0) and the value of the element's attribute [category](#page-212-0) is [LET\\_INTERVAL](#page-103-1). The timing description event chain references two timing description events [TimingDescriptionEvent](#page-66-0) representing the release point (stimulus event of the timing description event chain) and the terminate point (response event of the timing description event chain). The value of the first element's attribute [category](#page-212-0) is [LET\\_RELEASE](#page-66-2); and the value of the latter element's attribute [category](#page-212-0) is [LET\\_TERMINATE](#page-66-3). The complex timing event [TDEventComplex](#page-89-2) is used for the purpose to indicate the release and terminate point. The complex timing event is used because both timing description events are not referencing an *observable* location, like the other types of timing description events. The event occurrence expression of the complex timing event may be used to specify the particular event supposed to occur in

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*implicit* sender-receiver communication. c*()*

case of the release and terminate point respectively.

<span id="page-48-0"></span>**4.6.1 Specifying LET Interval**

49 of 230

of Figure [4.10](#page-48-1) and shows the *physical* — actual — execution of a program.

<span id="page-49-0"></span>**Figure 4.11: Specifying LET Interval**

<span id="page-49-1"></span>The following listing [4.4](#page-49-1) shows an XML fragment that matches what is shown in Figure [4.11.](#page-49-0) It specifies a timing description event chain, and two timing description events representing the release and terminate point of this LET interval. The former timing description event plays the role *stimulus* and the latter timing description event plays the role *response* of the timing description event chain representing the LET interval.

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

LogicalExecutionTime02/tdecLetInterval**</SEGMENT-REF>**

<span id="page-49-2"></span>Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<SHORT-NAME>**tdecLetInterval**</SHORT-NAME>**

**<STIMULUS-REF DEST=**"TD-EVENT-COMPLEX"**>**/

**<RESPONSE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

The timing parameters of a LET interval are specified using timing constraints as described in the following. The latency timing constraint [LatencyTimingConstraint](#page-129-0) is used to specify the *length* of a LET interval, as shown in Figure [4.12.](#page-50-0) The type of the latency timing constraint shall be set to [REACTION](#page-49-2). The recurrence of a LET interval

— AUTOSAR CONFIDENTIAL —

**<TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX> <TD-EVENT-COMPLEX>**

**</TD-EVENT-COMPLEX>**

**REF>**

**REF> <SEGMENT-REFS>**

50 of 230

**</SEGMENT-REFS>**

is specified by the periodic event triggering constraint [PeriodicEventTriggering](#page-112-3)

<span id="page-50-0"></span>**Figure 4.12: Specifying LET Interval Timing**

For example, a latency timing constraint is imposed on a timing description event chain representing a LET interval and the attribute [maximum](#page-129-1) specifies the length of the LET interval. Since the value of the attribute [minimum](#page-129-2) has no meaning in the context of a LET interval it is defined that it must be the same as the value of the attribute maximum.

The following listing [4.5](#page-50-1) shows an XML fragment which defines a latency timing constraint of 10ms that is imposed on the timing description event chain — LET interval defined in listing [4.5.](#page-50-1) In essence, this latency timing constraint specifies the length of

**Listing 4.5: Specifying LET Interval Timing**

**<SHORT-NAME>**ltcLetInterval**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

The recurrence of a LET interval is specified using the periodic event triggering constraint [PeriodicEventTriggering](#page-112-3). This timing constraint is imposed on the stimu-

— AUTOSAR CONFIDENTIAL —

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-**

LogicalExecutionTime02/tdecLetInterval**</SCOPE-REF>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

<span id="page-50-1"></span>the LET interval to be 10ms.

51 of 230

lus event — the release point of the LET interval — of the timing description event chain representing a LET interval. The following listing [4.6](#page-51-1) shows an XML fragment which defines a periodic event triggering constraint that specifies a recurrence of 10ms; in

**Listing 4.6: Specifying Recurrence of a LET Interval**

LetIntervalRelease**</EVENT-REF>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

This section describes the most prominent cases for describing LET intervals and possible relationships among them. These cases are frequently occurring in developing systems. The section describes various ways to use the AUTOSAR elements [Peri](#page-112-3)[odicEventTriggering](#page-112-3) and [OffsetTimingConstraint](#page-140-0) to specify the length of LET intervals and offsets between LET intervals. Offsets between LET intervals result in overlapping LET intervals or LET intervals in subsequent order with and without gaps

In Figure [4.13](#page-51-2) a periodic LET interval is specified. The LET interval is periodically

<span id="page-51-2"></span>**Figure 4.13: Specifying Periodic LET Interval**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**petcLetIntervalRecurrence**</SHORT-NAME>**

TimingExtensions/LogicalExecutionTime02/

**<EVENT-REF DEST=**"TD-EVENT-COMPLEX"**>**/LogicalExecutionTime/

<span id="page-51-1"></span>other words the LET interval is repeated every 10ms.

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

<span id="page-51-0"></span>**4.6.2 Relation between LET Intervals**

between each other.

52 of 230

**<PERIODIC-EVENT-TRIGGERING>**

**<MINIMUM-INTER-ARRIVAL-TIME> <CSE-CODE>**3**</CSE-CODE>**

**</MINIMUM-INTER-ARRIVAL-TIME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING>**

repeated and the value of the LET interval is the same as the period.

The corresponding XML fragments that describe this pattern are shown in listing [4.4,](#page-49-1) [4.5](#page-50-1) and [4.6.](#page-51-1) The first listing presents an XML fragment that specifies the LET interval; the second listing presents an XML fragment that specifies the length of the LET interval; and the third listing presents an XML fragment that specifies the recurrence of the

In Figure [4.14](#page-52-0) a periodic LET interval is specified, but the value of the period is larger than the LET interval. This results in a gap between the *terminate* point of the LET interval and the next *release* point of the LET interval. The corresponding XML fragment is shown in listing [4.7.](#page-52-1) The first part of the XML fragments specifies the length of the LET interval which is 6ms by using the latency timing constraint [LatencyTiming-](#page-129-0)[Constraint](#page-129-0). The second part specifies the recurrence of the LET interval which is 10ms by using the periodic event triggering constraint [PeriodicEventTriggering](#page-112-3).

**Figure 4.14: Specifying Periodic LET Interval with Gap**

<span id="page-52-0"></span>**Listing 4.7: Periodic LET Interval with Gap**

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

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-52-1"></span>**<LATENCY-TIMING-CONSTRAINT>**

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

53 of 230

LET interval.

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

In Figure [4.15](#page-53-0) three LET intervals are specified. The length of the first LET interval 1 is 2.5ms, the length of the second LET interval 2 is 5ms, and the length of the third LET interval 3 is 10ms. The very first release of each LET interval takes place at the same point in time and then each of the LET intervals is repeated periodically. This case is modeled using the Offset Timing Constraint [OffsetTimingConstraint](#page-140-0) and the offset between the *release* points of those LET intervals is 0ms, namely no offset.

<span id="page-53-0"></span>**Figure 4.15: Specifying Relationship between Periodic LET Intervals**

The following listing [4.8](#page-53-1) shows an XML fragment which specifies two offset timing constraints between the *release* point of LET interval 1 and the two *release* points of the LET interval 2 and LET interval 3. In both cases the offset is zero (0ms) specifying that

**Listing 4.8: Periodic LET Intervals with no Offset**

SpecifyingPeriodicLetIntervalsWithNoOffset/

SpecifyingPeriodicLetIntervalsWithNoOffset/

— AUTOSAR CONFIDENTIAL —

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_2**</TARGET-REF>**

<span id="page-53-1"></span>all LET intervals are released at the same point in time.

**<OFFSET-TIMING-CONSTRAINT>**

**<MINIMUM>**

54 of 230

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

55 of 230

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**otc\_LetInterval\_3**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_3**</TARGET-REF>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**0**</CSE-CODE-FACTOR>**

In Figure [4.16](#page-54-0) three LET intervals are specified. The length of the first LET interval 1 is 2.5ms, the length of the second LET interval 2 is 5ms, and the length of the third LET interval 3 is 10ms. The very first release of each LET interval takes place at different points in time and then each LET interval is repeated periodically . This case is modeled using the Offset Timing Constraint [OffsetTimingConstraint](#page-140-0). The offset between the *release* points of the first LET interval 1 and second LET interval 2 is 2.5ms; and the offset between the *release* points of the first LET interval 1 and third

<span id="page-54-0"></span>**Figure 4.16: Specifying Relationship between Periodic LET Intervals With Offsets**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

SpecifyingPeriodicLetIntervalsWithNoOffset/

SpecifyingPeriodicLetIntervalsWithNoOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithNoOffset/

The following listing [4.9](#page-55-0) shows an XML fragment which specifies two offset timing constraints between the *release* point of LET interval 1 and the two *release* points of the LET interval 2 and LET interval 3. In the first case the offset between the *release* points of LET interval 1 and LET interval 2 is 2.5ms; and in the second case the offset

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

In Figure [4.17](#page-56-0) four LET intervals are specified. The first LET interval 1 terminates before the second LET interval 2 is released; the second LET interval 2 terminates before the third LET interval 3 is released; and the third LET interval 3 terminates before the fourth LET interval is released. After the last, the fourth LET interval 4 terminates, the same sequence of LET intervals is repeated. This case is modeled using the Offset Timing Constraint [OffsetTimingConstraint](#page-140-0) to specify the offsets between the *release* point of the first LET interval 1 and the *release* points of each LET

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

SpecifyingPeriodicLetIntervalsWithOffset/

SpecifyingPeriodicLetIntervalsWithOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/

sysTiming\_SpecifyingPeriodicLetIntervalsWithOffset/

<span id="page-55-0"></span>between the *release* points of LET interval 1 and LET interval 3 is 7.5ms.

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

56 of 230

interval 2 through 4. The length of each LET interval is listed in Table [4.7](#page-56-1) along with

The periodic event triggering constraint [PeriodicEventTriggering](#page-112-3) is used to

<span id="page-56-0"></span>**Figure 4.17: Specifying Arbitrary LET Intervals**

Table [4.7](#page-56-1) below summarizes the length of the LET intervals and the offsets between the release point of the LET interval 1 and the release points of the LET intervals 2

*LET Interval Length Offset*

**Table 4.7: Specifying Arbitrary LET Intervals**

The following listing [4.10](#page-56-2) shows an XML fragment which specifies the three offsets between the *release* point of the first LET interval 1 and the *release* points of the three

**Listing 4.10: Arbitrary LET Intervals**

sysTiming\_SpecifyingArbitraryLetIntervals/

sysTiming\_SpecifyingArbitraryLetIntervals/

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/ SpecifyingArbitraryLetIntervals/

LetIntervalRelease\_2**</TARGET-REF>**

**<OFFSET-TIMING-CONSTRAINT>**

**<MINIMUM>**

1 2ms No offset 2 6ms 2ms 3 1ms 8ms 4 9ms 9ms

the corresponding offsets between the *release* points of the LET intervals.

specify that the period of the sequence is 32ms.

<span id="page-56-1"></span>through 4 as shown in Figure [4.17.](#page-56-0)

<span id="page-56-2"></span>LET intervals 2 through 4.

57 of 230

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

58 of 230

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

[Triggering](#page-112-3) is used to specify that the period of the sequence is 32ms.

sysTiming\_SpecifyingArbitraryLetIntervals/

sysTiming\_SpecifyingArbitraryLetIntervals/

In Figure [4.18](#page-58-0) a similar case as described in Figure [4.17](#page-56-0) is shown but the offset between some LET intervals and the length of some LET intervals are different which result in some gaps between LET intervals. The length of each LET interval and the offsets between the LET intervals of this case are listed in Table [4.8](#page-58-1) along with the

Like in the previous example the periodic event triggering constraint [PeriodicEvent-](#page-112-3)

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

sysTiming\_SpecifyingArbitraryLetIntervals/

sysTiming\_SpecifyingArbitraryLetIntervals/

<span id="page-58-0"></span>**Figure 4.18: Specifying Arbitrary LET Intervals with Gaps**

Table [4.8](#page-58-1) below summarizes the length of the LET intervals and the offsets between the release point of the LET interval 1 and the release points of the LET intervals 2

*LET Interval Length Offset*

**Table 4.8: Specifying Arbitrary LET Intervals with Gaps**

The XML fragment of this example is the same as shown in listing [4.10](#page-56-2) except the values of the offset timing constraints, and the latency timing constraints, which specify

Considering the development of systems consisting of several electronic control units, each of them most likely equipped with multiple processors, as well as processors containing several independent execution units, also know as *cores*, there is the necessity to be able specify LET intervals supporting the parallel execution of executable entities.

In Figure [4.19](#page-59-0) four LET intervals are specified which overlap. The LET interval 3 and LET interval 4 are overlapping each other and overlapping LET interval 1 and LET

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

1 2ms No offset 2 4ms 3ms 3 1ms 8ms 4 7ms 9ms

<span id="page-58-1"></span>through 4 as shown in Figure [4.18.](#page-58-0)

the length of the four LET intervals.

interval 2, too.

59 of 230

<span id="page-59-0"></span>**Figure 4.19: Specifying Arbitrary LET Intervals with Overlap**

Table [4.9](#page-59-1) below summarizes the length of the LET intervals and the offsets between the release point of the LET interval 1 and the release points of the LET intervals 2

*LET Interval Length Offset*

**Table 4.9: Specifying Arbitrary LET Intervals with Overlap**

The periodic event triggering constraint [PeriodicEventTriggering](#page-112-3) is used to

The following listing [4.11](#page-59-2) shows an XML fragment which specifies three offset timing constraints between the *release* point of LET interval 1 and the three *release* points of the LET interval 2 through LET interval 4. The values of the offsets are selected such that LET interval 3 and LET interval 4 are overlapping the LET interval 1 and LET interval 2. The offset between the *release* points of LET interval 1 and LET interval 2 is 13ms; the offset between the *release* point of LET interval 1 and LET interval 3 is 4ms; and the offset between the *release* point of LET interval 1 and LET interval 4 is 3ms.

**Listing 4.11: Arbitrary LET Intervals with Overlap**

SpecifyingArbitraryLetIntervalsWithOverlap/

SpecifyingArbitraryLetIntervalsWithOverlap/

— AUTOSAR CONFIDENTIAL —

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**otc\_LetInterval\_2**</SHORT-NAME> <SOURCE-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_1**</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-COMPLEX"**>**/

LetIntervalRelease\_2**</TARGET-REF>**

1 8ms No offset 2 6ms 13ms 3 12ms 4ms 4 14ms 3ms

<span id="page-59-1"></span>through 4 as shown in Figure [4.19.](#page-59-0)

specify that the period of the sequence is 19ms.

<span id="page-59-2"></span>**<OFFSET-TIMING-CONSTRAINT>**

60 of 230

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

61 of 230

<span id="page-60-0"></span>**4.6.3 Specifying Executable Entities Cluster**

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

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

SpecifyingArbitraryLetIntervalsWithOverlap/

SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

SpecifyingArbitraryLetIntervalsWithOverlap/

SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

sysTiming\_SpecifyingArbitraryLetIntervalsWithOverlap/

mapping a number of executable entities to LET intervals, or specifying other constraint

The capability of the execution order constraint [ExecutionOrderConstraint](#page-143-0) to group executable entities — references to the RTE or BSW events of those executable entities — is used to specify clusters of executable entities. In particular, an execution order constraint executable entity reference group [EOCExecutableEntityRef-](#page-144-0)[Group](#page-144-0) (EOCEERG) is used to references all RTE and/or BSW events of the executable entities that are part of an *executable entities cluster*. And in turn an execution order constraint executable entity reference group can reference other groups of executable

The term *Executable Entities Cluster* is a synonym for [EOCExecutableEntityRef-](#page-144-0)[Group](#page-144-0) — also known as *group of executable entities* — and is explained in subsection [4.6.3.](#page-60-0) An executable entities cluster is mapped to a LET interval using the attribute

As an example, assume there are eight atomic software components called *Swc01* through *Swc08* and each of these software components has an internal behavior called *ib\_Swc0#* where the number sign indicates one of the software components 1 through 8. Each software component has one runnable entity called *re\_re01\_Swc0#* and a Timing Event called *te\_re01\_Swc0#* is specified and references the corresponding runnable entity in the software component. The runnable entities have data read and data write access points which read data from the ports of the particular software component and write data to the provided ports of the particular software component. The

For this example three executable entities clusters are defined: The first executable entities cluster consists of the runnable entities *re\_re01\_Swc01*, *re\_re01\_Swc02* and *re\_re01\_Swc04*; the second one consists of the runnable entities *re\_re01\_Swc03* and *re\_re01\_Swc07*; and the third executable entities cluster consists of the runnable entities *re\_re01\_Swc05*, *re\_re01\_Swc06* and *re\_re01\_Swc08*. Three LET intervals are defined in the example and are called *LET interval 1*, *LET interval 2* and *LET interval 3*. The first executable entities cluster is mapped to the first LET interval using the association called [letInterval](#page-144-1) between the element [EOCExecutableEntityRefGroup](#page-144-0)

<span id="page-61-1"></span><sup>1</sup>The term "executable entity" is used to refer to both, AUTOSAR *Runnable Entity* and *Basic Software Module Entity*. Indeed, the AUTOSAR element [ExecutableEntity](#page-208-1) is an abstract class and

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

data dependency graph among the runnable entities is shown in Figure [4.20.](#page-62-0)

.

that are imposed on a group of executable entities[1](#page-61-1)

entities to form a hierarchy of executable entities clusters.

and the element [TimingDescriptionEventChain](#page-102-0).

[RunnableEntity](#page-217-0) and [BswModuleEntity](#page-204-0) are specializations of this class.

[letInterval](#page-144-1).

62 of 230

<span id="page-61-0"></span>**4.6.4 Mapping Executable Entities Cluster to LET Interval**

<span id="page-62-0"></span>**Figure 4.20: Data Dependencies among Executable Entities**

The following listing [4.12](#page-62-1) shows an XML fragment which specifies that an executable

**Listing 4.12: Mapping Executable Entities Cluster to LET Intervals**

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

sysTiming\_MappingEecToLetInterval/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

sysTiming\_MappingEecToLetInterval/

**<NESTED-ELEMENT-REF DEST=**"EOC-EVENT-REF"**>**/

sysTiming\_MappingEecToLetInterval/

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>**eocEerg\_ExecutableEntitiesCluster\_01**</SHORT-**

eoc\_DefiningAndMappingEecs/eocERef\_te\_re01\_Swc01\_1ms

eoc\_DefiningAndMappingEecs/eocERef\_te\_re01\_Swc02\_1ms

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<EOC-EXECUTABLE-ENTITY-REF-GROUP>**

MappingEecToLetInterval/

MappingEecToLetInterval/

MappingEecToLetInterval/

**</NESTED-ELEMENT-REF>**

**</NESTED-ELEMENT-REF>**

<span id="page-62-1"></span>entities cluster and that it is mapped to the LET interval 1.

**NAME>**

63 of 230

**<NESTED-ELEMENT-REFS>**

eoc\_DefiningAndMappingEecs/eocERef\_te\_re01\_Swc04\_1ms

eocEerg\_ExecutableEntitiesCluster\_02**</SUCCESSOR-REF> <SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF-GROUP"**>**/

eocEerg\_ExecutableEntitiesCluster\_03**</SUCCESSOR-REF>**

sysTiming\_MappingEecToLetInterval/tdecLetInterval\_1**<**

**<LET-INTERVAL-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF-GROUP"**>**/

**</NESTED-ELEMENT-REF>**

MappingEecToLetInterval/

MappingEecToLetInterval/

eoc\_DefiningAndMappingEecs/

eoc\_DefiningAndMappingEecs/

**>**/MappingEecToLetInterval/

An executable entities cluster is mapped to a LET interval by letting the [EOCExe](#page-144-0)[cutableEntityRefGroup](#page-144-0) reference the timing description event chain that plays

**[TPS\_TIMEX\_00055] Purpose of the attribute [letInterval](#page-144-1)** d The association [letInterval](#page-144-1) is used to map executable entities contained in a group of executable

<span id="page-63-1"></span>**[constr\_4554] Usage of optional directed association/reference [letInterval](#page-144-1)** d This optional directed association/reference shall only be used in the context of Logical Execution Time when an [EOCExecutableEntityRefGroup](#page-144-0) is used to specify

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**/LET-INTERVAL-REF>**

**</EOC-EXECUTABLE-ENTITY-REF-GROUP>**

sysTiming\_MappingEecToLetInterval/

sysTiming\_MappingEecToLetInterval/

**</NESTED-ELEMENT-REFS>**

**<SUCCESSOR-REFS>**

**</SUCCESSOR-REFS> <LET-INTERVAL-REFS>**

**</LET-INTERVAL-REFS>**

clusters of executable entities — executable entities cluster. c*()*

entities to a LET interval. c*[\(RS\\_TIMEX\\_00022\)](#page-16-3)*

<span id="page-63-0"></span>the role of a LET interval.

64 of 230

TimingConstraint ExecutionOrderConstraint:: ExecutionOrderConstraint

Identifiable

ExecutionOrderConstraint:: EOCExecutableEntityRefAbstract

+orderedElement 1..\*

+nestedElement 1..\* {ordered} +successor 0..\*

ExecutionOrderConstraint::EOCExecutableEntityRefGroup

«invariant» {mutual exclusive}

> +response 1

+stimulus 1

TimingDescription TimingDescription:: TimingDescriptionEvent

+triggeringEvent 0..1

<span id="page-64-0"></span>**4.6.5 Ignoring Execution Order**

executable entities cluster. c*()*

ecution Time.

65 of 230

<span id="page-64-1"></span>**4.6.6 Categories specified for LET**

system the execution order becomes relevant.

<span id="page-64-2"></span>the list [nestedElement](#page-144-2) is an *ordered* list of elements.

**ence Group**

TimingDescription TimingDescription:: TimingDescriptionEventChain

**Figure 4.21: Mapping Executable Entities Cluster to LET Interval by referencing the Timing Description Event Chain by an Execution Order Constraint Executable Entity Refer-**

In the context of logical execution time it is necessary to specify the execution order of executable entities at a later point in time than the point in time the executable entities are mapped to LET intervals. Since the purpose of the execution order constraint is to specify an execution order among a number of given executable entities, it is required to indicate that the executable entities referenced within an execution order constraint are not ordered yet or the order is not relevant. Indeed, later in the development of a

For this purpose the *optional* attribute [ignoreOrderAllowed](#page-143-1) is added to the [Execu](#page-143-0)[tionOrderConstraint](#page-143-0) to indicate that the given order shall/could be ignored. The type of this attribute is boolean: The value FALSE indicates to take the specified order into account; and the value TRUE indicates to ignore the given order. Please note that the execution order is either specified by the successor relationships or the fact that

**[constr\_4553] Usage of optional attribute [ignoreOrderAllowed](#page-143-1)** d This optional attribute shall only be used in the context of Logical Execution Time when an [EO-](#page-144-0)[CExecutableEntityRefGroup](#page-144-0) is used to specify clusters of executable entities —

The attribute [category](#page-212-0) of a [TimingDescriptionEventChain](#page-102-0) and [TimingDe](#page-66-0)[scriptionEvent](#page-66-0) indicates the use of these elements in the context of Logical Ex-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+letInterval 0..\*

AUTOSAR CP Release 4.4.0

+directSuccessor 0..\*

The value of the attribute [category](#page-212-0) of a [TimingDescriptionEventChain](#page-102-0) indicates that the timing description event chain plays the role of a LET interval. The value [LET\\_INTERVAL](#page-103-1) specifies that the timing description event chain plays the role of a LET interval. For more details refer to section [6](#page-101-0) and in particular constraints [\[constr\\_4560\]](#page-103-2)

The value of the attribute [category](#page-212-0) of a [TimingDescriptionEvent](#page-66-0) indicates if the timing description event represents the release point of a LET interval or the terminate point of a LET interval. The value [LET\\_RELEASE](#page-66-2) indicates the point in time the LET interval is released respectively started. And the value [LET\\_TERMINATE](#page-66-3) indicates the point in time the LET interval is terminated respectively stopped. For more details refer to section [5](#page-65-0) and in particular constraints [\[constr\\_4555\]](#page-66-4), [\[constr\\_4556\]](#page-67-2) and

<span id="page-65-1"></span>**[TPS\_TIMEX\_00001] Purpose of [TimingDescriptionEvent](#page-66-0)** d The element [Tim](#page-66-0)[ingDescriptionEvent](#page-66-0) and its specializations are used to describe the occurrences of an event which are observed at a specific location in a system during runtime re-

For example, this can be the start of a [RunnableEntity](#page-217-0) or storing a frame in the

An overview of the different event types is given in Figure [5.1.](#page-65-2) These are described in

Identifiable

+occurrenceExpression

0..1

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TimingDescriptionEvent

TimingDescription

TDEventVfb TDEventCom TDEventBswInternalBehavior TDEventBsw

**Figure 5.1: Overview of the different types of timing events**

— AUTOSAR CONFIDENTIAL —

<span id="page-65-2"></span>TDEventSwc TDEventComplex

and [\[constr\\_4557\]](#page-103-3).

[\[constr\\_4559\]](#page-66-5).

<span id="page-65-0"></span>**5 Timing Description Events**

hardware buffer of a communication controller.

more detail in the following.

66 of 230

spectively the operation of the system. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

AUTOSAR CP Release 4.4.0

TDEventOccurrenceExpression

*Class TimingDescriptionEvent* (abstract)

*[Vfb](#page-68-2)*

occurrence Expression

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-20-0)*

different types of events are defined.

event types use the prefix TD.

*Attribute Type Mul. Kind Note*

<span id="page-66-6"></span>[tionEvent](#page-66-0) and describes the corresponding semantics.

LET interval.

<span id="page-66-3"></span><span id="page-66-2"></span>a LET interval.

<span id="page-66-1"></span>point in time the LET interval is terminated respectively stopped.

[TDEventOccurrence](#page-94-0) [Expression](#page-94-0)

*Category Description*

of a LET interval. c*[\(RS\\_TIMEX\\_00022\)](#page-16-3)*

[TimingDescriptionEvent](#page-66-0). c*()*

67 of 230

*Note* A timing event is the abstract representation of a specific system behavior – that can be observed at

*Subclasses [TDEventBsw](#page-227-2)*, [TDEventBswInternalBehavior,](#page-86-1) *[TDEventCom](#page-79-1)*, [TDEventComplex,](#page-89-2) *[TDEventSwc](#page-75-3)*, *[TDEvent](#page-68-2)*

**Table 5.1: TimingDescriptionEvent**

Table [5.2](#page-66-6) lists all allowed values of the attribute [category](#page-212-0) of the [TimingDescrip-](#page-66-0)

empty No specific semantics is imposed on the [TimingDescription-](#page-66-0)[Event](#page-66-0). It indicates the standard behavior. STANDARD No specific semantics is imposed on the [TimingDescription-](#page-66-0)[Event](#page-66-0). It indicates the standard behavior. [LET\\_RELEASE](#page-66-2) The [TimingDescriptionEvent](#page-66-0) marks the *release point* of a

[LET\\_TERMINATE](#page-66-3) The [TimingDescriptionEvent](#page-66-0) marks the *terminate point* of

**Table 5.2: Categories of [TimingDescriptionEvent](#page-66-0)**

The value of the attribute [category](#page-212-0) of a [TimingDescriptionEvent](#page-66-0) indicates if the timing description event represents the release point of a LET interval or the terminate point of a LET interval. The value [LET\\_RELEASE](#page-66-2) indicates the point in time the LET interval is released respectively started. And the value [LET\\_TERMINATE](#page-66-3) indicates the

**[TPS\_TIMEX\_00056] Attribute [category](#page-212-0) used in context of [TimingDescrip](#page-66-0)[tionEvent](#page-66-0) and LET** d The attribute [category](#page-212-0) is used to indicate that the timing description event represents the release point of a LET interval or the terminate point

<span id="page-66-5"></span>**[constr\_4559] [category](#page-212-0) of [TimingDescriptionEvent](#page-66-0) shall not be extended** d In contrast to the general rule that [category](#page-212-0) can be extended by user-specific values it is not allowed to extend the meaning of the attribute [category](#page-212-0) of meta-class

<span id="page-66-4"></span>**[constr\_4555] Usage of the category value [LET\\_RELEASE](#page-66-2) in [TimingDescrip](#page-66-0)[tionEvent](#page-66-0)** d The value [LET\\_RELEASE](#page-66-2) of the attribute [category](#page-212-0) of a [TimingDe](#page-66-0)[scriptionEvent](#page-66-0) shall be set if and only if the timing description event plays the role

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-66-0"></span>runtime – in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on the system, and the level of abstraction

In order to avoid confusion with existing event descriptions in the AUTOSAR templates the timing specific

0..1 aggr The occurrence expression for this event.

of a stimulus event and the corresponding timing description event chain, referencing

<span id="page-67-2"></span>**[constr\_4556] Usage of the category value [LET\\_TERMINATE](#page-66-3) in [TimingDescrip](#page-66-0)[tionEvent](#page-66-0)** d The value [LET\\_TERMINATE](#page-66-3) of the attribute [category](#page-212-0) of a [TimingDe](#page-66-0)[scriptionEvent](#page-66-0) shall be set if and only if the timing description event plays the role of a response event and the corresponding timing description event chain, referencing

Also note that information regarding the occurrence of a [TimingDescriptionEvent](#page-66-0)

<span id="page-67-1"></span>**[TPS\_TIMEX\_00016] Purpose of [TDEventVfb](#page-68-2)** d The element [TDEventVfb](#page-68-2) and its specializations are used to describe the occurrences of an event which are observed

> TimingDescription TimingDescriptionEvent

> > TDEventVfb

TDEventVariableDataPrototype TDEventOperation TDEventModeDeclaration TDEventTrigger

**Figure 5.2: VFB events**

— AUTOSAR CONFIDENTIAL —

TDEventVfbPort + isExternal: Boolean TDEventVfbReference AtpBlueprintable

AtpPrototype PortPrototype

+port 0..1

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

this timing description event, plays the role of a LET interval. c*()*

this timing description event, plays the role of a LET interval. c*()*

is described separately in section [7.1.](#page-111-0)

• [VfbTiming](#page-24-0) [3.2](#page-22-0)

• [SwcTiming](#page-25-0) [3.3](#page-24-1)

• [EcuTiming](#page-30-3) [3.6](#page-29-0)

68 of 230

• [SystemTiming](#page-27-3) [3.4](#page-25-1)

<span id="page-67-0"></span>**5.1 Timing Events Related to the VFB**

+referencedTDEventVfb

1

at a specific location in the VFB view. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

Events related to the VFB can be used during the specification of:

*Class TDEventVfb* (abstract)

component [SwComponent](#page-221-1)

*[RS\\_TIMEX\\_00019\)](#page-16-4)*

portPrototype Blueprint

69 of 230

<span id="page-68-2"></span>Events::TDEventVfb

*Subclasses [TDEventVfbPort](#page-68-3)*, [TDEventVfbReference](#page-69-1)

[Prototype](#page-221-1)

*Class TDEventVfbPort* (abstract)

level.

<span id="page-68-3"></span>Events::TDEventVfb

*[DescriptionEvent](#page-66-0)*

sary to specify the attribute [isExternal](#page-68-4).

*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00019\)](#page-16-4)*

corresponding hardware I/O.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events at Virtual Function Bus (VFB) level.

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-20-0)*, *[TimingDescriptionEvent](#page-66-0)*

**Table 5.3: TDEventVfb**

<span id="page-68-0"></span>**[TPS\_TIMEX\_00042] Purpose of [TDEventVfbPort](#page-68-3)** d The element [TDEventVf](#page-68-3)[bPort](#page-68-3) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the VFB view. c*[\(RS\\_TIMEX\\_00001,](#page-14-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe specific timing event types at Virtual Function Bus (VFB)

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-68-2)*, *[TimingDescription](#page-20-0)*, *[Timing](#page-66-0)*

<span id="page-68-4"></span>isExternal [Boolean](#page-198-1) 1 attr This attribute is used to refer to external events that are

**Table 5.4: TDEventVfbPort**

In order to support the description of timing events for hardware I/O already at VFBlevel (e.g. in order to refer to the point in time where data is generated by a physical sensor) without having the need to specify the concrete sensor hardware, it is neces-

If for a timing event of type [TDEventVfbPort](#page-68-3) the attribute is set to "TRUE", then the timing event refers to the point in time where the data is generated/processed by the

If the attribute is set to "FALSE", then the timing event refers to the point in time where

<span id="page-68-1"></span>**[TPS\_TIMEX\_00043] Purpose of [TDEventVfbReference](#page-69-1)** d The element [TDE](#page-69-1)[ventVfbReference](#page-69-1) is used to reference timing description events already specified in other timing views. In other words, it enables one to re-use existing timing models. c

— AUTOSAR CONFIDENTIAL —

the data enters or leaves the respective port of the component at VFB-level.

[PortPrototypeBlueprint](#page-215-1) 0..1 ref The PortPrototypeBlueprint is the scope of the timing event.

*Subclasses* [TDEventModeDeclaration,](#page-72-0) [TDEventOperation,](#page-71-0) [TDEventTrigger,](#page-74-0) [TDEventVariableDataPrototype](#page-69-2)

port [PortPrototype](#page-214-0) 0..1 ref The port scope of the timing event.

0..1 iref The context for the scope of this timing event.

related to hardware I/O, like physical sensors and actuators, at Virtual Function Bus (VFB) level.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **TDEventVfbReference**

referenced TDEventVfb

*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

<span id="page-69-1"></span>Events::TDEventVfb

*[DescriptionEvent](#page-66-0)*

are specified in other timing views.

*Attribute Type Mul. Kind Note*

TDEventVariableDataPrototype + tdEventVariableDataPrototypeType: TDEventVariableDataPrototypeTypeEnum

TDEventVfbPort + isExternal: Boolean

> AutosarDataPrototype VariableDataPrototype

Events::TDEventVfb::VariableDataPrototype

*[Description](#page-20-0)*, *[TimingDescriptionEvent](#page-66-0) Attribute Type Mul. Kind Note*

+dataElement 1

*Class* **TDEventVariableDataPrototype**

70 of 230

TimingDescriptionEvent TDEventVfb

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to reference timing description events related to the Virtual Function Bus (VFB) view which

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-68-2)*, *[TimingDescription](#page-20-0)*, *[Timing](#page-66-0)*

[TDEventVfb](#page-68-2) 1 ref The referenced timing description event.

**Table 5.5: TDEventVfbReference**

<span id="page-69-0"></span>**[TPS\_TIMEX\_00017] [TDEventVariableDataPrototype](#page-69-2) specifies events observable at sender/receiver ports** d The element [TDEventVariableDataPro](#page-69-2)[totype](#page-69-2) is used to specify events, namely the receipt and sending of veriable data prototypes, observable at required and provided sender/receiver ports. c

> +port 0..1

<span id="page-69-2"></span>**Figure 5.3: Variable Data Prototpye**

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to sender-receiver communication at VFB level. *Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-68-2)*, *[TDEventVfbPort](#page-68-3)*, *[Timing](#page-20-0)*

AUTOSAR CP Release 4.4.0

«enumeration» TDEventVariableDataPrototypeTypeEnum

 variableDataPrototypeSent variableDataPrototypeReceived

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

AtpBlueprintable AtpPrototype PortPrototype

4

**Table 5.6: TDEventVariableDataPrototype**

available in the related communication buffer (of the RTE) for the receiving SWC.

**Table 5.7: TDEventVariableDataPrototypeTypeEnum**

<span id="page-70-0"></span>**[TPS\_TIMEX\_00018] [TDEventOperation](#page-71-0) specifies events obeservable at client/server ports.** d The element [TDEventOperation](#page-71-0) is used to specify events, namely the invokation of operations and their completion, observable at required and provided

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventVariableDataPrototype

Events::TDEventVfb::VariableDataPrototype

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

client/server ports. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

<span id="page-70-1"></span>1 attr The specific type of this timing event.

A point in time where the referenced variable data prototype has been successfully transmitted and is

A point in time where the referenced variable data prototype has been successfully sent out by the sending SWC, so that it is available in the related communication buffer (of the RTE) for transmission.

dataElement [VariableDataPrototype](#page-228-1) 1 ref The referenced VariableDataPrototype

*Class* **TDEventVariableDataPrototype**

*Literal Description*

[TDEventVariableData](#page-70-1) [PrototypeTypeEnum](#page-70-1)

*Enumeration* **TDEventVariableDataPrototypeTypeEnum**

tdEventVariable DataPrototype Type

variableData PrototypeReceived

variableData PrototypeSent

71 of 230

«enumeration» TDEventOperationTypeEnum

 operationCalled operationCallReceived operationCallResponseSent operationCallResponseReceived

AtpBlueprintable AtpPrototype PortPrototype

+port

<span id="page-71-0"></span>**Figure 5.4: Operation**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to client-server communication at VFB level.

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-68-2)*, *[TDEventVfbPort](#page-68-3)*, *[Timing](#page-20-0)*

<span id="page-71-1"></span>**Table 5.8: TDEventOperation**

A point in time where the call of the referenced operation is received by the server SWC.

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

1 attr The specific type of this timing event.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1

TimingDescriptionEvent TDEventVfb

TDEventOperation + tdEventOperationType: TDEventOperationTypeEnum

TDEventVfbPort

+ isExternal: Boolean

AtpStructureElement

ClientServerOperation

Events::TDEventVfb::Operation

[TDEventOperationType](#page-71-1)

[Enum](#page-71-1)

*Literal Description*

*Enumeration* **TDEventOperationTypeEnum**

*[Description](#page-20-0)*, *[TimingDescriptionEvent](#page-66-0) Attribute Type Mul. Kind Note*

Events::TDEventVfb::Operation

**Tags:** atp.EnumerationValue=1

operation [ClientServerOperation](#page-205-0) 1 ref The referenced operation.

*Note* This is used to describe the specific event type of a TDEventOperation.

+operation 1

*Class* **TDEventOperation**

tdEvent OperationType

operationCall Received

72 of 230

Identifiable

4

**Table 5.9: TDEventOperationTypeEnum**

<span id="page-72-1"></span>**[TPS\_TIMEX\_00019] [TDEventModeDeclaration](#page-72-0) specifies events obeservable at mode ports.** d The element [TDEventModeDeclaration](#page-72-0) is used to specify events, namely initiation and propagation of mode changes, observable at required and pro-

+port

0..1

A point in time where the client SWC has received the response of the referenced operation call.

A point in time where the server SWC has terminated with the execution of the referenced operation,

*Enumeration* **TDEventOperationTypeEnum**

vided mode ports. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

**Tags:** atp.EnumerationValue=2

and has sent out a response. **Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=0

TimingDescriptionEvent TDEventVfb

TDEventModeDeclaration + tdEventModeDeclarationType: TDEventModeDeclarationTypeEnum

TDEventVfbPort

+ isExternal: Boolean

ModeDeclarationGroupPrototype

Events::TDEventVfb::ModeDeclaration

*[Description](#page-20-0)*, *[TimingDescriptionEvent](#page-66-0)*

+modeDeclaration 1

*Class* **TDEventModeDeclaration**

73 of 230

AtpPrototype

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to mode switch communication at VFB level.

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-68-2)*, *[TDEventVfbPort](#page-68-3)*, *[Timing](#page-20-0)*

5

— AUTOSAR CONFIDENTIAL —

<span id="page-72-0"></span>**Figure 5.5: Mode Declaration**

operationCalled A point in time where the referenced operation is called by the client SWC.

operationCall ResponseReceived

operationCall ResponseSent AUTOSAR CP Release 4.4.0

«enumeration» TDEventModeDeclarationTypeEnum

+ modeDeclarationSwitchInitiated + modeDeclarationSwitchCompleted

Attributes

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

AtpBlueprintable AtpPrototype PortPrototype

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the referenced ModeDeclaration.

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the referenced ModeDeclaration.

1 ref The referenced mode declaration group prototype.

<span id="page-73-1"></span>1 attr The specific type of this timing event.

4

**Table 5.10: TDEventModeDeclaration**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

**Table 5.11: TDEventModeDeclarationTypeEnum**

<span id="page-73-0"></span>**[TPS\_TIMEX\_00039] [TDEventTrigger](#page-74-0) specifies events observable at trigger ports** d The element [TDEventTrigger](#page-74-0) is used to specify events, namely the activation and release of triggers, observable at required and provided trigger ports. c

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **TDEventModeDeclaration**

entryMode Declaration

exitMode Declaration

mode Declaration

tdEventMode DeclarationType

modeDeclaration SwitchCompleted

modeDeclaration SwitchInitiated

74 of 230

*Attribute Type Mul. Kind Note*

ModeDeclarationGroup

*Enumeration* **TDEventModeDeclarationTypeEnum**

completed.

initiated.

*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00018\)](#page-16-5)*

Events::TDEventVfb::ModeDeclaration

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Note* This is used to describe the specific event type of a TDEventModeDeclaration

Prototype

*Literal Description*

[TDEventMode](#page-73-1) [DeclarationTypeEnum](#page-73-1)

«enumeration» TDEventTriggerTypeEnum

 triggerReleased triggerActivated

AtpBlueprintable AtpPrototype PortPrototype

+port

0..1

<span id="page-74-0"></span>**Figure 5.6: Trigger**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-68-2)*, *[TDEventVfbPort](#page-68-3)*, *[Timing](#page-20-0)*

trigger Trigger 1 ref The trigger which is provided (released) or required

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

triggerActivated A point in time where the referenced trigger has been successfully released and is activating

triggerReleased A point in time where the referenced trigger has been successfully released by the emitting SW-C.

**Table 5.13: TDEventTriggerTypeEnum**

— AUTOSAR CONFIDENTIAL —

<span id="page-74-1"></span>**Table 5.12: TDEventTrigger**

1 attr The specific type of this timing event.

(activate) in the given context.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TDEventTrigger + tdEventTriggerType: TDEventTriggerTypeEnum

TDEventVfbPort

+ isExternal: Boolean

AtpStructureElement Identifiable

*Note* This is used to describe timing events related to triggers at VFB level.

Trigger

+trigger 1

Events::TDEventVfb::Trigger

[TDEventTriggerType](#page-74-1)

[Enum](#page-74-1)

*Enumeration* **TDEventTriggerTypeEnum**

*Literal Description*

*[Description](#page-20-0)*, *[TimingDescriptionEvent](#page-66-0) Attribute Type Mul. Kind Note*

Events::TDEventVfb::Trigger

*Note* This is used to describe the specific event type of a TDEventTrigger.

runnable entities of the receiving SW-C.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Class* **TDEventTrigger**

tdEventTrigger Type

75 of 230

TimingDescriptionEvent TDEventVfb

<span id="page-75-0"></span>**5.2 Timing Events Related to SwcInternalBehavior**

*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00019,](#page-16-4) [RS\\_TIMEX\\_00020\)](#page-16-6)*

*Subclasses* [TDEventSwcInternalBehavior,](#page-76-0) [TDEventSwcInternalBehaviorReference](#page-78-2)

c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00019,](#page-16-4) [RS\\_TIMEX\\_00020\)](#page-16-6)*

<span id="page-75-3"></span>Events::TDEventSwcInternalBehavior

*Attribute Type Mul. Kind Note*

*Class TDEventSwc* (abstract)

component [SwComponent](#page-221-1)

• [SwcTiming](#page-25-0) [3.3](#page-24-1)

• [EcuTiming](#page-30-3) [3.6](#page-29-0)

76 of 230

• [SystemTiming](#page-27-3) [3.4](#page-25-1)

[Prototype](#page-221-1)

<span id="page-75-2"></span>**[TPS\_TIMEX\_00044] Purpose of [TDEventSwc](#page-75-3)** d The element [TDEventSwc](#page-75-3) is used to specify events, namely the activation, start, termination of runnable entities, as well as variable accesses, which are observable in the Software Component view. c

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events at Software Component (SW-C) level.

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-20-0)*, *[TimingDescriptionEvent](#page-66-0)*

**Table 5.14: TDEventSwc**

<span id="page-75-1"></span>**[TPS\_TIMEX\_00020] [TDEventSwcInternalBehavior](#page-76-0) specifies observable events of runnable entities** d The element [TDEventSwcInternalBehavior](#page-76-0) is used to specify events, namely the activation, start, termination of runnable entities, as well as variable accesses, which are observable in the Software Component view.

Events related to [SwcInternalBehavior](#page-222-0) can be used during the specification of:

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1 iref The context for the scope of this timing event.

TDEventSwcInternalBehavior

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-76-0"></span>«atpVariation,atpSplitable»

1 attr The specific type of this timing event.

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +dataReceivePointByValue

«atpVariation,atpSplitable» +dataReceivePointByArgument

+writtenLocalVariable

+dataSendPoint

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

InstanceRefs:: ComponentInCompositionInstanceRef

+ tdEventSwcInternalBehaviorType: TDEventSwcInternalBehaviorTypeEnum

+variableAccess 0..1 +runnable <sup>1</sup>

AtpStructureElement ExecutableEntity SwcInternalBehavior:: RunnableEntity

**Figure 5.7: Event of type "SwcInternalBehavior"**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

runnable [RunnableEntity](#page-217-0) 1 ref The scope of this timing event.

*Note* This is used to describe timing events related to the SwcInternalBehavior of an AtomicSwComponent

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventSwc](#page-75-3)*, *[TimingDescription](#page-20-0)*, *[Timing](#page-66-0)*

5

— AUTOSAR CONFIDENTIAL —

0..1

TimingDescription TimingDescription:: TimingDescriptionEvent

TDEventSwc +component

TDEventSwcInternalBehaviorReference

*Class* **TDEventSwcInternalBehavior**

*[DescriptionEvent](#page-66-0)*

<span id="page-76-1"></span>[TDEventSwcInternal](#page-77-0) [BehaviorTypeEnum](#page-77-0)

Type.

tdEventSwc Internal BehaviorType

77 of 230

Events::TDEventSwcInternalBehavior

*Attribute Type Mul. Kind Note*

1

+referencedTDEventSwc

AUTOSAR CP Release 4.4.0

«enumeration» TDEventSwcInternalBehaviorTypeEnum

> AbstractAccessPoint AtpStructureElement Identifiable

DataElements:: VariableAccess

 runnableEntityActivated runnableEntityStarted runnableEntityTerminated runnableEntityVariableAccess

AtpInstanceRef

<span id="page-77-0"></span>4

**Table 5.15: TDEventSwcInternalBehavior**

A point in time where the associated RunnableEntity has been activated, which means that it has

A point in time where the associated RunnableEntity has entered the state "started" after its

A point in time where the associated RunnableEntity has terminated and entered the state

**Table 5.16: TDEventSwcInternalBehaviorTypeEnum**

<span id="page-77-2"></span>**[constr\_4510] Specifying references to [RunnableEntity](#page-217-0) and [VariableAccess](#page-228-2)** d A [RunnableEntity](#page-217-0) and [VariableAccess](#page-228-2) shall be referenced at the same time if and only if the value of [tdEventSwcInternalBehaviorType](#page-76-1) is "runnableEntity-

<span id="page-77-3"></span>**[constr\_4511] Validity of referencing [RunnableEntity](#page-217-0)** d A [RunnableEntity](#page-217-0) shall be referenced if and only if the value of [tdEventSwcInternalBehaviorType](#page-76-1) is "runnableEntityActivated", "runnableEntityStarted", "runnableEntityTerminated", or

<span id="page-77-4"></span>**[constr\_4512] Validity of referencing [VariableAccess](#page-228-2)** d A [VariableAccess](#page-228-2) shall be referenced if and only if the value of [tdEventSwcInternalBehaviorType](#page-76-1)

<span id="page-77-1"></span>**[TPS\_TIMEX\_00045] Purpose of [TDEventSwcInternalBehaviorReference](#page-78-2)** d The element [TDEventSwcInternalBehaviorReference](#page-78-2) is used to reference timing description events already specified in other timing views. In other words, it enables

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

one to re-use existing timing models. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00019\)](#page-16-4)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventSwcInternalBehavior.

A point in time where the associated variable is accessed.

VariableAccess". These two references are not mutual exclusive. c*()*

variableAccess [VariableAccess](#page-228-2) 0..1 ref The scope of this timing event.

*Class* **TDEventSwcInternalBehavior**

*Literal Description*

runnableEntity Activated

runnableEntity Started

runnableEntity Terminated

runnableEntity VariableAccess

78 of 230

*Enumeration* **TDEventSwcInternalBehaviorTypeEnum**

activation.

"suspended".

"runnableEntityVariableAccess". c*()*

is "runnableEntityVariableAccess". c*()*

Events::TDEventSwcInternalBehavior

entered the state "to be started". **Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

*Class* **TDEventSwcInternalBehaviorReference**

*[DescriptionEvent](#page-66-0)*

tions. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

• [SystemTiming](#page-27-3) [3.3](#page-24-1)

• [EcuTiming](#page-30-3) [3.6](#page-29-0)

79 of 230

referenced TDEventSwc <span id="page-78-2"></span>Events::TDEventSwcInternalBehavior

*Attribute Type Mul. Kind Note*

which are specified in other timing views.

<span id="page-78-0"></span>**5.3 Timing Events Related to Bus Communication**

Events related to communication can be used during the specification of:

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to reference timing description events related to the Software Component (SW-C) view

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventSwc](#page-75-3)*, *[TimingDescription](#page-20-0)*, *[Timing](#page-66-0)*

[TDEventSwc](#page-75-3) 1 ref The referenced timing description event.

**Table 5.17: TDEventSwcInternalBehaviorReference**

<span id="page-78-1"></span>**[TPS\_TIMEX\_00021] Purpose of [TDEventCom](#page-79-1)** d The element [TDEventCom](#page-79-1) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the System view, in particular any event related to communica-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TimingDescription TimingDescription:: TimingDescriptionEvent

TDEventISignal + tdEventType: TDEventISignalTypeEnum

> «enumeration» TDEventISignalTypeEnum iSignalSentToCOM iSignalAvailableForRTE

FibexElement CoreCommunication:: ISignal

+iSignal 1

<span id="page-79-0"></span>80 of 230

+physicalChannel 1 +physicalChannel 1

*Class TDEventCom* (abstract)

layer.

TDEventCom

TDEventIPdu + tdEventType: TDEventIPduTypeEnum

> TDEventFrame + tdEventType: TDEventFrameTypeEnum

> > «enumeration» TDEventFrameTypeEnum frameQueuedForTransmission frameTransmittedOnBus frameReceivedByIf

> > > CommunicationCluster FlexrayTopology:: FlexrayCluster

optional, because the EcuInstance can not be defined for

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

events of type TDEventCycleStart.

TDEventFrClusterCycleStart

+ecuInstance 0..1

FibexElement CoreCommunication:: Frame

+iPdu 1 +frame 1 +frCluster 1 +ttCanCluster 1

«enumeration» TDEventIPduTypeEnum iPduSentToIf iPduReceivedByCOM

Pdu

+managedPhysicalChannel 0..\*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Subclasses [TDEventCycleStart](#page-84-2)*, [TDEventFrame,](#page-81-1) [TDEventFrameEthernet,](#page-83-0) [TDEventIPdu,](#page-80-1) [TDEventISignal](#page-80-2)

+physicalChannel 1

Identifiable

<span id="page-79-1"></span>**Figure 5.8: Events regarding communication**

*Note* This is the abstract parent class to describe timing events related to communication including the physical

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-20-0)*, *[TimingDescriptionEvent](#page-66-0)*

ecuInstance EcuInstance 0..1 ref The ECU context for a particular timing event. The link is

**Table 5.18: TDEventCom**

— AUTOSAR CONFIDENTIAL —

CoreCommunication:: IPdu

CoreTopology::PhysicalChannel

Events::TDEventCom

*Attribute Type Mul. Kind Note*

AUTOSAR CP Release 4.4.0

CoreTopology::EcuInstance

FibexElement

TDEventCycleStart + cycleRepetition: Integer

TDEventTTCanCycleStart

AbstractCanCluster TtcanTopology:: TtcanCluster

**[TPS\_TIMEX\_00022] [TDEventISignal](#page-80-2) specifies events related to the exchange of I-Signals** d The element [TDEventISignal](#page-80-2) is used to specify events, namely the exchange of I-Signals, observable between the RTE and the AUTOSAR Com. c

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

iSignal ISignal 1 ref The scope of this timing event.

*Note* This is used to describe the specific event type of a TDEventISignal.

*Note* This is used to describe timing events related to the exchange of I-Signals between COM and RTE. *Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-79-1)*, *[TimingDescription](#page-20-0)*, *[Timing](#page-66-0)*

<span id="page-80-3"></span>**Table 5.19: TDEventISignal**

RTE and the corresponding Rx Indication callout is generated (if configured).

**Table 5.20: TDEventISignalTypeEnum**

<span id="page-80-0"></span>**[TPS\_TIMEX\_00023] [TDEventIPdu](#page-80-1) specifies events related to the exchange of I-PDUs** d The element [TDEventIPdu](#page-80-1) is used to specify events, namely the exchange of I-PDUs, observable between the bus specific BSW modules (CANbus, FlexRay, LIN)

*Note* This is used to describe timing events related to the exchange of I-PDUs between the bus specific (Flex

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-79-1)*, *[TimingDescription](#page-20-0)*, *[Timing](#page-66-0)*

5

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

Ray / CAN / LIN) Interface BSW module and COM.

iPdu IPdu 1 ref The scope of this timing event.

iSignalSentToCOM A point in time, where a transmission request call is issued by the RTE on a named COM signal / signal group and the new value is stored to the carrier COM I-PDU buffer.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

PhysicalChannel 1 ref The PhysicalChannel on which the ISignal is transmitted.

A point in time, where the COM module makes the contained signal / signal group available for the

1 attr The specific type of this timing event.

*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

physical Channel

*Class* **TDEventISignal**

tdEventType [TDEventISignalType](#page-80-3) [Enum](#page-80-3)

*Literal Description*

*Class* **TDEventIPdu**

iSignalAvailableFor

RTE

81 of 230

*Enumeration* **TDEventISignalTypeEnum**

<span id="page-80-2"></span>Events::TDEventCom

*Attribute Type Mul. Kind Note*

Events::TDEventCom

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

and the AUTOSAR Com. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

<span id="page-80-1"></span>Events::TDEventCom

*[DescriptionEvent](#page-66-0)*

*Attribute Type Mul. Kind Note*

*[DescriptionEvent](#page-66-0)*

4

<span id="page-81-2"></span>**Table 5.21: TDEventIPdu**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

iPduSentToIf A point in time where the carrier COM I-PDU is routed through the PDUR and is pushed to the bus

**Table 5.22: TDEventIPduTypeEnum**

<span id="page-81-0"></span>**[TPS\_TIMEX\_00024] [TDEventFrame](#page-81-1) specifies events related to the exchange of network frames** d The element [TDEventFrame](#page-81-1) is used to specify events, namely the exchange of Frames, observable between the communication controller and the bus specific BSW modules (CANbus, FlexRay, LIN) and observable at the physical layer. c

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

frame Frame 1 ref The scope of this timing event.

*Note* This is used to describe timing events related to the exchange of frames between the communication controller and the bus specific (FlexRay / CAN / LIN) Interface BSW module. *Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-79-1)*, *[TimingDescription](#page-20-0)*, *[Timing](#page-66-0)*

**Table 5.23: TDEventFrame**

— AUTOSAR CONFIDENTIAL —

PhysicalChannel 1 ref The PhysicalChannel on which the Frame is transmitted.

1 attr The specific type of this timing event.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

tdEventType [TDEventIPduTypeEnum](#page-81-2) 1 attr The specific type of this timing event.

PhysicalChannel 1 ref The PhysicalChannel on which the IPdu is transmitted.

A point in time where the received frame is processed by the corresponding (FlexRay / CAN / LIN) Interface BSW module, routed through the PDUR and the contained PDUs are pushed to the COM

*Class* **TDEventIPdu**

*Literal Description*

iPduReceivedBy

*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

physical Channel

82 of 230

*Class* **TDEventFrame**

tdEventType [TDEventFrameType](#page-82-1) [Enum](#page-82-1)

<span id="page-81-1"></span>Events::TDEventCom

*[DescriptionEvent](#page-66-0)*

*Attribute Type Mul. Kind Note*

COM

*Enumeration* **TDEventIPduTypeEnum**

module.

Events::TDEventCom

*Note* This is used to describe the specific event type of a TDEventIPdu.

specific (FlexRay / CAN / LIN) Interface BSW module.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

physical Channel

*Enumeration* **TDEventFrameTypeEnum**

*Literal Description*

frameQueuedFor Transmission

frameTransmitted

OnBus

<span id="page-82-0"></span>83 of 230

<span id="page-82-1"></span>Events::TDEventCom

*Note* This is used to describe the specific event type of a TDEventFrame.

the related Communication Driver. **Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

TDEventCom

TDEventFrameEthernet + tdEventType: TDEventFrameEthernetTypeEnum

«enumeration» TDEventFrameEthernetTypeEnum frameEthernetQueuedForTransmission frameEthernetSentOnBus frameEthernetReceivedOnBus frameEthernetReceivedByIf

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

frameReceivedByIf A point in time where the frame is pushed from the subscriber's communication controller to the

**Table 5.24: TDEventFrameTypeEnum**

corresponding (FlexRay / CAN / LIN) Interface BSW module.

communication controller receives the frame from the bus.

+socketConnectionBundle

+tdPduTriggeringFilter

+tdHeaderIdFilter

0..\*

**Figure 5.9: Events regarding Ethernet communication**

— AUTOSAR CONFIDENTIAL —

1

0..\*

A point in time where the frame containing the named signal / I-PDU is queued for transmission within

A point in time where the transmission of the frame completes successfully, and the subscriber's

Referrable

+ pduCollectionSemantics: PduCollectionSemanticsEnum [0..1] + pduCollectionTrigger: PduCollectionTriggerEnum [0..1]

Identifiable

EthernetCommunication::SocketConnectionIpduIdentifier

0..\* +pdu 0..\*

+ clientIpAddrFromConnectionRequest: Boolean [0..1] + clientPortFromConnectionRequest: Boolean [0..1] + pduCollectionMaxBufferSize: PositiveInteger [0..1] + pduCollectionTimeout: TimeValue [0..1]

EthernetCommunication::SocketConnection

+ runtimeIpAddressConfiguration: RuntimeAddressConfigurationEnum [0..1] + runtimePortConfiguration: RuntimeAddressConfigurationEnum [0..1]

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Describable

EthernetCommunication:: SocketConnectionBundle

+pdu

+bundledConnection 1..\*

+ headerId: PositiveInteger [0..1] + pduCollectionPduTimeout: TimeValue [0..1]

+pduTriggering 0..1

CoreCommunication::PduTriggering

+ shortLabel: Identifier [0..1]

TDHeaderIdRange + maxHeaderId: Integer + minHeaderId: Integer

**[TPS\_TIMEX\_00052] [TDEventFrameEthernet](#page-83-0) specifies events related to the exchange of Ethernet frames** d The element [TDEventFrameEthernet](#page-83-0) is used to specify events, namely the exchange of Ethernet frames, observable between the Ethernet communication controller and the Ethernet specific BSW modules, as well as

*Note* This is used to describe timing description events related to the exchange of Ethernet frames between an Ethernet communication controller and the BSW Ethernet interface and driver module. *Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-79-1)*, *[TimingDescription](#page-20-0)*, *[Timing](#page-66-0)*

tdHeaderIdFilter [TDHeaderIdRange](#page-84-3) \* aggr Specifies the header identifier or a range of header

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventFrameEthernet.

to the BSW Ethernet communication interface.

within the corresponding Ethernet Communication Driver.

**Table 5.25: TDEventFrameEthernet**

1 ref Specifies the SocketConnectionBundle by the means of

1 attr This is used to describe the specific event type of a TDEventFrameEthernet.

TDEventFrameEthernet occur.

<span id="page-83-1"></span>let the TDEventFrameEthernet occur.

Ethernet Frame.

PduTriggering \* ref Specifies the PDU that if contained in the Ethernet frame

A point in time where the Ethernet frame containing the specified PDUs is queued for transmission

A point in time where the frame is pushed from the corresponding Ethernet communication controller

A point in time where the receipt of the Ethernet frame/packet completes successfully on the recipient's Ethernet communication controller. In other words, the Ethernet frame/packet has entered

A point in time where the transmission of the Ethernet frame/packet completes successfully on the physical Ethernet communication network. In other words, the Ethernet frame/packet has left the sender's Ethernet communication controller, which means that the last bit of the Ethernet

the recipient's Ethernet communication controller which means the last bit of the Ethernet

**Table 5.26: TDEventFrameEthernetTypeEnum**

— AUTOSAR CONFIDENTIAL —

which the PDUs are transmitted or received within an

identifiers that if contained in the Ethernet frame let the

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

observable at the physical layer. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

*Class* **TDEventFrameEthernet**

socket Connection Bundle

tdPduTriggering

frameEthernet QueuedFor Transmission

frameEthernet ReceivedByIf

frameEthernet ReceivedOnBus

frameEthernetSent

OnBus

84 of 230

Filter

<span id="page-83-0"></span>Events::TDEventCom

*[DescriptionEvent](#page-66-0)*

SocketConnection

*Enumeration* **TDEventFrameEthernetTypeEnum**

Events::TDEventCom

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

frame/packet has been received. **Tags:** atp.EnumerationValue=2

frame/packet has been sent. **Tags:** atp.EnumerationValue=3

Bundle

tdEventType [TDEventFrameEthernet](#page-83-1) [TypeEnum](#page-83-1)

*Literal Description*

*Attribute Type Mul. Kind Note*

words the upper bound of a range of PDU header

words the lower bound of a range of PDU header

*Class* **TDHeaderIdRange**

*Base ARObject*

<span id="page-84-3"></span>Events::TDEventCom

*Class TDEventCycleStart* (abstract)

Events::TDEventCom

*[DescriptionEvent](#page-66-0)*

*Class* **TDEventFrClusterCycleStart**

85 of 230

Events::TDEventCom

*[Description](#page-20-0)*, *[TimingDescriptionEvent](#page-66-0) Attribute Type Mul. Kind Note*

a FlexRay cluster.

communication cycle starts.

*Subclasses* [TDEventFrClusterCycleStart,](#page-84-4) [TDEventTTCanCycleStart](#page-85-2) *Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* Specifies a range of PDU header identifiers. This range is specified by a minimum and maximum header

maxHeaderId Integer 1 attr Specifies the maximum PDU header identifier, in other

minHeaderId Integer 1 attr Specifies the minimum PDU header identifier, in other

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events related to a point in time where a

Via the attribute "cycleRepetition", a filtered view to the cycle start can be defined. *Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-79-1)*, *[TimingDescription](#page-20-0)*, *[Timing](#page-66-0)*

cycleRepetition Integer 1 attr The start of every <cycleRepetition> cycle is targeted by

<span id="page-84-4"></span>**Table 5.28: TDEventCycleStart**

<span id="page-84-0"></span>**[TPS\_TIMEX\_00025] [TDEventFrClusterCycleStart](#page-84-4) specifies the event related to the start of a FlexRay communication cycle** d The element [TDEventFrClus](#page-84-4)[terCycleStart](#page-84-4) is used to specify events, namely the start of a communication cycle,

*Note* This is used to describe the timing event related to a point in time where a communication cycle starts on

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-79-1)*, *[TDEventCycleStart](#page-84-2)*, *[Timing](#page-20-0)*

**Table 5.29: TDEventFrClusterCycleStart**

<span id="page-84-1"></span>**[TPS\_TIMEX\_00026] [TDEventTTCanCycleStart](#page-85-2) specifies the event related to the start of a TTCAN communication cycle** d The element [TDEventTTCanCy](#page-85-2)[cleStart](#page-85-2) is used to specify events, namely the start of a communication cycle, ob-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

observable at the physical layer of the FlexRay bus. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

frCluster FlexrayCluster 1 ref The scope of this timing event.

servable at the physical layer of the TTCAN bus. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

<span id="page-84-2"></span>**Table 5.27: TDHeaderIdRange**

identifier; and the maximum header identifier shall be greater than or equal the minimum header identifier.

identifiers.

identifiers.

this event.

«enumeration» TDEventBswInternalBehaviorTypeEnum

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

 bswModuleEntityActivated bswModuleEntityStarted bswModuleEntityTerminated

*Class* **TDEventTTCanCycleStart**

*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

• [EcuTiming](#page-30-3) [3.6](#page-29-0)

86 of 230

• [BswModuleTiming](#page-28-3) [3.5.1](#page-27-1)

<span id="page-85-2"></span>Events::TDEventCom

*[Description](#page-20-0)*, *[TimingDescriptionEvent](#page-66-0) Attribute Type Mul. Kind Note*

<span id="page-85-0"></span>**5.4 Timing Events Related to the BSW**

a TTCAN cluster.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

ttCanCluster TtcanCluster 1 ref The scope of this timing event.

Events related to the BSW can be used during the specification of:

TDEventBswInternalBehavior + tdEventBswInternalBehaviorType: TDEventBswInternalBehaviorTypeEnum

+bswModuleEntity 1

TimingDescription::TimingDescriptionEvent

ExecutableEntity BswBehavior:: BswModuleEntity

*Note* This is used to describe the timing event related to a point in time where a communication cycle starts on

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventCom](#page-79-1)*, *[TDEventCycleStart](#page-84-2)*, *[Timing](#page-20-0)*

**Table 5.30: TDEventTTCanCycleStart**

<span id="page-85-1"></span>**[TPS\_TIMEX\_00028] [TDEventBswInternalBehavior](#page-86-1) specifies observable events of BSW module entities** d The element [TDEventBswInternalBehav](#page-86-1)[ior](#page-86-1) is used to specify events, namely the activation, start and termination of BSW module entities, which are observable in the Basic Software Module view. c

TimingDescription

**Figure 5.10: Events related to the internal structure of a BSW module**

— AUTOSAR CONFIDENTIAL —

*Class* **TDEventBswInternalBehavior**

bswModule Entity

tdEventBsw Internal BehaviorType Events::TDEventBswInternalBehavior

module instance would bring the same BSW module entities.

<span id="page-86-2"></span>Events::TDEventBswInternalBehavior

entered the state "to be started". **Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

*Enumeration* **TDEventBswInternalBehaviorTypeEnum**

activation.

"suspended"

ware Modules. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

*Literal Description*

bswModuleEntity Activated

bswModuleEntity Started

bswModuleEntity Terminated

87 of 230

*Attribute Type Mul. Kind Note*

[TDEventBswInternal](#page-86-2) [BehaviorTypeEnum](#page-86-2)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to the BswInternalBehavior of a BSW module.

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-20-0)*, *[TimingDescriptionEvent](#page-66-0)*

**Table 5.31: TDEventBswInternalBehavior**

Please note: For every [TDEventBswInternalBehavior](#page-86-1) its scope is defined by the *bswModuleEntity* reference. It points to the BSW module entity for which the event can be observed. This scope definition assumes that every BSW module exists only once on each ECU. Otherwise the scope would not be precise enough because every

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventBswInternalBehavior.

<span id="page-86-1"></span>1 attr The specific type of this timing event.

A point in time where the associated BswModuleEntity has been activated, which means that it has

A point in time where the associated BswModuleEntity has entered the state "started" after its

A point in time where the associated BswModuleEntity has terminated and entered the state

**Table 5.32: TDEventBswInternalBehaviorTypeEnum**

<span id="page-86-0"></span>**[TPS\_TIMEX\_00029] Purpose of [TDEventBsw](#page-227-2)** d The element [TDEventBsw](#page-227-2) is used to specify events which are observable in the Basic Software Module view, which means that the occurrences of such events are observable between the Basic Soft-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[BswModuleEntity](#page-204-0) 1 ref The scope of this timing event.

AtpStructureElement Identifiable

+exitModeDeclaration 0..1

ModeDeclaration + value: PositiveInteger [0..1]

0..1

«enumeration» TDEventBswModeDeclarationTypeEnum

«enumeration» TDEventBsw

«atpVariation,atpSplitable» +implementedEntry 0..\*

TDEventBswModule + tdEventBswModuleType: TDEventBswModuleTypeEnum

+expectedEntry

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription + moduleId: PositiveInteger [0..1]

«atpVariation,atpSplitable»

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1]

**Figure 5.11: Events dealing with inter BSW module relations and mode communications**

<span id="page-87-0"></span>**[TPS\_TIMEX\_00030] [TDEventBswModule](#page-87-1) specifies observable events when basic software entries are called** d The element [TDEventBswModule](#page-87-1) is used to specify events, namely the calling of and return from called basic software module entries, observable when such entries are called within the Basic Software. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventBsw](#page-227-2)*, *[TimingDescription](#page-20-0)*, *[Timing](#page-66-0)*

BswModuleEntry 1 ref The scope of this timing event.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventBswModule.

**Table 5.33: TDEventBswModule**

A point in time where the call of the associated BswModuleEntry has returned.

5

— AUTOSAR CONFIDENTIAL —

*Note* This is used to describe timing events related to the interaction between BSW modules.

+requiredModeGroup 0..\*

«atpVariation,atpSplitable»

+bswModuleDescription 1

+providedModeGroup 0..\*

AtpPrototype

<span id="page-87-2"></span>1 attr The specific type of this timing event.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TDEventBswModeDeclaration + tdEventBswModeDeclarationType: TDEventBswModeDeclarationTypeEnum

+entryModeDeclaration

1 +modeDeclaration

Attributes + modeDeclarationRequested + modeDeclarationSwitchInitiated + modeDeclarationSwitchCompleted

TimingDescription

TimingDescriptionEvent

TDEventBswModuleTypeEnum bswMEntryCalled bswMEntryCallReturned

> ARElement AtpBlueprint AtpBlueprintable BswModuleEntry

+bswModuleEntry 1

*Class* **TDEventBswModule**

<span id="page-87-1"></span>Events::TDEventBsw

*[DescriptionEvent](#page-66-0)*

[TDEventBswModule](#page-87-2) [TypeEnum](#page-87-2)

*Enumeration* **TDEventBswModuleTypeEnum**

*Literal Description*

Events::TDEventBsw

**Tags:** atp.EnumerationValue=1

*Attribute Type Mul. Kind Note*

**on BSW level**

bswModule Entry

tdEventBsw ModuleType

bswMEntryCall Returned

88 of 230

<span id="page-88-1"></span>TDEventBswModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the referenced ModeDeclaration.

TDEventBswModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the referenced ModeDeclaration.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

4

**Table 5.34: TDEventBswModuleTypeEnum**

<span id="page-88-0"></span>**[TPS\_TIMEX\_00031] [TDEventBswModeDeclaration](#page-88-1) specifies observable events in case of BSW mode communication** d The element [TDEventBswMod](#page-88-1)[eDeclaration](#page-88-1) is used to specify events that are observable when mode changes

bswMEntryCalled A point in time where the associated BswModuleEntry has been called.

are initiated and propagated in the Basic Software. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventBsw](#page-227-2)*, *[TimingDescription](#page-20-0)*, *[Timing](#page-66-0)*

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

A point in time where the associated ModeDeclarationGroupPrototype has been requested.

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been initiated

**Table 5.35: TDEventBswModeDeclaration**

**Table 5.36: TDEventBswModeDeclarationTypeEnum**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventBswModeDeclaration.

1 ref The scope of this timing event.

<span id="page-88-2"></span>1 attr The specific type of this timing event.

*Note* This is used to describe timing events related to the mode communication on BSW level.

**Tags:** atp.EnumerationValue=0

*Enumeration* **TDEventBswModuleTypeEnum**

*Class* **TDEventBswModeDeclaration**

Events::TDEventBsw

*[DescriptionEvent](#page-66-0)*

ModeDeclarationGroup

*Enumeration* **TDEventBswModeDeclarationTypeEnum**

Events::TDEventBsw

completed.

by the BswM.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

[TDEventBswMode](#page-88-2) [DeclarationTypeEnum](#page-88-2)

Prototype

*Literal Description*

entryMode Declaration

exitMode Declaration

mode Declaration

tdEventBsw Mode

DeclarationType

modeDeclaration Requested

modeDeclaration SwitchCompleted

modeDeclaration SwitchInitiated

89 of 230

*Attribute Type Mul. Kind Note*

TDEventOccurrenceExpression::TDEventOccurrenceExpression

«atpMixedString» TDEventOccurrenceExpression:: TDEventOccurrenceExpressionFormula

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+formula 1

<span id="page-89-0"></span>**5.5 Complex Timing Event**

*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

• [VfbTiming](#page-24-0) [3.2](#page-22-0)

• [SwcTiming](#page-25-0) [3.3](#page-24-1)

• [EcuTiming](#page-30-3) [3.6](#page-29-0)

TDEventComplex

*Class* **TDEventComplex**

90 of 230

TimingDescription TimingDescription:: TimingDescriptionEvent

• [SystemTiming](#page-27-3) [3.4](#page-25-1)

• [BswModuleTiming](#page-28-3) [3.5.1](#page-27-1)

+event 0..1

{subsets atpReference}

Events::TDEventComplex *Note* This is used to describe complex timing events.

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-89-1"></span>**[TPS\_TIMEX\_00027] Purpose of [TDEventComplex](#page-89-2)** d The element [TDEvent-](#page-89-2)[Complex](#page-89-2) is used to specify relationships between occurrences of events. c

Complex timing events can be used during the specification of:

+occurrenceExpression

0..1

<span id="page-89-2"></span>**Figure 5.12: Complex timing event**

The context of a complex timing event either is described informally, e.g. using the documentation block,

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

or is described formally by the associated TDEventOccurrenceExpression.

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-20-0)*, *[TimingDescriptionEvent](#page-66-0)*

**Table 5.37: TDEventComplex**

A complex timing event is a special observable event. In comparison to the "atomic" events described above a complex event does not contain information about the con[t](#page-69-2)ext it references, like [VariableDataPrototype](#page-228-1) in [TDEventVariableDataPro-](#page-69-2)

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.4.0

FormulaExpression

[totype](#page-69-2). Instead, a complex event uses the occurrence expression to specify the context with regards to occurrences of [TimingDescriptionEvent](#page-66-0)s as describe in

The [TimingDescriptionEvent](#page-66-0)s mentioned in the previous sections allow to specify observable events with a well-defined context. However, sometimes the context information of the events is not sufficient, because additional conditions, like a value filter or additional stimuli, influence the occurrence. Thus, the occurrence expression provides

The occurrence expression provides the ability to refine the context specification of a

**Content Filter** filters occurrences of an atomic event based on the *value* of exchanged

**Complex Event** combines any number of atomic and complex event to specify a new

+argument 0..\*

+variable 0..\*

> +mode 0..\*

+formula 1

<span id="page-90-2"></span>**Figure 5.13: The occurrence expression**

As shown in Figure [5.13,](#page-90-2) each [TimingDescriptionEvent](#page-66-0) aggregates a [TDE](#page-94-0)[ventOccurrenceExpression](#page-94-0) as optional parameter. A [TDEventOccurrenceEx](#page-94-0)[pression](#page-94-0) is a container for all information required to formulate the expression. The expression itself is defined via [TDEventOccurrenceExpressionFormula](#page-94-1) which is

— AUTOSAR CONFIDENTIAL —

TDEventOccurrenceExpression

<span id="page-90-0"></span>**5.6 Occurrence Expression Language for Timing Events**

means to overcome the limitations of atomic events.

timing event for the following cases:

timing event.

TimingDescription TimingDescriptionEvent

> {subsets atpReference}

+event 0..1

91 of 230

data or operation arguments.

<span id="page-90-1"></span>**5.6.1 Specifying an Occurrence Expression**

0..1

+occurrenceExpression

the following section.

AUTOSAR CP Release 4.4.0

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

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+mode 0..1

derived from [FormulaExpression](#page-210-1) (see Generic Structure Template [\[5\]](#page-10-7)). The [TDE](#page-94-1)[ventOccurrenceExpressionFormula](#page-94-1) uses the capabilities of the [FormulaEx-](#page-210-1)

• The function *TIMEX\_value*, which requires as operand either a reference to an [AutosarVariableInstance](#page-95-1) or a reference to an [AutosarOperationArgu](#page-95-0)[mentInstance](#page-95-0) whose value shall be evaluated. The return type of this function

• The function *TIMEX\_occurs*, which requires as operand a reference to the [Tim](#page-66-0)[ingDescriptionEvent](#page-66-0) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-198-1). It returns TRUE if the referenced timing event occurs

• The function *TIMEX\_hasOccurred*, which requires as operand a reference to the [TimingDescriptionEvent](#page-66-0) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-198-1). It returns TRUE if the referenced timing event has occurred *at least once* before or at the same point in time the expression is

• The function *TIMEX\_timeSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-66-0) whose occurrence shall be evaluated. The return type of this function is [Float](#page-210-2) and the unit is seconds. It returns the time difference between the point in time of the last occurrence of the refer-

• The function *TIMEX\_angleSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-66-0) whose occurrence shall be evaluated. The return type of this function is [Float](#page-210-2) and the unit is degree. It returns the angle of the crank shaft between the point in time of the last occurrence of

• The function *TIMEX\_modeActive* queries the [TimingModeInstance](#page-46-0) specified as argument. The return type of this function is [Boolean](#page-198-1). It returns TRUE if the specified mode declaration is *active* at the point in time the expression is

All operands required by the functions are references to model elements. Thus, [TDE](#page-94-1)[ventOccurrenceExpressionFormula](#page-94-1) requires references to the respective elements of type [TimingDescriptionEvent](#page-66-0), [AutosarVariableInstance](#page-95-1) and [Au](#page-95-0)[tosarOperationArgumentInstance](#page-95-0). Due to the atpMixedString nature of the [TDEventOccurrenceExpressionFormula](#page-94-1) several references can be used within

**[constr\_4500] Restricted usage of functions** d The functions *TIMEX\_occurs*, *TIMEX\_hasOccurred*, *TIMEX\_timeSinceLastOccurrence*, *TIMEX\_angleSinceLastOccurrence*, and *TIMEX\_modeActive* can only be used for occurrence expressions, which are applied to events of type [TDEventComplex](#page-89-2). c

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

the referenced event and the point in time the expression is evaluated.

enced event and the point in time the expression is evaluated.

[pression](#page-210-1) and adds the following functions to the expression language:

is [Numerical](#page-214-2) (see constraint [\[constr\\_4551\]](#page-92-0)).

at the point in time the expression is evaluated.

evaluated, otherwise it returns FALSE.

<span id="page-91-1"></span>the occurrence expression.

<span id="page-91-0"></span>*()*

92 of 230

evaluated.

**[constr\_4501] Application rule for the occurrence expression in [TDEventCom](#page-89-2)[plex](#page-89-2)** d The occurrence expression shall be specified such that it describes an *event* rather than a state. As a consequence the occurrence expression must ensure that a complex timing event *could* only occur at the occurrence time of one of the referenced

<span id="page-92-2"></span>**[constr\_4502] Use references only as function operands** d The references to model elements (e.g. the *timing event* reference targeting [TimingDescriptionEvent](#page-66-0)) do have specific semantics. The usage of these references within the expression is *only*

<span id="page-92-0"></span>**[constr\_4551] Use only Numericals in [TDEventOccurrenceExpression](#page-94-0)** d The target data prototype of the instance references of [variable](#page-94-2) and [argument](#page-94-3) shall be

The example given below shows how to combine the functions mentioned above. The occurrence expression for a complex event called *EC* shall be described. Figure [5.14](#page-92-1)

<span id="page-92-1"></span>**Figure 5.14: The software architecture used by the Occurrence Expression Example**

**Condition1** Either atomic timing event *E1* or *E2* must occur. In this example, *E1* and

**Condition3** The [VariableDataPrototype](#page-228-1)s called *DE1* and *DE2* must be received

The complex event *EC* would be described by the following occurrence expression:

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*E2* are atomic timing events which occur when the [VariableDataPrototype](#page-228-1) *DE1* and *DE2* are received on [PortPrototype](#page-214-0) called *Required Port* of the soft-

The complex event *EC* occurs when the following conditions are fulfilled:

**Condition2** [VariableDataPrototype](#page-228-1) called *DE3* must be greater than 3.

within a time interval of maximum 0.5 milliseconds.

ware component called *SW-C 1*.

//Condition 1

93 of 230

[TimingDescriptionEvent](#page-66-0)s. c*()*

[Numerical](#page-214-2). c*()*

allowed as operand of the functions mentioned above. c*()*

sketches the AUTOSAR software component model of this example.

( TIMEX\_occurs( /example/expression/E1 )

//Condition 2

//Condition 3

following appearance:

**<VFB-TIMING>**

...

...

**<FORMULA>**

&&

&&

94 of 230

**event EC**

**<AR-PACKAGE>**

**<ELEMENTS>**

|| TIMEX\_occurs( /example/expression/E2 ) )

&& TIMEX\_value( /example/expression/EC/DE3 ) > 3

the semantics constraint defined in [\[constr\\_4501\]](#page-91-0).

**<SHORT-NAME>**expression**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E1**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E2**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<AUTOSAR-VARIABLE-INSTANCE> <SHORT-NAME>**D3**</SHORT-NAME>**

**</AUTOSAR-VARIABLE-INSTANCE>**

EVENT-VARIABLE-DATA-PROTOTYPE"> /example/expression/E1</EVENT-REF>)

/example/expression/E1<EVENT-REF>))

— AUTOSAR CONFIDENTIAL —

-VARIABLE-DATA-PROTOTYPE">

**<SHORT-NAME>**EC**</SHORT-NAME> <OCCURRENCE-EXPRESSION>**

**<SHORT-NAME>**example**</SHORT-NAME>**

**<TIMING-DESCRIPTIONS>**

**<TD-EVENT-COMPLEX>**

**<VARIABLES>**

**</VARIABLES>**

&& abs( TIMEX\_timeSinceLastOccurrence( /example/expression/E1 ) -

TIMEX\_timeSinceLastOccurrence( /example/expression/E2 ) ) <= 0.0005

Due to the first condition the complex event *EC* can only occur when one of the atomic events *E1* or *E2* occurs at the point in time of evaluation. Thus, this expression satisfies

The corresponding AUTOSAR XML file fragment for the complex event *EC* has the

**Listing 5.1: AUTOSAR XML representation of the occurrence expression for the complex**

**<VARIABLE-INSTANCE-IREF>**...**</VARIABLE-INSTANCE-IREF>**

((TIMEX\_occurs(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">/example/expression/E1</EVENT-REF>) || TIMEX\_occurs(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">/example/expression/E2</EVENT-REF>))

TIMEX\_value(<VARIABLE-REF DEST="AUTOSAR-VARIABLE-INSTANCE ">/example/expression/EC/DE3 </VARIABLE-REF>) > 3

- TIMEX\_timeSinceLastOccurrence(<EVENT-REF DEST="TD-EVENT

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

abs(TIMEX\_timeSinceLastOccurrence(<EVENT-REF DEST="TD-

<= 0.0005)

**</TD-EVENT-COMPLEX> </TIMING-DESCRIPTIONS>**

*Class* **TDEventOccurrenceExpression**

**</OCCURRENCE-EXPRESSION>**

expression/SWC1**</COMPONENT-REF>**

Events::TDEventOccurrenceExpression

OccurrenceExpressionFormula.

*Attribute Type Mul. Kind Note*

*Class* «atpMixedString» **TDEventOccurrenceExpressionFormula**

Events::TDEventOccurrenceExpression

AUTOSAR Timing Extensions.

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[FormulaExpression](#page-210-1)*

[ArgumentInstance](#page-95-0)

argument [AutosarOperation](#page-95-0)

95 of 230

[ArgumentInstance](#page-95-0)

[ExpressionFormula](#page-94-1)

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/example/

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to specify a filter on the occurrences of TimingDescriptionEvents by means of a TDEvent

well as the temporal characteristics of the occurrences of arbitrary timing events.

mode [TimingModeInstance](#page-46-0) \* aggr An occurrence expression can reference an arbitrary

**Table 5.38: TDEventOccurrenceExpression**

timing event occurrences in correlation with specific variable and argument values.

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is an extension of the FormulaExpression for the AUTOSAR Timing Extensions.

Filter criteria can be variable and argument values, i.e. the timing event only occurs for specific values, as

<span id="page-94-1"></span>expression.

A TDEventOccurrenceExpressionFormula provides the means to express the temporal characteristics of

0..1 ref This is one particular argument value used in the

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

expression formula.

The formal definition of the extended functions (ExtUnaryFunctions) is described in detail in the

<span id="page-94-0"></span>\* aggr An occurrence expression can reference an arbitrary

be referenced in the expression.

the occurrence expression.

1 aggr This is the expression formula which is used to describe

\* aggr An occurrence expression can reference an arbitrary

number of OperationArgumentPrototypes in its expression. This association aggregates instance references to OperationArgumentPrototypes which can

number of TimingModeInstances in its expression. This association aggregates instance references to Mode Declaration which can be referenced in the expression.

number of VariableDataPrototpyes in its expression. This association aggregates instance references to Variable DataPrototypes which can be referenced in the

**</FORMULA>**

**</VFB-TIMING>**

*Base ARObject*

<span id="page-94-3"></span>argument [AutosarOperation](#page-95-0)

formula [TDEventOccurrence](#page-94-1)

<span id="page-94-2"></span>variable [AutosarVariable](#page-95-1)

[Instance](#page-95-1)

**</ELEMENTS> </AR-PACKAGE>**

4

event [TimingDescriptionEvent](#page-66-0) 0..1 ref This is one particular timing description event used in the

**Table 5.39: TDEventOccurrenceExpressionFormula**

mode [TimingModeInstance](#page-46-0) 0..1 ref This is one particular mode used in the expression

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This class represents a reference to a variable instance within AUTOSAR. This way it is possible to

variableInstance DataPrototype 1 iref This is the reference to the instanceRef definition.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This class represents a reference to an argument instance. This way it is possible to reference an

Events::TDEventOccurrenceExpression::InstanceRefsUsage

• an element inside of a composite variable provided via a PortPrototype

<span id="page-95-0"></span>**Table 5.40: AutosarVariableInstance**

Events::TDEventOccurrenceExpression::InstanceRefsUsage

• a variable provided via a PortPrototype as whole

expression formula.

<span id="page-95-1"></span>0..1 ref This is one particular variable value used in the expression formula.

formula.

reference a variable instance in the occurrence expression formula. The variable instance can target to

argument instance in the occurrence expression formula. The argument instance can target to one of the

• an element inside of a composite argument used in an operation of a PortPrototype with Client

• a whole argument used in an operation of a PortPrototype with ClientServerInterface

DataPrototype 1 iref This is the reference to the instanceRef definition.

**Table 5.41: AutosarOperationArgumentInstance**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* «atpMixedString» **TDEventOccurrenceExpressionFormula**

variable [AutosarVariable](#page-95-1)

[Instance](#page-95-1)

*Class* **AutosarVariableInstance**

one of the following variables:

*Class* **AutosarOperationArgumentInstance**

following arguments:

operation Argument Instance

96 of 230

ServerInterface *Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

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

97 of 230

+targetDataProtoype

AUTOSAR CP Release 4.4.0

AtpPrototype Composition:: SwComponentPrototype

> AtpBlueprintable AtpPrototype Components:: PortPrototype

+contextPortPrototype

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+contextComponent

0..\* {ordered, subsets atpContextElement}

«atpDerived» +base 1 {redefines atpBase}

> 1 {subsets atpContextElement}

ARElement AtpBlueprint AtpBlueprintable AtpType

> {redefines atpType}

Components:: SwComponentType

+type 1

«isOfType»

Identifiable

InstanceRefs::OperationArgumentInComponentInstanceRef

AtpPrototype

DataPrototypes::DataPrototype

1 {redefines atpTarget} AtpInstanceRef

PortInterface::ArgumentDataPrototype

+rootArgumentDataPrototype

0..\* {ordered, subsets atpContextElement}

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

**Figure 5.16: The required context information to reference an operation argument in-**

The occurrence expression language is based on the syntax of the formula language defined in the Generic Structure Template [\[5\]](#page-10-7). It extends the language by additional functions and additional references to model elements. In the following, the implications of the extensions to the syntax are presented based on the grammar definition.

Note: The grammar defined for the formula language is not part of the listing below. It presents only the timing specific extensions of the formula language and the enhanced

**Listing 5.2: AUTOSAR Occurrence Expression Language**

— AUTOSAR CONFIDENTIAL —

+ direction: ArgumentDirectionEnum

DataPrototypes:: ApplicationCompositeElementDataPrototype

+contextDataPrototype

<span id="page-97-0"></span>**5.6.2 Occurrence Expression Language Syntax**

AutosarOperationArgumentInstance

+operationArgumentInstance 1

+targetDataPrototype

DataPrototypes:: AutosarDataPrototype

**stance within AUTOSAR.**

functions and references.

98 of 230

AUTOSAR CP Release 4.4.0

AtpPrototype Composition:: SwComponentPrototype

> AtpBlueprintable AtpPrototype Components:: PortPrototype

AtpStructureElement Identifiable

PortInterface:: ClientServerOperation

«atpVariation»

+contextOperation

+argument \* {ordered}

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+contextPortPrototype

+contextComponent

0..\* {ordered, subsets atpContextElement}

1 {subsets atpContextElement}

1 {subsets atpContextElement}

0..1 {subsets atpContextElement}

ARElement AtpBlueprint AtpBlueprintable AtpType

> {redefines atpType}

Components:: SwComponentType

+type 1

«isOfType»

**ExtUnaryFuncName** : 'TIMEX\_value' |

;

<span id="page-98-0"></span>**5.6.3 Interpreting an Occurrence Expression**

filter or as a complex event.

[DataPrototype](#page-228-1). c*()*

99 of 230

<span id="page-98-1"></span>**5.6.3.1 Interpreting a Content Filter**

in time the atomic event occurs.

'TIMEX\_occurs' | 'TIMEX\_hasOccurred' |

'TIMEX\_modeActive'

'TIMEX\_timeSinceLastOccurrence' | 'TIMEX\_angleSinceLastOccurrence' |

Based on the specification mechanism described in the previous sections it is possible to use the occurrence expression formula to refine the timing specification to the intended precision. This section describes how such an occurrence expression has to be interpreted. The duty of the interpreter is to determine the occurrences of the [Tim](#page-66-0)[ingDescriptionEvent](#page-66-0) for which the occurrence expression is defined. This is done in two ways, depending on whether the occurrence expression is used as a content

In this case, the occurrence expression is defined for an atomic event. Only the unary timing function *TIMEX\_value(<reference to argument or variable>)* is allowed to be used for the content filter. On each occurrence of the atomic event the interpreter checks whether the content filter defined by the expression is fulfilled. This is done by

**AutosarVariableInstance** the value of the referenced variable is evaluated at the point

**AutosarOperationArgumentInstance** the value of the referenced argument is evalu-

<span id="page-98-3"></span>**[constr\_4552] Restricted usage of [AutosarVariableInstance](#page-95-1) for Content Filter** d If a content filter is defined for an atomic event then references to [Autosar-](#page-95-1)[VariableInstance](#page-95-1)s are only allowed if the atomic event is of type [TDEventVari](#page-69-2)[ableDataPrototype](#page-69-2). Only if such an atomic event occurs, the value of the variables can be evaluated. Thus, also the scope of the atomic event must be the same as the [AutosarVariableInstance](#page-95-1), meaning that they must point to the same [Variable-](#page-228-1)

<span id="page-98-2"></span>**[constr\_4503] Restricted usage of [AutosarOperationArgumentInstance](#page-95-0) for Content Filter** d If a content filter is defined for an atomic event then references to [AutosarOperationArgumentInstance](#page-95-0)s are only allowed if the atomic event is of type [TDEventOperation](#page-71-0). Only if such an atomic event occurs, the value of the operation arguments can be evaluated. Thus, also the scope of the atomic event must be the same as the [AutosarOperationArgumentInstance](#page-95-0), meaning that they must

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

evaluating the function *TIMEX\_value* based on its operand type:

ated at the point in time the atomic event occurs.

point to the same [ClientServerOperation](#page-205-0). Finally, references to an [Autosar-](#page-95-0)[OperationArgumentInstance](#page-95-0) with argument direction "out" are only allowed, if the atomic event of type [TDEventOperation](#page-71-0) refers either to the point in time when the operation call response has been sent (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-SENT) or to the point in time when the operation call response has been received (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-

In this case, the occurrence expression is defined for a complex event. All features of the occurrence expression language can be used for this expression type. At a specific point in time *t*, the interpreter evaluates the expression to determine if the complex

Considering the occurrence expression defined for the example given in Section [5.6.1,](#page-90-1) the interpreter "implements" a function *EC(t)* which returns TRUE, if the complex event

TIMEX\_timeSinceLastOccurrence( t, /example/expression/E2 ) ) <= 0.0005

Since the expression satisfies [\[constr\\_4501\]](#page-91-0), it must only be evaluated at occurrence times of *E1* or *E2*, because only then the complex event *EC* can occur and the expres-

As shown in the sketched trace in Figure [5.17](#page-100-0) the timing description events called *E1* and *E2* occur at different times. On the left hand side of this figure the two events occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E2* occurs. The result of the occurrence expression at this point in time, tevaluate respectively tE2, is TRUE. On the right hand side of this figure the two events do not occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E1* occurs. The result of the occurrence expression at this point in time,

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

&& abs( TIMEX\_timeSinceLastOccurrence( t, /example/expression/E1 ) -

RECEIVED). c*()*

event has occurred.

EC occurs at time *t*:

sion can return TRUE.

tevaluate respectively tE1, is FALSE.

EC(t) =

100 of 230

<span id="page-99-0"></span>**5.6.3.2 Interpreting a Complex Event**

( TIMEX\_occurs( t, /example/expression/E1 )

|| TIMEX\_occurs( t, /example/expression/E2 ) ) && TIMEX\_value( t, /example/expression/EC/DE3 ) > 3

<span id="page-100-0"></span>**Figure 5.17: Trace showing various occurrences of the timing description events** *E1* **and**

Based on the several functions provided by the occurrence expression language, the

• the value of a referenced [AutosarOperationArgumentInstance](#page-95-0) at time *t*.

• the occurrences of a referenced [TimingDescriptionEvent](#page-66-0) at time *t* and be-

• Model analysis and simulation: In a deterministic system environment, occurrences of [TimingDescriptionEvent](#page-66-0)s can be determined offline, for example the point in time a frame will be transmitted in the static segment of a FlexRay

• Target trace: The required information can be gathered from a running system by recording the points in time a [TimingDescriptionEvent](#page-66-0) has occurred. For example, an ECU trace for [TDEventSwcInternalBehavior](#page-76-0) may contain a marker for each point in time a [RunnableEntity](#page-217-0) is activated, started or ter-

If the interpreter has the required information as input, the different functions provided

• TIMEX\_value(t, <reference to an [AutosarVariableInstance](#page-95-1)>) returns the

• TIMEX\_value(t, <reference to an [AutosarOperationArgumentInstance](#page-95-0)>)

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

by the occurrence expression language can be interpreted as follows:

returns the operation argument value at time *t*.

• the value of a referenced [AutosarVariableInstance](#page-95-1) at time *t*.

*E2***, as well as the value of the variable** *DE3***.**

fore.

network.

minated.

101 of 230

variable value at time *t*.

interpreter requires the following information from the system:

There are different ways to gather the required information:

• TIMEX\_occurs(t, <reference to a [TimingDescriptionEvent](#page-66-0)>) returns TRUE (or 1) if the referenced event has occurred at time *t*, else it returns FALSE (or 0).

• TIMEX\_hasOccurred(t, <reference to a [TimingDescriptionEvent](#page-66-0)>) returns TRUE (or 1) if the referenced event has occurred *at least once* before or at time

• TIMEX\_timeSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-66-0)[Event](#page-66-0)>) returns the time difference between *t* and the point in time of the last

• TIMEX\_angleSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-66-0)[Event](#page-66-0)>) returns the angle difference between *t* and the point in time of the last

• TIMEX\_modeActive(t, <reference to a [TimingModeInstance](#page-46-0)>) returns TRUE (or 1) if the referenced mode is active at time *t*, else it returns FALSE (or 0).

<span id="page-101-1"></span>**[TPS\_TIMEX\_00002] Purpose of [TimingDescriptionEventChain](#page-102-0)** d The element [TimingDescriptionEventChain](#page-102-0) is used to specify a causal relationship between timing description events and their occurrences during the runtime of a system. c *[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00004,](#page-15-1) [RS\\_TIMEX\\_00005,](#page-15-2) [RS\\_TIMEX\\_00009\)](#page-16-7)*

A timing event chain describes a causal order for a set of functionally dependent timing events. Each event chain defines at least the relationship between two differing events, its *stimulus* and *response* [\[constr\\_4515\]](#page-102-1). This means that if the stimulus event occurs then the response event occurs after or in other words the response event follows if

> Identifiable TimingDescription

TimingDescriptionEventChain TimingDescriptionEvent

**Figure 6.1: TimingDescriptionEventChain**

— AUTOSAR CONFIDENTIAL —

+segment 1..\*

+response

+stimulus

1

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

1

occurrence of the referenced event. The unit of time is seconds.

occurrence of the referenced event. The unit of angle is degree.

<span id="page-101-0"></span>**6 Timing Description Event Chains**

and only if the stimulus event occurred before.

*t*.

102 of 230

*Class* **TimingDescriptionEventChain**

*segments*.

<span id="page-102-5"></span>segment [TimingDescriptionEvent](#page-102-0) [Chain](#page-102-0)

<span id="page-102-1"></span>**access**

103 of 230

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-20-0)*

*Note* An event chain describes the causal order for a set of functionally dependent timing events. Each event

<span id="page-102-4"></span>response [TimingDescriptionEvent](#page-66-0) 1 ref The response event representing the point in time where

<span id="page-102-3"></span>stimulus [TimingDescriptionEvent](#page-66-0) 1 ref The stimulus event representing the point in time where

**Table 6.1: TimingDescriptionEventChain**

Thus, by means of an event chain, the correlation between a stimulation of a system and its corresponding response can be explicitly described, and used as a formalized definition of the scope for timing constraints. This is important, because timing constraints refer to a specific part of the overall system's timing and need clear validity semantics. Figure [6.2](#page-102-2) shows an event chain "End-to-End Timing" describing the causal dependency between "Sensor" and "Actuator". The sequence of event chain segments shows the details of "End-to-End Timing" according to the AUTOSAR timing views.

<span id="page-102-2"></span>**Figure 6.2: Example of an end-to-end event chain between sensor sampling and actuator**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-102-0"></span>chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically decomposed into an arbitrary number of sub-chains, so called *event chain*

of sub-chains.

the event chain is terminated. **Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

the event chain is activated. **Tags:** xml.sequenceOffset=10

1..\* ref A composed event chain consists of an arbitrary number

**[constr\_4515] Specifying stimulus and response in [TimingDescription-](#page-102-0)[EventChain](#page-102-0)** d The references between [TimingDescriptionEventChain](#page-102-0) and [TimingDescriptionEvent](#page-66-0) playing the role [stimulus](#page-102-3) and [response](#page-102-4) shall not ref-

<span id="page-103-5"></span>**[constr\_4516] Specifying event chain segments** d If a [TimingDescription-](#page-102-0)[EventChain](#page-102-0) consists of further event chain segments then at least one sequence of event chain segments shall exists from the event chain's [stimulus](#page-102-3) to the [response](#page-102-4).

<span id="page-103-6"></span>**[constr\_4517] Referencing no further event chain segments** d If a [TimingDe](#page-102-0)[scriptionEventChain](#page-102-0) is not subdivided in further event chain segments, then the reference playing the role of [segment](#page-102-5) shall reference this [TimingDescription-](#page-102-0)[EventChain](#page-102-0). In other words, an event chain without any event chain segment shall

<span id="page-103-7"></span>**[constr\_4518] Specifying [stimulus](#page-102-3) event and [response](#page-102-4) event of first and last event chain segment** d The [stimulus](#page-102-3) event of the first event chain segment and the [response](#page-102-4) event of the last event chain segment shall reference the [stimulus](#page-102-3) and [response](#page-102-4) of the parent event chain the event chain segments directly belong to. c*()*

Table [6.2](#page-103-4) lists all allowed values of the attribute [category](#page-212-0) of the [TimingDescrip-](#page-102-0)

empty No specific semantics is imposed on the [TimingDescription-](#page-102-0)[EventChain](#page-102-0). It indicates the standard behavior. STANDARD No specific semantics is imposed on the [TimingDescription-](#page-102-0)[EventChain](#page-102-0). It indicates the standard behavior. [LET\\_INTERVAL](#page-103-1) The [TimingDescriptionEventChain](#page-102-0) plays the role of a LET

**Table 6.2: Categories of [TimingDescriptionEventChain](#page-102-0)**

<span id="page-103-0"></span>**[TPS\_TIMEX\_00057] Attribute [category](#page-212-0) used in context of [TimingDescrip](#page-102-0)[tionEventChain](#page-102-0) and LET** d The attribute [category](#page-212-0) is used to indicate that the timing description event chain plays the role of a LET interval. c*[\(RS\\_TIMEX\\_00022\)](#page-16-3)*

The value of the attribute [category](#page-212-0) of a [TimingDescriptionEventChain](#page-102-0) indicates that the timing description event chain plays the role of a LET interval. The value [LET\\_INTERVAL](#page-103-1) specifies that the timing description event chain plays the role of a

**[constr\_4560] [category](#page-212-0) of [TimingDescriptionEventChain](#page-102-0) shall not be extended** d In contrast to the general rule that [category](#page-212-0) can be extended by userspecific values it is not allowed to extend the meaning of the attribute [category](#page-212-0) of

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

interval. Any *implict* sender-receiver communication of executable entities mapped to the LET interval follow the LET se-

<span id="page-103-4"></span>[tionEventChain](#page-102-0) and describes the corresponding semantics.

mantics.

<span id="page-103-3"></span>meta-class [TimingDescriptionEventChain](#page-102-0). c*()*

*Category Description*

erence the same [TimingDescriptionEvent](#page-66-0). c*()*

c*()*

reference itself. c*()*

<span id="page-103-2"></span><span id="page-103-1"></span>LET interval.

104 of 230

**[constr\_4557] Usage of the category value [LET\\_INTERVAL](#page-103-1) in [TimingDescrip](#page-102-0)[tionEventChain](#page-102-0)** d The value [LET\\_INTERVAL](#page-103-1) of the attribute [category](#page-212-0) of a [Tim](#page-102-0)[ingDescriptionEventChain](#page-102-0) shall be set if and only if the timing description event chain references 1) a timing description event playing the role stimulus and the value of the [category](#page-212-0) of this referenced [TimingDescriptionEvent](#page-66-0) is set to [LET\\_RELEASE](#page-66-2); and 2) a timing description event playing the role response and the value of the [category](#page-212-0) of this referenced [TimingDescriptionEvent](#page-66-0) is set to

The following subsections describe how to structure event chains for systems. Depending on the pre-conditions two different approaches can be distinguished: top-down

The decomposition respectively composition of event chains can be performed according to the software component hierarchy, but does not necessarily have to follow this hierarchy. The primary purpose is to increase respectively decrease granularity of the

Note that event chains are used in all AUTOSAR timing views and any composition and decomposition of event chains can be done across various AUTOSAR timing views.

In a first step the time critical path in the system is identified. This means that a causal relationship between a stimulus event and response event is described by an event chain. For this event chain a timing constraint is specified describing the time budget. The second step is to decompose this event chain into event chain segments which

Since event chain segments are event chains as well, these event chain segments can

Figure [6.3](#page-106-2) shows a time critical path between the event "requesting the brake pedal position" (*Stimulus*) and the event "making available the determined vehicle speed" (*Response*). This event chain (*EC*) is subject to a timing constraint, namely a [Laten](#page-129-0)[cyTimingConstraint](#page-129-0), and is budgeted accordingly. For example, the time budget

In subsequent steps of the development and with deeper knowledge about the system's dynamics, this event chain and its time budget can be split across the system's components. This results in the event chain segments *EC1*, *EC2* and *EC3* and their appropriate time budgets. The sum of these time budgets must not exceed the given

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

implies that the given time budget gets split — decomposed —, too.

for the event chain *EC* is constrained by a maximum latency of 2 ms.

[LET\\_TERMINATE](#page-66-3). c*()*

<span id="page-104-0"></span>**6.1 Approach**

timing descriptions.

<span id="page-104-1"></span>**6.1.1 Decomposition**

time budget of 2 ms.

105 of 230

be subject to further decomposition.

(decomposition) and bottom-up (composition).

In the first step the system is build up based on available software components including timing descriptions. In the second step available event chains are connected with each other. This results in a sequence of event chains where the response event of one event chain plays the role of the stimulus event of the subsequent event chain. In the third step, a high-level event chain is specified based on a sequence of available event chains which play the role of event chain *segments*. For this high-level event chain a time budget must be specified. Finally, the aggregated time budget needs to be assessed if acceptable which means that the aggregated time budget must be equal

Figure [6.3](#page-106-2) shows the connected event chains *EC1*, *EC2* and *EC3*. For each event chain a time budget, using a [LatencyTimingConstraint](#page-129-0), is specified: The time budget of event chain *EC1* is 0.5 ms, of event chain *EC2* is 0.6 ms and of event chain *EC3* is 0.7 ms. The high-level event chain *EC* is a composition of the event chains *EC1*, *EC2* and *EC3*. The stimulus event of the high-level event chain is the event "requesting the brake pedal position" (*Stimulus*) and the response event of the high-level event chain is the event "making available the determined vehicle speed" (*Response*). Eventually, a time budget is assigned to the high-level event chain using a [Latency-](#page-129-0)[TimingConstraint](#page-129-0), for example 2 ms. This value is consistent with the aggregated

time budget of the event chain segments (0.5 ms + 0.6 ms + 0.7 ms = 1.8 ms).

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

or less than the time budget of the high-level event chain.

<span id="page-105-0"></span>**6.1.2 Composition**

106 of 230

<span id="page-106-2"></span>**Figure 6.3: Example of a composed and decomposed event chain**

A sequence or hierarchy of event chains can form complex structures. However, if one of the aforementioned approaches is correctly followed then there is only a handful of patterns applicable. These patterns are introduced in the following with a simple

The most frequently used pattern is the sequence of events. Such a sequence de-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

scribes a succession of causally related events without an alternative path.

<span id="page-106-0"></span>**6.2 Patterns**

<span id="page-106-1"></span>**6.2.1 Sequence**

example.

107 of 230

<span id="page-107-1"></span>**Figure 6.4: Example of the "Sequence" pattern**

An example for this pattern is depicted in Figure [6.4.](#page-107-1) The event chains *EC1* through *EC3* define a causal relationship of events observed at a port of the software component called *Brake Pedal* and a port of the software component called *Vehicle Speed*

The "Fork" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [6.5,](#page-108-2) which shows a path that forks because the SW-C *Brake Controller* calculates the brake force value for each wheel (*EC5* through

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

common stimulus event and different response events.

*Determination*.

<span id="page-107-0"></span>**6.2.2 Fork**

*EC8*).

108 of 230

<span id="page-108-2"></span>**Figure 6.5: Example of the "Fork" and "Join" pattern**

The "Join" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [6.5](#page-108-2) which shows a path that joins because the SW-C *Vehicle Speed Determination* aggregates the wheel speed values from individual

The "Alternative" pattern describes the constellation where more than one path between a stimulus and response event exists. This implies that at least one "Fork" is

The pattern is illustrated in Figure [6.6](#page-109-1) which shows that an event observed at a required port of the SW-C *Motion Arbiter* leads to an occurrence of an event either at the required port called *Deceleration* of the SW-C *Brake Controller*, or at the required port called *Acceleration* of the SW-C *Engine*. These alternative causal relationships are described by the event chains *EC2* and *EC4* in this figure. In either case, the deceleration or acceleration of the vehicle leads to the occurrence of an event at the provided port called *Vehicle Speed* of the SW-C *Vehicle Speed Determination* reporting the vehicle's speed. These alternative causal relationships are described by the event chains *EC3* and *EC5* which both reference the same response event. To fulfill the overall event

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

chain, only one of the alternative paths must have been occurred.

common response event and different stimulus events.

<span id="page-108-0"></span>**6.2.3 Join**

wheels (*EC13* through *EC16*).

followed by at least one "Join".

<span id="page-108-1"></span>**6.2.4 Alternative**

109 of 230

<span id="page-109-1"></span>**Figure 6.6: Example of the "Alternative" pattern**

The "Cycle" pattern describes the constellation where a path from the response event

The pattern is illustrated in Figure [6.7](#page-110-1) which shows three event chains *EC8*, *EC12* and *EC17* forming a cycle. The stimulus event of event chain *EC8* is the response event of event chain *EC17*; and the response event of event chain *EC12* is the stimulus event of event chain *EC17*. Event chain *EC8* and *EC12* reference the same event in different roles, namely response event from event chain *EC8* perspective and stimulus event

Note that an event chain referencing the same event for its stimulus and its response is forbidden according to the constraint [\[constr\\_4515\]](#page-102-1). As a consequence a cycle con-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

of an event chain leads to the stimulus of this event chain.

from the event chain *EC12* perspective.

sists of at least two event chains.

<span id="page-109-0"></span>**6.2.5 Cycle**

110 of 230

<span id="page-110-1"></span>**Figure 6.7: Example of the "Cycle" pattern**

Timing constraints can be applied either on Timing Description Events, on Timing Description Event Chains, or on an ordered list of Executable Entities. Applied to Timing Description Events a Timing Constraint classifies a single event or a group of events with a temporal restriction, for example a period, a latency or a time interval considered as synchronous. Also the direction has to be considered, which means in the semantics of the constraint it matters whether an event source (forward semantics) or an event sink (backward semantics) is considered. Applied to Timing Description Event Chains a condition or property for this event chain is set. As the event chain has a semantic of a directed acyclic graph, the direction is obvious, but it matters whether a single event chain or a group of event chains are constraint. Applied to an ordered list of Executable Entities, a Timing Constraint is a property, which means either the execution order or

Mentioned in context of a requirement specification, Timing Constraints can be used as functional requirements and therefore can be tested. For usage in context of a performance specification, Timing Constraints can be used as system properties or timing guarantees. The following table gives an overview over scope and usage of the

Event Triggering [TimingDescriptionEvent](#page-66-0) Specification of an activation

— AUTOSAR CONFIDENTIAL —

Model

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

different types of Timing Constraints described in the following chapters:

*Constraint Imposed on Use Case*

<span id="page-110-0"></span>**7 Timing Constraints**

an execution time.

111 of 230

Latency Timing [TimingDescriptionEventChain](#page-102-0) End-to-End path latency (in

**Table 7.1: Constraints**

<span id="page-111-1"></span>**[TPS\_TIMEX\_00003] [EventTriggeringConstraint](#page-112-2) specifies occurrence behavior respectively model** d The element [EventTriggeringConstraint](#page-112-2) is used to specify the particular occurrences of a given timing description event. c *[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00006,](#page-15-4) [RS\\_TIMEX\\_00008\)](#page-16-8)*

EventTriggeringConstraint

Identifiable Traceable TimingConstraint:: TimingConstraint

PeriodicEventTriggering SporadicEventTriggering ConcretePatternEventTriggering ArbitraryEventTriggering

**Figure 7.1: The different types of event triggerings**

— AUTOSAR CONFIDENTIAL —

<span id="page-111-2"></span>BurstPatternEventTriggering

AUTOSAR offers five basic types of event triggering as depicted in Figure [7.1.](#page-111-2)

[TimingDescriptionEvent](#page-66-0) Restriction

Age [TimingDescriptionEvent](#page-66-0) Restriction

Offset Timing [TimingDescriptionEvent](#page-66-0) Restriction Execution Order [ExecutableEntity](#page-208-1) Restriction Execution Time [ExecutableEntity](#page-208-1) Restriction

Synchronization Tim-

Synchronization Tim-

<span id="page-111-0"></span>**7.1 EventTriggeringConstraint**

ing

ing

112 of 230

AUTOSAR CP Release 4.4.0

reaction or max age seman-

TimingDescription TimingDescription:: TimingDescriptionEvent

+event 1

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

joins of event chains

tics)

[TimingDescriptionEventChain](#page-102-0) Restrictions for forks and

*Class EventTriggeringConstraint* (abstract)

<span id="page-112-0"></span>**7.1.1 PeriodicEventTriggering**

*Class* **PeriodicEventTriggering**

*[RS\\_TIMEX\\_00015\)](#page-16-9)*

minimumInter ArrivalTime

113 of 230

*Note* Describes the occurrence behavior of the referenced timing event.

[Triggering,](#page-112-3) [SporadicEventTriggering](#page-117-2) *Attribute Type Mul. Kind Note*

> + cseCode: CseCodeType + cseCodeFactor: Integer

given by the period attribute.

*Attribute Type Mul. Kind Note*

*[Constraint](#page-21-2)*, *[Traceable](#page-227-0)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

modeler as an assumption or as a requirement about the occurrence of the event.

*Subclasses* [ArbitraryEventTriggering,](#page-125-2) [BurstPatternEventTriggering,](#page-122-0) [ConcretePatternEventTriggering,](#page-119-0) [PeriodicEvent](#page-112-3)

**Table 7.2: EventTriggeringConstraint**

<span id="page-112-1"></span>**[TPS\_TIMEX\_00010] [PeriodicEventTriggering](#page-112-3) specifies periodic occurrences of events** d The element [PeriodicEventTriggering](#page-112-3) is used to specify the characteristics of a timing description event which occurs periodic. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00006,](#page-15-4) [RS\\_TIMEX\\_00008,](#page-16-8)*

EventTriggeringConstraint::PeriodicEventTriggering

MultidimensionalTime::MultidimensionalTime

<span id="page-112-3"></span>**Figure 7.2: PeriodicEventTriggering**

Additionally, it is possible to soften the strictness of the periodic occurrence behavior by specifying a jitter,

<span id="page-112-5"></span>MultidimensionalTime 1 aggr The minimum time distance between two consecutive

**Tags:** xml.sequenceOffset=20

occurrences of the associated event. **Tags:** xml.sequenceOffset=10

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The PeriodicEventTriggering describes the behavior of an event with a strict periodic occurrence pattern,

<span id="page-112-4"></span>jitter MultidimensionalTime 1 aggr The maximum jitter of the periodic event occurrence.

5

— AUTOSAR CONFIDENTIAL —

so that there can be a deviation from the period up to the size of the jitter. *Base ARObject*, *[EventTriggeringConstraint](#page-112-2)*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-21-2)*

+period 1 +jitter 1 +minimumInterArrivalTime 1

EventTriggeringConstraint

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-21-2)*, *[Traceable](#page-227-0)*

event [TimingDescriptionEvent](#page-66-0) 1 ref The referenced timing event

<span id="page-112-2"></span>The occurrence behavior can only be determined when a mapping from the timing events to the implementation can be obtained. However, such an occurrence behavior can also be described by the

4

**Table 7.3: PeriodicEventTriggering**

**Period** This parameter [period](#page-113-0) specifies the periodic distance between subsequent

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-112-5) speci-

<span id="page-113-1"></span>**[constr\_4543] Maximum value of the parameter [minimumInterArrivalTime](#page-112-5)** d The value of the parameter [minimumInterArrivalTime](#page-112-5) shall be less than or equal

Let t<sup>n</sup> be the point-in-time of the n-th occurrence of the event. A Periodic Event Triggering Constraint is satisfied if, and only if at least one reference point-in-time treference exists such that for every occurrence of the event at t<sup>n</sup> the following holds true: treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter and for all of those event occurrences the minimum distance shall be less than or equal to [mini-](#page-112-5)

∃treference | ∀n : treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter

of [jitter](#page-112-4) is greater than or equal the value of the parameter [period](#page-113-0).

Figure [7.3](#page-114-1) illustrates the parameters of the [PeriodicEventTriggering](#page-112-3). The upper part of this figure shows the case that the value of [jitter](#page-112-4) is less than the value of the parameter [period](#page-113-0); whereas the lower part of this figure shows the case that the value

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

fies the minimum distance between subsequent occurrences of the event. Note, that if the value of the parameter [minimumInterArrivalTime](#page-112-5) is less than the value of the parameter [period](#page-113-0) minus the value of the parameter [jitter](#page-112-4), then the parameter [minimumInterArrivalTime](#page-112-5) has no effect on the properties of

**Jitter** This parameter [jitter](#page-112-4) specifies the maximum deviation from the period.

**Tags:** xml.sequenceOffset=30

<span id="page-113-0"></span>period MultidimensionalTime 1 aggr The period of the event occurrence.

The Periodic Event Triggering is characterized by the following parameters:

The listed parameters are required ones and are described in the following.

*Class* **PeriodicEventTriggering**

• Minimum Inter-Arrival Time

occurrences of the event.

the value of the parameter [period](#page-113-0). c*()*

[mumInterArrivalTime](#page-112-5).

114 of 230

the periodic event triggering constraints.

AND ∀n : tn+1 − t<sup>n</sup> ≤ minimumInterArrivalT ime

• Period

• Jitter

<span id="page-114-1"></span>**Figure 7.3: Parameters characterizing the Periodic Event Triggering**

A Periodic Event Triggering Constraint is specified with the following parameters: [pe](#page-113-0)[riod](#page-113-0) is six milliseconds (6ms) and [jitter](#page-112-4) is two milliseconds (2ms). In other words, one imposes a timing constraint on an event to occur every six milliseconds and specifies that a deviation of two milliseconds is tolerable. In addition, it is assumed that the [minimumInterArrivalTime](#page-112-5) is one millisecond (1ms) and therefore has no impact on the timing of the event's occurrences. This timing constraint is shown in Figure [7.4.](#page-114-2) The repeating gray-colored rectangles in this figure indicate the time intervals during which the event may occur; in other words it marks the subsequent time intervals the

<span id="page-114-2"></span>**Figure 7.4: Example of a Periodic Event Triggering Constraint**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-114-0"></span>**7.1.1.1 Examples**

event is expected to occur.

115 of 230

The following figures show various event occurrences recorded during the observation of a system subject to analysis. The time interval for the observation is given by tend−observation−tstart−observation. In the given example the system is observed for a period

The subsequent event occurrences shown in Figure [7.5](#page-115-0) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-113-0) and

<span id="page-115-0"></span>**Figure 7.5: Event occurrences satisfying the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [7.6](#page-115-1) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-113-0) and [jitter](#page-112-4). In contrast to the example shown in Figure [7.5](#page-115-0) the reference point-in-time is

<span id="page-115-1"></span>**Figure 7.6: Event occurrences satisfying the given Period Event Triggering Constraint shown in the example at the beginning of this subsection, but with another reference**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**shown in the example at the beginning of this subsection.**

of 33.6 milliseconds.

[jitter](#page-112-4).

another one.

**point-in-time** treference**.**

116 of 230

The subsequent event occurrences shown in Figure [7.7](#page-116-0) violate the given periodic event triggering constraint, because the fifth occurrence of the event does not happen in its corresponding time interval given by [period](#page-113-0) and [jitter](#page-112-4). In other words, there does not exist a reference point-in-time that ensures that all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-113-0) and [jitter](#page-112-4). And this results in a violation of the parameters [period](#page-113-0)

<span id="page-116-0"></span>**Figure 7.7: Event occurrences violating the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [7.8](#page-116-1) violate the given periodic event triggering constraint, because the fourth occurrence of the event does not happen in its corresponding time interval given by [period](#page-113-0) and [jitter](#page-112-4). In other words, the fourth occurrence of the event happens in the time interval the fifth occurrence of the event

<span id="page-116-1"></span>**Figure 7.8: Event occurrences satisfying the given Period Event Triggering Constraint**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**shown in the example at the beginning of this subsection.**

happens and therefore violates the specified [jitter](#page-112-4).

**shown in the example at the beginning of this subsection.**

and [jitter](#page-112-4).

117 of 230

EventTriggeringConstraint

Jitter=max |nthPeriod - standardPeriod|

occurrences of the associated event. **Tags:** xml.sequenceOffset=20

occurrences of the associated event. **Tags:** xml.sequenceOffset=10

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

<span id="page-117-3"></span>MultidimensionalTime 1 aggr The maximum time distance between two consecutive

<span id="page-117-4"></span>MultidimensionalTime 1 aggr The minimum time distance between two consecutive

<span id="page-117-0"></span>**7.1.2 SporadicEventTriggering**

+ cseCode: CseCodeType + cseCodeFactor: Integer

*Class* **SporadicEventTriggering**

• Minimum Inter-Arrival Time

maximumInter ArrivalTime

minimumInter ArrivalTime

118 of 230

*[Constraint](#page-21-2)*, *[Traceable](#page-227-0)*

*Attribute Type Mul. Kind Note*

<span id="page-117-1"></span>**[TPS\_TIMEX\_00011] [SporadicEventTriggering](#page-117-2) specifies sporadic occurrences of events** d The element [SporadicEventTriggering](#page-117-2) is used to specify the characteristics of a timing description event which occurs sporadic. c *[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00006,](#page-15-4) [RS\\_TIMEX\\_00008\)](#page-16-8)*

EventTriggeringConstraint::SporadicEventTriggering

MultidimensionalTime::MultidimensionalTime

<span id="page-117-2"></span>**Figure 7.9: SporadicEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The SporadicEventTriggering describes the behavior of an event which occurs occasionally or singly. *Base ARObject*, *[EventTriggeringConstraint](#page-112-2)*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-21-2)*

<span id="page-117-6"></span>jitter MultidimensionalTime 0..1 aggr The maximum jitter of the sporadic event occurrence.

**Table 7.4: SporadicEventTriggering**

This is a generalization of the periodic event triggering described in subsection [7.1.1.](#page-112-0) The difference is that the event can, but not necessarily must occur. For this reason, there is one additional parameter required for the specification of the [Spo](#page-117-2)[radicEventTriggering](#page-117-2), namely the [maximumInterArrivalTime](#page-117-3), which spec-

— AUTOSAR CONFIDENTIAL —

<span id="page-117-5"></span>period MultidimensionalTime 0..1 aggr The period of the event occurrence.

ifies the largest possible time distance between two event occurrences.

The Sporadic Event Triggering is characterized by the following parameters:

+jitter 0..1 +minimumInterArrivalTime 1 +maximumInterArrivalTime 1 +period 0..1

• Maximum Inter-Arrival Time

eters of the [SporadicEventTriggering](#page-117-2).

sequent occurrences of the event.

<span id="page-118-0"></span>**7.1.3 ConcretePatternEventTriggering**

This describes events which occur following a known pattern.

*[RS\\_TIMEX\\_00008\)](#page-16-8)*

119 of 230

The first two parameters are required ones and the last two parameters are optional. These parameters are described in the following and Figure [7.10](#page-118-2) illustrates the param-

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-117-4) specifies the minimum distance between subsequent occurrences of the event.

**Maximum Inter-Arrival Time** This parameter [maximumInterArrivalTime](#page-117-3) specifies the maximum distance between subsequent occurrences of the event.

**Period** This optional parameter [period](#page-117-5) specifies the periodic distance between sub-

**Jitter** This optional parameter [jitter](#page-117-6) specifies the maximum deviation from the pe-

<span id="page-118-2"></span>**Figure 7.10: Parameters characterizing the Sporadic Event Triggering**

<span id="page-118-1"></span>**[TPS\_TIMEX\_00012] [ConcretePatternEventTriggering](#page-119-0) specifies concrete pattern of occurrences of events** d The element [ConcretePatternEventTrig](#page-119-0)[gering](#page-119-0) is used to specify the characteristics of a timing description event which occurs as a concrete pattern. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00006,](#page-15-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

• Period

• Jitter

riod.

EventTriggeringConstraint

ConcretePatternEventTriggering

<span id="page-119-0"></span>MultidimensionalTime

**Figure 7.11: ConcretePatternEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The ConcretePatternEventTriggering describes the behavior of an event, which occurs following a

*Base ARObject*, *[EventTriggeringConstraint](#page-112-2)*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-21-2)*

<span id="page-119-2"></span>offset MultidimensionalTime 1..\* aggr The offset for each occurrence of the event in the

<span id="page-119-4"></span>patternJitter MultidimensionalTime 0..1 aggr The optional parameter "Pattern Jitter" specifies the

<span id="page-119-3"></span>patternPeriod MultidimensionalTime 0..1 aggr The optional parameter "Pattern Period" specifies the

**Table 7.5: ConcretePatternEventTriggering**

The Concrete Pattern Event Triggering is characterized by the following parameters:

The first two parameters are required ones, whereas the two last parameters are optional. The parameters are described in the following and are illustrated in Figure [7.12](#page-120-0)

**Pattern Length** This parameter [patternLength](#page-119-1) specifies the time interval the pat-

— AUTOSAR CONFIDENTIAL —

<span id="page-119-1"></span>patternLength MultidimensionalTime 1 aggr The length of the observed time interval.

specified time interval.

Period".

**Tags:** xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=10 xml.typeElement=false

**Tags:** xml.sequenceOffset=20

deviation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter "Pattern

time distance between the beginnings of subsequent

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

repetitions of the given concrete pattern.

+offset 1..\* +patternLength 1 +patternPeriod 0..1 +patternJitter 0..1

+ cseCode: CseCodeType + cseCodeFactor: Integer

*Class* **ConcretePatternEventTriggering**

precisely known pattern.

*Attribute Type Mul. Kind Note*

*[Constraint](#page-21-2)*, *[Traceable](#page-227-0)*

• Pattern Length

• Pattern Period

• Pattern Jitter

tern occurs in.

• Offset

and Figure [7.13.](#page-121-2)

120 of 230

**Offset** This parameter [offset](#page-119-2) specifies a list of point-in-times in the time interval

**Pattern Period** This optional parameter [patternPeriod](#page-119-3) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-119-4) specifies the maximum devi-

The constraints listed below apply to the [ConcretePatternEventTriggering](#page-119-0) and

**[constr\_4519] Specifying [patternLength](#page-119-1)** d The [patternLength](#page-119-1) shall be speci-

<span id="page-120-2"></span>**[constr\_4544] Specifying [patternLength](#page-119-1), [patternJitter](#page-119-4) and [patternPe](#page-119-3)[riod](#page-119-3)** d The pattern length, pattern jitter and pattern period shall be specified such that the following holds: [patternLength](#page-119-1) + [patternJitter](#page-119-4) < [patternPeriod](#page-119-3). c

<span id="page-120-0"></span>**Figure 7.12: Parameters characterizing the Concrete Pattern Event Triggering**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

fied such that the following holds: 0 ≤ max([offset](#page-119-2)) ≤ [patternLength](#page-119-1). c*()*

<span id="page-120-1"></span>shall be considered when using this event triggering constraint.

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-119-3)

given by the parameter [patternLength](#page-119-1) at which the event occurs.

[riod](#page-119-3).

*()*

121 of 230

<span id="page-121-2"></span>**Figure 7.13: Parameters characterizing the Concrete Pattern Event Triggering when pe-**

<span id="page-121-1"></span>**[TPS\_TIMEX\_00013] [BurstPatternEventTriggering](#page-122-0) specifies burst of occurrences of events** d The element [BurstPatternEventTriggering](#page-122-0) is used to specify the characteristics of a timing description event which occurs as a burst. c *[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00006,](#page-15-4) [RS\\_TIMEX\\_00008\)](#page-16-8)*

The purpose of the [BurstPatternEventTriggering](#page-122-0) is to describe a burst of occurrences of one and the same event. The Burst Pattern Event Triggering is characterized

The first three parameters are required ones, whereas the last three parameters are

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**riodically being repeated**

by the following parameters:

• Minimum Inter Arrival Time

• Maximum Number of Occurrences

• Minimum Number of Occurrences

• Pattern Length

• Pattern Period

• Pattern Jitter

optional.

122 of 230

<span id="page-121-0"></span>**7.1.4 BurstPatternEventTriggering**

EventTriggeringConstraint

EventTriggeringConstraint::BurstPatternEventTriggering

MultidimensionalTime::MultidimensionalTime

<span id="page-122-0"></span>**Figure 7.14: BurstPatternEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* A BurstPatternEventTriggering describes the maximum number of occurrences of the same event in a

*Base ARObject*, *[EventTriggeringConstraint](#page-112-2)*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-21-2)*

<span id="page-122-6"></span>patternJitter MultidimensionalTime 0..1 aggr The optional parameter "Pattern Jitter" specifies the

<span id="page-122-1"></span>patternLength MultidimensionalTime 1 aggr The parameter "Pattern Length" specifies the duration of

<span id="page-122-5"></span>patternPeriod MultidimensionalTime 0..1 aggr The optional parameter "Pattern Period" specifies the

**Table 7.6: BurstPatternEventTriggering**

The parameters are described in the following and are illustrated in Figure [7.15](#page-124-0) and

**Pattern Length** This parameter [patternLength](#page-122-1) specifies the duration of the time

— AUTOSAR CONFIDENTIAL —

interval within which the event repeatedly occurs. The event occurs at arbitrary

<span id="page-122-3"></span>PositiveInteger 1 attr The maximum number of event occurrences within the

<span id="page-122-4"></span>PositiveInteger 0..1 attr The minimum number of event occurrences within the

<span id="page-122-2"></span>MultidimensionalTime 1 aggr The parameter "Minimum Inter-Arrival Time" specifies the

Period".

given time interval.

given time interval.

given time interval.

**Tags:** xml.sequenceOffset=10

the event within the given time interval.

repetitions of the given burst pattern.

minimum distance between subsequent occurrences of

deviation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter "Pattern

the time interval within which the event repeatedly occurs. The event occurs at arbitrary points in time within the

time distance between the beginnings of subsequent

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

This is typically used to model a worst case activation scenario.

+patternLength 1 +minimumInterArrivalTime 1 +patternPeriod 0..1 +patternJitter 0..1

+ maxNumberOfOccurrences: PositiveInteger + minNumberOfOccurrences: PositiveInteger [0..1]

+ cseCode: CseCodeType + cseCodeFactor: Integer

*Class* **BurstPatternEventTriggering**

maxNumberOf Occurrences

minNumberOf Occurrences

minimumInter ArrivalTime

Figure [7.16.](#page-124-1)

123 of 230

given time interval.

*[Constraint](#page-21-2)*, *[Traceable](#page-227-0)*

*Attribute Type Mul. Kind Note*

points in time within the given time interval.

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-122-2) speci-

**Maximum Number of Occurrences** This parameter [maxNumberOfOccurrences](#page-122-3)

**Minimum Number of Occurrences** This optional parameter [minNumberOfOccur-](#page-122-4)

**Pattern Period** This optional parameter [patternPeriod](#page-122-5) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-122-6) specifies the maximum devi-

The constraints listed below apply to the [BurstPatternEventTriggering](#page-122-0) and shall

**[constr\_4505] Specifying minimum and maximum number of occurrences** d The minimum and maximum number of occurrences shall be specified such that the following holds: 0 ≤ [minNumberOfOccurrences](#page-122-4) ≤ [maxNumberOfOccurrences](#page-122-3). c

**[constr\_4506] Specifying minimum inter-arrival time and pattern length** d The minimum inter-arrival time and pattern length shall be specified such that the following

**[constr\_4507] Specifying pattern length, pattern jitter and patter period** d The pattern length, pattern jitter and pattern period shall be specified such that the following

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-123-0"></span>be considered when using this event triggering constraint.

<span id="page-123-2"></span>holds: 0 < [minimumInterArrivalTime](#page-122-2) ≤ [patternLength](#page-122-1). c*()*

holds: [patternLength](#page-122-1) + [patternJitter](#page-122-6) < [patternPeriod](#page-122-5). c*()*

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-122-5)

[rences](#page-122-4) specifies the minimum number of times the event occurs within the given time interval. In other words, this parameter specifies the least number of times the event occurs in the given time interval. The value zero (0) for this parameter

the given time interval.

[maxNumberOfOccurrences](#page-122-3).

is permitted.

[riod](#page-122-5).

<span id="page-123-1"></span>*()*

124 of 230

fies the minimum distance between subsequent occurrences of the event within

specifies the maximum number of times the event can occur within the time interval. In other words, the event may never occur or any number of times between one (1) and the specified maximum number of occurrences. If the parameter [minNumberOfOccurrences](#page-122-4) is specified then the event occurs at least the number of times specified by [minNumberOfOccurrences](#page-122-4) and at maximum by

<span id="page-124-0"></span>**Figure 7.15: Parameters characterizing the Burst Pattern Event Triggering**

<span id="page-124-1"></span>**Figure 7.16: Parameters characterizing the Burst Pattern Event Triggering when periodi-**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**cally being repeated**

125 of 230

<span id="page-125-0"></span>**7.1.5 ArbitraryEventTriggering**

<span id="page-125-1"></span>**[TPS\_TIMEX\_00014] [ArbitraryEventTriggering](#page-125-2) specifies arbitrary occurrences of an event** d The element [ArbitraryEventTriggering](#page-125-2) is used to specify the characteristics of a timing description event which occurs arbitrary. c *[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00006,](#page-15-4) [RS\\_TIMEX\\_00008\)](#page-16-8)*

MultidimensionalTime::MultidimensionalTime

The primary purpose of this event triggering is to abstract event occurrences captured by data acquisition

MultidimensionalTime 1..\* aggr The nth array element describes the maximum distance

MultidimensionalTime 1..\* aggr The nth array element describes the minimum distance

5

— AUTOSAR CONFIDENTIAL —

occurrences.

occurrences.

**Tags:** xml.sequenceOffset=30

for the minimumDistance. **Tags:** xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=20 xml.typeElement=false

for the maximumDistance.

that can be observed for a sample of n+1 event

that can be observed for a sample of n+1 event

This is an array with an identical number of elements as

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

5

This is an array with an identical number of elements as

+confidenceInterval

0..\*

+minimumDistance 1..\* +lowerBound 1 +upperBound 1

<span id="page-125-2"></span>**Figure 7.17: ArbitraryEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The ArbitraryEventTriggering describes that an event occurs occasionally, singly, irregularly or randomly.

tools (background debugger, trace analyzer, etc.) during system runtime. *Base ARObject*, *[EventTriggeringConstraint](#page-112-2)*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-21-2)*

[ConfidenceInterval](#page-126-0) \* aggr List of confidence intervals.

This describes the occasional occurrence of a timing event.

EventTriggeringConstraint::ArbitraryEventTriggering

+ cseCode: CseCodeType + cseCodeFactor: Integer

*Class* **ArbitraryEventTriggering**

confidence Interval

<span id="page-125-4"></span>maximum Distance

<span id="page-125-3"></span>minimum Distance

126 of 230

*[Constraint](#page-21-2)*, *[Traceable](#page-227-0)*

*Attribute Type Mul. Kind Note*

EventTriggeringConstraint

+maximumDistance 1..\*

AUTOSAR CP Release 4.4.0

EventTriggeringConstraint:: ConfidenceInterval

+ propability: Float

4

**Tags:** xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=10 xml.typeElement=false

consecutive event occurrences.

consecutive event occurrences.

of the confidence interval.

4

<span id="page-126-0"></span>**Table 7.7: ArbitraryEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* Additionally to the list of measured distances of event occurrences, a confidence interval can be specified for the expected distance of two consecutive event occurrences with a given probability.

lowerBound MultidimensionalTime 1 aggr The lower bound of the expected distance of two

upperBound MultidimensionalTime 1 aggr The upper bound of the expected distance of two

The Arbitrary Event Triggering is characterized by the following parameters:

illustrates the parameters of the [ArbitraryEventTriggering](#page-125-2).

propability [Float](#page-210-2) 1 attr The probability for the measured lower and upper bound

**Table 7.8: ConfidenceInterval**

In contrast to the [ConcretePatternEventTriggering](#page-119-0), this event triggering is not as strict to the occurrence of an event, but generally describes event occurrences.

These parameters are required ones and are described in the following. Figure [7.18](#page-127-2)

**Minimum Distance** The parameter [minimumDistance](#page-125-3) specifies the minimum dis-

**Maximum Distance** The parameter [maximumDistance](#page-125-4) specifies the maximum dis-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

tance between n subsequent event occurrences, and n = 2, 3, 4, ...

tance between n subsequent event occurrences, and n = 2, 3, 4, ...

*Class* **ArbitraryEventTriggering**

*Class* **ConfidenceInterval**

*Attribute Type Mul. Kind Note*

*Base ARObject*

• Minimum Distance

• Maximum Distance

127 of 230

is used to specify the amount of

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-127-2"></span>**Figure 7.18: Parasmeters characterizing the Arbitrary Event Triggering**

<span id="page-127-1"></span>**[TPS\_TIMEX\_00004] [LatencyTimingConstraint](#page-129-0) specifies latency constraints**

time that elapses between the occurrence of any two timing description events. c *[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00012,](#page-16-10) [RS\\_TIMEX\\_00015\)](#page-16-9)*

For example, this can be the time it takes for a packet of data on a bus network to get from one designated point to another, or the time it takes for a task to be executed on

In the timing specification a [LatencyTimingConstraint](#page-129-0) is associated with one [TimingDescriptionEventChain](#page-102-0), and specifies the minimum and/or maximum time duration between the occurrence of the stimulus and the occurrence of the corresponding response of that chain. However, in multi-rate networks, data can get lost or get duplicated because of potential different producer and consumer periods. Data loss occurs, if the consumer's period is greater than the producer's period (undersampling). Accordingly, data duplication occurs, if the consumer's period is smaller than

— AUTOSAR CONFIDENTIAL —

the producer's period (oversampling). This is depicted in figure [7.19.](#page-128-0)

<span id="page-127-0"></span>**7.2 LatencyTimingConstraint**

a processor.

<span id="page-127-3"></span><sup>1</sup>A synonym for delay

128 of 230

d The element [LatencyTimingConstraint](#page-129-0)[1](#page-127-3)

<span id="page-128-0"></span>**Figure 7.19: Loss and duplication of data due to under- and oversampling.**

Considering under- and oversampling, two end-to-end latency semantics are of interest for automotive systems and can thus be expressed with the AUTOSAR timing extensions. These are the *age* of a certain response and the *reaction* to a certain stimulus.

The *data age timing constraint* is mainly important in control engineering, but may appear in all domains. Here the focus is from the response perspective rather than from the stimulus perspective. In other words, the assumption is that last is best, i.e., it is accepted/tolerated that a value is overwritten along the path from stimulus to response. When for example an actuator value is periodically updated, it is of importance that the corresponding input values are not too old. In this case the constrained time of

The *reaction time constraint* is utilized when the first reaction to a stimulus is of importance. This is usually the case in body electronics, but may also be the case in other domains. One example is the time it takes from a button is pressed to the light is switched on. Another example, from the chassis domain, is the time from the brake pedal is pressed until the brakes are activated. In both cases the constrained time of importance is the delay from a given stimulus to the first corresponding response.

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

importance is the delay from the latest stimulus to a given response.

129 of 230

Identifiable Traceable TimingConstraint:: TimingConstraint

+minimum 1 +nominal 1 +stimulus 1 +response 1

<span id="page-129-0"></span>**Figure 7.20: Latency constraint**

Two latency constraint types are of interest for automotive systems. These are the age of a certain

In contrast to OffsetTimingConstraint, a causal dependency between the stimulus and response event of

1 attr The specific type of this latency constraint

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=30

1 ref The event chain that defines the scope of the constraint.

stimulus and the occureence of the corresponding response of the associatied event chain.

stimulus and the occureence of the corresponding response of the associatied event chain.

stimulus and the occureence of the corresponding response of the associatied event chain.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint *Note* This constraint type restricts the time duration between the occurrence of the stimulus and the

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-21-2)*, *[Traceable](#page-227-0)*

<span id="page-129-1"></span>maximum MultidimensionalTime 1 aggr The maximum latency between the occurrence of the

<span id="page-129-2"></span>minimum MultidimensionalTime 1 aggr The minimum latency between the occurrence of the

<span id="page-129-3"></span>nominal MultidimensionalTime 1 aggr The nominal latency between the occurrence of the

**Table 7.9: LatencyTimingConstraint**

— AUTOSAR CONFIDENTIAL —

occurrence of the corresponding response of that chain.

response and the reaction to a certain stimulus.

the associated event chain is required.

*Attribute Type Mul. Kind Note*

[LatencyConstraintType](#page-130-2)

LatencyTimingConstraint + latencyConstraintType: LatencyConstraintTypeEnum

MultidimensionalTime::MultidimensionalTime

+maximum 1

*Class* **LatencyTimingConstraint**

[Enum](#page-130-2)

scope [TimingDescriptionEvent](#page-102-0) [Chain](#page-102-0)

«enumeration» LatencyConstraintTypeEnum

> + cseCode: CseCodeType + cseCodeFactor: Integer

 reaction age

latency ConstraintType

130 of 230

AUTOSAR CP Release 4.4.0

TimingDescription

TimingDescription

TimingDescription:: TimingDescriptionEventChain

+segment 1..\*

+scope 1

TimingDescription::TimingDescriptionEvent

*Enumeration* **LatencyConstraintTypeEnum**

constrained.

latency of the event chain in the scope.

semantics has to be specified.

equal.

<span id="page-130-0"></span>**7.3 AgeConstraint**

shall have the specified data age.

131 of 230

*Literal Description*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint

reaction In this case, the latency constraint is seen from the perspective of the stimulus event of the associated

**Table 7.10: LatencyConstraintTypeEnum**

The attributes [minimum](#page-129-2), [maximum](#page-129-1), and [nominal](#page-129-3) of a [LatencyTimingConstraint](#page-129-0) can be used to define a lower and upper bound, as well as a nominal value for the

• In systems without over- and undersampling, *age* and *reaction* are the same. But timing constraints are implementation-independent. Thus, at specification time when the implementation is not necessarily known, the correct latency constraint

• The minimum reaction and the minimum age latency of an event chain are always

Sometimes it is necessary to specify the age of data, when it arrives at a component on its required port with [SenderReceiverInterface](#page-220-0). If the sender of the data is known, a [TimingDescriptionEventChain](#page-102-0) can be defined from the sender to the receiver port and a [LatencyTimingConstraint](#page-129-0) with *age* semantic represents the specification of the data age. However, the actual sender of the data may be unknown. In this case the definition of a [TimingDescriptionEventChain](#page-102-0) is not possible.

<span id="page-130-1"></span>**[TPS\_TIMEX\_00005] [AgeConstraint](#page-131-0) to specify age constraints** d The element [AgeConstraint](#page-131-0) is used to specify a minimum and maximum age that is tolerated when a variable data prototypes is received. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00009\)](#page-16-7)*

Instead of an event chain, the scope of an age constraint is a [TDEventVariableDat](#page-69-2)[aPrototype](#page-69-2). Every time the scoped event occurs, the [VariableDataPrototype](#page-228-1)

At a later stage during the development, when the refined software architecture exposes the relation between the actual sender of the data and the receiver, an event chain between the sending and receiving point in time shall be defined and associated

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The application of latency constraints leads to some interesting observations:

<span id="page-130-2"></span>associated event chain. Given a certain response event, the age interval of the latest stimulus is

event chain. Given a certain stimulus event, the reaction interval of the first response is constrained.

age In this case, the latency constraint is seen from the perspective of the response event of the

*Note* This is used to describe the type of the latency timing constraint.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

TimingDescription

TimingDescription:: TimingDescriptionEvent

+scope 0..1

with a [LatencyTimingConstraint](#page-129-0) (see [7.2\)](#page-127-0) in order to refine the previous defined

Typically, the age constraint restricts the time interval between the physical creation of the original sensor data by the corresponding sensor hardware and the availability of

**Figure 7.21: Age constraint**

An [AgeConstraint](#page-131-0) can define a minimum and maximum age for the [VariableDat-](#page-228-1)

<span id="page-131-1"></span>**[constr\_4504] Restricted usage of [AgeConstraint](#page-131-0)** d An [AgeConstraint](#page-131-0) shall only be defined for events of type [TimingDescriptionEvent](#page-66-0) associated with the

[aPrototype](#page-228-1) referenced by the [TDEventVariableDataPrototype](#page-69-2) scope.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::AgeConstraint

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-21-2)*, *[Traceable](#page-227-0)*

A minimum and a maximum age can be specified.

maximum MultidimensionalTime 0..1 aggr The maximum age. minimum MultidimensionalTime 0..1 aggr The minimum age.

*Attribute Type Mul. Kind Note*

*Note* The AgeConstraint is used to impose a constraint on an Timing Description Event referenced by the

scope [TimingDescriptionEvent](#page-66-0) 0..1 ref The scope of an AgeConstraint is any TimingDescription

**Table 7.11: AgeConstraint**

— AUTOSAR CONFIDENTIAL —

Event that indicates any receipt of data.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

the data in the communication buffer (of the RTE) of the receiving SWC.

Identifiable Traceable

TimingConstraint:: TimingConstraint

AgeConstraint

MultidimensionalTime:: MultidimensionalTime

+minimum 0..1 +maximum 0..1

+ cseCode: CseCodeType + cseCodeFactor: Integer

receipt and reading of data. c*()*

<span id="page-131-0"></span>scope.

*Class* **AgeConstraint**

132 of 230

age constraint.

<span id="page-132-1"></span>**7.4 SynchronizationTimingConstraint**

synchronization constraints are used.

*[RS\\_TIMEX\\_00008,](#page-16-8) [RS\\_TIMEX\\_00017\)](#page-16-11)*

*Class* **SynchronizationTimingConstraint**

with regard to synchronization.

two scenarios are supported:

*Attribute Type Mul. Kind Note*

<span id="page-132-4"></span>[EventOccurrenceKind](#page-133-0)

[SynchronizationType](#page-133-1)

<span id="page-132-0"></span>Constraint

supported:

interval.

[Enum](#page-133-0)

<span id="page-132-5"></span>[Enum](#page-133-1)

scope [TimingDescriptionEvent](#page-102-0) [Chain](#page-102-0)

event

OccurrenceKind

synchronization ConstraintType

133 of 230

event chains [\(7.4.1\)](#page-134-0).

The objective of synchronization in a distributed environment is to establish and maintain a consistent time base for the interaction between different subsystems, in order to obtain correct runtime order and avoid unexpected race conditions. While mechanisms to establish synchronization need to be provided at the implementation level, the necessity for synchronization needs to be expressed at design level. For this purpose,

<span id="page-132-2"></span>**[TPS\_TIMEX\_00006] [SynchronizationTimingConstraint](#page-132-0) specifies synchronicity constraints** d The element [SynchronizationTimingConstraint](#page-132-0) is used to specify a synchronization constraint among the occurrences of two or more timing description events. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00007,](#page-15-5)*

A [SynchronizationTimingConstraint](#page-132-0) is imposed either on events [\(7.4.2\)](#page-136-0) or on

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

*Note* This constraint is used to restrict the timing behavior of different, but correlated events or event chains,

stimuli, where the stimuli shall occur synchronously with respect to a predefined tolerance. In case of imposing a synchronization timing constraint on events the following two scenarios are

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-21-2)*, *[Traceable](#page-227-0)*

scopeEvent [TimingDescriptionEvent](#page-66-0) \* ref The events that are in the scope of the constraint.

**Table 7.12: SynchronizationTimingConstraint**

— AUTOSAR CONFIDENTIAL —

<span id="page-132-3"></span>tolerance MultidimensionalTime 1 aggr The maximum time interval, within which the

Thereby, in case of imposing a synchronization timing constraint on events or event chains the following

1) [synchronizationConstraintType=responseSynchronization] Events: An arbitrary number of correlated events which play the role of responses shall occur synchronously with respect to a predefined tolerance. Event Chains: An arbitrary number of correlated event chains with a common stimulus, but different responses, where the responses shall occur synchronously with respect to a predefined tolerance. 2) [synchronizationConstraintType=stimulusSynchronization] Events: An arbitrary number of correlated events which play the role of stimuli shall occur synchronously with respect to a predefined tolerance. Event Chains: An arbitrary number of correlated event chains with a common response, but different

1) [eventOccurrenceKind=singleOccurrence] Any of the events shall occur only once in the given time

2) [eventOccurrenceKind=multipleOccurrences] Any of the events may occur more than once in the given time interval. In other words multiple occurrences of an event within the given time interval are permitted.

0..1 attr The specific occurrence kind of an event occurring within

\* ref The event chains that are in the scope of the constraint.

1 attr The specific type of this synchronization constraint.

synchronized events must occur.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

the given time interval.

*Enumeration* **EventOccurrenceKindEnum**

*Enumeration* **SynchronizationTypeEnum**

Constraint

*Literal Description*

*Literal Description*

multiple Occurrences

response Synchronization

stimulus Synchronization

the same time. c*()*

134 of 230

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint

singleOccurrence Specifies that an event shall occur only once in a given time interval.

*Note* This is used to describe the type of the synchronization timing constraint.

available in the scope of the model. **Tags:** atp.EnumerationValue=0

available in the scope of the model. **Tags:** atp.EnumerationValue=1

associated event chains must have the same stimulus event.

associated event chains must have the same response event.

**Table 7.14: SynchronizationTypeEnum**

<span id="page-133-4"></span>**[constr\_4522] [SynchronizationTimingConstraint](#page-132-0) shall either reference events or event chains** d The [SynchronizationTimingConstraint](#page-132-0) shall either reference timing description events or timing description event chains, but not both at

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Note* This is used to describe the type of the occurrence of an event within a given time interval.

<span id="page-133-0"></span>Specifies that an event may occur more than once in a given time interval.

<span id="page-133-1"></span>**Table 7.13: EventOccurrenceKindEnum**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

<span id="page-133-2"></span>In case that the Synchronization Timing Constraint is specified for event chains, the response events of the associated event chains must occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events must occur synchronously with respect to the specified tolerance. All associated events represent the response events of a common stimulus event, even such a stimulus event is not known yet or not

<span id="page-133-3"></span>In case that the Synchronization Timing Constraint is specified for event chains, the stimulus events of the associated event chains must occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events must occur synchronously with respect to the specified tolerance. All associated events represent the stimulus events of a common response event, even such a response event is not known yet or not

<span id="page-134-0"></span>**7.4.1 SynchronizationTimingConstraint on Event Chains**

SynchronizationTimingConstraint

MultidimensionalTime:: MultidimensionalTime + cseCode: CseCodeType + cseCodeFactor: Integer

synchronization) they shall have the same stimulus event (fork).

**Figure 7.22: Synchronization Timing Constraint on Event Chains**

The purpose of the [SynchronizationTimingConstraint](#page-132-0) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. In the former case (stimulus synchronization) the referenced event chains shall have the same response event (join), or in the latter case (response

The [SynchronizationTimingConstraint](#page-132-0) is characterized by the following pa-

The parameters are described in the following and are illustrated in Figure [7.23](#page-135-0) and

**Tolerance** The parameter [tolerance](#page-132-3) specifies the time interval within which the ref-

— AUTOSAR CONFIDENTIAL —

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

+ eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum

+tolerance 1

«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

«enumeration» TimingConstraint:: EventOccurrenceKindEnum

 singleOccurrence multipleOccurrences

rameters:

Figure [7.24.](#page-135-1)

135 of 230

• Tolerance

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

Identifiable Traceable TimingConstraint:: TimingConstraint

AUTOSAR CP Release 4.4.0

TimingDescription

TimingDescription:: TimingDescriptionEventChain

+scope

0..\*

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Event Occurrence Kind** The optional parameter [eventOccurrenceKind](#page-132-4) specifies

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-132-5)

<span id="page-135-2"></span>**[constr\_4514] [SynchronizationTimingConstraint](#page-132-0) shall reference at least two event chains** d In the case, that the [SynchronizationTimingConstraint](#page-132-0) is imposed on event chains then at least two (2) timing description event chains shall

<span id="page-135-3"></span>**[constr\_4521] Specifying attribute [synchronizationConstraintType](#page-132-5)** d The attribute [synchronizationConstraintType](#page-132-5) shall be specified if the [Synchroniza-](#page-132-0)

<span id="page-135-0"></span>**Figure 7.23: Parameters characterizing the Synchronization Timing Constraint imposed**

<span id="page-135-1"></span>**Figure 7.24: Parameters characterizing the Synchronization Timing Constraint imposed**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[tionTimingConstraint](#page-132-0) is imposed on event chains. c*()*

**on the stimulus events of event chains.**

**on the response events of event chains.**

136 of 230

occur multiple times (multiple occurrences) in the given time interval.

be referenced. c*()*

whether the referenced events shall occur only once (single occurrence) or may

[straintType](#page-132-5) specifies whether the [SynchronizationTimingConstraint](#page-132-0) is imposed on the stimulus or response events of the referenced event chains.

An example for synchronizing on *stimuli* of event chains would be an adaptive cruise control that expects data from different sensors, which shall be sampled (quasi) simul-

An example for synchronizing on *responses* of event chains would be the blinking of different indicator lights, which shall occur (quasi) simultaneously with respect to a

As mentioned above, the purpose of the [SynchronizationTimingConstraint](#page-132-0) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. However, in some cases the complete event chains are not entirely known, or not available in the scope of the model, at the point in time the timing constraint shall be specified. For this purpose, the AUTOSAR Timing Extensions allow the specification of synchronization constraints on events. In this case, the events referenced by the constraint are related implicitly, because they have a common stimulus (in case of constraint type [responseSynchronization](#page-133-2) or a common response (in case of constraint type [stimulusSynchronization](#page-133-3) not known

At a later stage during the development, when the refined software architecture exposes the complete event chains (e.g. because the common stimulus gets known), the respective event chains shall be specified and associated with a [Synchroniza](#page-132-0)[tionTimingConstraint](#page-132-0) on event chains (see [7.4.1\)](#page-134-0) in order to refine the previously

**Figure 7.25: Synchronization Timing Constraint on Events**

— AUTOSAR CONFIDENTIAL —

taneously with respect to a predefined tolerance.

<span id="page-136-0"></span>**7.4.2 SynchronizationTimingConstraint on Events**

yet, or not available in the scope of the model.

defined [SynchronizationTimingConstraint](#page-132-0) on events.

SynchronizationTimingConstraint

MultidimensionalTime:: MultidimensionalTime + cseCode: CseCodeType + cseCodeFactor: Integer

+ eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum

+tolerance 1

Identifiable Traceable TimingConstraint:: TimingConstraint

predefined tolerance.

«enumeration» TimingConstraint:: EventOccurrenceKindEnum

«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

 singleOccurrence multipleOccurrences

137 of 230

AUTOSAR CP Release 4.4.0

TimingDescription

TimingDescription:: TimingDescriptionEvent

+scopeEvent

0..\*

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The purpose of the [SynchronizationTimingConstraint](#page-132-0) is to impose a synchronization constraint among the occurrences of two or more events. The [Synchroniza-](#page-132-0)

[tionTimingConstraint](#page-132-0) is characterized by the following parameters:

The parameters are described in the following and are illustrated in Figure [7.26.](#page-137-0)

**Tolerance** The parameter [tolerance](#page-132-3) specifies the time interval within which the ref-

**Event Occurrence Kind** The parameter [eventOccurrenceKind](#page-132-4) specifies whether

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-132-5)

<span id="page-137-1"></span>**[constr\_4513] [SynchronizationTimingConstraint](#page-132-0) shall reference at least two events** d In the case, that the [SynchronizationTimingConstraint](#page-132-0) is imposed on events then at least two (2) timing description events shall be referenced. c

**[constr\_4520] Specifying attribute [synchronizationConstraintType](#page-132-5)** d The attribute [synchronizationConstraintType](#page-132-5) shall be specified if the [Synchroniza-](#page-132-0)

<span id="page-137-0"></span>**Figure 7.26: Parameter characterizing the Synchronization Constraint**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[nizationTimingConstraint](#page-132-0) have a common stimulus or response.

multiple times (multiple occurrences) in the given time interval.

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

the referenced events shall occur only once (single occurrence) or may occur

[straintType](#page-132-5) specifies whether the associated events of the [Synchro-](#page-132-0)

• Tolerance

<span id="page-137-2"></span>*()*

138 of 230

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

[tionTimingConstraint](#page-132-0) is imposed on events. c*()*

<span id="page-138-1"></span>**7.5 SynchronizationPointConstraint**

<span id="page-138-2"></span>by the [EOCExecutableEntityRefGroup](#page-144-0)s.

[cutableEntity](#page-208-1)s. c*[\(RS\\_TIMEX\\_00023\)](#page-16-12)*

+targetEec 0..\*

+sourceEec 0..\*

EOCExecutableEntityRefAbstract ExecutionOrderConstraint:: EOCExecutableEntityRefGroup

*Class* **SynchronizationPointConstraint**

sourceEec [EOCExecutableEntity](#page-144-0) [RefGroup](#page-144-0)

targetEec [EOCExecutableEntity](#page-144-0) [RefGroup](#page-144-0)

139 of 230

*Attribute Type Mul. Kind Note*

The purpose of the execution order constraint is to specify an order of execution among a number of executable entities. The capabilities of the execution order constraint are not sufficient to *explicitly* express that the execution of one or more executable entities shall be started if and only if one or more other executable entities finished execution. In other words, one or more executable entities shall succeed the execution of one or more other executable entities when those executable entities have all finished their execution. In order to specify this behavior the [SynchronizationPointConstraint](#page-138-0) is used which specifies synchronization points between executable entities, referenced by their corresponding RTE or BSW events, or groups of executable entities specified

**[TPS\_TIMEX\_00054] [SynchronizationPointConstraint](#page-138-0) explicitly specifies a synchronization point between executable entities** d The element [Synchroniza](#page-138-0)[tionPointConstraint](#page-138-0) is used to specify synchronization points between [Exe-](#page-208-1)

SynchronizationPointConstraint

**Figure 7.27: Synchronization Point Constraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationPointConstraint *Note* This constraint is used to specify a synchronization point either between groups of executable entities or individual executable entities referenced via their corresponding RTE or BSW events.

sourceEvent [AbstractEvent](#page-196-1) \* ref The executable entities — referenced by their events —

targetEvent [AbstractEvent](#page-196-1) \* ref The executable entities — referenced by their events —

**Table 7.15: SynchronizationPointConstraint**

Note that the element [SynchronizationTimingConstraint](#page-132-0) is also related to synchronization, but this element imposes *temporal* constraints on the occurrence of events, like the occurrence of activation, start and termination of an executable entity. For example, a number of executable entities shall terminate and a number of executable entities shall start within a given time interval. But it is not possible to specify that the executable entities shall terminate in this time interval *before* the executable

— AUTOSAR CONFIDENTIAL —

point.

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-21-2)*, *[Traceable](#page-227-0)*

TimingConstraint

+targetEvent 0..\*

0..\*

<span id="page-138-0"></span>\* ref The source executable entities cluster containing the

\* ref The target executable entities cluster containing the

synchronization point.

synchronization point.

executable entities that shall finish execution before the

that shall finish execution before the synchronization

executable entities that shall start execution after the

that shall start execution after the synchronization point.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+sourceEvent

AUTOSAR CP Release 4.4.0

Identifiable

InternalBehavior::AbstractEvent

entities start in this time interval. Therefore, this capability is not sufficient to express a

Indeed, it is possible to combine the two constraints, [SynchronizationPointCon](#page-138-0)[straint](#page-138-0) and [SynchronizationTimingConstraint](#page-132-0) in order to specify that a synchronization point between a number of executable entities is mandatory and these

<span id="page-139-1"></span>**[TPS\_TIMEX\_00015] [OffsetTimingConstraint](#page-140-0) specifies offset between occurrences of events** d The element [OffsetTimingConstraint](#page-140-0) is used to specify an offset between the occurrences of two timing description events. c*[\(RS\\_TIMEX\\_00001,](#page-14-2)*

An [OffsetTimingConstraint](#page-140-0) bounds the time offset between the occurrence of two timing events, without requiring a direct functional dependency between the source

This constraint type is frequently used in combination with the timing event [TDE](#page-84-2)[ventCycleStart](#page-84-2) as source. In this case, the target event (e.g. the start of a [RunnableEntity](#page-217-0)) is in most of the cases functional independent from the the source

**Figure 7.28: Offset Timing Constraint**

— AUTOSAR CONFIDENTIAL —

+source 1

+target 1

executable entities shall terminate and start within a given time interval.

synchronization point.

and the target.

event.

<span id="page-139-0"></span>**7.6 OffsetTimingConstraint**

*[RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00008\)](#page-16-8)*

OffsetTimingConstraint

Identifiable Traceable TimingConstraint:: TimingConstraint

MultidimensionalTime::MultidimensionalTime

+maximum 1

+ cseCode: CseCodeType + cseCodeFactor: Integer

+minimum 1

140 of 230

AUTOSAR CP Release 4.4.0

TimingDescription

TimingDescription::TimingDescriptionEvent

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **OffsetTimingConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::OffsetConstraint

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-21-2)*, *[Traceable](#page-227-0)*

source [TimingDescriptionEvent](#page-66-0) 1 ref The timing event that the target event is to be

maximum MultidimensionalTime 1 aggr The maximum offset the target event occurs relatively

minimum MultidimensionalTime 1 aggr The mimum offset the target event occurs relatively after

target [TimingDescriptionEvent](#page-66-0) 1 ref The timing event which is expected to occur timely after

**Table 7.16: OffsetTimingConstraint**

<span id="page-140-2"></span>**[TPS\_TIMEX\_00007] [ExecutionOrderConstraint](#page-143-0) specifies sequence of executing executable entities** d The element [ExecutionOrderConstraint](#page-143-0) is used to specify the order of execution of a number of [ExecutableEntity](#page-208-1)s. c

An [ExecutionOrderConstraint](#page-143-0) can be used in any of the timing views specified by the AUTOSAR Timing Extensions, as long as the [ExecutableEntity](#page-208-1)s and/or the [AbstractEvent](#page-196-1)s to be referenced are available in other AUTOSAR models, namely the Software Component Description and the Basic Software Module Description.

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-140-0"></span>dependency between the source and the target.

be followed by a target event occurrence.

source and target event.

<span id="page-140-1"></span>**7.7 ExecutionOrderConstraint**

141 of 230

*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00014\)](#page-16-13)*

*Attribute Type Mul. Kind Note*

*Note* Bounds the time offset between the occurrence of two timing events, without requiring a direct functional

If the target event occurs, it is expected to occur earliest with the minimum, and latest with the maximum offset relatively after the occurrence of the source event. Note: not every source event occurrence must

In contrast to LatencyTimingConstraint, there must not necessarily be a causal dependency between the

after the occurrence of the source event.

**Tags:** xml.sequenceOffset=20

synchronized with.

the source event.

the occurrence of the source event. **Tags:** xml.sequenceOffset=10

«enumeration» ExecutionOrderConstraintTypeEnum

 ordinaryEOC hierarchicalEOC repetitiveEOC

+directSuccessor 0..\*

ExecutionOrderConstraint + executionOrderConstraintType: ExecutionOrderConstraintTypeEnum [0..1]

EOCExecutableEntityRefAbstract

+orderedElement 1..\*

Identifiable Traceable TimingConstraint

EOCExecutableEntityRef

ExecutableEntity

**Figure 7.29: Specification of execution order constraints using Executable Entities.**

— AUTOSAR CONFIDENTIAL —

BswModuleEntity

Identifiable

SwComponentPrototype +executable 0..1

0..1

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

«instanceRef» +component

+component 0..1

AtpStructureElement RunnableEntity

Identifiable

+ ignoreOrderAllowed: Boolean [0..1] + isEvent: Boolean [0..1]

+successor

+nestedElement

1..\* {ordered}

+bswModuleInstance

0..1

0..\*

EOCExecutableEntityRefGroup + maxCycles: Integer [0..1] + maxSlots: Integer [0..1]

+triggeringEvent 0..1

TimingDescriptionEvent

TimingDescription

Implementation

BswImplementation

142 of 230

+ permitMultipleReferencesToEE: Boolean [0..1]

+successor 0..\*

AUTOSAR CP Release 4.4.0

AtpInstanceRef

AtpPrototype

SwComponentType

{redefines atpBase}

ComponentInCompositionInstanceRef

«atpDerived»

+base 1

0..\* {ordered, subsets atpContextElement}

+contextComponent

CompositionSwComponentType

+baseComposition 0..1

«enumeration» ExecutionOrderConstraintTypeEnum

 ordinaryEOC hierarchicalEOC repetitiveEOC

+directSuccessor

ExecutionOrderConstraint + executionOrderConstraintType: ExecutionOrderConstraintTypeEnum [0..1]

Identifiable Traceable TimingConstraint:: TimingConstraint

EOCExecutableEntityRefAbstract

+orderedElement 1..\*

0..\* +nestedElement

Identifiable

EOCEventRef

InternalBehavior::AbstractEvent

**Figure 7.30: Specification of execution order constraints using RTE and BSW events.**

— AUTOSAR CONFIDENTIAL —

+event 0..1

AtpStructureElement RTEEvents:: RTEEvent

«instanceRef»

+component

+component 0..1

0..1

+startOnEvent

0..1

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Identifiable

+ ignoreOrderAllowed: Boolean [0..1] + isEvent: Boolean [0..1]

+successor

1..\* {ordered}

+bswModuleInstance

0..1

0..\*

+successor 0..\*

BswBehavior:: BswEvent

EOCExecutableEntityRefGroup + maxCycles: Integer [0..1] + maxSlots: Integer [0..1]

+triggeringEvent 0..1

TimingDescription:: TimingDescriptionEvent

TimingDescription

ExecutableEntity BswBehavior:: BswModuleEntity

143 of 230

+startsOnEvent

1

Implementation BswImplementation:: BswImplementation

+ permitMultipleReferencesToEE: Boolean [0..1]

AUTOSAR CP Release 4.4.0

AtpInstanceRef

AtpPrototype

SwComponentType

{redefines atpBase}

InstanceRefs:: ComponentInCompositionInstanceRef

«atpDerived»

+base 1

0..\* {ordered, subsets atpContextElement}

Composition::SwComponentPrototype

+contextComponent

Composition:: CompositionSwComponentType

+baseComposition 0..1

AtpStructureElement ExecutableEntity SwcInternalBehavior:: RunnableEntity

*Class* **ExecutionOrderConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint *Note* This constraint is used to restrict the order of execution for a set of ExecutableEntities. The Execution

> The various scopes for ExecutionOrderConstraint are described below. Generally, each ExecutionOrder Constraint has a scope of software components and can reference all executable entities available in the corresponding internal behavior (RunnableEntity and BswModuleEntity) either directly or by the events

> On VFB level an ExecutionOrderConstraint can be specified for RunnableEntities part of the composition hierarchy referenced by the VfbTiming. The ExecutionOrderConstraint is aggregated by the VfbTiming. On SW-C level an ExecutionOrderConstraint can be specified for RunnableEntities part of the Internal Behavior referenced by the SwcTiming. The ExecutionOrderConstraint is aggregated by the SwcTiming.

On System level an ExecutionOrderConstraint can be specified for RunnableEntities part of the composition hierarchy of the system referenced by the SystemTiming. The ExecutionOrderConstraint is

On BSW Module level, an ExectionOrderConstraint can be specified for BswModuleEntities part of an BswInternalBehavior referenced by the BswModuleTiming. The ExecutionOrderConstraint is aggregated

[Boolean](#page-198-1) 0..1 attr Controls whether the order of execution specified by this

ordered.

[Boolean](#page-198-1) 0..1 attr Indicates that the ExecutionOrderConstraints permits that

respected (FALSE).

and/or BSW Events (TRUE).

0..1 ref Specifies the composition SW-C type playing the role of a

scope of the Execution Order Constraint.

0..1 attr Specifies the specific type of ExecutionOrderConstraint.

1..\* aggr The list of references to ExecutableEntities which shall be

<span id="page-143-2"></span>or only once (FALSE) in the constraint.

SW-C containing further SW-Cs and represents the

constraint can be intentionally ignored (TRUE), or shall be

referring to Executable Entities (FALSE) or only to RTE

an Executable Entity is referenced multiple times (TRUE)

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

On ECU level an ExecutionOrderConstraint can be specified for all ExecutableEntities and Events available via the EcucValueCollection, covering ECU Extract and BSW Module Configuration, referenced

by the EcuTiming. The ExecutionOrderConstraint is aggregated by the EcuTiming.

<span id="page-143-3"></span>isEvent [Boolean](#page-198-1) 0..1 attr Indicates whether the ExecutionOrderConstraint is only

**Table 7.17: ExecutionOrderConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint

hierarchicalEOC Specifies that the Execution Order Constraint specifies a hierarchical execution order constraint.

ordinaryEOC Specifies that the Execution Order Constraint specifies an ordinary execution order constraint.

repetitiveEOC Specifies that the Execution Order Constraint specifies a repetitive execution order constraint.

**Table 7.18: ExecutionOrderConstraintTypeEnum**

— AUTOSAR CONFIDENTIAL —

*Note* This is used to describe the specific type of the ExecutionOrderConstraint.

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-21-2)*, *[Traceable](#page-227-0)*

<span id="page-143-0"></span>OrderConstraint can be used in any timing view.

aggregated by the SystemTiming.

*Attribute Type Mul. Kind Note*

[CompositionSw](#page-206-1) [ComponentType](#page-206-1)

<span id="page-143-6"></span>[ExecutionOrder](#page-143-2) [ConstraintTypeEnum](#page-143-2)

orderedElement [EOCExecutableEntity](#page-144-3)

*Literal Description*

<span id="page-143-5"></span>[RefAbstract](#page-144-3)

*Enumeration* **ExecutionOrderConstraintTypeEnum**

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

base Composition

executionOrder ConstraintType

<span id="page-143-1"></span>ignoreOrder Allowed

permitMultiple ReferencesTo

<span id="page-143-4"></span>EE

144 of 230

by the BswModuleTiming.

activating respectively starting them (RteEvent and BswEvent).

<span id="page-144-3"></span><span id="page-144-0"></span>\* ref The direct successor of an executable entity or a group of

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

*Class EOCExecutableEntityRefAbstract* (abstract)

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[EOCExecutableEntity](#page-144-3) [RefAbstract](#page-144-3)

*Note* This is used to define a reference to an ExecutableEntity

*Attribute Type Mul. Kind Note*

belongs to, must be provided as context information.

directSuccessor [EOCExecutableEntity](#page-144-3)

<span id="page-144-5"></span>[RefAbstract](#page-144-3)

*Class* **EOCExecutableEntityRefGroup**

(composite).

<span id="page-144-1"></span>letInterval [TimingDescriptionEvent](#page-102-0) [Chain](#page-102-0)

successor [EOCExecutableEntity](#page-144-3)

[RefAbstract](#page-144-3)

*Class* **EOCExecutableEntityRef**

<span id="page-144-2"></span>nestedElement (ordered)

bswModule Instance

145 of 230

component [SwComponent](#page-221-1)

[Prototype](#page-221-1)

*Subclasses* [EOCEventRef,](#page-145-5) [EOCExecutableEntityRef,](#page-144-4) [EOCExecutableEntityRefGroup](#page-144-0)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint *Note* This is the abstractions for Execution Order Constraint Executable Entity References (leaves) and Execution Order Constraint Executable Entity Reference Groups (composites).

**Table 7.19: EOCExecutableEntityRefAbstract**

References (leaves) and/or further Execution Order Constraint Executable Entity Reference Groups

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint *Note* This is used to specify a group (composite) consisting of Execution Order Constraint Executable Entity

*Base ARObject*, *[EOCExecutableEntityRefAbstract](#page-144-3)*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

<span id="page-144-6"></span>maxCycles Integer 0..1 attr In case of a Repetitive Execution Order Constraint this

<span id="page-144-7"></span>maxSlots Integer 0..1 attr In case of a Repetitive Execution Order Constraint this

triggeringEvent [TimingDescriptionEvent](#page-66-0) 0..1 ref In case of a Repetitive Execution Order Constraint this

<span id="page-144-4"></span>**Table 7.20: EOCExecutableEntityRefGroup**

If the ExecutionOrderConstraint is defined on VFB, System or ECU level, a reference to the Sw ComponentPrototype, via the ComponentInCompositionInstanceRef, the referenced ExecutableEntity

BswImplementation 0..1 ref Specifies the BSW module instance the BSW module

entity belongs to.

SW-C prototype.

0..1 iref This association references the specific instance of the

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint

*Base ARObject*, *[EOCExecutableEntityRefAbstract](#page-144-3)*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

5

— AUTOSAR CONFIDENTIAL —

4

executable [ExecutableEntity](#page-208-1) 0..1 ref The ExecutableEntity whose execution order is restricted

<span id="page-145-5"></span>**Table 7.21: EOCExecutableEntityRef**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionOrderConstraint

event [AbstractEvent](#page-196-1) 0..1 ref The AbstractEvent (event) whose execution order is

**Table 7.22: EOCEventRef**

<span id="page-145-0"></span>**[TPS\_TIMEX\_00038] Purpose of [EOCExecutableEntityRefAbstract](#page-144-3)** d The element [EOCExecutableEntityRefAbstract](#page-144-3) is an abstract class that represents *both* primitives [EOCExecutableEntityRef](#page-144-4)/[EOCEventRef](#page-145-5) and their composites [EOCEx](#page-144-0)[ecutableEntityRefGroup](#page-144-0). Essentially, it is used to compose [EOCExecutableEn](#page-144-0)[tityRefGroup](#page-144-0)s, [EOCExecutableEntityRef](#page-144-4)s and [EOCEventRef](#page-145-5)s into tree structures to represent part-whole hierarchies. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3)*

**[TPS\_TIMEX\_00047] Purpose of [ExecutionOrderConstraintTypeEnum](#page-143-2)** d The element [ExecutionOrderConstraintTypeEnum](#page-143-2) is used to specify the type of the execution order constraint and indicates whether it is an *ordinary*, *hierarchical*, or *repet-*

<span id="page-145-1"></span>**[TPS\_TIMEX\_00041] Purpose of [EOCExecutableEntityRefGroup](#page-144-0)** d The element [EOCExecutableEntityRefGroup](#page-144-0) is used to define composites of [EOCExe](#page-144-0)[cutableEntityRefGroup](#page-144-0)s, [EOCExecutableEntityRef](#page-144-4)s and [EOCEventRef](#page-145-5)s. c

<span id="page-145-2"></span>**[TPS\_TIMEX\_00046] Purpose of [EOCExecutableEntityRef](#page-144-4)** d The element [EO-](#page-144-4)[CExecutableEntityRef](#page-144-4) is used to reference executable entities ([ExecutableEn](#page-208-1)[tity](#page-208-1)) which shall be executed in a specific order. c*[\(RS\\_TIMEX\\_00001,](#page-14-2)*

**[TPS\_TIMEX\_00048] Purpose of [EOCEventRef](#page-145-5)** d The element [EOCEventRef](#page-145-5) is used to reference [RTEEvent](#page-216-0)s and [BswEvent](#page-198-2)s in order to specify an execution order of executable entities. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00014\)](#page-16-13)*

— AUTOSAR CONFIDENTIAL —

*itive* one. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00014\)](#page-16-13)*

*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00014\)](#page-16-13)*

<span id="page-145-4"></span>*[RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00014\)](#page-16-13)*

*Base ARObject*, *[EOCExecutableEntityRefAbstract](#page-144-3)*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

by the contraint.

BswImplementation 0..1 ref Specifies the BSW module instance the BSW event is related to.

SW-C prototype.

restricted by the contraint.

of executable entities.

of executable entities.

\* ref The logical successor of an executable entity or a group

0..1 iref This association references the specific instance of the

\* ref The logical successor of an executable entity or a group

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **EOCExecutableEntityRef**

[RefAbstract](#page-144-3)

*Note* This is used to define a reference to an RTE or BSW Event.

*Attribute Type Mul. Kind Note*

successor [EOCExecutableEntity](#page-144-3)

*Class* **EOCEventRef**

component [SwComponent](#page-221-1)

<span id="page-145-3"></span>*[RS\\_TIMEX\\_00014\)](#page-16-13)*

146 of 230

successor [EOCExecutableEntity](#page-144-3)

[Prototype](#page-221-1)

[RefAbstract](#page-144-3)

bswModule Instance

The elements described above can be used for creating different patterns of Execution Order Constraints for various purposes. These patterns are described in the following

**[constr\_4525] Precedence of successor relationships successor and [direct-](#page-144-5)[Successor](#page-144-5)** d The successor relationships successor and [directSuccessor](#page-144-5) take always precedence over the ordered multiplicity of the association [nestedElement](#page-144-2).

**[constr\_4532] Successor relationship is not self-referencing** d The target and source of the successor relationships successor and [directSuccessor](#page-144-5) shall not be the same. In other words an [EOCExecutableEntityRef](#page-144-4) and [EOCExe](#page-144-0)[cutableEntityRefGroup](#page-144-0) shall not reference itself as its logical or direct successor.

<span id="page-146-4"></span>**[constr\_4533] Maximum number of successor relationships** d The maximum number of successor relationships, namely successor or [directSuccessor](#page-144-5), between two [EOCExecutableEntityRef](#page-144-4)s, between two [EOCEventRef](#page-145-5)s, between two [EO-](#page-144-0)[CExecutableEntityRefGroup](#page-144-0)s, between an [EOCExecutableEntityRef](#page-144-4) and an [EOCExecutableEntityRefGroup](#page-144-0), or between an [EOCEventRef](#page-145-5) and an [EOCExe-](#page-144-0)

<span id="page-146-5"></span>**[constr\_4534] Maximum number of [directSuccessor](#page-144-5) relationships** d The number of [directSuccessor](#page-144-5) relationships of an [EOCExecutableEntityRef](#page-144-4), an [EO-](#page-145-5)[CEventRef](#page-145-5), or an [EOCExecutableEntityRefGroup](#page-144-0) shall not exceed the number

<span id="page-146-6"></span>**[constr\_4536] Compatible recurrence of any [ExecutableEntity](#page-208-1)** d In an [Exe](#page-143-0)[cutionOrderConstraint](#page-143-0) the [ExecutableEntity](#page-208-1)s, referenced by all [EOCExe](#page-144-4)[cutableEntityRef](#page-144-4)s respectively all [EOCEventRef](#page-145-5)s, shall be compatible with re-

<span id="page-146-7"></span>**[constr\_4537] References among elements in an [ExecutionOrderConstraint](#page-143-0)** d An [EOCExecutableEntityRef](#page-144-4) respectively [EOCEventRef](#page-145-5) or an [EOCExe](#page-144-0)[cutableEntityRefGroup](#page-144-0) shall reference only [EOCExecutableEntityRef](#page-144-4)s, respectively all [EOCEventRef](#page-145-5)s, or [EOCExecutableEntityRefGroup](#page-144-0)s which are part

<span id="page-146-0"></span>**[constr\_4545] Referring either [ExecutableEntity](#page-208-1)s or [AbstractEvent](#page-196-1)s** d An [ExecutionOrderConstraint](#page-143-0) shall contain either only [EOCExecutableEnti](#page-144-4)[tyRef](#page-144-4) or only [EOCEventRef](#page-145-5), but not both. In the former case [ExecutableEntity](#page-208-1)s

<span id="page-146-1"></span>**[constr\_4546] Setting the attribute [isEvent](#page-143-3)** d The value of the attribute [isEvent](#page-143-3) shall be set to "TRUE" if and only if the execution order constraint refers to events only (refer to [\[constr\\_4545\]](#page-146-0)). The value of the attribute [isEvent](#page-143-3) shall be set to "FALSE" if and only if the execution order constraint refers to executable entities only (refer to

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

are referenced and in the latter case [AbstractEvent](#page-196-1)s are referenced. c*()*

<span id="page-146-2"></span>subsections. The constraints listed below applied to all of these patterns.

<span id="page-146-3"></span>c*()*

c*()*

[cutableEntityRefGroup](#page-144-0) is one (1). c*()*

gard to their recurrence. c*()*

<span id="page-146-8"></span>[\[constr\\_4545\]](#page-146-0)). c*()*

147 of 230

of independent execution units available in a system. c*()*

of the same [ExecutionOrderConstraint](#page-143-0). c*()*

**[constr\_4547] Setting the attribute [permitMultipleReferencesToEE](#page-143-4)** d The value of the attribute [permitMultipleReferencesToEE](#page-143-4) shall be specified if and only if the value of the attribute [isEvent](#page-143-3) (refer to [\[constr\\_4546\]](#page-146-1)) is set to "FALSE". In other words specifying whether an executable entity is permitted to be referenced more than once in an execution order constraint is only allowed in case of an execution

The *Ordinary* Execution Order Constraint is used to specify an order of execution of executable entities. As sketched in Figure [7.31](#page-147-1) the execution order constraint contains a number of execution entity references which reference the executable entities the execution order is imposed on. The associations successor and [directSucces](#page-144-5)[sor](#page-144-5) are used to specify the type of successor relationship and enforce the order of

<span id="page-147-1"></span>**Figure 7.31: Example of an Ordinary Execution Order Constraint**

In Figure [7.32](#page-148-1) the execution order constraint contains a number of event references which reference the specific events—RTE events or BSW events—the execution order

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

order constraint refering to executable entities only. c*()*

<span id="page-147-0"></span>**7.7.1 Ordinary Execution Order Constraint**

execution.

is imposed on.

148 of 230

<span id="page-148-1"></span>**Figure 7.32: Example of an Ordinary Execution Order Constraint referencing events—**

<span id="page-148-2"></span>**[constr\_4541] [EOCExecutableEntityRef](#page-144-4) shall reference [ExecutableEntity](#page-208-1) in Ordinary Execution Order Constraint** d In an Ordinary Execution Order Constraint

<span id="page-148-3"></span>**[constr\_4548] [EOCEventRef](#page-145-5) shall reference [AbstractEvent](#page-196-1) in Ordinary Execution Order Constraint** d In an Ordinary Execution Order Constraint all [EOCEventRef](#page-145-5)s

The *Hierarchical* Execution Order Constraint is used to specify an order of execution of executable entities using the capability of creating groups of executable entities. In other words, it enables to specify tree-like structures of executable entity references respectively event references and executable entity reference groups. As sketched in Figure [7.33](#page-149-0) the execution order constraint contains a number of execution entity references and one executable entity reference group, which in turn references a number of executable entity references referencing executable entities. The associations successor and [directSuccessor](#page-144-5) between these references and the group are used

to specify the type of successor relationship and enforce the order of execution.

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

all [EOCExecutableEntityRef](#page-144-4)s shall reference an [ExecutableEntity](#page-208-1). c*()*

**RTE Events or BSW Events**

149 of 230

shall reference an [AbstractEvent](#page-196-1). c*()*

<span id="page-148-0"></span>**7.7.2 Hierarchical Execution Order Constraint**

<span id="page-149-0"></span>**Figure 7.33: Example of a Hierarchical Execution Order Constraint**

The following constraints shall be considered when creating Hierarchical Execution

**[constr\_4523] Specifying attributes [maxCycles](#page-144-6) and [maxSlots](#page-144-7)** d The optional attributes [maxCycles](#page-144-6) and [maxSlots](#page-144-7) shall never be specified in any element [EOCExe](#page-144-0)[cutableEntityRefGroup](#page-144-0) that is part of a hierarchical execution order constraint. c

**[constr\_4524] Referencing [TimingDescriptionEvent](#page-66-0)** d Any element [EOCExe](#page-144-0)[cutableEntityRefGroup](#page-144-0) that is part of a hierarchical execution order constraint shall not reference any timing description event [TimingDescriptionEvent](#page-66-0). c*()*

<span id="page-149-3"></span>**[constr\_4538] Hierarchical Execution Order Constraint: [EOCExecutableEnti](#page-144-4)[tyRef](#page-144-4), [EOCEventRef](#page-145-5), and [EOCExecutableEntityRefGroup](#page-144-0) shall be target or source of a successor relationship** d In a given Hierarchical Execution Order Constraint, each [EOCExecutableEntityRef](#page-144-4), [EOCEventRef](#page-145-5), and [EOCExecutableEn](#page-144-0)[tityRefGroup](#page-144-0) which is not part of an [EOCExecutableEntityRefGroup](#page-144-0) shall be

<span id="page-149-4"></span>**[constr\_4542] [EOCExecutableEntityRef](#page-144-4) shall reference [ExecutableEntity](#page-208-1) in Hierarchical Execution Order Constraint** d In an Hierarchical Execution Order Constraint all [EOCExecutableEntityRef](#page-144-4)s shall reference an [ExecutableEntity](#page-208-1).

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

target or source of at least one successor relationship.c*()*

<span id="page-149-1"></span>Order Constraints:

<span id="page-149-2"></span>*()*

<span id="page-149-5"></span>c*()*

150 of 230

**[constr\_4549] [EOCEventRef](#page-145-5) shall reference [AbstractEvent](#page-196-1) in Hierarchical Execution Order Constraint** d In an Hierarchical Execution Order Constraint all [EO-](#page-145-5)

<span id="page-150-1"></span>**[constr\_4550] A Hierarchical Execution Order Constraint shall have an unambiguous root [EOCExecutableEntityRefGroup](#page-144-0)** d A Hierarchical Execution Order Constraint may contain multiple [orderedElement](#page-143-5)s, which may be any combination of any number of [EOCExecutableEntityRef](#page-144-4)s respectively [EOCEventRef](#page-145-5)s and [EO-](#page-144-0)[CExecutableEntityRefGroup](#page-144-0)s. Among these needs to be exactly one [EOCEx](#page-144-0)[ecutableEntityRefGroup](#page-144-0) being neither target nor source of any successor or [directSuccessor](#page-144-5) relationship. This [EOCExecutableEntityRefGroup](#page-144-0) is the *root*

The *Repetitive* Execution Order Constraint is used to specify *varying* execution order constraints depending on subsequent occurrences of a specific event. This enables one to specify that specific execution order constraints are imposed on a given number of executable entities whenever the particular timing description event occurs. For example, if the event A occurs the first time then the executable entities one (1), two (2) and three (3) shall be executed in this given order; if the event occurs the second time then the executable entities one (1), four (4) and five (5) shall be executed in this given order. And if the event A occurs a third time then the executable entities one (1), two (2) and three (3) shall be executed in this order again. And if the event A occurs a fourth time then the executable entities one (1), four (4) and five (5) shall be executed in this given order; and so forth. The occurrences of the specified event are called *cycles* and the order of the executable entities within a cycle is arranged by *slots*.

As sketched in Figure [7.34](#page-151-0) the Repetitive Execution Order Constraints follows a spe-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[CEventRef](#page-145-5)s shall reference an [AbstractEvent](#page-196-1). c*()*

of the Hierarchical Execution Order Constraint. c*()*

<span id="page-150-0"></span>**7.7.3 Repetitive Execution Order Constraint**

cific pattern.

151 of 230

<span id="page-151-0"></span>**Figure 7.34: Example of a Repetitive Execution Order Constraint**

The Repetitive Execution Order Constraint follows the pattern of the Hierarchical Execution Order Constraint, but some restrictions apply to the use and structure of groups of executable entity references. The execution order constraint consist of one group of executable entity references, called the *root* group, which references only other groups of executable entity references. And these groups in turn reference executable entity references respectively event references which eventually reference the specific executable entities respectively events. The *root* group specifies the maximum number of cycles [maxCycles](#page-144-6) and the maximum number of slots [maxSlots](#page-144-7). The maximum number of cycles specifies the number of subsequent event occurrences after which the execution order constraint repeats, hence the name Repetitive Execution Order Constraint. And the maximum number of slots specifies the number of executable

Please note that the term [maxCycles](#page-144-6), respectively *cycle*, is a synonym for the term

The table below presents the repetitive execution order constraint sketched in Figure

Cycle 1 RE1 RE2 RE3 Cycle 2 RE1 RE4 RE5

— AUTOSAR CONFIDENTIAL —

Slots 1 2 3

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

entities that are executed in a given order within a cycle.

*maxRepetitions*, respectively *repetition*.

[7.34](#page-151-0) in a tabular way.

152 of 230

Cycle 3 RE7 RE8 RE9 Cycle 4 RE1 RE8 RE6

**Table 7.23: Example Repetitive Execution Order Constraint**

The following constraints shall be considered when creating Repetitive Execution Order

**[constr\_4526] Specifying [maxCycles](#page-144-6) and [maxSlots](#page-144-7) in a Repetitive Execution Order Constraint** d The optional attributes [maxCycles](#page-144-6) and [maxSlots](#page-144-7) shall be specified only by the *root* group of executable entity references [EOCExecutableEntityRef-](#page-144-0)

<span id="page-152-1"></span>**[constr\_4527] Referencing [TimingDescriptionEvent](#page-66-0) in a Repetitive Execution Order Constraint** d The [TimingDescriptionEvent](#page-66-0) shall be specified only by the *root* group of executable entity references [EOCExecutableEntityRefGroup](#page-144-0). c*()*

<span id="page-152-2"></span>**[constr\_4528] The** *root* **[EOCExecutableEntityRefGroup](#page-144-0) shall reference only [EOCExecutableEntityRefGroup](#page-144-0)s** d The *root* [EOCExecutableEntityRefGroup](#page-144-0) shall reference only groups of executable entity references respectively event refer-

<span id="page-152-3"></span>**[constr\_4529] Number of nested elements referenced by the** *root* **[EOCExe](#page-144-0)[cutableEntityRefGroup](#page-144-0)** d The number of nested elements referenced by the *root* [EOCExecutableEntityRefGroup](#page-144-0) shall be exactly the number given by the attribute

<span id="page-152-4"></span>**[constr\_4530] An [EOCExecutableEntityRefGroup](#page-144-0) representing a cycle shall reference only [EOCExecutableEntityRef](#page-144-4)s respectively [EOCEventRef](#page-145-5)s** d The [EOCExecutableEntityRefGroup](#page-144-0) representing a cycle shall reference only executable entity references [EOCExecutableEntityRef](#page-144-4)s respectively event references

<span id="page-152-5"></span>**[constr\_4531] Number of nested elements referenced by [EOCExecutableEnti](#page-144-0)[tyRefGroup](#page-144-0) representing a cycle** d The number of nested elements referenced by a [EOCExecutableEntityRefGroup](#page-144-0) representing a cycle shall be exactly the number

<span id="page-152-6"></span>**[constr\_4539] The successor relationships successor and [directSuccessor](#page-144-5) shall not be used** d The successor relationships successor and [directSuccessor](#page-144-5)

<span id="page-152-7"></span>**[constr\_4540] [maxCycles](#page-144-6) and [maxSlots](#page-144-7) shall not be zero** d If the optional attributes [maxCycles](#page-144-6) and [maxSlots](#page-144-7) are used, then the values of the optional attributes

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

shall not be used in a Repetitive Execution Order Constraint. c*()*

[maxCycles](#page-144-6) and [maxSlots](#page-144-7) shall be greater than zero (0). c*()*

ences grouped by the element [EOCExecutableEntityRefGroup](#page-144-0)s. c*()*

<span id="page-152-0"></span>Constraints:

[Group](#page-144-0). c*()*

[maxCycles](#page-144-6). c*()*

[EOCEventRef](#page-145-5)s. c*()*

153 of 230

given by the attribute [maxSlots](#page-144-7). c*()*

<span id="page-153-0"></span>**7.8 ExecutionTimeConstraint**

ExecutionTimeConstraint + executionTimeType: ExecutionTimeTypeEnum

MultidimensionalTime

+maximum 0..1

+ cseCode: CseCodeType + cseCodeFactor: Integer

+minimum 0..1

is omitted).

154 of 230

Identifiable Traceable

TimingConstraint

<span id="page-153-1"></span>system.

*[RS\\_TIMEX\\_00013\)](#page-16-14)*

The AUTOSAR model provides a method to describe the execution time of an [Ex](#page-208-1)[ecutableEntity](#page-208-1). Therefore the package [ResourceConsumption](#page-216-1) contains the class [ExecutionTime](#page-209-0). The concept is described in the Basic Software Module Template document [\[6\]](#page-10-8). This execution time description represents a timing property of the

**[TPS\_TIMEX\_00008] [ExecutionTimeConstraint](#page-154-0) to specify execution time constraints** d The element [ExecutionTimeConstraint](#page-154-0) is used to specify minimum and maximum execution time constraints of executable entities. c*[\(RS\\_TIMEX\\_00001,](#page-14-2)*

+targetComponent 1

1

+component

«instanceRef»

+executable

**Figure 7.35: Execution time constraint**

An [ExecutionTimeConstraint](#page-154-0) references the [ExecutableEntity](#page-208-1), whose execution time shall be constrained. The [ComponentInCompositionInstanceRef](#page-206-0) referenced by *component* defines the component instance, which contains the [RunnableEntity](#page-217-0) (in case of a BSW [ExecutableEntity](#page-208-1), the *component* reference

— AUTOSAR CONFIDENTIAL —

+component

1

0..1

AUTOSAR CP Release 4.4.0

Identifiable

atpContextElement}

AtpInstanceRef

AtpPrototype

{ordered, subsets

ExecutableEntity

+ reentrancyLevel: ReentrancyLevelEnum [0..1]

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+ minimumStartInterval: TimeValue

«enumeration» ExecutionTimeTypeEnum

 net gross

ComponentInCompositionInstanceRef

SwComponentPrototype

+contextComponent 0..\*

{redefines atpTarget}

*Class* **ExecutionTimeConstraint**

executionTimeType:

external calls to other entities.

*Attribute Type Mul. Kind Note*

external calls.

component [SwComponent](#page-221-1)

executionTime Type

[Prototype](#page-221-1)

[Enum](#page-154-2)

*Enumeration* **ExecutionTimeTypeEnum**

*Literal Description*

<span id="page-154-1"></span>**8 Application Notes**

155 of 230

[ExecutionTimeType](#page-154-2)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionTimeConstraint *Note* An ExecutionTimeConstraint is used to specify the execution time of the referenced ExecutableEntity in the referenced component. A minimum and maximum execution time can be defined.

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-21-2)*, *[Traceable](#page-227-0)*

maximum MultidimensionalTime 0..1 aggr The maximum execution time. minimum MultidimensionalTime 0..1 aggr The minimum execution time.

*Note* Specifies the type of the execution time constrained by ExecutionTimeConstraint.

interruption and and including external calls.

interruption and without any external calls.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

describes the use of external VFB events in more detail.

executable [ExecutableEntity](#page-208-1) 1 ref The referenced ExecutableEntity for the ExecutionTime

<span id="page-154-2"></span>**Table 7.24: ExecutionTimeConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::ExecutionTimeConstraint

gross Indicates that the given execution time is the time used to execute the ExecutableEntity without any

net Indicates that the given execution time is the time used to execute the ExecutableEntity without any

**Table 7.25: ExecutionTimeTypeEnum**

This chapter outlines two application examples describing a potential approach to use the Specification of Timing Extensions in a practical way. Furthermore, chapter [8.3](#page-182-0)

— AUTOSAR CONFIDENTIAL —

<span id="page-154-0"></span>Two types of execution time semantics can be used. The desired semantics can be set by the attribute

The "net" execution time is the time used to execute the ExecutableEntity without interruption and without

The "gross" execution time is the time used to execute the ExecutableEntity without interruption including

The time to execute the ExecutableEntity including interruptions by other entities and including external calls is commonly called "response time". The TimingExtensions provide the concept of event chains and latency constraints for that purpose. An event chain from the start of the entity to the termination of the entity with according latency constraint represents a response time constraint for that executable entity.

Constraint.

0..1 iref The component that containts the referenced Executable

1 attr Specifies the type of the execution time constrained by

ExecutionTimeConstraint,

Entity for the ExecutionTimeConstraint. If the entity is in a basic software module no component must be provided.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-155-0"></span>**8.1 Component integration**

basis of an integration scenario.

**ponents**

156 of 230

for implementing this software component are given, too.

One of the main concerns for the usage of the AUTOSAR development methodology and AUTOSAR exchange formats is the need of OEMs and suppliers to exchange specification data in a machine-readable, reliable and straightforward way in order for example to integrate components in systems. The primary purpose of the "Specification of Timing Extensions" is to facilitate requesting a specific timing behavior of such components. And this topic is described in this section in more detailed based on the

Integrating a software component instance delivered by an external party requires the provision of timing information related to this component. As this information can be attached to specific [SwComponentType](#page-221-0), with regards to its communication partners, the according view [VfbTiming](#page-24-0) (see [3.2\)](#page-22-0) is used. Additionally, specific timing constraints

<span id="page-155-1"></span>**Figure 8.1: A Sensor ECU connected with a FlexRay Network and three software com-**

Figure [8.1](#page-155-1) outlines the scenario in a demonstrative way. The shown ECU holds three software components: the first one, called "Sensor SW-C", reads data from a hardware sensor; the second one, called "Conditioning SW-C", performs signal data conditioning like filtering and averaging. And last but not least, the third one, called '"Output SW-C", converts internal data representations (like 32bit Float) to ready-to-send data representations (like UInt16). As certain requirements for sensor data conditioning as an input for several other functions within the vehicle exist, the software component

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

"Conditioning SW-C" may be delivered by the OEM, directly. A partial description of

**Listing 8.1: Software Component Descriptions and Interface Definitions**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/**Datatypes**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/**Datatypes**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/**Datatypes**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/**Datatypes**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/**Datatypes**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/**Datatypes**/

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-156-0"></span>these components, ports, and interfaces is shown in listing [8.1.](#page-156-0)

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

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

157 of 230

**</SENDER-RECEIVER-INTERFACE>**

**<CATEGORY /> <DATA-ELEMENTS>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE>**

**UInt16</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**UInt16</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**UInt16</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>SensorPackage</SHORT-NAME>**

**<SENSOR-ACTUATOR-SW-COMPONENT-TYPE>**

**<SHORT-NAME>SensorComponent</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<AR-PACKAGE>**

**<ELEMENTS>**

**<PORTS>**

**</PORTS>**

**<PORTS>**

**</PORTS>**

**<PORTS>**

158 of 230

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

**</R-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**<SHORT-NAME>InternalSensorData</SHORT-NAME>**

**<SHORT-NAME>SensorBehavior</SHORT-NAME>**

**<SHORT-NAME>ConditioningComponent</SHORT-NAME>**

**<SHORT-NAME>SensorRunnable</SHORT-NAME>**

**<SHORT-NAME>UnprocessedSensorData</SHORT-NAME>**

**<SHORT-NAME>ProcessedSensorData</SHORT-NAME>**

**<SHORT-NAME>ConditioningBehavior</SHORT-NAME>**

**<SHORT-NAME>UnprocessedSensorData</SHORT-NAME>**

**<SHORT-NAME>ProcessedSensorData</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ **Interfaces**/**InternalSensorData</REQUIRED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ **Interfaces**/**OutputSensorData</PROVIDED-INTERFACE-TREF>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>ConditioningRunnable</SHORT-NAME>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ **Interfaces**/**InternalSensorData</REQUIRED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ **Interfaces**/**InternalSensorData</PROVIDED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ **Interfaces**/**InternalSensorData</PROVIDED-INTERFACE-TREF>**

**</PORTS>**

**<INTERNAL-BEHAVIORS>**

**<RUNNABLES>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<COMPONENTS>**

**</COMPONENTS>**

**</ELEMENTS> </AR-PACKAGE>**

scenario.

159 of 230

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

**<SHORT-NAME>OutputBehavior</SHORT-NAME>**

**<SHORT-NAME>TopLevelComposition</SHORT-NAME>**

**<SHORT-NAME>sensorComponent</SHORT-NAME>**

**<SHORT-NAME>outputComponent</SHORT-NAME>**

**<SHORT-NAME>conditioningComponent</SHORT-NAME> <TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ **SensorPackage**/**ConditioningComponent</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ **SensorPackage**/**OutputComponent</TYPE-TREF>**

In addition to this, receiving the sensor data by other ECUs, which are not shown in the figure, requires this data to fulfill certain timing requirements regarding their maximum age, for example. Mapped to the figure this means that the blue data path drawn shall has a specific temporal length. This requirement is the other hand side of the actual

The software component "Conditioning SW-C" is delivered by the OEM for the sake of implementing special filtering or averaging algorithms applied on the measured sensor data. Thus, the mapping of software component to this ECU is fixed, already. To fulfill certain non-functional requirements, the implementing [RunnableEntity](#page-217-0) of software component "Conditioning" needs to be executed straight away after [RunnableEntity](#page-217-0) of component "Sensor SW-C" and right before [RunnableEntity](#page-217-0) of component "Output SW-C". In addition, the Tier-1 needs information about the execution times of the runnable entity he has to expect when integrating the software component "Conditioning SW-C". Specifying this can be done by describing the measured (or simulated, estimated, etc.) execution times of the [RunnableEntity](#page-217-0). The following subsections give

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<TYPE-TREF DEST=**"SENSOR-ACTUATOR-SW-COMPONENT-TYPE"**>**/ **SensorPackage**/**SensorComponent</TYPE-TREF>**

**<SHORT-NAME>OutputRunnable</SHORT-NAME>**

a brief idea how this can be accomplished by utilizing the capabilities of the AUTOSAR

At first, timing descriptions and constraints on VFB level are defined. The component "Conditioning SW-C" receives data via its required port "UnprocessedSensorData" at a specific point in time. This point is denoted by the event "ConditioningReceived", whereas the event "ConditioningSent" denotes the point in time data is sent via the provided port "ProcessedSensorData". To prescribe a "maximum age" for the reading input the [LatencyTimingConstraint](#page-129-0) is used. For this, the *external* event "Sensor-DataProduced" is defined. Based on this, an event chain between this external event "SensorDataProduced" and the "ConditioningReceived" event is specified — the event "SensorDataProduced" plays the role of the stimulus event and the event "ConditioningReceived" is playing the role of the response event with regard to the specified event chain. The latency timing constraint is pointing to this event chain. The representation of the events, event chain and the corresponding timing constraint is shown in listing

**Listing 8.2: LatencyConstraint and related events on VfbTiming view**

**<SHORT-NAME>ConditioningReceived</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**SensorPackage**/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**SensorPackage**/

**ConditioningComponent**/**UnprocessedSensorData</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **InternalSensorData**/**internValueX</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**ConditioningComponent**/**ProcessedSensorData</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **InternalSensorData**/**internValueX</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**ConditioningComponent**/**UnprocessedSensorData</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **InternalSensorData**/**internValueX</DATA-ELEMENT-REF>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<SHORT-NAME>SensorVfbTiming</SHORT-NAME>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>true</IS-EXTERNAL>**

**<SHORT-NAME>ConditioningSent</SHORT-NAME>**

**<SHORT-NAME>SensorDataProduced</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**SensorPackage**/

— AUTOSAR CONFIDENTIAL —

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

Specification of Timing Extensions.

**<VFB-TIMING>**

**<TIMING-DESCRIPTIONS>**

<span id="page-159-0"></span>**8.1.1 VFB view**

<span id="page-159-1"></span>[8.2.](#page-159-1)

160 of 230

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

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

**<SHORT-NAME>ConditioningRunnableRef</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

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

**</SUCCESSOR-REFS>**

**<COMPONENT-IREF>**

161 of 230

**EXECUTABLE-REF>**

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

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

**RESPONSE-REF>**

**<SHORT-NAME>InputVfbChain</SHORT-NAME>**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**TimingPackage**/**SensorVfbTiming**/**SensorDataProduced</STIMULUS**

**TimingPackage**/**SensorVfbTiming**/**InputVfbChain</SEGMENT-REF**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/

**conditioningComponent</TARGET-COMPONENT-REF>**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage**/ **ConditioningComponent**/**ConditioningBehavior**/

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/ **SensorPackage**/**TopLevelComposition**/**outputComponent</**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage**/ **OutputComponent**/**OutputBehavior**/**OutputRunnable</**

**TimingPackage**/**SensorVfbTiming**/**EOC1**/**OutputRunnableRef**

**SensorPackage**/**TopLevelComposition**/

**ConditioningRunnable</EXECUTABLE-REF>**

**<SHORT-NAME>OutputRunnableRef</SHORT-NAME>**

**</COMPONENT-IREF>**

**<SUCCESSOR-REFS>**

**</SUCCESSOR-REFS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**</EXECUTION-ORDER-CONSTRAINT>**

<span id="page-161-1"></span>the [ExecutionOrderConstraint](#page-143-0) is shown in listing [8.3.](#page-161-1)

**<EXECUTION-ORDER-CONSTRAINT> <SHORT-NAME>EOC1</SHORT-NAME>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**<EOC-EXECUTABLE-ENTITY-REF>**

**TARGET-COMPONENT-REF>**

**<ORDERED-ELEMENTS>**

**</ORDERED-ELEMENTS>**

**</TIMING-REQUIREMENTS>**

**</VFB-TIMING>**

<span id="page-161-0"></span>**8.1.2 ECU view**

162 of 230

**EXECUTABLE-REF> </EOC-EXECUTABLE-ENTITY-REF>**

**</SUCCESSOR-REF>**

**TARGET-COMPONENT-REF>**

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ **SensorPackage**/**TopLevelComposition</COMPONENT-REF>**

After generating the ECU extract, implementation related details of the ECU are available and execution order constraints for the mapped software components — more precise, their runnable entities — exist. For the sake of easiness, each software component implements one [RunnableEntity](#page-217-0). Constraining their execution order using

**Listing 8.3: Execution Order Constraint for Three Runnable Entities**

**<SHORT-NAME>SensorRunnableRef</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/ **SensorPackage**/**TopLevelComposition**/**sensorComponent</**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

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

Another typical constraint describes the maximum time to be elapsed for sending data on the bus. Therefore, an event "DataTransmitted" representing the point in time the data is sent on the bus is specified using the event type [TDEventFrame](#page-81-1) (listing [8.4\)](#page-162-0). Additionally a [TimingDescriptionEventChain](#page-102-0) is specified having "ConditioningSent" as stimulus event and "DataTransmitted" as response event (see listing

**Listing 8.4: Event describing the point in time where data is sent on the bus**

— AUTOSAR CONFIDENTIAL —

**<FRAME-REF DEST=**"FLEXRAY-FRAME"**>**/**SystemDescriptionPackage**/

**SystemDescriptionPackage**/**SampleFrCluster**/**FrChannel110MBit<**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<PHYSICAL-CHANNEL-REF DEST=**"FLEXRAY-PHYSICAL-CHANNEL"**>**/

**<SHORT-NAME>DataTransmitted</SHORT-NAME>**

**SensorFrame</FRAME-REF>**

**/PHYSICAL-CHANNEL-REF>**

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

**<TD-EVENT-FRAME>**

<span id="page-162-0"></span>[8.5\)](#page-163-2).

163 of 230

**EXECUTABLE-REF> </EOC-EXECUTABLE-ENTITY-REF>**

**</SUCCESSOR-REF>**

**TARGET-COMPONENT-REF>**

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**<TD-EVENT-TYPE>FRAME**-**TRANSMITTED**-**ON**-**BUS</TD-EVENT-TYPE>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-TYPE>**

**TimingPackage**/**SensorEcuTiming**/**SensorEcuChain</SCOPE-REF>**

**<RESPONSE-REF DEST=**"TD-EVENT-FRAME"**>**/**TimingPackage**/ **SensorEcuTiming**/**DataTransmitted</RESPONSE-REF>**

The constraint prescribing the maximum latency between the point in time the stimulus event occurs and the point in time the response event occurs is shown in listing [8.6.](#page-163-3)

<span id="page-163-3"></span>**Listing 8.6: Latency constraint prescribing the maximum latency of sending path within**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

This example illustrates an example for the definition of timing constraints in an engine management system. Although the system is simplified to be included within this

The example system is an air mass controlled gasoline internal combustion engine control system. Roughly, the functionality of software components can be categorized

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>SensorEcuLatency</SHORT-NAME>**

**<CSE-CODE-FACTOR>**400**</CSE-CODE-FACTOR>**

**TimingPackage**/**SensorVfbTiming**/**ConditioningSent</STIMULUS-**

**TimingPackage**/**SensorEcuTiming**/**SensorEcuChain</SEGMENT-**

<span id="page-163-2"></span>**Listing 8.5: Event chain describing the sending path of data**

**<SHORT-NAME>SensorEcuChain</SHORT-NAME>**

**</TD-EVENT-FRAME>**

**REF>**

**<SEGMENT-REFS>**

**REF> </SEGMENT-REFS>**

**<TIMING-REQUIREMENTS>**

**<MAXIMUM>**

**</MAXIMUM>**

<span id="page-163-0"></span>**8.2 Engine control**

as described in the following:

<span id="page-163-1"></span>**8.2.1 Overview**

164 of 230

**</TIMING-REQUIREMENTS>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

chapter it is based on a real world example in its basic concepts.

**the ECU**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**Sensors** Three [SensorActuatorSwComponentType](#page-221-2)s called "MassAirFlowSen-

**Application Based Calculation** Most [ApplicationSwComponentType](#page-196-2)s calculate

**Actuators** The control of the actuators is encapsulated by the [SensorActuator-](#page-221-2)

**Engine Mode and Control** The engine can be operated in different operation modes.

**Miscellaneous** The [AtomicSwComponentType](#page-196-0) "InjBatVoltCorrectionSensor" pro-

Since giving a complete overview of the system would result in an highly connected graph, Figure [8.2](#page-165-1) shows a simplified sketch of the [System](#page-225-0) because a detailed presentation of such a system would go far beyond the scope of this section. The blue colored lines show important signal paths that are considered to be important for timing

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

analysis and are typically subject to be constrained by timing requirements.

vides the input from the battery voltage sensor. The [AtomicSwComponent-](#page-196-0)[Type](#page-196-0)"CylNumObserver" is checking whether a change in the cylinder number is sensed and afterwards schedules the application based calculation. In this example application it is assumed that the cylinder number is provided externally

in the most important control factors.

tor".

165 of 230

"TransientFuelMass", "Ignition", and "TotalFuelMass".

for application calculation during idle speed.

within a rate of 2,5ms.

sor", "AcceleratorPedalSensor", and "ThrottleSensor" are responsible for reading

the new control factors for the engine. In summary these components are "AcceleratorPedalVoter", "ThrottleController", "ThrottleChange", "BaseFuelMass",

[SwComponentType](#page-221-2)s "ThrottleActuator", "InjectionActuator", and "IgnitionAcuta-

The [AtomicSwComponentType](#page-196-0) "OperatingMode" includes a state machine which decides what setting for the application based calculation is used depending on the current mode, for example normal drive, idle speed, etc. Similar values are delivered by the "IdleSpeedControl" which determines important inputs

<span id="page-165-1"></span>**Figure 8.2: Rough sketch of an internal combustion engine control system including**

Assumed the following timing requirements are stated and imposed on the sketched

1. When the position of the accelerator pedal changes then the throttle shall be

2. The maximum age of the throttle position value tolerated by the application soft-

3. The calculation of ignition timing shall be completed latest 50ms after the a

4. The calculation of the ignition timing shall be completed 3ms after the [BswIn](#page-201-1)[terruptEntity](#page-201-1) of the Basic Software Module called "Camshaft" has been ac-

5. For each cylinder the calculation of the corresponding injection mass shall be activated every 20ms (50Hz) and shall be completed not later than 20ms after its

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

change of the position of the accelerator pedal has been detected.

**important signal flow paths.**

<span id="page-165-0"></span>**8.2.2 Timing Requirements**

actuated within 30ms.

ware shall not exceed 10ms.

engine control application:

tivated.

activation.

166 of 230

The listed requirements above need to be transformed into timing requirements captured by the capabilities of the AUTOSAR Specification of Timing Extensions. The following subsections present how the timing models look alike for every of those re-

It should be understood that the requirements from section [8.2.2](#page-165-0) can be mapped to timing constraints that reference different parts of the system. Since a comprehensive and detailed overview of the whole system would go beyond the scope of this section only the important parts of the system and its timing are given to convey the idea behind using the AUTOSAR Specification of Timing Extensions for each presented

The requirements 1 to 3 are expressed in the VFB view respectively VFB Timing ([Vf-](#page-24-0)

Figure [8.3](#page-167-0) shows the simplified signal flow and involved components. It has been identified that the critical path of execution has an effect on four software components. The sensor software component "AccelleratorPedal" is responsible for reading in the signal and passes it to the application software component "AccelleratorPedalVoter". Afterwards the processed signal is further processed in the application software component "ThrottleController" until it is finally sent to the actuator via the actuator software component "ThrottleActuator". For specification of the timing constraint a timing description event chain must be defined along with the appropriate timing description events. These timing descriptions and timing constraints are presented in listing [8.7](#page-167-1) and cover

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-166-0"></span>**8.2.3 Formal description of timing constraints in VFB View**

quirements.

timing requirement.

<span id="page-166-1"></span>**8.2.3.1 Requirement 1**

the whole path from the sensor to the actuator.

[bTiming](#page-24-0)).

167 of 230

<span id="page-167-0"></span>**Figure 8.3: Involved components for signal flow from "AcelleratorPedal" to "ThrottleAc-**

Since a timing constraint is imposed on the "sensor to actuator" communication the chosen constraint is a [LatencyTimingConstraint](#page-129-0) and its type is "Reaction". Also note that the overall timing event chain references all event chain segments the event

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

<span id="page-167-1"></span>chain consists of.

168 of 230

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

169 of 230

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

170 of 230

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

171 of 230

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

<span id="page-171-0"></span>**8.2.3.2 Requirement 2**

nents.

172 of 230

**</TIMING-REQUIREMENTS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>TimingChain1AllSegLatency</SHORT-NAME>**

**<CSE-CODE-FACTOR>**28**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**30**</CSE-CODE-FACTOR>**

**<LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1AllSeg</SCOPE-REF>**

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/**Components**/

Requirement 2 specifies a typical timing constraint concerning the age of data provided by a sensor. For calculation in the [AtomicSwComponentType](#page-196-0) called "BaseFuelMass" — which is here chosen as an example of the application software — a maximum age of input data concerning the throttle angle must be guaranteed. The sensor value is determined in the [SensorActuatorSwComponentType](#page-221-2) called "ThrottleSensor" and is passed to the application software. Figure [8.4](#page-172-0) shows all involved software compo-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**1**</CSE-CODE>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**EngineControl</COMPONENT-REF>**

<span id="page-172-0"></span>**Figure 8.4: Involved components for signal flow from "ThrottleSensor" to application**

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

<span id="page-172-1"></span>[8.8.](#page-172-1)

173 of 230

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

174 of 230

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SHORT-NAME>TimingChain2Seg0</SHORT-NAME>**

**<SHORT-NAME>TimingChain2Seg1</SHORT-NAME>**

**<SHORT-NAME>TimingChain2AllSeg</SHORT-NAME>**

**</MAXIMUM>**

**</VFB-TIMING>**

<span id="page-174-0"></span>**8.2.3.3 Requirement 3**

<span id="page-174-2"></span>**ment 3.**

175 of 230

**<VFB-TIMING>**

**<TIMING-DESCRIPTIONS>**

**</TIMING-REQUIREMENTS>**

sisting of timing descriptions and timing constraints.

**</LATENCY-TIMING-CONSTRAINT>**

In requirement 3 a more complex timing description event chain is constrained. The first part of the event chain is already defined in the context of requirement 1. Thus, one can reference the set of defined events as well as the already specified timing description event chains. The second part of the event chain captures the feedback in the system that observes the sensor, in particular "ThrottleSensor". Please note that all events must have a functional dependency, so it is important to understand that the [SensorActuatorSwComponentType](#page-221-2) "ThrottleSensor" must utilize up-to-date information of the [SensorActuatorSwComponentType](#page-221-2) "ThrottleActuator". Figure [8.5](#page-174-1) shows the entire signal path and listing [8.9](#page-174-2) presents the entire timing information con-

<span id="page-174-1"></span>**Figure 8.5: Involved components for signal flow from sensor software component "AccelleratorPedal" to actuator software component "IgnitionActuator" for timing require-**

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

176 of 230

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

177 of 230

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

respectively ECU Timing ([EcuTiming](#page-30-3)).

178 of 230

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

<span id="page-177-0"></span>**8.2.4 Formal description of timing constraints in ECU View**

**</OFFSET-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**EngineControlVfbTiming1**/

The stimulus event of the timing description event chain for this requirements is the start of the [BswInterruptEntity](#page-201-1) of the basic software module called "Camshaft". And as a result the runnable entity of the software component "IgnitionActuator" is activated. The response event of the timing description event chain is the termination of the [RunnableEntity](#page-217-0) belonging to the software component "IgnitionActuator" as

<span id="page-178-1"></span>**Figure 8.6: Involved components and control flow for timing requirement 4.**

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

<span id="page-178-0"></span>**8.2.4.1 Requirement 4**

shown in Figure [8.6.](#page-178-1)

<span id="page-178-2"></span>[8.10.](#page-178-2)

179 of 230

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

180 of 230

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

181 of 230

**</TIMING-REQUIREMENTS>**

<span id="page-181-0"></span>**8.2.5 Formal description of timing constraints in SW-C View**

Software Component (SW-C) Timing ([SwcTiming](#page-25-0)).

<span id="page-181-1"></span>**8.2.5.1 Requirement 5**

periodically activated every 20 ms.

**<SWC-TIMING>**

182 of 230

**<CATEGORY />**

**<TIMING-DESCRIPTIONS>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

Requirement 5 refers to execution behavior of a software component's [RunnableEn](#page-217-0)[tity](#page-217-0) and therefore the scope is the Software Component (SW-C) View respectively

The SW-C timing references the internal behavior of [RunnableEntity](#page-217-0) of SW-Cs. Here one reference the [RunnableEntity](#page-217-0) of the software component "Ignition" which is a [ComplexDeviceDriverSwComponentType](#page-205-1). In essence, the stated timing requirement requires firstly that the delay between activation and termination of the [RunnableEntity](#page-217-0) is less than or equal 20 ms and secondly that the [RunnableEn](#page-217-0)[tity](#page-217-0) is triggered at a frequency of 50 Hz which means that the runnable entity is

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

183 of 230

**</TIMING-REQUIREMENTS>**

**SHORT-NAME>**

**<SHORT-NAME>TimingChain5</SHORT-NAME>**

**EngineControlSwcTimingIgnition**/

**EngineControlSwcTimingIgnition**/

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

**<SHORT-NAME>TimingChain5Latency</SHORT-NAME>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

<span id="page-182-0"></span>**8.3 Describing and Constraining Sensor and Actuator Timing**

Chapter [5.1](#page-67-0) describes the specification of VFB timing description events and introduces the attribute [isExternal](#page-68-4) of such events. If the attribute is set to TRUE,

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**IngnitionBehavior**/**IgnitionTimingCalculation</RUNNABLE-REF>**

then the event is considered to be *external*, which means that the event is supposed to occur on the physical sensor and/or actuator a [SensorActuatorSwCompo](#page-221-2)[nentType](#page-221-2), a [ComplexDeviceDriverSwComponentType](#page-205-1) and [EcuAbstraction-](#page-208-2)[SwComponentType](#page-208-2) is dealing with. This chapter describes how this attribute is used to describe events for sensor and actuator timing, how the different events of such kind relate to each other in event chains, and how the timing can be constrained using

One of the important purposes of the Timing Extensions is to specify end-to-end timing constraints already in early development phases. However, in the VFB view there does not exist such elements like physical sensors, physical actuators, or other hardware related elements to attach events to. Therefore, timing description events related to the VFB View can be used to declare "external" events. For sensor and actuator timing four cases can be distinguished: external events can be observed between a [SensorAc](#page-221-2)[tuatorSwComponentType](#page-221-2) and a [ComplexDeviceDriverSwComponentType](#page-205-1), as well as between a [SensorActuatorSwComponentType](#page-221-2) and an [EcuAbstraction-](#page-208-2)

In this case the [SensorActuatorSwComponentType](#page-221-2) receives data from the [EcuAbstractionSwComponentType](#page-208-2) or [ComplexDeviceDriverSwComponent-](#page-205-1)[Type](#page-205-1) through a sender-receiver interface via its required port. Two events [TDEvent-](#page-69-2)[VariableDataPrototype](#page-69-2), indicating the receipt of data, are specified and both referencing the same required port and pointing to the the same [VariableDataProto](#page-228-1)[type](#page-228-1). The attribute [isExternal](#page-68-4) of one of those events is set to TRUE and the same

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-221-2). And the notion is that the

In this case the [SensorActuatorSwComponentType](#page-221-2) sends data to the [EcuAbstractionSwComponentType](#page-208-2) or [ComplexDeviceDriverSwComponent-](#page-205-1)[Type](#page-205-1) through a S/R interface via its provided port. Two events [TDEventVariable-](#page-69-2)[DataPrototype](#page-69-2), indicating the sending of data, are specified and both referencing the same provided port and pointing to the the same [VariableDataPrototype](#page-228-1). The attribute [isExternal](#page-68-4) of one of those events is set to TRUE and the same attribute of

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the sending of the data via the corresponding

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

external event occurs before the event indicating the receipt of data.

<span id="page-183-1"></span>**8.3.2 External Event of an Actuator accessed via S/R**

[TimingConstraint](#page-21-2)s.

[SwComponentType](#page-208-2).

<span id="page-183-0"></span>**8.3.1 External Event of a Sensor accessed via S/R**

attribute of the other event is set to FALSE.

the other event is set to FALSE.

184 of 230

provided port of the [SensorActuatorSwComponentType](#page-221-2). And the notion is that the

In this case the [SensorActuatorSwComponentType](#page-221-2) receives data from the [EcuAbstractionSwComponentType](#page-208-2) or [ComplexDeviceDriverSwComponent-](#page-205-1)[Type](#page-205-1) through a C/S interface on its required port. Two events [TDEventOperation](#page-71-0), indicating the receipt of the results of such an operation call, are specified and both referencing the same required port and pointing to the the same [ClientServerOp](#page-205-0)[eration](#page-205-0). The attribute [isExternal](#page-68-4) of one of those events is set to TRUE and the

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-221-2). And the notion is that the external event occurs before the event indicating the receipt of the result of the opera-

In this case the [SensorActuatorSwComponentType](#page-221-2) sends data to the [EcuAbstractionSwComponentType](#page-208-2) or [ComplexDeviceDriverSwComponent-](#page-205-1)

Two events [TDEventOperation](#page-71-0), indicating the invocation of the such an operation call, are specified and both referencing the same required port and pointing to the the same [ClientServerOperation](#page-205-0). The attribute [isExternal](#page-68-4) of one of those events

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-221-2). And the notion is that the

To express an end-to-end sensor or actuator timing description event chain that also comprises hardware related latencies, already at VFB level, it is necessary to set the attribute [isExternal](#page-68-4) of the stimulus and/or response accordingly. The overall endto-end timing description event chain thus also comprises the "Input Latency" and/or

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

event indicating the invocation of the operation occurs before the external event.

<span id="page-184-2"></span>**8.3.5 Considering hardware I/O latency of EventChains at VFB-level**

is set to TRUE and the same attribute of the other event is set to FALSE.

event indicating the sending of data occurs before the external event.

<span id="page-184-0"></span>**8.3.3 External Event of a Sensor accessed via C/S**

same attribute of the other event is set to FALSE.

<span id="page-184-1"></span>**8.3.4 External Event of an Actuator accessed via C/S**

[Type](#page-205-1) through a C/S interface on its required port.

tion call.

the "Output Latency".

185 of 230

The input latency is defined as the time latency between the point in time where the data is generated by a hardware I/O (e.g. a physical sensor) and the point in time where it is available for the application component, e.g. a [SensorActuatorSwCom](#page-221-2)[ponentType](#page-221-2). The input latency is the time between the two events described in [8.3.1](#page-183-0)

The output latency is defined as the time latency between the point in time where the data is sent by the application component, e.g. a [SensorActuatorSwComponent-](#page-221-2)[Type](#page-221-2), and the point in time where it is consumed by a hardware I/O (e.g. a physical actuator). The output latency is the time between the two events described in [8.3.2](#page-183-1)

The input or output latency can, for example, be modeled as event chain playing the role of a segment of the overall end-to-end chain. The overall end-to-end chain and also the input and output event chain segments can have attached timing constraints. This way either the overall end-to-end timing behavior or only the input and output

<span id="page-185-4"></span>**A.1 Constraint History of this Document related to AUTOSAR**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

behavior including hardware delay can be constrained already at VFB-level.

<span id="page-185-3"></span>**A History of Constraints and Specification Items**

and [8.3.3,](#page-184-0) respectively, depending on the communication type.

and [8.3.4,](#page-184-1) respectively, depending on the communication type.

<span id="page-185-2"></span>**8.3.6 Constraining Input or Output Latency**

<span id="page-185-0"></span>**8.3.5.1 Input latency**

<span id="page-185-1"></span>**8.3.5.2 Output latency**

**R4.0.1**

186 of 230

<span id="page-185-5"></span>**A.1.1 Changed Constraints in R4.0.1**

<span id="page-185-6"></span>**A.1.2 Added Constraints in R4.0.1**

No constraints were added in this release.

No constraints were changed in this release.

<span id="page-186-0"></span>**A.1.3 Deleted Constraints in R4.0.1**

**R4.0.2**

**R4.0.3**

**Number Heading**

187 of 230

No constraints were deleted in this release.

<span id="page-186-2"></span>**A.2.1 Changed Constraints in R4.0.2**

<span id="page-186-3"></span>**A.2.2 Added Constraints in R4.0.2**

No constraints were added in this release.

<span id="page-186-4"></span>**A.2.3 Deleted Constraints in R4.0.2**

No constraints were deleted in this release.

<span id="page-186-6"></span>**A.3.1 Changed Constraints in R4.0.3**

<span id="page-186-7"></span>**A.3.2 Added Constraints in R4.0.3**

[\[constr\\_4500\]](#page-91-1) Restricted usage of functions

[\[constr\\_4501\]](#page-91-0) Application rule for the occurrence expression [\[constr\\_4502\]](#page-92-2) Use references only as function operands

[\[constr\\_4504\]](#page-131-1) Restricted usage of [AgeConstraint](#page-131-0)

No constraints were changed in this release.

The constraints listed in the table below were added in this release.

[\[constr\\_4505\]](#page-123-0) Specifying minimum and maximum number of occurrences [\[constr\\_4506\]](#page-123-1) Specifying minimum inter-arrival time and pattern length [\[constr\\_4507\]](#page-123-2) Specifying pattern length, pattern jitter and patter period

No constraints were changed in this release.

<span id="page-186-1"></span>**A.2 Constraint History of this Document related to AUTOSAR**

<span id="page-186-5"></span>**A.3 Constraint History of this Document related to AUTOSAR**

[\[constr\\_4503\]](#page-98-2) Restricted usage of [AutosarOperationArgumentInstance](#page-95-0) for Content Filter

**Table A.1: Added Constraints in R4.0.3**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-187-0"></span>**A.3.3 Deleted Constraints in R 4.0.3**

<span id="page-187-2"></span>**A.4.1 Changed Constraints in R4.1.1**

<span id="page-187-3"></span>**A.4.2 Added Constraints in R4.1.1**

[\[constr\\_4509\]](#page-32-1) Only [VfbTiming](#page-24-0) shall be a Blueprint

[\[constr\\_4516\]](#page-103-5) Specifying event chain segments

[\[constr\\_4519\]](#page-120-1) Specifying [patternLength](#page-119-1)

chains

[Group](#page-144-0)

188 of 230

[\[constr\\_4511\]](#page-77-3) Validity of referencing [RunnableEntity](#page-217-0) [\[constr\\_4512\]](#page-77-4) Validity of referencing [VariableAccess](#page-228-2)

[\[constr\\_4517\]](#page-103-6) Referencing no further event chain segments

[\[constr\\_4523\]](#page-149-1) Specifying attributes [maxCycles](#page-144-6) and [maxSlots](#page-144-7) [\[constr\\_4524\]](#page-149-2) Referencing [TimingDescriptionEvent](#page-66-0)

[cutableEntityRefGroup](#page-144-0)s

[\[constr\\_4520\]](#page-137-2) Specifying attribute [synchronizationConstraintType](#page-132-5) [\[constr\\_4521\]](#page-135-3) Specifying attribute [synchronizationConstraintType](#page-132-5)

**R4.1.1**

**Number Heading**

**Number Heading**

No constraints were changed in this release.

<span id="page-187-1"></span>**A.4 Constraint History of this Document related to AUTOSAR**

[\[constr\\_4504\]](#page-131-1) The [AgeConstraint](#page-131-0) is no longer restricted to events of type [TDEventVariable-](#page-69-2)

**Table A.2: Changed Constraints in R4.1.1**

[\[constr\\_4508\]](#page-32-0) [TDEventVfb](#page-68-2) shall reference [PortPrototypeBlueprint](#page-215-1) only in Blueprints

[\[constr\\_4513\]](#page-137-1) [SynchronizationTimingConstraint](#page-132-0) shall reference at least two events [\[constr\\_4514\]](#page-135-2) [SynchronizationTimingConstraint](#page-132-0) shall reference at least two event chains

[\[constr\\_4518\]](#page-103-7) Specifying [stimulus](#page-102-3) event and [response](#page-102-4) event of first and last event chain segment

[\[constr\\_4522\]](#page-133-4) [SynchronizationTimingConstraint](#page-132-0) shall either reference events or event

[\[constr\\_4529\]](#page-152-3) Number of nested elements referenced by the *root* [EOCExecutableEntityRef-](#page-144-0)

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[constr\\_4525\]](#page-146-2) Precedence of successor relationships successor and [directSuccessor](#page-144-5) [\[constr\\_4526\]](#page-152-0) Specifying [maxCycles](#page-144-6) and [maxSlots](#page-144-7) in a Repetitive Execution Order Constraint [\[constr\\_4527\]](#page-152-1) Referencing [TimingDescriptionEvent](#page-66-0) in a Repetitive Execution Order Constraint [\[constr\\_4528\]](#page-152-2) The *root* [EOCExecutableEntityRefGroup](#page-144-0) shall reference only [EOCExe-](#page-144-0)

[\[constr\\_4515\]](#page-102-1) Specifying stimulus and response in [TimingDescriptionEventChain](#page-102-0)

[\[constr\\_4510\]](#page-77-2) Specifying references to [RunnableEntity](#page-217-0) and [VariableAccess](#page-228-2)

[DataPrototype](#page-69-2) only. All events indicating the receipt and reading of data can be

The constraints listed in the table below were changed in this release.

referenced by the [AgeConstraint](#page-131-0).

The constraints listed in the table below were added in this release.

[\[constr\\_4530\]](#page-152-4) An [EOCExecutableEntityRefGroup](#page-144-0) representing a cycle shall reference only [EO-](#page-144-4)

[\[constr\\_4531\]](#page-152-5) Number of nested elements referenced by [EOCExecutableEntityRefGroup](#page-144-0) rep-

**Table A.3: Added Constraints in R4.1.1**

<span id="page-188-1"></span>**A.5 Constraint History of this Document related to AUTOSAR**

[CExecutableEntityRef](#page-144-4)s

resenting a cycle

<span id="page-188-0"></span>**A.4.3 Deleted Constraints in R4.1.1**

**R4.1.2**

**Number Heading**

No constraints were deleted in this release.

<span id="page-188-2"></span>**A.5.1 Changed Constraints in R4.1.2**

<span id="page-188-3"></span>**A.5.2 Added Constraints in R4.1.2**

No constraints were changed in this release.

The constraints listed in the table below were added in this release.

[\[constr\\_4537\]](#page-146-7) References among elements in an [ExecutionOrderConstraint](#page-143-0)

[\[constr\\_4543\]](#page-113-1) Maximum value of the parameter [minimumInterArrivalTime](#page-112-5)

[\[constr\\_4538\]](#page-149-3) Hierarchical Execution Order Constraint: [EOCExecutableEntityRef](#page-144-4) and [EOCEx-](#page-144-4)

[\[constr\\_4539\]](#page-152-6) The successor relationships successor and [directSuccessor](#page-144-5) shall not be used

[\[constr\\_4541\]](#page-148-2) [EOCExecutableEntityRef](#page-144-4) shall reference [ExecutableEntity](#page-208-1) in Ordinary Exe-

[\[constr\\_4542\]](#page-149-4) [EOCExecutableEntityRef](#page-144-4) shall reference [ExecutableEntity](#page-208-1) in Hierarchical

**Table A.4: Added Constraints in R4.1.2**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[ecutableEntityRef](#page-144-4) shall be target or source of a successor relationship

[\[constr\\_4534\]](#page-146-5) Maximum number of [directSuccessor](#page-144-5) relationships

[\[constr\\_4536\]](#page-146-6) Compatible recurrence of any [ExecutableEntity](#page-208-1)

[\[constr\\_4532\]](#page-146-3) Successor relationship is not self-referencing [\[constr\\_4533\]](#page-146-4) Maximum number of successor relationships

[\[constr\\_4540\]](#page-152-7) [maxCycles](#page-144-6) and [maxSlots](#page-144-7) shall not be zero

Execution Order Constraint

cution Order Constraint

<span id="page-188-4"></span>**A.5.3 Deleted Constraints in R4.1.2**

189 of 230

No constraints were deleted in this release.

[constr\_4535] Same Mode of any [ExecutableEntity](#page-208-1)

<span id="page-189-0"></span>**A.6 Constraint History of this Document related to AUTOSAR**

<span id="page-189-4"></span>**A.7 Constraint History of this Document related to AUTOSAR**

[\[constr\\_4528\]](#page-152-2) The *root* [EOCExecutableEntityRefGroup](#page-144-0) shall reference only [EOCExe-](#page-144-0)

[\[constr\\_4530\]](#page-152-4) An [EOCExecutableEntityRefGroup](#page-144-0) representing a cycle shall reference only [EO-](#page-144-4)

[constr\_4535] An [ExecutionOrderConstraint](#page-143-0) needs to be consistent regarding effective modes

**Table A.5: Changed Constraints in R4.2.1**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[CExecutableEntityRef](#page-144-4)s respectively [EOCEventRef](#page-145-5)s

[\[constr\\_4537\]](#page-146-7) References among elements in an [ExecutionOrderConstraint](#page-143-0)

The constraints listed in the table below were added in this release.

[\[constr\\_4545\]](#page-146-0) Referring either [ExecutableEntity](#page-208-1)s or [AbstractEvent](#page-196-1)s

[\[constr\\_4547\]](#page-146-8) Setting the attribute [permitMultipleReferencesToEE](#page-143-4)

[\[constr\\_4544\]](#page-120-2) Specifying [patternLength](#page-119-1), [patternJitter](#page-119-4) and [patternPeriod](#page-119-3)

The constraints listed in the table below were changed in this release.

[cutableEntityRefGroup](#page-144-0)s

[\[constr\\_4533\]](#page-146-4) Maximum number of successor relationships

[\[constr\\_4534\]](#page-146-5) Maximum number of [directSuccessor](#page-144-5) relationships

[\[constr\\_4536\]](#page-146-6) Compatible recurrence of any [ExecutableEntity](#page-208-1)

**R4.1.3**

**R4.2.1**

**Number Heading**

**Number Heading**

190 of 230

<span id="page-189-1"></span>**A.6.1 Changed Constraints in R4.1.3**

<span id="page-189-2"></span>**A.6.2 Added Constraints in R4.1.3**

No constraints were added in this release.

<span id="page-189-3"></span>**A.6.3 Deleted Constraints in R4.1.3**

No constraints were deleted in this release.

<span id="page-189-5"></span>**A.7.1 Changed Constraints in R4.2.1**

<span id="page-189-6"></span>**A.7.2 Added Constraints in R4.2.1**

[\[constr\\_4546\]](#page-146-1) Setting the attribute [isEvent](#page-143-3)

No constraints were changed in this release.

[\[constr\\_4548\]](#page-148-3) [EOCEventRef](#page-145-5) shall reference [AbstractEvent](#page-196-1) in Ordinary Execution Order Con-

[\[constr\\_4549\]](#page-149-5) [EOCEventRef](#page-145-5) shall reference [AbstractEvent](#page-196-1) in Hierarchical Execution Order Con-

[\[constr\\_4550\]](#page-150-1) A Hierarchical Execution Order Constraint shall have an unambiguous root [EOCExe-](#page-144-0)

**Table A.6: Added Constraints in R4.2.1**

<span id="page-190-1"></span>**A.8 Constraint History of this Document related to AUTOSAR**

<span id="page-190-5"></span>**A.9 Constraint History of this Document related to AUTOSAR**

**Table A.7: Added Constraints in R4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The constraints listed in the table below were changed in this release.

[\[constr\\_4501\]](#page-91-0) Application rule for the occurrence expression

straint

straint

<span id="page-190-0"></span>**A.7.3 Deleted Constraints in R4.2.1**

**R4.2.2**

**R4.3.0**

**Number Heading**

191 of 230

No constraints were deleted in this release.

<span id="page-190-2"></span>**A.8.1 Changed Constraints in R4.2.2**

<span id="page-190-3"></span>**A.8.2 Added Constraints in R4.2.2**

No constraints were added in this release.

<span id="page-190-4"></span>**A.8.3 Deleted Constraints in R4.2.2**

No constraints were deleted in this release.

<span id="page-190-6"></span>**A.9.1 Changed Constraints in R4.3.0**

No constraints were changed in this release.

[cutableEntityRefGroup](#page-144-0)

<span id="page-191-0"></span>**A.9.2 Added Constraints in R4.3.0**

<span id="page-191-1"></span>**A.9.3 Deleted Constraints in R4.3.0**

No constraints were deleted in this release.

<span id="page-191-3"></span>**A.10.1 Changed Constraints in R4.3.1**

<span id="page-191-4"></span>**A.10.2 Added Constraints in R4.3.1**

No constraints were added in this release.

<span id="page-191-5"></span>**A.10.3 Deleted Constraints in R4.3.1**

No constraints were deleted in this release.

<span id="page-191-7"></span>**A.11.1 Changed Constraints in R4.4.0**

<span id="page-191-8"></span>**A.11.2 Added Constraints in R4.4.0**

No constraints were changed in this release.

The constraints listed in the table below were added in this release.

No constraints were changed in this release.

**Number Heading**

**R4.3.1**

**R4.4.0**

192 of 230

The constraints listed in the table below were added in this release.

[\[constr\\_4551\]](#page-92-0) Use only Numericals in [TDEventOccurrenceExpression](#page-94-0)

[\[constr\\_4552\]](#page-98-3) Restricted usage of [AutosarVariableInstance](#page-95-1) for Content Filter

**Table A.8: Added Constraints in R4.3.0**

<span id="page-191-2"></span>**A.10 Constraint History of this Document related to AUTOSAR**

<span id="page-191-6"></span>**A.11 Constraint History of this Document related to AUTOSAR**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Number Heading**

**Number Heading**

**Number Heading**

[\[constr\\_4553\]](#page-64-2) Usage of optional attribute [ignoreOrderAllowed](#page-143-1)

[\[constr\\_4558\]](#page-48-2) Applicability of LET semantics

<span id="page-192-0"></span>**A.11.3 Deleted Constraints in R4.4.0**

<span id="page-192-1"></span>**A.12 Added Specification Items in R4.0.3**

[\[TPS\\_TIMEX\\_00001\]](#page-65-1) Purpose of [TimingDescriptionEvent](#page-66-0) [\[TPS\\_TIMEX\\_00002\]](#page-101-1) Purpose of [TimingDescriptionEventChain](#page-102-0)

[\[TPS\\_TIMEX\\_00005\]](#page-130-1) [AgeConstraint](#page-131-0) to specify age constraints

model

entities

[\[TPS\\_TIMEX\\_00016\]](#page-67-1) Purpose of [TDEventVfb](#page-68-2)

tities [\[TPS\\_TIMEX\\_00021\]](#page-78-1) Purpose of [TDEventCom](#page-79-1)

193 of 230

[\[TPS\\_TIMEX\\_00009\]](#page-31-1) Optional use of timing extensions

rences of events

sender/receiver ports

[\[constr\\_4554\]](#page-63-1) Usage of optional directed association/reference [letInterval](#page-144-1)

[\[constr\\_4559\]](#page-66-5) [category](#page-212-0) of [TimingDescriptionEvent](#page-66-0) shall not be extended [\[constr\\_4560\]](#page-103-2) [category](#page-212-0) of [TimingDescriptionEventChain](#page-102-0) shall not be extended

[\[constr\\_4555\]](#page-66-4) Usage of the category value [LET\\_RELEASE](#page-66-2) in [TimingDescriptionEvent](#page-66-0) [\[constr\\_4556\]](#page-67-2) Usage of the category value [LET\\_TERMINATE](#page-66-3) in [TimingDescriptionEvent](#page-66-0) [\[constr\\_4557\]](#page-103-3) Usage of the category value [LET\\_INTERVAL](#page-103-1) in [TimingDescriptionEventChain](#page-102-0)

**Table A.9: Added Constraints in R4.4.0**

[constr\_4535] An [ExecutionOrderConstraint](#page-143-0) needs to be consistent regarding effective modes

**Table A.10: Deleted Constraints in R4.4.0**

[\[TPS\\_TIMEX\\_00003\]](#page-111-1) [EventTriggeringConstraint](#page-112-2) specifies occurrence behavior respectively

[\[TPS\\_TIMEX\\_00006\]](#page-132-2) [SynchronizationTimingConstraint](#page-132-0) specifies synchronicity constraints [\[TPS\\_TIMEX\\_00007\]](#page-140-2) [ExecutionOrderConstraint](#page-143-0) specifies sequence of executing executable

[\[TPS\\_TIMEX\\_00008\]](#page-153-1) [ExecutionTimeConstraint](#page-154-0) to specify execution time constraints

[\[TPS\\_TIMEX\\_00010\]](#page-112-1) [PeriodicEventTriggering](#page-112-3) specifies periodic occurrences of events [\[TPS\\_TIMEX\\_00011\]](#page-117-1) [SporadicEventTriggering](#page-117-2) specifies sporadic occurrences of events [\[TPS\\_TIMEX\\_00012\]](#page-118-1) [ConcretePatternEventTriggering](#page-119-0) specifies concrete pattern of occur-

[\[TPS\\_TIMEX\\_00013\]](#page-121-1) [BurstPatternEventTriggering](#page-122-0) specifies burst of occurrences of events [\[TPS\\_TIMEX\\_00014\]](#page-125-1) [ArbitraryEventTriggering](#page-125-2) specifies arbitrary occurrences of an event [\[TPS\\_TIMEX\\_00015\]](#page-139-1) [OffsetTimingConstraint](#page-140-0) specifies offset between occurrences of events

[\[TPS\\_TIMEX\\_00017\]](#page-69-0) [TDEventVariableDataPrototype](#page-69-2) specifies events observable at

[\[TPS\\_TIMEX\\_00018\]](#page-70-0) [TDEventOperation](#page-71-0) specifies events obeservable at client/server ports. [\[TPS\\_TIMEX\\_00019\]](#page-72-1) [TDEventModeDeclaration](#page-72-0) specifies events obeservable at mode ports. [\[TPS\\_TIMEX\\_00020\]](#page-75-1) [TDEventSwcInternalBehavior](#page-76-0) specifies observable events of runnable en-

[\[TPS\\_TIMEX\\_00022\]](#page-79-0) [TDEventISignal](#page-80-2) specifies events related to the exchange of I-Signals [\[TPS\\_TIMEX\\_00023\]](#page-80-0) [TDEventIPdu](#page-80-1) specifies events related to the exchange of I-PDUs

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[TPS\\_TIMEX\\_00004\]](#page-127-1) [LatencyTimingConstraint](#page-129-0) specifies latency constraints

[\[TPS\\_TIMEX\\_00024\]](#page-81-0) [TDEventFrame](#page-81-1) specifies events related to the exchange of network frames [\[TPS\\_TIMEX\\_00025\]](#page-84-0) [TDEventFrClusterCycleStart](#page-84-4) specifies the event related to the start of a

[\[TPS\\_TIMEX\\_00026\]](#page-84-1) [TDEventTTCanCycleStart](#page-85-2) specifies the event related to the start of a

[\[TPS\\_TIMEX\\_00028\]](#page-85-1) [TDEventBswInternalBehavior](#page-86-1) specifies observable events of BSW mod-

[\[TPS\\_TIMEX\\_00030\]](#page-87-0) [TDEventBswModule](#page-87-1) specifies observable events when basic software entries

[\[TPS\\_TIMEX\\_00031\]](#page-88-0) [TDEventBswModeDeclaration](#page-88-1) specifies observable events in case of BSW

**Table A.11: Added Specification Items in 4.0.3**

**Table A.12: Added Specification Items in 4.1.1**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

FlexRay communication cycle

TTCAN communication cycle

[\[TPS\\_TIMEX\\_00027\]](#page-89-1) Purpose of [TDEventComplex](#page-89-2)

[\[TPS\\_TIMEX\\_00029\]](#page-86-0) Purpose of [TDEventBsw](#page-227-2)

[\[TPS\\_TIMEX\\_00032\]](#page-24-2) Purpose of [VfbTiming](#page-24-0) [\[TPS\\_TIMEX\\_00033\]](#page-25-2) Purpose of [SwcTiming](#page-25-0) [\[TPS\\_TIMEX\\_00034\]](#page-26-0) Purpose of [SystemTiming](#page-27-3) [\[TPS\\_TIMEX\\_00035\]](#page-27-2) Purpose of [BswModuleTiming](#page-28-3)

[\[TPS\\_TIMEX\\_00036\]](#page-30-2) Purpose of [EcuTiming](#page-30-3)

[\[TPS\\_TIMEX\\_00040\]](#page-31-2) Blueprinting [VfbTiming](#page-24-0)

[\[TPS\\_TIMEX\\_00044\]](#page-75-2) Purpose of [TDEventSwc](#page-75-3)

[\[TPS\\_TIMEX\\_00042\]](#page-68-0) Purpose of [TDEventVfbPort](#page-68-3) [\[TPS\\_TIMEX\\_00043\]](#page-68-1) Purpose of [TDEventVfbReference](#page-69-1)

**Number Heading**

ule entities

are called

mode communication

[\[TPS\\_TIMEX\\_00037\]](#page-33-3) [TimingConstraint](#page-21-2) is a [Traceable](#page-227-0)

<span id="page-193-0"></span>**A.13 Added Specification Items in R4.1.1**

[\[TPS\\_TIMEX\\_00038\]](#page-145-0) Purpose of [EOCExecutableEntityRefAbstract](#page-144-3)

[\[TPS\\_TIMEX\\_00041\]](#page-145-1) Purpose of [EOCExecutableEntityRefGroup](#page-144-0)

[\[TPS\\_TIMEX\\_00046\]](#page-145-2) Purpose of [EOCExecutableEntityRef](#page-144-4)

<span id="page-193-1"></span>**A.14 Added Specification Items in R4.1.2**

<span id="page-193-2"></span>**A.15 Added Specification Items in R4.1.3**

<span id="page-193-3"></span>**A.16 Added Specification Items in R4.2.1**

No specification items were added in this release.

No specification items were added in this release.

194 of 230

[\[TPS\\_TIMEX\\_00039\]](#page-73-0) [TDEventTrigger](#page-74-0) specifies events observable at trigger ports

[\[TPS\\_TIMEX\\_00045\]](#page-77-1) Purpose of [TDEventSwcInternalBehaviorReference](#page-78-2)

**Number Heading**

**Number Heading**

**Number Heading**

195 of 230

[\[TPS\\_TIMEX\\_00048\]](#page-145-4) Purpose of [EOCEventRef](#page-145-5)

straint.

<span id="page-194-1"></span>**A.18 Added Specification Items in R4.2.2**

<span id="page-194-2"></span>**A.19 Changed Specification Items in R4.2.2**

No specification items were changed in this release.

<span id="page-194-3"></span>**A.20 Added Specification Items in R4.3.0**

[\[TPS\\_TIMEX\\_00050\]](#page-42-1) Purpose of [TimingConditionFormula](#page-44-2) [\[TPS\\_TIMEX\\_00051\]](#page-42-2) Purpose of [TimingExtensionResource](#page-44-1) [\[TPS\\_TIMEX\\_00052\]](#page-82-0) Purpose of [TDEventFrameEthernet](#page-83-0)

<span id="page-194-4"></span>**A.21 Changed Specification Items in R4.3.0**

No specification items were changed in this release.

<span id="page-194-5"></span>**A.22 Added Specification Items in R4.3.1**

No specification items were added in this release.

[\[TPS\\_TIMEX\\_00049\]](#page-42-0) Purpose of [TimingCondition](#page-44-0)

No specification items were added in this release.

[\[TPS\\_TIMEX\\_00047\]](#page-145-3) Purpose of [ExecutionOrderConstraintTypeEnum](#page-143-2)

<span id="page-194-0"></span>**A.17 Changed Specification Items in R4.2.1**

**Table A.13: Added Specification Items in 4.2.1**

[\[TPS\\_TIMEX\\_00007\]](#page-140-2) Added the possibility to reference [RTEEvent](#page-216-0)s and [BswEvent](#page-198-2)s in addi-

**Table A.14: Changed Specification Items in 4.2.1**

**Table A.15: Added Specification Items in 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

tion to [ExecutableEntity](#page-208-1)s. The optional attributes [executionOrder-](#page-143-6)[ConstraintType](#page-143-6), [isEvent](#page-143-3) and [permitMultipleReferencesToEE](#page-143-4) have been specified to support consistency checking of an execution order con-

<span id="page-195-0"></span>**A.23 Changed Specification Items in R4.3.1**

No specification items were changed in this release.

<span id="page-195-1"></span>**A.24 Added Specification Items in R4.4.0**

[\[TPS\\_TIMEX\\_00053\]](#page-28-2) Purpose of [BswCompositionTiming](#page-28-0)

<span id="page-195-2"></span>**A.25 Changed Specification Items in R4.4.0**

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, ApplicationPartition, *AutosarData*

5

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Type*, *BaseType*, BlueprintMappingSet, BswEntryRelationshipSet, [BswModuleDescription,](#page-201-0) BswModule Entry, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceTo BswModuleEntryBlueprintMapping, Collection, CompuMethod, ConsistencyNeedsBlueprintSet, Constant Specification, ConstantSpecificationMappingSet, CryptoServiceCertificate, CryptoServiceKey, Crypto ServicePrimitive, DataConstr, DataExchangePoint, DataTransformationSet, DataTypeMappingSet, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DiagnosticMasterTo SlaveEventMappingSet, Documentation, EcucDefinitionCollection, EcucDestinationUriDefSet, Ecuc ModuleConfigurationValues, EcucModuleDef, [EcucValueCollection,](#page-208-0) EndToEndProtectionSet, Evaluated VariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, FlatMap, General PurposeConnection, HwCategory, HwElement, HwType, IPv6ExtHeaderFilterSet, *Implementation*, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, LifeCycleInfoSet, LifeCycle StateDefinitionGroup, McFunction, McGroup, ModeDeclarationGroup, ModeDeclarationMappingSet, PhysicalDimension, PhysicalDimensionMappingSet, *PortInterface*, PortInterfaceMappingSet, [Port](#page-215-1) [5](#page-215-1)

No specification items were changed in this release.

<span id="page-195-3"></span>**B Mentioned Class Tables**

<span id="page-195-4"></span>packages of course).

*Class ARElement* (abstract)

196 of 230

[\[TPS\\_TIMEX\\_00055\]](#page-63-0) Purpose of [letInterval](#page-144-1)

and LET

[\[TPS\\_TIMEX\\_00054\]](#page-138-2) Purpose of [SynchronizationPointConstraint](#page-138-0)

[\[TPS\\_TIMEX\\_00056\]](#page-66-1) Attribute [category](#page-212-0) used in context of [TimingDescriptionEvent](#page-66-0) and LET [\[TPS\\_TIMEX\\_00057\]](#page-103-0) Attribute [category](#page-212-0) used in context of [TimingDescriptionEventChain](#page-102-0)

**Table A.16: Added Specification Items in 4.4.0**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

**Number Heading**

4

<span id="page-196-1"></span>**Table B.1: ARElement**

<span id="page-196-2"></span>**Table B.2: AbstractEvent**

*Base [ARElement](#page-195-4)*, *ARObject*, *[AtomicSwComponentType](#page-196-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-196-0"></span>**Table B.3: ApplicationSwComponentType**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base [ARElement](#page-195-4)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

— AUTOSAR CONFIDENTIAL —

*[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-221-0) Subclasses* [ApplicationSwComponentType,](#page-196-2) [ComplexDeviceDriverSwComponentType,](#page-205-1) [EcuAbstractionSwComponent](#page-208-2)

[Type,](#page-208-2) NvBlockSwComponentType, [SensorActuatorSwComponentType,](#page-221-2) ServiceProxySwComponent

*Type*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[Sw](#page-221-0)*

*Note* This meta-class represents the abstract ability to model an event that can be taken to implement

4 [PrototypeBlueprint,](#page-215-1) PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, SdgDef, SwAddrMethod, SwAxisType, *[SwComponentType](#page-221-0)*, SwRecord Layout, SwSystemconst, [SwSystemconstantValueSet,](#page-222-1) SwcBswMapping, [System,](#page-225-0) SystemSignal, System SignalGroup, TcpOptionFilterSet, *[TimingExtension](#page-19-1)*, TransformationPropsSet, Unit, UnitGroup, ViewMap

0..1 ref If the activationReasonRepresentation is referenced from

ExecutableEntityActivationReason.

the enclosing AbstractEvent this shall be taken as an indication that the latter contributes to the activating vector of this ExecutableEntity that owns the referenced

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class ARElement* (abstract)

Set

*Class AbstractEvent* (abstract)

*Subclasses [BswEvent](#page-198-2)*, *[RTEEvent](#page-216-0)*

activation Reason Representation

197 of 230

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:** atp.recommendedPackage=SwComponentTypes

*Attribute Type Mul. Kind Note*

ExecutableEntity ActivationReason

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-221-0)*

*Class AtomicSwComponentType* (abstract)

*Attribute Type Mul. Kind Note* – – – – –

distributed across multiple ECUs.

Type, ServiceSwComponentType *Attribute Type Mul. Kind Note*

application software or basic software in AUTOSAR.

ComponentType can be located in a different physical file.

**Tags:** atp.Splitkey=internalBehavior, variationPoint.short

Therefore the aggregation is «atpSplitable». **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpAbstract; atpDerived

the terminal of the navigation path.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

4

Label

ComponentType.

An instance ref specifies a navigation path from any M0 tree-instance of the base (which is a classifier) to

SystemInstanceRef, [ComponentInCompositionInstanceRef,](#page-206-0) ComponentInSystemInstanceRef, Data PrototypeInSystemInstanceRef, InnerDataPrototypeGroupInCompositionInstanceRef, InnerPortGroupIn CompositionInstanceRef, InnerRunnableEntityGroupInCompositionInstanceRef, InstanceEventIn CompositionInstanceRef, *ModeGroupInAtomicSwcInstanceRef*, ModeInBswModuleDescriptionInstance Ref, [ModeInSwcInstanceRef,](#page-47-2) OperationArgumentInComponentInstanceRef, *OperationInAtomicSwc InstanceRef*, OperationInSystemInstanceRef, PModeInSystemInstanceRef, ParameterInAtomicSWC TypeInstanceRef, PortGroupInSystemInstanceRef, *PortInCompositionTypeInstanceRef*, RModeInAtomic SwcInstanceRef, RteEventInEcuInstanceRef, RunnableEntityInCompositionInstanceRef, SwcService DependencyInSystemInstanceRef, *TriggerInAtomicSwcInstanceRef*, TriggerInSystemInstanceRef, VariableAccessInEcuInstanceRef, VariableDataPrototypeInCompositionInstanceRef, VariableData PrototypeInSystemInstanceRef, VariableInAtomicSWCTypeInstanceRef, *VariableInAtomicSwcInstance*

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

internalBehavior [SwcInternalBehavior](#page-222-0) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

<span id="page-197-0"></span>**Table B.4: AtomicSwComponentType**

*Note* An M0 instance of a classifier may be represented as a tree rooted at that instance, where under each node come the sub-trees representing the instances which act as features under that node.

*Subclasses* AnyInstanceRef, ApplicationCompositeElementInPortInterfaceInstanceRef, ApplicationDataPrototypeIn

atpBase AtpClassifier 1 ref This is the base from which the navigaion path starts.

atpTarget AtpFeature 1 ref This is the target of the instance ref. In other words it is

**Table B.5: AtpInstanceRef**

— AUTOSAR CONFIDENTIAL —

AtpPrototype \* ref This is one particular step in the navigation path.

*Class AtomicSwComponentType* (abstract)

*Class AtpInstanceRef* (abstract)

*Base ARObject*

atpContextElement (ordered)

198 of 230

*Package* M2::AUTOSARTemplates::GenericStructure::AbstractStructure

a leaf (which is an instance of the target).

*Ref*, VariableInComponentInstanceRef *Attribute Type Mul. Kind Note*

*Primitive* **Boolean**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

**Table B.6: Boolean**

*Note* Base class of various kinds of events which are used to trigger a BswModuleEntity of this BSW module or

<span id="page-198-0"></span>**Table B.7: BswEvent**

*Note* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-211-0)*, *[InternalBehavior](#page-213-0)*, *Multilanguage*

5

— AUTOSAR CONFIDENTIAL —

It is possible to have several different BswInternalBehaviors referring to the same BswModuleDescription.

[VariableDataPrototype](#page-228-1) \* aggr Defines an AUTOSAR typed memory-block that needs to

Module.

intended as an input to configure the required API of the BSW Scheduler.

disabledInMode ModeDeclaration \* iref The modes, in which this event is disabled.

startsOnEvent [BswModuleEntity](#page-204-0) 1 ref The entity which is started by the event.

<span id="page-198-2"></span>cluster. The event is local to the BSW module or cluster. The short name of the meta-class instance is

\* ref The existence of this reference indicates that the usage of

DistinguishedPartitions.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=disabledInMode

the event is limited to the context of the referred Bsw

be available for each instance of the Basic Software

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the Basic Software Module's implementations. Typically different algorithms in the implementation are requiring

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* A Boolean value denotes a logical condition that is either 'true' or 'false'.

<span id="page-198-1"></span>It can be one of "0", "1", "true", "false" **Tags:** xml.xsd.customType=BOOLEAN xml.xsd.pattern=0|1|true|false

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Subclasses* BswOperationInvokedEvent, *BswScheduleEvent Attribute Type Mul. Kind Note*

> BswDistinguished Partition

*Base ARObject*, *[AbstractEvent](#page-196-1)*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

xml.xsd.type=string

*Class BswEvent* (abstract)

*Class* **BswInternalBehavior**

Scheduler.

*Referrable*, *Referrable*

*Attribute Type Mul. Kind Note*

context Limitation

arTypedPer Instance Memory

199 of 230

\* aggr Policy for a arTypedPerInstanceMemory The policy

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Policy for an ExclusiveArea in this BswInternalBehavior.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=exclusiveAreaPolicy, variation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Policy for an internalTriggeringPoint in this BswInternal

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* aggr Implementation policy for the reception of mode switches. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=modeReceiverPolicy, variation

module for its implementation. **Stereotypes:** atpSplitable

xml.sequenceOffset=2

Manager API generation.

Point.shortPoint

Point.shortLabel

5

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=25

enclosing BswModuleEntity can be executed. **Stereotypes:** atpSplitable; atpVariation

\* aggr Indicates an abstract partition context in which the

xml.sequenceOffset=60

xml.sequenceOffset=5

xml.sequenceOffset=10

API generation.

Point.shortLabel

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a basic software

\* aggr An internal triggering point.

generation.

selects the options of the Schedule Manager API

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

the options of the Schedule Manager API generation.

**Tags:** atp.Splitkey=clientPolicy, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.ShortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The policy selects the options of the Schedule Manager

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Behavior.. The policy selects the options of the Schedule

**Tags:** atp.Splitkey=internalTriggeringPointPolicy, variation

4

clientPolicy BswClientPolicy \* aggr Policy for a requiredClientServerEntry. The policy selects

entity [BswModuleEntity](#page-204-0) \* aggr A code entity for which the behavior is described

event [BswEvent](#page-198-2) \* aggr An event required by this module behavior.

*Class* **BswInternalBehavior**

BswPerInstance MemoryPolicy

BswDistinguished Partition

BswExclusiveArea

BswInternalTriggering

BswInternalTriggering

BswModeReceiver

PointPolicy

Policy

Policy

Point

bswPerInstance MemoryPolicy

distinguished Partition

exclusiveArea Policy

includedData TypeSet

internal TriggeringPoint

internal TriggeringPoint Policy

modeReceiver Policy

200 of 230

4

parameterPolicy BswParameterPolicy \* aggr Policy for a perInstanceParameter in this BswInternal

BswModeSenderPolicy \* aggr Implementation policy for providing a mode group.

Label

Behavior.

Point.shortLabel

communication.

Point.shortLabel

the BswScheduler.

Point.ShortLabel

5

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=50

Label

xml.sequenceOffset=45

xml.sequenceOffset=55

Point.shortLabel

xml.sequenceOffset=20

Manager API generation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=modeSenderPolicy, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

software emulation of calibration data.

vh.latestBindingTime=preCompileTime

\* aggr Data reception policy for inter-partition and/or inter-core

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Optional definition of one or more prefixes to be used for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Policy for a releasedTrigger. The policy selects the

to support implementation variants. **Stereotypes:** atpSplitable; atpVariation

\* aggr Describes a read only memory object containing

Behavior. The policy selects the options of the Schedule

**Tags:** atp.Splitkey=parameterPolicy, variatioPoint.short

In contrast to constantMemory, this object is not allocated locally by the module's code, but by the BSW Scheduler and it is accessed from the BSW module via the BSW Scheduler API. The main use case is the support of

The aggregation is subject to variability with the purpose

**Tags:** atp.Splitkey=atp.Splitkey shortName, variation

**Tags:** atp.Splitkey=receptionPolicy, variationPoint.short

options of the Schedule Manager API generation.

**Tags:** atp.Splitkey=releasedTriggerPolicy, variation

**Tags:** atp.Splitkey=schedulerNamePrefix, variation

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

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

201 of 230

modeSender Policy

perInstance Parameter

of the Schedule Manager API generation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=serviceDependency, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Specifies a trigger to be directly implemented via OS

particular item.

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=40

xml.sequenceOffset=15

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

steps.

calls.

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

<span id="page-201-1"></span>**Table B.8: BswInternalBehavior**

*Base ARObject*, *[BswModuleEntity](#page-204-0)*, *[ExecutableEntity](#page-208-1)*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

interruptSource String 1 attr Allows a textual documentation of the intended interrupt

<span id="page-201-0"></span>**Table B.9: BswInterruptEntity**

*Base [ARElement](#page-195-4)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable* 5

— AUTOSAR CONFIDENTIAL —

source.

In case it describes a BSW module, the short name of this element equals the name of the BSW module.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

BswInterruptCategory 1 attr Category of the interrupt

**Tags:** atp.Splitkey=sendPolicy, variationPoint.shortLabel

The aggregation is subject to variability with the purpose to support the conditional existence of ServiceNeeds. The aggregation is splitable in order to support that ServiceNeeds might be provided in later development

**Tags:** atp.Splitkey=triggerDirectImplementation, variation

4

sendPolicy BswDataSendPolicy \* aggr Policy for a providedData. The policy selects the options

*Class* **BswInternalBehavior**

BswService Dependency

BswTriggerDirect Implementation

*Class* **BswInterruptEntity**

*Class* **BswModuleDescription**

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* BSW module entity, which is designed to be triggered by an interrupt.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

*Note* Root element for the description of a single BSW module or BSW cluster.

**Tags:** atp.recommendedPackage=BswModuleDescriptions

*Attribute Type Mul. Kind Note*

service Dependency

triggerDirect Implementation

variationPoint Proxy

interrupt Category

202 of 230

4

expectedEntry BswModuleEntry \* ref Indicates an entry which is required by this module.

internalBehavior [BswInternalBehavior](#page-198-0) \* aggr The various BswInternalBehaviors associated with a Bsw

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by the

providedData [VariableDataPrototype](#page-228-1) \* aggr Specifies a data prototype provided by this module in

5

— AUTOSAR CONFIDENTIAL —

BswModuleDependency \* aggr Describes the dependency to another BSW module.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=implementedEntry, variation

vh.latestBindingTime=preCompileTime

interrupt routines, and callbacks.

xml.sequenceOffset=20

Point.shortLabel

Label

BswModuleEntry \* ref Specifies an entry provided by this module which can be

Point.shortLabel

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=65

**Tags:** xml.sequenceOffset=5

Scheduler.

\* aggr Specifies that this module provides a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=45

xml.sequenceOffset=6

0..1 aggr This adds a documentation to the BSW module.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=bswModuleDocumentation, variation

Replacement of outgoingCallback / requiredEntry.

**Tags:** atp.Splitkey=expectedEntry, variationPoint.short

called by other modules. This includes "main" functions,

Replacement of providedEntry / expectedCallback.

ModuleDescription can be distributed over several physical files. Therefore the aggregation is «atpSplitable».

AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally chosen.

which can be called from another parition or core.This entry is declared locally to this context and will be connected to the requiredClientServerEntry of another or the same module via the configuration of the BSW

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData of another or the same module via the configuration of the BSW Scheduler. 5

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **BswModuleDescription**

SwComponent Documentation

BswModuleClientServer

Entry

bswModule Dependency

bswModule Documentation

implemented Entry

providedClient ServerEntry

203 of 230

*Attribute Type Mul. Kind Note*

4

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

module or cluster. It can be connected to the required ModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via ports by an associated ServiceSwComponentType, EcuAbstraction SwComponentType or ComplexDeviceDriverSw

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated ServiceSwComponentType, Ecu AbstractionSwComponentType or ComplexDeviceDriver

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Specifies that this module requires a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Specifies that this module or cluster depends on a certain

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

which can be implemented on another parition or core.This entry is declared locally to this context and will be connected to the providedClientServerEntry of another or the same module via the configuration of the BSW

\* aggr A set of modes which is owned and provided by this

xml.sequenceOffset=55

ComponentType.

xml.sequenceOffset=25

SwComponentType.

xml.sequenceOffset=35

xml.sequenceOffset=50

xml.sequenceOffset=60

xml.sequenceOffset=30

BswScheduler.

Scheduler.

requiredData [VariableDataPrototype](#page-228-1) \* aggr Specifies a data prototype required by this module in oder

5

— AUTOSAR CONFIDENTIAL —

4

releasedTrigger Trigger \* aggr A Trigger released by this module or cluster. It can be

*Class* **BswModuleDescription**

Prototype

ModeDeclarationGroup

BswModuleClientServer

ModeDeclarationGroup

Prototype

Entry

providedMode Group

requiredClient ServerEntry

requiredMode Group

204 of 230

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref A mode group which is accessed via API call by this

required by this module or cluster. **Stereotypes:** atpVariation

or more internal triggers. **Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation **Tags:** atp.Status=removed

**Stereotypes:** atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

doesn't.

doesn't.

BswVariableAccess \* aggr The data is received via the BSW Scheduler.

5

— AUTOSAR CONFIDENTIAL —

calledEntry BswModuleEntry \* ref The entry of another (or the same) BSW module which is

entity. It must be a ModeDeclarationGroupPrototype

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

called by this entry (usually via C function call). This information allows to set up a model of call chains. The variablity of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which

Note that this relation has been merked as obsolete, since the more powerful definition of a callPoint should be used.

The variablity of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which

\* ref Activation point used by the module entity to activate one

4

<span id="page-204-0"></span>**Table B.10: BswModuleDescription**

*Note* Specifies the smallest code fragment which can be described for a BSW module or cluster within

callPoint BswModuleCallPoint \* aggr A call point used in the code of this entitiy.

BswScheduler.

xml.sequenceOffset=40

requiredTrigger Trigger \* aggr Specifies that this module or cluster reacts upon an

*Class* **BswModuleDescription**

*Class BswModuleEntity* (abstract)

AUTOSAR.

Prototype

activationPoint BswInternalTriggering Point

ModeDeclarationGroup

accessedMode Group

dataReceive Point

205 of 230

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Subclasses* BswCalledEntity, [BswInterruptEntity,](#page-201-1) BswSchedulableEntity *Attribute Type Mul. Kind Note*

*Base ARObject*, *[ExecutableEntity](#page-208-1)*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

4

issuedTrigger Trigger \* ref A trigger issued by this entity via BSW Scheduler API call.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

0..1 ref A prefix to be used in generated names for the Bsw

with exclusive areas, header file names. Details are defined in the SWS RTE.

module or cluster.

module or cluster.

names.

<span id="page-205-0"></span>**Table B.11: BswModuleEntity**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*,

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

**Table B.12: ClientServerOperation**

*Note* The ComplexDeviceDriverSwComponentType is a special AtomicSwComponentType that has direct

*Base [ARElement](#page-195-4)*, *ARObject*, *[AtomicSwComponentType](#page-196-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

5

— AUTOSAR CONFIDENTIAL —

ComplexDeviceDriverSwComponentType introduces the possibility to link from the software representation to its hardware description provided by the ECU Resource Template.

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

<span id="page-205-1"></span>operation.

access to hardware on an ECU and which is therefore linked to a specific ECU or specific hardware. The

*Type*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[Sw](#page-221-0)*

BswModuleEntry 1 ref The entry which is implemented by this module entity.

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

\* ref A mode group which is managed by this entity. It must be

It must be a BswTrigger released (i.e. owned) by this

a ModeDeclarationGroupPrototype provided by this

ModuleScheduler in the context of this BswModuleEntity, for example entry point prototypes, macros for dealing

The prefix supersedes default rules for the prefix of those

**Tags:** vh.latestBindingTime=blueprintDerivationTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

dataSendPoint BswVariableAccess \* aggr The data is sent via the BSW Scheduler.

*Class BswModuleEntity* (abstract)

ModeDeclarationGroup

BswSchedulerName

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

*Attribute Type Mul. Kind Note*

*Class* **ComplexDeviceDriverSwComponentType**

*[ComponentType](#page-221-0)*

Prototype

Prefix

*Class* **ClientServerOperation**

*Referrable*

implemented Entry

managedMode Group

schedulerName

argument (ordered)

206 of 230

Prefix

<span id="page-206-0"></span>Type to the description of the used HwElements.

4

**Table B.13: ComplexDeviceDriverSwComponentType**

**Table B.14: ComponentInCompositionInstanceRef**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by Sw

*Base [ARElement](#page-195-4)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-221-0)*

*Note* The ComponentInCompositionInstanceRef points to a concrete SwComponentPrototype within a

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition::InstanceRefs

HwDescriptionEntity \* ref Reference from the ComplexDeviceDriverSwComponent

1 ref **Stereotypes:** atpDerived

<span id="page-206-1"></span>1 ref **Tags:** xml.sequenceOffset=30

ComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means hierarchical

composition.

the RTE.

5

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.sequenceOffset=10

\* aggr The instantiated components that are part of this

extract during the ECU integration.

The aggregation of SwComponentPrototype is subject to variability with the purpose to support the conditional existence of a SwComponentPrototype. Please be aware: if the conditional existence of SwComponentPrototypes is resolved post-build the deselected SwComponent Prototypes are still contained in the ECUs build but the instances are inactive in in that they are not scheduled by

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an 5

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* ref The context for the scope of this timing event. **Tags:** xml.sequenceOffset=20

*Class* **ComplexDeviceDriverSwComponentType** *Attribute Type Mul. Kind Note*

*Class* **ComponentInCompositionInstanceRef**

*Base ARObject*, *[AtpInstanceRef](#page-197-0)*

[ComponentType](#page-206-1)

[SwComponent](#page-221-1) [Prototype](#page-221-1)

[SwComponent](#page-221-1) [Prototype](#page-221-1)

*Class* **CompositionSwComponentType**

base [CompositionSw](#page-206-1)

component [SwComponent](#page-221-1)

[Prototype](#page-221-1)

contextComponent (ordered)

target Component

207 of 230

CompositionSwComponentType.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Attribute Type Mul. Kind Note*

structures of software-components can be created. **Tags:** atp.recommendedPackage=SwComponentTypes

hardware Element

4 empty CompositionSwComponentType to e.g. a supplier

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType.

The aggregation of SwConnectors is subject to variability

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

applied for initValues of PPortComSpecs and RPortCom

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of CompositionSwComponentTypes. In this case it would be reasonable to be able to also provide the intended mapping to the ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementers mainly because the RTE generator is not concerned about the CompositionSwComponent

Rationale: if the mapping of ApplicationDataTypes on the

ImplementationDataTypes is not impacting compatibility.

RTE Events, in particular for instance specific scheduling.

**Tags:** atp.Splitkey=shortLabel, variationPoint.shortLabel

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with AssemblySw Connectors between ApplicationSwComponentTypes and ServiceSwComponentTypes during the ECU integration.

with the purpose to support variant data flow.

**Stereotypes:** atpSplitable; atpVariation

\* ref Reference to the ConstantSpecificationMapping to be

**Tags:** atp.Splitkey=constantValueMapping

used ApplicationDataTypes in PortInterfaces.

PortPrototype matches then the mapping to

**Tags:** atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

Spec.

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

Types.

**Table B.15: CompositionSwComponentType**

— AUTOSAR CONFIDENTIAL —

delegated and inner

**Stereotypes:** atpSplitable

for filling the internal structure.

vh.latestBindingTime=postBuild

Details are refined by subclasses.

**Stereotypes:** atpSplitable; atpVariation

4

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

*Class* **CompositionSwComponentType**

ConstantSpecification MappingSet

InstantiationRTEEvent

Props

constantValue Mapping

dataType Mapping

instantiation RTEEventProps

208 of 230

*Class* **EcuAbstractionSwComponentType**

*[ComponentType](#page-221-0)*

*Class* **EcucValueCollection**

ecucValue EcucModule

hardware Element

activation Reason

canEnter ExclusiveArea

209 of 230

exclusiveArea NestingOrder

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mul. Kind Note*

*Element*, *Referrable*

ConfigurationValues

*Class ExecutableEntity* (abstract)

*Note* Abstraction of executable code.

*Subclasses [BswModuleEntity](#page-204-0)*, [RunnableEntity](#page-217-0)

ExecutableEntity ActivationReason

ExclusiveAreaNesting

Order

*Note* This represents the anchor point of the ECU configuration description. **Tags:** atp.recommendedPackage=EcucValueCollections

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

description provided by the ECU Resource Template. **Tags:** atp.recommendedPackage=SwComponentTypes

*Note* The ECUAbstraction is a special AtomicSwComponentType that resides between a software-component

*Base [ARElement](#page-195-4)*, *ARObject*, *[AtomicSwComponentType](#page-196-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-208-0"></span>**Table B.16: EcuAbstractionSwComponentType**

*Base [ARElement](#page-195-4)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Packageable*

ecuExtract [System](#page-225-0) 1 ref Represents the extract of the System Configuration that is

<span id="page-208-1"></span>**Table B.17: EcucValueCollection**

<span id="page-208-2"></span>that wants to access ECU periphery and the Microcontroller Abstraction. The EcuAbstractionSw ComponentType introduces the possibility to link from the software representation to its hardware

*Type*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[Sw](#page-221-0)*

HwDescriptionEntity \* ref Reference from the EcuAbstractionComponentType to the

description of the used HwElements.

relevant for the ECU configured with that ECU

**Tags:** vh.latestBindingTime=preCompileTime

Configuration Description.

1..\* ref References to the configuration of individual software modules that are present on this ECU. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpVariation

\* aggr If the ExecutableEntity provides at least one activation

executable entity execution.

ExclusiveArea \* ref This means that the executable entity can enter/leave the

5

— AUTOSAR CONFIDENTIAL —

disabled for this ExecutableEntity.

\* ref This represents the set of ExclusiveAreaNestingOrders recognized by this ExecutableEntity.

Reason element the RTE resp. BSW Scheduler shall provide means to read the activation vector of this

If no activationReason element is provided the feature of being able to determine the activating RTEEvent is

referenced exclusive area through explicit API calls.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

starts of an ExecutableEntity are guaranteed to be

documentation of the enumeration type ReentrancyLevel

Please note that nonReentrant interfaces can have also reentrant or multicoreReentrant implementations, and reentrant interfaces can also have multicoreReentrant

association to the same SwAddrMethod, it can be specified that several code entities (even of different modules or components) shall be located in the same memory without already specifying the memory section

4

reentrancyLevel ReentrancyLevelEnum 0..1 attr The reentrancy level of this ExecutableEntity. See the

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this code entity. Via an

<span id="page-209-0"></span>**Table B.18: ExecutableEntity**

*Note* Base class for several means how to describe the ExecutionTime of software. The required context

*Subclasses* AnalyzedExecutionTime, MeasuredExecutionTime, RoughEstimateOfExecutionTime, Simulated

exclusiveArea ExclusiveArea 0..1 ref Reference to the ExclusiveArea this execution time is

executableEntity [ExecutableEntity](#page-208-1) 0..1 ref The executable entity for which this execution time is

hwElement HwElement 0..1 ref The hardware element (e.g. type of ECU) for which the

softwareContext SoftwareContext 1 aggr Provides information on the detailed SoftwareContext

**Table B.19: ExecutionTime**

— AUTOSAR CONFIDENTIAL —

includedLibrary DependencyOnArtifact \* ref If this dependency is specified, the execution

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime

information is provided through this class. *Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mul. Kind Note*

TimeValue 1 attr Specifies the time in seconds by which two consecutive

separated.

Enum for details.

implementations.

referenced exclusive area.

ExclusiveArea \* ref The executable entity runs completely inside the

itself.

provided for.

described.

HardwareConfiguration 1 aggr Provides information on the HardwareConfiguration used

MemorySectionLocation \* aggr Provides information on the MemorySectionLocation

to specify this ExecutionTime.

time of the library code is included in the execution time data for the runnable.

which is involved in the ExecutionTime description.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

used to provide the ExecutionTime description.

execution time is specified.

*Class ExecutableEntity* (abstract)

*Class ExecutionTime* (abstract)

ExecutionTime

minimumStart Interval

runsInside ExclusiveArea

hardware Configuration

memorySection Location

210 of 230

*Primitive* **Float**

*Base ARObject*

atpString Reference

211 of 230

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

<span id="page-210-2"></span>**Tags:** xml.xsd.customType=FLOAT

*Class* «atpMixedString» *FormulaExpression* (abstract)

specified in the specialization.

*Attribute Type Mul. Kind Note*

[ConditionFormula](#page-44-2)

*Class FrameTriggering* (abstract)

*Package* M2::AUTOSARTemplates::GenericStructure::FormulaLanguage

xml.xsd.type=double

*Note* An instance of Float is an element from the set of real numbers. The value must comply with IEEE 754 and is limited to what can be expressed by a 64 bit binary representation.

<span id="page-210-1"></span>**Table B.20: Float**

*Note* This class represents the syntax of the formula language. The class is modeled as an abstract class in

*Subclasses* CompuGenericMath, EcucConditionFormula, EcucParameterDerivationFormula, *FMFormulaByFeatures*

atpReference Referrable \* ref The referable object shall yield a numerical / boolean

order to be specialized into particular use cases. For each use case the referable objects might be

*AndAttributes*, *SwSystemconstDependentFormula*, [TDEventOccurrenceExpressionFormula,](#page-94-1) [Timing](#page-44-2)

value.

Referrable \* ref The referable object shall yield a string value.

triggering (timing information) and identification of a frame on the channel, on which it is sent. For the same frame, if FrameTriggerings exist on more than one channel of the same cluster the

<span id="page-210-0"></span>**Table B.21: FormulaExpression**

*Note* The FrameTriggering describes the instance of a frame sent on a channel and defines the manner of

*Subclasses* CanFrameTriggering, EthernetFrameTriggering, FlexrayFrameTriggering, LinFrameTriggering

frame Frame 1 ref One frame can be triggered several times, e.g. on

framePort FramePort \* ref References to the FramePort on every ECU of the system

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

fan-out/in is handled by the Bus interface. *Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mul. Kind Note*

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

different channels. If a frame has no frame triggering, it won't be sent at all. A frame triggering has assigned

References for both the sender and the receiver side shall be included when the system is completely defined.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

exactly one frame, which it triggers.

which sends and/or receives the frame.

Triggerings that are implemented by the FrameTriggering. The reference is optional since no PduTriggering can be

defined for NmPdus and XCP Pdus.

**Tags:** vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

4

<span id="page-211-0"></span>**Table B.22: FrameTriggering**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *[AbstractEvent](#page-196-1)*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

CryptoCipherSuite, Topic1, TpAddress, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, [VariableAccess,](#page-228-2) VariationPointProxy, ViewMap, VlanConfig, Wait

5

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServer CallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, [AutosarOperationArgument](#page-95-0) [Instance,](#page-95-0) [AutosarVariableInstance,](#page-95-1) BswInternalTriggeringPoint, BswModuleDependency, *BuildAction Entity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContent Conditional, ClientIdDefinition, [ClientServerOperation,](#page-205-0) Code, *CollectableElement*, ComManagement Mapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *Crypto ServiceMapping*, DataPrototypeGroup, DataTransformation, DependencyOnArtifact, *DiagEvent DebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibit Source, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutineSubfunction*, DoIpLogicAddress, EC UMapping, *[EOCExecutableEntityRefAbstract](#page-144-3)*, EcuPartition, EcucContainerValue, *EcucDefinition Element*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, End ToEndProtection, ExclusiveArea, *[ExecutableEntity](#page-208-1)*, *[ExecutionTime](#page-209-0)*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTp Node, FlexrayTpPduPool, *[FrameTriggering](#page-210-0)*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPv6Ext HeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939 SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *Packageable Element*, ParameterAccess, PduToFrameMapping, PduTriggering, PerInstanceMemory, *Physical Channel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, [ResourceConsumption,](#page-216-1) [RootSw](#page-217-1) [CompositionPrototype,](#page-217-1) RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, *ServerCallPoint*, *ServiceNeeds*, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, Structured Req, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplicationPartition Mapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilterList, [Timing](#page-44-0) [Condition,](#page-44-0) *[TimingConstraint](#page-21-2)*, *[TimingDescription](#page-20-0)*, [TimingExtensionResource,](#page-44-1) [TimingModeInstance,](#page-46-0) Tls

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

pduTriggering PduTriggering \* ref This reference provides the relationship to the Pdu

*Class FrameTriggering* (abstract)

*Class Identifiable* (abstract)

Point

212 of 230

*Attribute Type Mul. Kind Note*

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR

The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of

If the id namespace is omitted, DCE is assumed.

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

the IDs is not in practice disputed.

question is built or is used. Therefore it is a

are mere design notes.

DocumentationBlock.

4

<span id="page-212-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

models.

An example is

**Table B.23: Identifiable**

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.attribute=true

*Class Identifiable* (abstract) desc MultiLanguageOverview Paragraph

213 of 230

*Class InternalBehavior* (abstract)

*Referrable*

ParameterData Prototype

constant Memory

constantValue Mapping

dataType Mapping

exclusiveArea NestingOrder

214 of 230

<span id="page-213-0"></span>modules/clusters.

*Subclasses* [BswInternalBehavior,](#page-198-0) [SwcInternalBehavior](#page-222-0)

ConstantSpecification MappingSet

ExclusiveAreaNesting

Order

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Note* Common base class (abstract) for the internal behavior of both software components and basic software

\* aggr Describes a read only memory object containing

Behavior.

Type.

characteristic value(s) implemented by this Internal

The aggregation of constantMemory is subject to variability with the purpose to support variability in the software component or module implementations. Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=constantValueMapping

\* ref Reference to the ConstanSpecificationMapping to be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=dataTypeMapping

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The term "static" is used in the meaning of

supportsMultipleInstantiation is FALSE.

this software component.

\* aggr This represents the set of ExclusiveAreaNestingOrder owned by the InternalBehavior.

The exclusiveArea is local to the component resp.

The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or BswModule

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

representing measurerment variables implemented by

"non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if

5

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Stereotypes:** atpSplitable

particular InternalBehavior **Stereotypes:** atpSplitable

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

module.

Entities.

exclusiveArea ExclusiveArea \* aggr This specifies an ExclusiveArea for this InternalBehavior.

staticMemory [VariableDataPrototype](#page-228-1) \* aggr Describes a read and writeable static memory object

5

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The shortName of ParameterDataPrototype has to be equal to the "C' identifier of the described constant. The characteristic value(s) might be shared between SwComponentPrototypes of the same SwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*,

4 The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described variable. The aggregation of staticMemory is subject to variability with the purpose to support variability in the software

Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

component's implementations.

vh.latestBindingTime=preCompileTime

4

<span id="page-214-2"></span>**Table B.24: InternalBehavior**

*Note* This primitive specifies a numerical value. It can be denoted in different formats such as Decimal, Octal,

<span id="page-214-1"></span>**Table B.25: Numerical**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-211-0)*,

PortInterface 1 tref The interface that this port provides.

<span id="page-214-0"></span>**Table B.26: PPortPrototype**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

5

— AUTOSAR CONFIDENTIAL —

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to

The value can be expressed in octal, hexadecimal, binary representation. Negative numbers can only be

**Stereotypes:** isOfType

client/server communication.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

Hexadecimal, Float. See the xsd pattern for details.

**Tags:** xml.xsd.customType=NUMERICAL-VALUE

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mul. Kind Note*

*MultilanguageReferrable*, *[PortPrototype](#page-214-0)*, *Referrable*

*Note* Component port providing a certain port interface.

*Attribute Type Mul. Kind Note*

expressed in decimal or float notation.

xml.xsd.type=string

*Class InternalBehavior* (abstract)

*Primitive* **Numerical**

*Class* **PPortPrototype**

*Class PortPrototype* (abstract)

existence of ports.

provided Interface

clientServer Annotation

215 of 230

4

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintDedicated::PortProtoypeBlueprint

*Base [ARElement](#page-195-4)*, *ARObject*, *AtpBlueprint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Collectable Element*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

interface PortInterface 1 ref This is the interface for which the blueprint is defined. It

<span id="page-215-0"></span>**Table B.28: PortPrototypeBlueprint**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-211-0)*,

**Table B.29: RPortPrototype**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=PortPrototypeBlueprints

<span id="page-215-1"></span>**Table B.27: PortPrototype**

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by referring to a particular

PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized Port

PPortComSpec \* aggr Provided communication attributes per interface element

PortInterface 1 tref The interface that this port requires, i.e. the port depends

**Stereotypes:** isOfType

interface element.

RPortComSpec \* aggr Required communication attributes, one for each

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

(data element or operation).

may be a blueprint itself or a standardized PortInterface

on another port providing the specified interface.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class PortPrototype* (abstract)

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

*Class* **PortPrototypeBlueprint**

Interfaces.

initValue PortPrototypeBlueprint InitValue

*Class* **RPortPrototype**

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-214-0)*, *Referrable*

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

Annotation

IoHwAbstractionServer

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

providedCom Spec

requiredCom Spec

required Interface

216 of 230

*Class RTEEvent* (abstract)

*Class* **ResourceConsumption**

accessCount Set

sectionName Prefix

217 of 230

*Note* Abstract base class for all RTE-related events

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Description of consumed resources by one implementation of a software.

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

<span id="page-216-0"></span>*Referrable*, *Referrable*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

Event, SwcModeSwitchEvent, [TimingEvent,](#page-227-1) TransformerHardErrorEvent

disabledMode ModeDeclaration \* iref Reference to the Modes that disable the Event.

AccessCountSet \* aggr Set of access count values

executionTime [ExecutionTime](#page-209-0) \* aggr Collection of the execution time descriptions for this

heapUsage HeapUsage \* aggr Collection of the heap memory allocated by this

memorySection MemorySection \* aggr An abstract memory section required by this

*Base ARObject*, *[AbstractEvent](#page-196-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-211-0)*, *Multilanguage*

*Subclasses* AsynchronousServerCallReturnsEvent, BackgroundEvent, DataReceiveErrorEvent, DataReceivedEvent,

startOnEvent [RunnableEntity](#page-217-0) 0..1 ref RunnableEntity starts when the corresponding RTEEvent

<span id="page-216-1"></span>**Table B.30: RTEEvent**

DataSendCompletedEvent, DataWriteCompletedEvent, ExternalTriggerOccurredEvent, InitEvent, InternalTriggerOccurredEvent, ModeSwitchedAckEvent, OperationInvokedEvent, SwcModeManagerError

occurs.

**Stereotypes:** atpSplitable

GroupPrototype, targetModeDeclaration

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Stereotypes:** atpVariation

implementation.

runnable entities.

implementation.

Implementation.

SectionNamePrefix \* aggr A prefix to be used for the memory section symbol in the code.

5

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of executionTime is subject to variability with the purpose to support the conditional existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=contextPort, contextModeDeclaration

The aggregation of StackUsage is subject to variability with the purpose to support the conditional existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

4

stackUsage StackUsage \* aggr Collection of the stack memory usage for each runnable

<span id="page-217-1"></span>**Table B.31: ResourceConsumption**

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within a

software composition will often contain empty compositions which represent subsystems.

given System. According to the use case of the System, this may for example be the a more or less complete VFB description, the software of a System Extract or the software of a flat ECU Extract with

Therefore the RootSwComposition will only occasionally contain all atomic software components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port Prototypes, PortInterfaces, VariableDataPrototypes, SwcInternalBehavior etc.), and their ports are

entity of this implementation.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref Used CalibrationParameterValueSet for instance specific initialization of calibration parameters.

1 tref We assume that there is exactly one top-level composition

**Tags:** atp.Splitkey=calibrationParameterValueSet

that includes all Component instances of the system

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Stereotypes:** atpSplitable

CompositionPrototype. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=flatMap

**Stereotypes:** isOfType

runnable entities.

*Class* **ResourceConsumption**

*Class* **RootSwCompositionPrototype**

*Package* M2::AUTOSARTemplates::SystemTemplate

only atomic SWCs.

calibration ParameterValue

software Composition

218 of 230

Set

interconnected using SwConnectorPrototypes.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Attribute Type Mul. Kind Note*

CalibrationParameter

[CompositionSw](#page-206-1) [ComponentType](#page-206-1)

*Referrable*, *Referrable*

*Attribute Type Mul. Kind Note*

*Class* **RunnableEntity**

ValueSet

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

flatMap FlatMap 0..1 ref The FlatMap used in the scope of this RootSw

<span id="page-217-0"></span>**Table B.32: RootSwCompositionPrototype**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[ExecutableEntity](#page-208-1)*, *[Identifiable](#page-211-0)*, *Multilanguage*

5

— AUTOSAR CONFIDENTIAL —

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this form of concurrency. Note that the default value of this

of a sender-receiver PortPrototype or nv data of a nv data

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of

The aggregation of dataReceivePointByValue is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

of data receive points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

an argument in the function signature.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

a RunnableEntity.

implementation.

attribute is set to "false".

[Boolean](#page-198-1) 1 attr If the value of this attribute is set to "true" the enclosing

[VariableAccess](#page-228-2) \* aggr RunnableEntity has implicit read access to dataElement

[VariableAccess](#page-228-2) \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

[VariableAccess](#page-228-2) \* aggr RunnableEntity has explicit read access to dataElement

5

— AUTOSAR CONFIDENTIAL —

PortPrototype.

the return value.

PortPrototype.

4

*Class* **RunnableEntity**

RunnableEntity Argument

AsynchronousServer CallResultPoint

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

dataRead Access

dataReceive PointBy Argument

dataReceive PointByValue

219 of 230

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

**Tags:** atp.Splitkey=externalTriggeringPoint, variation

variability with the purpose to support the variant existence of internal triggering points in the

The aggregation of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode

The aggregation of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

access points in the implementation. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=modeAccessPoint, variation

vh.latestBindingTime=preCompileTime

switch points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

4

dataSendPoint [VariableAccess](#page-228-2) \* aggr RunnableEntity has explicit write access to dataElement

PortPrototype.

[VariableAccess](#page-228-2) \* aggr RunnableEntity has implicit write access to dataElement

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

ModeAccessPoint \* aggr The runnable has a mode access point.

ModeSwitchPoint \* aggr The runnable has a mode switch point.

5

— AUTOSAR CONFIDENTIAL —

ParameterAccess \* aggr The presence of a ParameterAccess implies that a

Prototype.

Point.shortLabel

implementation.

Point.shortLabel

PortPrototype.

*Class* **RunnableEntity**

dataWrite Access

external TriggeringPoint

internal TriggeringPoint

modeAccess Point

modeSwitch Point

parameter Access

220 of 230

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

server call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

required during the RTE contract phase.

explicitInterRunnableVariable.

explicitInterRunnableVariable.

4

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint.

symbol CIdentifier 1 attr The symbol describing this RunnableEntity's entry point.

<span id="page-220-0"></span>**Table B.33: RunnableEntity**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-195-4)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-228-1) 1..\* aggr The data elements of this SenderReceiverInterface.

**Table B.34: SenderReceiverInterface**

— AUTOSAR CONFIDENTIAL —

*DataInterface*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

[VariableAccess](#page-228-2) \* aggr The presence of a writtenLocalVariable implies that a

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

[VariableAccess](#page-228-2) \* aggr The presence of a readLocalVariable implies that a

*Class* **RunnableEntity**

readLocal Variable

writtenLocal Variable

invalidation Policy

221 of 230

*Class* **SenderReceiverInterface**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=PortInterfaces

<span id="page-221-2"></span>Type to the description of the actual hardware.

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=swComponentDocumentation,

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Type can communicate.

**Stereotypes:** atpVariation

variationPoint.shortLabel

xml.sequenceOffset=-10

PortPrototypes.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

*Class* **SensorActuatorSwComponentType**

*[ComponentType](#page-221-0)*

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

SwComponent Documentation

consistency Needs

swComponent Documentation

222 of 230

*Attribute Type Mul. Kind Note*

*Note* Role of a software component within a composition.

*Attribute Type Mul. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

type [SwComponentType](#page-221-0) 1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*

**Tags:** atp.recommendedPackage=SwComponentTypes

*Note* The SensorActuatorSwComponentType introduces the possibility to link from the software representation of a sensor/actuator to its hardware description provided by the ECU Resource Template.

*Base [ARElement](#page-195-4)*, *ARObject*, *[AtomicSwComponentType](#page-196-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

sensorActuator HwDescriptionEntity 1 ref Reference from the Sensor Actuator Software Component

<span id="page-221-1"></span>**Table B.35: SensorActuatorSwComponentType**

<span id="page-221-0"></span>**Table B.36: SwComponentPrototype**

*Base [ARElement](#page-195-4)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses [AtomicSwComponentType](#page-196-0)*, [CompositionSwComponentType,](#page-206-1) ParameterSwComponentType

port [PortPrototype](#page-214-0) \* aggr The PortPrototypes through which this SwComponent

5

— AUTOSAR CONFIDENTIAL —

portGroup PortGroup \* aggr A port group being part of this component.

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

*Type*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[Sw](#page-221-0)*

**Stereotypes:** isOfType

relevant in the context of referencing SwComponentType.

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

4

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

<span id="page-222-1"></span>**Table B.37: SwComponentType**

*Class SwComponentType* (abstract)

*Class* **SwSystemconstantValueSet**

*Class* **SwcInternalBehavior**

to.

sw

Value

Systemconstant

arTypedPer Instance Memory

223 of 230

*Element*, *Referrable*

*Referrable*, *Referrable*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Note* This meta-class represents the ability to specify a set of system constant values. **Tags:** atp.recommendedPackage=SwSystemconstantValueSets

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

*Base [ARElement](#page-195-4)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Packageable*

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

event [RTEEvent](#page-216-0) \* aggr This is a RTEEvent specified for the particular Swc

5

— AUTOSAR CONFIDENTIAL —

SwSystemconstValue \* aggr This is one particular value of a system constant.

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

[VariableDataPrototype](#page-228-1) \* aggr Defines an AUTOSAR typed memory-block that needs to

access via permanent blocks.

number of memory objects.

InternalBehavior.

algorithms.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

<span id="page-222-0"></span>**Table B.38: SwSystemconstantValueSet**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-211-0)*, *[InternalBehavior](#page-213-0)*, *Multilanguage*

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=exclusiveAreaPolicy vh.latestBindingTime=preCompileTime

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

1 attr This attribute controls the behavior with respect to

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

instantiations can be modified.

DeclarationGroups **Stereotypes:** atpSplitable

InstanceMemory".

Point.shortLabel

5

— AUTOSAR CONFIDENTIAL —

communication among runnables of the same

The aggregation of explicitInterRunnableVariable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

stopping and restarting. The corresponding AtomicSw ComponentType may either not support stop and restart, or support only stop, or support both stop and restart.

communication among runnables of the same

The aggregation of implicitInterRunnableVariable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=includedModeDeclarationGroupSet

SwComponentType some data def properties of individual

The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of PortPrototypes and component local memories like "perInstanceParameter" or "arTypedPer

**Tags:** atp.Splitkey=instantiationDataDefProps, variation

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

When no SwcExclusiveAreaPolicy is specified for an

4

[VariableDataPrototype](#page-228-1) \* aggr Implement state message semantics for establishing

[VariableDataPrototype](#page-228-1) \* aggr Implement state message semantics for establishing

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

component.

component.

*Class* **SwcInternalBehavior**

Policy

SwcExclusiveArea

HandleTerminationAnd RestartEnum

IncludedMode DeclarationGroupSet

Props

InstantiationDataDef

exclusiveArea Policy

explicitInter Runnable Variable

handle TerminationAnd Restart

implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

instantiation DataDefProps

224 of 230

The aggregation of PerInstanceMemory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true".

The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of

**Tags:** atp.Splitkey=portAPIOption, variationPoint.short

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be

steps or even by different expert domain (e.g OBD expert 5

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

4

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

runnable [RunnableEntity](#page-217-0) \* aggr This is a RunnableEntity specified for the particular Swc

5

— AUTOSAR CONFIDENTIAL —

ports.

Label

InternalBehavior.

particular item.

ServiceNeeds.

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

software component.

number of memory objects.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

provided in later development

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

from a runnable to the RTE and vice versa.

*Class* **SwcInternalBehavior**

ParameterData Prototype

SwcService Dependency

perInstance Memory

perInstance Parameter

service Dependency

225 of 230

4 for Obd related Service Needs) tools. Therefore the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

between SwComponentPrototypes of the same Sw

The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

aggregation is «atpSplitable».

number of memory objects.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

ComponentType

[Boolean](#page-198-1) 1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

<span id="page-225-0"></span>The System description defines five major elements: Topology, Software, Communication, Mapping and

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX description specifying Communication and

ClientIdDefinitionSet \* ref Set of Client Identifiers that are used for inter-ECU

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in ContainerIPdus.

**Table B.39: SwcInternalBehavior**

*Base [ARElement](#page-195-4)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

RevisionLabelString 0..1 attr Version number of the Ecu Extract.

5

— AUTOSAR CONFIDENTIAL —

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

client-server communication in the System.

All Fibex Elements used within a System Description shall

5

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Communication and Topology.

be referenced from the System Element.

\* aggr Defines parameter(s) or characteristic value(s) shared

4

*Class* **SwcInternalBehavior**

ParameterData Prototype

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

clientId DefinitionSet

containerIPdu HeaderByte Order

ecuExtract Version

226 of 230

*Class* **System**

*Package* M2::AUTOSARTemplates::SystemTemplate *Note* The top level element of the System Description.

Mapping Constraints.

**Tags:** atp.recommendedPackage=Systems

*Attribute Type Mul. Kind Note*

Topology.

4 atpVariation: In order to describe a product-line, all Fibex

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

components to ECUs, mapping of data elements to

In order to support OEM / Tier 1 interaction and shared development for one common System this aggregation is atpSplitable and atpVariation. The content of System Mapping can be provided by several parties using different names for the SystemMapping.

This element is not required when the System description

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

partial networking request release information vector that

all software components in the System in a hierarchical

This element is not required when the System description

atpVariation: The RootSwCompositionPrototype can vary.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

defining the System. The System documentation can be

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

is defined in bytes as an index starting with 0.

0..1 aggr Aggregation of the root software composition, containing

is used for a network-only use-case.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

composed of several chapters.

xml.sequenceOffset=-10

Elements can be optional. **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=postBuild

address space for the routing of messages. **Stereotypes:** atpSplitable; atpVariation

\* aggr Collection of J1939Clusters that share a common

vh.latestBindingTime=postBuild

signals, and mapping constraints).

is used for a network-only use-case. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

4

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of SW

PositiveInteger 0..1 attr Length of the partial networking request release

structure.

Chapter \* aggr Possibility to provide additional documentation while

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

systemVersion RevisionLabelString 1 attr Version number of the System Description.

**Table B.40: System**

— AUTOSAR CONFIDENTIAL —

*Class* **System**

J1939SharedAddress

[RootSwComposition](#page-217-1)

[Prototype](#page-217-1)

Cluster

j1939Shared AddressCluster

pncVector Length

rootSoftware Composition

system Documentation

227 of 230

the first activation of the RunnableEntity triggered by the mapped TimingEvent relative to the periodic activation of the time base of this TimingEvent. Unit: second.

requirements / constraints. This supports for example the

ProjectObjectives <- MainRequirements <- Features <-

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

attribute shall be greater than zero.

*Class TDEventBsw* (abstract)

*Class* **TimingEvent**

*Class Traceable* (abstract)

bswModule Description

228 of 230

<span id="page-227-2"></span>Events::TDEventBsw

*Note* This is used to describe timing events related to BSW modules.

*Subclasses* [TDEventBswModeDeclaration,](#page-88-1) [TDEventBswModule](#page-87-1) *Attribute Type Mul. Kind Note*

*Referrable*, *[RTEEvent](#page-216-0)*, *Referrable Attribute Type Mul. Kind Note*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

reference target for all Traceables. *Base ARObject*, *MultilanguageReferrable*, *Referrable Subclasses* StructuredReq, *[TimingConstraint](#page-21-2)*, TraceableText *Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-211-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-20-0)*, *[TimingDescriptionEvent](#page-66-0)*

<span id="page-227-1"></span>**Table B.41: TDEventBsw**

[BswModuleDescription](#page-201-0) 1 ref The scope of this timing event.

*Note* TimingEvent references the RunnableEntity that need to be started in response to the TimingEvent *Base ARObject*, *[AbstractEvent](#page-196-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-211-0)*, *Multilanguage*

offset TimeValue 0..1 attr The value makes an assumption about the time offset of

**Table B.42: TimingEvent**

<span id="page-227-0"></span>Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

trace [Traceable](#page-227-0) \* ref This assocation represents the ability to trace to upstream

**Table B.43: Traceable**

— AUTOSAR CONFIDENTIAL —

bottom up tracing

RequirementSpecs <- BSW/AI **Tags:** xml.sequenceOffset=20

period TimeValue 1 attr Period of timing event in seconds. The value of this

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

*Class* **VariableAccess**

accessed Variable

<span id="page-228-2"></span>Prototype.

scope VariableAccessScope Enum

*Class* **VariableDataPrototype**

executes.

in the scope of this document.

shall be treated please refer to [\[5\]](#page-10-7).

229 of 230

*Referrable*, *Referrable*

*Attribute Type Mul. Kind Note*

and the applicable value of the tagged value atp.Splitkey.

<span id="page-228-3"></span>**Name of splitable element Splitkey**

*MultilanguageReferrable*, *Referrable Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements *Note* The presence of a VariableAccess implies that a RunnableEntity needs access to a VariableData

The kind of access is specified by the role in which the class is used. *Base ARObject*, *AbstractAccessPoint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-211-0)*,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

AutosarVariableRef 1 aggr This denotes the accessed variable.

<span id="page-228-1"></span>**Table B.44: VariableAccess**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-211-0)*, *Multilanguage*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table B.45: VariableDataPrototype**

<span id="page-228-0"></span>**C Splitable Elements in the Scope of this Document**

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in Table [C.1](#page-228-3) consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

[TimingExtension](#page-19-1).[timingCondition](#page-20-1) shortName, variationPoint.shortLabel [TimingExtension](#page-19-1).[timingDescription](#page-20-2) shortName, variationPoint.shortLabel [TimingExtension](#page-19-1).[timingGuarantee](#page-20-3) shortName, variationPoint.shortLabel [TimingExtension](#page-19-1).[timingRequirement](#page-20-4) shortName, variationPoint.shortLabel [TimingExtension](#page-19-1).[timingResource](#page-20-5) shortName, variationPoint.shortLabel [TimingExtensionResource](#page-44-1).[timingArgument](#page-44-3) shortName, variationPoint.shortLabel [TimingExtensionResource](#page-44-1).[timingMode](#page-44-4) shortName, variationPoint.shortLabel

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

might lead to a situation where the memory allocation can be avoided.

VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

0..1 attr This attribute allows for constraining the scope of the

cross the boundary of a single partition.

corresponding communication. For example, it possible to express whether the communication is intended to cross the boundary of an ECU or whether it is intended not to

[TimingExtensionResource](#page-44-1).[timingVariable](#page-44-5) shortName, variationPoint.shortLabel

<span id="page-229-0"></span>**D Variation Points in the Scope of this Document**

applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[5\]](#page-10-7).

in the scope of this document.

230 of 230

**Table C.1: Usage of splitable elements**

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in Table [D.1](#page-229-1) consists of the identification of the model element itself and the

For more information about the concept of variation points and how model elements

**Table D.1: Usage of variation points**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-229-1"></span>**Variation Point Latest Binding Time**

[TimingExtension](#page-19-1).[timingCondition](#page-20-1) postBuild [TimingExtension](#page-19-1).[timingDescription](#page-20-2) postBuild [TimingExtension](#page-19-1).[timingGuarantee](#page-20-3) postBuild [TimingExtension](#page-19-1).[timingRequirement](#page-20-4) postBuild [TimingExtensionResource](#page-44-1).[timingArgument](#page-44-3) postBuild [TimingExtensionResource](#page-44-1).[timingMode](#page-44-4) postBuild [TimingExtensionResource](#page-44-1).[timingVariable](#page-44-5) postBuild