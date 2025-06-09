• Added constraints for Lower

• Modified compatibility for client

• Modified compiler abstraction

• Added constraint for the use task or

• Changed Document Status from

• Added support for Structuring of Measurement and Calibration • Added Use-Case description for Upload and download of data • Added Use-Case description for

Hardware Test Manager

• Editorial changes

1 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Multiplicity

server entries • Minor corrections • Editorial changes

• Minor corrections • Editorial changes

• Added Use-Cases • Editorial changes

• Editorial changes

Final to published

cat2Isr

Description Template

**Document Title** Basic Software Module

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 89

• Added Use-Case description for

• Extended Use-Case descriptions for

• Standardization of Rapid Prototyping

• Extended Use-Case descriptions for

• Minor corrections / clarifications /

• Extended splittables for BSW • Added Use-Case descriptions for

• Extended Upstream mapping for

• Added support for indexing of array

• Meta-model extensions for multicore

• Meta-model extensions for functional modeling of measurement and

• Meta-model extensions for rapid

• Improved support for production

• Added appendix [D](#page-345-0) on Upstream

explanations and model attributes • Added hyper-links to requirements

• Added several clarifications,

prototyping use cases

and model elements

• Various fixes and clarifications

editorial changes; For details please refer to the ChangeDocumentation

OBD services

BSW modules • Editorial changes

BSW modules • Editorial changes

BSW modules • Editorial changes

• Editorial changes

• Editorial changes

BSW

elements

use cases

calibration

error modeling

Mapping

2 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• Improve Callout handling

Support

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

• Introduced formal specification items and Constraint and Specification

• New attributes in various parts of the

• Reworked description of Memory

• Added chapter on Implementation

• Harmonized with SW Component

• Harmonized with Generic Structure

• Added support for measurement and

• General rework of implementation

• Revision of data types concept

• Added variant handling • Added debugging support

Template (triggers, events, local data

Conformance Statement

• Added several clarifications, examples and constraints • Improved support for AUTOSAR Services, memory mapping and

History

calibration

model

Section

etc.)

Template

calibration

description

• Layout adaptations

Administration • Added OBD Features

Administration • Initial Release

3 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2009-12-04 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

Administration

Administration

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 General Information](#page-12-0) 13

[2 Requirements Traceability](#page-16-0) 17

[3 Use Cases and Modeling Approach](#page-20-0) 21

[4 BSW Module Description Overview](#page-25-0) 26

[5 BSW Interface](#page-32-0) 33

[5.1 BSW Module Entry](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [5.2 BSW Mode Declaration](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [5.3 BSW Trigger Declaration](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [5.4 BSW Module Dependency](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [5.4.1 General](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [5.4.2 Dependency and Packages](#page-50-0) . . . . . . . . . . . . . . . . . . . 51 [5.4.3 Dependency: Examples and Constraints](#page-51-0) . . . . . . . . . . . 52 5.5 [BswModuleEntry](#page-52-0) Relationship Set . . . . . . . . . . . . . . . . . . . 53 [5.6 BSW Inter-Partition Interface](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [5.6.1 Overview](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [5.6.2 Client-Server](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [5.6.3 Sender-Receiver](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . 58 [5.7 Count Value Sets](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [5.7.1 Background](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [5.7.2 AccessCountSets](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . 59

[5.7.3 Definition of countProfile: DISTIN-](#page-60-0)

[6 BSW Behavior](#page-64-0) 65

5 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[6.1 BSW Behavior Overview](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [6.2 BSW Module Entity](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [6.2.1 Overview](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [6.2.2 BSW Module Entity Attributes](#page-74-0) . . . . . . . . . . . . . . . . . 75 [6.2.3 BSW Module Entity Constraints](#page-75-0) . . . . . . . . . . . . . . . . 76 [6.2.4 BswCalledEntity](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . 77

[5.7.4 Structuring of AccessCountSets](#page-62-0) . . . . . . . . . . . . . . . . 63

[GUISH\\_SINGULAR\\_ACCESSES](#page-60-0) . . . . . . . . . . . . . . . 61

[3.1 Use Cases](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [3.2 Three Layer Approach](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [3.3 Several Implementations of the same BSW Module or BSW Cluster](#page-23-0) . . 24 [3.4 Relation to SwComponentType](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . 24

[1.1 Document Scope](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.2 Input Documents](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.3 Imposition Times of Constraints](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . 14 [1.4 Abbreviations](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.5 Document Conventions](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[6.2.5 BswSchedulableEntity](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . 78 [6.2.6 BswInterruptEntity](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . 78 [6.3 BSW Module Call Point](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [6.3.1 Overview](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [6.3.2 Direct Call Points](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . 80 [6.3.3 Client-Server Call Points](#page-81-0) . . . . . . . . . . . . . . . . . . . . 82 [6.4 BSW Sender-Receiver Data Access](#page-83-0) . . . . . . . . . . . . . . . . . . . 84 [6.5 BSW Exclusive Areas](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [6.6 BSW Scheduler Name Prefix](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [6.7 BSW Event](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [6.7.1 Overview](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [6.7.2 Timing and Background Events](#page-91-0) . . . . . . . . . . . . . . . . . 92 [6.7.3 Trigger Events](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [6.7.4 Mode Events](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [6.7.5 BSW Events for Client-Server Communication](#page-98-0) . . . . . . . . 99 [6.7.6 BSW Events for Sender-Receiver Communication](#page-100-0) . . . . . . 101 [6.8 Activation Reason of a BSW Module Entity](#page-101-0) . . . . . . . . . . . . . . . . 102 [6.9 BSW Communication Policy](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . 104 [6.10 BSW Local Data](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [6.11 Synchronization with a Corresponding SWC](#page-110-0) . . . . . . . . . . . . . . . 111 [6.12 BSW Behavior Distributed over Partitions](#page-117-0) . . . . . . . . . . . . . . . . 118

[7 BSW Implementation](#page-121-0) 122

[8 Implementation](#page-127-0) 128

[9 ResourceConsumption](#page-138-0) 139

6 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[9.1 Static and Dynamic Resources](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . 139 [9.2 Resource consumption overview](#page-138-2) . . . . . . . . . . . . . . . . . . . . . 139 [9.3 Static Memory Needs](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [9.3.1 General](#page-141-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [9.3.2 Memory Sections](#page-141-2) . . . . . . . . . . . . . . . . . . . . . . . . 142 [9.4 Dynamic Memory Needs](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [9.4.1 General](#page-150-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [9.4.2 Stack](#page-150-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [9.4.3 Heap](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154

[7.1 Overview](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [7.2 Configuration Parameter Definitions and Values as Part of a BSWMD](#page-125-0) . 126

[8.1 Introduction](#page-127-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [8.2 Implementation Description Overview](#page-127-2) . . . . . . . . . . . . . . . . . . . 128 [8.3 Assertions and Requirements](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . 131 [8.4 Implementation of a Software Component](#page-130-1) . . . . . . . . . . . . . . . . 131 [8.5 Linking to Code](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 132 [8.6 Dependencies](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [8.7 Compiler](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [8.8 Linker](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [8.9 Build Action Manifest](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137

[9.5 Execution Time](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.5.1 General](#page-155-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.5.2 Preliminaries](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [9.5.3 Scope](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [9.5.3.1 Assertions Versus Requirements](#page-156-2) . . . . . . . . . . . 157 [9.5.3.2 In Scope](#page-156-3) . . . . . . . . . . . . . . . . . . . . . . . . . 157 [9.5.3.3 Out of Scope](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . 158 [9.5.4 Background](#page-157-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [9.5.4.1 Dependency of the Execution Time on Hardware](#page-157-2) . . 158 [9.5.4.2 Dependency on Hardware State](#page-158-0) . . . . . . . . . . . 159 [9.5.4.3 Dependency on Logical Context](#page-159-0) . . . . . . . . . . . . 160 [9.5.4.4 Dependency on External Code](#page-159-1) . . . . . . . . . . . . 160 [9.5.5 Description-Model for the Execution Time](#page-160-0) . . . . . . . . . . . 161 [9.5.5.1 Detailed Structure of an Execution-Time Description](#page-160-1) 161 [9.5.5.2 ExecutionTime References an "ECU"](#page-162-0) . . . . . . . . . 163 [9.5.5.3 ExecutionTime Includes a HW-Configuration](#page-162-1) . . . . . 163 [9.5.5.4 ExecutionTime Includes a MemorySectionLocation](#page-163-0) . 164 [9.5.5.5 ExecutionTime Includes a SoftwareContext](#page-164-0) . . . . . 165 [9.5.5.6 Dependency on External Libraries](#page-165-0) . . . . . . . . . . 166 [9.5.5.7 Several Qualities of Execution Times](#page-165-1) . . . . . . . . . 166

[10 Measurement and Calibration Support](#page-170-0) 171

[10.1 Overview on McSupportData](#page-170-1) . . . . . . . . . . . . . . . . . . . . . . . 171 [10.2 Attributes for McSupportData](#page-176-0) . . . . . . . . . . . . . . . . . . . . . . . 177 [10.3 Support for Software Emulation of Calibration Data](#page-180-0) . . . . . . . . . . . 181 [10.4 Support for Functional Modeling of Measurement and Calibration](#page-186-0) . . . 187 [10.5 Support for Structuring of Measurement and Calibration](#page-190-0) . . . . . . . . 191 [10.6 McSupportData for Rapid Prototyping](#page-194-0) . . . . . . . . . . . . . . . . . . 195 [10.7 Rapid Prototyping support data](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . 199 [10.7.1 Rapid Prototyping support for software components or basic](#page-198-1)

[software modules](#page-198-1) . . . . . . . . . . . . . . . . . . . . . . . . 199

[10.7.2 Differentiation of execution contexts](#page-205-0) . . . . . . . . . . . . . . 206

[11 BSW Variant Handling](#page-212-0) 213

[12 Implementation Conformance Statement](#page-219-0) 220

[13 BSW Service Needs](#page-224-0) 225

7 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[13.1 Overview](#page-224-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 225

[12.1 Background](#page-219-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 220 [12.2 Interface Level](#page-219-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 220 [12.3 Internal Behavior Level](#page-221-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 222 [12.4 Implementation Level](#page-221-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 222 [12.5 Configuration and Variants](#page-222-0) . . . . . . . . . . . . . . . . . . . . . . . . . 223

[11.1 BSW Interface Variation Points](#page-212-1) . . . . . . . . . . . . . . . . . . . . . . 213 [11.2 BSW Behavior Variation Points](#page-215-0) . . . . . . . . . . . . . . . . . . . . . . 216 [11.3 BSW Implementation Variation Points](#page-217-0) . . . . . . . . . . . . . . . . . . . 218

[13.2 Specific Service Needs](#page-230-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 231 [13.2.1 NvM Service Dependencies](#page-238-0) . . . . . . . . . . . . . . . . . . 239 13.2.1.1 Nvm [Use Case: Permanent RAM Block](#page-238-1) . . . . . . . . 239 [13.2.1.2 Nvm Use Case:](#page-240-0) Temporary RAM Block . . . . . . 241

[13.2.1.3 Nvm Use Case: RAM Block with explicit synchro-](#page-241-0)

[13.2.2 Diagnostic Service Dependency](#page-243-0) . . . . . . . . . . . . . . . . 244 [13.2.2.1 Function Inhibition Needs](#page-243-1) . . . . . . . . . . . . . . . 244 [13.2.2.2 Diagnostic Event Needs](#page-244-0) . . . . . . . . . . . . . . . . 245 [13.2.2.3 Diagnostic Communication Needs](#page-246-0) . . . . . . . . . . 247 [13.2.2.4 OBD Service Needs](#page-253-0) . . . . . . . . . . . . . . . . . . 254 [13.2.3 Watchdog Service Dependencies](#page-254-0) . . . . . . . . . . . . . . . 255 [13.2.4 Watchdog Service use Case: Local Supervision](#page-254-1) . . . . . . . 255

[13.2.5 Watchdog Service use Case: Control global supervision or](#page-256-0)

[13.3 Basic Software Production Errors](#page-259-0) . . . . . . . . . . . . . . . . . . . . . 260 [13.4 Error Tracer Needs](#page-263-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 264 [13.4.1 Default Error Tracer Service use Case: report failure](#page-265-0) . . . . . 266 [13.5 Hardware Test Manager](#page-265-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 266 [13.5.1 HtssM Service Use Case: Query results of hardware tests](#page-266-0) . 267

[A Glossary](#page-267-0) 268

[B Constraint and Specification History](#page-271-0) 272

8 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[B.1 Constraint History of this Document according to AUTOSAR R4.0.1](#page-271-1) . . 272 [B.1.1 Changed Constraints in R4.0.1](#page-271-2) . . . . . . . . . . . . . . . . . 272 [B.1.2 Added Constraints in R4.0.1](#page-271-3) . . . . . . . . . . . . . . . . . . 272 [B.1.3 Deleted Constraints](#page-272-0) . . . . . . . . . . . . . . . . . . . . . . . 273 [B.2 Constraint History of this Document according to AUTOSAR R4.0.2](#page-272-1) . . 273 [B.2.1 Changed Constraints in R4.0.2](#page-272-2) . . . . . . . . . . . . . . . . . 273 [B.2.2 Added Constraints in R4.0.2](#page-272-3) . . . . . . . . . . . . . . . . . . 273 [B.2.3 Deleted Constraints in R4.0.2](#page-272-4) . . . . . . . . . . . . . . . . . . 273 [B.3 Constraint History of this Document according to AUTOSAR R4.0.3](#page-272-5) . . 273 [B.3.1 Changed Constraints in R4.0.3](#page-272-6) . . . . . . . . . . . . . . . . . 273 [B.3.2 Added Specification Items in R4.0.3](#page-272-7) . . . . . . . . . . . . . . 273 [B.3.3 Added Constraints in R4.0.3](#page-274-0) . . . . . . . . . . . . . . . . . . 275 [B.3.4 Deleted Constraints in R4.0.3](#page-274-1) . . . . . . . . . . . . . . . . . . 275 [B.4 Constraint History of this Document according to AUTOSAR R4.1.1](#page-274-2) . . 275 [B.4.1 Changed Specification Items in R4.1.1](#page-274-3) . . . . . . . . . . . . 275 [B.4.2 Changed Constraints in R4.1.1](#page-275-0) . . . . . . . . . . . . . . . . . 276 [B.4.3 Added Specification Items in R4.1.1](#page-275-1) . . . . . . . . . . . . . . 276 [B.4.4 Added Constraints in R4.1.1](#page-276-0) . . . . . . . . . . . . . . . . . . 277 [B.4.5 Deleted Specification Items in R4.1.1](#page-276-1) . . . . . . . . . . . . . 277

[13.2.6 ECU State Manager Service Needs](#page-257-0) . . . . . . . . . . . . . . 258 [13.2.6.1 EcuM Flex Use Case: select Shutdown Target](#page-257-1) . . . . 258 [13.2.6.2 EcuM Flex Use Case: select Boot Target](#page-258-0) . . . . . . . 259 [13.2.6.3 EcuM Flex Use Case: use Alarm Clock](#page-258-1) . . . . . . . 259

[nization](#page-241-0) . . . . . . . . . . . . . . . . . . . . . . . . . 242

[get global supervision status](#page-256-0) . . . . . . . . . . . . . . . . . . 257

[B.4.6 Deleted Constraints in R4.1.1](#page-276-2) . . . . . . . . . . . . . . . . . . 277 [B.5 Constraint History of this Document according to AUTOSAR R4.2.1](#page-277-0) . . 278 [B.5.1 Changed Constraints in R4.2.1](#page-277-1) . . . . . . . . . . . . . . . . . 278 [B.5.2 Added Constraints in R4.2.1](#page-277-2) . . . . . . . . . . . . . . . . . . 278 [B.5.3 Deleted Constraints in R4.2.1](#page-277-3) . . . . . . . . . . . . . . . . . . 278 [B.5.4 Changed Specification Items in R4.2.1](#page-277-4) . . . . . . . . . . . . 278 [B.5.5 Added Specification Items in R4.2.1](#page-277-5) . . . . . . . . . . . . . . 278 [B.5.6 Deleted Specification Items in R4.2.1](#page-278-0) . . . . . . . . . . . . . 279 [B.6 Constraint History of this Document according to AUTOSAR R4.2.2](#page-278-1) . . 279 [B.6.1 Added Traceables in 4.2.2](#page-278-2) . . . . . . . . . . . . . . . . . . . . 279 [B.6.2 Changed Traceables in 4.2.2](#page-278-3) . . . . . . . . . . . . . . . . . . 279 [B.6.3 Deleted Traceables in 4.2.2](#page-278-4) . . . . . . . . . . . . . . . . . . . 279 [B.6.4 Added Constraints in 4.2.2](#page-279-0) . . . . . . . . . . . . . . . . . . . 280 [B.6.5 Changed Constraints in 4.2.2](#page-279-1) . . . . . . . . . . . . . . . . . . 280 [B.6.6 Deleted Constraints in 4.2.2](#page-279-2) . . . . . . . . . . . . . . . . . . 280 [B.7 Constraint History of this Document according to AUTOSAR R4.3.0](#page-279-3) . . 280 [B.7.1 Added Traceables in 4.3.0](#page-279-4) . . . . . . . . . . . . . . . . . . . . 280 [B.7.2 Changed Traceables in 4.3.0](#page-280-0) . . . . . . . . . . . . . . . . . . 281 [B.7.3 Deleted Traceables in 4.3.0](#page-281-0) . . . . . . . . . . . . . . . . . . . 282 [B.7.4 Added Constraints in 4.3.0](#page-281-1) . . . . . . . . . . . . . . . . . . . 282 [B.7.5 Changed Constraints in 4.3.0](#page-281-2) . . . . . . . . . . . . . . . . . . 282 [B.7.6 Deleted Constraints in 4.3.0](#page-281-3) . . . . . . . . . . . . . . . . . . 282 [B.8 Constraint History of this Document according to AUTOSAR R4.3.1](#page-282-0) . . 283 [B.8.1 Added Traceables in 4.3.1](#page-282-1) . . . . . . . . . . . . . . . . . . . . 283 [B.8.2 Changed Traceables in 4.3.1](#page-282-2) . . . . . . . . . . . . . . . . . . 283 [B.8.3 Deleted Traceables in 4.3.1](#page-282-3) . . . . . . . . . . . . . . . . . . . 283 [B.8.4 Added Constraints in 4.3.1](#page-282-4) . . . . . . . . . . . . . . . . . . . 283 [B.8.5 Changed Constraints in 4.3.1](#page-283-0) . . . . . . . . . . . . . . . . . . 284 [B.8.6 Deleted Constraints in 4.3.1](#page-283-1) . . . . . . . . . . . . . . . . . . 284 [B.9 Constraint History of this Document according to AUTOSAR R4.4.0](#page-283-2) . . 284 [B.9.1 Added Traceables in 4.4.0](#page-283-3) . . . . . . . . . . . . . . . . . . . . 284 [B.9.2 Changed Traceables in 4.4.0](#page-283-4) . . . . . . . . . . . . . . . . . . 284 [B.9.3 Deleted Traceables in 4.4.0](#page-284-0) . . . . . . . . . . . . . . . . . . . 285 [B.9.4 Added Constraints in 4.4.0](#page-284-1) . . . . . . . . . . . . . . . . . . . 285 [B.9.5 Changed Constraints in 4.4.0](#page-284-2) . . . . . . . . . . . . . . . . . . 285 [B.9.6 Deleted Constraints in 4.4.0](#page-284-3) . . . . . . . . . . . . . . . . . . 285 [B.10 Constraint History of this Document according to AUTOSAR R19-11](#page-285-0) . 286 [B.10.1 Added Traceables in 19-11](#page-285-1) . . . . . . . . . . . . . . . . . . . 286 [B.10.2 Changed Traceables in 19-11](#page-285-2) . . . . . . . . . . . . . . . . . . 286 [B.10.3 Deleted Traceables in 19-11](#page-285-3) . . . . . . . . . . . . . . . . . . 286 [B.10.4 Added Constraints in 19-11](#page-285-4) . . . . . . . . . . . . . . . . . . . 286 [B.10.5 Changed Constraints in 19-11](#page-286-0) . . . . . . . . . . . . . . . . . 287 [B.10.6 Deleted Constraints in 19-11](#page-287-0) . . . . . . . . . . . . . . . . . . 288 [B.11 Constraint History of this Document according to AUTOSAR R20-11](#page-287-1) . 288 [B.11.1 Added Traceables in R20-11](#page-287-2) . . . . . . . . . . . . . . . . . . 288 [B.11.2 Changed Traceables in R20-11](#page-287-3) . . . . . . . . . . . . . . . . . 288

9 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[B.11.3 Deleted Traceables in R20-11](#page-287-4) . . . . . . . . . . . . . . . . . 288 [B.11.4 Added Constraints in R20-11](#page-288-0) . . . . . . . . . . . . . . . . . . 289 [B.11.5 Changed Constraints in R20-11](#page-288-1) . . . . . . . . . . . . . . . . 289 [B.11.6 Deleted Constraints in R20-11](#page-288-2) . . . . . . . . . . . . . . . . . 289 [B.12 Constraint History of this Document according to AUTOSAR R21-11](#page-288-3) . 289 [B.12.1 Added Traceables in R21-11](#page-288-4) . . . . . . . . . . . . . . . . . . 289 [B.12.2 Changed Traceables in R21-11](#page-288-5) . . . . . . . . . . . . . . . . . 289 [B.12.3 Deleted Traceables in R21-11](#page-289-0) . . . . . . . . . . . . . . . . . 290 [B.12.4 Added Constraints in R21-11](#page-289-1) . . . . . . . . . . . . . . . . . . 290 [B.12.5 Changed Constraints in R21-11](#page-289-2) . . . . . . . . . . . . . . . . 290 [B.12.6 Deleted Constraints in R21-11](#page-290-0) . . . . . . . . . . . . . . . . . 291 [B.13 Constraint History of this Document according to AUTOSAR R22-11](#page-290-1) . 291 [B.13.1 Added Traceables in R22-11](#page-290-2) . . . . . . . . . . . . . . . . . . 291 [B.13.2 Changed Traceables in R22-11](#page-290-3) . . . . . . . . . . . . . . . . . 291 [B.13.3 Deleted Traceables in R22-11](#page-290-4) . . . . . . . . . . . . . . . . . 291 [B.13.4 Added Constraints in R22-11](#page-291-0) . . . . . . . . . . . . . . . . . . 292 [B.13.5 Changed Constraints in R22-11](#page-294-0) . . . . . . . . . . . . . . . . 295 [B.13.6 Deleted Constraints in R22-11](#page-294-1) . . . . . . . . . . . . . . . . . 295

[C Mentioned Class Tables](#page-295-0) 296

[D Upstream Mapping](#page-345-0) 346

[E Splitable Elements in the Scope of this Document](#page-360-0) 361

[F Variation Points in the Scope of this Document](#page-364-0) 365

10 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[D.1 Introduction](#page-345-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 346 [D.2 NvM](#page-346-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 347 [D.3 WdgM](#page-353-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 354 [D.4 Dcm](#page-354-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 355 [D.5 Dem](#page-356-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 357 [D.6 FiM](#page-358-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 359 [D.7 ComM](#page-359-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 360 [D.8 StbM](#page-359-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 360

**References**

<span id="page-10-4"></span>[5] Glossary

<span id="page-10-6"></span>[7] System Template

<span id="page-10-0"></span>[1] Generic Structure Template

AUTOSAR\_SRS\_BSWGeneral

<span id="page-10-3"></span>[4] Methodology for Classic Platform AUTOSAR\_TR\_Methodology

AUTOSAR\_TR\_Glossary

<span id="page-10-8"></span>[9] Standardization Template

<span id="page-10-5"></span>[6] Software Component Template

AUTOSAR\_TPS\_SystemTemplate

<span id="page-10-7"></span>[8] AUTOSAR XML Schema Production Rules

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-10-9"></span>[10] Basic Software Module Description Template

<span id="page-10-10"></span>[11] Specification of ECU Configuration

<span id="page-10-11"></span>[12] Specification of Timing Extensions

<span id="page-10-12"></span>[13] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-10-13"></span>[14] List of Basic Software Modules

ASAM-AE-MDX-V1\_0\_0.pdf

<http://www.asam.net>

<span id="page-10-15"></span>[16] Guide to BSW Distribution

<span id="page-10-16"></span>[17] Virtual Functional Bus AUTOSAR\_EXP\_VFB

AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_EXP\_BSWDistributionGuide

AUTOSAR\_TPS\_ECUConfiguration

AUTOSAR\_TPS\_TimingExtensions

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_RS\_BSWModuleDescriptionTemplate

<span id="page-10-2"></span>[3] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_TPS\_XMLSchemaProductionRules

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-10-14"></span>[15] Meta Data Exchange Format for Software Module Sharing V1.0 (MDX V1.0)

11 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-10-1"></span>[2] Requirements on Basic Software Module Description Template

<span id="page-11-0"></span>[18] Specification of Operating System

<span id="page-11-1"></span>[19] Specification of Memory Mapping

<span id="page-11-3"></span>[21] ASAM MCD-2 MC (ASAP2 / A2L)

<http://www.asam.net>

AUTOSAR\_SWS\_MemoryMapping

<span id="page-11-2"></span>[20] Specification of ECU Resource Template

AUTOSAR\_TPS\_ECUResourceTemplate

ASAM\_AE\_MCD-2\_MC\_BS\_V1-7-1.pdf

AUTOSAR\_MOD\_GeneralBlueprints

<span id="page-11-5"></span>[23] Specification of Function Inhibition Manager

<span id="page-11-6"></span>[24] Specification of Diagnostic Event Manager

AUTOSAR\_SWS\_WatchdogManager

AUTOSAR\_SWS\_ECUStateManager

AUTOSAR\_SWS\_DefaultErrorTracer

<http://www.omg.org/spec/SPEM/2.0/>

<span id="page-11-7"></span>[25] Specification of Watchdog Manager

<span id="page-11-8"></span>[26] Specification of ECU State Manager

AUTOSAR\_SWS\_BSWGeneral

<span id="page-11-10"></span>[28] Specification of Default Error Tracer

<span id="page-11-4"></span>[22] Collection of blueprints for AUTOSAR M1 models

AUTOSAR\_SWS\_FunctionInhibitionManager

AUTOSAR\_SWS\_DiagnosticEventManager

<span id="page-11-9"></span>[27] General Specification of Basic Software Modules

<span id="page-11-11"></span>[29] Software Process Engineering Meta-Model Specification

12 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AUTOSAR\_SWS\_OS

This is the documentation of the template for the Basic Software Module Description

The BSWMD is a formal notation of all information belonging to a certain BSW artifact (BSW module or BSW cluster) in addition to the implementation of that artifact. There

The BSWMDT - the *template* to be used for the BSWMD - is the standardized format which has to be used for this description in AUTOSAR. The template is represented in UML as part of the overall AUTOSAR meta-model and is part of the XML schema generated out of this meta-model. This document describes all the elements which belong to this template. These elements are maintained in two different packages of

• The package BswModuleTemplate contains all elements which are used exclu-

• Some elements of the BSWMDT, for example for the description of implementation aspects and resource consumption, are used also within the Software Component Template (SWCT). These elements belong to the CommonStructure

package of the meta-model and are also described within this document.

For clarification, please note that the GenericStructure package of the meta-model contains some fundamental infrastructure meta-classes and common patterns that are described in [\[1\]](#page-10-0). These elements are also used within the BswModuleTemplate but

This document addresses people who need to have a deeper understanding of the BSWMDT part of the meta-model, for example tool developers and those who maintain the meta-model. It is not intended as a guideline for the BSW developers who will have

For further information on the overall goal of this document refer to the related require-

13 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

to provide the actual BSWMD, i.e. who have to "fill out" the template.

are several possible use cases for such a description, see [3.1](#page-20-1) for details.

<span id="page-12-0"></span>**1 General Information**

<span id="page-12-1"></span>**1.1 Document Scope**

the AUTOSR meta-model:

for details refer to [\[1\]](#page-10-0).

• Variant handling

• Documentation

ments document, see [\[2\]](#page-10-1).

sively by the BSWMDT.

Generic Structure provides details about

• Commonly used meta-classes and primitives

• AUTOSAR top level structure

(BSWMDT).

Due to the complexity of the meta-model, the text in some class-diagrams in this document is too small to be read on printed paper of normal size. It is recommended to use the electronic document and enlarge these diagrams on a computer screen if required.

In the context of this document, only a single imposition time applies: "**at the time**

The following table contains a list of abbreviations used in the scope of this document

14 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**when the configuration of the BSW module is finished**".

along with the spelled-out meaning of each of the abbreviations.

BSWMDT Basic Software Module Description Template

ICS Implementation Conformance Statement IOC Inter OS-Application Communication MC Measurement and Calibration MSR Manufacturer Supplier Relationship

ICC1, ICC2, ICC3 AUTOSAR Implementation Conformance Class 1...3

BSWMD Basic Software Module Description

DEM Diagnostic Event Manager ECU Electronic Control Unit ECUC ECU Configuration

ISR Interrupt Service Routine

NvM Non Volatile Memory

The following input documents have been used to develop the BSWMDT:

• Requirements on BSW Module Description Template [\[2\]](#page-10-1)

• General Requirements on Basic Software Modules [\[3\]](#page-10-2)

<span id="page-13-0"></span>**1.2 Input Documents**

• Generic Structure Template [\[1\]](#page-10-0)

• AUTOSAR Methodology [\[4\]](#page-10-3)

• Software Component Template [\[6\]](#page-10-5)

<span id="page-13-3"></span>• XML Schema Production Rules [\[8\]](#page-10-7)

<span id="page-13-1"></span>**1.3 Imposition Times of Constraints**

• AUTOSAR Glossary [\[5\]](#page-10-4)

• System Template [\[7\]](#page-10-6)

<span id="page-13-2"></span>**1.4 Abbreviations**

*Abbreviation meaning* BSW Basic Software

NVRAM Non Volatile RAM OS Operating System

ARXML AUTOSAR XML

<span id="page-14-0"></span>**1.5 Document Conventions**

AUTOSAR XML Schema.

against misconfiguration.

tool.

RAM Random Access Memory ROM Read-only Memory SWC Software Component SWS Software Specification

SWCT Software Component Template UML Unified Modeling Language

XML Extensible Markup Language

**Table 1.1: Abbreviations used in the scope of this Document**

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-320-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-320-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

15 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

extract shall be applied when the Ecu configuration for the Com stack is created.

be violated because an incomplete model will obviously show inconsistencies.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-296-0) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

16 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

for implementers of AUTOSAR authoring tools.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

the following meaning:

field.

([\[9\]](#page-10-8)).

ventions of the standard.

Traceability ([\[9\]](#page-10-8)).

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

[\[TPS\\_BSWMDT\\_04000\]](#page-23-2) [\[TPS\\_BSWMDT\\_04001\]](#page-26-0) [\[TPS\\_BSWMDT\\_04016\]](#page-50-1) [\[TPS\\_BSWMDT\\_04017\]](#page-50-2) [\[TPS\\_BSWMDT\\_04030\]](#page-123-0) [\[TPS\\_BSWMDT\\_04031\]](#page-123-1) [\[TPS\\_BSWMDT\\_04036\]](#page-126-0) [\[TPS\\_BSWMDT\\_04039\]](#page-130-2) [\[TPS\\_BSWMDT\\_04040\]](#page-131-1) [\[TPS\\_BSWMDT\\_04045\]](#page-138-3) [\[TPS\\_BSWMDT\\_04071\]](#page-26-1) [\[TPS\\_BSWMDT\\_04079\]](#page-26-2) [\[TPS\\_BSWMDT\\_04085\]](#page-136-1) [\[TPS\\_BSWMDT\\_04086\]](#page-137-0)

[\[TPS\\_BSWMDT\\_04045\]](#page-138-3) [\[TPS\\_BSWMDT\\_04046\]](#page-142-0) [\[TPS\\_BSWMDT\\_04048\]](#page-144-0) [\[TPS\\_BSWMDT\\_04049\]](#page-150-3)

[\[TPS\\_BSWMDT\\_04033\]](#page-125-1) [\[TPS\\_BSWMDT\\_04034\]](#page-125-2)

[\[TPS\\_BSWMDT\\_04007\]](#page-32-2) [\[TPS\\_BSWMDT\\_04156\]](#page-33-0)

[\[TPS\\_BSWMDT\\_04049\]](#page-150-3) [\[TPS\\_BSWMDT\\_04071\]](#page-26-1)

[\[TPS\\_BSWMDT\\_04052\]](#page-162-3) [\[TPS\\_BSWMDT\\_04053\]](#page-163-1) [\[TPS\\_BSWMDT\\_04054\]](#page-164-1) [\[TPS\\_BSWMDT\\_04055\]](#page-165-2)

[\[TPS\\_BSWMDT\\_04035\]](#page-126-1) [\[TPS\\_BSWMDT\\_04069\]](#page-222-1)

[\[TPS\\_BSWMDT\\_04031\]](#page-123-1) [\[TPS\\_BSWMDT\\_04040\]](#page-131-1) [\[TPS\\_BSWMDT\\_04068\]](#page-221-2) [\[TPS\\_BSWMDT\\_04085\]](#page-136-1) [\[TPS\\_BSWMDT\\_04086\]](#page-137-0) [\[TPS\\_BSWMDT\\_04092\]](#page-143-0)

[\[TPS\\_BSWMDT\\_04033\]](#page-125-1) [\[TPS\\_BSWMDT\\_04069\]](#page-222-1)

[\[TPS\\_BSWMDT\\_04016\]](#page-50-1) [\[TPS\\_BSWMDT\\_04017\]](#page-50-2)

[\[TPS\\_BSWMDT\\_04006\]](#page-28-0) [\[TPS\\_BSWMDT\\_04019\]](#page-74-1) [\[TPS\\_BSWMDT\\_04020\]](#page-87-1) [\[TPS\\_BSWMDT\\_04027\]](#page-108-0) [\[TPS\\_BSWMDT\\_04067\]](#page-221-3) [\[TPS\\_BSWMDT\\_04072\]](#page-71-2)

[\[TPS\\_BSWMDT\\_04046\]](#page-142-0) [\[TPS\\_BSWMDT\\_04047\]](#page-142-1) [\[TPS\\_BSWMDT\\_04049\]](#page-150-3) [\[TPS\\_BSWMDT\\_04080\]](#page-149-0)

[\[TPS\\_BSWMDT\\_04080\]](#page-149-0)

[\[TPS\\_BSWMDT\\_04126\]](#page-18-0)

[\[TPS\\_BSWMDT\\_04032\]](#page-124-0)

[\[TPS\\_BSWMDT\\_04076\]](#page-19-0)

[\[TPS\\_BSWMDT\\_04077\]](#page-19-1)

[\[TPS\\_BSWMDT\\_04097\]](#page-143-1)

[\[TPS\\_BSWMDT\\_04126\]](#page-18-0)

[\[TPS\\_BSWMDT\\_04126\]](#page-18-0)

[\[TPS\\_BSWMDT\\_04128\]](#page-108-1)

<span id="page-16-0"></span>**2 Requirements Traceability**

<span id="page-16-7"></span>**[RS\_BSWMD\_00001]** Main source of information on BSW

<span id="page-16-18"></span>**[RS\_BSWMD\_00005]** Description of the memory needs of

<span id="page-16-14"></span>**[RS\_BSWMD\_00007]** Provide vendor-specific published information

<span id="page-16-1"></span>**[RS\_BSWMD\_00008]** BSW Module Description SHALL be tool processable

<span id="page-16-11"></span>**[RS\_BSWMD\_00011]** Guaranteed execution context of API calls

<span id="page-16-4"></span>**[RS\_BSWMD\_00013]** Describe configuration class of ECU

<span id="page-16-16"></span>**[RS\_BSWMD\_00024]** Support description of module

<span id="page-16-15"></span>**[RS\_BSWMD\_00027]** Provide Vendor-Specific Module Definition

<span id="page-16-2"></span>**[RS\_BSWMD\_00028]** Development according to the

<span id="page-16-3"></span>**[RS\_BSWMD\_00029]** Transformation of BSWMD template

<span id="page-16-10"></span>**[RS\_BSWMD\_00030]** Publish resource needs for the BSW Scheduler

<span id="page-16-19"></span>**[RS\_BSWMD\_00031]** Description of used memory section names

<span id="page-16-12"></span>**[RS\_BSWMD\_00009]** Description of peripheral register usage

and integration

**Requirement Description Satisfied by**

the software implementation

Configuration Parameters

<span id="page-16-5"></span>**[RS\_BSWMD\_00015]** Timing requirements [\[TPS\\_BSWMDT\\_04077\]](#page-19-1)

specific published information

AUTOSAR Generic Structure Template document

modeling according to the AUTOSAR XML Schema Production Rules

Module ECU Configuration activity

are satisfied in this document.

The following table references the requirements specified in [\[10\]](#page-10-9) and denotes how they

<span id="page-16-17"></span>**[RS\_BSWMD\_00010]** Compiler version and settings [\[TPS\\_BSWMDT\\_04043\]](#page-135-2) [\[TPS\\_BSWMDT\\_04068\]](#page-221-2)

<span id="page-16-8"></span>**[RS\_BSWMD\_00014]** Support of BSW Module clusters [\[TPS\\_BSWMDT\\_04020\]](#page-87-1) [\[TPS\\_BSWMDT\\_04047\]](#page-142-1)

<span id="page-16-6"></span>**[RS\_BSWMD\_00016]** Timing guarantees [\[TPS\\_BSWMDT\\_04050\]](#page-160-2) [\[TPS\\_BSWMDT\\_04051\]](#page-162-2)

<span id="page-16-9"></span>**[RS\_BSWMD\_00025]** Support for shipment information [\[TPS\\_BSWMDT\\_04001\]](#page-26-0) [\[TPS\\_BSWMDT\\_04030\]](#page-123-0)

<span id="page-16-13"></span>**[RS\_BSWMD\_00026]** Description of supported hardware [\[TPS\\_BSWMDT\\_04032\]](#page-124-0) [\[TPS\\_BSWMDT\\_04068\]](#page-221-2)

5

17 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04034\]](#page-125-2) [\[TPS\\_BSWMDT\\_04035\]](#page-126-1)

[\[TPS\\_BSWMDT\\_04041\]](#page-132-1) [\[TPS\\_BSWMDT\\_04042\]](#page-133-0)

[\[TPS\\_BSWMDT\\_04033\]](#page-125-1) [\[TPS\\_BSWMDT\\_04069\]](#page-222-1)

[\[TPS\\_BSWMDT\\_04007\]](#page-32-2) [\[TPS\\_BSWMDT\\_04156\]](#page-33-0)

[\[TPS\\_BSWMDT\\_04000\]](#page-23-2) [\[TPS\\_BSWMDT\\_04002\]](#page-26-3) [\[TPS\\_BSWMDT\\_04008\]](#page-38-0) [\[TPS\\_BSWMDT\\_04009\]](#page-39-0) [\[TPS\\_BSWMDT\\_04028\]](#page-114-0) [\[TPS\\_BSWMDT\\_04066\]](#page-219-3) [\[TPS\\_BSWMDT\\_04130\]](#page-27-0) [\[TPS\\_BSWMDT\\_04153\]](#page-26-4)

[\[TPS\\_BSWMDT\\_04008\]](#page-38-0) [\[TPS\\_BSWMDT\\_04009\]](#page-39-0)

[\[TPS\\_BSWMDT\\_04002\]](#page-26-3) [\[TPS\\_BSWMDT\\_04007\]](#page-32-2) [\[TPS\\_BSWMDT\\_04009\]](#page-39-0) [\[TPS\\_BSWMDT\\_04010\]](#page-40-0) [\[TPS\\_BSWMDT\\_04011\]](#page-40-1) [\[TPS\\_BSWMDT\\_04012\]](#page-42-0) [\[TPS\\_BSWMDT\\_04066\]](#page-219-3) [\[TPS\\_BSWMDT\\_04091\]](#page-42-1) [\[TPS\\_BSWMDT\\_04130\]](#page-27-0) [\[TPS\\_BSWMDT\\_04153\]](#page-26-4)

[\[TPS\\_BSWMDT\\_04007\]](#page-32-2) [\[TPS\\_BSWMDT\\_04009\]](#page-39-0) [\[TPS\\_BSWMDT\\_04010\]](#page-40-0) [\[TPS\\_BSWMDT\\_04011\]](#page-40-1) [\[TPS\\_BSWMDT\\_04012\]](#page-42-0) [\[TPS\\_BSWMDT\\_04066\]](#page-219-3) [\[TPS\\_BSWMDT\\_04091\]](#page-42-1) [\[TPS\\_BSWMDT\\_04156\]](#page-33-0)

[\[TPS\\_BSWMDT\\_04030\]](#page-123-0) [\[TPS\\_BSWMDT\\_04031\]](#page-123-1)

[\[TPS\\_BSWMDT\\_04026\]](#page-107-1) [\[TPS\\_BSWMDT\\_04029\]](#page-224-2) [\[TPS\\_BSWMDT\\_04110\]](#page-262-0) [\[TPS\\_BSWMDT\\_04111\]](#page-262-1) [\[TPS\\_BSWMDT\\_04112\]](#page-263-1) [\[TPS\\_BSWMDT\\_04113\]](#page-229-0)

[\[TPS\\_BSWMDT\\_04063\]](#page-212-2) [\[TPS\\_BSWMDT\\_04064\]](#page-215-1) [\[TPS\\_BSWMDT\\_04065\]](#page-217-1) [\[TPS\\_BSWMDT\\_04070\]](#page-223-0)

[\[TPS\\_BSWMDT\\_04021\]](#page-88-2) [\[TPS\\_BSWMDT\\_04022\]](#page-91-1)

[\[TPS\\_BSWMDT\\_04004\]](#page-28-1) [\[TPS\\_BSWMDT\\_04013\]](#page-43-1) [\[TPS\\_BSWMDT\\_04021\]](#page-88-2) [\[TPS\\_BSWMDT\\_04025\]](#page-94-1)

[\[TPS\\_BSWMDT\\_04034\]](#page-125-2)

[\[TPS\\_BSWMDT\\_04066\]](#page-219-3)

[\[TPS\\_BSWMDT\\_04156\]](#page-33-0)

[\[TPS\\_BSWMDT\\_04035\]](#page-126-1)

[\[TPS\\_BSWMDT\\_04127\]](#page-224-3)

[\[TPS\\_BSWMDT\\_04018\]](#page-79-1)

[\[TPS\\_BSWMDT\\_04076\]](#page-19-0)

[\[TPS\\_BSWMDT\\_04090\]](#page-212-3)

[\[TPS\\_BSWMDT\\_04033\]](#page-125-1)

[\[TPS\\_BSWMDT\\_04023\]](#page-92-1)

4

<span id="page-17-20"></span>**[RS\_BSWMD\_00037]** Needed libraries [\[TPS\\_BSWMDT\\_04041\]](#page-132-1) [\[TPS\\_BSWMDT\\_04042\]](#page-133-0)

<span id="page-17-21"></span>**[RS\_BSWMD\_00044]** Description of generated artifacts [\[TPS\\_BSWMDT\\_04041\]](#page-132-1) [\[TPS\\_BSWMDT\\_04042\]](#page-133-0)

<span id="page-17-6"></span>**[RS\_BSWMD\_00046]** Publish OS resource usage [\[TPS\\_BSWMDT\\_04006\]](#page-28-0) [\[TPS\\_BSWMDT\\_04072\]](#page-71-2)

<span id="page-17-13"></span>**[RS\_BSWMD\_00052]** Description of the generated RTE [\[TPS\\_BSWMDT\\_04026\]](#page-107-1) [\[TPS\\_BSWMDT\\_04048\]](#page-144-0)

<span id="page-17-2"></span>**[RS\_BSWMD\_00055]** Simultaneous Mode transitions [\[TPS\\_BSWMDT\\_04000\]](#page-23-2) [\[TPS\\_BSWMDT\\_04074\]](#page-110-1) 5

18 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Requirement Description Satisfied by**

Generation supported tool version

<span id="page-17-17"></span>**[RS\_BSWMD\_00032]** Recommended ECU Configuration Values

<span id="page-17-18"></span>**[RS\_BSWMD\_00033]** Pre-configured ECU Configuration Values

information

<span id="page-17-19"></span>**[RS\_BSWMD\_00034]** ECU Configuration Editor and

<span id="page-17-15"></span>**[RS\_BSWMD\_00035]** Provide Standardized Module Definition

<span id="page-17-7"></span>**[RS\_BSWMD\_00038]** Required execution context of API calls

<span id="page-17-9"></span>**[RS\_BSWMD\_00040]** Identification of required API and functions

<span id="page-17-4"></span>**[RS\_BSWMD\_00041]** Declaration of the provided API

<span id="page-17-8"></span>**[RS\_BSWMD\_00042]** Description of the required API

<span id="page-17-14"></span>**[RS\_BSWMD\_00043]** Support description of common

<span id="page-17-12"></span>**[RS\_BSWMD\_00045]** Publish resources needed from

<span id="page-17-10"></span>**[RS\_BSWMD\_00047]** Modeling of call-chain dependencies

<span id="page-17-0"></span>**[RS\_BSWMD\_00048]** Tagging of Vendor-Specific Module Definition

<span id="page-17-16"></span>**[RS\_BSWMD\_00050]** Allow vendor-specific modification of

<span id="page-17-11"></span>**[RS\_BSWMD\_00053]** Cyclic time based scheduling of BSW Main Functions

shall be supported

<span id="page-17-5"></span>**[RS\_BSWMD\_00054]** Mode Switches for BSW modules

<span id="page-17-22"></span>**[RS\_BSWMD\_00049]** Describe optional and required elements

argument data types

argument data types

published information

AUTOSAR Services

between BSW Modules

Standardized Module Definition

<span id="page-17-3"></span>**[RS\_BSWMD\_00051]** Description of libraries [\[TPS\\_BSWMDT\\_04071\]](#page-26-1)

<span id="page-17-1"></span>**[RS\_BSWMD\_00039]** Identification of implemented API and functions

[\[TPS\\_BSWMDT\\_04004\]](#page-28-1) [\[TPS\\_BSWMDT\\_04013\]](#page-43-1) [\[TPS\\_BSWMDT\\_04014\]](#page-46-0) [\[TPS\\_BSWMDT\\_04019\]](#page-74-1)

[\[TPS\\_BSWMDT\\_04005\]](#page-28-2) [\[TPS\\_BSWMDT\\_04015\]](#page-47-1) [\[TPS\\_BSWMDT\\_04021\]](#page-88-2) [\[TPS\\_BSWMDT\\_04023\]](#page-92-1)

[\[TPS\\_BSWMDT\\_04000\]](#page-23-2) [\[TPS\\_BSWMDT\\_04074\]](#page-110-1)

[\[TPS\\_BSWMDT\\_04015\]](#page-47-1) [\[TPS\\_BSWMDT\\_04019\]](#page-74-1)

[\[TPS\\_BSWMDT\\_04026\]](#page-107-1) [\[TPS\\_BSWMDT\\_04027\]](#page-108-0) [\[TPS\\_BSWMDT\\_04056\]](#page-173-0) [\[TPS\\_BSWMDT\\_04057\]](#page-174-0) [\[TPS\\_BSWMDT\\_04058\]](#page-174-1) [\[TPS\\_BSWMDT\\_04059\]](#page-179-0) [\[TPS\\_BSWMDT\\_04060\]](#page-180-1) [\[TPS\\_BSWMDT\\_04061\]](#page-183-0) [\[TPS\\_BSWMDT\\_04062\]](#page-183-1) [\[TPS\\_BSWMDT\\_04078\]](#page-186-1) [\[TPS\\_BSWMDT\\_04087\]](#page-188-0) [\[TPS\\_BSWMDT\\_04088\]](#page-188-1) [\[TPS\\_BSWMDT\\_04114\]](#page-180-2) [\[TPS\\_BSWMDT\\_04115\]](#page-180-3) [\[TPS\\_BSWMDT\\_04128\]](#page-108-1) [\[TPS\\_BSWMDT\\_04168\]](#page-190-1) [\[TPS\\_BSWMDT\\_04169\]](#page-192-0) [\[TPS\\_BSWMDT\\_04170\]](#page-193-0) [\[TPS\\_BSWMDT\\_04174\]](#page-174-2) [\[TPS\\_BSWMDT\\_04175\]](#page-174-3) [\[TPS\\_BSWMDT\\_04176\]](#page-174-4) [\[TPS\\_BSWMDT\\_04177\]](#page-174-5)

[\[TPS\\_BSWMDT\\_04081\]](#page-87-2) [\[TPS\\_BSWMDT\\_04082\]](#page-87-3) [\[TPS\\_BSWMDT\\_04083\]](#page-87-4) [\[TPS\\_BSWMDT\\_04084\]](#page-87-5) [\[TPS\\_BSWMDT\\_04154\]](#page-85-0) [\[TPS\\_BSWMDT\\_04155\]](#page-85-1)

[\[TPS\\_BSWMDT\\_04096\]](#page-197-0) [\[TPS\\_BSWMDT\\_04159\]](#page-197-1) [\[TPS\\_BSWMDT\\_04160\]](#page-200-0) [\[TPS\\_BSWMDT\\_04161\]](#page-201-0) [\[TPS\\_BSWMDT\\_04162\]](#page-202-0) [\[TPS\\_BSWMDT\\_04163\]](#page-205-1)

[\[TPS\\_BSWMDT\\_04098\]](#page-55-1) [\[TPS\\_BSWMDT\\_04099\]](#page-56-0) [\[TPS\\_BSWMDT\\_04100\]](#page-56-1) [\[TPS\\_BSWMDT\\_04102\]](#page-81-1) [\[TPS\\_BSWMDT\\_04103\]](#page-74-2) [\[TPS\\_BSWMDT\\_04104\]](#page-81-2)

[\[TPS\\_BSWMDT\\_04101\]](#page-57-1) [\[TPS\\_BSWMDT\\_04106\]](#page-84-2)

[\[TPS\\_BSWMDT\\_04108\]](#page-118-0) [\[TPS\\_BSWMDT\\_04109\]](#page-119-0)

[\[TPS\\_BSWMDT\\_04110\]](#page-262-0) [\[TPS\\_BSWMDT\\_04111\]](#page-262-1)

[\[TPS\\_BSWMDT\\_04025\]](#page-94-1)

[\[TPS\\_BSWMDT\\_04024\]](#page-92-2)

[\[TPS\\_BSWMDT\\_04073\]](#page-84-1)

[\[TPS\\_BSWMDT\\_04178\]](#page-174-6)

[\[TPS\\_BSWMDT\\_04089\]](#page-102-0)

[\[TPS\\_BSWMDT\\_04164\]](#page-206-0)

[\[TPS\\_BSWMDT\\_04105\]](#page-82-0)

[\[TPS\\_BSWMDT\\_04107\]](#page-106-0)

[\[TPS\\_BSWMDT\\_04112\]](#page-263-1)

4

**Requirement Description Satisfied by**

Modules and Application Software

<span id="page-18-2"></span>**[RS\_BSWMD\_00056]** API for Mode switch notification of BSW modules

<span id="page-18-3"></span>**[RS\_BSWMD\_00057]** Triggering of BSW Main Functions by Triggered Events

<span id="page-18-1"></span>**[RS\_BSWMD\_00058]** Simultaneous Triggering by Triggered Events

<span id="page-18-4"></span>**[RS\_BSWMD\_00059]** API for Triggering BSW modules by Triggered Events

Components

<span id="page-18-9"></span>**[RS\_BSWMD\_00063]** Allow enabling of providing Activating Bsw Event API

> ExclusiveArea usage within BSWModuleEntities

and extended production errors

together with other documents as listed in the following:

<span id="page-18-12"></span>**[RS\_BSWMD\_00065]** Provide Rapid Prototyping Support [\[TPS\\_BSWMDT\\_04094\]](#page-195-0) [\[TPS\\_BSWMDT\\_04095\]](#page-196-0)

**Table 2.1: RequirementsTracing**

Some input requirements cannot (or not completely) be traced down to single specification items found in this document. They are satisfied by BSWMDT in a general way

<span id="page-18-0"></span>**[TPS\_BSWMDT\_04126] General meta-model methodology** dThese requirements are implicitly fulfilled because the BSWMDT follows the general methodology of the AUTOSAR meta-model defined in [\[1\]](#page-10-0) and [\[8\]](#page-10-7).c*[\(RS\\_BSWMD\\_00008,](#page-16-1) [RS\\_BSWMD\\_-](#page-16-2)*

19 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-18-8"></span>**[RS\_BSWMD\_00064]** Support optional configuration of

<span id="page-18-5"></span>**[RS\_BSWMD\_00066]** BSW inter-partition client-server

<span id="page-18-6"></span>**[RS\_BSWMD\_00067]** BSW inter-partition sender-receiver communication

<span id="page-18-11"></span>**[RS\_BSWMD\_00068]** BSW Service Execution on Local or Remote Partition

<span id="page-18-13"></span>**[RS\_BSWMD\_00069]** Configuration for production errors

*[00028,](#page-16-2) [RS\\_BSWMD\\_00029\)](#page-16-3)*

communication

Calibration Support

<span id="page-18-7"></span>**[RS\_BSWMD\_00060]** Support exclusive areas in BSW

<span id="page-18-10"></span>**[RS\_BSWMD\_00062]** Provide Measurement and

<span id="page-19-0"></span>**[TPS\_BSWMDT\_04076] ECUC features** dThese requirements are fulfilled by BSWMDT in general due to the possibility of linking ECU configuration artifacts with a BSWMD. For the specific features see [\[11\]](#page-10-10).c*[\(RS\\_BSWMD\\_00013,](#page-16-4) [RS\\_BSWMD\\_-](#page-17-0)*

<span id="page-19-1"></span>**[TPS\_BSWMDT\_04077] Timing requirements and guarantees** dThese requirements are fulfilled by the Specification of Timing Extensions, see [\[12\]](#page-10-11) due to the fact, that timing models can be linked to a BSWMD. The BSWMDT supports this by the specification of meta-model elements for execution time values.c*[\(RS\\_BSWMD\\_00015,](#page-16-5)*

20 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*[00048\)](#page-17-0)*

*[RS\\_BSWMD\\_00016\)](#page-16-6)*

<span id="page-20-0"></span>**3 Use Cases and Modeling Approach**

in this document as a synonym for all three types of artifacts.

There are several possible use cases for the BSWMDT. The following uses cases can be applied for BSW modules (ICC3 conformance class) or for BSW clusters (ICC2 conformance class) and for libraries. For convenience we often use the word "module"

A library can be seen as a special kind of module which provides services to be used within the basic or application software and which are accessed via direct function calls. Thus the following use cases can also be applied to a library. The main difference between a library and a "normal" BSW module is, that library services can directly be called from application SWCs without going via the RTE. As a consequence, there will be certain restrictions on the model elements which can be used for libraries, e.g. a library should not have scheduled functions. However, these restrictions are currently

• The BSWMDT can be used to *specify* a BSW module or cluster (or a set of those) in terms of interfaces and dependencies before it is actually implemented. Details of the internal behavior and implementation are not filled out for this use case. Since the BSWMDT includes variation points, several variants of a BSW module or cluster can be described by a single specification (for details see chapter [11\)](#page-212-0). According to the Methodology [\[4\]](#page-10-3), artifacts on this level are delivered as **BSW**

• The BSWMDT can be used as input for a *conformance test* which tests the conformance of the product (a module, cluster or library) with respect to the AUTOSAR standard. In other words this means that for a conformance test the BSWMD shall be usable as an ICS (implementation conformance statement). See [12](#page-219-0) for details. According to the Methodology, artifacts on this level are delivered as **BSW Module ICS Bundle**. Note that this delivery has to be distinguished from the following one (the BSW Module Delivered Bundle) because

• The BSWMDT can be used to describe an *actually implemented* BSW module or cluster delivered to the integrator of an AUTOSAR ECU. It will contain details of the internal behavior, the implementation and constraints w.r.t. the specification. Especially, there may be more than one implementation (for example for different processors) which have the same specification. According to the Methodology, artifacts on this level are part of a **BSW Module Delivered Bundle** as a result of the activity **Develop BSW Module** (the same delivery also contains the code, as

• The BSWMDT does not only serve as an "upstream" template - i.e. as a format for information provided prior to ECU configuration time - but certain parts of the BSWMD can be used by the *integrator* to add further information or adjust information which was not available at the delivery time of the module. In

21 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Design Bundle** as a result of the activity **Design Basic Software**.

conformance tests require completely configured software.

far it is not generated during integration).

<span id="page-20-1"></span>**3.1 Use Cases**

not formalized.

the Methodology, artifacts on this level are part of the **BSW Module Integration Bundle** and they are created or refined during the activity **Integrate Software**

This use case includes for example adding documentation about the actual resource consumption and adding information in response to the needs of software components and other BSW modules integrated on the ECU (see chapter [5.4\)](#page-48-0).

• Similar to the last case, the BSWMDT allows to add data which are generated from the 'upstream" descriptions in order to support measurement and calibration

• The source code which implements the RTE and the BSW Scheduler is typically generated completely during ECU integration. Therefore the parts of the BSWMD which documents the implementation of this code (e.g. version information, memory sections, data structures for calibration support), shall be generated or updated by the RTE generator (see [\[13\]](#page-10-12) for mandatory parts to be generated).

Details of the work flow for the different use cases are not in the scope of this document (please refer to [\[4\]](#page-10-3)), but the information to be provided in these various steps influences

There is only limited use for the BSWMDT to describe software according to ICC1 conformance class, because in this case the complete BSW (including RTE) on an ECU consists of one single cluster, so that no interfaces or dependencies within the BSW can be described by this template, which means that the relevant parts of the template will be empty. However, even in this case the BSWMDT may be used to document implementation aspects (e.g. the required compiler, resource consumption

The meta-model of the BSWMDT consists of three abstraction layers similar to the SWCT. This approach allows for a better reuse of the more abstract parts of the de-

22 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**for ECU**.

tools (see chapter [10\)](#page-170-0).

the meta-model of the BSWMDT.

or vendor specific configuration parameters).

scription. An overview is shown in Figure [3.1.](#page-22-0)

<span id="page-21-0"></span>**3.2 Three Layer Approach**

InternalBehavior

Implementation

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswInternalBehavior

«atpSplitable»

BswImplementation

**Figure 3.1: Three Layers of the BSW Module Description**

The upper layer, the [BswModuleDescription](#page-28-3), contains the specification of all the

The middle layer, the [BswInternalBehavior](#page-67-0), contains a model of some basic activity inside the module. This model defines the requirements of the module for the configuration of the OS and the BSW Scheduler. There may be several different instances of [BswInternalBehavior](#page-67-0) based on the same [BswModuleDescription](#page-28-3) (even on the same CPU, for example several drivers adhering to the same [BswMod](#page-28-3)[uleDescription](#page-28-3)). The term "behavior" has been chosen in analogy to a similar term in the SWCT. Note that it is restricted only to the scheduling behavior here and does

The bottom layer, the [BswImplementation](#page-122-0) contains information on the individual code. Again, there may be several instances of [BswImplementation](#page-122-0) for the same

The usage of splitable aggregations resp. references between these layers instead of "ordinary" aggregations allows for more flexibility in the XML artifacts: If for example the [BswInternalBehavior](#page-67-0) would aggregate [BswImplementation](#page-122-0), a concrete XML artifact of a [BswInternalBehavior](#page-67-0) would have to be duplicated for every instance of [BswImplementation](#page-122-0). By using splitable aggregations and references, the layers may be kept in separate files and also the lower layers can be modified in later project phases. This is analog to the inclusion of header files in a C-source file: Several implementation files can share the same header file which typically declares more abstract things as function prototypes and the like. The relation from [BswMod](#page-28-3)[uleDescription](#page-28-3) to [BswInternalBehavior](#page-67-0) is a splitable aggregation instead

23 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+behavior 0..1

<span id="page-22-0"></span>+ arReleaseVersion: RevisionLabelString [0..1] + vendorApiInfix: Identifier [0..1]

provided and required interfaces including the dependencies to other modules.

not describe the algorithmic behavior of the module or cluster.

of a reference for semantical reasons and in analogy to the SWCT.

[BswInternalBehavior](#page-67-0).

+internalBehavior 0..\*

BswModuleDescription

+ moduleId: PositiveInteger [0..1]

<span id="page-23-0"></span>**3.3 Several Implementations of the same BSW Module or BSW**

According to the three layer approach, the meta-class [BswModuleDescription](#page-28-3) and an aggregated [BswInternalBehavior](#page-67-0) describe a type of a BSW module or cluster, for which different implementations may exist which are represented by different [BswImplementation](#page-122-0)s (note that the name of the meta-class [BswModuleDescrip](#page-28-3)[tion](#page-28-3) is misleading here, because this meta-class does not contain the complete de-

In case the different implementations of a BSW module or cluster are compiled for different CPUs, the corresponding BSWMDs can be treated as separate artifacts which

In case the implementations are compiled for the same CPU, i.e. are integrated on the same ECU and same address space (for example CAN drivers for several CAN channels), their BSWMDs still should share the [BswModuleDescription](#page-28-3) and (in case it is equal) the [BswInternalBehavior](#page-67-0), but there has to be a mechanism to ensure, that the globally visible C symbols derived from the [BswModuleDescription](#page-28-3) and [BswInternalBehavior](#page-67-0) are unique. This is handled with infixes defined in the

Some BSW modules or clusters not only have interfaces to other BSW modules or clusters, but have also more abstract interfaces accessed from Application SW-Cs via the RTE. These BSW modules or clusters can be AUTOSAR Services, part of the ECU

The more abstract interfaces required here are called AUTOSAR Interfaces (see [\[6\]](#page-10-5)

These AUTOSAR Interfaces are described by means of the Software Component Template (SWCT), they consist of ports, port interfaces and their further detailing. The root classes of the SWCT used to describe these elements for BSW modules are [Ser](#page-329-0)[viceSwComponentType](#page-329-0), [EcuAbstractionSwComponentType](#page-307-0) and [ComplexDe](#page-304-0)[viceDriverSwComponentType](#page-304-0) (see [\[6\]](#page-10-5)) which all are derived from [AtomicSwCom-](#page-298-0)

In addition, the function calls from the RTE into these BSW module shall be modeled as [RunnableEntity](#page-325-0)-s which are also contained in the SWCT. The root class of the SWCT used to describe the [RunnableEntity](#page-325-0)-s (and a few other things) is called

<span id="page-23-2"></span>**[TPS\_BSWMDT\_04000] BSW modules with AUTOSAR Interfaces** dThus for BSW modules or clusters which can be accessed via AUTOSAR Interfaces there shall

24 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

may share the [BswModuleDescription](#page-28-3) and/or [BswInternalBehavior](#page-67-0).

implementation part of the BSWMDT (see chapters [5.1](#page-32-1) and [7\)](#page-121-0).

<span id="page-23-1"></span>**3.4 Relation to SwComponentType**

Abstraction, or Complex Drivers.

and [\[5\]](#page-10-4)).

[ponentType](#page-298-0).

[SwcInternalBehavior](#page-337-0).

**Cluster**

scription of a module or cluster).

be an XML-artifact defining an [AtomicSwComponentType](#page-298-0) and an [SwcInternal-](#page-337-0)[Behavior](#page-337-0) *in addition* to the BSWMD.c*[\(RS\\_BSWMD\\_00001,](#page-16-7) [RS\\_BSWMD\\_00039,](#page-17-1)*

These additional descriptions are required to generate the RTE. Note that in the case of AUTOSAR Services the content of these additional descriptions can vary between different ECUs (for example due to the number of ports the RTE has to create for an AUTOSAR Service) and thus have to be created per ECU. The detailed steps for

In order to trace the dependencies between these additional SWCT descriptions and the associated BSWMD, there is a mapping between the classes [SwcInternalBe-](#page-337-0)

Due to the usage of two different templates for the description of modules mentioned above (i.e. those which have ports for connection to the application software) there is a certain ambiguity how to described the scheduling: With the help of an event model defined in the BSWMDT (see chapter [6](#page-64-0) in this document) or with an event model defined in the [SwcInternalBehavior](#page-337-0) of the SWCT. The two different event models result in different interfaces toward the RTE (the BSW-Scheduler-style C-interfaces resp. the SWC-style C-interfaces which are both generated during RTE contract phase). For the standardized AUTOSAR Services defined up to now the SWC-style interfaces are only used for function calls directly related to communication via ports, whereas for e.g. cyclic events the BSW-Scheduler interfaces shall be used. Note, that there is no such rule for the BSW parts which are not standardized (ECU Abstraction and Complex

Another special case arises when the BSW Scheduler or an interrupt routine triggers a cyclic function which then has to call into the RTE in order to access an SWC. In order to generate the RTE API with the means of the current SWCT, it is required to specify

25 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

a [RunnableEntity](#page-325-0) in this case even if it is not triggered by an RTE event.

[havior](#page-337-0) and [BswInternalBehavior](#page-67-0), see chapter [6.11](#page-110-0) for details.

*[RS\\_BSWMD\\_00055,](#page-17-2) [RS\\_BSWMD\\_00058\)](#page-18-1)*

creating these artifacts are described in [\[6\]](#page-10-5).

Drivers).

BswModuleEntry

SwComponentDocumentation

BswModuleDependency + targetModuleId: PositiveInteger [0..1]

ModeDeclarationGroupPrototype

Trigger + swImplPolicy: SwImplPolicyEnum [0..1]

BswModuleClientServerEntry

+ isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1]

VariableDataPrototype

SwCalibrationAccessEnum [0..1]

+ swCalibrationAccess:

<span id="page-25-0"></span>**4 BSW Module Description Overview**

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription + moduleId: PositiveInteger [0..1]

InternalBehavior

BswInternalBehavior

«atpSplitable»

+internalBehavior 0..\*

the BswModuleDescription.

Figure [4.1](#page-25-1) and the following class table show all the relations of the BSWMDT top layer,

+bswModuleDocumentation

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+targetModuleRef

0..1

«atpUriDef,atpVariation,atpSplitable»

+expectedEntry 0..\*

+implementedEntry

0..1

0..\*

+providedModeGroup

+requiredModeGroup

+bswModuleDependency

+releasedTrigger

+requiredTrigger

0..\*

0..\*

0..\*

0..\*

0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-25-1"></span>«atpVariation,atpSplitable» +arTypedPerInstanceMemory

**Figure 4.1: BSW Module Description Overview**

26 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+requiredClientServerEntry

+providedClientServerEntry

0..\*

0..\*

+requiredData 0..\*

+providedData 0..\*

0..\*

AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable

A

Identifiable

AtpPrototype

AtpStructureElement Identifiable

Referrable

AutosarDataPrototype

<span id="page-26-2"></span>**[TPS\_BSWMDT\_04079] Usage of module [shortName](#page-322-0)** dFor a standardized module of ICC3 conformance class the [BswModuleDescription](#page-28-3).[shortName](#page-322-0) shall be chosen identical to the module abbreviation (resp. library abbreviation) defined in [\[14\]](#page-10-13).c

<span id="page-26-6"></span>**[constr\_4019] BSW module identifier** d[BswModuleDescription](#page-28-3).[moduleId](#page-29-0) shall refer to the identifier of the standardized AUTOSAR modules according to [\[14\]](#page-10-13), if appli-

<span id="page-26-1"></span>**[TPS\_BSWMDT\_04071] Usage of module identifier and category** dIn any case, this identifier in the BSWMD shall be used to document the relation of an artifact to the standard and thus is a useful information for the conformance test. In addition to this, the generic [category](#page-313-0) attribute (inherited from [Identifiable](#page-312-0)) shall be used for a general classification of a [BswModuleDescription](#page-28-3) as shown in the following table. This allows to check for constraints.c*[\(RS\\_BSWMD\\_00001,](#page-16-7) [RS\\_BSWMD\\_00014,](#page-16-8) [RS\\_-](#page-17-3)*

. Otherwise (e.g. for ICC2 clusters) the identifier shall either be empty or chosen

In addition, the [BswModuleDescription](#page-28-3) contains an attribute [moduleId](#page-29-0):

<span id="page-26-7"></span>**[constr\_4020] Allowed categories of [BswModuleDescription](#page-28-3)** d

**LIBRARY** Specifies a Library (not restricted to be used within the BSW).

Note that other values or an empty value are not allowed for [BswModuleDescrip-](#page-28-3)

<span id="page-26-0"></span>**[TPS\_BSWMDT\_04001] Attaching [SwComponentDocumentation](#page-330-0) to a BSWMD** dIt is possible to attach documentation to a [BswModuleDescription](#page-28-3) by using the metaclass [SwComponentDocumentation](#page-330-0). This uses the same concept as the documentation for software components and is described in detail in [\[6\]](#page-10-5).c*[\(RS\\_BSWMD\\_00001,](#page-16-7)*

The meta-class [BswModuleEntry](#page-34-0) describes a single C-function prototype (see chap-

<span id="page-26-3"></span>**[TPS\_BSWMDT\_04002] Provision of [BswModuleEntry](#page-34-0)** dThe interface exported by a [BswModuleDescription](#page-28-3) is the set of [implementedEntry](#page-29-1)-s provided for the usage by other modules (including "main"-functions called by the BSW Scheduler).c*[\(RS\\_-](#page-17-1)*

<span id="page-26-4"></span>**[TPS\_BSWMDT\_04153] Usage of [BswModuleEntry](#page-34-0)** dThe interface required by a [BswModuleDescription](#page-28-3) is the set of [expectedEntry](#page-29-2)-s implemented by other

<span id="page-26-5"></span><sup>1</sup>Note that there may be more than one module in an ECU software with the same identifier, e.g.

27 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**BSW\_MODULE** Specifies a single BSW module (ICC3 granularity). **BSW\_CLUSTER** Specifies a BSW module cluster (ICC2 granularity).

*[\(RS\\_BSWMD\\_00001\)](#page-16-7)*

*[BSWMD\\_00051\)](#page-17-3)*

*category Explanation*

differently from the ones given in [\[14\]](#page-10-13).c*()*

cable[1](#page-26-5)

c*()*

[tion](#page-28-3).

*[RS\\_BSWMD\\_00025\)](#page-16-9)*

ter [5.1\)](#page-32-1) and is used here as follows:

*[BSWMD\\_00039,](#page-17-1) [RS\\_BSWMD\\_00041\)](#page-17-4)*

modules.c*[\(RS\\_BSWMD\\_00039,](#page-17-1) [RS\\_BSWMD\\_00041\)](#page-17-4)*

according to the standard Complex Drivers all have the same identifier.

<span id="page-27-0"></span>**[TPS\_BSWMDT\_04130] Linkage of [BswModuleEntry](#page-34-0)** d[BswModuleEntry](#page-34-0) referenced as [implementedEntry](#page-29-1) by one [BswModuleDescription](#page-28-3) and a [BswMod](#page-34-0)[uleEntry](#page-34-0) referenced as [expectedEntry](#page-29-2) by another [BswModuleDescription](#page-28-3) are

<span id="page-27-1"></span>**[constr\_4093] Entries linked to [BswModuleEntry](#page-34-0)s shall have compatible signature** dMatching [BswModuleEntry](#page-34-0)s according to [\[TPS\\_BSWMDT\\_04130\]](#page-27-0) are compat-

• when the [returnType](#page-34-1)s are defined, the [SwServiceArg](#page-39-1)s in the role [return-](#page-34-1)

<span id="page-27-2"></span>**[constr\_4094] compatibility of [SwServiceArg](#page-39-1) in role [returnType](#page-34-1)** d[SwSer-](#page-39-1)

<span id="page-27-3"></span>**[constr\_4095] Compatibility of [SwServiceArg](#page-39-1) in role [argument](#page-34-2)** d[SwServiceArg](#page-39-1)

<span id="page-27-4"></span>**[constr\_4096] Matching [BswModuleEntry](#page-34-0)s should have compatible attributes** dMatching [BswModuleEntry](#page-34-0)s according to [\[TPS\\_BSWMDT\\_04130\]](#page-27-0) should be de-

28 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• both define the same number of compatible arguments in same order

[viceArg](#page-39-1) in role [returnType](#page-34-1) are compatible if they are identically typedc*()*

matching if one of the following applies:

c*[\(RS\\_BSWMD\\_00039,](#page-17-1) [RS\\_BSWMD\\_00041\)](#page-17-4)*

ible if the following condtions are fullfilled:

[Type](#page-34-1) shall be compatible

in role [returnType](#page-34-1) are compatible if:

• if both do have the same [shortName](#page-322-0)

fined with identical values of the attributes

• [callType](#page-34-3)

• [isReentrant](#page-34-5)

• [serviceId](#page-35-0)

• [isSynchronous](#page-34-6)

• [executionContext](#page-34-4)

• [swServiceImplPolicy](#page-35-1)

• they are identically typed

or

c*()*

and

c*()*

• The identical [BswModuleEntry](#page-34-0) is referenced

• both or neither of them define a [returnType](#page-34-1)

• the 2 [BswModuleEntry](#page-34-0).[shortName](#page-322-0)s are identical.

<span id="page-28-1"></span>**[TPS\_BSWMDT\_04004] [BswModuleDescription](#page-28-3).[providedModeGroup](#page-30-0)** dWith the optional attribute [providedModeGroup](#page-30-0) a BSW module can provide a set of modes (mode group) in order to control other BSW modules which in turn have to declare a corresponding [requiredModeGroup](#page-31-0).c*[\(RS\\_BSWMD\\_00054,](#page-17-5) [RS\\_BSWMD\\_00056\)](#page-18-2)*

<span id="page-28-2"></span>**[TPS\_BSWMDT\_04005] [BswModuleDescription](#page-28-3).[releasedTrigger](#page-30-1)** dWith the optional attribute [releasedTrigger](#page-30-1) a BSW module can declare a trigger which it releases. A trigger is used to raise events in other BSW modules which in turn have to

<span id="page-28-0"></span>**[TPS\_BSWMDT\_04006] [BswModuleDescription](#page-28-3).[internalBehavior](#page-29-3)** dBy the aggregation of class [BswInternalBehavior](#page-67-0) in [BswModuleDescription](#page-28-3) it is possible to add scheduling aspects to the description.c*[\(RS\\_BSWMD\\_00030,](#page-16-10) [RS\\_-](#page-17-6)*

The declaration of function calls, dependencies, triggers and modes make up the interface of a module or cluster to be used for communication among modules on the same

For communication between partition and/or core boundaries, additional declarations

*Note* Root element for the description of a single BSW module or BSW cluster. In case it describes a BSW module, the short name of this element equals the name of the BSW module.

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-322-1)*

<span id="page-28-4"></span>[BswModuleDependency](#page-49-0) \* aggr Describes the dependency to another BSW module.

**Tags:**

**Tags:**

5

29 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Documentation.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=20

xml.sequenceOffset=6

0..1 aggr This adds a documentation to the BSW module.

atp.Splitkey=bswModuleDependency.shortName, bsw ModuleDependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=bswModuleDocumentation, bswModule

declare a corresponding [requiredTrigger](#page-31-1).c*[\(RS\\_BSWMD\\_00057\)](#page-18-3)*

memory and processor core. The details are described in chapter [5.](#page-32-0)

<span id="page-28-3"></span>**Tags:**atp.recommendedPackage=BswModuleDescriptions

• [bswEntryKind](#page-34-7)

*[BSWMD\\_00046\)](#page-17-6)*

bswModule Dependency

bswModule Documentation

are required, see chapter [5.6](#page-54-0)

*Class* **BswModuleDescription**

For [BswInternalBehavior](#page-67-0) see chapter [6.](#page-64-0)

*Aggregated by* [ARPackage](#page-295-2)[.element,](#page-296-1) *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> <span id="page-28-5"></span>[SwComponent](#page-330-0) [Documentation](#page-330-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

c*()*

Replacement of outgoingCallback / requiredEntry.

atp.Splitkey=expectedEntry.bswModuleEntry, expected

called by other modules. This includes "main" functions, interrupt routines, and callbacks. Replacement of

atp.Splitkey=implementedEntry.bswModuleEntry, implementedEntry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

ModuleDescription can be distributed over several physical files. Therefore the aggregation is <<atp

AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally chosen.

which can be called from another partition or core.This entry is declared locally to this context and will be connected to the requiredClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=providedClientServerEntry.shortName, providedClientServerEntry.variationPoint.shortLabel

order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData of another or the same module via the configuration of the BSW Scheduler.

atp.Splitkey=providedData.shortName, provided

atp.Splitkey=internalBehavior.shortName

\* aggr Specifies that this module provides a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=55

xml.sequenceOffset=45

**Stereotypes:** atpSplitable; atpVariation

Entry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

providedEntry / expectedCallback. **Stereotypes:** atpSplitable; atpVariation

4

**Tags:**

[BswModuleEntry](#page-34-0) \* ref Specifies an entry provided by this module which can be

**Tags:**

Splitable>>.

Scheduler.

**Tags:**

**Tags:**

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=65

**Tags:**xml.sequenceOffset=5

<span id="page-29-3"></span>internalBehavior [BswInternalBehavior](#page-67-0) \* aggr The various BswInternalBehaviors associated with a Bsw

<span id="page-29-0"></span>moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by the

<span id="page-29-5"></span>providedData [VariableDataPrototype](#page-109-0) \* aggr Specifies a data prototype provided by this module in

5

30 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-29-2"></span>expectedEntry [BswModuleEntry](#page-34-0) \* ref Indicates an entry which is required by this module.

*Class* **BswModuleDescription**

<span id="page-29-1"></span>implemented Entry

providedClient ServerEntry

[BswModuleClientServer](#page-55-2)

<span id="page-29-4"></span>[Entry](#page-55-2)

module or cluster. It can be connected to the required ModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via ports by an associated ServiceSwComponentType, EcuAbstraction SwComponentType or ComplexDeviceDriverSw

atp.Splitkey=providedModeGroup.shortName, provided

connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated ServiceSwComponentType, Ecu AbstractionSwComponentType or ComplexDeviceDriver

\* aggr A set of modes which is owned and provided by this

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module requires a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=60

atp.Splitkey=requiredData.shortName, required

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=35

xml.sequenceOffset=50

atp.Splitkey=releasedTrigger.shortName, released

which can be implemented on another partition or core.This entry is declared locally to this context and will be connected to the providedClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=requiredClientServerEntry.shortName, requiredClientServerEntry.variationPoint.shortLabel

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

ComponentType.

xml.sequenceOffset=25

SwComponentType.

**Tags:**

**Tags:**

Scheduler.

**Tags:**

**Tags:**

<span id="page-30-3"></span>requiredData [VariableDataPrototype](#page-109-0) \* aggr Specifies a data prototype required by this module in oder

5

31 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

4

<span id="page-30-1"></span>releasedTrigger [Trigger](#page-47-2) \* aggr A Trigger released by this module or cluster. It can be

*Class* **BswModuleDescription**

[Prototype](#page-44-0)

[ModeDeclarationGroup](#page-44-0)

[BswModuleClientServer](#page-55-2)

<span id="page-30-2"></span>[Entry](#page-55-2)

<span id="page-30-0"></span>providedMode Group

requiredClient ServerEntry

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

atp.Splitkey=requiredModeGroup.shortName, required

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

\* aggr Specifies that this module or cluster depends on a certain

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=40

atp.Splitkey=requiredTrigger.shortName, required

xml.sequenceOffset=30

BswScheduler.

BswScheduler.

**Tags:**

**Tags:**

4

<span id="page-31-1"></span>requiredTrigger [Trigger](#page-47-2) \* aggr Specifies that this module or cluster reacts upon an

**Table 4.1: BswModuleDescription**

32 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **BswModuleDescription**

[Prototype](#page-44-0)

[ModeDeclarationGroup](#page-44-0)

<span id="page-31-0"></span>requiredMode Group

This chapter describes the meta-model elements which are used to define the interface level of a BSW module: The description of [implementedEntry](#page-29-1)-s, [expectedEn](#page-29-2)[try](#page-29-2)-s, declaration of mode groups, declaration of triggers, dependencies from other

<span id="page-32-2"></span>**[TPS\_BSWMDT\_04007] [BswModuleEntry](#page-34-0)** dThe meta-class [BswModuleEntry](#page-34-0) is used to model the signature of a C-function callc*[\(RS\\_BSWMD\\_00011,](#page-16-11) [RS\\_BSWMD\\_-](#page-17-7)*

33 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

modules and the interfaces for inter-partition communication.

*[00038,](#page-17-7) [RS\\_BSWMD\\_00041,](#page-17-4) [RS\\_BSWMD\\_00042\)](#page-17-8)*, see figure [5.1.](#page-33-1)

<span id="page-32-0"></span>**5 BSW Interface**

<span id="page-32-1"></span>**5.1 BSW Module Entry**

+ direction:

+argument 0..\* {ordered}

+returnType 0..1

[0..1]

«atpVariation» SwDataDefProps + additionalNativeTypeQualifier: NativeDeclarationString

+ swCalibrationAccess: SwCalibrationAccessEnum [0..1] + swImplPolicy: SwImplPolicyEnum [0..1] + swIntendedResolution: Numerical [0..1] + swInterpolationMethod: Identifier [0..1] + swIsVirtual: Boolean [0..1] «atpVariation»

«atpVariation,atpSplitable»

+ displayFormat: DisplayFormatString [0..1] + displayPresentation: DisplayPresentationEnum [0..1]

+ swValueBlockSize: Numerical [0..1] + swValueBlockSizeMult: Numerical [0..\*] {ordered}

> +subElement 0..\* {ordered}

+swDataDefProps 0..1

[0..1]

«atpSplitable»

«atpVariation,atpSplitable»

0..1

«enumeration» SwServiceImplPolicyEnum

+functionPointerSignature

 standard inline macro inlineConditional

0..1

«atpSplitable» +swDataDefProps

+swPointerTargetProps

AbstractImplementationDataTypeElement

**Figure 5.1: Details of meta-class BswModuleEntry**

The attributes of meta-class [BswModuleEntry](#page-34-0) are shown in the following table. The attribute [serviceId](#page-35-0) is used to identify the C-function and thus is an important infor-

<span id="page-33-2"></span>**[constr\_4013] BSW service identifier** dFor Standardized Interfaces, this identifier is defined in the AUTOSAR Software Specification (SWS) of the module. In case the C-function prototype represented by the entry is not standardized, it still can be used

<span id="page-33-0"></span>**[TPS\_BSWMDT\_04156] Usage of [functionPrototypeEmitter](#page-34-8)** dIf attribute [functionPrototypeEmitter](#page-34-8) is set to "RTE" the RTE shall generate the function prototypes in the Module Interlink Header File. If the attribute is set to any other

34 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ImplementationDataTypeElement

+ arrayImplPolicy: ArrayImplPolicyEnum [0..1] + arraySizeHandling: ArraySizeHandlingEnum [0..1] + arraySizeSemantics: ArraySizeSemanticsEnum [0..1]

optionally, but its value shall differ from the standardized ones.c*()*

+ isOptional: Boolean [0..1] «atpVariation»

<span id="page-33-1"></span>+ arraySize: PositiveInteger [0..1]

+ stepSize: Float [0..1] + swAlignment: AlignmentType [0..1]

ARElement AtpBlueprint AtpBlueprintable

BswModuleEntry

+ swServiceImplPolicy: SwServiceImplPolicyEnum [0..1]

«enumeration» BswCallType regular callback interrupt scheduled callout

+ bswEntryKind: BswEntryKindEnum [0..1] + callType: BswCallType [0..1]

> AtpBlueprint AtpBlueprintable BaseType

ImplementationDataType + dynamicArraySizeProfile: String [0..1] + isStructWithOptionalElement: Boolean [0..1] + typeEmitter: NameToken [0..1]

«atpVariation,atpSplitable»

mation for an AUTOSAR conformance test.

0..\* {ordered}

+subElement

A

0..1

+baseType 0..1

AbstractImplementationDataType

SwPointerTargetProps + targetCategory: Identifier [0..1]

SwBaseType

+ isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1] + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

«enumeration» BswExecutionContext

 task interruptCat1 interruptCat2 hook unspecified

+ executionContext: BswExecutionContext [0..1] + functionPrototypeEmitter: NameToken [0..1]

AUTOSAR CP R22-11

Identifiable

«atpSplitable»

+swDataDefProps 0..1

SwServiceArg

ArgumentDirectionEnum

value or does not exist, the BSW module shall generate and provide the prototype in its header file(s).c*[\(RS\\_BSWMD\\_00011,](#page-16-11) [RS\\_BSWMD\\_00038,](#page-17-7) [RS\\_BSWMD\\_00041,](#page-17-4)*

> <span id="page-34-0"></span>The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules for "infixes" apply, see description of class

[SwServiceArg](#page-39-1) \* aggr An argument belonging to this BswModuleEntry.

**Tags:**

concrete.

[BswExecutionContext](#page-36-0) 0..1 attr Specifies the execution context which is required (in case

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

• true: Enables the service to be invoked again,

• false: It is prohibited to invoke the service again

• true: This calls a synchronous service, i.e. the service is completed when the call returns. • false: The service (on semantical level) may not

be complete when the call returns.

*Note* This class represents a single API entry (C-function prototype) into the BSW module or cluster.

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-312-0)*, *Multilanguage*

<span id="page-34-7"></span>bswEntryKind [BswEntryKindEnum](#page-35-2) 0..1 attr This describes whether the entry is concrete or abstract.

<span id="page-34-3"></span>callType [BswCallType](#page-37-0) 0..1 attr The type of call associated with this service.

<span id="page-34-5"></span>isReentrant Boolean 0..1 attr Reentrancy from the viewpoint of function callers:

<span id="page-34-6"></span>isSynchronous Boolean 0..1 attr Synchronicity from the viewpoint of function callers:

<span id="page-34-1"></span>returnType [SwServiceArg](#page-39-1) 0..1 aggr The return type belonging to this bswModuleEntry.

5

35 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*[RS\\_BSWMD\\_00042\)](#page-17-8)*

*Class* **BswModuleEntry**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

<span id="page-34-2"></span>argument (ordered)

<span id="page-34-4"></span>execution Context

<span id="page-34-8"></span>function Prototype Emitter

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:**atp.recommendedPackage=BswModuleEntrys

*Referrable*, *PackageableElement*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

BswImplementation.

be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one instance).

non-standardized interfaces, it can optionally be used for

call, inline function or macro. This has to be specified on interface level because it determines the signature of the

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=35

proprietary identification. **Tags:**xml.sequenceOffset=5

call.

**Table 5.1: BswModuleEntry**

<span id="page-35-3"></span>**[constr\_10260] Existence of attribute [BswModuleEntry](#page-34-0).[callType](#page-34-3)** dFor each [BswModuleEntry](#page-34-0), the attribute [callType](#page-34-3) shall exist **[at the time when the](#page-13-3)**

<span id="page-35-4"></span>**[constr\_10261] Existence of attribute [BswModuleEntry](#page-34-0).[executionContext](#page-34-4)** dFor each [BswModuleEntry](#page-34-0), the attribute [executionContext](#page-34-4) shall exist **[at the time](#page-13-3)**

<span id="page-35-5"></span>**[constr\_10262] Existence of attribute [BswModuleEntry](#page-34-0).[isReentrant](#page-34-5)** dFor each [BswModuleEntry](#page-34-0), the attribute [isReentrant](#page-34-5) shall exist **[at the time when the](#page-13-3)**

<span id="page-35-6"></span>**[constr\_10263] Existence of attribute [BswModuleEntry](#page-34-0).[isSynchronous](#page-34-6)** dFor each [BswModuleEntry](#page-34-0), the attribute [isSynchronous](#page-34-6) shall exist **[at the time](#page-13-3)**

<span id="page-35-7"></span>**[constr\_10264] Existence of attribute [BswModuleEntry](#page-34-0).[swServiceImplPol](#page-35-1)[icy](#page-35-1)** dFor each [BswModuleEntry](#page-34-0), the attribute [swServiceImplPolicy](#page-35-1) shall exist **[at the time when the configuration of the BSW module is fin-](#page-13-3)**

<span id="page-35-2"></span>5

36 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[when the configuration of the BSW module is finished](#page-13-3)**.c*()*

**[when the configuration of the BSW module is finished](#page-13-3)**.c*()*

*Note* Denotes the mechanism by which the entry into the Bsw module shall be called.

**[configuration of the BSW module is finished](#page-13-3)**.c*()*

**[configuration of the BSW module is finished](#page-13-3)**.c*()*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

Interfaces of AUTOSAR basic software. For

0..1 attr Denotes the implementation policy as a standard function

4

role Identifier 0..1 attr Specifies the role of the entry in the given context. It shall

<span id="page-35-0"></span>serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

*Class* **BswModuleEntry**

[SwServiceImplPolicy](#page-37-1)

[Enum](#page-37-1)

<span id="page-35-1"></span>swServiceImpl Policy

**[ished](#page-13-3)**.c*()*

*Enumeration* **BswEntryKindEnum**

*Literal Description*

*Aggregated by* [BswModuleEntry](#page-34-0)[.bswEntryKind](#page-34-7)

4

<span id="page-36-0"></span>**Table 5.2: BswEntryKindEnum**

*Note* Specifies the execution context required or guaranteed for the call associated with this service.

**Table 5.3: BswExecutionContext**

The RTE and *Basic Software Scheduler* do support the invocation of triggered ExecutableEntity via direct function call in some special cases. Nevertheless it shall be prevented that an [ExecutableEntity](#page-72-0) from a particular execution context calls a triggered ExecutableEntity which requires an execution context with more

**task** Supported Supported Supported Supported **interruptCat2** Supported Supported Supported **interruptCat1** Supported Supported

**unspecified** Supported Supported

**Table 5.4: Possible invocation of [ExecutableEntity](#page-72-0)s by direct function call dependent**

37 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

callee's [BswExecutionContext](#page-36-0)[2](#page-36-3)

**task interruptCat2 interruptCat1 hook unspecified**

abstract This BswModuleEntry specifies an abstract signature of C-functions. The signature needs to be

implemented by concrete BswModuleEntrys **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

<span id="page-36-5"></span>**Tags:**atp.EnumerationLiteralIndex=0

<span id="page-36-6"></span>**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=3

**Tags:**atp.EnumerationLiteralIndex=4

permissions. The table [5.4](#page-36-1) lists the supported combinations.

<span id="page-36-3"></span><span id="page-36-2"></span><sup>1</sup>The execution context of a [RunnableEntity](#page-325-0) is considered as [task](#page-36-4) <sup>2</sup>The execution context of a [RunnableEntity](#page-325-0) is considered as [task](#page-36-4)

unspecified The execution context is not specified by the API

concrete This BswModuleEntry specifies a concrete C-function with its signature.

*Enumeration* **BswEntryKindEnum**

*Enumeration* **BswExecutionContext**

*Literal Description*

*Aggregated by* [BswModuleEntry](#page-34-0)[.executionContext](#page-34-4)

interruptCat1 CAT1 interrupt context always

interruptCat2 CAT2 interrupt context always

<span id="page-36-4"></span>task Task context always

caller's [BswExecution-](#page-36-0)

**from [BswExecutionContext](#page-36-0)**

<span id="page-36-1"></span>[Context](#page-36-0)[1](#page-36-2)

**hook**

<span id="page-36-7"></span>hook Context of an OS "hook" routine always

<span id="page-37-6"></span>**[constr\_4086] invocation of [ExecutableEntity](#page-72-0)s by direct function call depen-**

The invocation of an [ExecutableEntity](#page-72-0) with an [interruptCat1](#page-36-5) can be implemented with a direct function call if the [BswExecutionContext](#page-36-0) of the caller [BswMod-](#page-34-0)

This applies to the invocation of a triggered ExecutableEntity by the SchM\_Trigger, SchM\_ActMain or Rte\_Trigger APIs, or to the invocation of an OnEntry ExecutableEntity, OnTransition ExecutableEntity, OnExit ExecutableEntity or mode switch acknowledge ExecutableEntity by the SchM\_Switch or Rte\_Switch APIs. For more information about the technical terms

[uleEntry](#page-34-0) is set to [task](#page-36-4), [interruptCat2](#page-36-6) or [interruptCat1](#page-36-5).

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

<span id="page-37-0"></span>**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=4

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=3

**Tags:**atp.EnumerationLiteralIndex=0

<span id="page-37-5"></span>callback Callback (i.e. the caller specifies the signature)

specifies the signature.

*Package* M2::MSR::DataDictionary::ServiceProcessTask

*Note* Denotes the mechanism by which the entry into the Bsw module shall be called.

callout Callout - provide defined means to extend the functionality of an existing module. In this case caller

<span id="page-37-1"></span>**Table 5.5: BswCallType**

*Note* This specifies the legal values for the implementation policies for services (in AUTOSAR: BswModule

5

38 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**dent from [BswExecutionContext](#page-36-0)** d

refer to [\[13\]](#page-10-12)

*Enumeration* **BswCallType**

*Literal Description*

<span id="page-37-2"></span>interrupt Interrupt routine

<span id="page-37-4"></span>regular Regular API call

*Literal Description*

inline inline service definition.

<span id="page-37-3"></span>scheduled Called by the scheduler

*Enumeration* **SwServiceImplPolicyEnum**

Entry-s). *Aggregated by* [BswModuleEntry](#page-34-0)[.swServiceImplPolicy](#page-35-1)

*Aggregated by* [BswModuleEntry](#page-34-0)[.callType](#page-34-3)

c*()*

4

• INLINE - The code section is declared with the keyword "inline".

**Table 5.6: SwServiceImplPolicyEnum**

<span id="page-38-1"></span>**[constr\_4014] Call type and execution context** dWithin a given [BswModuleEntry](#page-34-0),

[executionContext](#page-34-4)=='[interruptCat1](#page-36-5)' or =='[interruptCat2](#page-36-6)'

<span id="page-38-0"></span>**[TPS\_BSWMDT\_04008] C-symbol of [BswModuleEntry](#page-34-0)** dThe [shortName](#page-322-0) of a [BswModuleEntry](#page-34-0) shall be equal to the name of the C-function implementing it, with one exception: In case of several instances of the same module (e.g. several CAN drivers) on a single CPU, the C-function names shall be made unique by inserting additional characters called "infixes". Since each BSW module instance is implemented by a separate piece of code, the infixes are defined as part of each single BswImplementation of the providing module.c*[\(RS\\_BSWMD\\_00039,](#page-17-1) [RS\\_BSWMD\\_00040\)](#page-17-9)* For

As a result, also the code of a module requiring a [BswModuleEntry](#page-34-0) with infixes needs some adjustment, but this adjustment can be made only at integration time. Currently there is no standardized mechanisms for this task in AUTOSAR, but it can be solved with vendor specific configuration parameters (of the requiring modules) whose values are set at integration time according to the infixes of the actually providing modules.

39 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

inline function or to a standard function depending on conditions set at a later point in time.

• LOCAL\_INLINE - The code section is declared with the keyword "static inline". In both cases (INLINE and LOCAL\_INLINE) the inline expansion depends on the compiler. Depending on this, the code section either corresponds to an actual section in memory or is put into

The following two values are standardized (to be used for code sections only and exclusively to each

inlineConditional The service (in AUTOSAR: BswModuleEntry) is implemented in a way that it either resolves to an

*Enumeration* **SwServiceImplPolicyEnum**

other):

macro macro service definition.

c*()*

details see [7.](#page-121-0)

the section of the caller.

the following constraint holds for its attributes:

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2 standard Standard service and default value, if nothing is defined. **Tags:**atp.EnumerationLiteralIndex=3

• [callType](#page-34-3)=='[interrupt](#page-37-2)' is not allowed together with

• [callType](#page-34-3)=='[scheduled](#page-37-3)' is not allowed together with

• other combinations of these two enums are allowed

[executionContext](#page-34-4)=='[task](#page-36-4)' or =='[hook](#page-36-7)'

<span id="page-39-0"></span>**[TPS\_BSWMDT\_04009] Usage of [SwServiceArg](#page-39-1)** dClass [SwServiceArg](#page-39-1) [3](#page-39-2)

• [SwImplPolicyEnum](#page-335-0).[const](#page-335-1)

**[ule is finished](#page-13-3)**.c*()*

• DATA\_REFERENCE

• TYPE\_REFERENCE

*Class* **SwServiceArg**

for more explanation.

• FUNCTION\_REFERENCE

of the TPS Software Component Template [\[6\]](#page-10-5).

*Package* M2::MSR::DataDictionary::ServiceProcessTask

argument has an implementationDataType. *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1) Aggregated by* [BswModuleEntry](#page-34-0)[.argument,](#page-34-2) [BswModuleEntry.](#page-34-0)[returnType](#page-34-1) *Attribute Type Mult. Kind Note*

example: int (\*SwCluC\_BManif\_VoidFncPtrType)(void);

<span id="page-39-1"></span>a return value.

• VALUE[4](#page-39-3)

• MACRO

c*()*

c*()*

• [SwImplPolicyEnum](#page-335-0).[standard](#page-335-2)

to declare the properties of the function arguments as well as of the return type.c*[\(RS\\_-](#page-17-1) [BSWMD\\_00039,](#page-17-1) [RS\\_BSWMD\\_00040,](#page-17-9) [RS\\_BSWMD\\_00041,](#page-17-4) [RS\\_BSWMD\\_00042\)](#page-17-8)*

<span id="page-39-4"></span>**[constr\_4106] Restriction for the value of [SwServiceArg](#page-39-1).[swImplPolicy](#page-333-0)** dThe attribute [SwServiceArg](#page-39-1).[swImplPolicy](#page-333-0) shall only have one of the following values:

<span id="page-39-5"></span>**[constr\_4107] [swImplPolicy](#page-333-0) for [SwServiceArg](#page-39-1)** dThe overriding value of attribute [swImplPolicy](#page-333-0) of a [SwServiceArg](#page-39-1) shall be [standard](#page-335-2) or [const](#page-335-1). This rule shall be imposed **[at the time when the configuration of the BSW mod-](#page-13-3)**

<span id="page-39-6"></span>**[constr\_4108] Restriction regarding the value of [SwServiceArg](#page-39-1).[category](#page-313-0)** dThe

Please note that some regulation for the usage of [SwServiceArg](#page-39-1) exist in the context

*Note* Specifies the properties of a data object exchanged during the call of an SwService, e.g. an argument or

5

<span id="page-39-2"></span><sup>3</sup>[SwServiceArg](#page-39-1) and its attributes belong to the meta-model part re-engineered from MSR-SW. This subset of MSR-SW is defined by the AUTOSAR meta-model and the XML schema published as part of an AUTOSAR release. The relevant classes are shown as green in the class diagrams. See [\[6\]](#page-10-5) and [\[15\]](#page-10-14)

<span id="page-39-3"></span><sup>4</sup>This option has **very few** valid use cases, e.g. for defining a function pointer in native C notation, for

40 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The SwServiceArg can also be used in the argument list of a C-macro. For this purpose the category shall be set to "MACRO". A reference to implementationDataType can optional be added if the actual

attribute [SwServiceArg](#page-39-1).[category](#page-313-0) shall only have the following values:

AUTOSAR CP R22-11

is used

shall indicate the direction of the actual information that is being consumed by the caller and/or the callee, not the

The attribute is optional for backwards compatibility reasons. For example, if a pointer is used to pass a memory address for the expected result, the direction shall be "out". If a pointer is used to pass a memory address with content to be read by the callee, its direction

0..1 attr Specifies the direction of the data transfer. The direction

direction of formal arguments in C.

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=20

atp.Splitkey=swDataDefProps xml.sequenceOffset=30

**Stereotypes:** atpSplitable

shall be "in".

**Tags:**

4

<span id="page-40-5"></span>swArraysize [ValueList](#page-343-0) 0..1 aggr This turns the argument of the service to an array.

[SwDataDefProps](#page-331-0) 0..1 aggr Data properties of this SwServiceArg.

**Table 5.7: SwServiceArg**

<span id="page-40-0"></span>**[TPS\_BSWMDT\_04010] [SwServiceArg](#page-39-1).[swDataDefProps](#page-40-2).[implementation-](#page-332-0)[DataType](#page-332-0)** d shall be used to relate the data definition to a reusable type definition (corresponds to a C typedef). Because [ImplementationDataType](#page-314-0) is an [AREle](#page-295-1)[ment](#page-295-1) and itself contains [SwDataDefProps](#page-331-0), it is possible to declare the required data properties as part of an [ImplementationDataType](#page-314-0) and reuse it as a data type by

[ImplementationDataTypeElement](#page-315-0) within an [ImplementationDataType](#page-314-0) allows

<span id="page-40-1"></span>**[TPS\_BSWMDT\_04011] [SwServiceArg](#page-39-1).[swDataDefProps](#page-40-2).[swPointerTarget-](#page-334-0)[Props](#page-334-0)** d together with its category (see [\[6\]](#page-10-5)) is used to declare an argument or return type as a pointer to either another data object or to a function:c*[\(RS\\_BSWMD\\_00041,](#page-17-4)*

*Note* This element defines, that the data object (which is specified by the aggregating element) contains a

5

41 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-40-3"></span>reference to another data object or to a function in the CPU code. This corresponds to a pointer in the

The attributes of this element describe the category and the detailed properties of the target which is

referring to it.c*[\(RS\\_BSWMD\\_00041,](#page-17-4) [RS\\_BSWMD\\_00042\)](#page-17-8)*

either a data description or a function signature.

to declare composite types (corresponding to C-structs or -arrays).

<span id="page-40-4"></span>*Class* **SwServiceArg** direction [ArgumentDirection](#page-42-2) [Enum](#page-42-2)

<span id="page-40-2"></span>swDataDef Props

*[RS\\_BSWMD\\_00042\)](#page-17-8)*

*Base ARObject*

*Class* **SwPointerTargetProps**

C-language.

*Aggregated by* [SwDataDefProps.](#page-331-0)[swPointerTargetProps](#page-334-0)

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::DataDictionary::DataDefProperties

of a function pointer definition. Primary use case: function

• In case of a data pointer, it shall specify the category of the referenced data.

• In case of a function pointer, it could be used to denote the category of the referenced Bsw

pointer passed as argument to other function.

**Tags:**xml.sequenceOffset=40

atp.Splitkey=swDataDefProps xml.sequenceOffset=30

ModuleEntry. **Tags:**xml.sequenceOffset=5

**Stereotypes:** atpSplitable

4

[SwDataDefProps](#page-331-0) 0..1 aggr The properties of the target data type.

**Table 5.8: SwPointerTargetProps**

A [BswModuleEntry](#page-34-0) can only be used as target of a function pointer ([SwPoint](#page-40-3)[erTargetProps](#page-40-3).[functionPointerSignature](#page-41-0)), if its [swServiceImplPolicy](#page-35-1) is

For more information on [ImplementationDataType](#page-314-0), [SwBaseType](#page-329-1) and the usage of [SwServiceArg](#page-39-1).[category](#page-313-0) in relation to [SwDataDefProps](#page-331-0) see [\[6\]](#page-10-5). This includes the usage of category VALUE for [SwServiceArg](#page-39-1).[category](#page-313-0) which supports to model C-signatures using C-build in data types or function pointers to C-signatures using C-

Please note that for AUTOSAR Basic Software this is seen as an exceptional case

In case of an empty return type ("void" in C) the reference [BswModuleEntry](#page-34-0).[return-](#page-34-1)

In case of an empty argument list ("void" in C) no reference [BswModuleEntry](#page-34-0).[argu-](#page-34-2)

Note that nonetheless a [SwBaseType](#page-329-1) exists which represents the **void** type as a

It is only allowed to use the category "MACRO" for [SwServiceArg](#page-39-1) if the owning

42 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[BswModuleEntry](#page-34-0) has its [swServiceImplPolicy](#page-35-1) attribute set to macro.c*()*

build in data types. For instance: int (\*SwCluC\_BManif\_VoidFncPtrType)(void).

Function signatures containing the keyword **void** in C deserve special attention:

targetCategory Identifier 0..1 attr This specifies the category of the target:

<span id="page-41-2"></span>**[constr\_4021] Implementation policy of function pointer target** d

since regularly such types are abstracted via the Platform Types.

<span id="page-41-3"></span>**[constr\_4056] [BswModuleEntry](#page-34-0) with no [returnType](#page-34-1)** d

<span id="page-41-4"></span>**[constr\_4057] [BswModuleEntry](#page-34-0) with no argument** d

<span id="page-41-1"></span>**[constr\_4087] Usage of category "MACRO"** d

[BswModuleEntry](#page-34-0) 0..1 ref The referenced BswModuleEntry serves as the signature

**Tags:**

*Class* **SwPointerTargetProps**

<span id="page-41-0"></span>functionPointer Signature

<span id="page-41-5"></span>swDataDef Props

'standard'.c*()*

[Type](#page-34-1) shall not be set.c*()*

[ment](#page-34-2) shall be set.c*()*

pointer target.

Furthermore the usage of category "MACRO" defined in chapter "Data Categories" in [\[6\]](#page-10-5) is restricted to [SwServiceArg](#page-39-1) like defined in [\[constr\\_4087\]](#page-41-1). It is still supported that [BswModuleEntry](#page-34-0) being a macro describes its [SwServiceArg](#page-39-1) with other categories defined in table 5.7 in [\[6\]](#page-10-5) in order to express the assumed type of the return value and

<span id="page-42-0"></span>**[TPS\_BSWMDT\_04012] [SwServiceArg](#page-39-1).[direction](#page-40-4)** d allows to declare the direction of data flowc*[\(RS\\_BSWMD\\_00041,](#page-17-4) [RS\\_BSWMD\\_00042\)](#page-17-8)* (the attribute was introduced

used to specify the semantics, especially of pointer arguments.

<span id="page-42-4"></span>inout The argument value is passed to the callee but also passed back from the callee to the caller.

**Table 5.9: ArgumentDirectionEnum**

This value shall be chosen compatible to the role and the formal signature of the

[BswModuleEntry](#page-34-0).[returnType](#page-34-1).[direction](#page-40-4) shall not have the value **in** or **inout**.c*()*

If [BswModuleEntry](#page-34-0).[argument](#page-34-2).[direction](#page-40-4) has the value **out** or **inout**, the corresponding [BswModuleEntry](#page-34-0).[argument](#page-34-2).[swDataDefProps](#page-40-2) plus eventually referred [ImplementationDataType](#page-314-0) shall be such that they result in a pointer declaration.c*()*

It is also possible to specify function signatures containing the keyword **enum** in C[5](#page-42-3)

<span id="page-42-1"></span>**[TPS\_BSWMDT\_04091] Function signature containing the keyword enum in C** dThe respective [ImplementationDataType](#page-314-0) or [ImplementationDataTypeEle](#page-315-0)[ment](#page-315-0) has to include the string "enum" in the associated [SwDataDefProps](#page-331-0).[addi](#page-332-1)[tionalNativeTypeQualifier](#page-332-1) and use an associated [CompuMethod](#page-304-1) with category

Hints: This information can be used by a code generator to create the correct signature. In case this method is applied to generate C-style enums it should be avoided

<span id="page-42-3"></span><sup>5</sup>Note that the usage of C-enum types is not allowed for signatures created by the RTE generator.

43 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-42-2"></span>• Arguments in ClientServerOperation can have different directions that need to be formally indicated because they have an impact on how the function signature looks like eventually. • Arguments in BswModuleEntry already determine a function signature, but the direction is

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

in R4.0.3 and is optional for backwards compatibility reasons):

*Aggregated by* [ArgumentDataPrototype.](#page-297-0)[direction,](#page-297-1) [SwServiceArg.](#page-39-1)[direction](#page-40-4)

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1 out The argument value is passed from the callee to the caller. **Tags:**atp.EnumerationLiteralIndex=2

<span id="page-42-5"></span>**[constr\_4052] [BswModuleEntry](#page-34-0) returnType direction** d

<span id="page-42-6"></span>**[constr\_4053] [BswModuleEntry](#page-34-0) argument direction** d

in The argument value is passed to the callee.

macro argument.

*Enumeration* **ArgumentDirectionEnum**

*Note* Use cases:

*Literal Description*

[SwServiceArg](#page-39-1) instance:

TEXTTABLE.

AUTOSAR CP R22-11

:

to use the same [CompuMethod](#page-304-1) as input to a generator (for example the RTE generator) that produces preprocessor literals instead. Otherwise, the enum-literals and the preprocessor-literals might get in conflict.c*[\(RS\\_BSWMD\\_00041,](#page-17-4) [RS\\_BSWMD\\_00042\)](#page-17-8)*

<span id="page-43-1"></span>**[TPS\_BSWMDT\_04013] Usage of [BswModuleDescription](#page-28-3).[providedMode-](#page-30-0)[Group](#page-30-0)** dWith the optional attribute [providedModeGroup](#page-30-0) a BSW module can declare one or more [ModeDeclarationGroupPrototype](#page-44-0)s, each defining a set of modes (mode group) which is used to control the activity of other BSW modules. Those other modules which require to be controlled by the mode group, shall declare a compatible [ModeDeclarationGroupPrototype](#page-44-0) as attribute [requiredModeGroup](#page-31-0).c*[\(RS\\_-](#page-17-5)*

*[BSWMD\\_00054,](#page-17-5) [RS\\_BSWMD\\_00056\)](#page-18-2)* For more information see figure [5.2.](#page-43-2)

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+providedModeGroup

+requiredModeGroup

0..\*

0..\*

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

> «enumeration» ModeErrorReactionPolicyEnum

<span id="page-43-2"></span> lastMode defaultMode

setup.

semantics of modes see [\[6\]](#page-10-5).

<span id="page-43-0"></span>**5.2 BSW Mode Declaration**

BswModuleDescription + moduleId: PositiveInteger [0..1] AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable AtpType

AtpPrototype

ModeDeclarationGroup

+modeManagerErrorBehavior 0..1

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1]

«isOfType»

0..1 {redefines atpType}

+ onTransitionValue: PositiveInteger [0..1]

+type

ModeErrorBehavior + errorReactionPolicy: ModeErrorReactionPolicyEnum [0..1]

+modeUserErrorBehavior 0..1

**Figure 5.2: Details of BSW Interfaces for modes**

For the compatibility of [ModeDeclarationGroupPrototype](#page-44-0)s see [\[6\]](#page-10-5) [constr\_1074]. These declarations allow for the appropriate API generation and coordination of mode switches by the BSW Scheduler. Note that the configuration of the BSW Scheduler actually determines which provided mode group is connected to which required one. This makes the specification of the individual module independent of the overall BSW

A [ModeDeclarationGroupPrototype](#page-44-0) is based on a type definition by meta-class [ModeDeclarationGroup](#page-44-1). It is possible to use the same [ModeDeclarationGroup](#page-44-1) within the basic software and for software components above the RTE as well, therefore [ModeDeclarationGroupPrototype](#page-44-0) and [ModeDeclarationGroup](#page-44-1) are part of the CommonStructure package of the meta-model. For more information on the

44 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

By aggregation of [ModeErrorBehavior](#page-45-0) a [ModeDeclarationGroup](#page-44-1) can define the behavior of mode managers and/or mode users in case of errors. This is further ex-

*Note* The ModeDeclarationGroupPrototype specifies a set of Modes (ModeDeclarationGroup) which is

*Aggregated by AtpClassifier*.atpFeature, [BswModuleDescription](#page-28-3)[.providedModeGroup,](#page-30-0) [BswModuleDescription](#page-28-3)[.required](#page-31-0)

type [ModeDeclarationGroup](#page-44-1) 0..1 tref The "collection of ModeDeclarations" ( = ModeDeclaration

<span id="page-44-1"></span>**Table 5.10: ModeDeclarationGroupPrototype**

Note that by aggregating [SwCalibrationAccessEnum](#page-330-1) in the role [swCalibra](#page-44-2)[tionAccess](#page-44-2) [ModeDeclarationGroupPrototype](#page-44-0) gains the ability to become measurable. For the constraint on the possible values of [swCalibrationAccess](#page-44-2) please

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-322-1)*

initialMode [ModeDeclaration](#page-45-1) 0..1 ref The initial mode of the ModeDeclarationGroup. This

modeTransition [ModeTransition](#page-45-2) \* aggr This represents the avaliable ModeTransitions of the

5

45 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-44-3"></span>[ModeDeclaration](#page-45-1) \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

**Tags:**

<span id="page-44-5"></span><span id="page-44-4"></span>[ModeErrorBehavior](#page-45-0) 0..1 aggr This represents the ability to define the error behavior

[ModeGroup,](#page-31-0) FirewallStateSwitchInterface.firewallStateMachine, FunctionGroupSet.functionGroup, Mode SwitchInterface.modeGroup, Process.processStateMachine, StateManagementStateNotification.state

run-time.

<span id="page-44-0"></span>0..1 attr This allows for specifying whether or not the enclosing

Group) supported by a component

**Stereotypes:** isOfType

ModeDeclarationGroupPrototype can be measured at

mode is active before any mode switches occurred.

atp.Splitkey=modeDeclaration.shortName, mode

mode user side (e.g. terminated mode user).

expected by the mode manager in case of errors on the

**Stereotypes:** atpSplitable; atpVariation

Declaration.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

ModeDeclarationGroup

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

plained in [\[6\]](#page-10-5), chapter "Mode Error Behavior".

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

provided or required in the given context.

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Attribute Type Mult. Kind Note*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:**atp.recommendedPackage=ModeDeclarationGroups

*Attribute Type Mult. Kind Note*

[SwCalibrationAccess](#page-330-1)

*Class* **ModeDeclarationGroupPrototype**

Machine

[Enum](#page-330-1)

*Class* **ModeDeclarationGroup**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

<span id="page-44-2"></span>swCalibration Access

refer to [\[6\]](#page-10-5).

mode Declaration

modeManager ErrorBehavior

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode manager).

the RTE generator for programmatically representing a value used for the transition between two statuses.

generating the source code representation of this Mode

the error mode in the context of the enclosing Mode

which default model shall apply in case an error occurs.

<span id="page-45-0"></span>0..1 attr This represents the ability to define the policy in terms of

4

<span id="page-45-1"></span>**Table 5.11: ModeDeclarationGroup**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

<span id="page-45-2"></span>**Table 5.12: ModeDeclaration**

*Note* This meta-class represents the ability to describe possible ModeTransitions in the context of a Mode

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

<span id="page-45-7"></span>enteredMode [ModeDeclaration](#page-45-1) 0..1 ref This represents the entered model of the ModeTransition. exitedMode [ModeDeclaration](#page-45-1) 0..1 ref This represents the exited mode of the ModeTransition **Table 5.13: ModeTransition**

*Aggregated by* [ModeDeclarationGroup](#page-44-1)[.modeManagerErrorBehavior,](#page-44-5) [ModeDeclarationGroup.](#page-44-1)[modeUserErrorBehavior](#page-45-3)

defaultMode [ModeDeclaration](#page-45-1) 0..1 ref This represents the ModeDeclaration that is considered

**Table 5.14: ModeErrorBehavior**

46 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

DeclarationGroup.

<span id="page-45-5"></span>value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

[ModeErrorBehavior](#page-45-0) 0..1 aggr This represents the definition of the error behavior

PositiveInteger 0..1 attr The value of this attribute shall be taken into account by

Declaration.

*Class* **ModeDeclarationGroup**

*Class* **ModeDeclaration**

*Class* **ModeTransition**

*[Referrable](#page-322-1)*

DeclarationGroup.

<span id="page-45-8"></span>*[Referrable](#page-322-1)*

*Class* **ModeErrorBehavior**

*Base ARObject*

<span id="page-45-4"></span>errorReaction Policy

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by AtpClassifier*.atpFeature, [ModeDeclarationGroup.](#page-44-1)[modeDeclaration](#page-44-3)

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by AtpClassifier*.atpFeature, [ModeDeclarationGroup.](#page-44-1)[modeTransition](#page-44-4)

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Note* This represents the ability to define the error behavior in the context of mode handling.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

[ModeErrorReaction](#page-46-1) [PolicyEnum](#page-46-1)

*Attribute Type Mult. Kind Note*

<span id="page-45-3"></span>modeUserError Behavior

<span id="page-45-6"></span>onTransition Value

*Enumeration* **ModeErrorReactionPolicyEnum**

C-file, the following constraint holds:

attributes refer to [\[6\]](#page-10-5).

*Base ARObject*

implementation DataType

*Class* **ModeRequestTypeMap**

same [shortName](#page-322-0) but different elements.c*()*

*Literal Description*

*Aggregated by* [ModeErrorBehavior](#page-45-0)[.errorReactionPolicy](#page-45-4)

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration *Note* This represents the ability to specify the reaction on a mode error.

<span id="page-46-1"></span>**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

defaultMode This represents the ability to switch to the defaultMode in case of a mode error.

**Table 5.15: ModeErrorReactionPolicyEnum**

In order to avoid conflicts in generated header files which might be included in the same

<span id="page-46-3"></span>**[constr\_4059] Different mode groups referred by a BSWM shall have different names** dA [BswModuleDescription](#page-28-3) may not refer to different [ModeDeclara](#page-44-1)[tionGroup](#page-44-1)s (via [requiredModeGroup](#page-31-0) and/or [providedModeGroup](#page-30-0)) having the

The attributes [ModeDeclaration](#page-45-1).[value](#page-45-5) and [ModeDeclarationGroup](#page-44-1).[onTran](#page-45-6)[sitionValue](#page-45-6) and the [category](#page-313-0) of [ModeDeclarationGroup](#page-44-1) allow to determine the generation of source code from the formal definition. For constraints on these

<span id="page-46-0"></span>**[TPS\_BSWMDT\_04014] [ModeRequestTypeMap](#page-46-2) in BSW** dFurthermore, it is required to define a [ModeRequestTypeMap](#page-46-2) in order to explicitly specify by which data type a

<span id="page-46-2"></span>0..1 ref This is the corresponding AbstractImplementationData

integer-like" data type.

Type. It shall be modeled along the idea of an "unsigned

*Note* Specifies a mapping between a ModeDeclarationGroup and an ImplementationDataType. This ImplementationDataType shall be used to implement the ModeDeclarationGroup.

modeGroup [ModeDeclarationGroup](#page-44-1) 0..1 ref This is the corresponding ModeDeclarationGroup.

**Table 5.16: ModeRequestTypeMap**

<span id="page-46-4"></span>**[constr\_4063] Restrictions of [ModeRequestTypeMap](#page-46-2) in BSW** dFor every [Mod](#page-44-1)[eDeclarationGroup](#page-44-1) referenced by a [ModeDeclarationGroupPrototype](#page-44-0) used in a [BswModuleDescription](#page-28-3) a [ModeRequestTypeMap](#page-46-2) shall exist that points to the [ModeDeclarationGroup](#page-44-1) and also to an eligible [ImplementationDataType](#page-314-0).

47 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

lastMode This represents the ability to keep the last mode in case of a mode error.

[ModeDeclarationGroup](#page-44-1) is implemented:c*[\(RS\\_BSWMD\\_00056\)](#page-18-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by* [DataTypeMappingSet.](#page-305-0)[modeRequestTypeMap](#page-305-1) *Attribute Type Mult. Kind Note*

AbstractImplementation

DataType

The [ModeRequestTypeMap](#page-46-2) shall be aggregated by a [DataTypeMappingSet](#page-305-0) which is referenced from the [BswInternalBehavior](#page-67-0) that is aggregated by the [BswMod-](#page-28-3)

Refer to [\[6\]](#page-10-5) for restrictions on the [ImplementationDataType](#page-314-0) that can be used for such a mapping. Since provided and required modes are connected via ECU configuration, it is not possible to check constraints on these [ImplementationDataType](#page-314-0)s

<span id="page-47-1"></span>**[TPS\_BSWMDT\_04015] Usage of [Trigger](#page-47-2) in BSW** dWith the optional attribute [releasedTrigger](#page-30-1) a BSW module can declare that it releases one or more [Trig](#page-47-2)[ger](#page-47-2)s which are used to trigger events across BSW modules. Other modules which want to react on such a trigger, shall declare a compatible [Trigger](#page-47-2) as attribute [requiredTrigger](#page-31-1) (for the compatibility of [Trigger](#page-47-2)s refer to [\[6\]](#page-10-5) [constr\_1038]). These declarations together with the associated event model allow for the appropriate API generation and coordination by the BSW Scheduler.c*[\(RS\\_BSWMD\\_00057,](#page-18-3)*

Note that the configuration of the BSW Scheduler actually determines which released trigger is connected to which required one. This makes the specification of the individ-

*Note* A trigger which is provided (i.e. released) or required (i.e. used to activate something) in the given

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

*Aggregated by AtpClassifier*.atpFeature, [BswModuleDescription](#page-28-3)[.releasedTrigger,](#page-30-1) [BswModuleDescription.](#page-28-3)[required](#page-31-1)

swImplPolicy [SwImplPolicyEnum](#page-335-0) 0..1 attr This attribute, when set to value queued, allows for a

<span id="page-47-4"></span>triggerPeriod [MultidimensionalTime](#page-166-0) 0..1 aggr Optional definition of a period in case of a periodically

**Table 5.17: Trigger**

A [Trigger](#page-47-2) declaration can optionally set an attribute to define its queuing behavior. This is in more detail explained in [\[6\]](#page-10-5). The usage of the enumeration type [SwImplPol-](#page-335-0)

<span id="page-47-5"></span>**[constr\_4060] Allowed values of [Trigger](#page-47-2).[swImplPolicy](#page-47-3) for BSW** dThe **only** allowed values for the attribute [Trigger](#page-47-2).[swImplPolicy](#page-47-3) are either STANDARD (in which case the [Trigger](#page-47-2) processing does not use a queue) or QUEUED (in which case the

48 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[icyEnum](#page-335-0) in [Trigger](#page-47-2).[swImplPolicy](#page-47-3) is restricted in the following way:

queued processing of Triggers.

(time or angle) driven external trigger.

[uleDescription](#page-28-3).c*()*

*Class* **Trigger**

<span id="page-47-2"></span>context.

*[Referrable](#page-322-1)*

on the level of BSWMDs only.

<span id="page-47-0"></span>**5.3 BSW Trigger Declaration**

*[RS\\_BSWMD\\_00059\)](#page-18-4)* For details see chapter [6.7.](#page-88-0)

ual module independent of the overall BSW setup.

*Attribute Type Mult. Kind Note*

processing of [Trigger](#page-47-2)s positively uses a queue).c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::TriggerDeclaration

<span id="page-47-3"></span>[Trigger,](#page-31-1) ServiceInterface.trigger, TriggerInterface.trigger

Figure [5.3](#page-49-1) and the following table show the details of class [BswModuleDependency](#page-49-0). This class represents the expectations of one BSW module or cluster on another BSW

It should be noted, that in order to define a dependency it is not required to have a complete model of the the targeted [BswModuleDescription](#page-28-3). This allows to maintain each BSWMD separately. Nonetheless, the target module needs to be identified by the attribute [BswModuleDependency](#page-49-0).[targetModuleId](#page-49-2) and/or the «atpUriDef» reference [BswModuleDependency](#page-49-0).[targetModuleRef](#page-49-3). Of course, if both attributes

Because the module identifier is not always sufficient to identify the target module (e.g. Complex Drivers all have the same module ID), the usage of [targetModuleRef](#page-49-3) is

• [BswModuleDescription](#page-28-3).[bswModuleDependency](#page-28-4).[targetModuleId](#page-49-2) (if given) shall differ from [BswModuleDescription](#page-28-3).[moduleId](#page-29-0). This does not hold if the value is 254 (used for IO Hardware Abstraction modules) or 255 (used

• [BswModuleDependency](#page-49-0).[targetModuleRef](#page-49-3) (if given) shall differ from the package location of the [BswModuleDescription](#page-28-3) that owns the [BswMod-](#page-49-0)

49 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-48-2"></span>**[constr\_4038] [bswModuleDependency](#page-28-4) shall refer to a different module** d

<span id="page-48-0"></span>**5.4 BSW Module Dependency**

are used their values shall be consistent.

A module cannot state a dependency to itself:

for Complex Driver modules).

[uleDependency](#page-49-0).

<span id="page-48-1"></span>**5.4.1 General**

module or cluster.

recommended.

c*()*

AUTOSAR CP R22-11

Identifiable

Identifiable

ServiceNeeds

This information is optional, because the target module

because the reference shall be used to identify the target module without actually needing the description of that

**Stereotypes:** atpSplitable; atpUriDef; atpVariation

targetModuleRef.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=targetModuleRef.bswModuleDescription,

may also be identified by targetModuleRef.

ARElement AtpBlueprint AtpBlueprintable

BswModuleDependency + targetModuleId: PositiveInteger [0..1]

+ swServiceImplPolicy: SwServiceImplPolicyEnum

BswModuleEntry + bswEntryKind: BswEntryKindEnum [0..1] + callType: BswCallType [0..1]

+ executionContext: BswExecutionContext [0..1] + functionPrototypeEmitter: NameToken [0..1]

+ isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1] + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

dependencies are defined.

**Tags:**xml.sequenceOffset=5

[BswModuleDescription](#page-28-3) 0..1 ref Reference to the target module. It is an <<atpUriDef>>

**Tags:**

**Table 5.18: BswModuleDependency**

The set of [expectedEntry](#page-29-2)-s represent the interface imported from another module

50 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

target module.

xml.sequenceOffset=7

[0..1]

0..\*

<span id="page-49-0"></span>**Figure 5.3: Details of class BswModuleDependency**

*Note* This class collects the dependencies of a BSW module or cluster on a certain other BSW module.

<span id="page-49-2"></span>targetModuleId PositiveInteger 0..1 attr AUTOSAR identifier of the target module of which the

«atpVariation,atpSplitable» +bswModuleDependency

<span id="page-49-1"></span>«atpUriDef,atpVariation,atpSplitable»

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Aggregated by* [BswModuleDescription.](#page-28-3)[bswModuleDependency](#page-28-4) *Attribute Type Mult. Kind Note*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+expectedEntry 0..\*

0..\*

+implementedEntry

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription + moduleId: PositiveInteger [0..1]

+targetModuleRef 0..1

*Class* **BswModuleDependency**

<span id="page-49-3"></span>targetModule Ref

in terms of function calls.

It is important to note that via [BswModuleDependency](#page-49-0) the module description that owns the dependency refers to model elements which are also referred by the description of the module it depends on. This holds especially for instances of [BswMod](#page-34-0)[uleEntry](#page-34-0) but also for other [ARElement](#page-295-1)s like data types referred from there. In order to avoid inconsistencies, one should put such mutually used M1 elements under a well

Rules for the package location of standardized M1 model elements are given in [\[1\]](#page-10-0),

<span id="page-50-1"></span>**[TPS\_BSWMDT\_04016] Location of standardized [BswModuleEntry](#page-34-0)-s** dInstances of standardized [BswModuleEntry](#page-34-0)s defined for an AUTOSAR module <module>[6](#page-50-3) shall be located under a package AUTOSAR\_<module>/BswModuleEntrys/c*[\(RS\\_-](#page-16-7)*

<span id="page-50-2"></span>**[TPS\_BSWMDT\_04017] Reference to standardized [BswModuleEntry](#page-34-0)-s** dIf a BSWMD refers to a standardized [BswModuleEntry](#page-34-0) via [implementedEntry](#page-29-1) or [ex](#page-29-2)[pectedEntry](#page-29-2) it shall also use the path AUTOSAR\_<module>/BswModuleEntrys/ thus indicating that it relies on the AUTOSAR compliant implementation of the referred

It is highly recommended to follow an analog pattern (but not starting with AUTOSAR)

this would indicate that the BSWMD relies on a vendor specific function resp. callback

In this example, we would instead of *Can* use a non-standardized module name if the referred module is a Complex Driver. In this case, the module name would be equal to the [BswModuleDescription](#page-28-3).[shortName](#page-322-0) of the BSWMD of that Complex Driver.

<span id="page-50-3"></span><sup>6</sup>Here <module> is the module abbreviation of the standardized ICC3 module to which the API is

<span id="page-50-4"></span><sup>7</sup>The recommended name of the package that should be the immediate container of instances of a given meta-class derived from [ARElement](#page-295-1) is defined as an UML-tag and can be seen in the respective

51 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

chapter *Identifying M1 elements in packages*. As a consequence we can state:

<span id="page-50-0"></span>**5.4.2 Dependency and Packages**

defined location in terms of [ARPackage](#page-295-2)s.

*[BSWMD\\_00001,](#page-16-7) [RS\\_BSWMD\\_00028\)](#page-16-2)*

its dependency to a path like

AUTOSAR\_Can/BswModuleEntrys/Can\_SetControllerMode

API functions.c*[\(RS\\_BSWMD\\_00001,](#page-16-7) [RS\\_BSWMD\\_00028\)](#page-16-2)*

<vendor\_specific\_prefix>\_<module>/BswModuleEntrys/

In addition, the value of [targetModuleRef](#page-49-3) should be set to

VendorX\_Can/BswModuleEntrys/Can\_SpecialFunction

of the referred module (for example *Can*).

VendorX\_Can/BswModuleDescriptions/Can

for the package names of non-standardized [ARElement](#page-295-1)s too.[7](#page-50-4)

for example

for example

belongs.

class table.

AUTOSAR CP R22-11

If a BSWMD refers in

<span id="page-51-0"></span>**5.4.3 Dependency: Examples and Constraints**

could be as follows:

[uleRef](#page-49-3))

:BswModuleDependency targetModuleId = 42 shortName = MyDependency

<span id="page-51-1"></span>+targetModuleRef

more details on the blueprint concept refer to [\[9\]](#page-10-8).

Note that [expectedEntry](#page-29-2)-s do also include calls in interrupt context. An example

Consider we want to describe the callback-dependencies of an external EEPROM driver module from the (standardized) AUTOSAR SPI module. Consider the SPI driver offers an outgoing callback "EndJobNotification" always called in interrupt context. To describe the dependency we would have to create an instance [BswModuleDescrip-](#page-28-3)

• [bswModuleDependency](#page-28-4).[targetModuleId](#page-49-2) = module identifier of the SPI driver (alternatively, we could use [bswModuleDependency](#page-28-4).[targetMod-](#page-49-3)

Figure [5.4](#page-51-1) shows another example for an M1 model of a dependency between two hypothetical BSW modules. The dependency includes one regular function implemented by the lower layer module "Any" (which could stand for an MCAL module) and two

> :BswModuleDescription shortName = MyComplexDriver

> > :BswModuleDescription

:BswModuleEntry callType = callback shortName = Any\_Job1Done

+implementedEntry

[tion](#page-28-3).[bswModuleDependency](#page-28-4) and do the following assignments:

callbacks implemented by the upper layer Module "MyComplexDriver"[8](#page-51-2)

moduleId = 42 shortName = Any

:BswModuleEntry serviceId = 111 callType = regular shortName = Any\_DoJob

+implementedEntry +expectedEntry

**Figure 5.4: Example for an M1 model of a dependency between two modules**

Note that the model of the outgoing callbacks can (in general) only be completed at configuration time, because the number and names of the [BswModuleEntry](#page-34-0)s used as callbacks might be unknown at the time the BSWMD of the lower level module is delivered. However at that point in time it is still possible to describe the signature of the callback function by using an [AtpBlueprint](#page-299-0) of the intended [BswModuleEntry](#page-34-0) and to deliver this description together with the BSWMD of the lower level module. For

<span id="page-51-2"></span><sup>8</sup>The AUTOSAR BSW architecture distinguishes the semantics of *callback* and *callout*: Whereas a *callback* notifies something to an upper layer module, a *callout* is used to add functionality to the calling

52 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

module. Within the BSWMD, these two mechanisms can be described in the same way.

+expectedEntry

+bswModuleDependency

AUTOSAR CP R22-11

.

:BswModuleEntry callType = callback shortName = Any\_Job2Done

+implementedEntry

+expectedEntry

In addition to direct function calls, two BSW modules can also be connected via triggers or modes declared in their interfaces. This does not show up as a dependency, because the actual connection is created by the configuration of the BSW Scheduler.

Note that a [BswModuleDependency](#page-49-0) can also contain [ServiceNeeds](#page-229-1). However, this is a deprecated relationship (only allowed for backwards compatibility) since the declaration of [ServiceNeeds](#page-229-1) has been moved to the internal behavior level, see chapter

The [BswEntryRelationshipSet](#page-52-1) describes a collection of [BswEntryRelation](#page-53-0)[ship](#page-53-0)s. A [BswEntryRelationship](#page-53-0) describes a relationship between two [BswMod](#page-34-0)[uleEntry](#page-34-0)s and the type of relationship. This is typically used to express that a concrete [BswModuleEntry](#page-34-0) is derived from an abstract [BswModuleEntry](#page-34-0). In this case the bswEntryRelationshipType is set to drivedFrom, the [BswEntryRelationship](#page-53-0)[.](#page-53-1) [from](#page-53-1) references the abstract [BswModuleEntry](#page-34-0) and the [BswEntryRelationship](#page-53-0)[.](#page-53-2)

<span id="page-52-0"></span>**5.5 [BswModuleEntry](#page-34-0) Relationship Set**

[to](#page-53-2) references the concrete [BswModuleEntry](#page-34-0). ARElement AtpBlueprint AtpBlueprintable BswEntryRelationshipSet

*Class* **BswEntryRelationshipSet**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

bswEntry Relationship

«enumeration» BswEntryKindEnum

**Tags:**atp.recommendedPackage=BswEntryRelationshipSets

«enumeration» BswEntryRelationshipEnum derivedFrom

+bswEntryRelationship

0..\*

<span id="page-52-1"></span>**Figure 5.5: BswEntryRelationshipSet**

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-312-0)*, *Multilanguage*

<span id="page-52-2"></span>[BswEntryRelationship](#page-53-0) \* aggr Relationship between two BswModuleEntrys.

**Table 5.19: BswEntryRelationshipSet**

53 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

 abstract concrete

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces *Note* Describes a set of relationships between two BswModuleEntrys.

*Referrable*, *PackageableElement*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

[13.](#page-224-0)

AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable

BswModuleEntry

+from 0..1 +to 0..1

BswEntryRelationship + bswEntryRelationshipType: BswEntryRelationshipEnum [0..1]

+ bswEntryKind: BswEntryKindEnum [0..1] + callType: BswCallType [0..1]

+ isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1] + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

+ executionContext: BswExecutionContext [0..1] + functionPrototypeEmitter: NameToken [0..1]

+ swServiceImplPolicy: SwServiceImplPolicyEnum [0..1]

<span id="page-53-5"></span>**[constr\_10265] Existence of attribute [BswEntryRelationshipSet](#page-52-1).[bswEn](#page-52-2)[tryRelationship](#page-52-2)** dFor each [BswEntryRelationshipSet](#page-52-1), the attribute [bswEn](#page-52-2)[tryRelationship](#page-52-2) shall exist at least once **[at the time when the configu-](#page-13-3)**

<span id="page-53-1"></span>from [BswModuleEntry](#page-34-0) 0..1 ref Type of relationship that refers to the abstract BswModule

**Table 5.20: BswEntryRelationship**

<span id="page-53-6"></span>**[constr\_10266] Existence of attribute [BswEntryRelationship](#page-53-0).[bswEntryRela](#page-53-4)[tionshipType](#page-53-4)** dFor each [BswEntryRelationship](#page-53-0), the attribute [bswEntryRe](#page-53-4)[lationshipType](#page-53-4) shall exist **[at the time when the configuration of the](#page-13-3)**

<span id="page-53-7"></span>**[constr\_10267] Existence of reference in the role [BswEntryRelation](#page-53-0)[ship](#page-53-0).[from](#page-53-1)** dFor each [BswEntryRelationship](#page-53-0), the reference in the role [from](#page-53-1) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

<span id="page-53-8"></span>**[constr\_10268] Existence of reference in the role [BswEntryRelationship](#page-53-0).[to](#page-53-2)** dFor each [BswEntryRelationship](#page-53-0), the reference in the role [to](#page-53-2) shall exist **[at the](#page-13-3)**

**[time when the configuration of the BSW module is finished](#page-13-3)**.c*()*

derivedFrom Describes that the BswModuleEntry referenced as "to" needs to have the same signature as the

<span id="page-53-3"></span>**Table 5.21: BswEntryRelationshipEnum**

54 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-53-2"></span>to [BswModuleEntry](#page-34-0) 0..1 ref Type of relationship that refers to the concrete Bsw

<span id="page-53-0"></span>0..1 attr Denotes the type of the relationship.

ModuleEntry

**Tags:**xml.sequenceOffset=5

Entry. Please notice that in this case the bswEntry RelationshipType shall be set to drivedFrom.

**[ration of the BSW module is finished](#page-13-3)**.c*()*

*Aggregated by* [BswEntryRelationshipSet](#page-52-1)[.bswEntryRelationship](#page-52-2) *Attribute Type Mult. Kind Note*

[BswEntryRelationship](#page-53-3)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Note* Describes a relationship between two BswModuleEntrys and the type of relationship.

*Class* **BswEntryRelationship**

[Enum](#page-53-3)

**[BSW module is finished](#page-13-3)**.c*()*

*Enumeration* **BswEntryRelationshipEnum**

*Literal Description*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces *Note* Define the type of relationship between two BswModuleEntrys.

**Tags:**atp.EnumerationLiteralIndex=0

"abstract" BswModuleEntry referenced as "from".

*Aggregated by* [BswEntryRelationship.](#page-53-0)[bswEntryRelationshipType](#page-53-4)

*Base ARObject*

<span id="page-53-4"></span>bswEntry Relationship Type

**[finished](#page-13-3)**.c*()*

<span id="page-54-0"></span>**5.6 BSW Inter-Partition Interface**

cludes communication across processor core boundaries.

part of the RTE. See [\[16\]](#page-10-15) for a detailed guideline.

The required meta-model part is shown in Figure [5.6.](#page-54-2)

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription + moduleId: PositiveInteger [0..1]

AUTOSAR BSW has the ability to communicate across partition boundaries which in-

While this is in general possible over the RTE by using Ports and Software Components (e.g. Complex Drivers) on top of the BSW modules, there exist more efficient mechanisms of doing this with the help of "glue code" provided by the BSW Scheduler

These mechanisms follow the Client-Server communication pattern or the Sender-Receiver communication pattern of the VFB - see [\[17\]](#page-10-16) - but cannot be used for inter-

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+implementedEntry

+expectedEntry 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-54-2"></span>**Figure 5.6: BSW Interfaces for inter-partition and multicore communication**

55 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..\*

+providedClientServerEntry

+requiredClientServerEntry

<span id="page-54-1"></span>**5.6.1 Overview**

ECU communication.

AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable

Referrable

AutosarDataPrototype

VariableDataPrototype

BswModuleClientServerEntry + isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1]

+encapsulatedEntry 0..1

BswModuleEntry

+ swServiceImplPolicy: SwServiceImplPolicyEnum [0..1]

+ bswEntryKind: BswEntryKindEnum [0..1] + callType: BswCallType [0..1]

+ isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1] + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

0..\*

0..\*

+providedData 0..\*

+requiredData 0..\*

+ executionContext: BswExecutionContext [0..1] + functionPrototypeEmitter: NameToken [0..1]

<span id="page-55-0"></span>**5.6.2 Client-Server**

*Class* **BswModuleClientServerEntry**

*Base ARObject*, *[Referrable](#page-322-1)*

<span id="page-55-3"></span>encapsulated Entry

chapter [6.7.](#page-88-0)

hold:

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Attribute Type Mult. Kind Note*

<span id="page-55-2"></span>called in client-server fashion via the BSW Scheduler.

**Tags:**atp.recommendedPackage=BswModuleEntrys

ModuleEntry to which it refers (property encapsulatedEntry).

*Note* This meta-class represents a single API entry into the BSW module or cluster that has the ability to be

*Aggregated by* [BswModuleDescription.](#page-28-3)[providedClientServerEntry,](#page-29-4) [BswModuleDescription.](#page-28-3)[requiredClientServerEntry](#page-30-2)

<span id="page-55-6"></span>[BswModuleEntry](#page-34-0) 0..1 ref The underlying BswModuleEntry.

isReentrant Boolean 0..1 attr Reentrancy from the viewpoint of clients invoking the

<span id="page-55-5"></span>isSynchronous Boolean 0..1 attr Synchronicity from the viewpoint of clients invoking the

**Table 5.22: BswModuleClientServerEntry**

<span id="page-55-8"></span>**[constr\_10269] Existence of the reference in the role [BswModuleClientServer-](#page-55-2)[Entry](#page-55-2).[encapsulatedEntry](#page-55-3)** dFor each [BswModuleClientServerEntry](#page-55-2), the the reference in the role [encapsulatedEntry](#page-55-3) shall exist **[at the time when the](#page-13-3)**

<span id="page-55-1"></span>**[TPS\_BSWMDT\_04098] Declaration of [BswModuleClientServerEntry](#page-55-2)** dWith the optional attribute [providedClientServerEntry](#page-29-4) a BSW module can declare that it provides a [BswModuleClientServerEntry](#page-55-2) that can be used in the server role for

may be a different or the same module) shall declare a compatible [BswModule-](#page-55-2)[ClientServerEntry](#page-55-2) as attribute [requiredClientServerEntry](#page-30-2). These declarations together with the associated event model allow for the appropriate API generation and coordination by the BSW Scheduler.c*[\(RS\\_BSWMD\\_00066\)](#page-18-5)* For details see

<span id="page-55-7"></span>**[constr\_4074] Compatibility of [BswModuleClientServerEntry](#page-55-2)-s** dTwo [BswMod](#page-55-2)[uleClientServerEntry](#page-55-2)-s are compatible if and only if all of the following conditions

<span id="page-55-4"></span><sup>9</sup>This does not exclude configurations where client and server are executed in the same partition.

56 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[configuration of the BSW module is finished](#page-13-3)**.c*()*

client-server communication across partition boundaries.[9](#page-55-4)

In this regard it is more special than BswModuleEntry and can be seen as a wrapper around the Bsw

**Tags:**xml.sequenceOffset=5

service via the BSW Scheduler:

**Tags:**xml.sequenceOffset=10

service via the BSW Scheduler:

**Tags:**xml.sequenceOffset=15

• True: Enables the service to be invoked again,

• False: It is prohibited to invoke the service again

• True: This calls a synchronous service, i.e. the service is completed when the call returns. • False: The service (on semantical level) may not

. The client module (which

be complete when the call returns.

before the service has finished.

before is has finished.

• Their synchronicity values are identical. These values are taken from the attribute [isSynchronous](#page-55-5) or, if this is undefined, from [encapsulatedEntry](#page-55-3).[isSyn-](#page-34-6)

• The two [BswModuleEntry](#page-34-0)-s referred as [encapsulatedEntry](#page-55-3) have [SwSer](#page-39-1)[viceArg](#page-39-1), [returnType](#page-34-1), [serviceId](#page-35-0) and [swServiceImplPolicy](#page-35-1) identical.

The configuration of the BSW Scheduler determines which [provided-](#page-29-4)[ClientServerEntry](#page-29-4) is actually connected to which [requiredClientServerEn](#page-30-2)[try](#page-30-2). This makes the specification of the individual module independent of the overall

<span id="page-56-0"></span>**[TPS\_BSWMDT\_04099] Semantics of [BswModuleClientServerEntry](#page-55-2) attributes** dThe optional attributes [BswModuleClientServerEntry](#page-55-2).[isReentrant](#page-55-6) and [BswModuleClientServerEntry](#page-55-2).[isSynchronous](#page-55-5) can have different values than the corresponding attributes of the referred [BswModuleClientServerEntry](#page-55-2).[en](#page-55-3)[capsulatedEntry](#page-55-3), because the first two attributes describe properties seen by a client calling via the BSW Scheduler wheres the latter contains the properties seen by

If one of these attributes is undefined, its value is considered as equal to the respective

<span id="page-56-1"></span>**[TPS\_BSWMDT\_04100] Different ways of referring [BswModuleEntry](#page-34-0)** dIn a given BSWMD a [BswModuleEntry](#page-34-0), i.e. the declaration of a function signature, can be

1. as part of the "direct" module interface, namely as [implementedEntry](#page-29-1) or [ex-](#page-29-2)

2. as part of the client-server "remote" interface via [BswModuleClientServer-](#page-55-2)

The two possibilities may be combined for one [BswModuleEntry](#page-34-0) in the same BSWMD if the entry is called directly and via client-server as well. However, if the [BswMod](#page-34-0)[uleEntry](#page-34-0) is *only* used in client-server manner it is recommended not to use the first

Especially, it is not required to state a [bswModuleDependency](#page-28-4) in this case, since the actual connection is done at configuration time and the two module environments

Client-Server communication via the BSW Scheduler implies some constraints on the

57 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

attribute of the referred [encapsulatedEntry](#page-55-3).c*[\(RS\\_BSWMD\\_00066\)](#page-18-5)*

Notice that [executionContext](#page-34-4) shall always follow the table [5.4.](#page-36-1)

[chronous](#page-34-6).

c*()*

BSW setup.

direct callers.

referred in two different ways:

[Entry](#page-55-2).[encapsulatedEntry](#page-55-3)

nature of the function call on the server side:

need not to exchange header files.c*[\(RS\\_BSWMD\\_00066\)](#page-18-5)*

[pectedEntry](#page-29-2)

possibility *in addition*.

<span id="page-57-3"></span>**[constr\_4076] Constraints on [BswModuleEntry](#page-34-0) used for Client-Server** dA [BswModuleEntry](#page-34-0) used in the role [BswModuleClientServerEntry](#page-55-2).[encapsu-](#page-55-3)

<span id="page-57-1"></span>**[TPS\_BSWMDT\_04101] Declaration of [providedData](#page-29-5) and [requiredData](#page-30-3)** dWith the optional attribute [providedData](#page-29-5) a BSW module can declare that it provides a [VariableDataPrototype](#page-109-0) that can be used in the sender role for sender-server communication across partition boundaries.[10](#page-57-2) The receiver module (which may be a different or the same module) shall declare a compatible [VariableDataPrototype](#page-109-0) as attribute [requiredData](#page-30-3) (for the compatibility of [VariableDataPrototype](#page-109-0)s refer to [\[6\]](#page-10-5) [constr\_1068]). These declarations together with the associated event model and ECU configuration allow for the appropriate API generation and coordination by

<span id="page-57-4"></span>**[constr\_4075] Constraints for [providedData](#page-29-5) and [requiredData](#page-30-3)** dSender-Receiver communication in BSW is restricted to the pattern of so-called *explicit communication* (in the same way as described for software components in [\[6\]](#page-10-5)) with queued behavior. This leads to some constraints for the [VariableDataPrototype](#page-109-0) referred in the role [BswModuleDescription](#page-28-3).[providedData](#page-29-5) or [BswModuleDescription](#page-28-3)[.](#page-30-3)

• Its [swDataDefProps](#page-300-0).[swCalibrationAccess](#page-333-1) shall be set to [notAccessi-](#page-330-2)

There are no further formal constraints on the attributes of the [VariableDataPro](#page-109-0)[totype](#page-109-0) to be used in these roles or on the underlying [AutosarDataPrototype](#page-299-1).c

Note that the ECU configuration of the BSW Scheduler determines which [provided-](#page-29-5)[Data](#page-29-5) is actually connected to which [requiredData](#page-30-3). This makes the specification of

<span id="page-57-2"></span><sup>10</sup>This does not exclude configurations where sender and receiver are executed in the same partition.

58 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the BSW Scheduler.c*[\(RS\\_BSWMD\\_00067\)](#page-18-6)* For details see chapter [6.7.](#page-88-0)

• Its [swDataDefProps](#page-300-0).[swImplPolicy](#page-333-0) shall be set to [queued](#page-335-3).

the individual module independent of the overall BSW setup.

[latedEntry](#page-55-3) shall have attribute values as follows:

• [callType](#page-34-3) shall be [regular](#page-37-4) or [callback](#page-37-5).

• [executionContext](#page-34-4) shall be [task](#page-36-4).

<span id="page-57-0"></span>**5.6.3 Sender-Receiver**

[requiredData](#page-30-3):

[ble](#page-330-2).

*()*

• It shall not have an [initValue](#page-110-2).

c*()*

When a high number of software components are integrated on an ECU the allocation of the RTE communication buffers (e.g. for implicit communication) or allocation of specific functions is getting a crucial performance factor. With the knowledge how often RTE API is invoked and consequential how often accesses to data are executed it is possible to optimize the implementation. For instance buffers with a high access

The meta-class [AccessCountSet](#page-58-3) provides a collection of count values how often an implementation invokes RTE / SchM APIs provided for certain [AbstractAccess-](#page-59-0)

*Note* This meta-class provides a set of count values evaluated according to the rules of a specific countProfile.

<span id="page-58-5"></span>countProfile NameToken 0..1 attr This attribute defines the name of the count profile used

<span id="page-58-4"></span>**Table 5.23: AccessCountSet**

<span id="page-58-7"></span>**[constr\_10270] Existence of attribute [AccessCountSet](#page-58-3).[countProfile](#page-58-5)** dFor each [AccessCountSet](#page-58-3), the attribute [countProfile](#page-58-5) shall exist **[at the time when](#page-13-3)**

**Tags:**

Point.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=accessCount, accessCount.variation

to determine the AccessCount.value numbers.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::AccessCount

<span id="page-58-6"></span>accessCount [AccessCount](#page-58-4) \* aggr Count value for a AbstractAccessPoint.

**[the configuration of the BSW module is finished](#page-13-3)**.c*()*

*Note* This meta-class provides one count value for a AbstractAccessPoint.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::AccessCount

accessPoint [AbstractAccessPoint](#page-59-0) 0..1 ref AbstractAccessPoint for which the count value is

5

59 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

applicable.

<span id="page-58-0"></span>**5.7 Count Value Sets**

<span id="page-58-2"></span>**5.7.2 AccessCountSets**

<span id="page-58-3"></span>*Class* **AccessCountSet**

*Base ARObject*

*Class* **AccessCount**

*Aggregated by* [AccessCountSet.](#page-58-3)[accessCount](#page-58-6)

*Base ARObject*

frequency are put to a memory with low latency.

[Point](#page-59-0) of a specific [ExecutableEntity](#page-72-0).

*Aggregated by* [ResourceConsumption.](#page-139-0)[accessCountSet](#page-139-1)

*Attribute Type Mult. Kind Note*

<span id="page-58-1"></span>**5.7.1 Background**

4

<span id="page-59-0"></span>**Table 5.24: AccessCount**

<span id="page-59-3"></span>**[constr\_10271] Existence of attribute [AccessCount](#page-58-4).[value](#page-59-1)** dFor each [Access-](#page-58-4)[Count](#page-58-4), the attribute [value](#page-59-1) shall exist **[at the time when the configuration](#page-13-3)**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::AccessCount

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

*Subclasses* [AsynchronousServerCallResultPoint,](#page-298-1) ExternalTriggeringPointIdent, [InternalTriggeringPoint,](#page-316-0) ModeAccess PointIdent, [ModeSwitchPoint,](#page-317-0) [ParameterAccess,](#page-319-0) *[ServerCallPoint](#page-328-0)*, [VariableAccess](#page-343-1)

**Table 5.25: AbstractAccessPoint**

<span id="page-59-2"></span>**[TPS\_BSWMDT\_04140] [AccessCount](#page-58-4).[value](#page-59-1) describes an intrinsic property** dThe [AccessCount](#page-58-4).[value](#page-59-1)s in an [AccessCountSet](#page-58-3) are statements about the implementation of single [ExecutableEntity](#page-72-0)s with respect to RTE/SchM API usage when the code is executed. Those values are independent from the later integration of

This means, that the numbers are a characteristic of a single [AbstractAccessPoint](#page-59-0) of a specific [ExecutableEntity](#page-72-0) and depending on the resulting call graph it might be required to calculate the consolidated numbers of accesses as the basis for the integration decisions. For instance if a server runnable is called **5** times in a loop by direct function call from a periodically scheduled runnable, the intrinsic count values for the data accesses in the server runnable needs to multiplied by **5** in order to get the

60 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the respective [AbstractAccessPoint](#page-59-0) of a specific [ExecutableEntity](#page-72-0)s.c*()*

*Note* Abstract class indicating an access point from an ExecutableEntity.

*Attribute Type Mult. Kind Note*

consolidated effective number of access per time period.

RteApiReturnValue ProvisionEnum

accesses

**Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=preCompileTime

0..1 attr This attribute controls the provision of return values for

RTE APIs that correspond to the enclosing access point.

<span id="page-59-1"></span>value PositiveInteger 0..1 attr This attribute represents the number of determined

*Class* **AccessCount**

**[of the BSW module is finished](#page-13-3)**.c*()*

*Class AbstractAccessPoint* (abstract)

*[Referrable](#page-322-1)*

*Aggregated by AtpClassifier*.atpFeature

returnValue Provision

AtpStructureElement

AtpStructureElement Identifiable

ServerCallPoint + timeout: TimeValue [0..1]

IdentCaption

ExternalTriggeringPointIdent

AbstractAccessPoint + returnValueProvision: RteApiReturnValueProvisionEnum [0..1]

-

 -

 -

AtpStructureElement Identifiable

--- 

+accessCountSet «atpVariation,atpSplitable»

 -

-

AsynchronousServerCallResultPoint

**Figure 5.7: Overview AccessCountSet**

In general the provider of the count values and the consumer of the count values need a common understanding how the values are determined in order to consider them appropriately for the optimization. Since the topic of optimizations may be a subject of further enhancements the [AccessCountSet](#page-58-3) provides information about the counting

<span id="page-60-1"></span>**[TPS\_BSWMDT\_04141] The attribute [countProfile](#page-58-5) denotes the counting rules** dThe attribute [countProfile](#page-58-5) denotes the set of applicable counting rules used to

<span id="page-60-2"></span>**[TPS\_BSWMDT\_04142] Standardized values of attribute [countProfile](#page-58-5)** dAUTOSAR defines following standardized values of the attribute [countProfile](#page-58-5):

IdentCaption ModeAccessPointIdent

--- 

+accessPoint 0..1

0..\*

-

AccessCountSet + countProfile: NameToken [0..1]

AccessCount

«atpVariation,atpSplitable» +accessCount 0..\*

> AtpStructureElement Identifiable

strategy with the attribute [countProfile](#page-58-5).

determine the [AccessCount](#page-58-4).[value](#page-59-1)s.c*()*

c*()*

• DISTINGUISH\_SINGULAR\_ACCESSES

Please note that further count profiles might be defined in future.

<span id="page-60-0"></span>**5.7.3 Definition of countProfile: DISTINGUISH\_SINGULAR\_ACCESSES**

The purpose of the [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES is to determine on one hand the typical frequentness of RTE API invocation supporting the adjustment of the memory allocation. On the other hand it shall be information rich enough to provide precise information about the maximum number of access to data via implicit communication pattern which can also be used to optimize the memory allocation or even to question the existence of buffers at all. The [AccessCountSet](#page-58-3)s provide a collection of count values how often an implementation invokes RTE / SchM APIs provided for certain [AbstractAccessPoint](#page-59-0) of a specific [ExecutableEntity](#page-72-0).

61 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AtpStructureElement Identifiable ParameterAccess

«atpVariation» + value: PositiveInteger [0..1]

VariableAccess + scope: VariableAccessScopeEnum [0..1] AUTOSAR CP R22-11

ResourceConsumption

AtpStructureElement Identifiable

AtpStructureElement Identifiable ModeSwitchPoint

InternalTriggeringPoint + swImplPolicy: SwImplPolicyEnum [0..1]

Identifiable

In case of implicit communication accesses to data the RTE API may return data references to the location in memory where the data can be accessed. For that kind of [AbstractAccessPoint](#page-59-0) the counting of the API invocations would not be sufficient but rather the number of implemented access to composite data elements via the data

<span id="page-61-0"></span>**[TPS\_BSWMDT\_04143] [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES, Explicit Communication, single access** dThe [AccessCount](#page-58-4).[value](#page-59-1) applied to a [VariableAccess](#page-343-1) in role [dataReceivePointByArgument](#page-325-1), [dataReceivePoint-](#page-326-0)[ByValue](#page-326-0), [dataSendPoint](#page-326-1) or a [VariableAccess](#page-343-1) in role [writtenLocalVari](#page-328-1)[able](#page-328-1) / [readLocalVariable](#page-327-0) referencing an [explicitInterRunnableVariable](#page-338-0) shall be given as **1**, if the according implementation of the [RunnableEntity](#page-325-0) invokes the according RTE API at most once per execution of the [RunnableEntity](#page-325-0) in any

<span id="page-61-1"></span>**[TPS\_BSWMDT\_04144] [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES, Explicit Communication, multiple accesses** dThe [AccessCount](#page-58-4).[value](#page-59-1) applied to a [VariableAccess](#page-343-1) in role [dataReceivePointByArgument](#page-325-1), [dataReceive-](#page-326-0)[PointByValue](#page-326-0), [dataSendPoint](#page-326-1) or a [VariableAccess](#page-343-1) in role [writtenLo](#page-328-1)[calVariable](#page-328-1) / [readLocalVariable](#page-327-0) referencing an [explicitInterRunnabl](#page-338-0)[eVariable](#page-338-0) shall be given greater than **1**, if the according implementation of the [RunnableEntity](#page-325-0) may invoke the according RTE API multiple times per execution of the [RunnableEntity](#page-325-0). Thereby the [AccessCount](#page-58-4).[value](#page-59-1) shall state the number

<span id="page-61-2"></span>**[TPS\_BSWMDT\_04145] [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES, Implicit Communication and parameter accesses, single access** dThe [Access-](#page-58-4)[Count](#page-58-4).[value](#page-59-1) applied to a [ParameterAccess](#page-319-0) or a [VariableAccess](#page-343-1) in role [dataWriteAccess](#page-326-2), [dataReadAccess](#page-325-2) or a [VariableAccess](#page-343-1) in role [writtenLo](#page-328-1)[calVariable](#page-328-1) or [readLocalVariable](#page-327-0) referencing an [implicitInterRunnabl](#page-339-0)[eVariable](#page-339-0) shall be given as **1**, if the according implementation of the [Exe](#page-72-0)[cutableEntity](#page-72-0) access at most one-time one primitive data or at most one-time one primitive composite data element per execution of the [RunnableEntity](#page-325-0) in any con-

<span id="page-61-3"></span>**[TPS\_BSWMDT\_04146] [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES, Implicit Communication and parameter accesses, multiple accesses** dThe [Ac](#page-58-4)[cessCount](#page-58-4).[value](#page-59-1) applied to a [ParameterAccess](#page-319-0) or a [VariableAccess](#page-343-1) in role [dataWriteAccess](#page-326-2), [dataReadAccess](#page-325-2) or a [VariableAccess](#page-343-1) in role [writtenLo](#page-328-1)[calVariable](#page-328-1) or [readLocalVariable](#page-327-0) referencing an [implicitInterRunnabl](#page-339-0)[eVariable](#page-339-0) shall be given greater than **1**, if the according implementation of the [RunnableEntity](#page-325-0) may access primitive data multiple times or multiple primitive composite data element per execution of the [RunnableEntity](#page-325-0). Thereby the [Access-](#page-58-4)[Count](#page-58-4).[value](#page-59-1) shall state the number of accesses to primitive data or accesses to

For instance accessing a structure with **3** elements of type uint8, uint16 and uint64 in

62 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

primitive composite data elements in typically execution conditions.c*()*

a loop executed **5** times counts a **15**.

of invocations in typically execution conditions.c*()*

reference is important.

condition.c*()*

dition.c*()*

For instance a [RunnableEntity](#page-325-0) accesses an array of size **42** in a way, that for each execution of the [RunnableEntity](#page-325-0) exactly one element of this array is read by implicit

<span id="page-62-1"></span>**[TPS\_BSWMDT\_04147] [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES, Server calls, issued Triggers, Mode Switch Notifications, single access** dThe [AccessCount](#page-58-4).[value](#page-59-1) applied to a [ServerCallPoint](#page-328-0), [AsynchronousServer-](#page-298-1)[CallResultPoint](#page-298-1), [InternalTriggeringPoint](#page-316-0), [ExternalTriggeringPoint](#page-309-0), [ModeSwitchPoint](#page-317-0), [ModeAccessPoint](#page-316-1) shall be given as **1**, if the according implementation of the [ExecutableEntity](#page-72-0) invokes the according RTE API at most once

<span id="page-62-2"></span>**[TPS\_BSWMDT\_04148] [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES, Server calls, issued Triggers, Mode Switch Notifications, multiple accesses** dThe [AccessCount](#page-58-4).[value](#page-59-1) applied to a [ServerCallPoint](#page-328-0), [AsynchronousServer-](#page-298-1)[CallResultPoint](#page-298-1), [InternalTriggeringPoint](#page-316-0), [ExternalTriggeringPoint](#page-309-0), [ModeSwitchPoint](#page-317-0), [ModeAccessPoint](#page-316-1) shall be given greater than **1**, if the according implementation of the [ExecutableEntity](#page-72-0) invokes the according RTE API multiple times per execution of the [ExecutableEntity](#page-72-0). Thereby the [AccessCount](#page-58-4)[.](#page-59-1)

[value](#page-59-1) shall state the number of invocations in typically execution conditions.c*()*

For instance if a server is invoked in a loop the [AccessCount](#page-58-4).[value](#page-59-1) is set to the

In general the detailed usage how [AccessCountSet](#page-58-3)s are used to structure a M1 model is not standardized. Nevertheless this section provides some hints how it might be applied for different use cases. Regardless how the [AccessCountSet](#page-58-3)s are substructured in detail a valid AUTOSAR model can only provide at most one value according a specific [countProfile](#page-58-5) for a particular [AbstractAccessPoint](#page-59-0). Otherwise the count values would be ambiguous since multiple values would be stated for one kind

<span id="page-62-5"></span>**[constr\_4091] [AccessCount](#page-58-4).[value](#page-59-1) needs to be unambiguous** dAUTOSAR model shall define at most one [AccessCount](#page-58-4).[value](#page-59-1) per [countProfile](#page-58-5) for a specific [Ab-](#page-59-0)

<span id="page-62-3"></span>**[TPS\_BSWMDT\_04149] Structuring according [ExecutableEntity](#page-72-0)s** dThe metaclass [AccessCountSet](#page-58-3) should be used to group the [AccessCount](#page-58-4).[value](#page-59-1)s for one

<span id="page-62-4"></span>**[TPS\_BSWMDT\_04150] Structuring according Variants** dThe meta-class [Access-](#page-58-3)[CountSet](#page-58-3) should be used to group the [AccessCount](#page-58-4).[value](#page-59-1)s which are valid for one particular variant of the software. The grouping might be used if the [AccessCount](#page-58-4)[.](#page-59-1) [value](#page-59-1)s are evaluated by code parsing since the parsing might be done for a specific

63 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

per execution of the [ExecutableEntity](#page-72-0) in any condition.c*()*

access. This counts as **1**.

number of typical loop iterations.

of access.

[stractAccessPoint](#page-59-0).c*()*

particular [ExecutableEntity](#page-72-0).c*()*

variant of the C-implementation.c*()*

<span id="page-62-0"></span>**5.7.4 Structuring of AccessCountSets**

<span id="page-63-0"></span>**[TPS\_BSWMDT\_04151] Structuring according different [countProfile](#page-58-5) definitions** dThe meta-class [AccessCountSet](#page-58-3) should be used to group the [AccessCount](#page-58-4)[.](#page-59-1)

64 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[value](#page-59-1)s which are valid for one particular [countProfile](#page-58-5) value.c*()*

<span id="page-64-0"></span>**6 BSW Behavior**

<span id="page-64-1"></span>**6.1 BSW Behavior Overview**

Figure [6.1](#page-65-0) and the following class table show the attributes and description of class [BswInternalBehavior](#page-67-0). Since several attributes on this level are the same for BSW modules and SWCs, these are aggregated by the abstract class [InternalBehavior](#page-66-0)

The following subsections give a more detailed explanation of the various attributes.

65 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

which is shown in the same figure and in a separate class table.

ExclusiveArea

ExclusiveAreaNestingOrder

VariableDataPrototype

ParameterDataPrototype

«atpVariation,atpSplitable»

+perInstanceParameter 0..\*

ExecutableEntity

AbstractEvent

BswModuleEntity

+startsOnEvent 0..1

BswEvent

BswTriggerDirectImplementation

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +exclusiveAreaNestingOrder

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+exclusiveArea 0..\*

+constantMemory

+staticMemory 0..\*

0..\*

0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-65-0"></span>«atpVariation,atpSplitable»

**Figure 6.1: Overview of meta-class [BswInternalBehavior](#page-67-0)**

66 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«atpVariation,atpSplitable»

+serviceDependency

+modeReceiverPolicy

+receptionPolicy 0..\*

+internalTriggeringPoint

+distinguishedPartition

0..\*

0..\*

0..\*

+triggerDirectImplementation

+modeSenderPolicy

0..\*

0..\*

0..\*

+event 0..\*

+entity 0..\*

BswModeSenderPolicy

BswModeReceiverPolicy

BswServiceDependency

BswDataReceptionPolicy

BswInternalTriggeringPoint

BswDistinguishedPartition

ServiceDependency

BswApiOptions

Identifiable

Referrable

BswInternalBehavior

AtpStructureElement

InternalBehavior

AUTOSAR CP R22-11

Identifiable

Referrable

AutosarDataPrototype

AutosarDataPrototype

\* aggr Describes a read only memory object containing

Behavior.

**Tags:**

<span id="page-66-1"></span>[DataTypeMappingSet](#page-305-0) \* ref Reference to the DataTypeMapping to be applied for the

exclusiveArea [ExclusiveArea](#page-84-3) \* aggr This specifies an ExclusiveArea for this InternalBehavior.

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

67 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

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

*Class InternalBehavior* (abstract)

*[Referrable](#page-322-1)*

[ParameterData](#page-109-1) [Prototype](#page-109-1)

*Aggregated by AtpClassifier*.atpFeature

<span id="page-66-3"></span>constant Memory

<span id="page-66-4"></span>constantValue Mapping

<span id="page-66-5"></span>dataType Mapping

exclusiveArea NestingOrder

<span id="page-66-0"></span>modules/clusters.

*Subclasses* [BswInternalBehavior,](#page-67-0) [SwcInternalBehavior](#page-337-0)

ConstantSpecification MappingSet

[ExclusiveAreaNesting](#page-86-0)

<span id="page-66-2"></span>[Order](#page-86-0)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Note* Common base class (abstract) for the internal behavior of both software components and basic software

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

representing measurerment variables implemented by this software component. The term "static" is used in the meaning of "non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if supportsMultipleInstantiation is FALSE. The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described variable. The aggregation of staticMemory is subject to variability with the purpose to support variability in the software

Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=staticMemory.shortName, static

be available for each instance of the Basic Software Module. The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the Basic Software Module's

implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

selects the options of the Schedule Manager API

atp.Splitkey=bswPerInstanceMemoryPolicy, bswPer InstanceMemoryPolicy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Policy for a arTypedPerInstanceMemory The policy

component's implementations.

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:**

Scheduler. It is possible to have several different BswInternalBehaviors referring to the same BswModule

[VariableDataPrototype](#page-109-0) \* aggr Defines an AUTOSAR typed memory-block that needs to

objects.

**Tags:**

generation.

**Tags:**

5

68 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-67-0"></span>**Table 6.1: InternalBehavior**

*Note* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*, *[InternalBehavior](#page-66-0)*, *Multilanguage*

4

<span id="page-67-1"></span>staticMemory [VariableDataPrototype](#page-109-0) \* aggr Describes a read and writeable static memory object

*Class InternalBehavior* (abstract)

*Class* **BswInternalBehavior**

<span id="page-67-2"></span>arTypedPer Instance Memory

bswPerInstance MemoryPolicy

Description.

*Referrable*, *[Referrable](#page-322-1)*

<span id="page-67-3"></span>BswPerInstance MemoryPolicy

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Aggregated by AtpClassifier*.atpFeature, [BswModuleDescription](#page-28-3)[.internalBehavior](#page-29-3)

the options of the Schedule Manager API generation.

atp.Splitkey=clientPolicy, clientPolicy.variationPoint.short

atp.Splitkey=entity.shortName, entity.variationPoint.short

atp.Splitkey=event.shortName, event.variationPoint.short

The policy selects the options of the Schedule Manager

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Policy for an ExclusiveArea in this BswInternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

**Tags:**atp.Splitkey=includedDataTypeSet

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

module for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

xml.sequenceOffset=2

\* aggr An internal triggering point.

**Tags:**

5

69 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

**Tags:**atp.Splitkey=includedModeDeclarationGroupSet

atp.Splitkey=internalTriggeringPoint.shortName, internal

enclosing BswModuleEntity can be executed. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=distinguishedPartition.shortName, distinguishedPartition.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Indicates an abstract partition context in which the

xml.sequenceOffset=60

xml.sequenceOffset=5

xml.sequenceOffset=10

API generation.

4

<span id="page-68-5"></span>clientPolicy BswClientPolicy \* aggr Policy for a requiredClientServerEntry. The policy selects

<span id="page-68-0"></span>entity [BswModuleEntity](#page-72-1) \* aggr A code entity for which the behavior is described

<span id="page-68-2"></span>event [BswEvent](#page-90-0) \* aggr An event required by this module behavior.

**Tags:**

Label

**Tags:**

**Tags:**

Label

**Tags:**

Label

**Tags:**

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a basic software

*Class* **BswInternalBehavior**

[BswDistinguished](#page-120-0) [Partition](#page-120-0)

[BswExclusiveArea](#page-84-4)

IncludedMode DeclarationGroupSet

<span id="page-68-3"></span>[Point](#page-93-0)

[BswInternalTriggering](#page-93-0)

[Policy](#page-84-4)

<span id="page-68-4"></span>distinguished Partition

<span id="page-68-1"></span>exclusiveArea Policy

<span id="page-68-6"></span>includedData TypeSet

<span id="page-68-7"></span>includedMode Declaration GroupSet

internal TriggeringPoint

Behavior.. The policy selects the options of the Schedule

atp.Splitkey=internalTriggeringPointPolicy, internal TriggeringPointPolicy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=modeReceiverPolicy, modeReceiver

\* aggr Policy for an internalTriggeringPoint in this BswInternal

**Stereotypes:** atpSplitable; atpVariation

\* aggr Implementation policy for the reception of mode switches. **Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

software emulation of calibration data.

\* aggr Data reception policy for inter-partition and/or inter-core

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

to support implementation variants. **Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=45

xml.sequenceOffset=55

communication.

Point.shortLabel

\* aggr Describes a read only memory object containing

atp.Splitkey=modeSenderPolicy, modeSender

Behavior. The policy selects the options of the Schedule

atp.Splitkey=parameterPolicy, parameterPolicy.variation

In contrast to constantMemory, this object is not allocated locally by the module's code, but by the BSW Scheduler and it is accessed from the BSW module via the BSW Scheduler API. The main use case is the support of

The aggregation is subject to variability with the purpose

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=receptionPolicy, receptionPolicy.variation

characteristic value(s) needed by this BswInternal Behavior. The role name perInstanceParameter is chosen in analogy to the similar role in the context of SwcInternal

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=25

xml.sequenceOffset=20

Manager API generation.

Manager API generation.

**Tags:**

**Tags:**

[BswModeSenderPolicy](#page-104-0) \* aggr Implementation policy for providing a mode group.

<span id="page-69-5"></span>parameterPolicy BswParameterPolicy \* aggr Policy for a perInstanceParameter in this BswInternal

**Tags:**

**Tags:**

Behavior.

**Tags:**

**Tags:**

5

70 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Point.shortLabel

4

*Class* **BswInternalBehavior**

PointPolicy

BswInternalTriggering

[BswModeReceiver](#page-105-0)

<span id="page-69-3"></span>[ParameterData](#page-109-1) [Prototype](#page-109-1)

<span id="page-69-2"></span>receptionPolicy [BswDataReception](#page-106-1) [Policy](#page-106-1)

[Policy](#page-105-0)

<span id="page-69-4"></span>internal TriggeringPoint Policy

<span id="page-69-1"></span>modeReceiver Policy

<span id="page-69-0"></span>modeSender Policy

perInstance Parameter

options of the Schedule Manager API generation.

atp.Splitkey=releasedTriggerPolicy, releasedTrigger

atp.Splitkey=schedulerNamePrefix.shortName, scheduler

atp.Splitkey=sendPolicy, sendPolicy.variationPoint.short

The aggregation is subject to variability with the purpose to support the conditional existence of ServiceNeeds. The aggregation is splitable in order to support that ServiceNeeds might be provided in later development

\* aggr Policy for a releasedTrigger. The policy selects the

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

the BswScheduler.

xml.sequenceOffset=50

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

**Tags:**atp.Splitkey=variationPointProxy.shortName

4

**Tags:**

**Tags:**

**Tags:**

Label

steps.

**Tags:**

calls.

**Tags:**

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

**Table 6.2: BswInternalBehavior**

71 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

particular item.

<span id="page-70-4"></span>sendPolicy BswDataSendPolicy \* aggr Policy for a providedData. The policy selects the options

*Class* **BswInternalBehavior**

Policy

[Prefix](#page-88-3)

<span id="page-70-2"></span>[BswService](#page-226-0) [Dependency](#page-226-0)

<span id="page-70-1"></span>[BswTriggerDirect](#page-104-1) [Implementation](#page-104-1)

BswReleasedTrigger

[BswSchedulerName](#page-88-3)

<span id="page-70-3"></span>releasedTrigger Policy

schedulerName

<span id="page-70-0"></span>Prefix

service Dependency

triggerDirect Implementation

<span id="page-70-5"></span>variationPoint Proxy

«enumeration» ReentrancyLevelEnum multicoreReentrant singleCoreReentrant nonReentrant

Figure [6.2](#page-71-3) and the next class tables shows the attributes of [BswModuleEntity](#page-72-1), its base class [ExecutableEntity](#page-72-0) and its specializations for called, scheduled and interrupt entities. These attributes are mainly required to configure the BSW Scheduler.

It is important to understand the difference between [BswModuleEntity](#page-72-1) and [BswMod](#page-34-0)[uleEntry](#page-34-0): The first one describes properties of a code fragment whereas the second one describes only the interface (i.e. the signature) used to invoke a code fragment.

> ExecutableEntity + minimumStartInterval: TimeValue [0..1] + reentrancyLevel: ReentrancyLevelEnum [0..1]

Identifiable

BswSchedulableEntity

**Figure 6.2: Relationships of meta-class BswModuleEntity**

<span id="page-71-2"></span>**[TPS\_BSWMDT\_04072] Executable entity in BSW** dThe abstract meta-class [Exe](#page-72-0)[cutableEntity](#page-72-0) is not specific for the Basic Software, it is imported from the CommonStructure package of the meta-model and is defined as follows:c*[\(RS\\_BSWMD\\_-](#page-16-10)*

72 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +accessedModeGroup

«atpVariation,atpSplitable»

+dataSendPoint 0..\*

+dataReceivePoint

+implementedEntry

«atpVariation,atpSplitable»

+managedModeGroup

+issuedTrigger 0..\*

0..1

+callPoint 0..\*

0..\*

0..\*

0..\*

<span id="page-71-3"></span>BswCalledEntity

<span id="page-71-0"></span>**6.2 BSW Module Entity**

BswInternalBehavior BswModuleEntity

«atpVariation,atpSplitable»

+entity 0..\*

<span id="page-71-1"></span>**6.2.1 Overview**

AtpStructureElement InternalBehavior

*[00030,](#page-16-10) [RS\\_BSWMD\\_00046\)](#page-17-6)*

AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable

Referrable

AtpPrototype

Referrable

AtpStructureElement Identifiable

BswModuleEntry

BswModuleCallPoint

ModeDeclarationGroupPrototype

BswVariableAccess

Trigger + swImplPolicy: SwImplPolicyEnum [0..1]

SwCalibrationAccessEnum [0..1]

+ swCalibrationAccess:

BswInterruptEntity + interruptCategory: BswInterruptCategory [0..1]

«enumeration» BswInterruptCategory

 cat1 cat2

+ interruptSource: String [0..1]

Reason element the RTE resp. BSW Scheduler shall provide means to read the activation vector of this

If no activationReason element is provided the feature of being able to determine the activating RTEEvent is

referenced exclusive area through explicit API calls.

starts of an ExecutableEntity are guaranteed to be

documentation of the enumeration type ReentrancyLevel

Please note that nonReentrant interfaces can have also reentrant or multicoreReentrant implementations, and reentrant interfaces can also have multicoreReentrant

atp.Splitkey=canEnter.exclusiveArea, canEnter.variation

<span id="page-72-0"></span>\* aggr If the ExecutableEntity provides at least one activation

executable entity execution.

<span id="page-72-6"></span>canEnter [ExclusiveArea](#page-84-3) \* ref This means that the executable entity can enter/leave the

reentrancyLevel [ReentrancyLevelEnum](#page-75-1) 0..1 attr The reentrancy level of this ExecutableEntity. See the

<span id="page-72-7"></span>runsInside [ExclusiveArea](#page-84-3) \* ref The executable entity runs completely inside the

<span id="page-72-5"></span>swAddrMethod [SwAddrMethod](#page-146-0) 0..1 ref Addressing method related to this code entity. Via an

<span id="page-72-1"></span>**Table 6.3: ExecutableEntity**

5

73 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Note* Specifies the smallest code fragment which can be described for a BSW module or cluster within

**Tags:**

<span id="page-72-2"></span>[TimeValue](#page-343-2) 0..1 attr Specifies the time in seconds by which two consecutive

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

*Class ExecutableEntity* (abstract)

*Note* Abstraction of executable code.

*Subclasses [BswModuleEntity](#page-72-1)*, [RunnableEntity](#page-325-0)

[ExecutableEntity](#page-309-1) [ActivationReason](#page-309-1)

[ExclusiveAreaNesting](#page-86-0)

[Order](#page-86-0)

*Class BswModuleEntity* (abstract)

AUTOSAR.

*Aggregated by* [BswInternalBehavior.](#page-67-0)[entity](#page-68-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Subclasses* [BswCalledEntity,](#page-76-1) [BswInterruptEntity,](#page-77-2) [BswSchedulableEntity](#page-77-3)

*Base ARObject*, *[ExecutableEntity](#page-72-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

<span id="page-72-3"></span>activation Reason

exclusiveArea NestingOrder

<span id="page-72-4"></span>minimumStart Interval

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

entity. It shall be a ModeDeclarationGroupPrototype

atp.Splitkey=accessedModeGroup.modeDeclaration GroupPrototype, accessedModeGroup.variation

atp.Splitkey=activationPoint.bswInternalTriggeringPoint,

The variability of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which

atp.Splitkey=callPoint.shortName, callPoint.variation

atp.Splitkey=dataReceivePoint.shortName, dataReceive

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

4

**Tags:**

**Tags:**

doesn't.

**Tags:**

**Tags:**

**Tags:**

<span id="page-73-2"></span>[BswModuleEntry](#page-34-0) 0..1 ref The entry which is implemented by this module entity.

**Tags:**

module or cluster.

Point.shortLabel

issuedTrigger [Trigger](#page-47-2) \* ref A trigger issued by this entity via BSW Scheduler API call.

5

74 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[BswVariableAccess](#page-83-1) \* aggr The data is received via the BSW Scheduler.

Point.shortLabel

<span id="page-73-3"></span>callPoint [BswModuleCallPoint](#page-79-2) \* aggr A call point used in the code of this entity.

<span id="page-73-4"></span>dataSendPoint [BswVariableAccess](#page-83-1) \* aggr The data is sent via the BSW Scheduler.

Point.shortLabel

or more internal triggers.

*Class BswModuleEntity* (abstract)

[Prototype](#page-44-0)

<span id="page-73-6"></span>activationPoint [BswInternalTriggering](#page-93-0) [Point](#page-93-0)

<span id="page-73-1"></span>accessedMode Group

<span id="page-73-5"></span>dataReceive Point

<span id="page-73-0"></span>implemented Entry

*Attribute Type Mult. Kind Note*

[ModeDeclarationGroup](#page-44-0)

a ModeDeclarationGroupPrototype provided by this

atp.Splitkey=managedModeGroup.modeDeclaration GroupPrototype, managedModeGroup.variation

ModuleScheduler in the context of this BswModuleEntity, for example entry point prototypes, macros for dealing

The prefix supersedes default rules for the prefix of those

\* ref A mode group which is managed by this entity. It shall be

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

with exclusive areas, header file names. Details are defined in the SWS RTE.

0..1 ref A prefix to be used in generated names for the Bsw

module or cluster.

Point.shortLabel

**Tags:**

names.

**Table 6.4: BswModuleEntity**

<span id="page-74-4"></span>**[constr\_10272] Existence of the reference in the role [BswModuleEntity](#page-72-1).[im](#page-73-0)[plementedEntry](#page-73-0)** dFor each [BswModuleEntity](#page-72-1), the reference in the role [im](#page-73-0)[plementedEntry](#page-73-0) shall exist **[at the time when the configuration of the](#page-13-3)**

<span id="page-74-1"></span>**[TPS\_BSWMDT\_04019] [BswModuleEntity](#page-72-1) attributes for exchange of modes and triggers** dThe attributes [BswModuleEntity](#page-72-1).[managedModeGroup](#page-74-3), [BswModuleEn](#page-72-1)[tity](#page-72-1).[accessedModeGroup](#page-73-1) and [BswModuleEntity](#page-72-1).[issuedTrigger](#page-73-2) specify, that this [BswModuleEntity](#page-72-1) initiates resp. receives mode switches or activates triggers for other modules by using the BSW Scheduler API. This is mandatory information to configure the BSW Scheduler.c*[\(RS\\_BSWMD\\_00030,](#page-16-10) [RS\\_BSWMD\\_00056,](#page-18-2) [RS\\_-](#page-18-4)*

For an explanation of the attributes [dataSendPoint](#page-73-4) and [dataReceivePoint](#page-73-5) see

<span id="page-74-2"></span>**[TPS\_BSWMDT\_04103] [BswModuleEntity](#page-72-1) reentrancy level** dWith the optional attribute [reentrancyLevel](#page-72-2) a [BswModuleEntity](#page-72-1) can state its implemented reentrancy level within the limits given by its interface (see [\[constr\\_4077\]](#page-75-2)). This attribute

If this attribute is omitted, reentrancy is assumed to be implemented as defined by the attribute [BswModuleEntity](#page-72-1).[implementedEntry](#page-73-0).[isReentrant](#page-34-5), in which case

75 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

For an explanation of the attribute [callPoint](#page-73-3) see chapter [6.3](#page-78-0)

True means single core reentrancy.c*[\(RS\\_BSWMD\\_00066\)](#page-18-5)*

4

*Class BswModuleEntity* (abstract)

[Prototype](#page-44-0)

[Prefix](#page-88-3)

**[BSW module is finished](#page-13-3)**.c*()*

*[BSWMD\\_00059\)](#page-18-4)*

chapter [6.4.](#page-83-0)

<span id="page-74-0"></span>**6.2.2 BSW Module Entity Attributes**

is especially targeted at multicore scenarios.

[ModeDeclarationGroup](#page-44-0)

[BswSchedulerName](#page-88-3)

<span id="page-74-3"></span>managedMode Group

schedulerName

Prefix

*Enumeration* **ReentrancyLevelEnum**

*Literal Description*

<span id="page-75-3"></span>singleCore Reentrant

c*()*

[tion](#page-28-3).

*Aggregated by [ExecutableEntity](#page-72-0)*[.reentrancyLevel](#page-72-2)

<span id="page-75-0"></span>**6.2.3 BSW Module Entity Constraints**

terface level, as the following constraint says:

[BswModuleEntity](#page-72-1) (if it exists).

<span id="page-75-4"></span><span id="page-75-1"></span>on multi core systems.

nonReentrant Concurrent execution of this entity is not possible.

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior *Note* Specifies if and in which kinds of environments an entity is reentrant.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

multicoreReentrant Unlimited concurrent execution of this entity is possible, including preemption and parallel execution

**Table 6.5: ReentrancyLevelEnum**

The actually implemented reentrancy level can only be "better" than stated on the in-

• If the attribute [isReentrant](#page-34-5) of a [BswModuleEntry](#page-34-0) referred by an [BswMod](#page-72-1)[uleEntity](#page-72-1) in the role [implementedEntry](#page-73-0) has the value True, then the attribute [reentrancyLevel](#page-72-2) of the same [BswModuleEntity](#page-72-1) (if it exists) can only

• If the attribute [isReentrant](#page-34-5) of a [BswModuleEntry](#page-34-0) referred by an [BswMod](#page-72-1)[uleEntity](#page-72-1) in the role [implementedEntry](#page-73-0) has the values False, then there are no restrictions for the values of the attribute [reentrancyLevel](#page-72-2) of the same

A [BswModuleEntity](#page-72-1) can only implement resp. use elements which have been de-

• [BswModuleEntity](#page-72-1).[implementedEntry](#page-73-0) shall refer to an element declared as

• [BswModuleEntity](#page-72-1).[callPoint](#page-73-3).[calledEntry](#page-80-0) - where [callPoint](#page-73-3) is instantiated from [BswDirectCallPoint](#page-80-1) - shall refer to an element declared as [ex](#page-29-2)[pectedEntry](#page-29-2) or [implementedEntry](#page-29-1) of the enclosing [BswModuleDescrip-](#page-28-3)

76 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

clared on the interface level of the respective module or cluster, in other words:

[implementedEntry](#page-29-1) of the enclosing [BswModuleDescription](#page-28-3)

<span id="page-75-5"></span>**[constr\_4022] [BswModuleEntity](#page-72-1) only uses the module's interface** d

have the values [singleCoreReentrant](#page-75-3) or [multicoreReentrant](#page-75-4).

<span id="page-75-2"></span>**[constr\_4077] Constraints for [BswModuleEntity](#page-72-1).[reentrancyLevel](#page-72-2)** d

Pseudo-concurrent execution (i.e. preemption) of this entity is possible on single core systems.

• [BswModuleEntity](#page-72-1).[callPoint](#page-73-3).[calledEntry](#page-80-0) - where [callPoint](#page-73-3) is instantiated from [BswSynchronousServerCallPoint](#page-81-3) or [BswAsyn](#page-82-1)[chronousServerCallPoint](#page-82-1) - shall refer to an element declared as [requiredClientServerEntry](#page-30-2) of the enclosing [BswModuleDescription](#page-28-3).

• [BswModuleEntity](#page-72-1).[callPoint](#page-73-3) - where [callPoint](#page-73-3) is instantiated from [BswAsynchronousServerCallResultPoint](#page-82-2) - shall refer to an [BswAsyn](#page-82-1)[chronousServerCallPoint](#page-82-1) declared in turn as [callPoint](#page-73-3) of the same

• [BswModuleEntity](#page-72-1).[issuedTrigger](#page-73-2) shall refer to an element declared as [re-](#page-30-1)

• [BswModuleEntity](#page-72-1).[managedModeGroup](#page-74-3) shall refer to an element declared as

• [BswModuleEntity](#page-72-1).[accessedModeGroup](#page-73-1) shall refer to an element declared

• [BswModuleEntity](#page-72-1).[dataSendPoint](#page-73-4).[accessedVariable](#page-83-2) shall refer to an element declared as [providedData](#page-29-5) of the enclosing [BswModuleDescription](#page-28-3)

• [BswModuleEntity](#page-72-1).[dataReceivePoint](#page-73-5).[accessedVariable](#page-83-2) shall refer to an element declared as [requiredData](#page-30-3) of the enclosing [BswModuleDescrip-](#page-28-3)

• an [accessedModeGroup](#page-73-1) should be allowed to refer to an element declared as

[leasedTrigger](#page-30-1) of the enclosing [BswModuleDescription](#page-28-3)

[providedModeGroup](#page-30-0) of the enclosing [BswModuleDescription](#page-28-3)

as [requiredModeGroup](#page-31-0) of the enclosing [BswModuleDescription](#page-28-3)

[BswModuleEntity](#page-72-1).

[providedModeGroup](#page-30-0)

<span id="page-76-0"></span>**6.2.4 BswCalledEntity**

*Class* **BswCalledEntity**

*Aggregated by* [BswInternalBehavior.](#page-67-0)[entity](#page-68-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-76-2"></span>**[constr\_4016] [BswCalledEntity](#page-76-1) constraints** d

*Note* BSW module entity which is designed to be called from another BSW module or cluster.

*Base ARObject*, *[BswModuleEntity](#page-72-1)*, *[ExecutableEntity](#page-72-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

<span id="page-76-1"></span>**Table 6.6: BswCalledEntity**

[BswCalledEntity](#page-76-1) represents an "ordinary" function call for which the following con-

• [BswCalledEntity](#page-76-1).[implementedEntry](#page-73-0).[callType](#page-34-3) shall be 'regular' or

77 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[tion](#page-28-3)

straints apply:

'callback'

c*()*

• [BswCalledEntity](#page-76-1).[implementedEntry](#page-73-0).[executionContext](#page-34-4) is in general not restricted, but see [\[constr\\_4076\]](#page-57-3) for constraints on the server side of a Client-

*Note* BSW module entity, which is designed for control by the BSW Scheduler. It may for example implement a

**Table 6.7: BswSchedulableEntity**

[BswSchedulableEntity](#page-77-3) represents a scheduled function call for which the following

• [BswModuleEntity](#page-72-1).[implementedEntry](#page-73-0).[callType](#page-34-3) shall be 'scheduled'

*Base ARObject*, *[BswModuleEntity](#page-72-1)*, *[ExecutableEntity](#page-72-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

interruptSource [String](#page-329-2) 0..1 attr Allows a textual documentation of the intended interrupt

**Table 6.8: BswInterruptEntity**

<span id="page-77-7"></span>**[constr\_10273] Existence of attribute [BswInterruptEntity](#page-77-2).[interruptCat](#page-77-4)[egory](#page-77-4)** dFor each [BswInterruptEntity](#page-77-2), the attribute [interruptCategory](#page-77-4)

78 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

source.

<span id="page-77-5"></span><span id="page-77-2"></span>[BswInterruptCategory](#page-78-2) 0..1 attr Category of the interrupt

• [BswModuleEntity](#page-72-1).[implementedEntry](#page-73-0).[executionContext](#page-34-4) shall be

*Base ARObject*, *[BswModuleEntity](#page-72-1)*, *[ExecutableEntity](#page-72-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

Server communication.

<span id="page-77-0"></span>**6.2.5 BswSchedulableEntity**

*Class* **BswSchedulableEntity**

*Aggregated by* [BswInternalBehavior.](#page-67-0)[entity](#page-68-0)

constraints apply:

'task'

<span id="page-77-1"></span>**6.2.6 BswInterruptEntity**

*Class* **BswInterruptEntity**

*Aggregated by* [BswInternalBehavior.](#page-67-0)[entity](#page-68-0)

c*()*

<span id="page-77-4"></span>interrupt Category

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

<span id="page-77-6"></span>**[constr\_4017] [BswSchedulableEntity](#page-77-3) constraints** d

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* BSW module entity, which is designed to be triggered by an interrupt.

*Attribute Type Mult. Kind Note*

<span id="page-77-3"></span>so-called "main" function.

*Attribute Type Mult. Kind Note* – – – – –

c*()*

shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

<span id="page-78-4"></span>**[constr\_10274] Existence of attribute [BswInterruptEntity](#page-77-2).[interrupt-](#page-77-5)[Source](#page-77-5)** dFor each [BswInterruptEntity](#page-77-2), the attribute [interruptSource](#page-77-5) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

cat1 Cat1 interrupt routines are not controlled by the OS and are only allowed to make a very limited

cat2 Cat2 interrupt routines are controlled by the OS and they are allowed to make OS calls. The Bsw

InterruptEntity is implemented by the interrupt handler, which is called from the OS.

**Table 6.9: BswInterruptCategory**

[BswInterruptEntity](#page-77-2) represents an interrupt routine for which the following con-

• [BswInterruptEntity](#page-77-2).[implementedEntry](#page-73-0).[callType](#page-34-3) shall be 'inter-

• [BswInterruptEntity](#page-77-2).[implementedEntry](#page-73-0).[executionContext](#page-34-4) shall be 'interruptCat1' if and only if [BswInterruptEntity](#page-77-2).[interruptCate-](#page-77-4)

• [BswInterruptEntity](#page-77-2).[implementedEntry](#page-73-0).[executionContext](#page-34-4) shall be 'interruptCat2' if and only if [BswInterruptEntity](#page-77-2).[interruptCate-](#page-77-4)

By aggregation of [BswModuleCallPoint](#page-79-2)s a [BswModuleEntity](#page-72-1) defines how it uses

79 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[BswModuleEntry](#page-34-0)-s in order to call into other (or the same) BSW module.

<span id="page-78-2"></span>selection of OS calls to enable and disable all interrupts. The BswInterruptEntity is implemented by the interrupt service routine, which is directly called from the interrupt vector (not via the OS).

**[finished](#page-13-3)**.c*()*

**[finished](#page-13-3)**.c*()*

straints apply:

rupt'

<span id="page-78-1"></span>**6.3.1 Overview**

c*()*

[gory](#page-77-4) is 'Cat1'

[gory](#page-77-4) is 'Cat2'

<span id="page-78-0"></span>**6.3 BSW Module Call Point**

*Enumeration* **BswInterruptCategory**

*Literal Description*

*Note* Category of the interrupt service *Aggregated by* [BswInterruptEntity.](#page-77-2)[interruptCategory](#page-77-4)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

<span id="page-78-3"></span>**[constr\_4018] [BswInterruptEntity](#page-77-2) constraints** d

+calledEntry

+calledEntry

+calledEntry 0..1

0..1

\* ref The existence of this reference indicates that the call

DistinguishedPartitions.

point is used only in the context of the referred Bsw

0..1

Referrable

*Class BswModuleCallPoint* (abstract)

*Base ARObject*, *[Referrable](#page-322-1)*

<span id="page-79-0"></span>**6.3.2 Direct Call Points**

*[BSWMD\\_00047\)](#page-17-10)*

<span id="page-79-3"></span>context Limitation

*Aggregated by [BswModuleEntity](#page-72-1)*[.callPoint](#page-73-3)

[BswDistinguished](#page-120-0) [Partition](#page-120-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

directly or via the BSW Scheduler.

[SynchronousServerCallPoint](#page-81-3)

*Attribute Type Mult. Kind Note*

BswSynchronousServerCallPoint

BswDirectCallPoint

BswAsynchronousServerCallPoint

+asynchronousServerCallPoint 0..1

BswAsynchronousServerCallResultPoint

<span id="page-79-2"></span>**Figure 6.3: Details of BswModuleCallPoint**

*Note* Represents a point at which a BswModuleEntity handles a procedure call into a BswModuleEntry, either

*Subclasses* [BswAsynchronousServerCallPoint,](#page-82-1) [BswAsynchronousServerCallResultPoint,](#page-82-2) [BswDirectCallPoint,](#page-80-1) [Bsw](#page-81-3)

**Table 6.10: BswModuleCallPoint**

<span id="page-79-1"></span>**[TPS\_BSWMDT\_04018] Usage of [BswDirectCallPoint](#page-80-1)** dThe meta-class [BswDi](#page-80-1)[rectCallPoint](#page-80-1) aggregated in the role [callPoint](#page-73-3) in a [BswModuleEntity](#page-72-1) allows to declare which entry of another module (or the same module) is called in the code of the given [BswModuleEntity](#page-72-1) directly, i.e. not via the BSW Scheduler.c*[\(RS\\_-](#page-17-10)*

80 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswModuleCallPoint

AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable

Referrable

BswInterfaces:: BswModuleClientServerEntry

BswInterfaces::BswModuleEntry

+encapsulatedEntry 0..1

0..1 ref This indicates that the call point is located at the deepest

in the given order.

level inside one or more ExclusiveAreas that are nested

*Class* **BswDirectCallPoint**

<span id="page-80-1"></span>BSW Scheduler.

*Aggregated by [BswModuleEntity](#page-72-1)*[.callPoint](#page-73-3)

[Order](#page-86-0)

**[BSW module is finished](#page-13-3)**.c*()*

code fragment a call is actually invoked.

'regular' or 'callback'

calledFrom WithinExclusive

Area

[6.5.](#page-84-0)

call:

c*()*

configure the BSW Scheduler. *Base ARObject*, *[BswModuleCallPoint](#page-79-2)*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

<span id="page-80-0"></span>[ExclusiveAreaNesting](#page-86-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* Represents a concrete point in the code from where a BswModuleEntry is called directly, i.e. not via the

**Table 6.11: BswDirectCallPoint**

<span id="page-80-3"></span>**[constr\_10275] Existence of the reference in the role [BswDirectCall-](#page-80-1)[Point](#page-80-1).[calledEntry](#page-80-0)** dFor each [BswDirectCallPoint](#page-80-1), the reference in the role [calledEntry](#page-80-0) shall exist **[at the time when the configuration of the](#page-13-3)**

Note that this is not a mandatory information in order to be able to integrate a module, but it is a very important information if an integrator wants to analyze a call chain among several modules in order to setup a proper scheduling. It is further important to note that this attribute contains additional information in comparison to [BswMod](#page-28-3)[uleDescription](#page-28-3).[bswModuleDependency](#page-28-4), because the latter only denotes the dependencies between the module interfaces whereas [calledEntry](#page-80-0) shows from which

In addition, a [BswDirectCallPoint](#page-80-1) contains information about resource locking see

Of course, the execution context (like task, interrupt, etc.) is preserved during a direct

<span id="page-80-2"></span>**[constr\_4015] [calledEntry](#page-80-0) constraints for direct calls** dThe following holds if

• [BswModuleEntity](#page-72-1).[callPoint](#page-73-3).[calledEntry](#page-80-0).[executionContext](#page-34-4) shall be identical to [BswModuleEntity](#page-72-1).[implementedEntry](#page-73-0).[executionContext](#page-34-4)

• [BswModuleEntity](#page-72-1).[callPoint](#page-73-3).[calledEntry](#page-80-0).[callType](#page-34-3) shall have the value

81 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[callPoint](#page-73-3) is aggregated as an instance of [BswDirectCallPoint](#page-80-1):

calledEntry [BswModuleEntry](#page-34-0) 0..1 ref The BswModuleEntry called at this point.

This information can be used to analyze call tree and resource locking scenarios. It is not needed to

<span id="page-81-1"></span>**[TPS\_BSWMDT\_04102] Usage of [BswSynchronousServerCallPoint](#page-81-3)** dThe meta-class [BswSynchronousServerCallPoint](#page-81-3) aggregated in the role [callPoint](#page-73-3) in a [BswModuleEntity](#page-72-1) allows to declare which entry of another module (or the same module) is called synchronously in the code of the client-side [BswModuleEntity](#page-72-1) via

The intended use case is inter-partition or inter-core communication.[1](#page-81-4) Note that it is a valid use case for a given [BswInternalBehavior](#page-67-0) to have two different [BswMod](#page-72-1)[uleEntity](#page-72-1)-s which eventually run on different partitions and/or processor cores.c

<span id="page-81-3"></span>0..1 ref The entry to be called.

**Table 6.12: BswSynchronousServerCallPoint**

<span id="page-81-6"></span>**[constr\_10276] Existence of the reference in the role [BswSynchronousServer-](#page-81-3)[CallPoint](#page-81-3).[calledEntry](#page-81-5)** dFor each [BswSynchronousServerCallPoint](#page-81-3), the reference in the role [calledEntry](#page-81-5) shall exist **[at the time when the configu-](#page-13-3)**

In the same way as a [BswDirectCallPoint](#page-80-1) also a [BswSynchronousServer-](#page-81-3)

<span id="page-81-2"></span>**[TPS\_BSWMDT\_04104] Usage of [BswAsynchronousServerCallPoint](#page-82-1)** dThe meta-class [BswAsynchronousServerCallPoint](#page-82-1) aggregated in the role [call-](#page-73-3)[Point](#page-73-3) in a [BswModuleEntity](#page-72-1) allows to declare which entry of another module (or the same module) is called asynchronously in the code of the client-side [BswMod-](#page-72-1)

The intended use case is inter-partition or inter-core communication. Note that it is a valid use case for a given [BswInternalBehavior](#page-67-0) to have two different [BswMod](#page-72-1)[uleEntity](#page-72-1)-s which eventually run on different partitions and/or processor cores.c

<span id="page-81-4"></span><sup>1</sup>This does not exclude configurations where client and server are executed in the same partition

82 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

in the given order.

0..1 ref This indicates that the call point is located at the deepest

level inside one or more ExclusiveAreas that are nested

<span id="page-81-0"></span>**6.3.3 Client-Server Call Points**

*Class* **BswSynchronousServerCallPoint**

*Aggregated by [BswModuleEntity](#page-72-1)*[.callPoint](#page-73-3)

<span id="page-81-5"></span>calledEntry [BswModuleClientServer](#page-55-2) [Entry](#page-55-2)

[Order](#page-86-0)

[uleEntity](#page-72-1) via the BSW Scheduler.

within the limits defined by [contextLimitation](#page-79-3).

*[\(RS\\_BSWMD\\_00066\)](#page-18-5)*

*Base ARObject*, *[BswModuleCallPoint](#page-79-2)*, *[Referrable](#page-322-1)*

[ExclusiveAreaNesting](#page-86-0)

*Attribute Type Mult. Kind Note*

**[ration of the BSW module is finished](#page-13-3)**.c*()*

[CallPoint](#page-81-3) contains information about resource locking see [6.5.](#page-84-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* Represents a synchronous procedure call point via the BSW Scheduler.

the BSW Scheduler.

*[\(RS\\_BSWMD\\_00066\)](#page-18-5)*

calledFrom WithinExclusive

Area

*Class* **BswAsynchronousServerCallPoint**

*Aggregated by [BswModuleEntity](#page-72-1)*[.callPoint](#page-73-3)

<span id="page-82-3"></span>calledEntry [BswModuleClientServer](#page-55-2) [Entry](#page-55-2)

[CallPoint](#page-82-1).c*[\(RS\\_BSWMD\\_00066\)](#page-18-5)*

*Aggregated by [BswModuleEntity](#page-72-1)*[.callPoint](#page-73-3)

and/or by other kind of [BswEvent](#page-90-0)s.

= True.

asynchronous ServerCallPoint

*Class* **BswAsynchronousServerCallResultPoint**

*Base ARObject*, *[BswModuleCallPoint](#page-79-2)*, *[Referrable](#page-322-1)*

<span id="page-82-4"></span>[BswAsynchronous](#page-82-1) [ServerCallPoint](#page-82-1)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

retrieved from the BSW Scheduler.

*Attribute Type Mult. Kind Note*

**[ration of the BSW module is finished](#page-13-3)**.c*()*

*Base ARObject*, *[BswModuleCallPoint](#page-79-2)*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

**[ration of the BSW module is finished](#page-13-3)**.c*()*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* Represents an asynchronous procedure call point via the BSW Scheduler.

<span id="page-82-1"></span>0..1 ref The entry to be called.

**Table 6.13: BswAsynchronousServerCallPoint**

<span id="page-82-6"></span>**[constr\_10277] Existence of the reference in the role [BswAsynchronousServer-](#page-82-1)[CallPoint](#page-82-1).[calledEntry](#page-82-3)** dFor each [BswAsynchronousServerCallPoint](#page-82-1), the reference in the role [calledEntry](#page-82-3) shall exist **[at the time when the configu-](#page-13-3)**

<span id="page-82-0"></span>**[TPS\_BSWMDT\_04105] Usage of [BswAsynchronousServerCallResultPoint](#page-82-2)** dThe meta-class [BswAsynchronousServerCallResultPoint](#page-82-2) aggregated in the role [callPoint](#page-73-3) in a [BswModuleEntity](#page-72-1) indicates that the client-side [BswMod](#page-72-1)[uleEntity](#page-72-1) has the possibility to retrieve the results (return value and arguments) of a former asynchronous call done via the associated [BswAsynchronousServer-](#page-82-1)

*Note* The callback point for an BswAsynchronousServerCallPoint i.e. the point at which the result can be

**Table 6.14: BswAsynchronousServerCallResultPoint**

<span id="page-82-7"></span>**[constr\_10278] Existence of the reference in the role [BswAsynchronousServer-](#page-82-2)[CallResultPoint](#page-82-2).[asynchronousServerCallPoint](#page-82-4)** dFor each [BswAsyn](#page-82-2)[chronousServerCallResultPoint](#page-82-2), the reference in the role [asyn](#page-82-4)[chronousServerCallPoint](#page-82-4) shall exist **[at the time when the configu-](#page-13-3)**

Note that the [BswModuleEntity](#page-72-1) that retrieves such a result may be scheduled in different ways: It may be started via a [BswAsynchronousServerCallReturnsEvent](#page-100-1)

• The [BswModuleClientServerEntry](#page-55-2) aggregated as [calledEntry](#page-81-5) in a [BswSynchronousServerCallPoint](#page-81-3) shall have the attribute [isSynchronous](#page-55-5)

83 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-82-5"></span>**[constr\_4079] [calledEntry](#page-81-5) constraints for client-server calls** d

<span id="page-82-2"></span>0..1 ref The call point invoking the call to which the result belongs.

• The [BswModuleClientServerEntry](#page-55-2) aggregated as [calledEntry](#page-82-3) in a [BswAsynchronousServerCallPoint](#page-82-1) shall have the attribute [isSyn-](#page-55-5)

By aggregation of meta-class [BswVariableAccess](#page-83-1) a [BswModuleEntity](#page-72-1) defines how it accesses data for (potential) inter-partition communication with another (or the

> +providedData 0..\*

+requiredData 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-83-1"></span>**Figure 6.4: Usage of BswVariableAccess**

*Note* The presence of a BswVariableAccess implies that a BswModuleEntity needs access to a VariableData

[VariableDataPrototype](#page-109-0) 0..1 ref The data accessed via the BSW Scheduler.

**Table 6.15: BswVariableAccess**

84 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The kind of access is specified by the role in which the class is used.

«atpVariation,atpSplitable»

+dataReceivePoint

+dataSendPoint

0..\*

0..\*

[chronous](#page-55-5) = false.

same) BSW module.

<span id="page-83-0"></span>**6.4 BSW Sender-Receiver Data Access**

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

ExecutableEntity

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Aggregated by [BswModuleEntity](#page-72-1)*[.dataReceivePoint,](#page-73-5) *[BswModuleEntity](#page-72-1)*[.dataSendPoint](#page-73-4)

Prototype via the BSW Scheduler.

*Attribute Type Mult. Kind Note*

[BswDistinguished](#page-120-0) [Partition](#page-120-0)

InternalBehavior

BswModuleEntity

BswInternalBehavior

«atpVariation,atpSplitable» +entity 0..\*

+internalBehavior 0..\*

*Class* **BswVariableAccess**

*Base ARObject*, *[Referrable](#page-322-1)*

<span id="page-83-2"></span>accessed Variable

<span id="page-83-3"></span>context Limitation «atpSplitable»

BswModuleDescription

c*()*

AUTOSAR CP R22-11

Referrable

AutosarDataPrototype

BswVariableAccess

\* ref The existence of this reference indicates that the variable

BswDistinguishedPartitions.

is received resp. sent only in the context of the referred

VariableDataPrototype

+accessedVariable 0..1

<span id="page-84-6"></span>**[constr\_10279] Existence of the reference in the role [BswVariableAccess](#page-83-1).[ac](#page-83-2)[cessedVariable](#page-83-2)** dFor each [BswVariableAccess](#page-83-1), the reference in the role [ac](#page-83-2)[cessedVariable](#page-83-2) shall exist **[at the time when the configuration of the](#page-13-3)**

<span id="page-84-2"></span>**[TPS\_BSWMDT\_04106] [BswModuleEntity](#page-72-1) attributes for sender-receiver data exchange** dThe attributes [BswModuleEntity](#page-72-1).[dataSendPoint](#page-73-4) and [BswModuleEn](#page-72-1)[tity](#page-72-1).[dataReceivePoint](#page-73-5) specify, that this [BswModuleEntity](#page-72-1) has access to the BSW Scheduler in order to send resp. receive the data declared in the referred [Vari](#page-109-0)[ableDataPrototype](#page-109-0). This is targeted at inter-partition and/or multicore communica-

<span id="page-84-1"></span>**[TPS\_BSWMDT\_04073] Exclusive area in BSW** dThe meta-class [ExclusiveArea](#page-84-3) (including the associations from [ExecutableEntity](#page-72-0)) is not specific for the Basic Software, is is imported from the CommonStructure package of the meta-model and

<span id="page-84-3"></span>**Table 6.16: ExclusiveArea**

For certain implementations of the [ExclusiveArea](#page-84-3) mechanisms it is advantageous if each [BswModuleEntity](#page-72-1) uses a distinct set of enter and exit APIs. This distinct set of APIs support [ExclusiveArea](#page-84-3) implementations where for the highest prior [RunnableEntity](#page-325-0)(s) the lock is omitted. This is possible when the highest prior [BswModuleEntity](#page-72-1)(s) cannot get interrupted by [BswModuleEntity](#page-72-1)s scheduled with lower priority in any circumstance. To support this kind of implementations the software component description has to state that it requests APIs individually for each [BswMod](#page-72-1)[uleEntity](#page-72-1) accessing an [ExclusiveArea](#page-84-3) with the canEnterExclusiveArea manner.

<span id="page-84-4"></span>5

<span id="page-84-5"></span><sup>2</sup>This does not exclude configurations where sender and receiver are executed in the same partition

85 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[BSW module is finished](#page-13-3)**.c*()*

<span id="page-84-0"></span>**6.5 BSW Exclusive Areas**

*Class* **ExclusiveArea**

is defined as follows:c*[\(RS\\_BSWMD\\_00060\)](#page-18-7)*

*Aggregated by [InternalBehavior](#page-66-0)*[.exclusiveArea](#page-66-1)

*Class* **BswExclusiveAreaPolicy**

*Base ARObject*, *BswApiOptions*

within the limits defined by [contextLimitation](#page-83-3).

c*[\(RS\\_BSWMD\\_00067\)](#page-18-6)*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* The ExclusiveArea for which the BSW Scheduler using this policy.

*Attribute Type Mult. Kind Note* – – – – –

*Note* Prevents an executable entity running in the area from being preempted.

tion scenarios.[2](#page-84-5)

of Enter and Exit APIs for the whole BSW module is requested from the SchM or if the set of Enter and Exit APIs is expected per BswModuleEntity. The default value

4

<span id="page-85-4"></span>apiPrinciple [ApiPrincipleEnum](#page-85-2) 0..1 attr Specifies for this ExclusiveArea if either one common set

<span id="page-85-3"></span>exclusiveArea [ExclusiveArea](#page-84-3) 0..1 ref The ExclusiveArea for which the BSW Scheduler using

<span id="page-85-2"></span>**Table 6.17: BswExclusiveAreaPolicy**

<span id="page-85-5"></span>**[constr\_10280] Existence of the reference in the role [BswExclusiveAreaPol](#page-84-4)[icy](#page-84-4).[exclusiveArea](#page-85-3)** dFor each [BswExclusiveAreaPolicy](#page-84-4), the reference in the role [exclusiveArea](#page-85-3) shall exist **[at the time when the configuration of](#page-13-3)**

is "common".

this policy.

*Class* **BswExclusiveAreaPolicy**

*Aggregated by* [BswInternalBehavior.](#page-67-0)[exclusiveAreaPolicy](#page-68-1)

**[the BSW module is finished](#page-13-3)**.c*()*

Module

executed in the highest prior context.

[tity](#page-72-1).c*[\(RS\\_BSWMD\\_00064\)](#page-18-8)*

priority context can be left empty.

[siveArea](#page-84-3) [\[constr\\_4097\]](#page-86-1) applies.

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Note* This enumeration represents the ability to control the granularity of API generation. *Aggregated by* [BswExclusiveAreaPolicy](#page-84-4)[.apiPrinciple,](#page-85-4) SwcExclusiveAreaPolicy.apiPrinciple

common The Rte or SchM API is provided for the whole software component / BSW Module

perExecutable The Rte or SchM API is provided for a specific ExecutableEntity of a software component / BSW

**Table 6.18: ApiPrincipleEnum**

<span id="page-85-0"></span>**[TPS\_BSWMDT\_04154] [ExclusiveArea](#page-84-3) is entered and exit by common set of API** dIf the [BswExclusiveAreaPolicy](#page-84-4).[apiPrinciple](#page-85-4) is set to "common" the SchM provides one sets of enter and exit APIs for the whole BSW module.c*[\(RS\\_-](#page-18-8)*

In this case the same enter and exit code is executed by all affected [BswModuleEn](#page-72-1)[tity](#page-72-1)s and there is no way to have a special treatment for the [BswModuleEntity](#page-72-1)s

<span id="page-85-1"></span>**[TPS\_BSWMDT\_04155] [ExclusiveArea](#page-84-3) is entered and exit by individual set of API** dIf the [BswExclusiveAreaPolicy](#page-84-4).[apiPrinciple](#page-85-4) is set to "perExecutable" the SchM provides individual sets of enter and exit APIs for each affected [BswModuleEn-](#page-72-1)

In this case enter and exit code for the [BswModuleEntity](#page-72-1) executed in the highest

To avoid contradicting settings of [BswExclusiveAreaPolicy](#page-84-4)s for one [Exclu-](#page-84-3)

86 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Enumeration* **ApiPrincipleEnum**

*Literal Description*

*[BSWMD\\_00064\)](#page-18-8)*

*Attribute Type Mult. Kind Note*

ExclusiveAreaNestingOrder

0..\*

+calledFromWithinExclusiveArea

+exclusiveAreaNestingOrder

BswDirectCallPoint

Areas can be used in terms of the nesting order.

BswSynchronousServerCallPoint

<span id="page-86-1"></span>**[constr\_4097] Limitation on the number of [BswExclusiveAreaPolicy](#page-84-4)s** dAn [Ex](#page-84-3)[clusiveArea](#page-84-3) can only be referenced by at most one [BswExclusiveAreaPolicy](#page-84-4).c

Identifiable

+exclusiveAreaNestingOrder

+exclusiveArea 0..\* {ordered}

0..\*

Identifiable

«atpVariation,atpSplitable» +runsInside 0..\*

ExclusiveArea

«atpVariation,atpSplitable»

ExecutableEntity

«atpVariation,atpSplitable» +callPoint 0..\*

> Referrable BswModuleCallPoint

<span id="page-86-2"></span>**Figure 6.5: Details of defining [ExclusiveArea](#page-84-3)s in BSWMDT**

In addition to defining that a [BswModuleEntity](#page-72-1) can enter an exclusive area or completely runs in an exclusive area, it is possible to define possible nesting orders of exclusive areas. Furthermore one can define at which level of a nesting order function calls are invoked from the [BswModuleEntity](#page-72-1). The information on nesting orders can

*Note* This meta-class represents the ability to define a nesting order of ExclusiveAreas. A nesting order (that

**Table 6.19: ExclusiveAreaNestingOrder**

87 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-86-0"></span>may occur in the executable code) is formally defined to be able to analyze the resource locking behavior.

[ExclusiveArea](#page-84-3) \* ref This represents a specific scenario of how Exclusive

be used to analyze the call tree with respect to resource locking scenarios.

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

Figure [6.5](#page-86-2) shows the detailed meta-model of exclusive areas in BSW.

«atpVariation,atpSplitable» +canEnter 0..\*

> +entity 0..\*

+exclusiveArea 0..\*

BswInternalBehavior BswModuleEntity

«atpVariation,atpSplitable»

*Class* **ExclusiveAreaNestingOrder**

*Aggregated by [InternalBehavior](#page-66-0)*[.exclusiveAreaNestingOrder](#page-66-2) *Attribute Type Mult. Kind Note*

*Base ARObject*, *[Referrable](#page-322-1)*

exclusiveArea (ordered)

«atpVariation,atpSplitable»

*()*

AtpStructureElement InternalBehavior

AUTOSAR CP R22-11

Referrable

0..1

+calledFromWithinExclusiveArea

0..1

<span id="page-87-2"></span>**[TPS\_BSWMDT\_04081] [ExclusiveAreaNestingOrder](#page-86-0)** dThe optional [Exclu](#page-86-0)[siveAreaNestingOrder](#page-86-0)s shall (if used at all) describe possible nesting orders (including single [ExclusiveArea](#page-84-3)s) which can occur in the [BswModuleEntity](#page-72-1). Each possible locking situation requires its own [ExclusiveAreaNestingOrder](#page-86-0).c*[\(RS\\_-](#page-18-8)*

<span id="page-87-3"></span>**[TPS\_BSWMDT\_04082] Indicate that the locking behavior is fully described for [BswModuleEntity](#page-72-1)** dAll [ExclusiveArea](#page-84-3)s which are configured in the [Internal-](#page-66-0)[Behavior](#page-66-0) should be referenced by an [ExclusiveAreaNestingOrder](#page-86-0) to indicate that the locking behavior is fully described for the corresponding [BswModuleEntity](#page-72-1)-

<span id="page-87-4"></span>**[TPS\_BSWMDT\_04083] Locking behavior is not described for [BswModuleEn](#page-72-1)[tity](#page-72-1)-s** dIf [ExclusiveArea](#page-84-3)s are not referenced by any [ExclusiveAreaNestin](#page-86-0)[gOrder](#page-86-0) (this is the default scenario), this means that the locking behavior is not described for the corresponding [BswModuleEntity](#page-72-1)-s and the provided information might be incomplete and cannot be used for a global offline analysis of locking behav-

<span id="page-87-5"></span>**[TPS\_BSWMDT\_04084] Relation of [BswModuleCallPoint](#page-79-2) to [ExclusiveAre](#page-86-0)[aNestingOrder](#page-86-0)** dIn case other [BswModuleEntity](#page-72-1)s are called from within the [BswModuleEntity](#page-72-1) the [ExclusiveAreaNestingOrder](#page-86-0) can then be referenced by one or several [BswModuleCallPoint](#page-79-2)s to specify the calling environment of the in-

<span id="page-87-1"></span>**[TPS\_BSWMDT\_04020] Usage of [BswSchedulerNamePrefix](#page-88-3)** dThe Basic Software Scheduler API defines several generated artifacts (macro code and header file names) containing a so-called **module prefix**. This is by default derived from the attribute

However in order to allow a more fine granular definition of these artifacts, it is possible to specify own prefixes within a [BswInternalBehavior](#page-67-0) and assign them individually to each [BswSchedulableEntity](#page-77-3). Such an assignment will supersede the prefix given by [BswModuleDescription](#page-28-3).[shortName](#page-322-0). This is especially useful if the BSWMD in questions represents a cluster of several other modules.c*[\(RS\\_BSWMD\\_-](#page-16-8)*

Note that this prefix cannot be used to modify any names visible in the module's interface to other modules, namely module abbreviations being part of [BswModuleEntry](#page-34-0)[.](#page-322-0)

Figure [6.6](#page-88-4) and the following class table show how the meta-class [BswScheduler-](#page-88-3)[NamePrefix](#page-88-3) is placed in the meta-model. Refer to [\[13\]](#page-10-12) for the details how this infor-

88 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

voked function with regard to [ExclusiveArea](#page-84-3)s.c*[\(RS\\_BSWMD\\_00064\)](#page-18-8)*

*[BSWMD\\_00064\)](#page-18-8)*

s.c*[\(RS\\_BSWMD\\_00064\)](#page-18-8)*

ior.c*[\(RS\\_BSWMD\\_00064\)](#page-18-8)*

<span id="page-87-0"></span>**6.6 BSW Scheduler Name Prefix**

[BswModuleDescription](#page-28-3).[shortName](#page-322-0).

[shortName](#page-322-0) cannot be superseded by it.

mation is used by the RTE generator.

*[00014,](#page-16-8) [RS\\_BSWMD\\_00030\)](#page-16-10)*

case) either a complete replacement or a prefix.

+entity 0..\*

ImplementationProps BswSchedulerNamePrefix

+schedulerNamePrefix 0..1

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

0..\*

<span id="page-88-4"></span><span id="page-88-3"></span>**Figure 6.6: Name Prefix for BSW Scheduler artifacts**

*Note* A prefix to be used in names of generated code artifacts which make up the interface of a BSW module

<span id="page-88-5"></span>**Table 6.20: BswSchedulerNamePrefix**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete replacement or a

*Subclasses* [BswSchedulerNamePrefix,](#page-88-3) [ExecutableEntityActivationReason,](#page-309-1) [SectionNamePrefix,](#page-149-1) SymbolProps,

symbol CIdentifier 0..1 attr The symbol to be used as (depending on the concrete

**Table 6.21: ImplementationProps**

<span id="page-88-2"></span>**[TPS\_BSWMDT\_04021] Usage of [BswEvent](#page-90-0)** dThe abstract class [BswEvent](#page-90-0) is used as base class for all kinds of events which can start a [BswModuleEntity](#page-72-1) (which means it does not include direct function calls that are not visible to the BSW Scheduler).c*[\(RS\\_BSWMD\\_00053,](#page-17-11) [RS\\_BSWMD\\_00054,](#page-17-5) [RS\\_BSWMD\\_00057\)](#page-18-3)* Figure [6.7](#page-89-0) gives an overview on these events and their association to the different kinds of

89 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+schedulerNamePrefix

ExecutableEntity BswModuleEntity

InternalBehavior BswInternalBehavior

*Class* **BswSchedulerNamePrefix**

to the BswScheduler. *Base ARObject*, *[ImplementationProps](#page-88-5)*, *[Referrable](#page-322-1) Aggregated by* [BswInternalBehavior.](#page-67-0)[schedulerNamePrefix](#page-70-0)

*Class ImplementationProps* (abstract)

SymbolicNameProps

*Base ARObject*, *[Referrable](#page-322-1)*

<span id="page-88-0"></span>**6.7 BSW Event**

[BswModuleEntity](#page-72-1).

<span id="page-88-1"></span>**6.7.1 Overview**

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

prefix when generating code artifacts.

*Attribute Type Mult. Kind Note*

ExecutableEntity

InternalBehavior

BswModuleEntity

«atpVariation,atpSplitable» +entity 0..\*

BswCalledEntity

AbstractEvent

BswOperationInvokedEvent

BswTimingEvent

BswInternalTriggerOccurredEvent

BswExternalTriggerOccurredEvent

BswBackgroundEvent

BswModeSwitchEvent + activation: ModeActivationKind [0..1]

BswModeSwitchedAckEvent

BswDataReceivedEvent

BswModeManagerErrorEvent

BswAsynchronousServerCallReturnsEvent

<span id="page-89-0"></span>BswOsTaskExecutionEvent

**Figure 6.7: Overview on [BswEvent](#page-90-0)s**

90 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+ period: TimeValue [0..1]

BswInternalBehavior

+startsOnEvent

0..1

BswEvent

«atpVariation,atpSplitable» +event 0..\*

BswScheduleEvent

AUTOSAR CP R22-11

BswSchedulableEntity

\* ref The existence of this reference indicates that the usage of

DistinguishedPartitions.

**Stereotypes:** atpSplitable

DescriptionInstanceRef

the event is limited to the context of the referred Bsw

**Tags:**atp.Splitkey=disabledInMode.contextMode DeclarationGroup, disabledInMode.targetMode **InstanceRef implemented by:**ModeInBswModule

*Class BswEvent* (abstract)

*Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

<span id="page-90-3"></span>[BswDistinguished](#page-120-0) [Partition](#page-120-0)

*Class BswScheduleEvent* (abstract)

*Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

a [BswSchedulableEntity](#page-77-3).c*()*

only refer to a [BswCalledEntity](#page-76-1).c*()*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* BswEvent that is able to start a BswSchedulabeEntity.

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-90-4"></span>context Limitation

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Subclasses* [BswOperationInvokedEvent,](#page-99-0) *[BswScheduleEvent](#page-90-1)*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *AbstractEvent*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Note* Base class of various kinds of events which are used to trigger a BswModuleEntity of this BSW module or

intended as an input to configure the required API of the BSW Scheduler.

disabledInMode [ModeDeclaration](#page-45-1) \* iref The modes, in which this event is disabled.

<span id="page-90-2"></span>startsOnEvent [BswModuleEntity](#page-72-1) 0..1 ref The entity which is started by the event.

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-90-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

<span id="page-90-1"></span>**Table 6.22: BswEvent**

<span id="page-90-7"></span>**[constr\_10328] Existence of the reference in the role [BswEvent](#page-90-0).[startsOnEvent](#page-90-2)** dFor each [BswEvent](#page-90-0), the reference in the role [startsOnEvent](#page-90-2) shall exist **[at the](#page-13-3)**

**[time when the configuration of the BSW module is finished](#page-13-3)**.c*()*

*Subclasses* [BswAsynchronousServerCallReturnsEvent,](#page-100-1) [BswBackgroundEvent,](#page-91-2) [BswDataReceivedEvent,](#page-101-1) [Bsw](#page-93-1)

**Table 6.23: BswScheduleEvent**

<span id="page-90-5"></span>**[constr\_1275] Applicability of reference [startsOnEvent](#page-90-2) for [BswSched](#page-90-1)[uleEvent](#page-90-1)** dThe reference [BswScheduleEvent](#page-90-1).[startsOnEvent](#page-90-2) shall only refer to

<span id="page-90-6"></span>**[constr\_1276] Applicability of reference [startsOnEvent](#page-90-2) for [BswOperationIn](#page-99-0)[vokedEvent](#page-99-0)** dThe reference [BswOperationInvokedEvent](#page-99-0).[startsOnEvent](#page-90-2) shall

91 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[ExternalTriggerOccurredEvent,](#page-93-1) [BswInternalTriggerOccurredEvent,](#page-93-2) [BswModeManagerErrorEvent,](#page-97-0) [Bsw](#page-96-0) [ModeSwitchEvent,](#page-96-0) [BswModeSwitchedAckEvent,](#page-97-1) [BswOsTaskExecutionEvent,](#page-91-3) [BswTimingEvent](#page-91-4)

<span id="page-90-0"></span>cluster. The event is local to the BSW module or cluster. The short name of the meta-class instance is

<span id="page-91-0"></span>**6.7.2 Timing and Background Events**

*Class* **BswTimingEvent**

greater than 0.c*()*

*Class* **BswBackgroundEvent**

*[Referrable](#page-322-1) Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

*Class* **BswOsTaskExecutionEvent**

*[Referrable](#page-322-1) Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

resp. OS without external sources.c*[\(RS\\_BSWMD\\_00053\)](#page-17-11)*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

**[figuration of the BSW module is finished](#page-13-3)**.c*()*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

which have to react on task executions.

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note* – – – – –

*Note* A recurring BswEvent driven by a time period.

*Attribute Type Mult. Kind Note*

*[Referrable](#page-322-1) Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

<span id="page-91-1"></span>**[TPS\_BSWMDT\_04022] Timing and background events for BSW** dA [BswTimingEvent](#page-91-4) and [BswBackgroundEvent](#page-91-2) are directly driven by the Scheduler

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-90-0)*, *[BswScheduleEvent](#page-90-1)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

<span id="page-91-5"></span>period [TimeValue](#page-343-2) 0..1 attr Requirement for the time period (in seconds) by which

<span id="page-91-4"></span>**Table 6.24: BswTimingEvent**

<span id="page-91-7"></span>**[constr\_10281] Existence of attribute [BswTimingEvent](#page-91-4).[period](#page-91-5)** dFor each [BswTimingEvent](#page-91-4), the attribute [period](#page-91-5) shall exist **[at the time when the con-](#page-13-3)**

<span id="page-91-6"></span>**[constr\_4043] Period of [BswTimingEvent](#page-91-4)** d[BswTimingEvent](#page-91-4).[period](#page-91-5) shall be

*Note* A recurring BswEvent which is used to perform background activities. It is similar to a BswTimingEvent

<span id="page-91-3"></span>**Table 6.25: BswBackgroundEvent**

*Note* This BswEvent is supposed to execute BswSchedulableEntitys which have to react on the execution of

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-90-0)*, *[BswScheduleEvent](#page-90-1)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

**Table 6.26: BswOsTaskExecutionEvent**

92 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

specific OsTasks. Therefore, this event is unconditionally raised whenever the OsTask on which it is mapped is executed. The main use case for this event is scheduling of Runnables of Complex Drivers

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-90-0)*, *[BswScheduleEvent](#page-90-1)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

<span id="page-91-2"></span>but has no fixed time period and is activated only with low priority.

this event is triggered.

AbstractEvent

BswExternalTriggerOccurredEvent

BswSchedulableEntity

BswModuleEntity

Trigger + swImplPolicy: SwImplPolicyEnum [0..1]

ExecutableEntity

+trigger 0..1

AtpStructureElement Identifiable

BswEvent

+startsOnEvent 0..1

BswScheduleEvent

BswInternalTriggerOccurredEvent

**Figure 6.8: Details on BSW Trigger Events**

93 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+event 0..\*

Figure [6.8](#page-92-3) and the following tables give a more detailed picture on the events driven by

Note the difference in the activation of internally triggered events and timing events:

*[00053,](#page-17-11) [RS\\_BSWMD\\_00057\)](#page-18-3)* Further information can be found in [\[13\]](#page-10-12).

[uleDescription](#page-28-3).[requiredTrigger](#page-31-1) for the same module.c*()*

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription

BswInternalBehavior

«atpSplitable»

+internalBehavior 0..\*

BswInternalTriggeringPoint + swImplPolicy: SwImplPolicyEnum [0..1]

+internalTriggeringPoint 0..\*

InternalBehavior

Identifiable

«atpVariation,atpSplitable»

<span id="page-92-1"></span>**[TPS\_BSWMDT\_04023] Internal trigger and timing events for BSW** dA [BswMod](#page-72-1)[uleEntity](#page-72-1) can trigger a [BswInternalTriggerOccurredEvent](#page-93-2) (of the same module) with the help of an API generated by the BSW Scheduler, whereas a [BswTimingEvent](#page-91-4) is triggered by the BswScheduler via the OS timer.c*[\(RS\\_BSWMD\\_-](#page-17-11)*

<span id="page-92-2"></span>**[TPS\_BSWMDT\_04024] External trigger event for BSW** dThe [BswExternalTrig](#page-93-1)[gerOccurredEvent](#page-93-1) specifies the fact that the event is raised in response to a trigger issued by another BSW module. This can for example be used to communicate ECU-external events, like wakeup-events or crank-shaft-events directly between BSW

<span id="page-92-4"></span>**[constr\_4023] External trigger shall belong to the interface** dA [BswExternal-](#page-93-1)[TriggerOccurredEvent](#page-93-1) shall refer to a [Trigger](#page-47-2) that is declared via [BswMod-](#page-28-3)

+requiredTrigger

0..\*

+entity 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-92-3"></span>+eventSource 0..1

+activationPoint 0..\*

<span id="page-92-0"></span>**6.7.3 Trigger Events**

internal or external triggers.

modules.c*[\(RS\\_BSWMD\\_00057\)](#page-18-3)*

<span id="page-93-0"></span>queued processing of the internal trigger event.

*Class* **BswInternalTriggeringPoint**

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Aggregated by* [BswInternalBehavior.](#page-67-0)[internalTriggeringPoint](#page-68-3)

an attribute to define its queuing behavior:

*Class* **BswInternalTriggerOccurredEvent**

*[Referrable](#page-322-1) Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

*Class* **BswExternalTriggerOccurredEvent**

*[Referrable](#page-322-1) Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

<span id="page-93-4"></span>eventSource [BswInternalTriggering](#page-93-0) [Point](#page-93-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

**[figuration of the BSW module is finished](#page-13-3)**.c*()*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mult. Kind Note*

*Note* A BswEvent resulting from a trigger released by another module or cluster.

*Attribute Type Mult. Kind Note*

a queue).c*()*

*Attribute Type Mult. Kind Note*

*Note* Represents the activation point for one or more BswInternalTriggerOccurredEvents.

<span id="page-93-3"></span>swImplPolicy [SwImplPolicyEnum](#page-335-0) 0..1 attr This attribute, when set to value queued, specifies a

**Table 6.27: BswInternalTriggeringPoint**

In a similar way as for external triggers, the [BswInternalTriggeringPoint](#page-93-0) can set

<span id="page-93-6"></span>**[constr\_4065] Allowed values of [BswInternalTriggeringPoint](#page-93-0).[swImplPol](#page-93-3)[icy](#page-93-3)** dThe **only** allowed values for the attribute [BswInternalTriggeringPoint](#page-93-0)[.](#page-93-3) [swImplPolicy](#page-93-3) are either STANDARD (in which case the internal trigger processing does not use a queue) or QUEUED (in which case the internal trigger processing uses

*Note* A BswEvent, which can happen sporadically. The event is activated by explicit calls from the module to

**Table 6.28: BswInternalTriggerOccurredEvent**

<span id="page-93-7"></span>**[constr\_10282] Existence of the reference in the role [BswInternalTriggerOc](#page-93-2)[curredEvent](#page-93-2).[eventSource](#page-93-4)** dFor each [BswInternalTriggerOccurredEvent](#page-93-2), the reference in the role [eventSource](#page-93-4) shall exist **[at the time when the con-](#page-13-3)**

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-90-0)*, *[BswScheduleEvent](#page-90-1)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

<span id="page-93-5"></span>trigger [Trigger](#page-47-2) 0..1 ref The trigger associated with this event. The trigger is

**Table 6.29: BswExternalTriggerOccurredEvent**

94 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-90-0)*, *[BswScheduleEvent](#page-90-1)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

the BSW Scheduler. The main purpose for such an event is to cause a context switch, e.g. from an ISR context into a task context. Activation and switching are handled within the same module or cluster only.

<span id="page-93-2"></span>0..1 ref The activation point is the source of this event.

<span id="page-93-1"></span>external to this module.

<span id="page-94-4"></span>**[constr\_10283] Existence of the reference in the role [BswExternalTriggerOc](#page-93-1)[curredEvent](#page-93-1).[trigger](#page-93-5)** dFor each [BswExternalTriggerOccurredEvent](#page-93-1), the reference in the role [trigger](#page-93-5) shall exist **[at the time when the configura-](#page-13-3)**

In addition to these mechanisms, external events can directly trigger a [BswInter](#page-77-2)[ruptEntity](#page-77-2) by the means of an interrupt. This situation is not part of the event model,

Figure [6.9](#page-96-1) and the following tables give a more detailed picture on the events and

Mode switches can influence the activation of [BswEvent](#page-90-0)s by different mechanisms:

• Via the optional attribute [disabledInMode](#page-90-3) a [BswEvent](#page-90-0) can specify, that it has

• A special kind of event, the [BswModeSwitchEvent](#page-96-0) can be used to start a

• At the sender side of a mode switch (i.e. in the module managing the mode group), a [BswModeSwitchedAckEvent](#page-97-1) can be used to start a [BswModuleEn-](#page-72-1)

• At the sender side of a mode switch (i.e. in the module managing the mode group), a [BswModeManagerErrorEvent](#page-97-0) can be used to start a [BswMod](#page-72-1)[uleEntity](#page-72-1) after an error has been announced. This event will be thrown by the BSW Scheduler after an error that lead to the termination of one of the partitions involved. This could be the partition in which the mode switch was managed

[tity](#page-72-1) after a mode switch has been acknowledged by the BSW Scheduler.

The referred [ModeDeclaration](#page-45-1) and the enumeration [ModeActivationKind](#page-98-1) are

<span id="page-94-2"></span>**[constr\_4024] Semantics of BSW mode switch event** dIf [BswModeSwitchEvent](#page-96-0)[.](#page-97-2) [activation](#page-97-2) has the value [onTransition](#page-98-2) [BswModeSwitchEvent](#page-96-0) shall refer to two different modes belonging to the same instance of ModeDeclarationGroup, their order defining the direction of the transition. In all other cases, [BswModeSwitchEvent](#page-96-0) shall

<span id="page-94-3"></span>**[constr\_4066] [BswModeSwitchEvent](#page-96-0) and the definition of [ModeTransition](#page-45-2)** dFor each pair of [ModeDeclaration](#page-45-1)s referenced by a [BswModeSwitchEvent](#page-96-0) with attribute [activation](#page-97-2) set to [onTransition](#page-98-2) a [ModeTransition](#page-45-2) shall be defined in the corresponding direction (i.e. from [exitedMode](#page-45-7) to [enteredMode](#page-45-8)). This constraint

95 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

both imported from the CommonStructure package of the meta-model.

<span id="page-94-1"></span>**[TPS\_BSWMDT\_04025] Mode switches and events in BSW** d

[BswModuleEntity](#page-72-1) at the entry or exit of a specific mode.

because it is not handled via the BSW Scheduler and is local to a BSW module.

**[tion of the BSW module is finished](#page-13-3)**.c*()*

further classes related to mode switches.

to be suppressed in a certain mode.

or the partition in which it was used.

c*[\(RS\\_BSWMD\\_00054,](#page-17-5) [RS\\_BSWMD\\_00056\)](#page-18-2)*

refer to exactly one mode.c*()*

<span id="page-94-0"></span>**6.7.4 Mode Events**

shall only apply if the respective [ModeDeclarationGroup](#page-44-1) defines at least one [mod-](#page-44-4)

<span id="page-95-0"></span>**[constr\_4025] Modes used by BSW mode switch event** dThe [ModeDeclaration](#page-45-1) used by [BswModeSwitchEvent](#page-96-0) shall belong to the [ModeDeclarationGroupPro](#page-44-0)[totype](#page-44-0) referred as [BswInternalBehavior](#page-67-0).[entity](#page-68-0).[accessedModeGroup](#page-73-1) of the

<span id="page-95-1"></span>**[constr\_4026] Mode group used by BSW mode switch acknowledge event** dThe [ModeDeclarationGroupPrototype](#page-44-0) used by [BswModeSwitchedAckEvent](#page-97-1) shall be referred as [BswModuleDescription](#page-28-3).[providedModeGroup](#page-30-0) by the same mod-

<span id="page-95-2"></span>**[constr\_4081] Mode group used by BSW mode manager error event** dThe [Mod](#page-44-0)[eDeclarationGroupPrototype](#page-44-0) used by [BswModeManagerErrorEvent](#page-97-0) shall be referred as [BswModuleDescription](#page-28-3).[providedModeGroup](#page-30-0) by the same module.c

96 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[eTransition](#page-44-4).c*()*

ule.c*()*

*()*

enclosing [BswInternalBehavior](#page-67-0).c*()*

+modeGroup

0..1

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1]

BswModeSwitchEvent

BswModeSwitchedAckEvent

BswModeManagerErrorEvent

ModeActivationKind [0..1]

«atpVariation,atpSplitable» +modeDeclaration

+ activation:

0..\*

+modeUserErrorBehavior 0..1

AtpStructureElement Identifiable

{ordered}

«instanceRef» +mode 0..2

ExecutableEntity BswModuleEntity

+providedModeGroup

+requiredModeGroup

«atpVariation,atpSplitable» +accessedModeGroup 0..\*

0..\*

0..\*

BswSchedulableEntity

ModeDeclaration + value: PositiveInteger [0..1]

+defaultMode 0..1

**Figure 6.9: Details on BSW Events related to Mode Switches**

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-90-0)*, *[BswScheduleEvent](#page-90-1)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

5

97 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«enumeration» ModeActivationKind onEntry onExit onTransition

«enumeration» ModeErrorReactionPolicyEnum

<span id="page-96-1"></span><span id="page-96-0"></span> lastMode defaultMode

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

+disabledInMode

0..\*

BswScheduleEvent

+startsOnEvent 0..1

+entity 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

AbstractEvent

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

InternalBehavior

BswEvent

+event 0..\*

«atpVariation,atpSplitable»

«instanceRef,atpSplitable»

*Class* **BswModeSwitchEvent**

*[Referrable](#page-322-1) Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

*Note* A BswEvent resulting from a mode switch.

BswModuleDescription

BswInternalBehavior

«atpSplitable» +internalBehavior 0..\*

AUTOSAR CP R22-11

+modeGroup

0..1

AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

+type

«isOfType»

ModeDeclarationGroup + onTransitionValue: PositiveInteger [0..1]

0..1 {redefines atpType}

+modeManagerErrorBehavior0..1

ModeErrorBehavior + errorReactionPolicy: ModeErrorReactionPolicyEnum [0..1]

**InstanceRef implemented by:**ModeInBswModule

acknowledgement of a switch of this group raises this

4

<span id="page-97-1"></span>**Table 6.30: BswModeSwitchEvent**

<span id="page-97-5"></span>**[constr\_10284] Existence of attribute [BswModeSwitchEvent](#page-96-0).[activation](#page-97-2)** dFor each [BswModeSwitchEvent](#page-96-0), the attribute [activation](#page-97-2) shall exist **[at the time](#page-13-3)**

*Note* The event is raised after a switch of the referenced mode group has been acknowledged or an error occurs. The referenced mode group shall be provided by this module. *Base ARObject*, *AbstractEvent*, *[BswEvent](#page-90-0)*, *[BswScheduleEvent](#page-90-1)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

Switch Event.

DescriptionInstanceRef

0..1 ref A mode group provided by this module. The

<span id="page-97-0"></span>0..1 ref This represents the ModeDeclarationGroupPrototype for

which the error behavior of the mode manager applies.

event.

**Table 6.31: BswModeSwitchedAckEvent**

<span id="page-97-6"></span>**[constr\_10285] Existence of the reference in the role [BswModeSwitchedAck-](#page-97-1)[Event](#page-97-1).[modeGroup](#page-97-3)** dFor each [BswModeSwitchedAckEvent](#page-97-1), the reference in the role [modeGroup](#page-97-3) shall exist **[at the time when the configuration of the](#page-13-3)**

<span id="page-97-2"></span>activation [ModeActivationKind](#page-98-1) 0..1 attr Kind of activation w.r.t. to the referred mode. mode (ordered) [ModeDeclaration](#page-45-1) 0..2 iref Reference to one or two Modes that initiate the Mode

**[when the configuration of the BSW module is finished](#page-13-3)**.c*()*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mult. Kind Note*

*Note* This represents the ability to react on errors occurring during mode handling.

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-90-0)*, *[BswScheduleEvent](#page-90-1)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

**Table 6.32: BswModeManagerErrorEvent**

<span id="page-97-7"></span>**[constr\_10286] Existence of the reference in the role [BswModeManager-](#page-97-0)[ErrorEvent](#page-97-0).[modeGroup](#page-97-4)** dFor each [BswModeManagerErrorEvent](#page-97-0), the reference in the role [modeGroup](#page-97-4) shall exist **[at the time when the configuration of](#page-13-3)**

98 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Class* **BswModeSwitchEvent**

*Class* **BswModeSwitchedAckEvent**

*[Referrable](#page-322-1) Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

<span id="page-97-3"></span>modeGroup [ModeDeclarationGroup](#page-44-0) [Prototype](#page-44-0)

**[BSW module is finished](#page-13-3)**.c*()*

*Class* **BswModeManagerErrorEvent**

*[Referrable](#page-322-1) Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

**[the BSW module is finished](#page-13-3)**.c*()*

<span id="page-97-4"></span>modeGroup [ModeDeclarationGroup](#page-44-0) [Prototype](#page-44-0)

*Attribute Type Mult. Kind Note*

*Enumeration* **ModeActivationKind**

*Literal Description*

munication.[3](#page-98-3)

<span id="page-98-1"></span>enumeration field.

onEntry On entering the referred mode.

onExit On exiting the referred mode.

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by* [BswModeSwitchEvent.](#page-96-0)[activation,](#page-97-2) SwcModeSwitchEvent.activation

**Tags:**atp.EnumerationLiteralIndex=0

<span id="page-98-2"></span>**Tags:**atp.EnumerationLiteralIndex=1 onTransition On transition of the 1st referred mode to the 2nd referred mode. **Tags:**atp.EnumerationLiteralIndex=2

<span id="page-98-0"></span>**6.7.5 BSW Events for Client-Server Communication**

*Note* Kind of mode switch condition used for activation of an event, as further described for each

**Table 6.33: ModeActivationKind**

Figure [6.10](#page-99-1) and the following tables give a more detailed picture on the events driven by client-server calls. The intended use case is inter-partition and/or inter-core com-

<span id="page-98-3"></span><sup>3</sup>This does not exclude configurations where client and server are executed in the same partition.

99 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswModuleClientServerEntry + isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1]

AbstractEvent

<span id="page-99-0"></span>BswAsynchronousServerCallReturnsEvent BswModuleCallPoint

0..1 ref The providedClientServerEntry invoked by this event.

BswModuleEntity

+providedClientServerEntry

+requiredClientServerEntry

+startsOnEvent 0..1

ExecutableEntity

0..\*

0..\*

BswCalledEntity

BswEvent

BswScheduleEvent

+eventSource 0..1

**Figure 6.10: Details on BSW Events related to Client-Server Communication**

*Note* This event is thrown on operation invocation in Client-Server-Communication via the BSW Scheduler. Its "entry" reference provides the BswClientServerEntry that is called subsequently.

**Table 6.34: BswOperationInvokedEvent**

<span id="page-99-3"></span>**[constr\_10287] Existence of the reference in the role [BswOperationInvokedE](#page-99-0)[vent](#page-99-0).[entry](#page-99-2)** dFor each [BswOperationInvokedEvent](#page-99-0), the reference in the role [en](#page-99-2)[try](#page-99-2) shall exist **[at the time when the configuration of the BSW module](#page-13-3)**

100 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswSchedulableEntity

+event 0..\*

+entity 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-99-1"></span>BswAsynchronousServerCallResultPoint

Note this event is not needed in case of direct function calls. *Base ARObject*, *AbstractEvent*, *[BswEvent](#page-90-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mult. Kind Note*

«atpVariation,atpSplitable»

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription + moduleId: PositiveInteger [0..1]

BswInternalBehavior

*Class* **BswOperationInvokedEvent**

*Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

<span id="page-99-2"></span>entry [BswModuleClientServer](#page-55-2) [Entry](#page-55-2)

**[is finished](#page-13-3)**.c*()*

«atpSplitable»

+internalBehavior 0..\*

InternalBehavior

AUTOSAR CP R22-11

Referrable

+entry 0..1

BswOperationInvokedEvent

<span id="page-100-4"></span>**[constr\_4078] Consistent usage of [BswOperationInvokedEvent](#page-99-0)** dThe [BswCalledEntity](#page-76-1) referred by the attribute [BswOperationInvokedEvent](#page-99-0).[start](#page-90-2)[sOnEvent](#page-90-2) shall refer to the same [BswModuleEntry](#page-34-0) (via its attribute [implemente](#page-73-0)[dEntry](#page-73-0)) as the [BswOperationInvokedEvent](#page-99-0) (via its attribute [entry](#page-99-2).[encapsu-](#page-55-3)

<span id="page-100-5"></span>**[constr\_4098] No mode disabling for [BswOperationInvokedEvent](#page-99-0)** dA [BswOp](#page-99-0)[erationInvokedEvent](#page-99-0) shall not have a reference to a [ModeDeclaration](#page-45-1) in the

*Note* This is the "callback" event for asynchronous Client-Server-Communication via the BSW Scheduler which is thrown after completion of the asynchronous Client-Server call. Its eventSource specifies the call point to be used for retrieving the result. *Base ARObject*, *AbstractEvent*, *[BswEvent](#page-90-0)*, *[BswScheduleEvent](#page-90-1)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

**Table 6.35: BswAsynchronousServerCallReturnsEvent**

<span id="page-100-6"></span>**[constr\_10288] Existence of the reference in the role [BswAsynchronousServer-](#page-100-1)[CallReturnsEvent](#page-100-1).[eventSource](#page-100-2)** dFor each [BswAsynchronousServerCall-](#page-100-1)[ReturnsEvent](#page-100-1), the reference in the role [eventSource](#page-100-2) shall exist **[at the time](#page-13-3)**

Figure [6.11](#page-101-2) and the following table give a more detailed picture on the events driven by sender-receiver calls. The intended use case is inter-partition and/or inter-core

<span id="page-100-3"></span><sup>4</sup>This does not exclude configurations where sender and receiver are executed in the same partition.

101 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[when the configuration of the BSW module is finished](#page-13-3)**.c*()*

<span id="page-100-0"></span>**6.7.6 BSW Events for Sender-Receiver Communication**

<span id="page-100-1"></span>0..1 ref The call point to be used for retrieving the result.

[latedEntry](#page-55-3).c*()*

role [disabledInMode](#page-90-3).c*()*

*Class* **BswAsynchronousServerCallReturnsEvent**

*Attribute Type Mult. Kind Note*

<span id="page-100-2"></span>[ServerCallResultPoint](#page-82-2)

*[Referrable](#page-322-1) Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

eventSource [BswAsynchronous](#page-82-2)

communication.[4](#page-100-3)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

AbstractEvent

BswDataReceivedEvent

ExecutableEntity

BswScheduleEvent

BswEvent

BswModuleEntity

+requiredData 0..\*

+providedData 0..\*

+startsOnEvent 0..1

BswSchedulableEntity

**Figure 6.11: Details on BSW Events related to Sender-Receiver Communication**

*Note* This event is thrown on reception of the referenced data via Sender-Receiver-Communication over the

**Table 6.36: BswDataReceivedEvent**

<span id="page-101-4"></span>**[constr\_10289] Existence of the reference in the role [BswDataReceivedE](#page-101-1)[vent](#page-101-1).[data](#page-101-3)** dFor each [BswDataReceivedEvent](#page-101-1), the reference in the role [data](#page-101-3) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

It is feasible to activate a given [BswModuleEntity](#page-72-1) by means of several [BswEvent](#page-90-0)s. In many cases, it is therefore necessary to retrieve the information about the activating

As a typical use case, consider a [BswSchedulableEntity](#page-77-3) that is cyclically activated (by means of a [BswTimingEvent](#page-91-4)) and in addition it shall also be executed sporadi-

102 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-90-0)*, *[BswScheduleEvent](#page-90-1)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

+entity 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+event 0..\*

«atpVariation,atpSplitable»

<span id="page-101-2"></span><span id="page-101-1"></span>«atpVariation,atpSplitable»

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

<span id="page-101-3"></span>data [VariableDataPrototype](#page-109-0) 0..1 ref The received data.

<span id="page-101-0"></span>**6.8 Activation Reason of a BSW Module Entity**

[BswEvent](#page-90-0) from within the implementation of the [BswModuleEntity](#page-72-1).

cally, e.g. in response to mode switch ([BswModeSwitchEvent](#page-96-0)).

*Attribute Type Mult. Kind Note*

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

InternalBehavior

BswModuleDescription

BswInternalBehavior

*Class* **BswDataReceivedEvent**

BSW Scheduler.

*[Referrable](#page-322-1) Aggregated by* [BswInternalBehavior.](#page-67-0)[event](#page-68-2)

**[finished](#page-13-3)**.c*()*

+internalBehavior 0..\*

«atpSplitable»

AUTOSAR CP R22-11

+data 0..1

AutosarDataPrototype

VariableDataPrototype

By using the meta-model extract shown in Figure [6.12](#page-102-1) (which is further explained in [\[6\]](#page-10-5)) it is possible to generate the RTE in a way that it provides a bit vector representing the

Referrable

ExecutableEntityActivationReason

0..1 +activationReasonRepresentation 0..\* +activationReason

ImplementationProps + symbol: CIdentifier [0..1]

+ bitPosition: PositiveInteger [0..1]

Identifiable AbstractEvent

+startsOnEvent 0..1

Identifiable

ExecutableEntity

BswSchedulableEntity

BswScheduleEvent

BswModuleEntity

BswEvent

<span id="page-102-1"></span>**Figure 6.12: [BswModuleEntity](#page-72-1) and activation reason**

<span id="page-102-0"></span>**[TPS\_BSWMDT\_04089] Access to activation reason** dThe same mechanism is available for both application software and basic software, therefore the following spec-

An activation reason can only be provided to those [BswModuleEntity](#page-72-1)-s that are potentially triggered by [BswEvent](#page-90-0)s and thus are handled by the RTE. As a further restriction, the current RTE Specification [\[13\]](#page-10-12) does not support retrieving the activation

103 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ification items and constraints defined in [\[6\]](#page-10-5) also hold for the BSWMDT:

• [TPS\_SWCT\_01469]

• [constr\_1226]

• [constr\_1227]

c*[\(RS\\_BSWMD\\_00063\)](#page-18-9)*

activation reason to the [BswModuleEntity](#page-72-1).

reason for [BswCalledEntity](#page-76-1)s even if they are triggered via the BSW Scheduler. This

<span id="page-103-2"></span>**[constr\_4070] Applicability of [BswModuleEntity](#page-72-1).[activationReason](#page-72-3)** dAn [ac-](#page-72-3)

The implementation of triggers, mode switches and sender-receiver-communication can follow various policies which have to be known by the generator of the RTE resp. BSW Scheduler in order to generate the correct "glue" code. The required attributes

This kind of information is similar to what is represented by the so-called ComSpecs

BswTriggerDirectImplementation + cat2Isr: Identifier [0..1] + task: Identifier [0..1]

0..\*

+modeReceiverPolicy

0..\*

Trigger + swImplPolicy: SwImplPolicyEnum [0..1]

+providedModeGroup

+requiredModeGroup

+masteredTrigger 0..1

are shown in Figures [6.13](#page-103-1) and [6.14](#page-106-2) and are explained in the class tables below.

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

BswModeSwitchAckRequest + timeout: TimeValue [0..1]

«atpVariation,atpSplitable»

<span id="page-103-1"></span>«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +triggerDirectImplementation

«atpVariation,atpSplitable»

+releasedTrigger

0..\*

0..\*

+ackRequest 0..1

**Figure 6.13: Special Implementation Policy for Modes and Triggers**

104 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+modeSenderPolicy

leads to the following constraint:

[tivationReason](#page-72-3) shall not be set

c*()*

• for instances of [BswInterruptEntity](#page-77-2)

• for instances of [BswCalledEntity](#page-76-1)

<span id="page-103-0"></span>**6.9 BSW Communication Policy**

for VFB communication, see [\[6\]](#page-10-5).

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

InternalBehavior

BswInternalBehavior

«atpSplitable» +internalBehavior 0..\*

AUTOSAR CP R22-11

AtpPrototype

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum

+requiredModeGroup 0..1

BswModeReceiverPolicy

+ enhancedModeApi: Boolean [0..1] + supportsAsynchronousModeSwitch: Boolean [0..1]

[0..1]

+providedModeGroup 0..1

BswModeSenderPolicy + enhancedModeApi: Boolean [0..1] + queueLength: PositiveInteger [0..1]

AtpStructureElement Identifiable

0..\*

0..\*

<span id="page-104-1"></span>by the referred trigger. This means, that the module manages the category 2 ISR (e.g. according hardware initialization and enabling of ISR). Instead of calling an RTE / SchM API to raise the appropriate events in components or modules receiving the trigger, this ISR directly schedules the triggered ExecutableEntitys. The ISR name is required by the integrator to map the Bsw

There may be several different BswTriggerDirect Implementations mastering the same Trigger. This may

referred trigger. This means, that the module uses the trigger condition to directly activate an OS task instead of calling an API of the BswScheduler. The task name is required by the RTE generator resp. BswScheduler to raise the appropriate events in components or modules

returns information about the previous mode and the next mode. If set to TRUE the enhanced mode API is supposed to be generated. For more details please refer

0..1 ref The provided mode group for which the policy is specified.

be required e.g. due to memory partitioning.

Events and RTEEvents to this ISR.

receiving the trigger.

*Class* **BswTriggerDirectImplementation**

module.

*Class* **BswModeSenderPolicy**

ackRequest [BswModeSwitchAck](#page-105-1) [Request](#page-105-1)

*Aggregated by* [BswInternalBehavior.](#page-67-0)[modeSenderPolicy](#page-69-0)

[ModeDeclarationGroup](#page-44-0)

[Prototype](#page-44-0)

*Attribute Type Mult. Kind Note*

*Base ARObject*

enhancedMode

<span id="page-104-3"></span>providedMode Group

Api

*Base ARObject*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Aggregated by* [BswInternalBehavior.](#page-67-0)[triggerDirectImplementation](#page-70-1) *Attribute Type Mult. Kind Note*

*Note* Specifies a released trigger to be directly implemented via OS calls, for example in a Complex Driver

cat2Isr Identifier 0..1 attr The name of the OS category 2 ISR, which is controlled

<span id="page-104-2"></span>masteredTrigger [Trigger](#page-47-2) 0..1 ref The trigger which is directly mastered by this module.

task Identifier 0..1 attr The name of the OS task, which is controlled by the

**Table 6.37: BswTriggerDirectImplementation**

<span id="page-104-6"></span>**[constr\_10290] Existence of the reference in the role [BswTriggerDirectImple](#page-104-1)[mentation](#page-104-1).[masteredTrigger](#page-104-2)** dFor each [BswTriggerDirectImplementation](#page-104-1), the reference in the role [masteredTrigger](#page-104-2) shall exist **[at the time when the](#page-13-3)**

<span id="page-104-5"></span>**[constr\_4105] Use of attribute task or cat2Isr** dOnly one of the attributes is

5

105 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-104-0"></span>0..1 aggr Request for acknowledgement

<span id="page-104-4"></span>Boolean 0..1 attr This controls the creation of the enhanced mode API that

to the SWS\_RTE.

**[configuration of the BSW module is finished](#page-13-3)**.c*()*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

allowed to exist. Either task or cat2Isr should be configured.c*()*

*Note* Specifies the details for the sending of a mode switch for the referred mode group.

implemented by the RTE resp.BswScheduler. The value shall be greater or equal to 0. Setting the value of queue Length to 0 implies non-queued communication.

4

**Table 6.38: BswModeSenderPolicy**

<span id="page-105-6"></span>**[constr\_10291] Existence of the reference in the role [BswModeSenderPolicy](#page-104-0)[.](#page-104-3) [providedModeGroup](#page-104-3)** dFor each [BswModeSenderPolicy](#page-104-0), the reference in the role [providedModeGroup](#page-104-3) shall exist **[at the time when the configuration of](#page-13-3)**

<span id="page-105-7"></span>**[constr\_10292] Existence of attribute [BswModeSenderPolicy](#page-104-0).[queueLength](#page-105-2)** dFor each [BswModeSenderPolicy](#page-104-0), the attribute [queueLength](#page-105-2) shall exist **[at the time](#page-13-3)**

**[when the configuration of the BSW module is finished](#page-13-3)**.c*()*

*Note* Requests acknowledgements that a mode switch has been processed successfully

<span id="page-105-3"></span>timeout [TimeValue](#page-343-2) 0..1 attr Number of seconds before an error is reported.

**[when the configuration of the BSW module is finished](#page-13-3)**.c*()*

*Note* Specifies the details for the reception of a mode switch for the referred mode group.

<span id="page-105-1"></span><span id="page-105-0"></span>**Table 6.39: BswModeSwitchAckRequest**

<span id="page-105-8"></span>**[constr\_10293] Existence of attribute [BswModeSwitchAckRequest](#page-105-1).[timeout](#page-105-3)** dFor each [BswModeSwitchAckRequest](#page-105-1), the attribute [timeout](#page-105-3) shall exist **[at the time](#page-13-3)**

Boolean 0..1 attr This controls the creation of the enhanced mode API that

<span id="page-105-5"></span>Boolean 0..1 attr Specifies whether the module can handle the reception of

**Table 6.40: BswModeReceiverPolicy**

106 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

to the SWS\_RTE.

returns information about the previous mode and the next mode. If set to TRUE the enhanced mode API is supposed to be generated. For more details please refer

0..1 ref The required mode group for which the policy is specified.

an asynchronous mode switch (true) or not (false).

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mult. Kind Note*

<span id="page-105-2"></span>queueLength PositiveInteger 0..1 attr Length of call queue on the sender side. The queue is

*Class* **BswModeSenderPolicy**

**[the BSW module is finished](#page-13-3)**.c*()*

*Class* **BswModeSwitchAckRequest**

*Aggregated by* [BswModeSenderPolicy](#page-104-0)[.ackRequest](#page-104-4)

*Class* **BswModeReceiverPolicy**

*Aggregated by* [BswInternalBehavior.](#page-67-0)[modeReceiverPolicy](#page-69-1)

[ModeDeclarationGroup](#page-44-0)

[Prototype](#page-44-0)

*Attribute Type Mult. Kind Note*

*Base ARObject*

enhancedMode

<span id="page-105-4"></span>requiredMode Group

supports Asynchronous ModeSwitch

Api

*Base ARObject*

BswApiOptions

AutosarDataPrototype VariableDataPrototype

BswDataReceptionPolicy

+receivedData 0..1

BswQueuedDataReceptionPolicy + queueLength: PositiveInteger

[0..1]

<span id="page-106-3"></span>**[constr\_10294] Existence of the reference in the role [BswModeReceiverPolicy](#page-105-0)[.](#page-105-4) [requiredModeGroup](#page-105-4)** dFor each [BswModeReceiverPolicy](#page-105-0), the reference in the role [requiredModeGroup](#page-105-4) shall exist **[at the time when the configuration](#page-13-3)**

<span id="page-106-4"></span>**[constr\_10295] Existence of attribute [BswModeReceiverPolicy](#page-105-0).[support](#page-105-5)[sAsynchronousModeSwitch](#page-105-5)** dFor each [BswModeReceiverPolicy](#page-105-0), the attribute [supportsAsynchronousModeSwitch](#page-105-5) shall exist **[at the time when the con-](#page-13-3)**

<span id="page-106-0"></span>**[TPS\_BSWMDT\_04107] Data reception policy** dBy aggregating a [BswDataRecep](#page-106-1)[tionPolicy](#page-106-1) a [BswInternalBehavior](#page-67-0) specifies the detailed reception policy of the referred [VariableDataPrototype](#page-109-0). Note the reception policy is the same for all reception points - defined via [BswModuleEntity](#page-72-1).[dataReceivePoint](#page-73-5) - of the re-

Note that due to limitations of the sender-receiver communication mechanism in BSW (in contrast to VFB communication) it is only possible to specify queued reception.

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-106-2"></span>**Figure 6.14: Implementation Policy for BSW Sender-Receiver Communication**

*Note* Specifies the reception policy for the referred data in sender-receiver communication over the BSW Scheduler. To be used for inter-partition and/or inter-core communication.

<span id="page-106-1"></span>5

107 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+receptionPolicy 0..\*

+requiredData 0..\*

spective [VariableDataPrototype](#page-109-0) in this module.c*[\(RS\\_BSWMD\\_00067\)](#page-18-6)*

Furthermore, there are no communication attributes on the sender side.

**[of the BSW module is finished](#page-13-3)**.c*()*

**[figuration of the BSW module is finished](#page-13-3)**.c*()*

InternalBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

BswInternalBehavior

*Class BswDataReceptionPolicy* (abstract)

*Base ARObject*, *BswApiOptions Subclasses* [BswQueuedDataReceptionPolicy](#page-107-2) *Aggregated by* [BswInternalBehavior.](#page-67-0)[receptionPolicy](#page-69-2)

«atpSplitable» +internalBehavior 0..\*

4

<span id="page-107-3"></span>receivedData [VariableDataPrototype](#page-109-0) 0..1 ref The data received over the BSW Scheduler using this

<span id="page-107-2"></span>**Table 6.41: BswDataReceptionPolicy**

<span id="page-107-6"></span>**[constr\_10296] Existence of reference in the role [BswDataReceptionPolicy](#page-106-1)[.](#page-107-3) [receivedData](#page-107-3)** dFor each [BswDataReceptionPolicy](#page-106-1), the reference in the role [re](#page-107-3)[ceivedData](#page-107-3) shall exist **[at the time when the configuration of the BSW](#page-13-3)**

**Table 6.42: BswQueuedDataReceptionPolicy**

<span id="page-107-7"></span>**[constr\_10297] Existence of attribute [BswQueuedDataReceptionPolicy](#page-107-2)[.](#page-107-4) [queueLength](#page-107-4)** dFor each [BswQueuedDataReceptionPolicy](#page-107-2), the attribute [queueLength](#page-107-4) shall exist **[at the time when the configuration of the](#page-13-3)**

<span id="page-107-5"></span>**[constr\_4080] Existence of reception policy** dIf a [VariableDataPrototype](#page-109-0) is referred from a [dataReceivePoint](#page-73-5) of any [BswModuleEntity](#page-72-1) in a given [BswInter](#page-67-0)[nalBehavior](#page-67-0), then exactly one corresponding [BswDataReceptionPolicy](#page-106-1) shall by

A BSW module (or cluster) needs the ability to declare data in its BSWMD, for example

• in order to make them available for measurement and calibration tools (see chap-

• in order to declare these data in relation to ServiceNeeds, e.g. as NvM blocks

<span id="page-107-1"></span>**[TPS\_BSWMDT\_04026] Local BSW data without RTE or BSW Scheduler support** dIn many cases such data in the context of a module (or cluster) do not need any support by the RTE resp. BSW Scheduler. They are simply allocated by the module's code but they still may be accessed from outside of the module for measurement,

108 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

calibration or as NvM mirrors. These data are described by the following roles:

policy.

*Class BswDataReceptionPolicy* (abstract)

*Class* **BswQueuedDataReceptionPolicy**

*Aggregated by* [BswInternalBehavior.](#page-67-0)[receptionPolicy](#page-69-2)

**[BSW module is finished](#page-13-3)**.c*()*

<span id="page-107-0"></span>**6.10 BSW Local Data**

(see chapter [13\)](#page-224-0)

ter [10\)](#page-170-0)

**[module is finished](#page-13-3)**.c*()*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* Reception policy attributes specific for queued receiving. *Base ARObject*, *BswApiOptions*, *[BswDataReceptionPolicy](#page-106-1)*

<span id="page-107-4"></span>queueLength PositiveInteger 0..1 attr Length of queue for received events.

*Attribute Type Mult. Kind Note*

aggregated by this [BswInternalBehavior](#page-67-0).c*()*

AutosarDataPrototype

AutosarDataPrototype

VariableDataPrototype

ParameterDataPrototype

+perInstanceParameter 0..\*

• [BswInternalBehavior](#page-67-0).[staticMemory](#page-67-1) for variable data

c*[\(RS\\_BSWMD\\_00045,](#page-17-12) [RS\\_BSWMD\\_00052,](#page-17-13) [RS\\_BSWMD\\_00062\)](#page-18-10)*

• [BswInternalBehavior](#page-67-0).[perInstanceParameter](#page-69-3)

c*[\(RS\\_BSWMD\\_00030,](#page-16-10) [RS\\_BSWMD\\_00062\)](#page-18-10)*

BswInternalBehavior

c*[\(RS\\_BSWMD\\_00030,](#page-16-10) [RS\\_BSWMD\\_00062\)](#page-18-10)*

AtpStructureElement InternalBehavior

data are declared by:

• [BswInternalBehavior](#page-67-0).[constantMemory](#page-66-3) for constant data

<span id="page-108-0"></span>**[TPS\_BSWMDT\_04027] Local BSW data accessed via BSW Scheduler API** dHowever it is also possible to have local data allocated by the BSW Scheduler. This is especially required in the case of calibration with software emulation. These kind of

For compatibility reasons with the SWCT these various data are declared on the behavior level using the abstract class [InternalBehavior](#page-66-0) as shown in figure [6.15.](#page-108-2) The

> +staticMemory 0..\*

+constantMemory

<span id="page-108-2"></span>«atpVariation,atpSplitable»

**Figure 6.15: BSW Local Data**

<span id="page-108-1"></span>**[TPS\_BSWMDT\_04128] BSW measurement data accessed via BSW Scheduler API** dBSW measurement data accessed via BSW Scheduler API It is also possible to

109 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

have local data allocated by the BSW Scheduler. This kind of data is declared by

• [BswInternalBehavior](#page-67-0).[arTypedPerInstanceMemory](#page-67-2)

0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

class table for [InternalBehavior](#page-66-0) has already been listed in chapter [6.1.](#page-64-1)

BswPerInstanceMemoryPolicy

+bswPerInstanceMemoryPolicy 0..\*

«atpVariation,atpSplitable»

BswApiOptions + enableTakeAddress: Boolean [0..1]

BswInternalBehavior

+arTypedPerInstanceMemory

<span id="page-109-1"></span>**Figure 6.16: BSW Measurement Data**

These data use the type system of [AutosarDataPrototype](#page-299-1)s which is explained in

immutable by the application software layer, but mutable by measurement and calibration tools. ParameterDataPrototype is used in various contexts and the specific context gives the otherwise generic

[Memory,](#page-66-3) NvBlockDescriptor.romBlock, ParameterInterface.parameter, [SwcInternalBehavior](#page-337-0)[.perInstance](#page-340-0)

<span id="page-109-0"></span>the application software layer. VariableDataPrototype is used in various contexts and the specific context

*Note* A ParameterDataPrototype represents a formalized generic piece of information that is typically

*Aggregated by AtpClassifier*.atpFeature, [BswInternalBehavior](#page-67-0)[.perInstanceParameter,](#page-69-3) *[InternalBehavior](#page-66-0)*[.constant](#page-66-3)

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-299-1)*, *[DataPrototype](#page-304-2)*, *[Identifiable](#page-312-0)*, *Multilanguage*

<span id="page-109-2"></span>initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the ParameterDataPrototype **Table 6.43: ParameterDataPrototype**

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-299-1)*, *[DataPrototype](#page-304-2)*, *[Identifiable](#page-312-0)*, *Multilanguage*

5

110 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

gives the otherwise generic VariableDataPrototype a dedicated semantics.

0..1

AutosarDataPrototype VariableDataPrototype

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

ParameterDataPrototype a dedicated semantics.

[Parameter,](#page-340-0) [SwcInternalBehavior](#page-337-0)[.sharedParameter](#page-341-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

«atpVariation,atpSplitable»

+arTypedPerInstanceMemory 0..\*

more detail in [\[6\]](#page-10-5):

*Class* **ParameterDataPrototype**

*Class* **VariableDataPrototype**

*Referrable*, *[Referrable](#page-322-1)*

*Referrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

AtpStructureElement InternalBehavior

4

[Memory,](#page-67-2) [BswModuleDescription](#page-28-3)[.providedData,](#page-29-5) [BswModuleDescription](#page-28-3)[.requiredData,](#page-30-3) BulkNvData Descriptor.bulkNvBlock, *[InternalBehavior](#page-66-0)*[.staticMemory,](#page-67-1) NvBlockDescriptor.ramBlock, NvDataInterface. nvData, [SenderReceiverInterface](#page-328-2)[.dataElement,](#page-328-3) ServiceInterface.event, [SwcInternalBehavior](#page-337-0)[.arTypedPer](#page-338-1) [InstanceMemory,](#page-338-1) [SwcInternalBehavior.](#page-337-0)[explicitInterRunnableVariable,](#page-338-0) [SwcInternalBehavior.](#page-337-0)[implicitInter](#page-339-0)

*Aggregated by* ApplicationInterface.indication, *AtpClassifier*.atpFeature, [BswInternalBehavior](#page-67-0)[.arTypedPerInstance](#page-67-2)

<span id="page-110-2"></span>initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table 6.44: VariableDataPrototype**

BSW modules which implement a [ServiceSwComponentType](#page-329-0), [EcuAbstraction-](#page-307-0)[SwComponentType](#page-307-0) or [ComplexDeviceDriverSwComponentType](#page-304-0) require several mappings between their SWC description and BSWM description in order to generate

<span id="page-110-1"></span>**[TPS\_BSWMDT\_04074] Synchronization of mode switches or triggers** dA BSW module which communicates via the RTE is able to provide triggers and mode switches within the basic software and toward SWCs above the RTE as well (for example a BSW module implementing an [EcuAbstractionSwComponentType](#page-307-0)). It may happen, that a module wants to issue a mode switch or a trigger to both BSW and to SWCs "above the RTE" , i.e. a call via the BSW Scheduler API shall result in the same trigger resp. mode switch as a call via the RTE port-API (details are specified in [\[13\]](#page-10-12)). In this case the [Trigger](#page-47-2) resp. [ModeDeclarationGroupPrototype](#page-44-0) provided within the BSW shall be mapped to the [Trigger](#page-47-2) resp. [ModeDeclarationGroupPrototype](#page-44-0) provided by the port interface. This information is an input to configure the RTE accord-

Another use case is the specification of a [RunnableEntity](#page-325-0) in a BSW module in order

<span id="page-110-3"></span>**[TPS\_BSWMDT\_04075] [RunnableEntity](#page-325-0) in BSW for RTE access** dIn this case, a [BswModuleEntity](#page-72-1) should be specified in addition to allow for the BSW specific descriptions and the two elements have to be associated. This is e.g. required, if the

111 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

RTE needs to find out whether a [RunnableEntity](#page-325-0) runs in interrupt context.c*()*

*Class* **VariableDataPrototype**

[RunnableVariable](#page-339-0)

the RTE resp. the BSW Scheduler.

One use case is as follows:

*Attribute Type Mult. Kind Note*

ingly.c*[\(RS\\_BSWMD\\_00055,](#page-17-2) [RS\\_BSWMD\\_00058\)](#page-18-1)*

to allow calls to or from the RTE via ports:

<span id="page-110-0"></span>**6.11 Synchronization with a Corresponding SWC**

AtpPrototype

0..\*

+providedModeGroup

+bswModeGroup 0..1

+bswTrigger 0..1

+swcTrigger 0..1

«instanceRef»

+modeGroup 0..1

«atpVariation,atpSplitable»

ModeDeclarationGroupPrototype

0..\*

ExecutableEntity BswModuleEntity

«atpVariation,atpSplitable»

 

 

 

SwcBswSynchronizedModeGroupPrototype

0..1

+accessedModeGroup

«instanceRef»

+swcModeGroup

+bswEntity 0..1

+entity 0..\*

+runnable 0..\* «atpVariation,atpSplitable»

«atpVariation,atpSplitable»

SwcBswSynchronizedTrigger

**Figure 6.17: Mapping between an SWC and a BSW module.**

112 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AtpStructureElement ExecutableEntity

SwcBswRunnableMapping

0..\* +runnableMapping

0..\*

 

+synchronizedModeGroup

InternalBehavior

InternalBehavior BswInternalBehavior

0..1 «atpSplitable»

0..1

 -

+internalBehavior

 -

0..\*

-

+internalBehavior

!-

 

-

 

«atpVariation,atpSplitable»

 

SwcInternalBehavior

+bswBehavior

«atpVariation,atpSplitable»

RunnableEntity

+swcRunnable 0..1

 -

 -

-

! -

 

«atpVariation,atpSplitable»

!-

 

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

 

 

 

+synchronizedTrigger

0..\*

 -

 

ARElement AtpStructureElement SwcBswMapping

+swcBehavior 0..1

+swcBswMapping 0..1

ARElement Implementation

AUTOSAR CP R22-11

SwComponentType

AtomicSwComponentType

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

> -

---

AtpStructureElement Identifiable

+trigger 0..\*

PortInterface TriggerInterface

PortInterface ModeSwitchInterface

 - 

Trigger

0..\* +releasedTrigger

\* aggr A mapping between a pair of SWC and BSW runnables. **Stereotypes:** atpSplitable; atpVariation

> atp.Splitkey=runnableMapping, runnable Mapping.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr A pair of SWC and BSW mode group prototypes to be synchronized by the scheduler.

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr A pair of SWC and BSW Triggers to be synchronized by

**Stereotypes:** atpSplitable; atpVariation

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=synchronizedTrigger, synchronized

atp.Splitkey=synchronizedModeGroup, synchronized

*Class* **SwcBswMapping**

<span id="page-112-2"></span>runnable Mapping

synchronized ModeGroup

<span id="page-112-6"></span>synchronized Trigger

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

*Aggregated by* [ARPackage](#page-295-2)[.element,](#page-296-1) *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> <span id="page-112-8"></span>[SwcBswRunnable](#page-112-0) [Mapping](#page-112-0)

<span id="page-112-7"></span><span id="page-112-5"></span>[SwcBswSynchronized](#page-113-0) [ModeGroupPrototype](#page-113-0)

[SwcBswSynchronized](#page-113-1)

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

<span id="page-112-4"></span><span id="page-112-3"></span>bswEntity [BswModuleEntity](#page-72-1) 0..1 ref The mapped BswModuleEntity swcRunnable [RunnableEntity](#page-325-0) 0..1 ref The mapped SWC runnable.

[Trigger](#page-113-1)

*Class* **SwcBswRunnableMapping**

*Aggregated by* [SwcBswMapping](#page-112-1)[.runnableMapping](#page-112-2)

*Attribute Type Mult. Kind Note*

*Base ARObject*

**[ule is finished](#page-13-3)**.c*()*

**Tags:**atp.recommendedPackage=SwcBswMappings

bswBehavior [BswInternalBehavior](#page-67-0) 0..1 ref The mapped BswInternalBehavior

swcBehavior [SwcInternalBehavior](#page-337-0) 0..1 ref The mapped SwcInternalBehavior.

*Note* Maps an SwcInternalBehavior to an BswInternalBehavior. This is required to coordinate the API

*Base [ARElement](#page-295-1)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-322-1)*

Complex Driver Components by the RTE and the BSW scheduling mechanisms.

<span id="page-112-1"></span>generation and the scheduling for AUTOSAR Service Components, ECU Abstraction Components and

**Tags:**

**Tags:**

**Tags:**

an AUTOSAR Service, a Complex Driver or an ECU Abstraction). The mapping can be used by a tool to find relevant information on the behavior, e.g. whether the bswEntity shall be running in interrupt context.

<span id="page-112-0"></span>**Table 6.45: SwcBswMapping**

*Note* Maps a BswModuleEntity to a RunnableEntity if it is implemented as part of a BSW module (in the case of

**Table 6.46: SwcBswRunnableMapping**

<span id="page-112-9"></span>**[constr\_10298] Existence of the reference in the role [SwcBswRunnableMapping](#page-112-0)[.](#page-112-3) [bswEntity](#page-112-3)** dFor each [SwcBswRunnableMapping](#page-112-0), the reference in the role [bswEn](#page-112-3)[tity](#page-112-3) shall exist **[at the time when the configuration of the BSW mod-](#page-13-3)**

113 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the scheduler.

<span id="page-113-6"></span>**[constr\_10299] Existence of the reference in the role [SwcBswRunnableMap](#page-112-0)[ping](#page-112-0).[swcRunnable](#page-112-4)** dFor each [SwcBswRunnableMapping](#page-112-0), the reference in the role [swcRunnable](#page-112-4) shall exist **[at the time when the configuration of the](#page-13-3)**

*Note* Synchronizes a mode group provided by a component via a port with a mode group provided by a BSW

**Table 6.47: SwcBswSynchronizedModeGroupPrototype**

<span id="page-113-8"></span>**[constr\_10336] Existence of the reference in the role [SwcBswSynchronized-](#page-113-0)[ModeGroupPrototype](#page-113-0).[bswModeGroup](#page-113-2)** dFor each [SwcBswSynchronizedMode-](#page-113-0)[GroupPrototype](#page-113-0), the reference in the role [bswModeGroup](#page-113-2) shall exist **[at the time](#page-13-3)**

<span id="page-113-9"></span>**[constr\_10337] Existence of the instanceRef in the role [SwcBswSynchronized-](#page-113-0)[ModeGroupPrototype](#page-113-0).[swcModeGroup](#page-113-3)** dFor each [SwcBswSynchronizedMode-](#page-113-0)[GroupPrototype](#page-113-0), the instanceRef in the role [swcModeGroup](#page-113-3) shall exist **[at the](#page-13-3)**

*Note* Synchronizes a Trigger provided by a component via a port with a Trigger provided by a BSW module or

**Table 6.48: SwcBswSynchronizedTrigger**

<span id="page-113-7"></span>**[constr\_10300] Existence of the reference in the role [SwcBswSynchro](#page-113-1)[nizedTrigger](#page-113-1).[bswTrigger](#page-113-4)** dFor each [SwcBswSynchronizedTrigger](#page-113-1), the reference in the role [bswTrigger](#page-113-4) shall exist **[at the time when the configura-](#page-13-3)**

114 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

InstanceRef

**[time when the configuration of the BSW module is finished](#page-13-3)**.c*()*

<span id="page-113-5"></span>swcTrigger [Trigger](#page-47-2) 0..1 iref The SWC Trigger provided by a particular port.

**[when the configuration of the BSW module is finished](#page-13-3)**.c*()*

<span id="page-113-0"></span>0..1 ref The BSW mode group prototype.

SwcInstanceRef

port.

0..1 iref The SWC mode group prototype provided by a particular

**InstanceRef implemented by:**PModeGroupInAtomic

**InstanceRef implemented by:**PTriggerInAtomicSwcType

**[BSW module is finished](#page-13-3)**.c*()*

bswModeGroup [ModeDeclarationGroup](#page-44-0) [Prototype](#page-44-0)

<span id="page-113-3"></span>swcModeGroup [ModeDeclarationGroup](#page-44-0) [Prototype](#page-44-0)

*Class* **SwcBswSynchronizedTrigger**

*Aggregated by* [SwcBswMapping](#page-112-1)[.synchronizedTrigger](#page-112-6)

*Attribute Type Mult. Kind Note*

**[tion of the BSW module is finished](#page-13-3)**.c*()*

<span id="page-113-1"></span>cluster.

*Base ARObject*

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

<span id="page-113-4"></span>bswTrigger [Trigger](#page-47-2) 0..1 ref The BSW Trigger.

*Base ARObject*

*Class* **SwcBswSynchronizedModeGroupPrototype**

<span id="page-113-2"></span>module or cluster.

*Aggregated by* [SwcBswMapping](#page-112-1)[.synchronizedModeGroup](#page-112-5)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

<span id="page-114-1"></span>**[constr\_10301] Existence of the instanceRef in the role [SwcBswSynchro](#page-113-1)[nizedTrigger](#page-113-1).[swcTrigger](#page-113-5)** dFor each [SwcBswSynchronizedTrigger](#page-113-1), the instanceRef in the role [swcTrigger](#page-113-5) shall exist **[at the time when the config-](#page-13-3)**

<span id="page-114-0"></span>**[TPS\_BSWMDT\_04028] Determination of argument names for BSW functions called via ports** dIn the case of functions calls via ports over the RTE, the RTE API generator shall determine the name of function arguments (for declaration purposes

This rule applies to [PortDefinedArgumentValue](#page-319-1) and "ordinary" port operation ar-

If a [SwcBswRunnableMapping](#page-112-0) exists, the above rule supersedes the definition of any argument identifiers by the attribute(s) [RunnableEntity](#page-325-0).[argument](#page-325-3).c*[\(RS\\_-](#page-17-1)*

The meta-model elements involved in this rule are shown in the following diagram.

115 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

only) from the signature of the [BswModuleEntry](#page-34-0) referred via the mapping.

The name of the function arguments shall be taken (in the given order) from

- [SwServiceArg](#page-39-1)s (according to the given order) defined in the

- [OperationInvokedEvent](#page-318-0) that in turn references the

- [ClientServerOperation](#page-303-0) that belongs to the - [ClientServerInterface](#page-302-0) that types the

**[uration of the BSW module is finished](#page-13-3)**.c*()*

The rule is:

- the [shortName](#page-322-0)s of the

- [BswModuleEntry](#page-34-0) referenced by the - [BswModuleEntity](#page-72-1) mapped in the - [SwcBswRunnableMapping](#page-112-0) to the - [RunnableEntity](#page-325-0) referenced by the

- [PortPrototype](#page-320-0) in question.

guments as well.

*[BSWMD\\_00039\)](#page-17-1)*

BswModuleEntity

+bswEntity 0..1

BswModuleEntry

+implementedEntry 0..1

SwServiceArg

«atpVariation,atpSplitable» +argument 0..\* {ordered}

> 

-

SwcBswRunnableMapping

RunnableEntity

+startOnEvent 0..1

+swcRunnable 0..1

RTEEvent

OperationInvokedEvent

ArgumentDataPrototype

«atpVariation,atpSplitable» +argument 0..\* {ordered}

> 

«instanceRef» +operation 0..1

ClientServerOperation

-

**Figure 6.18: Mapping of function arguments between an SWC and a BSW module.**

All mappings for one component/module are aggregated in [SwcBswMapping](#page-112-1) which belongs to the CommonStructure of the meta-model. The mapping is considered as an add-on to the internal behavior (because it is mainly required to set up the RTE) but can be specified as a separate artifact which can be referred by the [Implementation](#page-129-0)

<span id="page-115-0"></span>**[TPS\_BSWMDT\_04138] Determination of the [BswModuleEntry](#page-34-0) symbol** dThe symbol of the [BswModuleEntry](#page-34-0) is composed as following:

<bsnp> the [BswModuleDescription](#page-28-3) shortName if no [BswSchedulerNamePre](#page-88-3)[fix](#page-88-3) is defined or the value of the symbol attribute of the [BswSchedulerNamePrefix](#page-88-3)

<name> is the substring after "<bsnp>\_" of the [BswModuleEntry](#page-34-0) [shortName](#page-322-0) re-

116 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

of the module. Therefore [SwcBswMapping](#page-112-1) is derived from [ARElement](#page-295-1).

of the [BswModuleEntity](#page-72-1) if a [BswSchedulerNamePrefix](#page-88-3) is defined,

PortDefinedArgumentValue

<bsnp>[\_<vi>\_<ai>]\_<name> where:

<vi> is the [vendorId](#page-130-3) of the BSW module,

ferred as [implementedEntry](#page-73-0).

<ai> is the [vendorApiInfix](#page-122-1) of the BSW module,

+portArgValue 0..\* {ordered}

PortAPIOption

PortPrototype

+port 0..1

PPortPrototype

«isOfType»

{redefines atpType}

«atpVariation,atpSplitable»

+operation 0..\*

AbstractProvidedPortPrototype

PortInterface

+providedInterface 0..1

ClientServerInterface

However if <bsnp>\_ is not the prefix of the related [BswModuleEntry](#page-34-0) [shortName](#page-322-0)

This synchronization mechanism between software components and BSW modules is

<span id="page-116-0"></span>**[constr\_4039] Semantics of [SwcBswMapping](#page-112-1)** dAn [SwcBswMapping](#page-112-1) is only valid, if the referred [SwcInternalBehavior](#page-337-0) is aggregated by a [ServiceSwComponent-](#page-329-0)[Type](#page-329-0), [EcuAbstractionSwComponentType](#page-307-0) or [ComplexDeviceDriverSwCompo-](#page-304-0)

<span id="page-116-2"></span>**[constr\_4084] Consistency of references of [InternalBehavior](#page-66-0)** dThe [SwcIn](#page-337-0)[ternalBehavior](#page-337-0) referenced by [SwcBswMapping](#page-112-1).[swcBehavior](#page-112-7) in the [SwcB](#page-112-1)[swMapping](#page-112-1) determined by [SwcImplementation](#page-337-1).[swcBswMapping](#page-130-4) shall be identical to the [SwcInternalBehavior](#page-337-0) referenced by [SwcImplementation](#page-337-1).[behavior](#page-337-2).c*()*

<span id="page-116-3"></span>**[constr\_4085] Consistency of references of [InternalBehavior](#page-66-0)** dThe [BswIn](#page-67-0)[ternalBehavior](#page-67-0) referenced by [SwcBswMapping](#page-112-1).[bswBehavior](#page-112-8) in the [SwcB](#page-112-1)[swMapping](#page-112-1) determined by [BswImplementation](#page-122-0).[swcBswMapping](#page-130-4) shall be identical to the [BswInternalBehavior](#page-67-0) referenced by [BswImplementation](#page-122-0).[behavior](#page-122-2).c*()*

<span id="page-116-1"></span>**[constr\_4071] Synchronized runnables and schedulable entities shall be consistent** dIn the case that a [RunnableEntity](#page-325-0) is mapped to a [BswCalledEntity](#page-76-1) or [BswSchedulableEntity](#page-77-3) the RTE Generator emits an Entry Point Prototype only for the [BswCalledEntity](#page-76-1) or the [BswSchedulableEntity](#page-77-3) (depending on the specified events for SWC resp. BSW). The [SwcBswRunnableMapping](#page-112-0) instance controlling this case is only valid if several attributes of the mapped [RunnableEntity](#page-325-0) and [BswSchedulableEntity](#page-77-3) are consistent, especially all of the following constraints

• [swcRunnable](#page-112-4).[symbol](#page-328-4) shall be identical to the symbol of [bswEntity](#page-112-3) as defined

• [swcRunnable](#page-112-4).[minimumStartInterval](#page-72-4) shall be identical to [bswEntity](#page-112-3)[.](#page-72-4)

• [swcRunnable](#page-112-4).[canBeInvokedConcurrently](#page-325-4) shall be identical to [bswEn-](#page-112-3)

• [swcRunnable](#page-112-4).[swAddrMethod](#page-72-5) shall either be empty or shall have identical attributes as the [SwAddrMethod](#page-146-0) defined via [bswEntity](#page-112-3).[swAddrMethod](#page-72-5). This is required to ensure a unique configuration for the memory segment of the under-

• [swcRunnable](#page-112-4).[activationReason](#page-72-3) and [bswEntity](#page-112-3).[activationReason](#page-72-3) shall have identical [shortName](#page-322-0) if they define the same [bitPosition](#page-309-2) and shall

117 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

have identical [bitPosition](#page-309-2) if they define the same [shortName](#page-322-0)

apply to the attributes of the given instance of [SwcBswRunnableMapping](#page-112-0):

then <name> is identical to [BswModuleEntry](#page-34-0).[shortName](#page-322-0).

Please note also the SWS\_RTE for further details.c*()*

limited to the relevant parts of the basic software:

[nentType](#page-304-0).c*()*

Further constraints are:

in [\[TPS\\_BSWMDT\\_04138\]](#page-115-0).

[minimumStartInterval](#page-72-4).

lying code entity.

[tity](#page-112-3).[implementedEntry](#page-73-0).[isReentrant](#page-34-5).

Please note also the SWS\_RTE for further details.c*()*

behaviors in [SwcBswMapping](#page-112-1).c*()*

mapped to partitions and cores.

<span id="page-117-1"></span>**[constr\_4040] Synchronized mode groups shall have same type** d[SwcBswSyn](#page-113-0)[chronizedModeGroupPrototype](#page-113-0) can only refer to equally typed [ModeDeclara](#page-44-0)[tionGroupPrototype](#page-44-0)s, i.e. which have identical [ModeDeclarationGroup](#page-44-1)s.c*()*

<span id="page-117-2"></span>**[constr\_4041] Synchronized mode groups shall have same context** dThe mapping defined by [SwcBswSynchronizedModeGroupPrototype](#page-113-0) implies that the component providing the one mode group prototype is also mapped to the module which provides the other mode group prototype by means of synchronizing their respective

<span id="page-117-3"></span>**[constr\_4042] Synchronized triggers shall have same context** dThe mapping defined by [SwcBswSynchronizedTrigger](#page-113-1) implies that the component providing the one trigger is also mapped to the module which provides the other trigger by means of

<span id="page-117-5"></span>**[constr\_4064] Synchronized triggers shall implement same policy** dThe mapping defined by [SwcBswSynchronizedTrigger](#page-113-1) is only valid if the attribute [SwcBswSyn](#page-113-1)[chronizedTrigger](#page-113-1).[swcTrigger](#page-113-5).[swImplPolicy](#page-47-3) has the same value as the at-

The next constraint is to avoid conflicts in generated header files for the same reason

<span id="page-117-4"></span>**[constr\_4058] Different mode groups in mapped BSWM and SWC shall have different names** dIf an [SwcInternalBehavior](#page-337-0) is mapped to a [BswInternalBehav](#page-67-0)[ior](#page-67-0) the corresponding SWC and BSW module descriptions may not refer to different [ModeDeclarationGroup](#page-44-1)s having the same [shortName](#page-322-0) but different elements. This holds especially if these mode groups are not synchronized but used independently.c*()*

There a valid use cases in which parts of a given BSW module are executed on different partitions related to different processor cores within one ECU (see [\[RS\\_BSWMD\\_00068\]](#page-18-11) and [\[16\]](#page-10-15)). This includes the case, that on a given ECU different services of the same module run within different partitions and also the case, that on the same ECU the same service is available within different partitions.

In a BSWMD there is no strict information on the association of software entities to partitions or processor cores. This information is added later in the ECU configuration phase through the mapping of [BswEvent](#page-90-0)s to OS tasks which in turn are mapped to OsApplications which are assigned to a partition and/or processor core (see [\[18\]](#page-11-0)). The [BswModuleEntity](#page-72-1)-s that are driven by these [BswEvent](#page-90-0)s are then indirectly

Note that under certain circumstances (e.g. no memory protection, reentrancy) it is possible to use [BswModuleEntity](#page-72-1)-s and [BswOperationInvokedEvent](#page-99-0)s that are

118 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

tribute [SwcBswSynchronizedTrigger](#page-113-1).[bswTrigger](#page-113-4).[swImplPolicy](#page-47-3).c*()*

synchronizing their respective behaviors in [SwcBswMapping](#page-112-1).c*()*

as constraint [\[constr\\_4059\]](#page-46-3) does within one module (see [5.2\)](#page-43-0):

<span id="page-117-0"></span>**6.12 BSW Behavior Distributed over Partitions**

not mapped to tasks but still can be accessed from several partitions (see [\[16\]](#page-10-15) for

Likewise, the information whether a service is potentially called across partition boundaries is added via ECU configuration of the BSW Scheduler (in case of BSW communication) or via port connectors created at ECU configuration time (in case of AUTOSAR

Nonetheless the [BswInternalBehavior](#page-67-0) shall be prepared for such a configuration because pieces of a module's code that potentially will run in different partitions and shall be explicitly mapped to different tasks have to be driven by separate [BswEvent](#page-90-0)s. In addition, it is useful to distinguish the communication behavior of a [BswModuleEn](#page-72-1)[tity](#page-72-1) per partition, for example if it sends out data when running on one processor core and receives them when running on another core. Such information may be needed for the fine grained configuration of the RTE and IOC as well as for documentation,

<span id="page-118-0"></span>**[TPS\_BSWMDT\_04108] [BswInternalBehavior](#page-67-0) containing [BswModuleEntity](#page-72-1)s executed on different partitions** dIf a module is designed to let the same code entities (after proper ECU configuration) run in different partitions, each code entity shall be described by only one [BswModuleEntity](#page-72-1). In other words, for a given code

Furthermore, in case the behavior per partition shall be distinguished, the following

cess as part of the configuration of the "virtual" module EcuC, see [\[11\]](#page-10-10).

• Each potential partition context in which some of the contained [BswModuleEn](#page-72-1)[tity](#page-72-1)-s are able to run shall be modeled by an aggregation of an instance of meta-class [BswDistinguishedPartition](#page-120-0), see figure below. Note that this is an abstract notation and the concrete partition shall be defined later in the pro-

• The [BswEvent](#page-90-0)s starting the [BswModuleEntity](#page-72-1)s of this [BswInternalBehav](#page-67-0)[ior](#page-67-0) shall be separate per potential partition and - in case there are limitations shall indicate by the reference [BswEvent](#page-90-0).[contextLimitation](#page-90-4) to which parti-

• The [BswModuleCallPoint](#page-79-2)s of this [BswInternalBehavior](#page-67-0) shall - in case there are limitations - indicate by the reference [BswModuleCallPoint](#page-79-2).[con-](#page-79-3)

• The [BswVariableAccess](#page-83-1) elements of this [BswInternalBehavior](#page-67-0) shall in case there are limitations - indicate by the reference [BswVariableAccess](#page-83-1)[.](#page-83-3)

<span id="page-118-1"></span><sup>5</sup>The code has the possibility to retrieve information on which processor core it is running - see [\[16\]](#page-10-15)

119 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

details).

Services).

timing and call tree analysis.[5](#page-118-1)

In particular, the following rules can be stated:

tion they are allowed to be mapped.

and/or by which event it was started, see [6.8.](#page-101-0)

there shall be no separate [BswModuleEntity](#page-72-1)-s per partition.

[textLimitation](#page-79-3) in which partitions they are used.

[contextLimitation](#page-83-3) in which partitions they are accessed.

elements shall be provided in the module's [BswInternalBehavior](#page-67-0):

Note that no [BswOperationInvokedEvent](#page-99-0) and no [BswModuleClientServerEn](#page-55-2)[try](#page-55-2) are needed for a function that is provided only for callers within one partition.

Furthermore, this rule is not applicable for [BswCalledEntity](#page-76-1)-s that shall always run

BswInternalBehavior

AbstractEvent BswEvent

«atpVariation,atpSplitable» +event 0..\*

> Referrable BswModuleCallPoint

+contextLimitation

+contextLimitation

+contextLimitation

0..\*

0..\*

0..\*

Referrable BswVariableAccess

in the task context of the caller.c*[\(RS\\_BSWMD\\_00068\)](#page-18-11)*

+startsOnEvent 0..1

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+callPoint 0..\*

0..\*

0..\*

**Figure 6.19: Usage of [BswDistinguishedPartition](#page-120-0).**

<span id="page-119-0"></span>**[TPS\_BSWMDT\_04109] [BswInternalBehavior](#page-67-0) for the same AUTOSAR Service provided on different partitions** dIf a module is designed to implement an AUTOSAR Service - represented as a particular [ServiceSwComponentType](#page-329-0) - which shall run (after proper ECU configuration) by the same code on several different BSW partitions in explicitly mapped tasks, then it is enough to define for each [RunnableEntity](#page-325-0) one [SwcBswRunnableMapping](#page-112-0) and one mapped [BswModuleEntity](#page-72-1). However, the

This rule does not apply for those [RTEEvent](#page-320-1)s and their corresponding [RunnableEn-](#page-325-0)

Rule [\[TPS\\_BSWMDT\\_04108\]](#page-118-0) applies in addition, if the behavior of the involved [BswModuleEntity](#page-72-1)-s shall be distinguished per partition.c*[\(RS\\_BSWMD\\_00068\)](#page-18-11)*

120 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+dataReceivePoint

+dataSendPoint

necessary [RTEEvent](#page-320-1)s shall be different for each potential partition.

[tity](#page-325-0)-s and [BswModuleEntity](#page-72-1)-s which shall not be mapped to tasks.

ExecutableEntity BswModuleEntity

«atpVariation,atpSplitable» +entity 0..\*

AUTOSAR CP R22-11

InternalBehavior

Referrable

BswDistinguishedPartition

«atpVariation,atpSplitable»

+distinguishedPartition 0..\*

*Class* **BswDistinguishedPartition**

*Base ARObject*, *[Referrable](#page-322-1)*

shared BSW code.

*Aggregated by* [BswInternalBehavior.](#page-67-0)[distinguishedPartition](#page-68-4)

referred [BswDistinguishedPartition](#page-120-0).c*()*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

<span id="page-120-0"></span>enclosing BswModuleBehavior can be executed.

*Note* Each instance of this meta-class represents an abstract partition in which context the code of the

**Table 6.49: BswDistinguishedPartition**

<span id="page-120-1"></span>**[constr\_4083] [BswDistinguishedPartition](#page-120-0) shall be used only in the context of a particular [BswInternalBehavior](#page-67-0)** dAll instances of [BswEvent](#page-90-0), [BswModule-](#page-79-2)[CallPoint](#page-79-2) and [BswVariableAccess](#page-83-1) which refer to a [BswDistinguishedPar](#page-120-0)[tition](#page-120-0) shall belong to the same [BswInternalBehavior](#page-67-0) that also aggregates the

121 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The intended use case is to distinguish between several partitions in order to implement different behavior per partition, for example to behave either as a master or satellite in a multicore ECU with

The template elements to be used by the developer in order to document the actual implementation of a BSW module or cluster are very similar to what is needed for the same purpose in the case of SWCs. Therefore it is based on the CommonStructure part or the meta-model. This includes also the documentation of resource consumption. The generic classes of the meta-model used to document implementation and resource consumption are described in chapter [8](#page-127-0) and chapter [9](#page-138-0) in this document.

There are however some special features in describing the implementation of BSW. This is the purpose of the meta-class [BswImplementation](#page-122-0) (see Figure [7.1](#page-121-2) and the

> +hwElement \*

> > +behavior 0..1

<span id="page-121-0"></span>**7 BSW Implementation**

BswImplementation + arReleaseVersion: RevisionLabelString [0..1] + vendorApiInfix: Identifier [0..1]

Implementation::Implementation

+ programmingLanguage: ProgramminglanguageEnum [0..1] + swVersion: RevisionLabelString [0..1] + usedCodeGenerator: String [0..1] + vendorId: PositiveInteger [0..1]

ARElement

+moduleDescription

<span id="page-121-2"></span>+recommendedConfiguration

**Figure 7.1: Overview of class BswImplementation**

122 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+preconfiguredConfiguration

+vendorSpecificModuleDef

0..\*

0..\*

0..\*

0..1

<span id="page-121-1"></span>**7.1 Overview**

following class table).

AUTOSAR CP R22-11

InternalBehavior

ARElement HwDescriptionEntity

ARElement

ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

BswBehavior::BswInternalBehavior

EcuResourceTemplate::HwElement

ECUCDescriptionTemplate:: EcucModuleConfigurationValues + ecucDefEdition: RevisionLabelString [0..1] + implementationConfigVariant: EcucConfigurationVariantEnum [0..1] + postBuildVariantUsed: Boolean [0..1]

ECUCParameterDefTemplate::EcucModuleDef

«atpUriDef»

+definition 0..1

+refinedModuleDef 0..1

implementation is based. The numbering contains three levels (major, minor, revision) which are defined by

• since ARElement cannot be splitted, but we want supply the implementation later, the Bsw Implementation is not aggregated in BswBehavior

This relation is made as an association because • it follows the pattern of the SWCT

configuration values for this BswImplementation. If the BswImplementation represents a cluster of several modules, more than one EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at most one such element can be referred.

configuration values for this module or module cluster.

on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a vendor specific name. This parameter is used to specify the vendor specific name. In total, the implementation specific API name is generated as follows: <Module Name>\_<vendorId>\_ <vendorApiInfix>\_<API name from

E.g. assuming that the vendorId of the implementer is 123 and the implementer chose a vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS

This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for modules with

will translate to Can\_123\_v11r456\_Write.

\* ref Reference to the set of preconfigured (i.e. fixed)

**Tags:**xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

*Class* **BswImplementation**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

<span id="page-122-4"></span>[EcucModule](#page-307-1) [ConfigurationValues](#page-307-1)

<span id="page-122-5"></span><span id="page-122-1"></span>[EcucModule](#page-307-1) [ConfigurationValues](#page-307-1)

<span id="page-122-3"></span>arRelease Version

preconfigured Configuration

recommended Configuration

the same BswBehavior.

*PackageableElement*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation

**Tags:**atp.recommendedPackage=BswImplementations

<span id="page-122-2"></span>behavior [BswInternalBehavior](#page-67-0) 0..1 ref The behavior of this implementation.

*Note* Contains the implementation specific information in addition to the generic specification (BswModule

*Base [ARElement](#page-295-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-312-0)*, *[Implementation](#page-129-0)*, *MultilanguageReferrable*,

<span id="page-122-0"></span>Description and BswBehavior). It is possible to have several different BswImplementations referring to

RevisionLabelString 0..1 attr Version of the AUTOSAR Release on which this

vendorApiInfix Identifier 0..1 attr In driver modules which can be instantiated several times

5

123 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

SWS>.

upper multiplicity =1.

See also SWS\_BSW\_00102.

AUTOSAR.

• the vendor specific EcucModuleDef used in this BswImplementation if it represents a single

• several EcucModuleDefs used in this Bsw Implementation if it represents a cluster of

• one or no EcucModuleDefs used in this Bsw Implementation if it represents a library

module

modules

**Tags:**xml.roleWrapperElement=true

4

**Table 7.1: BswImplementation**

<span id="page-123-5"></span>**[constr\_10302] Existence of attribute [BswImplementation](#page-122-0).[arReleaseV](#page-122-3)[ersion](#page-122-3)** dFor each [BswImplementation](#page-122-0), the attribute [arReleaseVersion](#page-122-3) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

<span id="page-123-6"></span>**[constr\_10303] Existence of the reference in the role [BswImplementation](#page-122-0)[.](#page-122-2) [behavior](#page-122-2)** dFor each [BswImplementation](#page-122-0), the reference in the role [behavior](#page-122-2) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

<span id="page-123-0"></span>**[TPS\_BSWMDT\_04030] [BswImplementation](#page-122-0).[arReleaseVersion](#page-122-3)** dThe inclusion of the AUTOSAR version information [arReleaseVersion](#page-122-3) is specific for AUTOSAR BSW and specified per instance of [BswImplementation](#page-122-0).c*[\(RS\\_BSWMD\\_00001,](#page-16-7)*

<span id="page-123-1"></span>**[TPS\_BSWMDT\_04031] Instances of [BswImplementation](#page-122-0)** dNote that in case a BSW module can potentially be used in multiple implementations on the same ECU (which means, that the code has to be there multiple times with the exception of shared libraries), for each module implementation there has to be a separate instance of [BswImplementation](#page-122-0). This allows to define name expansions required for global symbols via the attribute [vendorApiInfix](#page-122-1).c*[\(RS\\_BSWMD\\_00001,](#page-16-7) [RS\\_BSWMD\\_-](#page-16-9)*

<span id="page-123-3"></span>**[constr\_4099] Support of multiple instantiation** dIf a BSW Module supports multiple

Note: If a standardized BSW Module shall support multiple instantiation is defined by AUTOSAR and described in the according STMD. For more information see [\[11\]](#page-10-10). It is the responsibility of a BSW Module vendor to apply unique [vendorApiInfix](#page-122-1) values

<span id="page-123-4"></span>**[constr\_4100] Uniqueness of module implementation prefixes** dInside one ECU

124 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the Module implementation prefixes (Mip) of BSW Modules shall be unique.c*()*

instantiation the attribute [vendorApiInfix](#page-122-1) is mandatory.c*()*

Note: The definition of Mip is given in [SWS\_BSW\_00102]

<span id="page-123-2"></span>[EcucModuleDef](#page-308-0) \* ref Reference to

*Class* **BswImplementation**

vendorSpecific ModuleDef

**[finished](#page-13-3)**.c*()*

**[finished](#page-13-3)**.c*()*

*[RS\\_BSWMD\\_00025,](#page-16-9) [RS\\_BSWMD\\_00043\)](#page-17-14)*

*[00025,](#page-16-9) [RS\\_BSWMD\\_00043\)](#page-17-14)*

for its delivered modules.

The mechanism of [vendorApiInfix](#page-122-1)es can be seen as a special method of resolving

The notation "Wayx" in Figure [7.2](#page-124-1) and Figure [7.3](#page-124-2) describes that a different HW mechanism (e.g. register set) can be used to achieve the same functionality (e.g. calculation

Use-case for [vendorApiInfix](#page-122-1)es would be that the microcontroller on chip and an off chip device provide the same functionality like e.g. CanDriver capabilities. Here the

<span id="page-124-1"></span>**Figure 7.2: Example of a use case for [vendorApiInfix](#page-122-1)**

Non use-case for vendorApiInfixes would be that the microcontroller provides on chip for the calculation of a PWM different mechanisms for different channels. Here the

<span id="page-124-2"></span>**Figure 7.3: Example of a none use case for [vendorApiInfix](#page-122-1)**

<span id="page-124-0"></span>**[TPS\_BSWMDT\_04032] [Implementation](#page-129-0).[hwElement](#page-129-1)** dThe attribute [hwElement](#page-129-1) allows to document special hardware dependencies of a BSW module or cluster in addition to what can be expressed by the generic attribute [Implementation](#page-129-0).[re](#page-130-5)[sourceConsumption](#page-130-5)c*[\(RS\\_BSWMD\\_00009,](#page-16-12) [RS\\_BSWMD\\_00026\)](#page-16-13)* (see also chapter [9\)](#page-138-0). The intended use case of this attribute is to document hardware dependencies of BSW modules or clusters namely in the layers MCAL, ECU Abstraction or Complex

Finally it is possible to specify vendor specific configuration parameter definitions and predefined or recommended configuration parameter values within the scope of a BSW implementation and deliver them as part of a BSWMD. This is further explained in the

125 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

abstraction shall be done via the handled ChannelNumber of the PWM.

name conflicts. This aspect is further explained in [\[4\]](#page-10-3) [TR\_METH\_03010].

abstraction shall be done via the [vendorApiInfix](#page-122-1)es.

of a PWM output).

Drivers.

next chapter.

<span id="page-125-0"></span>**7.2 Configuration Parameter Definitions and Values as Part of a**

<span id="page-125-1"></span>**[TPS\_BSWMDT\_04033] Reference to vendor specific configuration parameters** dVendor specific configuration parameters are expressed by an association from [BswImplementation](#page-122-0) to [EcucModuleDef](#page-308-0).c*[\(RS\\_BSWMD\\_00007,](#page-16-14) [RS\\_BSWMD\\_-](#page-16-15)*

<span id="page-125-2"></span>**[TPS\_BSWMDT\_04034] Reference to predefined or recommended configuration values** dPredefined or recommended configuration parameter values are expressed by associations from [BswImplementation](#page-122-0) to [EcucModuleConfigurationValues](#page-307-1).c

The meta-classes [EcucModuleDef](#page-308-0) and [EcucModuleConfigurationValues](#page-307-1) are

Note that different implementations of the same [BswModuleDescription](#page-28-3) can have different predefined or recommended parameter values and different sets of vendor specific configuration parameters. Of course it is also possible that different implementations of the same module refer to the same configuration parameter definitions resp.

A [BswImplementation](#page-122-0) can either represent the implementation of a single module (or library) or the implementation of a cluster of modules. Therefore the following constraints hold for the multiplicities of the vendor specific configuration parameters and

<span id="page-125-3"></span>**[constr\_4047] Multiplicity of vendor specific configuration parameters** dThe association [BswImplementation](#page-122-0).[vendorSpecificModuleDef](#page-123-2) shall be implemented as reference to one or more instances of [EcucModuleDef](#page-308-0) if the underlying [BswMod](#page-28-3)[uleDescription](#page-28-3) has the [category](#page-313-0) BSW\_CLUSTER. In all other cases, it shall refer to exactly one instance of [EcucModuleDef](#page-308-0) (the one belonging to this module).c

<span id="page-125-4"></span>**[constr\_4048] Multiplicity of preconfigured values** dThe association [BswImple](#page-122-0)[mentation](#page-122-0).[preconfiguredConfiguration](#page-122-4) shall be implemented as reference to zero or more different instances of [EcucModuleConfigurationValues](#page-307-1) if the underlying [BswModuleDescription](#page-28-3) has the [category](#page-313-0) BSW\_CLUSTER. In all other cases, it shall refer to at most one instance of [EcucModuleConfigurationValues](#page-307-1)

In order to specify the roles of predefined or recommended parameter values and distinguish them from the parameter value sets used finally in the ECU configuration, the following constraints hold for the enumeration attribute [EcucModuleConfigura](#page-307-1)[tionValues](#page-307-1).[implementationConfigVariant](#page-308-1) (see [\[11\]](#page-10-10) for definition and further

126 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**BSWMD**

predefined configuration values:

(the one belonging to this module).c*()*

usage of this attribute in the ECU configuration):

*()*

*[00027,](#page-16-15) [RS\\_BSWMD\\_00035,](#page-17-15) [RS\\_BSWMD\\_00050\)](#page-17-16)*

*[\(RS\\_BSWMD\\_00007,](#page-16-14) [RS\\_BSWMD\\_00032,](#page-17-17) [RS\\_BSWMD\\_00033\)](#page-17-18)*

specified in the ECU Configuration Specification document [\[11\]](#page-10-10).

to the same predefined or recommended configuration parameter values.

<span id="page-126-2"></span>**[constr\_4045] [implementationConfigVariant](#page-308-1) of preconfigured configuration** dAn [EcucModuleConfigurationValues](#page-307-1) element with the [implementationCon](#page-308-1)[figVariant](#page-308-1) set to the value PreconfiguredConfiguration shall only be referenced in the role [preconfiguredConfiguration](#page-122-4) and no other value for [imple-](#page-308-1)

<span id="page-126-3"></span>**[constr\_4046] [implementationConfigVariant](#page-308-1) of recommended configuration** dAn [EcucModuleConfigurationValues](#page-307-1) element with the [implementationCon](#page-308-1)[figVariant](#page-308-1) set to the value RecommendedConfiguration shall only be referenced in the role [recommendedConfiguration](#page-122-5) and no other value for [implemen-](#page-308-1)

<span id="page-126-1"></span>**[TPS\_BSWMDT\_04035] Published parameter values** dSome AUTOSAR modules define so-called published parameters. A value of a published parameter cannot be set by the integrator, but has to be known. Thus the existence of published parameters always requires that their values have to be given as part of the [preconfiguredCon](#page-122-4)[figuration](#page-122-4).c*[\(RS\\_BSWMD\\_00024,](#page-16-16) [RS\\_BSWMD\\_00033,](#page-17-18) [RS\\_BSWMD\\_00043\)](#page-17-14)*

<span id="page-126-0"></span>**[TPS\_BSWMDT\_04036] Back-reference from [EcucModuleConfigurationVal](#page-307-1)[ues](#page-307-1)** dIn addition the [EcucModuleConfigurationValues](#page-307-1) from the ECU Configuration Template can refer to the [BswImplementation](#page-122-0) for which it defines the configuration parameters. This relation is intended to be used by the integrator or tester to indicate for which [BswImplementation](#page-122-0) an actual ECU configuration has been set

127 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[mentationConfigVariant](#page-308-1) is allowed in this role.c*()*

[tationConfigVariant](#page-308-1) is allowed in this role.c*()*

up.c*[\(RS\\_BSWMD\\_00001\)](#page-16-7)*

This chapter explains, how the implementation details of AUTOSAR Software Components and Basic Software can be described. While AUTOSAR contains various component types, only Atomic Software Components and Basic Software Modules possess an [Implementation](#page-129-0). In the meta model this means that [Implementation](#page-129-0) can be provided for [AtomicSwComponentType](#page-298-0) or its derived classes and [BswMod-](#page-28-3)

On the other hand, compositions simply structure and encapsulate their contained components in a hierarchical manner, without adding any implementation relevant behavior or functionality. So they cannot be implemented directly. Instead, the leaf components in such a composition tree which by definition are again atomic, are imple-

The [Implementation](#page-129-0) class shown in Figure [8.1](#page-128-0) serves the following main purposes:

• provide information about the resource consumption (chapter [9\)](#page-138-0)

• specify data to support measurement and calibration tools (chapter [10\)](#page-170-0)

128 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-127-2"></span>**8.2 Implementation Description Overview**

• link to code (source code, object code) (chapter [8.5\)](#page-131-0)

• specify required and generated artifacts (chapter [8.6\)](#page-132-0)

• specify the compiler (chapter [8.7\)](#page-135-0)

• specify the linker (chapter [8.8\)](#page-135-1)

<span id="page-127-0"></span>**8 Implementation**

<span id="page-127-1"></span>**8.1 Introduction**

[uleDescription](#page-28-3) only.

mented.

ARElement

«enumeration» ProgramminglanguageEnum

«atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+requiredGeneratorTool

+generatedArtifact

+requiredArtifact

+resourceConsumption

+codeDescriptor 0..\*

 c cpp java

> ---

-

 -

-

 -

«atpSplitable»

 -

<span id="page-128-0"></span>«atpVariation,atpSplitable»

**Figure 8.1: Overview of implementation description**

As the figure shows, [Implementation](#page-129-0) is derived from [ARElement](#page-295-1), i.e. it may be shipped as a separate engineering artifact, e.g. independent of the description of

The following table lists all attributes shown in Figure [8.1,](#page-128-0) thereby explaining the meaning of the remaining simple assertions and requirements of class [Implementation](#page-129-0).

129 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

 

+buildActionManifest

+swcBswMapping

+mcSupport 0..1

+linker 0..\*

+compiler 0..\*

0..1

0..1

Implementation

interfaces, ports and the component type.

+ programmingLanguage: ProgramminglanguageEnum [0..1] + swVersion: RevisionLabelString [0..1] + usedCodeGenerator: String [0..1] + vendorId: PositiveInteger [0..1]

AUTOSAR CP R22-11

Identifiable

Identifiable

Identifiable

Identifiable

ARElement HwDescriptionEntity HwElement

Identifiable

ARElement AtpStructureElement SwcBswMapping

> ARElement AtpBlueprint AtpBlueprintable

Code

 -

 -

 -

--- 

0..1

0..\*

+hwElement \*

0..\*

0..\*

-

ResourceConsumption

DependencyOnArtifact

Compiler + name: String [0..1] + options: String [0..1] + vendor: String [0..1] + version: String [0..1]

Linker + name: String [0..1] + options: String [0..1] + vendor: String [0..1] + version: String [0..1]

McSupportData

BuildActionManifest

software delivered with this implementation. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=buildActionManifest.buildActionManifest, buildActionManifest.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

integration of this Implementation by an associated generator tool. Note that this is an optional information since it might not always be in the scope of a single module or component to provide this information.

atp.Splitkey=generatedArtifact.shortName, generated

this implementation. The aggregtion is <<atpSplitable>>

Implementation model, this description will be added later

because in case of an already exisiting BSW

0..1 attr Programming language the implementation was created

in the process, namely at code generation time.

existance of another artifact (e.g. a library). This aggregation of DependencyOnArtifact is subject to variability with the purpose to support variability in the

atp.Splitkey=requiredArtifact.shortName, required

implementation might cause different dependencies, e.g.

implementations. Different algorithms in the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Artifact.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

this implementation.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=mcSupport

the number of used libraries.

Artifact.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

been released.

*Class Implementation* (abstract)

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

<span id="page-129-9"></span>buildAction Manifest

<span id="page-129-4"></span>generated Artifact

<span id="page-129-8"></span>programming Language

*Element*, *[Referrable](#page-322-1) Subclasses* [BswImplementation,](#page-122-0) [SwcImplementation](#page-337-1)

Programminglanguage

<span id="page-129-5"></span>Enum

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Note* Description of an implementation a single software component or module.

*Base [ARElement](#page-295-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *Packageable*

codeDescriptor [Code](#page-132-2) \* aggr Specifies the provided implementation code.

<span id="page-129-2"></span>compiler [Compiler](#page-135-3) \* aggr Specifies the compiler for which this implementation has

<span id="page-129-1"></span>hwElement HwElement \* ref The hardware elements (e.g. the processor) required for

<span id="page-129-7"></span>mcSupport [McSupportData](#page-173-1) 0..1 aggr The measurement & calibration support data belonging to

in.

**Tags:**

5

130 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-129-6"></span>linker [Linker](#page-136-3) \* aggr Specifies the linker for which this implementation has

requiredArtifact [DependencyOnArtifact](#page-133-1) \* aggr Specifies that this Implementation depends on the

<span id="page-129-0"></span>[BuildActionManifest](#page-136-2) 0..1 ref A manifest specifying the intended build actions for the

**Tags:**

been released

<span id="page-129-3"></span>[DependencyOnArtifact](#page-133-1) \* aggr Relates to an artifact that will be generated during the

**Tags:**

generate additional artifacts during integration. **Stereotypes:** atpSplitable; atpVariation

GeneratorTool.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=requiredGeneratorTool.shortName, required

are described within the ResourceConsumption class.

**Tags:**atp.Splitkey=resourceConsumption.shortName

behavior to be attached to an implementation description (for AUTOSAR Service, ECU Abstraction and Complex Driver Components). It is up to the methodology to define whether this reference has to be set for the Swc- or Bsw

contains three levels (like major, minor, patch), its values

4

<span id="page-130-6"></span>[DependencyOnArtifact](#page-133-1) \* aggr Relates this Implementation to a generator tool in order to

<span id="page-130-5"></span>[ResourceConsumption](#page-139-0) 0..1 aggr All static and dynamic resources for each implementation

[SwcBswMapping](#page-112-1) 0..1 ref This allows a mapping between an SWC and a BSW

<span id="page-130-7"></span>swVersion RevisionLabelString 0..1 attr Software version of this implementation. The numbering

**Table 8.1: Implementation**

For some of the attributes mentioned below it is ambiguous whether they describe a requirement on the target environment or whether they are assertions made by the particular component implementation. The [Implementation](#page-129-0) description's [compiler](#page-129-2) attribute is an example for this: does it describe a requirement for source code to be compiled with the named compiler, or is this simply information which compiler was used in the process of creating an object file? The simple answer is: if possible, this is derived from the context. Otherwise the attribute needs to have proper documentation. For the [compiler](#page-129-2) example just mentioned, the situation is straightforward: for source code, the attribute describes a requirement, for object code it is documented

<span id="page-130-2"></span>**[TPS\_BSWMDT\_04039] Association of an [Implementation](#page-129-0) with a component or module** dProbably the most important information in [Implementation](#page-129-0) is which Atomic Software Component or BSW Module is actually implemented. Implementations are actually given for a particular component behavior, specified through the class [SwcInternalBehavior](#page-337-0) respectively [BswInternalBehavior](#page-67-0). The contents

131 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

information. The same needs to be applied to all attributes in this section.

<span id="page-130-1"></span>**8.4 Implementation of a Software Component**

[String](#page-329-2) 0..1 attr Optional: code generator used.

<span id="page-130-3"></span>vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

**Stereotypes:** atpSplitable

Implementtion or for both.

are vendor specific.

AUTOSAR vendor list

**Tags:**

*Class Implementation* (abstract)

<span id="page-130-0"></span>**8.3 Assertions and Requirements**

required GeneratorTool

resource Consumption

<span id="page-130-4"></span>swcBsw Mapping

<span id="page-130-8"></span>usedCode Generator

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription

«atpSplitable»

+internalBehavior 0..\*

of such a behavior are not of interest here, but it in turn is associated with a single [AtomicSwComponentType](#page-298-0) or [BswModuleDescription](#page-28-3).c*[\(RS\\_BSWMD\\_00001\)](#page-16-7)*

SwcImplementation BswImplementation

AtpStructureElement InternalBehavior

SwcInternalBehavior BswInternalBehavior

**Figure 8.2: An implementation is associated with a single software component or mod-**

When a component is released the descriptions are accompanied by actual implementation code. This code can come in different ways: Source code in C, C++ or Java,

<span id="page-131-1"></span>**[TPS\_BSWMDT\_04040] [Implementation](#page-129-0).[codeDescriptor](#page-129-3)** dFor each available form of component code a [Code](#page-132-2) element is used. For each [codeDescriptor](#page-129-3), all relevant artifacts are then referenced through the attribute [artifactDescriptor](#page-132-4) (class [AutosarEngineeringObject](#page-134-0)) which in turn references to a catalog of available files through a set of attributes as shown below. If for instance a component implementation is given as source code only, then the respective [Implementation](#page-129-0) would contain exactly one [codeDescriptor](#page-129-3), whose [artifactDescriptor](#page-132-4).[category](#page-313-0) attribute would denote the files to be source files.c*[\(RS\\_BSWMD\\_00001,](#page-16-7) [RS\\_BSWMD\\_00025\)](#page-16-9)*

132 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

.

Figure [8.3](#page-132-3) shows how an [Implementation](#page-129-0) is linked to [Code](#page-132-2).

<span id="page-131-2"></span><sup>1</sup>Delivery of executable code is currently not supported by AUTOSAR.

+behavior 0..1 +behavior 0..1

 -

--- 

-

SwComponentType

AtomicSwComponentType

«atpVariation,atpSplitable»

+internalBehavior 0..1

**ule**

<span id="page-131-0"></span>**8.5 Linking to Code**

object code or even executable code[1](#page-131-2)

Implementation

ARElement

ARElement

Identifiable

\* aggr Refers to the artifact belonging to this code descriptor.

files in its configuration files.

header files the function declarations of callback functions are provided to a service module. With this information the service module can include the appropriate header

Implementation

Code

EngineeringObject

<span id="page-132-3"></span>**Figure 8.3: An [Implementation](#page-129-0) references the code artifacts through the [Code](#page-132-2) class**

*Note* A generic code descriptor. The type of the code (source or object) is defined via the category attribute of

callbackHeader [ServiceNeeds](#page-229-1) \* ref The association callbackHeader describes in which

**Table 8.2: Code**

An implementation can generally depend on other artifacts, e.g. files. Such files could

<span id="page-132-1"></span>**[TPS\_BSWMDT\_04041] [DependencyOnArtifact](#page-133-1)** dThis is described by the class [DependencyOnArtifact](#page-133-1) which relates to meta-information via the class [AutosarEngineeringObject](#page-134-0).c*[\(RS\\_BSWMD\\_00034,](#page-17-19) [RS\\_BSWMD\\_00037,](#page-17-20) [RS\\_-](#page-17-21)*

133 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AutosarEngineeringObject

+artifactDescriptor 0..\*

+codeDescriptor 0..\*

+ category: NameToken + domain: NameToken [0..1] + revisionLabel: RevisionLabelString [0..\*]

<span id="page-132-2"></span>+ shortLabel: NameToken

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

for example be required header, configuration or library files.

the associated engineering object. *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

*Aggregated by [Implementation](#page-129-0)*[.codeDescriptor](#page-129-3)

<span id="page-132-5"></span><span id="page-132-4"></span>[Object](#page-134-0)

<span id="page-132-0"></span>**8.6 Dependencies**

*[BSWMD\\_00044\)](#page-17-21)*

This is shown in Figure [8.4.](#page-133-2)

[AutosarEngineering](#page-134-0)

*Class* **Code**

artifact Descriptor

EngineeringObject

+ category: NameToken + domain: NameToken [0..1] + revisionLabel: RevisionLabelString [0..\*]

+ shortLabel: NameToken

Identifiable

AutosarEngineeringObject

<span id="page-133-2"></span>**Figure 8.4: Dependencies of an [Implementation](#page-129-0)**

<span id="page-133-0"></span>**[TPS\_BSWMDT\_04042] Usage of [DependencyOnArtifact](#page-133-1)** dThe class [Depen](#page-133-1)[dencyOnArtifact](#page-133-1) can be aggregated by [Implementation](#page-129-0) in several different roles. By this it can also be used to specify that a certain generator tool is required

For libraries, like e.g. a math.lib, the desired version numbers can be specified via the attribute [revisionLabel](#page-135-4), therefore trying to ensure compatibility. Note that the specification of version numbers and other attributes is a meta-information about certain artifacts which shall refer to a concrete catalog description.c*[\(RS\\_BSWMD\\_00034,](#page-17-19) [RS\\_BSWMD\\_00037,](#page-17-20) [RS\\_BSWMD\\_00044\)](#page-17-21)*This mechanism is described in more detail

*Aggregated by [Implementation](#page-129-0)*[.generatedArtifact,](#page-129-4) *[Implementation](#page-129-0)*[.requiredArtifact,](#page-129-5) *[Implementation](#page-129-0)*[.requiredGenerator](#page-130-6)

**Table 8.3: DependencyOnArtifact**

<span id="page-133-5"></span>**[constr\_10304] Existence of attribute [DependencyOnArtifact](#page-133-1).[usage](#page-133-3)** dFor each [DependencyOnArtifact](#page-133-1), the attribute [usage](#page-133-3) shall exist at least once **[at the](#page-13-3)**

134 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[time when the configuration of the BSW module is finished](#page-13-3)**.c*()*

<span id="page-133-1"></span>0..1 aggr The specified artifact needs to exist.

required.

\* attr Specification for which process step(s) this dependency is

DependencyOnArtifact + usage: DependencyUsageEnum [0..\*]

«enumeration» DependencyUsageEnum codegeneration compile link build execute

in the AUTOSAR Methodology, see [\[4\]](#page-10-3).

*Class* **DependencyOnArtifact**

[Tool](#page-130-6)

<span id="page-133-4"></span>[Object](#page-134-0)

<span id="page-133-3"></span>usage [DependencyUsage](#page-134-1) [Enum](#page-134-1)

artifact Descriptor

to integrate a module and/or that a certain artifact is generated.

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation *Note* Dependency on the existence of another artifact, e.g. a library. *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

[AutosarEngineering](#page-134-0)

+artifactDescriptor 0..1

*Enumeration* **DependencyUsageEnum**

*Aggregated by* [DependencyOnArtifact.](#page-133-1)[usage](#page-133-3)

*Class* **AutosarEngineeringObject**

*Base ARObject*, *[EngineeringObject](#page-134-2)*

*Class EngineeringObject* (abstract)

*Base ARObject*

[OnArtifact](#page-133-1)[.artifactDescriptor](#page-133-4) *Attribute Type Mult. Kind Note* – – – – –

*Literal Description*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation *Note* Enumeration describing the process steps a dependency is valid in.

<span id="page-134-1"></span>**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2 execute The object referred by the dependency is required at execution time. **Tags:**atp.EnumerationLiteralIndex=3 link The object referred by the dependency is required during linking. **Tags:**atp.EnumerationLiteralIndex=4

EngineeringObject for usage within AUTOSAR.

*Subclasses* [AutosarEngineeringObject,](#page-134-0) BuildEngineeringObject, Graphic

*Attribute Type Mult. Kind Note*

build The object referred by the dependency is required during the build process.

codegeneration The object referred by the dependency is required during code generation

<span id="page-134-0"></span>**Table 8.4: DependencyUsageEnum**

*Note* This denotes an engineering object being part of the process. It is a specialization of the abstract class

*Aggregated by* AclObjectSet.engineeringObject, *BuildActionEntity*.deliveryArtifact, [Code](#page-132-2)[.artifactDescriptor,](#page-132-4) [Dependency](#page-133-1)

<span id="page-134-2"></span>**Table 8.5: AutosarEngineeringObject**

*Note* This class specifies an engineering object. Usually such an object is represented by a file artifact. The

<span id="page-134-3"></span>category NameToken 1 attr This denotes the role of the engineering object in the

5

135 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The engineering object is uniquely identified by domain+category+shortLabel+revisionLabel.

properties of engineering object are such that the artifact can be found by querying an ASAM catalog file.

development cycle. Categories are such as • SWSRC for source code • SWOBJ for object code • SWHDR for a C-header file

**Tags:**xml.sequenceOffset=20

Further roles need to be defined via Methodology.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::EngineeringObject

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::EngineeringObject

compile The object referred by the dependency is required during compilation.

is stored. This allows to indicate various segments in the repository keeping the engineering objects. The domain may segregate companies, as well as automotive domains. Details need to be defined by the Methodology.

Attribute is optional to support a default domain.

that it is modeled as NameToken and not as Identifier

since in ASAM-CC it is also a NameToken.

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=10

engineering object.

4

domain NameToken 0..1 attr This denotes the domain in which the engineering object

<span id="page-135-4"></span>revisionLabel RevisionLabelString \* attr This is a revision label denoting a particular version of the

shortLabel NameToken 1 attr This is the short name of the engineering object. Note

**Table 8.6: EngineeringObject**

<span id="page-135-2"></span>**[TPS\_BSWMDT\_04043] [Compiler](#page-135-3)** dFor the specification of the used (or to be used)

*Note* Specifies the compiler attributes. In case of source code this specifies requirements how the compiler shall be invoked. In case of object code this documents the used compiler settings.

**Table 8.7: Compiler**

<span id="page-135-5"></span>**[TPS\_BSWMDT\_04044] [Linker](#page-136-3)** dFor the specification of the to be used linker the

136 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

compiler the [Compiler](#page-135-3) element shall be used:c*[\(RS\\_BSWMD\\_00010\)](#page-16-17)*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

name [String](#page-329-2) 0..1 attr Compiler name (like gcc). options [String](#page-329-2) 0..1 attr Specifies the compiler options.

version [String](#page-329-2) 0..1 attr Exact version of compiler executable.

vendor [String](#page-329-2) 0..1 attr Vendor of compiler.

*Attribute Type Mult. Kind Note*

*Class EngineeringObject* (abstract)

<span id="page-135-0"></span>**8.7 Compiler**

<span id="page-135-3"></span>*Class* **Compiler**

<span id="page-135-1"></span>**8.8 Linker**

*Aggregated by [Implementation](#page-129-0)*[.compiler](#page-129-2)

[Linker](#page-136-3) element shall be used:c*()*

<span id="page-136-3"></span>*Class* **Linker**

*Aggregated by [Implementation](#page-129-0)*[.linker](#page-129-6)

<span id="page-136-0"></span>**8.9 Build Action Manifest**

*Class* **BuildActionManifest**

**Tags:**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

buildAction Environment

*[\(RS\\_BSWMD\\_00001,](#page-16-7) [RS\\_BSWMD\\_00025\)](#page-16-9)*

xml.globalElement=false

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

vendor [String](#page-329-2) 0..1 attr Vendor of linker.

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest

<span id="page-136-2"></span>is the processing of ECUC parameter values.

*Referrable*, *PackageableElement*, *[Referrable](#page-322-1)*

atp.recommendedPackage=BuildActionManifests

*Attribute Type Mult. Kind Note* name [String](#page-329-2) 0..1 attr Linker name.

*Note* Specifies the linker attributes used to describe how the linker shall be invoked.

options [String](#page-329-2) 0..1 attr Specifies the linker options.

version [String](#page-329-2) 0..1 attr Exact version of linker executable.

**Table 8.8: Linker**

<span id="page-136-1"></span>**[TPS\_BSWMDT\_04085][Implementation](#page-129-0) refers to a [BuildActionManifest](#page-136-2)** dAn [Implementation](#page-129-0) can optionally be linked to a [BuildActionManifest](#page-136-2) in order to specify the intended build actions for the software delivered with this implementation.c

*Note* This meta-class represents the ability to specify a manifest for processing artifacts. An example use case

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-312-0)*, *Multilanguage*

buildAction BuildAction \* aggr This represents a particular action in the build chain.

**Tags:**

**Tags:**

BuildActionEnvironment \* aggr This represents a build action environment.

dynamicAction BuildAction \* ref This denotes an Action which is to be executed as part of

5

137 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

startAction BuildAction \* ref This specifies the list of actions to be performed at the

Point.shortLabel

the dynamic action set.

beginning of the process. **Tags:**xml.sequenceOffset=-90

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=buildAction.shortName, buildAction.variation

atp.Splitkey=buildActionEnvironment.shortName, build ActionEnvironment.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

after all other actions in the manifest were performed.

**Tags:**xml.sequenceOffset=-80

4

tearDownAction BuildAction \* ref This specifies the set of action which shall be performed

**Table 8.9: BuildActionManifest**

<span id="page-137-0"></span>**[TPS\_BSWMDT\_04086] Artifacts referred in [Implementation](#page-129-0) and/or [BuildAc](#page-136-2)[tionManifest](#page-136-2)** dIt should be noted that the [Implementation](#page-129-0) instance as well as the [BuildActionManifest](#page-136-2) instance can aggregate descriptive elements derived from meta-class [EngineeringObject](#page-134-2) which eventually represent file artifacts to be used by the integrator. These two sets of artifacts may differ but are not necessarily exclusive, i.e. it shall be allowed to describe the same artifact under [Implementation](#page-129-0) and

Especially, the element [Implementation](#page-129-0).[codeDescriptor](#page-129-3) is mandatory, so this element cannot be omitted even if an equivalent [EngineeringObject](#page-134-2) describing the code file is part of the [BuildActionManifest](#page-136-2).c*[\(RS\\_BSWMD\\_00001,](#page-16-7) [RS\\_-](#page-16-9)*

138 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The setup of such a manifest is further explained in [\[1\]](#page-10-0), see [TPS\_GST\_00294].

under [BuildActionManifest](#page-136-2) as well (of course not in contradiction).

*Class* **BuildActionManifest**

*[BSWMD\\_00025\)](#page-16-9)*

AUTOSAR software needs to be mapped on ECUs at some point during the development. Application Software Components can be basically mapped to any ECU available within the car. The mapping freedom is limited by the *System Constraints* [\[7\]](#page-10-6) and the available resources on each ECU. BSW Modules are present in each ECU which provides the corresponding service. The [ResourceConsumption](#page-139-0) element provides information about the needed resources concerning memory and execution time for

**Static resources** can only be allocated by one entity and stay with this entity. If the required amount of resources is bigger than the available resources the mapping does not fit physically. ROM is an example of a spare resource where obviously only the

**Dynamic resources** are shared and therefore can be allocated dynamically to different control threads over time. Processing time is a good example, where different tasks are given the processor for some time. If some runnable entity uses more processing time than originally planned, it can lead to functional failure. Also some sections of RAM can be seen as dynamic resources (e.g. stack, heap which grow and shrink dynamically).

In Figure [9.1,](#page-139-2) the meta-model of the [ResourceConsumption](#page-139-0) description is depicted.

<span id="page-138-3"></span>**[TPS\_BSWMDT\_04045] [Implementation](#page-129-0).[resourceConsumption](#page-130-5)** dThe [Re](#page-139-0)[sourceConsumption](#page-139-0) is attached to an [Implementation](#page-129-0). For each [Implemen](#page-129-0)[tation](#page-129-0), there is one [ResourceConsumption](#page-139-0) description.c*[\(RS\\_BSWMD\\_00001,](#page-16-7)*

139 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-138-0"></span>**9 ResourceConsumption**

each [SwcImplementation](#page-337-1) or [BswImplementation](#page-122-0).

Resources can be divided into static and dynamic resources.

amount of data can be stored that is provided by the storage capacity.

<span id="page-138-1"></span>**9.1 Static and Dynamic Resources**

<span id="page-138-2"></span>**9.2 Resource consumption overview**

*[RS\\_BSWMD\\_00005\)](#page-16-18)*

Implementation

ResourceConsumption

«atpSplitable»

 -

+memorySection 0..\*

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=accessCountSet, accessCountSet.variation

 -

Identifiable

--- 

+resourceConsumption 0..1

-

-

ExecutionTime

«atpVariation,atpSplitable» +executionTime 0..\*

Identifiable

«atpVariation,atpSplitable» +stackUsage 0..\*

A

<span id="page-139-2"></span>**Figure 9.1: Resource consumption overview**

As depicted by Figure [9.1,](#page-139-2) all resources are described within the [ResourceConsump-](#page-139-0)

[ExecutionTime](#page-161-0) (chapter [9.5\)](#page-155-0) and [StackUsage](#page-151-0) (chapter [9.4.2\)](#page-150-2) are used to provide information on the implementation specific resource usage of the [ExecutableEntity](#page-72-0) defined in the [InternalBehavior](#page-66-0) of SW-Component respectively in the [BswInter-](#page-67-0)

[MemorySection](#page-145-0) (chapter [9.3.2\)](#page-141-2) documents the resources needed to load the object

[HeapUsage](#page-154-0) (chapter [9.4.3\)](#page-153-0) describes the dynamic memory usage of the software.

*Aggregated by* EcuResourceEstimation.bswResourceEstimation, EcuResourceEstimation.rteResourceEstimation,

5

140 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[AccessCountSet](#page-58-3) \* aggr Set of access count values

<span id="page-139-0"></span>*[Implementation](#page-129-0)*[.resourceConsumption,](#page-130-5) StateDependentStartupConfig.resourceConsumption

**Tags:**

Point.shortLabel

StackUsage

Identifiable ExecutableEntity

> +executableEntity 0..1

> +executableEntity

0..1

+executableEntity

file containing the implementation on the ECU.

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Description of consumed resources by one implementation of a software.

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

0..\*

[nalBehavior](#page-67-0) of BSW Module.

*Class* **ResourceConsumption**

[tion](#page-139-0) meta-class.

<span id="page-139-1"></span>accessCount Set

ARElement

AUTOSAR CP R22-11

Identifiable

Identifiable HeapUsage

«atpVariation,atpSplitable»

+heapUsage 0..\*

Identifiable MemorySection

«atpVariation,atpSplitable»

implementation. The aggregation of executionTime is subject to variability with the purpose to support the

atp.Splitkey=executionTime.shortName, execution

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

4

**Tags:**

**Tags:**

**Tags:**

[SectionNamePrefix](#page-149-1) \* aggr A prefix to be used for the memory section symbol in the code.

**Tags:**

**Tags:**

<span id="page-140-2"></span>stackUsage [StackUsage](#page-151-0) \* aggr Collection of the stack memory usage for each runnable

**Table 9.1: ResourceConsumption**

141 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

implementation.

Implementation.

<span id="page-140-4"></span>executionTime [ExecutionTime](#page-161-0) \* aggr Collection of the execution time descriptions for this

<span id="page-140-3"></span>heapUsage [HeapUsage](#page-154-0) \* aggr Collection of the heap memory allocated by this

<span id="page-140-0"></span>memorySection [MemorySection](#page-145-0) \* aggr An abstract memory section required by this

*Class* **ResourceConsumption**

<span id="page-140-1"></span>sectionName Prefix

)

This sub-chapter describes how the static memory needs for the [Implementation](#page-129-0) are specified. This includes all memory needs of software for code or data both at the

• stack space needed in the task that activates an [ExecutableEntity](#page-72-0) of the

• dynamic heap-behavior of the software (in case the software uses malloc/free

Memory will be needed to load the object-file containing an implementation of the software on an ECU. In which kind of memory the code and data of the software have to be allocated has to be defined in an abstract (i.e. platform and compiler independent)

To support the integration and configuration of the software component or module the used (abstract) memory sections and their attributes have to be described also in XML

<span id="page-141-3"></span><sup>1</sup> This is often problematic in embedded and real-time systems: most software will only need static

142 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

memory blocks and stack-size but will not require dynamic memory allocation

<span id="page-141-0"></span>**9.3 Static Memory Needs**

<span id="page-141-2"></span>**9.3.2 Memory Sections**

class and at the instance level except for:

implementation (see chapter [9.4.2](#page-150-2) )

to get/free buffers from the heap, see chapter [9.4.3](#page-153-0)[1](#page-141-3)

way in the source code of the software according to [\[19\]](#page-11-1).

via the [MemorySection](#page-145-0) element from figure [9.2.](#page-142-2)

<span id="page-141-1"></span>**9.3.1 General**

 var code const calprm configData excludeFromFlash calibrationVariables

Identifiable

«atpVariation,atpSplitable» +memorySection 0..\*

--- 

+resourceConsumption 0..1

-

-

Identifiable

0..\* +executableEntity

Identifiable

«atpSplitable»

 -

 -

+swAddrMethod

+swAddrMethod

+swAddrmethod

0..1

0..1

0..1

«atpVariati... SwDataDefProps

**Figure 9.2: Meta-model related to the [MemorySection](#page-145-0)**

<span id="page-142-0"></span>**[TPS\_BSWMDT\_04046] Memory section name** d The actual section name is given by the [MemorySection](#page-145-0).[symbol](#page-146-1), if this attribute is missing the [MemorySection](#page-145-0).[short-](#page-322-0)[Name](#page-322-0) is taken as default (this is for backwards compatibility reasons). The section name of each [MemorySection](#page-145-0) instance shall be a part of the so-called memory allocation keyword used in preprocessor statements in the actual code.c*[\(RS\\_BSWMD\\_-](#page-16-18)*

For example for a memory section entered by the macro RTE\_START\_SEC\_VAR\_FAST\_8 the [MemorySection](#page-145-0).[symbol](#page-146-1) shall be

The preprocessor macros contain in addition so-called prefixes which set up a kind of name space and by default are equal to the [shortName](#page-322-0) of the enclosing [BswMod](#page-28-3)[uleDescription](#page-28-3) or the [AtomicSwComponentType](#page-298-0) (in the above example, the pre-

<span id="page-142-1"></span>**[TPS\_BSWMDT\_04047] Memory section prefix** dIt is possible to supersede these prefixes by more fine granular values using the meta-class [SectionNamePrefix](#page-149-1).c

There are basically two use cases to supersede the prefix of a memory allocation key

143 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• A Basic Software Module Description provides the description for a ICC1 or ICC2 cluster which still has a sub granularity in its memory allocation implemented.

ARElement Implementation

MemorySection + alignment: AlignmentType

<span id="page-142-2"></span>ExecutableEntity

ResourceConsumption

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

 -

 -

 -

> [0..1] + option: Identifier [0..\*] + size: PositiveInteger [0..1] + symbol: Identifier [0..1]

ImplementationProps SectionNamePrefix

*[00005,](#page-16-18) [RS\\_BSWMD\\_00031\)](#page-16-19)*

*[\(RS\\_BSWMD\\_00031,](#page-16-19) [RS\\_BSWMD\\_00014\)](#page-16-8)*

VAR\_FAST\_8.

fix is RTE).

word:

+sectionNamePrefix 0..\*

Identifiable DependencyOnArtifact

0..1 +implementedIn

--- 

+prefix 0..1

«atpVariation,atpSplitable»

+generatedArtifact

+requiredArtifact

0..\*

0..\*

-

AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType

«enumeration» MemorySectionType

«enumeration» MemoryAllocationKeywordPolicyType

 addrMethodShortName addrMethodShortNameAndAlignment

[0..1] + option: Identifier [0..\*] + sectionInitializationPolicy: SectionInitializationPolicyType [0..1] + sectionType: MemorySectionType [0..1]

• A BSW module or software component is split into in allocatable memory parts. These memory parts are used to assign the sections (CODE, CONST, VAR) belonging to a certain functionality to a set of physical controller memories. For instance the interface code is put to memory which is rather fast accessibly from all interface users whereas the inner functionality is mapped to memory where

<span id="page-143-3"></span>**[constr\_4103] Name convention for [SectionNamePrefix](#page-149-1).[symbol](#page-146-1)** dIn case a BSW module is split into allocatable memory parts the existing (according to [SWS\_MemMap\_00041]) [SectionNamePrefix](#page-149-1).[symbol](#page-146-1) shall be set in the

• <FEATURE> : is the name of the sub-feature in the BSW module denoting the

<span id="page-143-4"></span>**[constr\_4104] Referencing of [MemorySection](#page-145-0)s to [SectionNamePrefix](#page-149-1)** dIn case a BSW module or Software Component is split into allocatable memory parts all [Memo](#page-145-0)[rySection](#page-145-0)s belonging to the same allocatable memory part shall reference the iden-

The mapping of the allocation keywords to the compiler specific code is done via header files. It is possible to generate these header files from an ECU configuration description, which in turn is constrained by the [MemorySection](#page-145-0)s and [SwAddrMethod](#page-146-0)s

<span id="page-143-0"></span>**[TPS\_BSWMDT\_04092] Provide memory mapping header file names** dAs a default rule, there is one memory mapping header file per BSW module or per SWC and the name of this file includes the [shortName](#page-322-0) of the [BswModuleDescription](#page-28-3) resp. the

However, for BSW modules or clusters it is possible to supersede the default rule by explicit reference to one or more files with specific names and granularity. This is specified by defining one or more [DependencyOnArtifact](#page-133-1) elements aggregated by [BswImplementation](#page-122-0) in the role [requiredArtifact](#page-129-5) and with [DependencyOnAr-](#page-133-1)

The detailed rules on how these header file names are derived are given in [\[19\]](#page-11-1): [SWS\_MemMap\_00028], [SWS\_MemMap\_00029], [SWS\_MemMap\_00032], [SWS\_-

<span id="page-143-1"></span>**[TPS\_BSWMDT\_04097] Assigning different header files per section prefix** dIn case more than one memory mapping header is referred by one [BswImplemen](#page-122-0)[tation](#page-122-0) according to [\[TPS\\_BSWMDT\\_04092\]](#page-143-0), the different header files have to be

<span id="page-143-2"></span><sup>2</sup>Note that in any case the AUTOSAR memory mapping header files are considered as implementation of an own virtual BSW module MemMap, therefore other modules need to refer to these headers via the role [requiredArtifact](#page-129-5). In contrast, a [BswImplementation](#page-122-0) representing the implementation of

144 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[2](#page-143-2)

tical [SectionNamePrefix](#page-149-1) representing the allocatable memory part.c*()*

used in the "upstream" descriptions of modules and components.

module MemMap would refer to these files via the role [generatedArtifact](#page-129-4).

the used hard ware can be accessed with less overhead.

• <MIP> : is the capitalized module implementation prefix

<MIP>\_<FEATURE> form, where:

allocatable memory part

[AtomicSwComponentType](#page-298-0) as a prefix.

[tifact](#page-133-1).[category](#page-313-0) set to the value MEMMAP.

MemMap\_00035]c*[\(RS\\_BSWMD\\_00025\)](#page-16-9)*

c*()*

assigned to individual memory section prefixes by setting the references [Section-](#page-149-1)

• The [SectionNamePrefix](#page-149-1) and the [DependencyOnArtifact](#page-133-1) connected via

• The [DependencyOnArtifact](#page-133-1) referred by this link shall be aggregated by

• The [DependencyOnArtifact](#page-133-1) referred by this link shall have the [category](#page-134-3)

For a list of standardized allocation keywords, further explanation of the memory map-

<span id="page-144-0"></span>**[TPS\_BSWMDT\_04048] Scope of declared memory sections** dIt is further important to note, that a BSW module or an SWC shall declare only those sections which are actually part of its implemented code.c*[\(RS\\_BSWMD\\_00005,](#page-16-18) [RS\\_BSWMD\\_00052\)](#page-17-13)*

That means in particular, if an SWC requires some data to be allocated by the RTE, for example shared calibration parameters or buffers for communication via ports, the memory sections of these data have to be declared via an [BswImplementation](#page-122-0) which is generated by the RTE and represents the implementation of the module RTE.

Several different instances of [MemorySection](#page-145-0) (also across module or component boundaries) can refer to the same [SwAddrMethod](#page-146-0), indicating that these abstract sections share a common means of being handled which is further characterized by [SwAd-](#page-146-0)

The attributes of [SwAddrMethod](#page-146-0) (namely [sectionType](#page-147-0), [memoryAllocationKey](#page-146-2)[wordPolicy](#page-146-2) ,[option](#page-147-1) and [sectionInitializationPolicy](#page-147-2)) as well as [Memory-](#page-145-0)[Section](#page-145-0).[alignment](#page-145-1) put constraints on the selection of appropriate allocation key-

Note that the [shortName](#page-322-0) of [SwAddrMethod](#page-146-0) also has some relationship to the allocation keyword and thus to the section name defined by [MemorySection](#page-145-0), which is an

[SwAddrMethod](#page-146-0) is also referred by the "upstream" specifications of the data or executable entities belonging to these sections, so that the section type can be predefined

145 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

words resp. their configuration values. This is further explained in [\[19\]](#page-11-1).

The attributes of [MemorySection](#page-145-0) and [SwAddrMethod](#page-146-0) are shown below:

<span id="page-144-1"></span>**[constr\_4072] Constraints of [SectionNamePrefix](#page-149-1).[implementedIn](#page-149-2)** d

this link shall belong to the same [BswImplementation](#page-122-0).

[BswImplementation](#page-122-0) in the role [requiredArtifact](#page-129-5).

ping header files and their configuration parameters see [\[19\]](#page-11-1).

[NamePrefix](#page-149-1).[implementedIn](#page-149-2).c*[\(RS\\_BSWMD\\_00025\)](#page-16-9)*

value set to MEMMAP.

[drMethod](#page-146-0).[sectionType](#page-147-0).

intended redundancy.

early in the process.

c*()*

*Class* **MemorySection**

where

header files.

*Aggregated by* [ResourceConsumption.](#page-139-0)[memorySection](#page-140-0)

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::MemorySectionUsage

Typically the section name is build according the pattern:

ShortNameAndAlignment

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

*Note* Provides a description of an abstract memory section used in the Implementation for code or data. It shall

<SwAddrMethod shortName>[\_<further specialization nominator>][\_<alignment>]

referring to the same or equally named SwAddrMethods.

<span id="page-145-0"></span>be declared by the Implementation Description of the module or component, which actually allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the generated Implementation Description of the RTE shall contain the corresponding MemorySections. The attribute "symbol" (if symbol is missing: "shortName") defines the module or component specific section name used in the code. For details see the document "Specification of Memory Mapping".

• **[<SwAddrMethod shortName>]** is the shortName of the referenced SwAddrMethod

• **[\_<further specialization nominator>]** is an optional infix to indicate the specialization in the case that several MemorySections for different purpose of the same Implementation Description

• **[\_<alignment>]** is the alignment attributes value and is only applicable in the case that the memoryAllocationKeywordPolicy value of the referenced SwAddrMethod is set to addrMethod

MemorySection used to Implement the code of RunnableEntitys and BswSchedulableEntitys shall have a symbol (if missing: shortName) identical to the referred SwAddrMethod to conform to the generated RTE

within this memory section.

Addrmethod is the same.

section. This allows to locate different Executable Entitities in different sections even if the associated Sw

implemented in a way that it either resolves to aninline function or to a standard function depending on

The following two values are standardized (to be used for code sections only and exclusively to each other):

• INLINE - The code section is declared with the

• LOCAL\_INLINE - The code section is declared

with the keyword "static inline". In both cases (INLINE and LOCAL\_INLINE) the inline expansion depends on the compiler. Depending on this, the code section either corresponds to an actual section in memory or is put into the section of the caller.

in the code. The existence of a prefix element supersedes rules for a default prefix (such as the Bsw ModuleDescription's shortName). This allows the user to define several name spaces for memory sections within

the scope of one module, cluster or SWC.

This is applicable to code sections only.

conditions set at a later point in time.

keyword "inline".

In addition to the section name described above, a prefix is used in the corresponding macro code in order to define a name space. This prefix is by default given by the shortName of the BswModule

Description resp. the SwComponentType. It can be superseded by the prefix attribute.

<span id="page-145-1"></span>alignment [AlignmentType](#page-146-3) 0..1 attr The attribute describes the typical alignment of objects

<span id="page-145-3"></span>executableEntity [ExecutableEntity](#page-72-0) \* ref Reference to the ExecutableEntitites located in this

<span id="page-145-2"></span>option Identifier \* attr The service (in AUTOSAR: BswModuleEntry) is

<span id="page-145-4"></span>prefix [SectionNamePrefix](#page-149-1) 0..1 ref The prefix used to set the memory section's namespace

5

146 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

size PositiveInteger 0..1 attr The size in bytes of the section.

(abstract) memory section is part of an overall SwAddr Method, referred by the upstream declarations (e.g. calibration parameters, data element prototypes, code entities) which share a common addressing strategy. This can be evaluated for the ECU configuration of the build

This association shall always be declared by the Implementation description of the module or component, which allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the software components only declare the grouping of its data prototypes to SwAddrMethods, and the generated Implementation Description of the RTE actually

description. By using this attribute for code generation (instead of the shortName) it is possible to define several different MemorySections having the same name - e.g. symbol = CODE - but using different sectionName

4

support.

Prefixes.

sets up this association.

swAddrmethod [SwAddrMethod](#page-146-0) 0..1 ref This association indicates that this module specific

<span id="page-146-1"></span>symbol Identifier 0..1 attr Defines the section name as explained in the main

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

<span id="page-146-3"></span>**Table 9.2: MemorySection**

*Note* This primitive represents the alignment of objects within a memory section. The value is in number of bits

<span id="page-146-0"></span>**Table 9.3: AlignmentType**

*Note* Used to assign a common addressing method, e.g. common memory section, to data or code objects.

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-312-0)*, *Multilanguage*

5

147 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1 attr Enumeration to specify the name pattern of the Memory

Allocation Keyword.

These objects could actually live in different modules or components.

**Tags:**atp.recommendedPackage=SwAddrMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

<span id="page-146-2"></span>[MemoryAllocation](#page-147-3) [KeywordPolicyType](#page-147-3)

or UNKNOWN (deprecated), 8 , 16, 32, 64 UNSPECIFIED, BOOLEAN, or PTR. Typical values for

*Class* **MemorySection**

*Primitive* **AlignmentType**

*Class* **SwAddrMethod**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

memory Allocation KeywordPolicy **Tags:**

numbers are 8, 16, 32, 64.

xml.xsd.type=string

*Package* M2::MSR::DataDictionary::AuxillaryObjects

xml.xsd.customType=ALIGNMENT-TYPE xml.xsd.pattern=[1-9][0-9]\*|0[xX][0-9a-fA-F]\*|0[bB] [0-1]+|0[0-7]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

intended properties of the MemorySection in with the

These properties are handled as to be selected. The

In the Memory Mapping configuration, this option list is used to determine an appropriate MemMapAddressing

(inclusive those which are implementing VariableData Prototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarData Prototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical semantic

intended options are mentioned in the list.

related objects shall be placed.

0..1 attr Specifies the expected initialization of the variables

as the attribute value "INIT"

<span id="page-147-3"></span>associated with this addressing method.

ModeSet.

mapped.

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod. This is the

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod and a variable

Thereby the alignment postfix needs to be consistent with the alignment attribute of the related

**Table 9.5: MemoryAllocationKeywordPolicyType**

148 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

4

<span id="page-147-1"></span>option Identifier \* attr This attribute introduces the ability to specify further

<span id="page-147-0"></span>sectionType [MemorySectionType](#page-148-1) 0..1 attr Defines the type of memory sections which can be

*Note* Enumeration to specify the name pattern of the Memory Allocation Keyword.

default value if the attribute does not exist. **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Table 9.4: SwAddrMethod**

*Class* **SwAddrMethod**

[SectionInitialization](#page-148-0) [PolicyType](#page-148-0)

*Enumeration* **MemoryAllocationKeywordPolicyType** *Package* M2::MSR::DataDictionary::AuxillaryObjects

alignment postfix.

MemorySection.

*Literal Description*

addrMethodShort

addrMethodShort NameAndAlignment

Name

*Aggregated by* [SwAddrMethod.](#page-146-0)[memoryAllocationKeywordPolicy](#page-146-2)

<span id="page-147-2"></span>section Initialization Policy

*Primitive* **SectionInitializationPolicyType**

**Tags:**

*Enumeration* **MemorySectionType**

*Literal Description*

*Aggregated by* [SwAddrMethod.](#page-146-0)[sectionType](#page-147-0)

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=SECTION-INITIALIZATION-POLICY-TYPE

class by the means of the AUTOSAR Memory Mapping.

measurement session but do not exist in the ECU memory.

code To be used for mapping code to application block, boot block, external flash etc.

time "virtual parameters" are allocated in the ECU memory.

parameters) during an offline-calibration session.

configData Constants with attributes that show that they reside in one segment for module configuration.

excludeFromFlash This memory section is reserved for "virtual parameters" that are taken for computing the values of

var To be used for global or static variables. The expected initialization is specified with the attribute

**Table 9.7: MemorySectionType**

149 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

so-called dependent parameter of an MCD system. Dependent Parameters that are not at the same

Virtual parameters, on the other hand, are not allocated in the ECU memory. Virtual parameters exist in the ECU Hex file for the purpose of being considered (for computing the values of dependent

**Tags:**atp.EnumerationLiteralIndex=2 calprm To be used for calibratable constants of ECU-functions. **Tags:**atp.EnumerationLiteralIndex=3

**Tags:**atp.EnumerationLiteralIndex=4

**Tags:**atp.EnumerationLiteralIndex=5

**Tags:**atp.EnumerationLiteralIndex=6

**Tags:**atp.EnumerationLiteralIndex=7

**Tags:**atp.EnumerationLiteralIndex=9

sectionInitializationPolicy.

const To be used for global or static constants.

values are standardized in AUTOSAR Methodology:

schema to ensure backward compatibility.

xml.xsd.type=NMTOKEN

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Note* SectionInitializationPolicyType describes the intended initialization of MemorySections. The following

<span id="page-148-0"></span>• **INIT**: To be used for (explicitly or not explicitly) initialized variables. • **CLEARED**: To be used for not explicitly initialized variables.

• **POWER-ON-CLEARED**: To be used for variables that are not explicitly initialized (cleared)

Please note that the values are defined similar to the representation of enumeration types in the XML

during normal start-up. Instead these are cleared only after power on reset.

<span id="page-148-1"></span>**Table 9.6: SectionInitializationPolicyType**

*Note* Enumeration to specify the essential nature of the data which can be allocated in a common memory

calibrationVariables This memory section is reserved for "virtual variables" that are computed by an MCD system during a

(header file) containing the preprocessor implementation

The usage of this link supersedes the usage of a memory mapping header with the default name (derived from the

of memory sections with this prefix.

BswModuleDescription's shortName).

<span id="page-149-1"></span>*Class* **SectionNamePrefix**

the using module or SWC. *Base ARObject*, *[ImplementationProps](#page-88-5)*, *[Referrable](#page-322-1) Aggregated by* [ResourceConsumption.](#page-139-0)[sectionNamePrefix](#page-140-1)

[Type](#page-147-0) shall be usable as data section.c*()*

tion to this, the following two values are standardized:

ECU.

sively to each other):

line

*[00031\)](#page-16-19)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::MemorySectionUsage

*Note* A prefix to be used for generated code artifacts defining a memory section name in the source code of

<span id="page-149-2"></span>implementedIn [DependencyOnArtifact](#page-133-1) 0..1 ref Optional reference that allows to Indicate the code artifact

**Table 9.8: SectionNamePrefix**

<span id="page-149-3"></span>**[constr\_4028] Semantics of memory section type** d[sectionType](#page-147-0) shall be semantically compatible to the usage of the enclosing [SwAddrMethod](#page-146-0), this means especially that if [SwAddrMethod](#page-146-0) is associated by [ExecutableEntity](#page-72-0)-s, the [sectionType](#page-147-0) shall be usable as code section, if it is associated by [SwDataDefProps](#page-331-0), [section-](#page-147-0)

In case [sectionType](#page-147-0) has the value userDefined, additional documentation is needed to support the integrator in selecting the proper memory segment from the

Note: The section type userDefined is deprecated. Instead of this, user defined selection criteria shall be given by the attribute [SwAddrMethod](#page-146-0).[option](#page-147-1). This allows a more formal support for selecting the memory segment during integration. (see [\[19\]](#page-11-1)).

Several values that can be used both for [SwAddrMethod](#page-146-0).[option](#page-147-1) and [MemorySec](#page-145-0)[tion](#page-145-0).[option](#page-145-2) are predefined by AUTOSAR, see [TPS\_SWCT\_01456] in [\[6\]](#page-10-5). In addi-

<span id="page-149-0"></span>**[TPS\_BSWMDT\_04080] Options for inline code sections** dFor code sections the following two values of [MemorySection](#page-145-0).[option](#page-145-2) are standardized (to be used exclu-

• LOCAL\_INLINE - The code section is declared with the keywords static in-

In both cases INLINE and LOCAL\_INLINE the inline expansion depends on the compiler. Depending on this, the code section either corresponds to an actual section in memory or is put into the section of the caller.c*[\(RS\\_BSWMD\\_00005,](#page-16-18) [RS\\_BSWMD\\_-](#page-16-19)*

<span id="page-149-4"></span>**[constr\_4054] Unambiguous links to addressing method** d[MemorySection](#page-145-0).[ex](#page-145-3)[ecutableEntity](#page-145-3) shall not be defined, if [MemorySection](#page-145-0).[swAddrMethod](#page-72-5) repre[s](#page-72-0)ents a data section. [MemorySection](#page-145-0).[executableEntity](#page-145-3) shall not refer to an

150 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• INLINE - The code section is declared with the keyword inline.

[ExecutableEntity](#page-72-0) which is linked to a different [SwAddrMethod](#page-146-0) than [MemorySec-](#page-145-0)

<span id="page-150-3"></span>**[TPS\_BSWMDT\_04049] Usage of [MemorySection](#page-145-0).[executableEntity](#page-145-3)** dIt is in general not mandatory to define the relation [MemorySection](#page-145-0).[executableEntity](#page-145-3) for code sections because this relationship might be sufficiently determined via the [SwAddrMethod](#page-146-0) referred by both [MemorySection](#page-145-0) and [ExecutableEntity](#page-72-0). However, if explicit name spaces are defined using the [MemorySection](#page-145-0).[prefix](#page-145-4) attribute and if [MemorySection](#page-145-0).[sectionType](#page-147-0) defines a code section, it is mandatory to assign all [ExecutableEntity](#page-72-0)-s running in this section explicitly via [MemorySection](#page-145-0)[.](#page-145-3) [executableEntity](#page-145-3). Note that this is not a constraint that can be checked on ARXML

The dynamic memory is mainly divided into two categories, the stack and the heap. While the stack is almost always used in embedded software, the heap is avoided as much as possible due to the complexity of its implementation, and fragmentation issues. The dynamic memory consumption of software has a much different quality than the static memory consumption. The amount of the static memory consumption can be retrieved from the compiler and is only dependent on the compiler and processor

Dynamic memory consumption is heavily dependent on the actual code being executed which is dependent on the state of the software and the parameters. With the introduction of recursive concepts the uncertainty is even higher. Therefore the approach for dynamic memory consumption is far more related to the description of the execution

The stack is an area in memory that is used to store temporary information like parameters and local variables of function calls. Therefore the stack usage is highly dependent on the calling hierarchy and the nesting level of function calls. The stack is organized in a LIFO (last in first out) manner. So each time a function is called the necessary stack memory is occupied. After leaving the function also the associated memory area is freed again and can be used for the next function call. Among tasks, that do not interrupt each other, fragmentation is not a problem for a stack. Only the available amount of stack memory is relevant from the software point of view. However, there can be several stacks in a concurrent task environment. Note that it is not in the scope of a module or component to define the number of stacks, only the amount of used stack

151 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

level.c*[\(RS\\_BSWMD\\_00005,](#page-16-18) [RS\\_BSWMD\\_00014,](#page-16-8) [RS\\_BSWMD\\_00031\)](#page-16-19)*

[tion](#page-145-0).[swAddrMethod](#page-72-5).c*()*

<span id="page-150-0"></span>**9.4 Dynamic Memory Needs**

used as well as on the number of instances.

time introduced in chapter [9.5.](#page-155-0)

<span id="page-150-2"></span>**9.4.2 Stack**

memory can be given.

<span id="page-150-1"></span>**9.4.1 General**

Different mechanisms can be used to describe the stack memory needs of software. Needed stack size can either be *calculated*, *measured* or *estimated*. This is shown in

> Identifiable StackUsage

> > A

MeasuredStackUsage + averageMemoryConsumption: PositiveInteger [0..1] + maximumMemoryConsumption: PositiveInteger [0..1] + minimumMemoryConsumption: PositiveInteger [0..1]

<span id="page-151-0"></span>**Figure 9.3: Stack Memory Consumption**

The given stack memory consumption is dependent on the ECU, the software context and maybe also on the hardware configuration. The software context and the hardware configuration describe the state of the software and hardware under which the given stack usage was gathered. So for each given stack memory consumption these

<span id="page-151-1"></span>+ testPattern: String [0..1]

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::StackUsage

executableEntity [ExecutableEntity](#page-72-0) 0..1 ref The executable entity for which this stack usage is

hwElement HwElement 0..1 ref Specifies for which hardware element (e.g. ECU) this

softwareContext [SoftwareContext](#page-165-3) 0..1 aggr Contains details about the software context this stack

**Table 9.9: StackUsage**

152 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

described.

stack usage is describing.

stack usage is given.

usage is provided for.

<span id="page-151-3"></span><span id="page-151-2"></span>[HardwareConfiguration](#page-163-2) 0..1 aggr Contains information about the hardware context this

*Subclasses* [MeasuredStackUsage,](#page-152-0) [RoughEstimateStackUsage,](#page-153-1) [WorstCaseStackUsage](#page-152-1)

Figure [9.3.](#page-151-1)

WorstCaseStackUsage + memoryConsumption: PositiveInteger [0..1]

*Class StackUsage* (abstract)

hardware Configuration Identifiable

+executableEntity

«atpVariation,atpSplitable»

+stackUsage 0..\*

0..1

environmental descriptions have to be provided.

*Note* Describes the stack memory usage of a software.

*Attribute Type Mult. Kind Note*

*Aggregated by* [ResourceConsumption.](#page-139-0)[stackUsage](#page-140-2)

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

Identifiable

ResourceConsumption

ExecutableEntity

AUTOSAR CP R22-11

ARElement HwDescriptionEntity

RoughEstimateStackUsage + memoryConsumption: PositiveInteger [0..1]

SoftwareContext

HwElement

HardwareConfiguration + additionalInformation: String [0..1] + processorMode: String [0..1] + processorSpeed: String [0..1]

+ input: String [0..1] + state: String [0..1]

+softwareContext

+hardwareConfiguration

+hwElement 0..1

0..1

0..1

*Class* **WorstCaseStackUsage**

*Class* **MeasuredStackUsage**

**[BSW module is finished](#page-13-3)**.c*()*

**[BSW module is finished](#page-13-3)**.c*()*

[StackUsage](#page-152-0) shall fulfill:

[MemoryConsumption](#page-152-4)c*()*

*Note* The stack usage has been measured.

*Aggregated by* [ResourceConsumption.](#page-139-0)[stackUsage](#page-140-2)

*Attribute Type Mult. Kind Note*

memory Consumption

**[finished](#page-13-3)**.c*()*

averageMemory Consumption

maximum Memory Consumption

minimum Memory Consumption

*Note* Provides a formal worst case stack usage.

*Attribute Type Mult. Kind Note*

*Aggregated by* [ResourceConsumption.](#page-139-0)[stackUsage](#page-140-2)

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::StackUsage

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::StackUsage

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[StackUsage](#page-151-0)*

<span id="page-152-2"></span>PositiveInteger 0..1 attr Worst case stack consumption. Unit: byte.

<span id="page-152-1"></span><span id="page-152-0"></span>**Table 9.10: WorstCaseStackUsage**

<span id="page-152-7"></span>**[constr\_10305] Existence of attribute [WorstCaseStackUsage](#page-152-1).[memoryCon](#page-152-2)[sumption](#page-152-2)** dFor each [WorstCaseStackUsage](#page-152-1), the attribute [memoryConsumption](#page-152-2) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

<span id="page-152-3"></span>PositiveInteger 0..1 attr The average stack usage measured. Unit: byte.

<span id="page-152-4"></span>PositiveInteger 0..1 attr The maximum stack usage measured. Unit: byte.

<span id="page-152-5"></span>PositiveInteger 0..1 attr The minimum stack usage measured. Unit: byte.

measured values.

testPattern [String](#page-329-2) 0..1 attr Description of the test pattern used to acquire the

**Table 9.11: MeasuredStackUsage**

<span id="page-152-8"></span>**[constr\_10306] Existence of attribute [MeasuredStackUsage](#page-152-0).[averageMemo](#page-152-3)[ryConsumption](#page-152-3)** dFor each [MeasuredStackUsage](#page-152-0), the attribute [averageMemo](#page-152-3)[ryConsumption](#page-152-3) shall exist **[at the time when the configuration of the](#page-13-3)**

<span id="page-152-9"></span>**[constr\_10307] Existence of attribute [MeasuredStackUsage](#page-152-0).[maximumMemo](#page-152-4)[ryConsumption](#page-152-4)** dFor each [MeasuredStackUsage](#page-152-0), the attribute [maximumMemo](#page-152-4)[ryConsumption](#page-152-4) shall exist **[at the time when the configuration of the](#page-13-3)**

<span id="page-152-6"></span>**[constr\_4029] Measured stack usage** dThe attribute values of [Measured-](#page-152-0)

[minimumMemoryConsumption](#page-152-5) <= [averageMemoryConsumption](#page-152-3) <= [maximum-](#page-152-4)

153 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[StackUsage](#page-151-0)*

*Class* **RoughEstimateStackUsage**

*Note* Rough estimation of the stack usage.

*Aggregated by* [ResourceConsumption.](#page-139-0)[stackUsage](#page-140-2)

memory Consumption

**[ule is finished](#page-13-3)**.c*()*

Identifiable ResourceConsumption

WorstCaseHeapUsage + memoryConsumption: PositiveInteger [0..1]

the hardware configuration.

<span id="page-153-0"></span>**9.4.3 Heap**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::StackUsage

<span id="page-153-2"></span>PositiveInteger 0..1 attr Rough estimate of the stack usage. Unit: byte.

<span id="page-153-1"></span>**Table 9.12: RoughEstimateStackUsage**

<span id="page-153-4"></span>**[constr\_10308] Existence of attribute [RoughEstimateStackUsage](#page-153-1).[memoryCon](#page-153-2)[sumption](#page-153-2)** dFor each [RoughEstimateStackUsage](#page-153-1), the attribute [memoryConsump](#page-153-2)[tion](#page-153-2) shall exist **[at the time when the configuration of the BSW mod-](#page-13-3)**

Heap is the memory segment that is used to cover dynamic memory needs with explicit memory allocation and de-allocation. Since the allocation of the memory is controlled by the application program it also survives changes in the context of invocation from entering a function nesting level and leaving it again. So a memory block allocated in the subroutine can be used in the calling routine after the subroutine has returned.

Because of the independence of the heap consumption from processes and tasks only the whole software component or BSW Module heap consumption is provided in the

> Identifiable HeapUsage

MeasuredHeapUsage + averageMemoryConsumption: PositiveInteger [0..1] + maximumMemoryConsumption: PositiveInteger [0..1] + minimumMemoryConsumption: PositiveInteger [0..1]

**Figure 9.4: Heap Memory Consumption**

The heap memory consumption also depends on the ECU, the software context and

154 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

RoughEstimateHeapUsage + memoryConsumption: PositiveInteger [0..1]

SoftwareContext

HwElement

ARElement HwDescriptionEntity

HardwareConfiguration + additionalInformation: String [0..1] + processorMode: String [0..1] + processorSpeed: String [0..1]

+ input: String [0..1] + state: String [0..1]

+hwElement 0..1

+softwareContext

+hardwareConfiguration

0..1

0..1

<span id="page-153-3"></span>+ testPattern: String [0..1]

+heapUsage 0..\*

 -

 -

«atpVariation,atpSplitable»

 -

Also the allocated memory can be freed again in a different context.

description. The meta-model is shown in Figure [9.4.](#page-153-3)

--- 

-

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[StackUsage](#page-151-0)*

Due to the highly dynamic nature of heap memory one problem is the fragmentation of the available memory area. So in some cases there can be not enough memory allocated, even though the total amount of free heap memory is big enough, because

<span id="page-154-7"></span><span id="page-154-6"></span><span id="page-154-0"></span>[HardwareConfiguration](#page-163-2) 0..1 aggr Contains information about the hardware context this

hwElement HwElement 0..1 ref Specifies for which hardware element (e.g. ECU) this

softwareContext [SoftwareContext](#page-165-3) 0..1 aggr Contains details about the software context this heap

<span id="page-154-2"></span>**Table 9.13: HeapUsage**

<span id="page-154-3"></span>PositiveInteger 0..1 attr Worst case heap consumption. Unit: byte.

<span id="page-154-1"></span>**Table 9.14: WorstCaseHeapUsage**

<span id="page-154-8"></span>**[constr\_10309] Existence of attribute [WorstCaseHeapUsage](#page-154-2).[memoryConsump](#page-154-3)[tion](#page-154-3)** dFor each [WorstCaseHeapUsage](#page-154-2), the attribute [memoryConsumption](#page-154-3) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

<span id="page-154-4"></span>PositiveInteger 0..1 attr The average heap usage measured. Unit: byte.

<span id="page-154-5"></span>PositiveInteger 0..1 attr The maximum heap usage measured. Unit: byte.

5

155 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

heap usage is describing.

heap usage usage is given.

usage is provided for.

the available memory space is not available contiguously.

*Note* Describes the heap memory usage of a SW-Component. *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::HeapUsage

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::HeapUsage

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::HeapUsage

*Base ARObject*, *[HeapUsage](#page-154-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Base ARObject*, *[HeapUsage](#page-154-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Subclasses* [MeasuredHeapUsage,](#page-154-1) [RoughEstimateHeapUsage,](#page-155-2) [WorstCaseHeapUsage](#page-154-2)

*Class HeapUsage* (abstract)

*Class* **WorstCaseHeapUsage**

*Class* **MeasuredHeapUsage**

*Note* The heap usage has been measured.

*Aggregated by* [ResourceConsumption.](#page-139-0)[heapUsage](#page-140-3)

*Attribute Type Mult. Kind Note*

*Note* Provides a formal worst case heap usage.

*Attribute Type Mult. Kind Note*

*Aggregated by* [ResourceConsumption.](#page-139-0)[heapUsage](#page-140-3)

hardware Configuration

memory Consumption

**[finished](#page-13-3)**.c*()*

averageMemory Consumption

maximum Memory Consumption

*Aggregated by* [ResourceConsumption.](#page-139-0)[heapUsage](#page-140-3)

4

**Table 9.15: MeasuredHeapUsage**

<span id="page-155-6"></span>**[constr\_10310] Existence of attribute [MeasuredHeapUsage](#page-154-1).[averageMemo](#page-154-4)[ryConsumption](#page-154-4)** dFor each [MeasuredHeapUsage](#page-154-1), the attribute [averageMemo](#page-154-4)[ryConsumption](#page-154-4) shall exist **[at the time when the configuration of the](#page-13-3)**

<span id="page-155-7"></span>**[constr\_10311] Existence of attribute [MeasuredHeapUsage](#page-154-1).[maximumMemo](#page-154-5)[ryConsumption](#page-154-5)** dFor each [MeasuredHeapUsage](#page-154-1), the attribute [maximumMemo](#page-154-5)[ryConsumption](#page-154-5) shall exist **[at the time when the configuration of the](#page-13-3)**

<span id="page-155-5"></span>**[constr\_4030] Measured heap usage** dThe attribute values of [MeasuredHeapUsage](#page-154-1)

[minimumMemoryConsumption](#page-155-3) <= [averageMemoryConsumption](#page-154-4) <= [maximum-](#page-154-5)

<span id="page-155-4"></span>PositiveInteger 0..1 attr Rough estimate of the heap usage. Unit: byte.

<span id="page-155-2"></span>**Table 9.16: RoughEstimateHeapUsage**

<span id="page-155-8"></span>**[constr\_10312] Existence of attribute [RoughEstimateHeapUsage](#page-155-2).[memoryCon](#page-155-4)[sumption](#page-155-4)** dFor each [RoughEstimateHeapUsage](#page-155-2), the attribute [memoryConsump](#page-155-4)[tion](#page-155-4) shall exist **[at the time when the configuration of the BSW mod-](#page-13-3)**

This subsection defines a model to describe the [ExecutionTime](#page-161-0) of a specific [Exe-](#page-72-0)

156 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::HeapUsage

*Base ARObject*, *[HeapUsage](#page-154-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

testPattern [String](#page-329-2) 0..1 attr Description of the test pattern used to acquire the

<span id="page-155-3"></span>PositiveInteger 0..1 attr The minimum heap usage measured. Unit: byte.

measured values.

*Class* **MeasuredHeapUsage**

**[BSW module is finished](#page-13-3)**.c*()*

**[BSW module is finished](#page-13-3)**.c*()*

*Class* **RoughEstimateHeapUsage**

*Note* Rough estimation of the heap usage.

*Aggregated by* [ResourceConsumption.](#page-139-0)[heapUsage](#page-140-3)

*Attribute Type Mult. Kind Note*

[cutableEntity](#page-72-0) of a specific [Implementation](#page-129-0).

[MemoryConsumption](#page-154-5)c*()*

**[ule is finished](#page-13-3)**.c*()*

<span id="page-155-0"></span>**9.5 Execution Time**

<span id="page-155-1"></span>**9.5.1 General**

minimum Memory Consumption

shall fulfill:

memory Consumption

Chapter [9.5.3](#page-156-1) describes the goals and scope of the [ExecutionTime](#page-161-0) description pro-

Chapter [9.5.4](#page-157-1) lists all the thoughts and observations that lead to the actual model which

This subsection assumes that the reader is familiar with the definition of the following

The [ExecutionTime](#page-161-0) is an ASSERTION: a statement about the duration of the execution of a piece of code in a given situation. The execution time is NOT a REQUIRE-

This section proposes a description of the [ExecutionTime](#page-161-0) of an [ExecutableEn-](#page-72-0)

• a description of the entire context in which the execution time measurement or

The goal is to find a good compromise between flexibility and precision. The description has to be flexible enough so that the entire range between analytic results ("worstcase execution time") and rough estimates can be described. The description should be precise enough so that it is entirely clear what the relevance or meaning of the stated execution time is. This implies that a large amount of context information needs

157 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

MENT on the software, on the hardware or on the scheduling policy.

[tity](#page-72-0) of an [Implementation](#page-129-0). Very roughly, this description includes:

• the nominal execution time ("0.000137 s") or a range of times

• some indication of the quality of this measurement or estimation

terminology (please see the AUTOSAR Glossary [\[5\]](#page-10-4) for details):

posed.

is described in chapter [9.5.5.](#page-160-0)

<span id="page-156-0"></span>**9.5.2 Preliminaries**

• task

• thread

• process

<span id="page-156-1"></span>**9.5.3 Scope**

<span id="page-156-3"></span>**9.5.3.2 In Scope**

• executable entity

• (worst case) execution time

• (worst case) response time

analysis has been made

<span id="page-156-2"></span>**9.5.3.1 Assertions Versus Requirements**

to be provided. The following sections analyze what this context is and provide an

It is however not in the scope of this section to specify how the execution time of a runnable entity can be or should be measured or analyzed. We will not discuss what tools or techniques can be used to find the execution time or worst-case execution time

It also is not in the scope of this section to define how information about execution times is used when integrating various software onto one ECU. Similarly this section does not deal with the response time of the system to certain events. The response time does not only depend on the execution times of the involved software but also on

The focus also is on the description of the execution time of assembly instructions (typically generated out of compiled C or C++ code). The execution time of e.g. Java

This section provides some background to the proposed solution. Readers who want to skip to the result should go to chapter [9.5.5.](#page-160-0) The execution time can be described for a specific sequence of assembly instructions. It does not make sense to describe the execution time of a runnable provided as source-code unless a precise compiler (and compiler options) are also provided so that a unique set of assembly instructions can be generated out of the source-code. In addition, the execution time of such a

the infrastructure overhead and on the scheduling policies which are used.

4. execution time of external pieces of code called from the software

The execution time depends both on the CPU-hardware and on certain parts of the

158 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

These dependencies are discussed in detail in the following sections.

<span id="page-157-2"></span>**9.5.4.1 Dependency of the Execution Time on Hardware**

byte-code on a virtual machine has not been explicitly considered.

sequence of assembly instructions depends on:

1. the hardware-platform

3. the logical (software) context

2. the hardware state

peripheral hardware:

appropriate structure for this information.

<span id="page-157-0"></span>**9.5.3.3 Out of Scope**

of a piece of software.

<span id="page-157-1"></span>**9.5.4 Background**

• The execution time depends on a complete description of the processor, includ-

**–** configuration of the MMU (data-cache, code-cache, write-back,...)

In addition, when other devices (I/O) are eventually accessed *as memory* by the I/O Hardware Abstraction, the speed of those devices potentially has a large influence on

On top of this, the ECU might provide several ways to store the code and data that needs to be executed. This might also have a large influence on the execution time.

• execution of assembly instructions stored in RAM versus execution out of ROM

• when caching is present, the relative physical location of data accessed in mem-

In addition to the static configuration of the hardware and location of the code and data on this hardware, the dynamically changing state of the hardware might have a large influence on the execution time of a piece of code : some examples of this hardware

• which parts of the code are available in the execution cache and what parts will

• what part of the data is stored in data cache versus has to be fetched from RAM

Although this influence is not relevant on simple or deterministic processors (without cache), the influence of the cache state on modern processors can be enormous (an

159 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ing:

**–** kind of processor (e.g. "PPC603")

**–** MMU (memory management unit)

**–** memory (kind of RAM, RAM speed)

might have very different execution times

ory might also influence the execution time

<span id="page-158-0"></span>**9.5.4.2 Dependency on Hardware State**

need to be read from external RAM

• potentially, the state of the processor pipeline

**–** amount of processor cache

**–** external bus-speed

**–** external cache

the execution time of software.

For example:

state are:

**–** the internal Processor frequency ("100 MHz")

• Aspects of the periphery that need to be described include:

**–** configuration of CPU (e.g. power-mode)

order of magnitude difference is not impossible). Despite the potential importance of this initial hardware-state when caching is present, it is almost impossible and definitely impractical to describe this hardware state. Therefore it is important and clear that we

2. also the logical "state" of the component to which the runnable belongs (or more

While a description of the input-parameters is relatively straight-forward to specify, it might be very hard to describe the entire logical state that the software depends on.

In addition, in certain cases, one wants to provide a specific (e.g. measured or simulated) execution time for a very specific logical context; whereas in other cases, one wants to describe a *worst-case execution time* over all valid logical contexts or over a

Things get very complex when the piece of code whose execution time is described makes calls into ("jumps into") external libraries. To deal with this problem, we could

1. Do not support this case at all: only code that does not rely on external libraries

2. Support a description of the execution time for a very specific version (again at object-code level) of the libraries. The exact versions of external libraries used would be described together with the execution time. In addition, the relative location in memory of the runnable and the library, the HW-state with respect to the library (e.g. whether this code is in cache or not) and the logical state of the

3. Conceptually, it might be possible to support a description of the software which explicitly describes the dependency on the execution times of the library. This

(b) a specification of which external library-calls are made (with what parame-

160 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

(a) the execution time of the code provided by the software itself

precisely: the contents of all the memory that is used by the runnable)

will not provide explicit attributes for this purpose.

1. the input parameters with which the runnable is called

<span id="page-159-0"></span>**9.5.4.3 Dependency on Logical Context**

This logical context includes:

subset of logical contexts.

<span id="page-159-1"></span>**9.5.4.4 Dependency on External Code**

can be given an execution time

library might have an influence.

ters, how often, in what order, ...)

description would include:

take one of the following approaches:

Option 3 is deemed unrealistic and impractical and is not supported. Option 2 however is important as many software might depend on very simple but very common external libraries (like a math-library that provides floating-point capability in software). Option 2 will therefore be supported for the case that the external library does not have an

Figure [9.5](#page-160-3) shows how the [ExecutionTime](#page-161-0) is part of the overall description of the

<span id="page-160-2"></span>**[TPS\_BSWMDT\_04050] [ExecutionTime](#page-161-0)** dTo each [ExecutableEntity](#page-72-0) (of a specific [Implementation](#page-129-0)) an arbitrary number of [ExecutionTime](#page-161-0) descriptions can be related. Thereby this [ExecutionTime](#page-161-0) description may also depend on code or data

> Identifiable DependencyOnArtifact

Identifiable

+executableEntity 0..\*

+exclusiveArea 0..1

MemorySection + alignment: AlignmentType [0..1] + option: Identifier [0..\*] + size: PositiveInteger [0..1] + symbol: Identifier [0..1]

+executionTime

+executableEntity

0..1

+includedLibrary

0..\*

**Figure 9.5: Detailed relations of an [ExecutionTime](#page-161-0) description**

It is expected that many [ExecutableEntity](#page-72-0)-s will not have an associated [Execu](#page-161-0)[tionTime](#page-161-0) description. For [ExecutableEntity](#page-72-0)-s that do have [ExecutionTime](#page-161-0) descriptions, the software-implementor can provide several such descriptions with different scope: For example one per specific ECU on which the [Implementation](#page-129-0) can

161 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..\*

Identifiable ExecutionTime

0..1

Identifiable

additional logical context which influences its execution time.

<span id="page-160-1"></span>**9.5.5.1 Detailed Structure of an Execution-Time Description**

[Implementation](#page-129-0) and how it relates to various other model elements.

<span id="page-160-0"></span>**9.5.5 Description-Model for the Execution Time**

variant of the [Implementation](#page-129-0).c*[\(RS\\_BSWMD\\_00016\)](#page-16-6)*

«atpVariation,atpSplitable»

ExecutableEntity + minimumStartInterval: TimeValue [0..1] + reentrancyLevel: ReentrancyLevelEnum [0..1]

«atpVariation,atpSplitable»

+memorySection

0..\*

Identifiable

0..\*

0..\*

0..\*

«atpVariation,atpSplitable» +runsInside 0..\*

ExclusiveArea

+requiredGeneratorTool

+requiredArtifact

<span id="page-160-3"></span>+generatedArtifact

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+canEnter 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

Identifiable

ResourceConsumption

ARElement Implementation

«atpSplitable»

0..1 +resourceConsumption

AUTOSAR CP R22-11

HardwareConfiguration + additionalInformation: String [0..1] + processorMode: String [0..1] + processorSpeed: String [0..1]

+providedMemory 0..1

+hardwareConfiguration 0..1

+hwElement 0..1

+softwareContext

0..1

+softwareMemorySection

+memorySectionLocation \*

ARElement HwDescriptionEntity HwElement

MemorySectionLocation

SoftwareContext + input: String [0..1] + state: String [0..1]

run and on which the time was measured or estimated. Furthermore, even in a given ECU context it is possible to specify several different types of execution times, as will

If an [ExecutableEntity](#page-72-0) is defined to be running completely in an [ExclusiveArea](#page-84-3) the related [ExecutionTime](#page-161-0) can be considered as a constraint for configuring the data

If an [ExecutableEntity](#page-72-0) is defined to be able to enter an [ExclusiveArea](#page-84-3) the [ExecutionTime](#page-161-0) can be specified for each area. The time provided is the time consumed AFTER the call to enter the [ExclusiveArea](#page-84-3) and BEFORE the call to leave

Figure [9.6](#page-161-1) shows the various sub-classes of [ExecutionTime](#page-161-0). The following paragraphs describe the aspects of this model in more detail. For the definition of class

Identifiable

+ additionalInformation: String [0..1]

+estimatedExecutionTime 0..1

+maximumExecutionTime

0..1

+nominalExecutionTime

0..1

+minimumExecutionTime

0..1

ExecutionTime

MeasuredExecutionTime RoughEstimateOfExecutionTime

<span id="page-161-1"></span>AnalyzedExecutionTime SimulatedExecutionTime

**Figure 9.6: Sub-classes of [ExecutionTime](#page-161-0) and their usage of [TimeValue](#page-343-2)**

The following shows the attributes of the [ExecutionTime](#page-161-0) in tabular form:

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime

information is provided through this class. *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Note* Base class for several means how to describe the ExecutionTime of software. The required context

<span id="page-161-0"></span>5

162 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

MultidimensionalTime

be explained below.

the [ExclusiveArea](#page-84-3).

consistency mechanism in the RTE.

[TimeValue](#page-343-2) refer to the timing specification ( [\[12\]](#page-10-11)).

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

0..1

+bestCaseExecutionTime

+worstCaseExecutionTime

*Class ExecutionTime* (abstract)

0..1

+minimumExecutionTime 0..1 0..1 +maximumExecutionTime 0..1 +nominalExecutionTime

library code is included in the execution time data for the

which is involved in the ExecutionTime description.

used to provide the ExecutionTime description.

4

*Subclasses* [AnalyzedExecutionTime,](#page-166-1) [MeasuredExecutionTime,](#page-167-0) [RoughEstimateOfExecutionTime,](#page-169-0) [Simulated](#page-168-0)

exclusiveArea [ExclusiveArea](#page-84-3) 0..1 ref Reference to the ExclusiveArea this execution time is

executableEntity [ExecutableEntity](#page-72-0) 0..1 ref The executable entity for which this execution time is

hwElement HwElement 0..1 ref The hardware element (e.g. type of ECU) for which the

includedLibrary [DependencyOnArtifact](#page-133-1) \* ref If this dependency is specified, the execution time of the

softwareContext [SoftwareContext](#page-165-3) 0..1 aggr Provides information on the detailed SoftwareContext

**Table 9.17: ExecutionTime**

<span id="page-162-9"></span>**[constr\_10313] Existence of attribute [ExecutionTime](#page-161-0).[hardwareConfigu](#page-162-4)[ration](#page-162-4)** dFor each [ExecutionTime](#page-161-0), the attribute [hardwareConfiguration](#page-162-4) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

<span id="page-162-10"></span>**[constr\_10314] Existence of attribute [ExecutionTime](#page-161-0).[softwareContext](#page-162-5)** dFor each [ExecutionTime](#page-161-0), the attribute [softwareContext](#page-162-5) shall exist **[at the time](#page-13-3)**

<span id="page-162-2"></span>**[TPS\_BSWMDT\_04051] [ExecutionTime](#page-161-0) references an ECU** dThe [Execution-](#page-161-0)[Time](#page-161-0) references an ECU (the concept ECU is defined by the ECU-Resource-Template [\[20\]](#page-11-2)) via the attribute [hwElement](#page-162-6). This reference uniquely describes the hardware for which the [ExecutionTime](#page-161-0) is provided.c*[\(RS\\_BSWMD\\_00016\)](#page-16-6)* This includes: the kind of processor, the type of MMU, the type of caches, type of memory

<span id="page-162-3"></span>**[TPS\_BSWMDT\_04052] [ExecutionTime](#page-161-0).[hardwareConfiguration](#page-162-4)** dThe ECU described through the [hwElement](#page-162-6) attribute can still run in several HW-modes. For example, many ECUs can run in several "speed"-modes (for example a normal fastmode and a low-power slow mode). The goal of the [HardwareConfiguration](#page-163-2) is to

163 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[when the configuration of the BSW module is finished](#page-13-3)**.c*()*

<span id="page-162-0"></span>**9.5.5.2 ExecutionTime References an "ECU"**

<span id="page-162-1"></span>**9.5.5.3 ExecutionTime Includes a HW-Configuration**

provided for.

described.

<span id="page-162-6"></span><span id="page-162-4"></span>[HardwareConfiguration](#page-163-2) 0..1 aggr Provides information on the HardwareConfiguration used

runnable.

<span id="page-162-8"></span><span id="page-162-5"></span>[MemorySectionLocation](#page-164-2) \* aggr Provides information on the MemorySectionLocation

to specify this ExecutionTime.

execution time is specified.

*Class ExecutionTime* (abstract)

hardware Configuration

<span id="page-162-7"></span>memorySection Location

**[finished](#page-13-3)**.c*()*

available and so on.

[ExecutionTime](#page-168-0) *Aggregated by* [ResourceConsumption.](#page-139-0)[executionTime](#page-140-4)

*Attribute Type Mult. Kind Note*

describe this. The attributes [processorSpeed](#page-163-3) and [processorMode](#page-163-4) should describe

Because of the potential dependency on many other HW-Configuration settings (such as caching policy, MMU-settings, ...), a generic attribute [additionalInformation](#page-163-5) is provided. Because the exact structure of the information seems to depend so much

on the specific case, all attributes are unstructured text.c*[\(RS\\_BSWMD\\_00016\)](#page-16-6)*

*Note* Describes in which mode the hardware is operating while needing this resource consumption.

*Aggregated by [ExecutionTime](#page-161-0)*[.hardwareConfiguration,](#page-162-4) *[HeapUsage](#page-154-0)*[.hardwareConfiguration,](#page-154-6) *[StackUsage](#page-151-0)*[.hardware](#page-151-2)

processorMode [String](#page-329-2) 0..1 attr Specifies in which mode the processor is operating.

**Table 9.18: HardwareConfiguration**

<span id="page-163-6"></span>**[constr\_10315] Existence of attribute [HardwareConfiguration](#page-163-2).[additional-](#page-163-5)[Information](#page-163-5)** dFor each [HardwareConfiguration](#page-163-2), the attribute [additionalIn](#page-163-5)[formation](#page-163-5) shall exist **[at the time when the configuration of the BSW](#page-13-3)**

<span id="page-163-7"></span>**[constr\_10316] Existence of attribute [HardwareConfiguration](#page-163-2).[proces](#page-163-4)[sorMode](#page-163-4)** dFor each [HardwareConfiguration](#page-163-2), the attribute [processorMode](#page-163-4) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

<span id="page-163-8"></span>**[constr\_10317] Existence of attribute [HardwareConfiguration](#page-163-2).[processor-](#page-163-3)[Speed](#page-163-3)** dFor each [HardwareConfiguration](#page-163-2), the attribute [processorSpeed](#page-163-3) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

<span id="page-163-1"></span>**[TPS\_BSWMDT\_04053] [ExecutionTime](#page-161-0).[memorySectionLocation](#page-162-7)** dFor each [memorySection](#page-140-0) of the [Implementation](#page-129-0), the [ExecutionTime](#page-161-0) shall specify where this section was located on the physical memory of the ECU. The [memorySection](#page-140-0)s of the software are described in the [resourceConsumption](#page-130-5) of the [Implementation](#page-129-0). The available memory-regions on the hardware are described inside the description of the ECU. The [ExecutionTime](#page-161-0) contains descriptions of the location of the memory sections [MemorySectionLocation](#page-164-2) which link a software memory section to a

164 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-163-0"></span>**9.5.5.4 ExecutionTime Includes a MemorySectionLocation**

hardware memory section on the ECU.c*[\(RS\\_BSWMD\\_00016\)](#page-16-6)*

<span id="page-163-5"></span>[String](#page-329-2) 0..1 attr Specifies additional information on the Hardware

<span id="page-163-4"></span>[String](#page-329-2) 0..1 attr Specifies the speed the processor is operating.

Configuration.

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption

the specific mode of the ECU.

*Class* **HardwareConfiguration**

<span id="page-163-2"></span>[Configuration](#page-151-2)

*Attribute Type Mult. Kind Note*

*Base ARObject*

**[module is finished](#page-13-3)**.c*()*

additional Information

<span id="page-163-3"></span>processor Speed

**[finished](#page-13-3)**.c*()*

**[finished](#page-13-3)**.c*()*

*Class* **MemorySectionLocation**

*Aggregated by [ExecutionTime](#page-161-0)*[.memorySectionLocation](#page-162-7)

**[of the BSW module is finished](#page-13-3)**.c*()*

<span id="page-164-0"></span>**9.5.5.5 ExecutionTime Includes a SoftwareContext**

1. the values of the input-parameters to the software

the template supports an arbitrary number of [ExecutionTime](#page-161-0)s.

2. the state the logic of the runnable depends on

describing this state.c*[\(RS\\_BSWMD\\_00016\)](#page-16-6)*

*Attribute Type Mult. Kind Note*

*Base ARObject*

**[module is finished](#page-13-3)**.c*()*

<span id="page-164-3"></span>provided Memory

software MemorySection

two aspects:

state.

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime

*Note* Specifies in which hardware ProvidedMemorySegment the softwareMemorySection is located.

<span id="page-164-2"></span>HwElement 0..1 ref Reference to the hardware ProvidedMemorySegment.

<span id="page-164-4"></span>[MemorySection](#page-145-0) 0..1 ref Reference to the MemorySection which is mapped on a

**Table 9.19: MemorySectionLocation**

<span id="page-164-5"></span>**[constr\_10318] Existence of reference [MemorySectionLocation](#page-164-2).[provided-](#page-164-3)[Memory](#page-164-3)** dFor each [MemorySectionLocation](#page-164-2), the reference in the role [provid](#page-164-3)[edMemory](#page-164-3) shall exist **[at the time when the configuration of the BSW](#page-13-3)**

<span id="page-164-6"></span>**[constr\_10319] Existence of reference [MemorySectionLocation](#page-164-2).[software-](#page-164-4)[MemorySection](#page-164-4)** dFor each [MemorySectionLocation](#page-164-2), the reference in the role [softwareMemorySection](#page-164-4) shall exist **[at the time when the configuration](#page-13-3)**

<span id="page-164-1"></span>**[TPS\_BSWMDT\_04054] [ExecutionTime](#page-161-0).[softwareContext](#page-162-5)** dThe [Software-](#page-165-3)[Context](#page-165-3) is the logical context for which the [ExecutionTime](#page-161-0) is given. This includes

In the current form, both attributes are of type [String](#page-329-2) and can contain free-form text

For the attribute [input](#page-165-4), it might be appropriate to refine this into a more formal description of the values of the parameters. For the attribute [state](#page-165-5), it is difficult to go beyond an informal text-field, because the state is a private matter of the component and there currently is no explicit mechanism in AUTOSAR to describe the value of this

Further, it is possible to provide several execution times of a runnable entity, for example, in case of different values of the input-parameters. This is one of the reasons why

165 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

certain hardware memory segment.

<span id="page-165-3"></span>*Class* **SoftwareContext**

*Base ARObject*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Specifies the context of the software for this resource consumption.

*Attribute Type Mult. Kind Note*

**[ration of the BSW module is finished](#page-13-3)**.c*()*

**[ration of the BSW module is finished](#page-13-3)**.c*()*

aggregated by the corresponding [Implementation](#page-129-0).

<span id="page-165-1"></span>**9.5.5.7 Several Qualities of Execution Times**

**9.5.5.7.1 AnalyzedExecutionTime**

<span id="page-165-0"></span>**9.5.5.6 Dependency on External Libraries**

that specific library version.

*[\(RS\\_BSWMD\\_00016\)](#page-16-6)*

upper-limit (worst case).

*Aggregated by [ExecutionTime](#page-161-0)*[.softwareContext,](#page-162-5) *[HeapUsage](#page-154-0)*[.softwareContext,](#page-154-7) *[StackUsage](#page-151-0)*[.softwareContext](#page-151-3)

<span id="page-165-4"></span>input [String](#page-329-2) 0..1 attr Specifies the input vector which is used to provide the

<span id="page-165-5"></span>state [String](#page-329-2) 0..1 attr Specifies the state the software is in when the Execution

**Table 9.20: SoftwareContext**

<span id="page-165-6"></span>**[constr\_10320] Existence of attribute [SoftwareContext](#page-165-3).[input](#page-165-4)** dFor each [Soft](#page-165-3)[wareContext](#page-165-3), the attribute [input](#page-165-4) shall exist **[at the time when the configu-](#page-13-3)**

<span id="page-165-7"></span>**[constr\_10321] Existence of attribute [SoftwareContext](#page-165-3).[state](#page-165-5)** dFor each [Soft](#page-165-3)[wareContext](#page-165-3), the attribute [state](#page-165-5) shall exist **[at the time when the configu-](#page-13-3)**

<span id="page-165-2"></span>**[TPS\_BSWMDT\_04055] [ExecutionTime](#page-161-0).[includedLibrary](#page-162-8)** d The [Execution-](#page-161-0)[Time](#page-161-0) measurements can depend on the precise version of external libraries (such as a math-emulation library) that have been used. This information can be included by adding a reference to an object of type [DependencyOnArtifact](#page-133-1) which shall be

If such a reference is specified, the [ExecutionTime](#page-161-0) includes the execution time of

In case the [Implementation](#page-129-0) aggregates attributes of type [DependencyOnArti](#page-133-1)[fact](#page-133-1), to which the [ExecutionTime](#page-161-0) does not refer, it means that the execution time of the library code is NOT included in the execution time of the [ExecutableEntity](#page-72-0).c

The [AnalyzedExecutionTime](#page-166-1) means that an "analytic" method was used to find guaranteed boundaries. These boundaries have a lower-limit (best case) and an

166 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ExecutionTime.

Time is provided.

minimum amount of time the related executable entity

maximum amount of time the related executable entity

Considering the cache processor ECU, an execution time could be computed, and it depends on cache level. A [bestCaseExecutionTime](#page-166-2) and a [bestCaseExecu-](#page-166-2)

*Note* AnalyzedExecutionTime provides an analytic method for specifying the best and worst case execution

<span id="page-166-2"></span>[MultidimensionalTime](#page-166-0) 0..1 aggr The best case execution time (BCET) defines the

<span id="page-166-3"></span>[MultidimensionalTime](#page-166-0) 0..1 aggr The worst case execution time (WCET) defines the

**Table 9.21: AnalyzedExecutionTime**

<span id="page-166-5"></span>**[constr\_10323] Existence of attribute [AnalyzedExecutionTime](#page-166-1).[bestCaseEx](#page-166-2)[ecutionTime](#page-166-2)** dFor each [AnalyzedExecutionTime](#page-166-1), the attribute [bestCaseExe](#page-166-2)[cutionTime](#page-166-2) shall exist **[at the time when the configuration of the BSW](#page-13-3)**

<span id="page-166-6"></span>**[constr\_10324] Existence of attribute [AnalyzedExecutionTime](#page-166-1).[worstCaseEx](#page-166-3)[ecutionTime](#page-166-3)** dFor each [AnalyzedExecutionTime](#page-166-1), the attribute [worstCaseExe](#page-166-3)[cutionTime](#page-166-3) shall exist **[at the time when the configuration of the BSW](#page-13-3)**

<span id="page-166-4"></span>**[constr\_4031] Analyzed execution time** dThe attribute values of [AnalyzedExecu-](#page-166-1)

<span id="page-166-0"></span>code which defined the basis of the time and a scaling factor which finally determines the time value. If for example the cseCode is 100 and the cseCodeFactor is 360, it represents 360 angular degrees. If

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::MultidimensionalTime *Note* This is used to specify a multidimensional time value based on ASAM CSE codes. It is specified by a

the cseCode is 0 and the cseCodeFactor is 50 it represents 50 microseconds.

5

167 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[bestCaseExecutionTime](#page-166-2) <= [bestCaseExecutionTime](#page-166-2)c*()*

requires for its execution.

requires for its execution.

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime

*Base ARObject*, *[ExecutionTime](#page-161-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

[tionTime](#page-166-2) have to be filled.

*Class* **AnalyzedExecutionTime**

<span id="page-166-1"></span>time.

**[module is finished](#page-13-3)**.c*()*

**[module is finished](#page-13-3)**.c*()*

*Class* **MultidimensionalTime**

[tionTime](#page-166-1) shall fulfill:

*Base ARObject*

bestCase ExecutionTime

worstCase ExecutionTime

*Aggregated by* [ResourceConsumption.](#page-139-0)[executionTime](#page-140-4)

*Attribute Type Mult. Kind Note*

4

[AnalyzedExecutionTime.](#page-166-1)[worstCaseExecutionTime,](#page-166-3) ArbitraryEventTriggering.maximumDistance, ArbitraryEventTriggering.minimumDistance, BurstPatternEventTriggering.minimumInterArrivalTime, Burst PatternEventTriggering.patternJitter, BurstPatternEventTriggering.patternLength, BurstPatternEvent Triggering.patternPeriod, ConcretePatternEventTriggering.offset, ConcretePatternEventTriggering.pattern Jitter, ConcretePatternEventTriggering.patternLength, ConcretePatternEventTriggering.patternPeriod, ConfidenceInterval.lowerBound, ConfidenceInterval.upperBound, ExecutionTimeConstraint.maximum, ExecutionTimeConstraint.minimum, IoHwAbstractionServerAnnotation.age, LatencyTimingConstraint. maximum, LatencyTimingConstraint.minimum, LatencyTimingConstraint.nominal, [MeasuredExecution](#page-167-0) [Time.](#page-167-0)[maximumExecutionTime,](#page-167-1) [MeasuredExecutionTime.](#page-167-0)[minimumExecutionTime,](#page-167-2) [MeasuredExecution](#page-167-0) [Time.](#page-167-0)[nominalExecutionTime,](#page-167-3) OffsetTimingConstraint.maximum, OffsetTimingConstraint.minimum, PeriodicEventTriggering.jitter, PeriodicEventTriggering.minimumInterArrivalTime, PeriodicEvent Triggering.period, ReceiverAnnotation.signalAge, [RoughEstimateOfExecutionTime](#page-169-0)[.estimatedExecution](#page-169-1) [Time,](#page-169-1) [SimulatedExecutionTime.](#page-168-0)[maximumExecutionTime,](#page-168-1) [SimulatedExecutionTime](#page-168-0)[.minimumExecution](#page-168-2) [Time,](#page-168-2) [SimulatedExecutionTime.](#page-168-0)[nominalExecutionTime,](#page-168-3) SporadicEventTriggering.jitter, SporadicEvent Triggering.maximumInterArrivalTime, SporadicEventTriggering.minimumInterArrivalTime, SporadicEvent Triggering.period, [SwDataDefProps.](#page-331-0)[swRefreshTiming,](#page-334-1) SynchronizationTimingConstraint.tolerance,

*Aggregated by* AgeConstraint.maximum, AgeConstraint.minimum, [AnalyzedExecutionTime.](#page-166-1)[bestCaseExecutionTime,](#page-166-2)

<span id="page-167-4"></span>cseCode CseCodeType 0..1 attr Specifies the time base by means of CSE codes. cseCodeFactor Integer 0..1 attr The scaling factor for the time value based on the

**[when the configuration of the BSW module is finished](#page-13-3)**.c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime *Note* Specifies the ExecutionTime which has been gathered using measurement means. *Base ARObject*, *[ExecutionTime](#page-161-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

**Table 9.22: MultidimensionalTime**

<span id="page-167-6"></span>**[constr\_10338] Existence of attribute [MultidimensionalTime](#page-166-0).[cseCode](#page-167-4)** dFor each [MultidimensionalTime](#page-166-0), the attribute [cseCode](#page-167-4) shall exist **[at the time](#page-13-3)**

<span id="page-167-7"></span>**[constr\_10339] Existence of attribute [MultidimensionalTime](#page-166-0).[cseCode-](#page-167-5)[Factor](#page-167-5)** dFor each [MultidimensionalTime](#page-166-0), the attribute [cseCodeFactor](#page-167-5) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

The [MeasuredExecutionTime](#page-167-0) describes the [ExecutableEntity](#page-72-0) runtime on an

<span id="page-167-1"></span><span id="page-167-0"></span>[MultidimensionalTime](#page-166-0) 0..1 aggr The maximum measured execution time.

<span id="page-167-2"></span>[MultidimensionalTime](#page-166-0) 0..1 aggr The minimum measured execution time.

<span id="page-167-3"></span>[MultidimensionalTime](#page-166-0) 0..1 aggr The nominal measured execution time.

**Table 9.23: MeasuredExecutionTime**

168 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

specified CSE code.

*Class* **MultidimensionalTime**

<span id="page-167-5"></span>[Trigger](#page-47-2)[.triggerPeriod](#page-47-4)

**9.5.5.7.2 MeasuredExecutionTime**

*Class* **MeasuredExecutionTime**

*Aggregated by* [ResourceConsumption.](#page-139-0)[executionTime](#page-140-4)

*Attribute Type Mult. Kind Note*

**[finished](#page-13-3)**.c*()*

ECU.

maximum ExecutionTime

minimum ExecutionTime

nominal ExecutionTime

*Attribute Type Mult. Kind Note*

<span id="page-168-5"></span>**[constr\_10325] Existence of attribute [MeasuredExecutionTime](#page-167-0).[maximumEx](#page-167-1)[ecutionTime](#page-167-1)** dFor each [MeasuredExecutionTime](#page-167-0), the attribute [maximumExe](#page-167-1)[cutionTime](#page-167-1) shall exist **[at the time when the configuration of the BSW](#page-13-3)**

<span id="page-168-6"></span>**[constr\_10326] Existence of attribute [MeasuredExecutionTime](#page-167-0).[minimumEx](#page-167-2)[ecutionTime](#page-167-2)** dFor each [MeasuredExecutionTime](#page-167-0), the attribute [minimumExe](#page-167-2)[cutionTime](#page-167-2) shall exist **[at the time when the configuration of the BSW](#page-13-3)**

<span id="page-168-7"></span>**[constr\_10327] Existence of attribute [MeasuredExecutionTime](#page-167-0).[nominalEx](#page-167-3)[ecutionTime](#page-167-3)** dFor each [MeasuredExecutionTime](#page-167-0), the attribute [nominalExe](#page-167-3)[cutionTime](#page-167-3) shall exist **[at the time when the configuration of the BSW](#page-13-3)**

<span id="page-168-4"></span>**[constr\_4032] Measured execution time** dThe attribute values of [MeasuredExecu-](#page-167-0)

[minimumExecutionTime](#page-167-2) <= [nominalExecutionTime](#page-167-3) <= [maximumExecution-](#page-167-1)

A [SimulatedExecutionTime](#page-168-0) describes the time information which are coming from

• [ExecutableEntity](#page-72-0) model on specific hardware with time weighting to simulate

<span id="page-168-1"></span><span id="page-168-0"></span>[MultidimensionalTime](#page-166-0) 0..1 aggr The maximum simulated execution time.

<span id="page-168-2"></span>[MultidimensionalTime](#page-166-0) 0..1 aggr The minimum simulated execution time.

<span id="page-168-3"></span>[MultidimensionalTime](#page-166-0) 0..1 aggr The nominal simulated execution time.

**Table 9.24: SimulatedExecutionTime**

<span id="page-168-8"></span>**[constr\_10331] Existence of attribute [SimulatedExecutionTime](#page-168-0).[maximumEx](#page-168-1)[ecutionTime](#page-168-1)** dFor each [SimulatedExecutionTime](#page-168-0), the attribute [maximumExe](#page-168-1)[cutionTime](#page-168-1) shall exist **[at the time when the configuration of the BSW](#page-13-3)**

169 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[module is finished](#page-13-3)**.c*()*

**[module is finished](#page-13-3)**.c*()*

**[module is finished](#page-13-3)**.c*()*

**9.5.5.7.3 SimulatedExecutionTime**

processor time behavior

*Class* **SimulatedExecutionTime**

**[module is finished](#page-13-3)**.c*()*

*Aggregated by* [ResourceConsumption.](#page-139-0)[executionTime](#page-140-4)

*Attribute Type Mult. Kind Note*

a simulation. Simulation could be based on:

• [ExecutableEntity](#page-72-0) model before generation code

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime *Note* Specifies the ExecutionTime which has been gathered using simulation means. *Base ARObject*, *[ExecutionTime](#page-161-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

[tionTime](#page-167-0) shall fulfill:

[Time](#page-167-1)c*()*

maximum ExecutionTime

minimum ExecutionTime

nominal ExecutionTime

<span id="page-169-4"></span>**[constr\_10332] Existence of attribute [SimulatedExecutionTime](#page-168-0).[minimumEx](#page-168-2)[ecutionTime](#page-168-2)** dFor each [SimulatedExecutionTime](#page-168-0), the attribute [minimumExe](#page-168-2)[cutionTime](#page-168-2) shall exist **[at the time when the configuration of the BSW](#page-13-3)**

<span id="page-169-5"></span>**[constr\_10333] Existence of attribute [SimulatedExecutionTime](#page-168-0).[nominalEx](#page-168-3)[ecutionTime](#page-168-3)** dFor each [SimulatedExecutionTime](#page-168-0), the attribute [nominalExe](#page-168-3)[cutionTime](#page-168-3) shall exist **[at the time when the configuration of the BSW](#page-13-3)**

<span id="page-169-3"></span>**[constr\_4033] Simulated execution time** dThe attribute values of [SimulatedExe-](#page-168-0)

[minimumExecutionTime](#page-168-2) <= [nominalExecutionTime](#page-168-3) <= [maximumExecution-](#page-168-1)

A [RoughEstimateOfExecutionTime](#page-169-0) describes the time information which are

<span id="page-169-2"></span>[String](#page-329-2) 0..1 attr Provides description on the rough estimate of the

<span id="page-169-1"></span>[MultidimensionalTime](#page-166-0) 0..1 aggr The estimated execution time.

**Table 9.25: RoughEstimateOfExecutionTime**

<span id="page-169-6"></span>**[constr\_10334] Existence of attribute [RoughEstimateOfExecutionTime](#page-169-0).[addi](#page-169-2)[tionalInformation](#page-169-2)** dFor each [RoughEstimateOfExecutionTime](#page-169-0), the attribute [additionalInformation](#page-169-2) shall exist **[at the time when the configuration](#page-13-3)**

<span id="page-169-7"></span>**[constr\_10335] Existence of attribute [RoughEstimateOfExecutionTime](#page-169-0).[es](#page-169-1)[timatedExecutionTime](#page-169-1)** dFor each [RoughEstimateOfExecutionTime](#page-169-0), the attribute [estimatedExecutionTime](#page-169-1) shall exist **[at the time when the config-](#page-13-3)**

170 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-169-0"></span>ExecutionTime.

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime

*Note* Provides a description of a rough estimate on the ExecutionTime.

*Base ARObject*, *[ExecutionTime](#page-161-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

**[module is finished](#page-13-3)**.c*()*

**[module is finished](#page-13-3)**.c*()*

**9.5.5.7.4 RoughEstimateOfExecutionTime**

*Class* **RoughEstimateOfExecutionTime**

*Aggregated by* [ResourceConsumption.](#page-139-0)[executionTime](#page-140-4)

**[of the BSW module is finished](#page-13-3)**.c*()*

**[uration of the BSW module is finished](#page-13-3)**.c*()*

*Attribute Type Mult. Kind Note*

[cutionTime](#page-168-0) shall fulfill:

based on some estimation.

[Time](#page-168-1)c*()*

additional Information

estimated ExecutionTime

<span id="page-170-0"></span>**10 Measurement and Calibration Support**

AUTOSAR allows to declare data for measurement and calibration (MC-data) in the description of software components as a well as for basic software. Software components can declare MC-data which are handled locally, as well as MC-data for which the location and access (during normal execution) is implemented by the RTE, for example data elements in ports, data shared between instances or data requiring software emulation support. BSW modules usually have only local data, but for software emulation support they also may declare calibration data that are handled by the RTE (see also

For the final configuration of the measurement and calibration tools another represen-

For a given RTE generator and ECU configuration, the data description part of the A2L-file could in principle be generated out of the "upstream" AUTOSAR descriptions of all involved components and modules (with additional address information from the linker). However, instead of this it has been decided for the AUTOSAR methodology to provide an additional intermediate ARXML work product, the so-called MC Support Data which is produced rather late in the ECU configuration process, out of which (with additional address information from the linker) the final A2L-file can be generated. The

• For the MC data coded by the RTE generator, the actual C-symbols - which are needed to find the memory addresses - depend on the RTE implementation and

• The names used for the data in the BSWM- and SWC-descriptions are not necessarily unique, due to the distributed development in AUTOSAR. In order to define unique names for display in the MC system (and also for other use cases) a socalled ECU Flat Map is provided (see [\[4\]](#page-10-3) [TR\_METH\_03008] and [TR\_METH\_- 02003] for the method and [\[7\]](#page-10-6) for the meta-model). These names shall be made

• The definition of data attributes - namely [SwDataDefProps](#page-331-0) - is subject to additions or redefinitions in several artifacts which could be produced in different process steps (for more on this see [\[6\]](#page-10-5)). In many cases this finally has to be evaluated by the RTE generator, therefore it is convenient, that the RTE generator also puts these final decisions on the [SwDataDefProps](#page-331-0) into a generated set of

• Information on the so-called calibration method has to be provided which is cur-

• By making use of a dedicated support format, an external tool is less dependent

171 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

tation is needed (so-called "A2L"-file) which is not part of AUTOSAR (see [\[21\]](#page-11-3)).

<span id="page-170-1"></span>**10.1 Overview on McSupportData**

chapter [6.10](#page-107-0) for the various data roles).

reasons for this approach are:

MC support data.

are not available in the "upstream" descriptions.

available to the MC tools through the MC-support-data.

rently only available in the ECU configuration of the RTE.

on the overall AUTOSAR meta-model.

• By making use of a dedicated support format, it is possible to restrict the information given to the operator of the final A2L generation to what is actually required

It has further been decided, that the MC support format (i.e. its part of the meta-model) reuses already existing concepts of the meta-model like categories and [SwDataDef-](#page-331-0)[Props](#page-331-0), because these concepts are close to the "upstream" descriptions and to "A2L"

The resulting model is shown in an overview in figure [10.1,](#page-172-0) which illustrates also the placement in the context of an ECU configuration. As the figure shows, the root element of the MC support [McSupportData](#page-173-1) is aggregated as splitable in an [Implemen](#page-129-0)[tation](#page-129-0). This means, that one such element describes the calibration support for all data located in this implementation which could be a BSW module/cluster/library or an SWC as well. The splitable-stereotype allows, that the data can be defined as a separate artifact and at another point in time, than the [Implementation](#page-129-0) itself. Especially, the support data for all calibration data located in the RTE shall be generated as

In addition to the support for external MCD-tools, the MC-support-data produced by the RTE generator also can contain information which is needed to support the software emulation of calibration data inside the ECU. This is explained in more detail in chapter

Furthermore, the MC-support-data produced by the RTE generator or a proprietary tool can contain information which is needed to support rapid prototyping. This is explained

172 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

in this step.

part of the RTE's own [BswImplementation](#page-122-0).

concepts as well.

[10.3.](#page-180-0)

in chapter [10.6.](#page-194-0)

 -

 -

 -

+rootSoftwareComposition 0..1

ARElement

0..1

--- 

-

McSupportData

 -

+mcParameterInstance 0..\*

«atpVariation» SwDataDefProps + additionalNativeTypeQualifier: NativeDeclarationString [0..1]

+subElement 0..\* {ordered}

«atpVariation,atpSplitable»

+ displayFormat: DisplayFormatString [0..1] + displayPresentation: DisplayPresentationEnum [0..1]

+ swValueBlockSize: Numerical [0..1] + swValueBlockSizeMult: Numerical [0..\*] {ordered}

+ swCalibrationAccess: SwCalibrationAccessEnum [0..1] + swImplPolicy: SwImplPolicyEnum [0..1] + swIntendedResolution: Numerical [0..1] + swInterpolationMethod: Identifier [0..1] + swIsVirtual: Boolean [0..1] «atpVariation»

+ stepSize: Float [0..1] + swAlignment: AlignmentType [0..1]

two cases:

McSwEmulationMethodSupport + category: Identifier [0..1] + shortLabel: Identifier [0..1]

+emulationSupport 0..\*

«atpVariation,atpSplitable»

Identifiable

0..\* +mcVariableInstance

«atpVariation,atpSplitable»

--- 

-

 -

+flatMapEntry 0..1

0..\*

+mcDataAssignment

RptSwPrototypingAccess

«enumeration» SwCalibrationAccessEnum

«enumeration» RptEnablerImplTypeEnum

 readOnly notAccessible readWrite

 none rptEnablerRam rptEnablerRom rptEnablerRamAndRom

+ rptHookAccess: RptAccessEnum [0..1] + rptReadAccess: RptAccessEnum [0..1] + rptWriteAccess: RptAccessEnum [0..1]

+resultingRptSwPrototypingAccess

+mcDataInstance

0..\*

0..1

«enumeration» RptAccessEnum

«enumeration» RptPreparationEnum

 none protected enabled

 none rptLevel1 rptLevel2 rptLevel3

<span id="page-172-0"></span>**Figure 10.1: Calibration Support Data attached to Implementation**

In general, MC support data shall be generated for all data with measurement or calibration access in modules or components. For the methodology, we have to distinguish

173 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ARElement

 -

+ecucValue

0..\*

--- 

-

«atpVariation,atpSplitable»

SwSystemconstantValueSet

McDataInstance + arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

«atpVariation,atpSplitable»

«atpSplitable»

+resultingProperties 0..1

ARElement

--- 

+measurableSystemConstantValues 0..\*

-

EcucModuleConfigurationValues

Implementation

«atpSplitable» +mcSupport 0..1

BswImplementation

+moduleDescription

AUTOSAR CP R22-11

EcucValueCollection

+ecuExtract 0..1

ARElement

ARElement AtpStructureElement System

Identifiable

ARElement AtpBlueprint AtpBlueprintable FlatMap

AtpPrototype Identifiable

RootSwCompositionPrototype

«atpVariation,atpSplitable»

«atpSplitable» +flatMap 0..1

FlatInstanceDescriptor + role: Identifier [0..1]

«atpVariation,atpSplitable» +instance 1..\*

RoleBasedMcDataAssignment + role: Identifier [0..1]

• MC support data is generated by the RTE generator for those data, which are allocated also by the RTE (resp. the BSW Scheduler). For BSW modules, this means that those data need to be declared as [BswInternalBehavior](#page-67-0)[.](#page-67-2) [arTypedPerInstanceMemory](#page-67-2). This is mandatory if calibration data need emulation support - note that for measurement data within basic software there is no use case requiring BSW data allocation by the RTE resp. the BSW Scheduler.

• MC support data are generated by any other tool if the data are allocated by the module or component itself, i.e. for [InternalBehavior](#page-66-0).[staticMemory](#page-67-1) and

<span id="page-173-0"></span>**[TPS\_BSWMDT\_04056] Multiplicity of [McSupportData](#page-173-1)** dThus in an ECU there will be at most one (generated) instance of [McSupportData](#page-173-1) for each [Implementation](#page-129-0)

*Note* Root element for all measurement and calibration support data related to one Implementation artifact on

separate one for each module or component, which owns private MC data.

<span id="page-173-1"></span>an ECU. There shall be one such element related to the RTE implementation (if it owns MC data) and a

**Tags:**

**Tags:**

**Tags:**

[McDataInstance](#page-178-0) \* aggr A data instance to be used for calibration.

[McDataInstance](#page-178-0) \* aggr A data instance to be used for measurement.

rptSupportData [RptSupportData](#page-199-0) 0..1 aggr The rapid prototyping support data belonging to this

**Table 10.1: McSupportData**

174 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

\* aggr Describes the calibration method used by the RTE. This

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Instance.variationPoint.shortLabel vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=rptSupportData

\* ref Sets of system constant values to be transferred to the

vh.latestBindingTime=postBuild

atp.Splitkey=mcParameterInstance.shortName, mc ParameterInstance.variationPoint.shortLabel

atp.Splitkey=mcVariableInstance.shortName, mcVariable

MCD system, because the system constants have been specified with "swCalibrationAccess" = readonly.

Implementation model, this description will be added later

implementation. The aggregtion is <<atpSplitable>> because in case of an already exisiting BSW

in the process, namely at code generation time.

atp.Splitkey=emulationSupport, emulation Support.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

software emulation in the ECU.

information is not needed for A2L generation, but to setup

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

[InternalBehavior](#page-66-0).[constantMemory](#page-66-3)

*Attribute Type Mult. Kind Note*

[McSwEmulationMethod](#page-181-0)

SwSystemconstant

<span id="page-173-6"></span><span id="page-173-2"></span>ValueSet

instance:c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

*Aggregated by [Implementation](#page-129-0)*[.mcSupport](#page-129-7)

[Support](#page-181-0)

*Class* **McSupportData**

*Base ARObject*

<span id="page-173-5"></span>emulation Support

<span id="page-173-3"></span>mcParameter Instance

<span id="page-173-4"></span>mcVariable Instance

measurable System ConstantValues

<span id="page-174-0"></span>**[TPS\_BSWMDT\_04057] Self-contained MC support artifact** dIt is important to understand, that the M1 model of an [McSupportData](#page-173-1) element shall be a self-contained tree of XML elements witch can be given to an external tool without needing all the "upstream" descriptions. This rule cannot be expressed by the meta-model, it is part of the methodology. This means that all XML elements which are taken over from SWC and BSWM descriptions without change (e.g. data types) still have to be copied into an own artifact. Especially, the links to input variables of axis definitions shall be modified as to point to the corresponding elements within the [McSupportData](#page-173-1).c

<span id="page-174-2"></span>• **[TPS\_BSWMDT\_04174] Association to [FlatMap](#page-311-0)** dThe association to [FlatMap](#page-311-0) shall be handled in a way that it points to the actual ECU Flat Map, in order to provide a backward link to the actual sources of the data for documentation

<span id="page-174-3"></span>• **[TPS\_BSWMDT\_04175] Support software emulation** dIn order to support software emulation of calibration data, a special reference to the description of the actual data in memory is needed. However, this is not relevant for A2L genera-

<span id="page-174-4"></span>• **[TPS\_BSWMDT\_04176] Self-contained MC support artifact** dThe elements under [McSupportData](#page-173-1) can still contain compile-time variation points. These need to be resolved in sync with the variants selected before compilation of the software, so that the generated A2L content corresponds to the actual code. Therefore, as long as the variants are not resolved, the variation points in the MC support artifact will depend on the system constants needed to resolve these

<span id="page-174-5"></span>• **[TPS\_BSWMDT\_04177] Support of functional modeling** dIn order to support the functional modeling of measurement and calibration data, additional artifacts (based on meta-class [McFunction](#page-187-0)) are (optionally) needed as input to the A2L

<span id="page-174-6"></span>• **[TPS\_BSWMDT\_04178] Support of rapid prototyping** dIn order to support particular rapid prototyping solutions, references to the description of communication behavior of the involved software components are required.c*[\(RS\\_BSWMD\\_-](#page-18-10)*

<span id="page-174-1"></span>**[TPS\_BSWMDT\_04058] [McSupportData](#page-173-1).[measurableSystemConstantValues](#page-173-2)** dIn addition to variables and parameters, also names and values of system constants may need to be transferred to an MCD tool in order to be displayed. These are modeled by the role [McSupportData](#page-173-1).[measurableSystemConstantValues](#page-173-2). Note that the values of system constants are also possibly subject to compile-time variation (not

175 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

generator.c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)* For more information see chapter [10.4.](#page-186-0)

tion.c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)* For more information see chapter [10.3.](#page-180-0)

variants.c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)* Please refer to figure [10.1.](#page-172-0)

*[00062\)](#page-18-10)* For more information see chapter [10.6.](#page-194-0)

visible in the figure).c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

For details on variant handling refer to [\[1\]](#page-10-0).

*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

There are several exceptions from this rule:

purposes.c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

The final A2L-generation is not part of AUTOSAR, but in order to get the complete picture, it should be mentioned, that in addition to the MC support data some further

• Output from the linker to find the actual memory addresses, as the MC support data will only contain the C-symbols. In addition, the actual (physical) memory segments shall be found from the linker output in cases where the address is not global. Note that the abstract sections defined by [MemorySection](#page-145-0) do not deliver

• Driver specific access information (so called IF-DATA sections) needed by the MC system as part of the A2L-file. These are described in a special non-AUTOSAR data format and shall be generated by the driver modules, e.g. XCP.

• Via the AUTOSAR meta-class [AliasNameSet](#page-175-0) (see [\[7\]](#page-10-6)) one can provide alternative names as identifiers for the A2L data which could be used by the A2L generator to supersede names given by the MC support data. One possible use case is to resolve name conflicts of system constants which may happen if [SwSys](#page-336-0)[temconst](#page-336-0) names are to be copied to the A2L file out of different [ARPackage](#page-295-2)s

(this kind of name conflict cannot be resolved by a [FlatMap](#page-311-0)).

types are converted into A2L which are coded as C-enums.[1](#page-175-1)

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

*Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=AliasNameSets

*Referrable*, *PackageableElement*, *[Referrable](#page-322-1)*

<span id="page-175-0"></span>A2L-Generator.

[ties](#page-178-1).additionalNativeTypeQualifier.

• Administrative data for the A2L-File which are nor delivered by AUTOSAR.

*Note* This meta-class represents a set of AliasNames. The AliasNameSet can for example be an input to the

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-312-0)*, *Multilanguage*

**Table 10.2: AliasNameSet**

<span id="page-175-3"></span>**[constr\_10362] Existence of attribute [AliasNameSet](#page-175-0).[aliasName](#page-175-2)** dFor each [AliasNameSet](#page-175-0), the attribute [aliasName](#page-175-2) shall exist at least once **[at the time](#page-13-3)**

<span id="page-175-1"></span><sup>1</sup>This is indicated by the string "enum" as part of the [McDataInstance](#page-178-0).[resultingProper-](#page-178-1)

176 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[when the configuration of the BSW module is finished](#page-13-3)**.c*()*

**Tags:**

Point.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=aliasName.shortLabel, aliasName.variation

<span id="page-175-2"></span>aliasName [AliasNameAssignment](#page-176-1) \* aggr AliasNames contained in the AliasNameSet.

• It is up to the A2L generator (and possibly project specific configuration) how data

information is required (see also [\[4\]](#page-10-3)) :

this information.

*Class* **AliasNameSet**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class* **AliasNameAssignment**

*Aggregated by* [AliasNameSet](#page-175-0)[.aliasName](#page-175-2)

label MultilanguageLong Name

tools.

*Base ARObject*

<span id="page-176-1"></span>Identifiable.

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

*Attribute Type Mult. Kind Note*

<span id="page-176-0"></span>**10.2 Attributes for McSupportData**

*Note* This meta-class represents the ability to associate an alternative name to a flat representations or an

flatInstance [FlatInstanceDescriptor](#page-310-0) 0..1 ref Assignment of a unique name to a flat representation.

<span id="page-176-2"></span>shortLabel [String](#page-329-2) 1 attr This attribute represents the alias name. It is modeled as

**Table 10.3: AliasNameAssignment**

<span id="page-176-3"></span>**[constr\_10363] Existence of attribute [AliasNameAssignment](#page-176-1).[shortLabel](#page-176-2)** dFor each [AliasNameAssignment](#page-176-1), the attribute [shortLabel](#page-176-2) shall exist **[at the time](#page-13-3)**

Figure [10.2](#page-177-0) and the following class tables show the attributes which are to be attached to the [McSupportData](#page-173-1) in order to support measurement and calibration by external

177 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[when the configuration of the BSW module is finished](#page-13-3)**.c*()*

identifiable [Identifiable](#page-312-0) 0..1 ref Assignment of a unique name to an Identifiable.

tools or as a name for component instances in the ECU extract. Note that flatInstance and identifiable are mutually exclusive.

The usage of this name is defined outside of AUTOSAR. For example this name can be used by MCD

**Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=20

applied within AUTOSAR.

**Stereotypes:** atpIdentityContributor **Tags:**xml.sequenceOffset=10

string because the alias name is used outside of AUTOSAR and therefore no naming conventions can be

0..1 aggr This represents an "Alias LongName".

McSupportData

McDataInstance

«atpVariation» SwDataDefProps

+resultingProperties 0..1

«atpSplitable»

+ arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

+ additionalNativeTypeQualifier: NativeDeclarationString [0..1] + displayFormat: DisplayFormatString [0..1] + displayPresentation: DisplayPresentationEnum

+ swImplPolicy: SwImplPolicyEnum [0..1] + swIntendedResolution: Numerical [0..1] + swInterpolationMethod: Identifier [0..1] + swIsVirtual: Boolean [0..1] «atpVariation»

+ swValueBlockSize: Numerical [0..1] + swValueBlockSizeMult: Numerical [0..\*]

> <span id="page-177-0"></span>SwBitRepresentation + bitPosition: Integer [0..1] + numberOfBits: Integer [0..1]

**Figure 10.2: Attributes of MC Support Data**

Note that [McSupportData](#page-173-1) is a list of calibration elements (parameters) and measurement elements (variables) in which the component hierarchy has been removed. All elements of the list are described by meta-class [McDataInstance](#page-178-0). This meta-class allows to define arrays and structures, but is does not need a type-prototype-pattern,

178 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+swBitRepresentation 0..1

SwCalprmAxisSet ARElement

[0..1] + stepSize: Float [0..1] + swAlignment: AlignmentType [0..1] + swCalibrationAccess: SwCalibrationAccessEnum

[0..1]

AtpBlueprint AtpBlueprintable BaseType SwBaseType

SwRecordLayout

SwVariableRefProxy

+swHostVariable 0..1

«atpVariation,atpSplitable»

+baseType 0..1

+swRecordLayout

because it is not designed for reuse on M1:

0..1

--- 

-

 -

{ordered}

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

«atpVariation,atpSplitable»

+mcParameterInstance 0..\*

+subElement 0..\* {ordered} Identifiable

0..\* +mcVariableInstance

«atpVariation,atpSplitable»

AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable

Identifiable

ARElement

ARElement AtpBlueprint AtpBlueprintable

CompuMethod

+unit 0..1

+unit 0..1

0..1

+dataConstr 0..1

+swCalprmAxisSet

0..1

+flatMapEntry 0..1

+compuMethod

FlatInstanceDescriptor + role: Identifier [0..1]

Unit + factorSiToUnit: Float [0..1] + offsetSiToUnit: Float [0..1]

DataConstr

«enumeration» SwCalibrationAccessEnum

 readOnly notAccessible readWrite

an array of data. The attribute determines the size of the

Map. This allows to trace back to the original specification of the generated data instance. This link shall be added by the RTE generator mainly for documentation purposes.

• The McDataInstance may represent an array or struct in which only the subElements correspond

• The McDataInstance may represent a task local buffer for rapid prototyping access which is different from the "main instance" used for

description of calibration data structures published by the RTE generator. This is used to support emulation methods inside the ECU, it is not required for A2L

this data instance. Use Case: Rapid Prototyping

the indication of related McDataElement implementing the of "RP global buffer", "RP global measurement

decisions taken by the RTE generator for the actually implemented data instance. Only those properties are relevant here, which are needed for the measurement

\* aggr An assignment between McDataInstances. This supports

**Tags:**atp.Splitkey=resultingProperties

buffer", "RP enabler flag".

and calibration system. **Stereotypes:** atpSplitable

array in terms of number of elements.

DISPLAY\_IDENTIFIER attribute.

The reference is optional because

to FlatMap entries.

measurement access.

0..1 aggr Reference to the corresponding data instance in the

generation.

[McDataAccessDetails](#page-196-1) 0..1 aggr Refers to "upstream" information on how the RTE uses

<span id="page-178-1"></span>[SwDataDefProps](#page-331-0) 0..1 aggr These are the generated properties resulting from

5

179 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **McDataInstance**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

<span id="page-178-0"></span>calibration of this data instance. The most important attributes are:

for display by the MC system.

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

[ImplementationElement](#page-185-0) [InParameterInstance](#page-185-0)

<span id="page-178-4"></span>[RoleBasedMcData](#page-323-0) [Assignment](#page-323-0)

[Ref](#page-185-0)

[Instance](#page-173-4)

<span id="page-178-2"></span>instanceIn Memory

<span id="page-178-3"></span>mcDataAccess Details

mcData Assignment

resulting Properties

*Note* Describes the specific properties of one data instance in order to support measurement and/or

otherwise ImplementationDataType) as far as applicable.

which holds the complete McSupportData for a given Implementation.

*Aggregated by* [McDataInstance](#page-178-0)[.subElement,](#page-179-1) [McSupportData.](#page-173-1)[mcParameterInstance,](#page-173-3) [McSupportData.](#page-173-1)[mcVariable](#page-173-4)

arraySize PositiveInteger 0..1 attr The existence of this attribute turns the data instance into

displayIdentifier McdIdentifier 0..1 attr An optional attribute to be used to set the ASAM ASAP2

flatMapEntry [FlatInstanceDescriptor](#page-310-0) 0..1 ref Reference to the corresponding entry in the ECU Flat

• Its shortName is copied from the ECU Flat map (if applicable) and will be used as identifier and

• The symbol is the one used in the programming language. It will be used to find out the actual memory address by the final generation tool with the help of linker generated information. It is assumed that in the M1 model this part and all the aggregated and referred elements (with the exception of the Flat Map and the references from ImplementationElementInParameterInstanceRef and McAccessDetails) are completely generated from "upstream" information. This means, that even if an element like e.g. a CompuMethod is only used via reference here, it will be copied into the M1 artifact

• The category is copied from the corresponding data type (ApplicationDataType if defined,

on the role of this data instance, for example in the

"struct" which is given by the source element. This information will be used by the final generator to set up

prototyping at data accesses for a hook based bypassing.

during final generation of the MC configuration data (e.g. "A2L" file) . It shall be the name of the element in the programming language such that it can be identified in

In case the McDataInstance is part of composite data in the programming language, the symbol String may include parts denoting the element context, unless the context is given by the symbol attribute of an enclosing McDataInstance. This means in particular for the C language that the "." character shall be used as a separator between the name of a "struct" variable the

The symbol can differ from the shortName in case of

It is an optional attribute since it may be missing in case the instance represents an element (e.g. a single array element) which has no name in the linker map.

0..1 aggr Describes the implemented accessibility of data and modes by the rapid prototyping tooling.

context of rapid prototyping.

the correct addressing scheme. **Stereotypes:** atpSplitable; atpVariation

linker generated information.

name of one of its elements.

generated C data declarations.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=symbol

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

<span id="page-179-5"></span><span id="page-179-1"></span>[McDataInstance](#page-178-0) \* aggr This relation indicates, that the target element is part of a

**Tags:**

4

<span id="page-179-3"></span>role Identifier 0..1 attr An optional attribute to be used for additional information

rptImplPolicy [RptImplPolicy](#page-203-0) 0..1 aggr Describes the implemented code preparation for rapid

<span id="page-179-2"></span>symbol SymbolString 0..1 attr This String is used to determine the memory address

**Table 10.4: McDataInstance**

An [McDataInstance](#page-178-0) may represent the root of a nested composite of arrays and/or structs. This is modeled by adding appropriate [subElement](#page-179-1)s. In this case, the attribute [McDataInstance](#page-178-0).[symbol](#page-179-2) shall be set only for those elements which actually are visible in the linker map. This should be always the case for the the root element of

<span id="page-179-6"></span>**[constr\_4062] Mandatory symbol for [McDataInstance](#page-178-0) root** d[McDataInstance](#page-178-0)s directly aggregated in [McSupportData](#page-173-1) shall have a valid [McDataInstance](#page-178-0).[sym-](#page-179-2)

<span id="page-179-0"></span>**[TPS\_BSWMDT\_04059] Granularity of [McDataInstance](#page-178-0).[subElement](#page-179-1)s** dNote that it is possible to e.g. define single array elements or struct elements as to be measured or calibrated (the referencing mechanism used in the [FlatInstanceDescriptor](#page-310-0) is capable of stating array indexes). In this case one needs to define one [McDataIn](#page-178-0)[stance](#page-178-0) representing the globally visible C-array or -struct (and stating its symbol) and

180 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

such a composite (otherwise its address cannot be assigned via the linker map):

*Class* **McDataInstance**

[RptSwPrototyping](#page-199-1)

[Access](#page-199-1)

<span id="page-179-4"></span>resultingRptSw Prototyping Access

subElement (ordered)

[bol](#page-179-2).c*()*

appropriate [subElement](#page-179-1)s for the nested elements to be measured and link these el-

<span id="page-180-1"></span>**[TPS\_BSWMDT\_04060] [McDataInstance](#page-178-0).[resultingProperties](#page-178-1)** dThe figure also shows the meta-classes of the typical elements which might be attached to an [McDataInstance](#page-178-0) via its [SwDataDefProps](#page-331-0). These elements (and their further detailing, which is not shown here) are used in the same way as in the SWCT (see [\[6\]](#page-10-5)) though, as already mentioned, it is expected that the support data will contain copies of the elements found in the SWC- and BSWM-descriptions which refer to each other

<span id="page-180-2"></span>**[TPS\_BSWMDT\_04114] Using the hierarchical structuring of [McDataInstance](#page-178-0)[.](#page-179-1) [subElement](#page-179-1)s** dThe structure of the [subElement](#page-179-1)s shall follow the structure of the corresponding [ApplicationDataType](#page-297-2) respectively [ImplementationDataType](#page-314-0). The value of the symbol attribute of the [subElement](#page-179-1)s shall exist and it shall reflect the symbol of the [subElement](#page-179-1) only (as opposed to reflecting the full combined symbol

<span id="page-180-3"></span>**[TPS\_BSWMDT\_04115] Use of indexing for array element of [subElement](#page-179-1)s** d[Mc-](#page-178-0)[DataInstance](#page-178-0)s have to be created for those array elements that are accessed by MCD in separate and these have to be put as [subElement](#page-179-1)s under an [McDataIn](#page-178-0)[stance](#page-178-0) representing the whole array. The symbol of the [subElement](#page-179-1) shall contain

The RTE generator provides several methods to allocate calibration data in a way, that they can be emulated by software on the ECU during an online calibration procedure, see [\[13\]](#page-10-12) for a more detailed description. If such an emulation is configured, the calibration data changed during online calibration are "emulated" by e.g. a Complex Driver, but the access to these data by the functional software is still handled by the RTE. In order to generate or configure the emulation code of e.g. the Complex Driver, the RTE generator has to publish a detailed description of the data structure of the calibration data and supporting elements which directly correspond to its C-code. This information is created by the RTE generator as part the [BswInternalBehavior](#page-67-0) of its own

BSWMD, namely by defining local data descriptions as had been shown earlier.

(Note: These local data descriptions should not be mixed up with the input defining the calibration data from the perspective of the module or component using the data. These are for example given as [BswInternalBehavior](#page-67-0).[arTypedPerInstance-](#page-67-2)

The generated data descriptions of the RTE are an M1 model of [DataPrototype](#page-304-2)s based on [ImplementationDataType](#page-314-0)s using the "normal" meta-model elements. But in addition the RTE generator has to provide an information on the so-called calibration method which it actually uses and how this relates to the generated data struc-

181 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ements to the individual [FlatInstanceDescriptor](#page-310-0)s.c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

in a self-contained manner.c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

starting from the root element).c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

the array index in the C-notation, e.g [4].c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

[Memory](#page-67-2) in the BSWMD of the using module, see figure [6.15.](#page-108-2))

tures (see [\[13\]](#page-10-12) for details).

<span id="page-180-0"></span>**10.3 Support for Software Emulation of Calibration Data**

ARElement

McSupportData

Implementation

«atpSplitable» +mcSupport 0..1

McSwEmulationMethodSupport + category: Identifier [0..1] + shortLabel: Identifier [0..1]

«atpVariation,atpSplitable»

+emulationSupport 0..\*

McParameterElementGroup + shortLabel: Identifier [0..1]

+elementGroup 0..\*

This is expressed by the meta-class [McSwEmulationMethodSupport](#page-181-0) which for convenience is attached to the [McSupportData](#page-173-1) as shown in figure [10.3](#page-181-1) and the next two

> AutosarDataPrototype VariableDataPrototype

+staticMemory 0..\*

+baseReference 0..1

+referenceTable

+ramLocation 0..1

<span id="page-181-0"></span>+romLocation 0..1

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

**Figure 10.3: Describing the Software Emulation Method for Calibration Data**

*Note* This denotes the method used by the RTE to handle the calibration data. It is published by the RTE

<span id="page-181-4"></span>baseReference [VariableDataPrototype](#page-109-0) 0..1 ref Refers to the base pointer in case of the double-pointered

5

182 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-181-2"></span>category Identifier 0..1 attr Identifies the actual method. The possible names shall

• double pointered method: only baseReference is mandatory • single pointered method: only referenceTable is mandatory • initRam method: only elementGroup(s) are mandatory

generator and can be used e.g. to generate the corresponding emulation method in a Complex Driver. According to the actual method given by the category attribute, not all attributes are always needed:

Note: For single/double pointered method the group locations are implicitly accessed via the reference table and their location can be found from the initial values in the M1 model of the respective pointers. Therefore, the description of elementGroups is not needed in these cases. Likewise, for double pointered method the reference table description can be accessed via the M1 model under baseReference.

method.

correspond to the symbols of the ECU configuration parameter for the calibration method of the RTE, and can

actual RTE code. Depending on the category, this information maybe required to set up the emulation code.

include vendor specific methods. **Tags:**xml.sequenceOffset=-90

\* aggr Denotes the grouping of calibration parameters in the

0..1

AtpStructureElement

«atpVariation,atpSplitable»

InternalBehavior

 -

--- 

+constantMemory

*Base ARObject*

0..\*

*Class* **McSwEmulationMethodSupport**

*Aggregated by* [McSupportData.](#page-173-1)[emulationSupport](#page-173-5)

<span id="page-181-3"></span>elementGroup [McParameterElement](#page-182-0) [Group](#page-182-0)

*Attribute Type Mult. Kind Note*

«atpVariation,atpSplitable»

-

<span id="page-181-1"></span>AutosarDataPrototype ParameterDataPrototype

class tables.

AUTOSAR CP R22-11

--- 

-

 -

4

<span id="page-182-5"></span>referenceTable [VariableDataPrototype](#page-109-0) 0..1 ref Refers to the pointer table in case of the single-pointered

**Table 10.5: McSwEmulationMethodSupport**

<span id="page-182-6"></span>**[constr\_10340] Existence of attribute [McSwEmulationMethodSupport](#page-181-0).[cat](#page-181-2)[egory](#page-181-2)** dFor each [McSwEmulationMethodSupport](#page-181-0), the attribute [category](#page-181-2) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

<span id="page-182-7"></span>**[constr\_10341] Existence of attribute [McSwEmulationMethodSupport](#page-181-0).[short-](#page-182-1)[Label](#page-182-1)** dFor each [McSwEmulationMethodSupport](#page-181-0), the attribute [shortLabel](#page-182-1) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

<span id="page-182-1"></span>shortLabel Identifier 0..1 attr Assigns a name to this element.

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

shortLabel Identifier 0..1 attr Assigns a name to this element.

**time when the configuration of the BSW module is finished**.c*()*

*Note* Denotes a group of calibration parameters which are handled by the RTE as one data structure.

<span id="page-182-2"></span>ramLocation [VariableDataPrototype](#page-109-0) 0..1 ref Refers to the RAM location of this parameter group. To be

**Table 10.6: McParameterElementGroup**

<span id="page-182-8"></span>**[constr\_10342] Existence of the reference in the role [McParameterElement-](#page-182-0)[Group](#page-182-0).[ramLocation](#page-182-2)** dFor each [McParameterElementGroup](#page-182-0), the reference in the role [ramLocation](#page-182-2) shall exist **at the time when the configuration of the BSW mod-**

<span id="page-182-9"></span>**[constr\_10343] Existence of the reference in the role [McParameterElement-](#page-182-0)[Group](#page-182-0).[romLocation](#page-182-3)** dFor each [McParameterElementGroup](#page-182-0), the reference in the role [romLocation](#page-182-3) shall exist **at the time when the configuration of the BSW mod-**

<span id="page-182-10"></span>**[constr\_10344] Existence of attribute [McParameterElementGroup](#page-182-0).[shortLabel](#page-182-4)** dFor each [McParameterElementGroup](#page-182-0), the attribute [shortLabel](#page-182-4) shall exist **at the**

183 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

method.

**Tags:**xml.sequenceOffset=-100

used for the init-RAM method.

**Tags:**xml.sequenceOffset=-100

<span id="page-182-0"></span>0..1 ref Refers to the ROM location of this parameter group. To be used for the init-RAM method.

*Class* **McSwEmulationMethodSupport**

*Class* **McParameterElementGroup**

<span id="page-182-4"></span><span id="page-182-3"></span>[Prototype](#page-109-1)

*Aggregated by* [McSwEmulationMethodSupport.](#page-181-0)[elementGroup](#page-181-3) *Attribute Type Mult. Kind Note*

**[finished](#page-13-3)**.c*()*

**[finished](#page-13-3)**.c*()*

*Base ARObject*

romLocation [ParameterData](#page-109-1)

**ule is finished**.c*()*

**ule is finished**.c*()*

<span id="page-183-0"></span>**[TPS\_BSWMDT\_04061] [McSwEmulationMethodSupport](#page-181-0).[category](#page-313-0)** dThe value of [McSwEmulationMethodSupport](#page-181-0).[category](#page-313-0) can either correspond to the enumeration value of the RTE configuration parameter RteCalibrationSupport (namely DOUBLE\_POINTERED, SINGLE\_POINTERED or INITIALIZED\_RAM, see [\[13\]](#page-10-12)), or it can be chosen differently in order to denote a vendor specific method.c*[\(RS\\_BSWMD\\_-](#page-18-10)*

<span id="page-183-2"></span>**[constr\_4044] Content of [McSwEmulationMethodSupport](#page-181-0)** dThe following con-

• If [category](#page-313-0) is INITIALIZED\_RAM, one or more [elementGroup](#page-181-3)s shall exist.

<span id="page-183-1"></span>**[TPS\_BSWMDT\_04062] Upstream reference for emulation support** dFor a full support of software emulation, we also need a relation between the "upstream" parameter description (represented by an entry in the ECU Flat Map) and the actually implemented code element. The required reference [ImplementationElementInParam](#page-185-0)[eterInstanceRef](#page-185-0) is attached to [McDataInstance](#page-178-0). This is mainly done for convenience, as [McDataInstance](#page-178-0) is generated in the same step and already refers to the Flat Map. This part of the meta-model assumes, that the RTE generator uses [ImplementationDataType](#page-314-0)s to describe the implemented data structures and that each implemented parameter element is part of a group, thus resulting in a [Imple](#page-315-0)[mentationDataTypeElement](#page-315-0) as the target of the reference.c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)* Figure [10.4](#page-184-0) shows the relation between the "upstream" parameter description and the

184 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• If [category](#page-313-0) is DOUBLE\_POINTERED, a [baseReference](#page-181-4) shall exist.

• If [category](#page-313-0) is SINGLE\_POINTERED, a [referenceTable](#page-182-5) shall exist.

straints hold for the attributes of [McSwEmulationMethodSupport](#page-181-0):

*[00062\)](#page-18-10)*

c*()*

actually implemented code element.

ARElement

--- 

«atpVariation,atpSplitable»

-

McSupportData

Implementation

«atpSplitable» +mcSupport 0..1

McSwEmulationMethodSupport + category: Identifier [0..1] + shortLabel: Identifier [0..1]

«atpVariation,atpSplitable»

+emulationSupport 0..\*

 -

AtpStructureElement InternalBehavior

«atpVariation,atpSplitable»

+constantMemory 0..\*

BswInternalBehavior

ParameterDataPrototype

 -

+perInstanceParameter 0..\*

+context 0..1

«atpVariation,atpSplitable»

+behavior 0..1

DataPrototype AutosarDataPrototype

--- 

-

ARElement AtpType

<span id="page-184-0"></span>AbstractImplementationDataType

--- 

-

 -

«atpVariation,atpSplitable»

--- 

-

> +subElement 0..\* {ordered}

**Figure 10.4: Reference to the Implemented Data needed for Emulation**

185 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ImplementationDataType + dynamicArraySizeProfile: String [0..1] + isStructWithOptionalElement: Boolean [0..1] + typeEmitter: NameToken [0..1]

AutosarDataType

+type

«isOfType»

0..1 {redefines atpType}

BswImplementation

AUTOSAR CP R22-11

Identifiable

«atpVariation,atpSplitable»

McDataInstance + arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

«atpVariation,atpSplitable»

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

+mcParameterInstance 0..\*

+subElement 0..\* {ordered}

+instanceInMemory 0..1

+subElement 0..\* {ordered}

ImplementationElementInParameterInstanceRef

AtpStructureElement Identifiable

AbstractImplementationDataTypeElement

+target 0..1

ImplementationDataTypeElement

 -

*Class* **ImplementationElementInParameterInstanceRef**

parameters, this "instance ref" is needed.

Element isn't derived from AtpPrototype.

*Attribute Type Mult. Kind Note*

software data structure.

*Aggregated by* [McDataInstance](#page-178-0)[.instanceInMemory](#page-178-2)

DataTypeElement

[Prototype](#page-109-1)

<span id="page-185-2"></span>target AbstractImplementation

*Base ARObject*

constraint:

tified.

[instanceInMemory](#page-178-2).c*()*

<span id="page-185-1"></span>context [ParameterData](#page-109-1)

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

*Note* Describes a reference to a particular ImplementationDataTypeElement instance in the context of a given

<span id="page-185-0"></span>ParameterDataPrototype. Thus it refers to a particular element in the implementation description of a

Use Case: The RTE generator publishes its generated structure of calibration parameters in its BSW module description using the "constantMemory" role of ParameterDataPrototypes. Each ParameterData

Note that this class follows the pattern of an InstanceRef but is not implemented based on the abstract classes because the ImplementationDataType isn't either, especially because ImplementationDataType

0..1 ref The referred data element.

**Table 10.7: ImplementationElementInParameterInstanceRef**

<span id="page-185-5"></span>**[constr\_10345] Existence of the reference in the role [ImplementationEle](#page-185-0)[mentInParameterInstanceRef](#page-185-0).[context](#page-185-1)** dFor each [ImplementationEle](#page-185-0)[mentInParameterInstanceRef](#page-185-0), the reference in the role [context](#page-185-1) shall exist **at**

<span id="page-185-6"></span>**[constr\_10346] Existence of the reference in the role [ImplementationEle](#page-185-0)[mentInParameterInstanceRef](#page-185-0).[target](#page-185-2)** dFor each [ImplementationEle](#page-185-0)[mentInParameterInstanceRef](#page-185-0), the reference in the role [target](#page-185-2) shall exist **at**

<span id="page-185-3"></span>**[constr\_4034] Target and context of MC emulation reference** dWithin one [Imple](#page-185-0)[mentationElementInParameterInstanceRef](#page-185-0), the [target](#page-185-2) shall refer to a sub-

If the elements to be measured or calibrated are part of arrays or structs, it is important to define the references in a consistent and complete way for all sub-elements involved in order to avoid ambiguities. Since the [ImplementationElementInParam](#page-185-0)[eterInstanceRef](#page-185-0) allows to define only one context element, we need the following

<span id="page-185-4"></span>**[constr\_4061] Completeness of MC emulation reference** dIf an [McDataInstance](#page-178-0) in the role of a [subElement](#page-179-1) of another [McDataInstance](#page-178-0) specifies an [instanceIn-](#page-178-2)[Memory](#page-178-2), then the containing [McDataInstance](#page-178-0) shall also specify an [instanceIn-](#page-178-2)[Memory](#page-178-2). The [target](#page-185-2) of the latter (i.e. upper level) [instanceInMemory](#page-178-2) shall be identical (including array index, if defined) to the [context](#page-185-1) of the first (i.e. lower level)

Without this constraint, it would be possible to define a reference to an inner element of nested arrays/structs without that the corresponding global C variable could be iden-

186 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

element of the [ParameterDataPrototype](#page-109-1) which is referred as [context](#page-185-1).c*()*

**the time when the configuration of the BSW module is finished**.c*()*

**the time when the configuration of the BSW module is finished**.c*()*

0..1 ref The context for the referred element.

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

Prototype describes a group of single calibration parameters. In order to point to these single

<span id="page-186-0"></span>**10.4 Support for Functional Modeling of Measurement and Cali-**

The "A2L" description format for measurement and calibration data allows to associate the data with so-called *functions* in order to guide the calibration engineer in handling

Such functions are mainly logical constructs and do not necessarily match to software objects like modules or components in the sense of AUTOSAR. However, since it is the goal of measurement and calibration support of AUTOSAR to be able to generate A2L descriptions from AUTOSAR XML descriptions, the AUTOSAR meta-model also

<span id="page-186-1"></span>**[TPS\_BSWMDT\_04078] Semantics of [McFunction](#page-187-0)** dThe meta-class [McFunction](#page-187-0) together with associated [McFunctionDataRefSet](#page-188-2)s can be used to define the association of measurement and/or calibration data in a software system to a logical function in various roles. In addition, it allows to structure such functions hierarchically.c

Note that [McFunction](#page-187-0) is an [ARElement](#page-295-1) so it can be used to define standalone artifacts which strictly speaking do not belong to any particular BSWMD. Nonetheless this part of the meta-model is described in this document because it belongs to the overall

McFunction

«atpVariation» McFunctionDataRefSet

«atpSplitable»

 

 

**Figure 10.5: Meta-model for [McFunction](#page-187-0)**

187 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

 

- - 

«atpSplitable»

+inMeasurementSet 0..1

a large number of such data (see description of the keyword FUNCTION in [\[21\]](#page-11-3)).

provides the means to define such functions in the sense of A2L.

**bration**

*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

support for measurement and calibration.

Identifiable

«atpSplitable» +refCalprmSet 0..1

+subFunction 0..\*

ARElement AtpBlueprint AtpBlueprintable - -- -

 - 

+flatMapEntry 0..1

FlatInstanceDescriptor

«atpSplitable»

0..\*

FlatMap

«atpVariation,atpSplitable»

+instance 1..\*

+ role: Identifier [0..1]

+flatMapEntry

«atpSplitable» +defCalprmSet 0..1

AUTOSAR CP R22-11

ARElement

«atpSplitable»

+locMeasurementSet 0..1

Identifiable

McDataInstance

«atpSplitable»

0..\*

McSupportData

«atpVariation,atpSplitable»

0..\* +mcVariableInstance

+ arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

+mcDataInstance

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

«atpVariation,atpSplitable»

+mcParameterInstance 0..\*

«atpSplitable»

+outMeasurementSet 0..1

parameters) defined in this function.

**Stereotypes:** atpSplitable

atp.Splitkey=defCalprmSet xml.sequenceOffset=10

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

atp.Splitkey=refCalprmSet xml.sequenceOffset=20

**Stereotypes:** atpSplitable

atp.Splitkey=subFunction xml.sequenceOffset=70

atp.Splitkey=inMeasurementSet xml.sequenceOffset=30

atp.Splitkey=locMeasurementSet xml.sequenceOffset=50

atp.Splitkey=outMeasurementSet xml.sequenceOffset=60

parameters) referred by this function.

**Tags:**

[McFunctionDataRefSet](#page-188-2) 0..1 aggr Refers to the set of measurable input data for this function.

**Tags:**

**Tags:**

[McFunctionDataRefSet](#page-188-2) 0..1 aggr Refers to the set of measurable output data from this function.

**Tags:**

**Tags:**

function.

**Tags:**

<span id="page-187-5"></span>refCalprmSet [McFunctionDataRefSet](#page-188-2) 0..1 aggr Refers to the set of adjustable data (= calibration

<span id="page-187-6"></span>subFunction [McFunction](#page-187-0) \* ref A sub-function that is seen as part of the enclosing

**Table 10.8: McFunction**

188 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[McFunctionDataRefSet](#page-188-2) 0..1 aggr Refers to the set of measurable local data in this function.

*Class* **McFunction**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

• structure functions hierarchically **Tags:**atp.recommendedPackage=McFunctions

<span id="page-187-1"></span>*Element*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

inMeasurement

Measurement

Measurement

<span id="page-187-2"></span>Set

loc

<span id="page-187-3"></span>Set

out

<span id="page-187-4"></span>Set

<span id="page-187-0"></span>• assign calibration parameters to a logical function • assign measurement variables to a logical function

*Note* Represents a functional element to be used as input to support measurement and calibration. It is used to

*Base [ARElement](#page-295-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *Packageable*

defCalprmSet [McFunctionDataRefSet](#page-188-2) 0..1 aggr Refers to the set of adjustable data (= calibration

example a calibration parameter or measured variable. Note: This atpSplitable property has no atp.Splitkey due

part of the set, i.e. a calibration parameter or measured

Note: This atpSplitable property has no atp.Splitkey due

to atpVariation (PropertySetPattern).

to atpVariation (PropertySetPattern).

**Stereotypes:** atpSplitable **Tags:**xml.sequenceOffset=10

**Stereotypes:** atpSplitable **Tags:**xml.sequenceOffset=20

*Class* <<atpVariation>> **McFunctionDataRefSet**

<span id="page-188-2"></span>• either by entries in a FlatMap

**Tags:**vh.latestBindingTime=preCompileTime

<span id="page-188-3"></span>[Function](#page-187-0)[.outMeasurementSet,](#page-187-4) [McFunction.](#page-187-0)[refCalprmSet](#page-187-5)

on the process and tool environment.

representation of the data.

*Attribute Type Mult. Kind Note*

[stanceDescriptor](#page-310-0) or [McDataInstance](#page-178-0):

McSupport has been generated.

McSupport data for A2L generation.

Still some constraints are considered as mandatory:

c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

*Base ARObject*

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport *Note* Refers to a set of data assigned to an McFunction in a particular role. The data are given

• or by data instances that are part of MC support data.

*Aggregated by* [McFunction.](#page-187-0)[defCalprmSet,](#page-187-1) [McFunction.](#page-187-0)[inMeasurementSet,](#page-187-2) [McFunction.](#page-187-0)[locMeasurementSet,](#page-187-3) [Mc](#page-187-0)

flatMapEntry [FlatInstanceDescriptor](#page-310-0) \* ref Refers to an entry in a FlatMap that is part of the set, for

<span id="page-188-4"></span>mcDataInstance [McDataInstance](#page-178-0) \* ref Refers to a data instance within MC support data that is

**Table 10.9: McFunctionDataRefSet**

<span id="page-188-0"></span>**[TPS\_BSWMDT\_04087] Scope of [McFunctionDataRefSet](#page-188-2)s** dIt should be noted that [McFunctionDataRefSet](#page-188-2)s can refer to the data either via instances of [FlatIn-](#page-310-0)

• The first possibility, i.e. the association via a [FlatMap](#page-311-0) allows to define [McFunc](#page-187-0)[tion](#page-187-0)s rather early in the project on ECU or even System level before the actual

• The second possibility, the association to [McDataInstance](#page-178-0)s allows to define (or transform) [McFunction](#page-187-0)s for usage in a self-contained manner together with the

<span id="page-188-1"></span>**[TPS\_BSWMDT\_04088] Usage of [McFunction](#page-187-0)** dSince the use cases for [McFunc](#page-187-0)[tion](#page-187-0) are considered as rather project specific and the specification how to generate A2L does not belong to AUTOSAR, not all possible constraints on the attributes and association owned by [McFunction](#page-187-0) are specified in this document. Especially it is not standardized, how instances of [McFunction](#page-187-0)s have to be derived from an M1 model

189 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

of AUTOSAR software components or modules.c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

variable.

These two possibilities are exclusive within a given McFunctionDataRefSet. Which one to use depends

The set is subject to variability because the same functional model may be used with various

<span id="page-189-0"></span>**[constr\_4068] [McFunctionDataRefSet](#page-188-2).[flatMapEntry](#page-188-3)'s semantic** d

**–** either can be traced down to a [ParameterDataPrototype](#page-109-1)

<span id="page-189-1"></span>**[constr\_4069] [McFunctionDataRefSet](#page-188-2).[mcDataInstance](#page-188-4)'s semantic** d

[stanceDescriptor](#page-310-0)s that

VAL\_BLK

to [readOnly](#page-330-4).

CUBE\_5 or VAL\_BLK.

[stance](#page-173-4).

c*()*

c*()*

• An [McFunctionDataRefSet](#page-188-2) aggregated in the role of [McFunction](#page-187-0).[de](#page-187-1)[fCalprmSet](#page-187-1) or [McFunction](#page-187-0).[refCalprmSet](#page-187-5) shall only refer to [FlatIn-](#page-310-0)

**–** or can be traced down to a [VariableDataPrototype](#page-109-0) of category COM\_AXIS, RES\_AXIS, CURVE, MAP, CUBOID, CUBE\_4, CUBE\_5 or

and which are declared for calibration access i.e. have an associated [Sw-](#page-331-0)[DataDefProps](#page-331-0).[swCalibrationAccess](#page-333-1) set to [readWrite](#page-330-3) or [readOnly](#page-330-4).

• An [McFunctionDataRefSet](#page-188-2) aggregated in the role of [McFunction](#page-187-0).[inMea](#page-187-2)[surementSet](#page-187-2), [McFunction](#page-187-0).[outMeasurementSet](#page-187-4) or [McFunction](#page-187-0).[locMea](#page-187-3)[surementSet](#page-187-3) shall only refer to [FlatInstanceDescriptor](#page-310-0)s that can be traced down to either a [VariableDataPrototype](#page-109-0), an [ArgumentDataPro](#page-297-0)[totype](#page-297-0) or a [ModeDeclarationGroupPrototype](#page-44-0) and are declared as measurable i.e. have an associated [SwDataDefProps](#page-331-0).[swCalibrationAccess](#page-333-1) set

• An [McFunctionDataRefSet](#page-188-2) aggregated in the role of [McFunction](#page-187-0).[defCal](#page-187-1)[prmSet](#page-187-1) or [McFunction](#page-187-0).[refCalprmSet](#page-187-5) shall only refer to [McDataInstance](#page-178-0)s that are declared for calibration access i.e. are aggregated in the role [Mc-](#page-173-1)[SupportData](#page-173-1).[mcParameterInstance](#page-173-3) or [McSupportData](#page-173-1).[mcVariableIn](#page-173-4)[stance](#page-173-4) of category COM\_AXIS, RES\_AXIS, CURVE, MAP, CUBOID, CUBE\_4,

• An [McFunctionDataRefSet](#page-188-2) aggregated in the role of [McFunction](#page-187-0).[inMea](#page-187-2)[surementSet](#page-187-2), [McFunction](#page-187-0).[outMeasurementSet](#page-187-4) or [McFunction](#page-187-0).[locMea](#page-187-3)[surementSet](#page-187-3) shall only refer to [McDataInstance](#page-178-0)s that are declared as measurable i.e. are aggregated in the role [McSupportData](#page-173-1).[mcVariableIn-](#page-173-4)

Please note, that [VariableDataPrototype](#page-109-0)s - end corresponding McDataInstances - of category of category COM\_AXIS, RES\_AXIS, CURVE, MAP, CUBOID, CUBE\_4, CUBE\_5 or VAL\_BLK are describing so called adaptive characteristics. Those are modifiable during the ECU run-time and therefore described as [VariableDataPro-](#page-109-0)

Older versions of the meta-model didn't contain the meta-class [McFunction](#page-187-0) but there was already the possibility to specify the name of a function associated with a data object by the attribute [SwDataDefProps](#page-331-0).McFunction. This had serious limitations as is was neither possible to define input data to a function, nor to define more than

190 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[totype](#page-109-0)s but are CHARACTERISTICs in the sense of A2L.

one function associated with some data, nor to define sub-functions. For backward compatibility reasons this possibility still exists but the attribute has been tagged as

<span id="page-190-0"></span>**10.5 Support for Structuring of Measurement and Calibration**

The "A2L" description format for measurement and calibration data allows to associate the data with so-called *groups* in order to support structuring of projects involving a very large number measurement and calibration data (see description of the keyword

Such groups are used to structure measurement and calibration data as well as functions according user specific criteria, e.g. a structuring according the C file assignment or calibration components which describe the calibration engineers viewpoint. Therefor groups are mainly logical constructs and do not necessarily match to software objects like modules or components in the sense of AUTOSAR. However, since it is the goal of measurement and calibration support of AUTOSAR to be able to generate A2L descriptions from AUTOSAR XML descriptions, the AUTOSAR meta-model also provides

<span id="page-190-1"></span>**[TPS\_BSWMDT\_04168] Semantics of [McGroup](#page-191-0)** dThe meta-class [McGroup](#page-191-0) together with associated [McGroupDataRefSet](#page-192-1)s can be used to define the association of measurement and/or calibration data and/or functions in a software system to a logical structure in various roles. In addition, it allows to structure such groups hierarchically.c

Similar as [McFunction](#page-187-0) the [McGroup](#page-191-0) is an [ARElement](#page-295-1) so it can be used to define standalone artifacts which strictly speaking do not belong to any particular BSWMD. Nonetheless this part of the meta-model is described in this document because it be-

191 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the means to define such groups in the sense of A2L.

longs to the overall support for measurement and calibration.

obsolete.

GROUP in [\[21\]](#page-11-3)).

*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

«atpSplitable»

AUTOSAR CP R22-11

ARElement

ARElement

McFunction

+mcFunction 0..\*

«atpSplitable»

«atpSplitable»

+subFunction 0..\*

Identifiable

«atpVariation,atpSplitable»

0..\* +mcVariableInstance

McDataInstance + arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

«atpSplitable»

«atpSplitable»

+refMeasurementSet 0..1

McGroup

+subGroup 0..\*

McSupportData

<span id="page-191-0"></span>**Figure 10.6: Meta-model for [McGroup](#page-191-0)**

*Note* Represents a group element to be used as input to support measurement and calibration. It is used to

mcFunction [McFunction](#page-187-0) \* ref A McFunction that is seen as part of the enclosing group.

5

192 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Base [ARElement](#page-295-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *Packageable*

provide selection lists (groups) of calibration parameters, measurement variables, and functions in a

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=mcFunction xml.sequenceOffset=40

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

«atpVariation,atpSplitable»

+mcDataInstance 0..\*

 -

*Package* M2::AUTOSARTemplates::CommonStructure::McGroups

hierarchical manner (subGroups).

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-322-1)*

**Tags:**atp.recommendedPackage=McFunctions

+flatMapEntry 0..1

«atpVariation» McGroupDataRefSet

+mcParameterInstance 0..\*

Identifiable

ARElement AtpBlueprint AtpBlueprintable

--- 

-

FlatInstanceDescriptor

«atpSplitable» +flatMapEntry 0..\*

«atpSplitable» +refCalprmSet 0..1

FlatMap

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class* **McGroup**

«atpVariation,atpSplitable»

+instance 1..\*

+ role: Identifier [0..1]

parameters) referred by this McGroup.

**Stereotypes:** atpSplitable

atp.Splitkey=refCalprmSet xml.sequenceOffset=20

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

atp.Splitkey=subGroup xml.sequenceOffset=10

atp.Splitkey=refMeasurementSet xml.sequenceOffset=30

example a calibration parameter or measured variable. Note: This atpSplitable property has no atp.Splitkey due

part of the set, i.e. a calibration parameter or measured

Note: This atpSplitable property has no atp.Splitkey due

to atpVariation (PropertySetPattern).

to atpVariation (PropertySetPattern).

**Stereotypes:** atpSplitable **Tags:**xml.sequenceOffset=50

**Stereotypes:** atpSplitable **Tags:**xml.sequenceOffset=60

**Tags:**

[McGroupDataRefSet](#page-192-1) 0..1 aggr Refers to the set of measurable belonging to this Mc Group.

**Tags:**

**Tags:**

These two possibilities can be mixed within a given McGroupDataRefSet. Which one to use depends on

The set is subject to variability because the same functional model may be used with various

<span id="page-192-4"></span>flatMapEntry [FlatInstanceDescriptor](#page-310-0) \* ref Refers to an entry in a FlatMap that is part of the set, for

<span id="page-192-5"></span>mcDataInstance [McDataInstance](#page-178-0) \* ref Refers to a data instance within MC support data that is

**Table 10.11: McGroupDataRefSet**

<span id="page-192-0"></span>**[TPS\_BSWMDT\_04169] Scope of [McGroupDataRefSet](#page-192-1)s** d[McGroupDataRefSet](#page-192-1)s can refer to the data either via instances of [FlatInstanceDescriptor](#page-310-0) or [Mc-](#page-178-0)

193 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

variable.

4

subGroup [McGroup](#page-191-0) \* ref A sub-group that is seen as part of the enclosing group.

<span id="page-192-1"></span>**Table 10.10: McGroup**

*Note* Refers to a set of data assigned to an McGroup in a particular role. The data are given

• or by data instances that are part of MC support data.

<span id="page-192-2"></span>refCalprmSet [McGroupDataRefSet](#page-192-1) 0..1 aggr Refers to the set of adjustable data (= calibration

*Class* **McGroup**

*Class* <<atpVariation>> **McGroupDataRefSet**

*Package* M2::AUTOSARTemplates::CommonStructure::McGroups

the process and tool environment.

*Aggregated by* [McGroup](#page-191-0)[.refCalprmSet,](#page-192-2) [McGroup](#page-191-0)[.refMeasurementSet](#page-192-3) *Attribute Type Mult. Kind Note*

representation of the data.

*Base ARObject*

[DataInstance](#page-178-0):

• either by entries in a FlatMap

**Tags:**vh.latestBindingTime=preCompileTime

ref

<span id="page-192-3"></span>Set

Measurement

• The first possibility, i.e. the association via a [FlatMap](#page-311-0) allows to define [McGroup](#page-191-0)s rather early in the project on ECU or even System level before the actual McSup-

• The second possibility, the association to [McDataInstance](#page-178-0)s allows to define (or transform) [McGroup](#page-191-0)s for usage in a self-contained manner together with the

<span id="page-193-0"></span>**[TPS\_BSWMDT\_04170] Usage of [McGroup](#page-191-0)** dSince the use cases for [McGroup](#page-191-0) are considered as rather project specific and the specification how to generate A2L does not belong to AUTOSAR, not all possible constraints on the attributes and association owned by [McGroup](#page-191-0) are specified in this document. Especially it is not standardized, how instances of [McGroup](#page-191-0)s have to be derived from an M1 model of AUTOSAR soft-

• An [McGroupDataRefSet](#page-192-1) aggregated in the role of [McGroup](#page-191-0).[refCalprm-](#page-192-2)[Set](#page-192-2) or [McGroup](#page-191-0).[refCalprmSet](#page-192-2) shall only refer to [FlatInstanceDescrip](#page-310-0)[tor](#page-310-0)s that can either be traced down to a [ParameterDataPrototype](#page-109-1) or can be traced down to a [VariableDataPrototype](#page-109-0) of category COM\_AXIS, RES\_AXIS, CURVE, MAP, CUBOID, CUBE\_4, CUBE\_5 or VAL\_BLK and which are declared for calibration access i.e. have an associated [SwDataDefProps](#page-331-0)[.](#page-333-1)

• An [McGroupDataRefSet](#page-192-1) aggregated in the role of [McGroup](#page-191-0).[refMeasure](#page-192-3)[mentSet](#page-192-3) shall only refer to [FlatInstanceDescriptor](#page-310-0)s that can be traced down to either a [VariableDataPrototype](#page-109-0), an [ArgumentDataPrototype](#page-297-0) or a [ModeDeclarationGroupPrototype](#page-44-0) and are declared as measurable i.e. have an associated [SwDataDefProps](#page-331-0).[swCalibrationAccess](#page-333-1) set to [read-](#page-330-4)

• An [McGroupDataRefSet](#page-192-1) aggregated in the role of [McGroup](#page-191-0).[refCalprmSet](#page-192-2) shall only refer to [McDataInstance](#page-178-0)s that are declared for calibration access i.e. are aggregated in the role [McSupportData](#page-173-1).[mcParameterInstance](#page-173-3) or [McSupportData](#page-173-1).[mcParameterInstance](#page-173-3) of category COM\_AXIS, RES\_AXIS,

• An [McGroupDataRefSet](#page-192-1) aggregated in the role of [McGroup](#page-191-0).[refMeasure](#page-192-3)[mentSet](#page-192-3) shall only refer to [McDataInstance](#page-178-0)s that are declared as measurable

i.e. are aggregated in the role [McSupportData](#page-173-1).[mcVariableInstance](#page-173-4).

194 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

port has been generated.

c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

[Only](#page-330-4).

c*()*

c*()*

McSupport data for A2L generation.

ware components or modules.c*[\(RS\\_BSWMD\\_00062\)](#page-18-10)*

Still some constraints are considered as mandatory:

<span id="page-193-1"></span>**[constr\_4101] Semantics of [McGroupDataRefSet](#page-192-1).[flatMapEntry](#page-192-4)** d

[swCalibrationAccess](#page-333-1) set to [readWrite](#page-330-3) or [readOnly](#page-330-4).

<span id="page-193-2"></span>**[constr\_4102] Semantics of [McGroupDataRefSet](#page-192-1).[mcDataInstance](#page-192-5)** d

CURVE, MAP, CUBOID, CUBE\_4, CUBE\_5 or VAL\_BLK.

Please note, that [VariableDataPrototype](#page-109-0)s - end corresponding McDataInstances - of category of category COM\_AXIS, RES\_AXIS, CURVE, MAP, CUBOID, CUBE\_4, CUBE\_5 or VAL\_BLK are describing so called adaptive characteristics. Those are modifiable during the ECU run-time and therefore described as [VariableDataPro-](#page-109-0)

The AUTOSAR meta-model supports the description of a software system that include rapid prototyping scenarios of Application Software Components. The high level part of such a description is done with the help of the meta-class [RapidPrototypingSce-](#page-321-0)

So far this "high level" description of rapid prototyping is not a topic for the BSWMDT. However some special solutions for rapid prototyping require a direct access to RTE internal data buffers that are used to hold the data for communication between software

• The rapid prototyping implementation (which could run on an external ECU or as a Complex Driver on the same ECU) may directly[2](#page-194-1) access the RTE data buffers

• The rapid prototyping functionality may be embedded in the RTE itself. In this case, external data access is needed to monitor the data as well as to switch between the "prototyping" and the "original" behavior of the RTE for a particular

in a similar way as it is done from an MCD system (e.g. via an XCP driver)

In order to configure a rapid prototyping system that works according to the solutions outlined above, some knowledge on the RTE internal data buffers has to be provided to external tools in a similar way as for MCD access. Therefore the meta-classes below [McSupportData](#page-173-1) are used for this purpose too. Several extensions to these

195 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[totype](#page-109-0)s but are CHARACTERISTICs in the sense of A2L.

<span id="page-194-0"></span>**10.6 McSupportData for Rapid Prototyping**

[nario](#page-321-0), see [\[6\]](#page-10-5) for documentation.

data access point.

meta-classes are needed for these use cases.

<span id="page-194-1"></span>"directly" means not via an RTE API or an RTE hook function

components:

2

McSupportData

Identifiable

«atpVariation,atpSplitable»

+rptExecutableEntity 0..\*

+rptExecutableEntityEvent 0..\*

RptComponent

«atpVariation,atpSplitable» +rptComponent 0..\*

AUTOSAR CP R22-11

Identifiable

+mcVariableInstance

0..\*

+subElement 0..\* {ordered}

McDataInstance + arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

«atpVariation,atpSplitable»

+mcDataInstance

0..\*

+mcDataAssignment

 0..\* «atpVariation,atpSplitable»

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

Identifiable

+rptWrite \*

«atpVariation,atpSplitable»

RptSwPrototypingAccess

«enumeration» RptExecutionControlEnum

+ rptHookAccess: RptAccessEnum [0..1] + rptReadAccess: RptAccessEnum [0..1] + rptWriteAccess: RptAccessEnum [0..1]

+resultingRptSwPrototypingAccess 0..1

 none conditional

«enumeration» RptEnablerImplTypeEnum

RptImplPolicy + rptEnablerImplType: RptEnablerImplTypeEnum [0..1] + rptPreparationLevel: RptPreparationEnum [0..1]

Identifiable

+mcDataAssignment

+mcDataAssignment

+ symbol: CIdentifier [0..1]

«atpVariation,atpSplitable»

RptExecutableEntity

«atpVariation,atpSplitable» +rptRead \*

0..\*

0..\*

 none rptEnablerRam rptEnablerRom rptEnablerRamAndRom

**Figure 10.7: Extension of [McSupportData](#page-173-1) for Rapid Prototyping**

<span id="page-195-0"></span>**[TPS\_BSWMDT\_04094] Details of [McDataInstance](#page-178-0) for rapid prototyping** dEspecially for the prototyping of a [RunnableEntity](#page-325-0) with implicit communication, typically more than one RTE internal buffer needs to be accessed and it needs to be described what kind of data access and what RTE event is associated with each buffer.

This information can be provided (for example generated) by setting the references in [McDataInstance](#page-178-0).[mcDataAccessDetails](#page-178-3). The base of these references shall be

196 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«enumeration» RptAccessEnum

«enumeration» RptServicePointEnum none enabled

> «enumeration» RptPreparationEnum

RptExecutableEntityEvent

+rptExecutableEntityProperties 0..1 +rptImplPolicy 0..1

+rptImplPolicy 0..1

 none rptLevel1 rptLevel2 rptLevel3

Identifiable

0..\*

RptExecutableEntityProperties

+ rptExecutionControl: RptExecutionControlEnum [0..1] + rptServicePoint: RptServicePointEnum [0..1]

+ maxRptEventId: PositiveInteger [0..1] + minRptEventId: PositiveInteger [0..1]

+ rptEventId: PositiveInteger [0..1]

RptSupportData

«atpSplitable» +rptSupportData 0..1

RptServicePoint + serviceId: PositiveInteger [0..1] + symbol: CIdentifier [0..1]

+rptServicePointPost

+rptServicePoint 0..\*

0..\*

+rptServicePointPre

«atpVariation,atpSplitable»

 none protected enabled

RoleBasedMcDataAssignment

+ role: Identifier [0..1]

**InstanceRef implemented by:**RteEventInEcuInstance

**InstanceRef implemented by:**VariableAccessInEcu

the ECU Extract to which also the RTE implementation belongs for which the [McSup-](#page-173-1)

In addition to this, the attribute [McDataInstance](#page-178-0).[role](#page-179-3) may be used to add more information on the particular role of this data instance. Note the the content of this

<span id="page-196-4"></span>**[constr\_4073] [McDataAccessDetails](#page-196-1) shall refer to one ECU Extract** dWithin one given [McDataAccessDetails](#page-196-1), all instances of [System](#page-341-1) referenced as the base of any [McDataAccessDetails](#page-196-1).[variableAccess](#page-196-2) or as the base of any [McDataAc](#page-196-1)[cessDetails](#page-196-1).[rteEvent](#page-196-3) shall be identical and of [category](#page-313-0) ECU\_EXTRACT.c*()*

*Note* This meta-class allows to attach detailed information about the usage of a data buffer by the RTE to a

<span id="page-196-3"></span>rteEvent [RTEEvent](#page-320-1) \* iref The RTE event used to receive the data via this buffer.

<span id="page-196-2"></span>variableAccess [VariableAccess](#page-343-1) \* iref The VariableAccess for which the data buffer is used.

**Table 10.12: McDataAccessDetails**

<span id="page-196-6"></span>**[constr\_10347] Existence of the instanceRef in the role [McDataAccessDetails](#page-196-1)[.](#page-196-3) [rteEvent](#page-196-3)** dFor each [McDataAccessDetails](#page-196-1), the instanceRef in the role [rteEvent](#page-196-3) shall exist at least once **at the time when the configuration of the BSW module is**

<span id="page-196-5"></span>**[constr\_10329] Existence of the instanceRef in the role [McDataAccessDetails](#page-196-1)[.](#page-196-2) [variableAccess](#page-196-2)** dFor each [McDataAccessDetails](#page-196-1), the instanceRef in the role [variableAccess](#page-196-2) shall exist at least once **at the time when the configuration of**

<span id="page-196-0"></span>**[TPS\_BSWMDT\_04095] Relationships between [McDataInstance](#page-178-0)s** dIn the case that rapid prototyping is embedded in the RTE, several [McDataInstance](#page-178-0)s are needed which have relationships to each other. For example, there could be a buffer holding the "original" data, a buffer holding the "replacement" data coming from a prototype implementation and a data instance holding the "switch" for switching between normal

The meta-class [RoleBasedMcDataAssignment](#page-323-0) offers the possibility to express the relationships between such associated RTE data formally and use them as input to

197 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Use Case: Direct memory access to RTE internal buffers for rapid prototyping. In case of implicit communication, the various task local buffers need to be identified in relation to RTE events and variable

Ref

InstanceRef

Note that the SwComponentPrototype, the RunnableEntity and the VariableDataPrototype are implicitly

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

given be the referred instances of RTEEvent and VariableAccess.

[portData](#page-173-1) is meant (see also constraint below).

attribute is not standardized.c*[\(RS\\_BSWMD\\_00065\)](#page-18-12)*

<span id="page-196-1"></span>corresponding McDataInstance.

*Attribute Type Mult. Kind Note*

*Class* **McDataAccessDetails**

*Base ARObject*

**finished**.c*()*

**the BSW module is finished**.c*()*

and replacement functionality.

access points.

*Aggregated by* [McDataInstance](#page-178-0)[.mcDataAccessDetails](#page-178-3)

configure external software. Note that the meta-model is rather generic at this point in order to allow project specific use cases. Therefore the values of the attribute

• The value mainInstance of this attribute shall be used to characterize the relation to that particular [McDataInstance](#page-178-0) that represent the main instance of this data buffer - i.e. the one that would be normally displayed in an MCD system.

<span id="page-197-0"></span>**[TPS\_BSWMDT\_04096] Split between different use cases of [McSupportData](#page-173-1)** dIt should be noted that the aggregation of [McDataInstance](#page-178-0) by [McSupportData](#page-173-1) is splitable. This allows to keep the data description for MCD use cases and rapid prototyping use cases in separate artifacts and also to generate them at a different

In the case that rapid prototyping is embedded in the RTE, different kinds of [Mc-](#page-178-0)[DataInstance](#page-178-0)s are needed. To describe the kind of the memory to which the [McDataInstance](#page-178-0) relates, the attribute [role](#page-179-3) is used. To describe the relationships between different kinds of [McDataInstance](#page-178-0)s or other elements the [RoleBasedM](#page-323-0)[cDataAssignment](#page-323-0).[role](#page-323-1) attribute is used. Basically the role values can be defined project specific but for the use case of rapid prototyping several role values and the

<span id="page-197-1"></span>**[TPS\_BSWMDT\_04159] Standardized values of attribute [RoleBasedMcDataAs](#page-323-0)[signment](#page-323-0).[role](#page-323-1)** dFor the use case of rapid prototyping several role values and the according semantic are standardized and described in the following table[:10.13.](#page-197-2)c*[\(RS\\_-](#page-18-12)*

> Specifies the relationship between a global buffer holding the data value used by ECU SW and the memory location which used by the MCD System to access the value for subsequent measurement pur-

> Specifies the relationship between a global buffer holding a [inout](#page-42-4) [argument](#page-303-1) of a [ClientServerOperation](#page-303-0) and the data value used by ECU SW and the memory location which used by the RP tool or

> Specifies the relationship between a global buffer holding a [inout](#page-42-4) [argument](#page-303-1) of a [ClientServerOperation](#page-303-0) and the data value used by ECU SW and the memory location which used by the RP tool or

> Specifies the relationship between a rapid prototyping global buffer holding the data value written / read by the RP tool and the memory location which used by the RTE holding the value used for communi-

> Specifies the relationship between a rapid prototyping global buffer holding the data value for a [inout](#page-42-4) [argument](#page-303-1) of a [ClientServer-](#page-303-0)[Operation](#page-303-0) written / read by the RP tool for the IN direction and the memory location which used by the RTE holding the value used for

communication from/to other software component instances.

poses before replacement by the RP generated value.

MCD System to access the originally IN value.

MCD System to access the originally OUT value.

cation from/to other software component instances.

198 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[RoleBasedMcDataAssignment](#page-323-0).[role](#page-323-1) are not standardized except one:

c*[\(RS\\_BSWMD\\_00065\)](#page-18-12)*

*[BSWMD\\_00065\)](#page-18-12)*

[Buffer](#page-197-3)

[BufferIn](#page-197-4)

[BufferOut](#page-197-5)

<span id="page-197-6"></span>[RptGlobalBuffer](#page-197-6)

<span id="page-197-7"></span>[RptGlobalBufferIn](#page-197-7)

points in time.c*[\(RS\\_BSWMD\\_00065\)](#page-18-12)*

according semantic are standardized.

<span id="page-197-2"></span>*role Explanation*

<span id="page-197-3"></span>[RptGlobalMeasurement-](#page-197-3)

<span id="page-197-4"></span>[RptGlobalMeasurement-](#page-197-4)

<span id="page-197-5"></span>[RptGlobalMeasurement-](#page-197-5)

Specifies the relationship between a rapid prototyping global buffer holding the data value for a [inout](#page-42-4) [argument](#page-303-1) of a [ClientServer-](#page-303-0)[Operation](#page-303-0) written / read by the RP tool for the OUT direction and the memory location which used by the RTE holding the value used for

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in ROM. This is used for run-time enabling/dis-

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in ROM for the IN direction of an [inout](#page-42-4) [argument](#page-303-1) of a [ClientServerOperation](#page-303-0). This is used for runtime

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in ROM for the OUT direction of an [inout](#page-42-4) [argument](#page-303-1) of a [ClientServerOperation](#page-303-0). This is used for runtime

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in RAM. This is used for run-time enabling/dis-

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in RAM for the IN direction of an [inout](#page-42-4) [ar](#page-303-1)[gument](#page-303-1) of a [ClientServerOperation](#page-303-0). This is used for runtime

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in RAM for the OUT direction of an [inout](#page-42-4) [argument](#page-303-1) of a [ClientServerOperation](#page-303-0). This is used for runtime

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag controlling the execution of [ExecutableEn-](#page-72-0)

Specifies the relationship to the memory location implementing the service point stimulation enabler flag. This is used for run-time en-

Specifies the relationship from a [McDataInstance](#page-178-0) describing a implicit communication buffer to the [McDataInstance](#page-178-0) describing a

abling/disabling the stimulation by the service point.

communication from/to other software component instances.

abling the bypass.

abling the bypass.

[tity](#page-72-0)s

global buffer.

<span id="page-198-0"></span>**10.7 Rapid Prototyping support data**

enabling/disabling the bypass.

enabling/disabling the bypass.

enabling/disabling the bypass.

enabling/disabling the bypass.

**Table 10.13: [RoleBasedMcDataAssignment](#page-323-0).[role](#page-323-1) values**

<span id="page-198-1"></span>**10.7.1 Rapid Prototyping support for software components or basic software**

The meta class [RptSupportData](#page-199-0) provides the infrastructure to describe the implemented Rapid Prototyping support in a software component or basic software module(s). Thereby it is possible, that the Rapid Prototyping is locally implemented in a software component or basic software module for the software entity itself or in case of

199 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-198-2"></span>[RptGlobalBufferOut](#page-198-2)

<span id="page-198-3"></span>[RptRomEnablerFlag](#page-198-3)

<span id="page-198-4"></span>[RptRomEnablerFlagIn](#page-198-4)

<span id="page-198-5"></span>[RptRomEnablerFlagOut](#page-198-5)

<span id="page-198-6"></span>[RptRamEnablerFlag](#page-198-6)

<span id="page-198-7"></span>[RptRamEnablerFlagIn](#page-198-7)

<span id="page-198-8"></span>[RptRamEnablerFlagOut](#page-198-8)

<span id="page-198-10"></span>[RptStimEnabler](#page-198-10)

<span id="page-198-11"></span>[ImplicitBuffer](#page-198-11)

**modules**

[Flag](#page-198-9)

<span id="page-198-9"></span>[RptRunnableDisabler-](#page-198-9)

RTE that the Rapid Prototyping support is implemented on the demand of the [Rapid-](#page-321-0)[PrototypingScenario](#page-321-0) for the integration of the respective software components or

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

*Note* Root element for rapid prototyping support data related to one Implementation artifact on an ECU, in

rptComponent [RptComponent](#page-200-1) \* aggr Description of components for which rapid prototyping

<span id="page-199-4"></span>rptServicePoint [RptServicePoint](#page-207-0) \* aggr This aggregation represents the collection of service

**Table 10.14: RptSupportData**

<span id="page-199-5"></span>**[constr\_10349] Existence of attribute [RptSupportData](#page-199-0).[executionContext](#page-199-2)** dFor each [RptSupportData](#page-199-0), the attribute [executionContext](#page-199-2) shall exist at least once **at**

<span id="page-199-6"></span>**[constr\_10350] Existence of attribute [RptSupportData](#page-199-0).[rptComponent](#page-199-3)** dFor each [RptSupportData](#page-199-0), the attribute [rptComponent](#page-199-3) shall exist at least once **at the time**

<span id="page-199-7"></span>**[constr\_10351] Existence of attribute [RptSupportData](#page-199-0).[rptServicePoint](#page-199-4)** dFor each [RptSupportData](#page-199-0), the attribute [rptServicePoint](#page-199-4) shall exist at least once **at**

<span id="page-199-1"></span>5

200 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**the time when the configuration of the BSW module is finished**.c*()*

**the time when the configuration of the BSW module is finished**.c*()*

*Note* Describes the accessibility of data and modes by the rapid prototyping tooling.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

*Aggregated by* [McDataInstance](#page-178-0)[.resultingRptSwPrototypingAccess,](#page-179-4) RptContainer.rptSwPrototypingAccess

**when the configuration of the BSW module is finished**.c*()*

*Class* **RptSwPrototypingAccess**

*Base ARObject*

<span id="page-199-0"></span>particular the RTE. The rapid prototyping support data may reference to elements provided for Mc

<span id="page-199-3"></span>[RptExecutionContext](#page-206-1) \* aggr Defines an environment for the execution of Executable Entites.

**Tags:**

**Tags:**

support is implemented.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=rptComponent.shortName, rpt Component.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

points associated with the enclosing RptSuportData

atp.Splitkey=rptServicePoint.shortName, rptService

basic software modules.

*Base ARObject*

<span id="page-199-2"></span>execution Context

*Class* **RptSupportData**

SupportData.

*Aggregated by* [McSupportData.](#page-173-1)[rptSupportData](#page-173-6)

*Attribute Type Mult. Kind Note*

post-build hooking tool. An ENABLED VariableData Prototype is implicitly READABLE/WRITABLE.

functionality by RP tool. If rptImplPolicy is not specified then RTE generation shall ensure at least suitable MC

bypass functionality by RP tool. The data element shall be prepared to rptLevel2 and related write service points

read points are created.

\* aggr Reference to related McDataElement describing the

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=rptExecutableEntity.shortName, rpt ExecutableEntity.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

runnable disabler flag".

prototyping at data accesses.

implementation of "RP global buffer", "RP global measurement buffer", "RP enabler flag" and the "RP

are present.

4

<span id="page-200-5"></span>rptReadAccess [RptAccessEnum](#page-206-2) 0..1 attr The related data element can be used as input for bypass

<span id="page-200-1"></span>**Table 10.15: RptSwPrototypingAccess**

<span id="page-200-4"></span>rptHookAccess [RptAccessEnum](#page-206-2) 0..1 attr The related data element can be modified using a

<span id="page-200-6"></span>rptWriteAccess [RptAccessEnum](#page-206-2) 0..1 attr The related data element can be used as output for

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport *Note* Description of component instance for which rapid prototyping support is implemented.

rpImplPolicy [RptImplPolicy](#page-203-0) 0..1 aggr Describes the implemented code preparation for rapid

**Table 10.16: RptComponent**

<span id="page-200-7"></span>**[constr\_10352] Existence of attribute [RptComponent](#page-200-1).[rptExecutableEntity](#page-200-2)** dFor each [RptComponent](#page-200-1), the attribute [rptExecutableEntity](#page-200-2) shall exist at least

<span id="page-200-0"></span>**[TPS\_BSWMDT\_04160] [RptComponent](#page-200-1) represents a software component or basic software module** d[RptComponent](#page-200-1) describes a software component or basic software module (e.g. a CDD) for which rapid prototyping support is implemented.c*[\(RS\\_-](#page-18-12)*

201 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

once **at the time when the configuration of the BSW module is finished**.c*()*

<span id="page-200-3"></span>[RptExecutableEntity](#page-201-1) \* aggr ExecutableEntity instance which can be bypassed.

**Tags:**

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

*Class* **RptSwPrototypingAccess**

*Class* **RptComponent**

mcData Assignment

<span id="page-200-2"></span>rptExecutable Entity

*[BSWMD\\_00065\)](#page-18-12)*

*Aggregated by* [RptSupportData](#page-199-0)[.rptComponent](#page-199-3)

<span id="page-200-8"></span>[RoleBasedMcData](#page-323-0) [Assignment](#page-323-0)

RoleBasedMcDataAssignment

McDataInstance + arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

+ role: Identifier [0..1]

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

<span id="page-201-1"></span>\* aggr ExecutableEntity event instance activation the owning Rpt

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=rptExecutableEntityEvent.shortName, rpt ExecutableEntityEvent.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=rptRead, rptRead.variationPoint.shortLabel

atp.Splitkey=rptWrite, rptWrite.variationPoint.shortLabel

ExecutableEntity.

**Tags:**

\* aggr read access to a variable

**Tags:**

\* aggr write access to a variable

**Tags:**

<span id="page-201-3"></span>symbol CIdentifier 0..1 attr The symbol describing this ExecutableEntity's entry point. **Table 10.17: RptExecutableEntity**

202 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Identifiable

Identifiable

--- 

-

 -

+rptServicePointPost 0..\* +mcDataInstance 0..\*

**Figure 10.8: Meta-model for the usage of [RptServicePoint](#page-207-0)**

<span id="page-201-0"></span>**[TPS\_BSWMDT\_04161] [RptExecutableEntity](#page-201-1) represents a [ExecutableEn](#page-72-0)[tity](#page-72-0) with rapid prototyping support** dThe [RptExecutableEntity](#page-201-1) describes a [ExecutableEntity](#page-72-0) for which rapid prototyping support is implemented.c*[\(RS\\_-](#page-18-12)*

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

*Note* This describes a ExecutableEntity instance which can be bypassed. *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

+mcDataAssignment

0..\*

Identifiable

RptExecutableEntity + symbol: CIdentifier [0..1]

RptServicePoint + serviceId: PositiveInteger [0..1] + symbol: CIdentifier [0..1]

RptExecutableEntityEvent + rptEventId: PositiveInteger [0..1]

+rptExecutableEntityEvent 0..\*

+rptServicePointPre 0..\*

*[BSWMD\\_00065\)](#page-18-12)*

rptExecutable EntityEvent

*Class* **RptExecutableEntity**

*Aggregated by* [RptComponent](#page-200-1)[.rptExecutableEntity](#page-200-2)

<span id="page-201-2"></span>[Event](#page-202-1)

<span id="page-201-4"></span>rptRead [RoleBasedMcData](#page-323-0)

<span id="page-201-5"></span>rptWrite [RoleBasedMcData](#page-323-0)

[Assignment](#page-323-0)

[Assignment](#page-323-0)

[RptExecutableEntity](#page-202-1)

*Attribute Type Mult. Kind Note*

«atpVariation,atpSplitable»

AUTOSAR CP R22-11

Identifiable

<span id="page-202-8"></span>**[constr\_10353] Existence of attribute [RptExecutableEntity](#page-201-1).[rptExe](#page-201-2)[cutableEntityEvent](#page-201-2)** dFor each [RptExecutableEntity](#page-201-1), the attribute [rp](#page-201-2)[tExecutableEntityEvent](#page-201-2) shall exist at least once **at the time when the**

<span id="page-202-9"></span>**[constr\_10354] Existence of attribute [RptExecutableEntity](#page-201-1).[symbol](#page-201-3)** dFor each [RptExecutableEntity](#page-201-1), the attribute [symbol](#page-201-3) shall exist **at the time when the con-**

<span id="page-202-0"></span>**[TPS\_BSWMDT\_04162] [RptExecutableEntityEvent](#page-202-1) represents a [RTEEvent](#page-320-1) or [BswEvent](#page-90-0) for with rapid prototyping support** dThe [RptExecutableEntityEvent](#page-202-1) describes a instance of a [RTEEvent](#page-320-1) or [BswEvent](#page-90-0) for which rapid prototyping support is implemented. This means typically that Service Function calls before and after the call of the [ExecutableEntity](#page-72-0) implementing the activation by the [RTEEvent](#page-320-1) or [Bsw-](#page-90-0)

[RptExecutionContext](#page-206-1) \* ref This describes the context in which the event of the

executable entity is executed.

Assignment.role attribute are:

"stimulation enabler flag"

service based bypassing.

[RptServicePoint](#page-207-0) \* ref This describes the applicable Post Service Points for a

[RptServicePoint](#page-207-0) \* ref This describes the applicable Pre Service Points for a

<span id="page-202-1"></span>\* aggr Reference to related McDataElements describing the

implementation of "RP runnable disabler flag" and

RTEEvent / BswEvent of a bypassed ExecutableEntity.

RTEEvent / BswEvent of a bypassed ExecutableEntity.

The possible roles of the RoleBasedMcData

• RpRunnableDisablerFlag"

0..1 aggr Describes the implemented code preparation for rapid prototyping at ExecutableEntity invocation.

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

<span id="page-202-3"></span>rptEventId PositiveInteger 0..1 attr RPT event id used for service points call.

rptImplPolicy [RptImplPolicy](#page-203-0) 0..1 aggr Describes the RptImplPolicy of a RptExecutableEvent for

**Table 10.18: RptExecutableEntityEvent**

<span id="page-202-10"></span>**[constr\_10355] Existence of the reference in the role [RptExecutableEnti](#page-202-1)[tyEvent](#page-202-1).[executionContext](#page-202-2)** dFor each [RptExecutableEntityEvent](#page-202-1), the reference in the role [executionContext](#page-202-2) shall exist at least once **at the time when the**

<span id="page-202-11"></span>**[constr\_10356] Existence of attribute [RptExecutableEntityEvent](#page-202-1).[rptEven](#page-202-3)[tId](#page-202-3)** dFor each [RptExecutableEntityEvent](#page-202-1), the attribute [rptEventId](#page-202-3) shall exist

203 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**at the time when the configuration of the BSW module is finished**.c*()*

*Note* This describes an ExecutableEntity event instance which can be bypassed.

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Aggregated by* [RptExecutableEntity](#page-201-1)[.rptExecutableEntityEvent](#page-201-2) *Attribute Type Mult. Kind Note*

> <span id="page-202-12"></span>[RoleBasedMcData](#page-323-0) [Assignment](#page-323-0)

<span id="page-202-7"></span><span id="page-202-4"></span>[RptExecutableEntity](#page-204-0) [Properties](#page-204-0)

**configuration of the BSW module is finished**.c*()*

**configuration of the BSW module is finished**.c*()*

**figuration of the BSW module is finished**.c*()*

[Event](#page-90-0).c*[\(RS\\_BSWMD\\_00065\)](#page-18-12)*

<span id="page-202-2"></span>execution Context

mcData Assignment

rptExecutable EntityProperties

rptServicePoint

rptServicePoint

<span id="page-202-5"></span>Post

<span id="page-202-6"></span>Pre

*Class* **RptExecutableEntityEvent**

<span id="page-203-4"></span>**[constr\_10357] Existence of attribute [RptExecutableEntityEvent](#page-202-1).[rptExe](#page-202-4)[cutableEntityProperties](#page-202-4)** dFor each [RptExecutableEntityEvent](#page-202-1), the attribute [rptExecutableEntityProperties](#page-202-4) shall exist **at the time when the con-**

<span id="page-203-5"></span>**[constr\_10358] Existence of the reference in the role [RptExecutableEnti](#page-202-1)[tyEvent](#page-202-1).[rptServicePointPost](#page-202-5)** dFor each [RptExecutableEntityEvent](#page-202-1), the reference in the role [rptServicePointPost](#page-202-5) shall exist at least once **at the time**

<span id="page-203-6"></span>**[constr\_10359] Existence of the reference in the role [RptExecutableEnti](#page-202-1)[tyEvent](#page-202-1).[rptServicePointPre](#page-202-6)** dFor each [RptExecutableEntityEvent](#page-202-1), the reference in the role [rptServicePointPre](#page-202-6) shall exist at least once **at the time when**

*Aggregated by* [McDataInstance](#page-178-0)[.rptImplPolicy,](#page-179-5) [RptComponent](#page-200-1)[.rpImplPolicy,](#page-200-3) RptContainer.rptImplPolicy, [RptExecutable](#page-202-1)

<span id="page-203-1"></span>**Table 10.19: RptImplPolicy**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport *Note* Describes the required / implemented usage of enabler flags for data access in the code.

The RTE generator implements both the RAM and ROM "RP enabler".

**Table 10.20: RptEnablerImplTypeEnum**

204 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-203-0"></span>0..1 attr For Level 2 or Level3 this property determines how the

[RptPreparationEnum](#page-204-1) 0..1 attr Mandates RP preparation level for access to VariableData

RTE implements the additional "RP enabler" flag.

Prototype within generated RTE implementation.

**figuration of the BSW module is finished**.c*()*

**when the configuration of the BSW module is finished**.c*()*

**the configuration of the BSW module is finished**.c*()*

[EntityEvent.](#page-202-1)[rptImplPolicy](#page-202-7) *Attribute Type Mult. Kind Note*

[RptEnablerImplType](#page-203-1)

[Enum](#page-203-1)

*Enumeration* **RptEnablerImplTypeEnum**

none No "RP enabler" is implemented.

*Literal Description*

rptEnablerRamAnd

Rom

*Package* M2::AUTOSARTemplates::SWComponentTemplate::RPTScenario *Note* Describes the code preparation for rapid prototyping at data accesses.

*Aggregated by* [RptImplPolicy](#page-203-0)[.rptEnablerImplType,](#page-203-2) RptProfile.stimEnabler

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=3 rptEnablerRom "RP enabler" is implemented as a calibrateable ROM variable. **Tags:**atp.EnumerationLiteralIndex=2

rptEnablerRam "RP enabler" is implemented as a RAM variable

*Class* **RptImplPolicy**

*Base ARObject*

<span id="page-203-2"></span>rptEnablerImpl Type

<span id="page-203-3"></span>rptPreparation Level

points. This attribute is relevant, if dedicated id range shall be applied to the ExecutableEntitys of a software

points. This attribute is relevant, if dedicated id range shall be applied to the ExecutableEntitys of a software

component or specific ExecutableEntitys.

component or specific ExecutableEntitys.

0..1 attr This attribute specifies the rapid prototyping control of the

*Enumeration* **RptPreparationEnum**

*Literal Description*

implementation. *Aggregated by* [RptImplPolicy](#page-203-0)[.rptPreparationLevel](#page-203-3)

purposes.

run-time.

*Class* **RptExecutableEntityProperties**

*Base ARObject*

<span id="page-204-3"></span>rptExecution Control

none No RP preparation for VariableDataPrototype.

<span id="page-204-1"></span>**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=3

*Package* M2::AUTOSARTemplates::SWComponentTemplate::RPTScenario

*Attribute Type Mult. Kind Note*

[RptExecutionControl](#page-204-2)

<span id="page-204-4"></span>[Enum](#page-204-2)

*Enumeration* **RptExecutionControlEnum**

*Literal Description*

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

rptLevel1 The RTE implementation uses an "RP global buffer" for measurement and post-build hooking

rptLevel2 As rpLevel1 but the RTE implementation also uses both "RP enabler flag" to permit RP overwrite at

<span id="page-204-5"></span>rptLevel3 As rpLevel2 but the RTE implementation also uses "RP global measurement buffer" to record the

<span id="page-204-0"></span>**Table 10.21: RptPreparationEnum**

*Aggregated by* RptContainer.rptExecutableEntityProperties, [RptExecutableEntityEvent](#page-202-1)[.rptExecutableEntityProperties](#page-202-4)

maxRptEventId PositiveInteger 0..1 attr Highest RPT event id usable for RTE generated service

minRptEventId PositiveInteger 0..1 attr Lowest RPT event id usable for RTE generated service

rptServicePoint [RptServicePointEnum](#page-205-2) 0..1 attr Enables generation of service points by the RTE

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

conditional The ExecutableEntity is only executed when the rapid prototyping disable flag is NOT set.

**Table 10.23: RptExecutionControlEnum**

205 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

none The ExecutableEntity is executed without specific rapid prototyping condition.

*Note* Determines rapid prototyping preparation of an ExecutableEntity.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Aggregated by* [RptExecutableEntityProperties](#page-204-0)[.rptExecutionControl](#page-204-3)

**Table 10.22: RptExecutableEntityProperties**

executable

<span id="page-204-2"></span>generator.

original ECU-generated value in addition to the RP value.

*Note* Describes the code preparation for rapid prototyping at ExecutableEntity invocation.

*Note* Determines the RP preparation level for access to VariableDataPrototypes within the generated RTE

*Enumeration* **RptServicePointEnum**

*Literal Description*

--- 

--- 

*[00065\)](#page-18-12)*

-

-

*Package* M2::AUTOSARTemplates::SWComponentTemplate::RPTScenario

enabled Enables generation of service points by the RTE generator. **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Aggregated by* [RptExecutableEntityProperties](#page-204-0)[.rptServicePoint](#page-204-4)

<span id="page-205-0"></span>**10.7.2 Differentiation of execution contexts**

 -

+subElement

«atpVariation,atpSplitable»

 -

none No Service Points are requested.

<span id="page-205-2"></span>Events requires the insertion of Service Points.

*Note* Specifies whether the invocation of ExecutableEntitys due to activation of specific RteEvents/Bsw

**Table 10.24: RptServicePointEnum**

Identifiable

+mcDataAssignment 0..\* +executionContext 0..\*

**Figure 10.9: Meta-model for [RptExecutionContext](#page-206-1)**

<span id="page-205-1"></span>**[TPS\_BSWMDT\_04163] [RptExecutionContext](#page-206-1) represents a common environment for a set of [RptExecutableEntity](#page-201-1)s or [McDataInstance](#page-178-0)s** dThe [RptExe](#page-206-1)[cutionContext](#page-206-1) represents a common environment for a set of [RptExecutableEn](#page-201-1)[tity](#page-201-1)s or [McDataInstance](#page-178-0)s. This common environment is qualified by the identical OSTask context and a identical set of implicit communication buffers.c*[\(RS\\_BSWMD\\_-](#page-18-12)*

206 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

RptExecutableEntityEvent

McSupportData

McDataInstance + arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

«atpVariation,atpSplitable»

RoleBasedMcDataAssignment

+ rptEventId: PositiveInteger [0..1]

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

+mcVariableInstance 0..\*

0..\* {ordered} +mcDataInstance 0..\*

+ role: Identifier [0..1]

+mcDataAssignment 0..\*

AUTOSAR CP R22-11

Identifiable

Identifiable

RptExecutionContext

+executionContext 0..\*

+executionContext

0..\*

RptSupportData

«atpSplitable»

+rptSupportData 0..1

*Class* **RptExecutionContext**

<span id="page-206-1"></span>• OSTask

*Aggregated by* [RptSupportData](#page-199-0)[.executionContext](#page-199-2)

OSTask changes at such a point.

*Enumeration* **RptAccessEnum**

*Literal Description*

• communication buffer usage *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

**Table 10.25: RptExecutionContext**

With the means of [RptExecutionContext](#page-206-1)s its possible to denote the temporary validity of [McDataInstance](#page-178-0)s describing implicit communication buffers. This is important if the identical implicit communication buffer is reused during a sequence of [RunnableEntity](#page-325-0)s. In this case the [McDataInstance](#page-178-0)s describing implicit communication buffers holds the value of different global buffers at different point of times. For example the same OSTask can be split into several sub-sequences where the usage of the implicit communication buffers changes between the sub-sequences. This is the case when the content of the implicit buffer (previously used by a [RunnableEntity](#page-325-0) is written back to the global buffer and after wards fill by the value of an other global buffer in order to be used by a successor [RunnableEntity](#page-325-0). Please note that the validity of [RptExecutionContext](#page-206-1)s can even overlap (with respect to execution time) since not necessarily the whole implicit communication buffers set used for sub-sequence in a

<span id="page-206-0"></span>**[TPS\_BSWMDT\_04164] Description of implicit communication buffers** dThe [Mc-](#page-178-0)[DataInstance](#page-178-0) describing a implicit communication buffers shall reference the [Mc-](#page-178-0)[DataInstance](#page-178-0) describing the global buffer with a [RoleBasedMcDataAssignment](#page-323-0)

where the [role](#page-323-1) attribute is set to [ImplicitBuffer](#page-198-11).c*[\(RS\\_BSWMD\\_00065\)](#page-18-12)*

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

*Aggregated by* [RptSwPrototypingAccess.](#page-199-1)[rptHookAccess,](#page-200-4) [RptSwPrototypingAccess.](#page-199-1)[rptReadAccess,](#page-200-5) [RptSw](#page-199-1)

protected The data element is known to the RP tool however its usage for RP can be restricted. Use case:

**Table 10.26: RptAccessEnum**

207 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Note* Determines the access rights to a data object with respect to rapid prototyping.

<span id="page-206-2"></span>[PrototypingAccess](#page-199-1)[.rptWriteAccess](#page-200-6)

**Tags:**atp.EnumerationLiteralIndex=0 none The related data element is not accessible by RP tool. **Tags:**atp.EnumerationLiteralIndex=1

> limitation based on access rights **Tags:**atp.EnumerationLiteralIndex=2

enabled The related data element is accessible by RP tool.

*Note* Defines an environment for the execution of ExecutableEntites which is qualified by

service point. This symbol is used for post-build hooking

<span id="page-207-0"></span>*Class* **RptServicePoint**

*Aggregated by* [RptSupportData](#page-199-0)[.rptServicePoint](#page-199-4)

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

<span id="page-207-1"></span>serviceId PositiveInteger 0..1 attr Unique ID (Range: 0 ... 65535) representing the service

**Table 10.27: RptServicePoint**

<span id="page-207-5"></span>**[constr\_10360] Existence of attribute [RptServicePoint](#page-207-0).[serviceId](#page-207-1)** dFor each [RptServicePoint](#page-207-0), the attribute [serviceId](#page-207-1) shall exist **at the time when the con-**

<span id="page-207-4"></span>**[constr\_10330] Existence of attribute [RptServicePoint](#page-207-0).[symbol](#page-207-2)** dFor each [Rpt-](#page-207-0)[ServicePoint](#page-207-0), the attribute [symbol](#page-207-2) shall exist **at the time when the configuration**

The following examples illustrate the usage of the [McDataInstance](#page-178-0)s and the [RoleBasedMcDataAssignment](#page-323-0)s with the [role](#page-323-1) attribute values according [\[TPS\\_BSWMDT\\_04159\]](#page-197-1) to describe the different locations in memory with their re-

+mcDataInstance

globalDataA: McDataInstance

:RoleBasedMcDataAssignment role = ImplicitBuffer

+mcDataInstance

+mcDataAssignment

Comp2\_Bypass\_pA\_dA: McDataInstance

- 

 - 

+mcDataInstance

 

 

 

 

pA\_dA\_Original: McDataInstance

 

 

:RoleBasedMcDataAssignment role = RpGlobalMeasurementBuffer

:RoleBasedMcDataAssignment role = RpGlobalBuffer

> Rte\_Buf\_TaskA\_DataA: McDataInstance

 

**Figure 10.10: Example about Level3 RPT support implementation**

208 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+mcDataAssignment +mcDataAssignment

lationships and specific meaning for an rapid prototyping tooling.

+executionContext

<span id="page-207-2"></span>symbol CIdentifier 0..1 attr Complete symbol of the function implementing the

point.

purposes.

*Note* Description of a Service Point implemented for rapid prototyping. *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

**figuration of the BSW module is finished**.c*()*

**of the BSW module is finished**.c*()*

Comp2\_Run1: RptExecutableEntity

ContextTaskA: RptExecutionContext

 

<span id="page-207-3"></span> 

+executionContext

+rptExecutableEntityEvent

 

Comp2\_Run1\_Ev1: RptExecutableEntityEvent

Figure [10.10](#page-207-3) shows the description of the rapid prototyping support created for the [RunnableEntity](#page-325-0) "'Comp2\_Run1"' which had original a [dataReadAccess](#page-325-2) and a [dataWriteAccess](#page-326-2) to [dataElement](#page-328-3) "'dA"' in [PRPortPrototype](#page-319-2) "'pA"'. The requested rapid prototype support was [rptLevel3](#page-204-5). For the communication of the data value to other components the RTE implements the variable "'globalDataA"' and describes it as [McDataInstance](#page-178-0). Typically this is also the normal buffer used for measurement. The [RunnableEntity](#page-325-0) is described by [RptExecutableEntity](#page-201-1) Comp2\_Run1 and this references the [McDataInstance](#page-178-0) "'globalDataA"' in the roles [rptRead](#page-201-4) and [rptWrite](#page-201-5) to document the [dataReadAccess](#page-325-2) and [dataWriteAc-](#page-326-2)

The access for the rapid prototype tooling is provided by the RP global buffer "'Comp2\_Bypass\_pA\_dA"' which his as well described as [McDataInstance](#page-178-0) referencing the [McDataInstance](#page-178-0) "'globalDataA"' with the [RoleBasedMcDataAs-](#page-323-0)

In this example the RTE uses distinct implicit communication buffers and the according buffer is described as well by an [McDataInstance](#page-178-0) "'Rte\_Buf\_TaskA\_DataA"' with the [RoleBasedMcDataAssignment](#page-323-0).[role](#page-323-1) = [ImplicitBuffer](#page-198-11) to indicate that this buffer the RP global buffer. For the [rptLevel3](#page-204-5) support it's required that the RTE provides an additional location in memory, where the original value produced by the [RunnableEntity](#page-325-0) can be accessed. This RP global measurement buffer is described by a [McDataInstance](#page-178-0) pA\_dA\_Original and linked by [RoleBasedMcDataAssignment](#page-323-0).[role](#page-323-1) = RpGlobalMeasurementBuffer to the RP

209 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[cess](#page-326-2) of the original [RunnableEntity](#page-325-0).

[signment](#page-323-0).[role](#page-323-1) = [RptGlobalBuffer](#page-197-6).

global buffer.

Comp2\_Bypass\_pA\_dA\_EnableRom: McDataInstance

+mcDataInstance

+mcParameterInstance

:RoleBasedMcDataAssignment role = RpRomEnablerFlag

+mcDataAssignment

 

Comp2\_Bypass\_pA\_dA: McDataInstance

+mcVariableInstance

 

 

- 

Comp2\_Bypass\_pA\_dA\_EnableRam: McDataInstance

+mcVariableInstance

:McSupportData

:RoleBasedMcDataAssignment role = RpRamEnablerFlag

+mcDataAssignment

<span id="page-209-0"></span>**Figure 10.11: Example about Level3 enabler**

Figure [10.11](#page-209-0) shows the according enabler flags required for the [rptLevel3](#page-204-5) rapid prototyping support. Thereby the the [McDataInstance](#page-178-0) describing the RP global

210 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

 

+mcDataInstance

Comp2\_Run1: RptExecutableEntity

Comp2\_Run1\_Ev1: RptExecutableEntityEvent

Comp2\_Run1\_Ev1\_Disabler: McDataInstance

+mcVariableInstance

+mcDataInstance

:RoleBasedMcDataAssignment role = RpRunnableDisablerFlag

 

+mcDataAssignment

+rptExecutableEntityEvent

buffer is referencing the

 - 

globalDataA: McDataInstance

Comp2\_Run1: RptExecutableEntity

Comp2\_Run1\_Ev1: RptExecutableEntityEvent

> ContextTaskA: RptExecutionContext

+executionContext

+executionContext

+rptExecutableEntityEvent

:RoleBasedMcDataAssignment role = RpGlobalMeasurementBuffer

> pA\_dA\_Original: McDataInstance

-- 

**Figure 10.12: Example about optimized RPT support implementation**

211 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

-

 -

 -- 

--

 

 -- - 

 

 - 

Comp2\_Bypass\_pA\_dA\_TaskA: McDataInstance

:RoleBasedMcDataAssignment role = RpGlobalBuffer

 

+mcDataInstance

+mcDataAssignment

+mcDataInstance

+mcDataAssignment

 

+rptRead

+rptWrite

+rptSupportData

:McDataInstance role = RptRamEnablerFlag

:RoleBasedMcDataAssignment role = RptRunnableDisablerFlag

:RoleBasedMcDataAssignment role = RptGlobalBuffer

:RoleBasedMcDataAssignment role = RptGlobalMeasurementBuffer

:RoleBasedMcDataAssignment role = ImplicitBuffer

:RoleBasedMcDataAssignment

:RoleBasedMcDataAssignment

+mcDataInstance +rptRead

:RoleBasedMcDataAssignment role = RptRomEnablerFlag

:McSupportData :RptSupportData

+mcDataInstance

+mcDataInstance

Comp2\_Bypass\_pA\_dA: McDataInstance

Rte\_Buf\_TaskA\_DataA: McDataInstance

+mcDataInstance

+mcDataInstance

+mcDataInstance

+mcDataInstance

+mcDataAssignment

**Figure 10.13: Example about RptComponent usage**

212 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

globalDataA: McDataInstance

pA\_dA\_Original: McDataInstance

Comp2\_Run1\_Ev1\_Disabler: McDataInstance

+mcVariableInstance +mcDataInstance

Comp2\_Bypass\_pA\_dA\_EnableRam: McDataInstance

Comp2\_Bypass\_pA\_dA\_EnableRom: McDataInstance

+mcParameterInstance

+mcVariableInstance

+mcVariableInstance

+mcVariableInstance

+mcVariableInstance

+mcVariableInstance

AUTOSAR CP R22-11

Comp2: RptComponent

Comp2\_Run1: RptExecutableEntity

+rptExecutableEntity

+mcDataAssignment

+mcDataAssignment

+mcDataAssignment

+mcDataAssignment

+mcDataAssignment

+rptWrite

Comp2\_Run1\_Ev1: RptExecutableEntityEvent

+rptExecutableEntityEvent

<span id="page-212-0"></span>**11 BSW Variant Handling**

<span id="page-212-1"></span>**11.1 BSW Interface Variation Points**

handling in AUTOSAR see [\[1\]](#page-10-0)).

The BSWMDT includes variation points which allow to describe a set of variants of a BSW module or cluster by a single XML artifact (for general information on variant

<span id="page-212-2"></span>**[TPS\_BSWMDT\_04063] BSW Interface Variation Points** dThe variation points in the scope of [BswModuleDescription](#page-28-3) with latestBindingTime = [preCompileTime](#page-302-1) allow to declare variable sets of optional documentation, communication interfaces, dependencies, triggers and mode groups as part of one BSW module description. Further variation points in this hierarchy with can be bound at compile-time are not allowed in order to keep the meta-model and the resulting M1 models maintainable.c

If for example one wants to specify two variants of a module which handles a certain C-function argument either as a 16 bit or as a 32 bit type respectively and this needs to be bound at compile-time, this is possible by variation of the associations to [BswModuleEntry](#page-34-0), but is is not possible to declare a single [BswModuleEntry](#page-34-0) with

However, at an earlier stage of development it is possible to include this kind of additional variability into Blueprints of [BswModuleEntry](#page-34-0)-s (see [\[9\]](#page-10-8)). This is especially useful if a BSWMD is used to represent an SWS of the AUTOSAR standard, since interfaces are specified here on the level of Blueprints, i.e. they still contain optional

<span id="page-212-3"></span>**[TPS\_BSWMDT\_04090] Variation Points for [BswModuleEntry](#page-34-0) arguments** dIt is possible to declare a [BswModuleEntry](#page-34-0).[argument](#page-34-2) as a variation point but its binding time shall not be later than [blueprintDerivationTime](#page-297-3).c*[\(RS\\_BSWMD\\_00049\)](#page-17-22)* See

213 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Variation points are provided at all three levels of the template.

*[\(RS\\_BSWMD\\_00049\)](#page-17-22)* For detail refer to figures [11.1](#page-213-0) and [11.2.](#page-214-0)

two compile-time variants just for a single argument.

or alternative function arguments:

figure [11.1.](#page-213-0)

+ direction:

+argument

«atpVariation,atpSplitable»

 

AUTOSAR CP R22-11

Identifiable

+returnType 0..1

ARElement AtpBlueprint AtpBlueprintable

Identifiable

AtpPrototype

AtpStructureElement Identifiable

BswModuleEntry

SwServiceArg

ArgumentDirectionEnum [0..1]

0..\* {ordered}

BswModuleDependency + targetModuleId: PositiveInteger [0..1]

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1]

Trigger

+ swImplPolicy: SwImplPolicyEnum [0..1]

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

A

--- 

-

-!"

-

-

-

 -

 -

 -

 -

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpUriDef,atpVariation,atpSplitable»

+requiredModeGroup

+releasedTrigger

+requiredTrigger

**Figure 11.1: Variation points under [BswModuleDescription](#page-28-3), Part 1**

214 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+providedModeGroup

0..\*

0..\*

0..\*

0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-213-0"></span>«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+targetModuleRef

0..1

 
 -

+bswModuleDependency

+implementedEntry

+expectedEntry 0..\*

0..\*

0..\*

BswModuleDescription + moduleId: PositiveInteger [0..1]

«atpVariation,atpSplitable» +bswModuleDocumentation

0..1

SwComponentDocumentation

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

--- 

-

 -

 -

 -

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-214-0"></span>**Figure 11.2: Variation points under [BswModuleDescription](#page-28-3), Part 2**

One use case is to maintain a specification which includes optional or alternative interfaces/dependencies for a module at design time. For example, as already mentioned above, it is possible to provide one BSWMD (as an XML artifact) which describes the AUTOSAR standard for the C-interfaces of a standardized AUTOSAR module including specification of the optional parts as variants. These variants will be selected in the BSWMD of a module which is actually implemented against such a specification.

Another use case is to deliver a BSWMD still including some variation points to the integrator, which means in this case the variants will be selected by the integrator. Since most of the variation points described in this section influence the executable code, this use case requires that the relevant parts of the code are regenerated and/or recompiled at integration time. Due to this reason, the latest possible binding time of

The second use case may require that the actual selection of a variation points will constraint the ECU configuration parameter values of the module (for example, if a configuration parameter configures the existence/non-existence of a callback function this will be constrained by deselecting a variant of the attributes [expectedEntry](#page-29-2) or [implementedEntry](#page-29-1). This could simply be done by delivering sets of preconfigured parameter values which obey to the same variant conditions as the corresponding elements referred/aggregated by [BswModuleDescription](#page-28-3). However, a more elegant solution will be to derive the parameter definition in question "automatically" (.e. via its definition) from the condition which is implicitly defined in the M1 model with each

215 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

most variation points described here is set to to [preCompileTime](#page-302-1).

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+providedData 0..\*

+requiredData 0..\*

0..\*

0..\*

+requiredClientServerEntry

+providedClientServerEntry

BswModuleDescription + moduleId: PositiveInteger [0..1]

variant selection (see [\[1\]](#page-10-0)).

AUTOSAR CP R22-11

AutosarDataPrototype

Referrable

VariableDataPrototype

BswModuleClientServerEntry + isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1]

<span id="page-215-0"></span>**11.2 BSW Behavior Variation Points**

[11.3.](#page-216-0)

[CompileTime](#page-302-1).

tion of [BswModuleEntity](#page-72-1)-s, [BswEvent](#page-90-0)s and further elements.

<span id="page-215-1"></span>**[TPS\_BSWMDT\_04064] BSW Behavior Variation Points** dIn a similar way, variation points underneath [BswInternalBehavior](#page-67-0) allow to declare variants in the aggrega-

Likewise, several references and aggregations owned by [BswModuleEntity](#page-72-1) are variation points. There is Variation point in the aggregation of local data for calibration and measurement and of [ExclusiveArea](#page-84-3) by the base class [InternalBehavior](#page-66-0) too .c *[\(RS\\_BSWMD\\_00049\)](#page-17-22)* For more details on Variation Points see figure [11.4](#page-217-2) and figure

The use cases are similar to the ones described above (chapter [11.1\)](#page-212-1). For the same reasons, the latest possible binding time for these variation points is defined as [pre-](#page-302-1)

216 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AutosarDataPrototype

Identifiable

VariableDataPrototype

+entity 0..\*

0..\*

AutosarDataPrototype

Referrable

ParameterDataPrototype

ExclusiveArea

+perInstanceParameter 0..\*

0..\*

+constantMemory

ExclusiveAreaNestingOrder

BswInternalBehavior

«atpVariation,atpSplitable» +schedulerNamePrefix

<span id="page-216-0"></span>0..\*

«atpVariation,atpSplitable»

AtpStructureElement InternalBehavior

> ---

-

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +exclusiveAreaNestingOrder

> -

«atpVariation,atpSplitable»

+exclusiveArea 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+staticMemory 0..\*

0..\*

AUTOSAR CP R22-11

ExecutableEntity

+startsOnEvent 0..1

AbstractEvent

BswModuleEntity

Identifiable

BswEvent

BswInternalTriggeringPoint

BswTriggerDirectImplementation

BswModeSenderPolicy

BswModeReceiverPolicy

0..\*

+internalTriggeringPoint

+event 0..\*

BswDataReceptionPolicy

BswDistinguishedPartition

BswApiOptions

Referrable

ServiceDependency BswServiceDependency

**Figure 11.3: Variation points under [BswInternalBehavior](#page-67-0)**

217 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+triggerDirectImplementation

0..\*

+modeSenderPolicy

0..\*

ImplementationProps BswSchedulerNamePrefix

+receptionPolicy 0..\*

+modeReceiverPolicy

0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+distinguishedPartition

0..\*

«atpVariation,atpSplitable»

+serviceDependency

BswModuleEntry

BswModuleCallPoint

Trigger

BswInternalTriggeringPoint

ModeDeclarationGroupPrototype

BswVariableAccess «atpVariation,atpSplitable»

0..\*

0..\*

0..\*

0..\*

+dataSendPoint

+activationPoint 0..\*

+issuedTrigger 0..\*

+callPoint 0..\*

+managedModeGroup

+accessedModeGroup

+dataReceivePoint

<span id="page-217-2"></span>**Figure 11.4: Variation points under [BswModuleEntity](#page-72-1)**

<span id="page-217-1"></span>**[TPS\_BSWMDT\_04065] BSW Implementation Variation Points** dThere are several variation points in the base class [Implementation](#page-129-0) and the elements aggregated from there. They are usable for BSW and SWC descriptions as well. They all support the use case, that a module or component is delivered as source code leading to

Furthermore, if an Implementation contains [McSupportData](#page-173-1), these can also have

Variation points in the base class [Implementation](#page-129-0) and the elements aggregated from there are visible in the respective figures of chapter [8.](#page-127-0) Figure [11.5](#page-218-0) shows the only

Chapter [10.1](#page-170-1) gives an explanation for implementation containing [McSupportData](#page-173-1).

218 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

ExecutableEntity

BswModuleEntity

--- 

-

 -

several implementation variants.

variation points.c*[\(RS\\_BSWMD\\_00049\)](#page-17-22)*

variation point below [BswImplementation](#page-122-0).

<span id="page-217-0"></span>**11.3 BSW Implementation Variation Points**

AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable

Referrable

AtpPrototype

Referrable

Identifiable

AtpStructureElement Identifiable

EcucModuleConfigurationValues

+definition 0..1

ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

+ implementationConfigVariant: EcucConfigurationVariantEnum [0..1]

+ ecucDefEdition: RevisionLabelString [0..1]

EcucModuleDef

+refinedModuleDef 0..1

«atpUriDef»

+ postBuildVariantUsed: Boolean [0..1]

The associations to [vendorSpecificModuleDef](#page-123-2) and [preconfiguredConfigu](#page-122-4)[ration](#page-122-4) are not considered as variation points, since they correspond to artifacts which are supposed to be fixed at the time a module is delivered. Also [recommendedCon-](#page-122-5)

[figuration](#page-122-5) corresponds to a fixed set of artifacts at delivery time.

<span id="page-218-0"></span>+recommendedConfiguration

+preconfiguredConfiguration

+vendorSpecificModuleDef

+moduleDescription

0..1

0..\*

**Figure 11.5: Variation points under [BswImplementation](#page-122-0)**

219 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..\*

0..\*

Implementation

BswImplementation + arReleaseVersion: RevisionLabelString [0..1] + vendorApiInfix: Identifier [0..1]

AUTOSAR CP R22-11

ARElement

<span id="page-219-0"></span>**12 Implementation Conformance Statement**

corresponding sets of object code files shall be delivered.

as far as needed to declare the conformity and to set up the test.

AUTOSAR specification. See also [\[5\]](#page-10-4) for the overall definition of the ICS.

The use case assumed in this chapter is as follows:

• The test is done for an ICC3 module.

This chapter describes, which elements of the BSWMDT have to be used to specify the delivery of a BSW module for the purpose of an AUTOSAR conformance test.

• The code to be tested is delivered as fully configured object code. Note that this could be more than one file, e.g. core code + separately compiled configuration

• The tester has no means to change the configuration. This implies that, if AUTOSAR has specified tests for several different sets of configuration values,

• In addition to the object code, header files and ARXML-descriptions are delivered

Especially, the BSWMD (and the attached configuration parameter definitions and configuration values) shall contain the Implementation Conformance Statement (ICS). The purpose of the ICS is to declare the extent to which the module covers the relevant

The ARXML model elements that form an Implementation Conformance Statement shall be aggregated under a [ARPackage](#page-295-2) with the category **ICS**. It is not required (but possible) that sub-packages below this package also have the category **ICS**, but they may not have the category **BLUEPRINT**. See [\[1\]](#page-10-0) for formal constraints on the package

Note that in the current AUTOSAR release, the standardized specification elements (i.e. the content of an SWS) for an ICC3 module are published by AUTOASAR not in the format of ARXML, but as pdf-Document. Therefore, the mechanism how to trace between a given BSWMD and the corresponding SWS is currently not standardized.

<span id="page-219-3"></span>**[TPS\_BSWMDT\_04066] Relevant elements for ICS on Interface level** dOn the Interface level of the BSWMDT, the following elements are relevant for the Conformance

220 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-219-1"></span>**12.1 Background**

data.

categories.

Test:

<span id="page-219-2"></span>**12.2 Interface Level**

• [BswModuleDescription](#page-28-3).[moduleId](#page-29-0)

This identifies the ICC3 module and its specification.

• [BswModuleDescription](#page-28-3).[implementedEntry](#page-29-1) [BswModuleDescription](#page-28-3).[expectedEntry](#page-29-2)

backs shall not be included.

values shall also be delivered.

other standardized elements.

• [BswModuleEntry](#page-34-0).[shortName](#page-322-0)

describe C data types in this way.

conformance test. They are listed here for completeness:

• [BswModuleDescription](#page-28-3).[providedModeGroup](#page-30-0) [BswModuleDescription](#page-28-3).[requiredModeGroup](#page-31-0) [BswModuleDescription](#page-28-3).[releasedTrigger](#page-30-1) [BswModuleDescription](#page-28-3).[requiredTrigger](#page-31-1)

*[00042\)](#page-17-8)*

within the ICS.

[BswModuleEntry](#page-34-0). - all attributes of this meta-class [BswModuleEntry](#page-34-0).[argument](#page-34-2).[swDataDefProps](#page-40-2) [BswModuleEntry](#page-34-0).[returnType](#page-34-1).[swDataDefProps](#page-40-2)

[getModuleId](#page-49-2)).

These elements are required to describe the name and signature of standardized provided functions resp. outgoing callbacks which are actually present in the tested code (mandatory as well as optional ones). Vendor specific functions/call-

Note: If the names of callbacks are configurable, the respective configuration

These elements are required as far as they describe the dependency on standardized elements of other standardized ICC3 modules (identified by the [tar-](#page-49-2)

Note: Conformance test cases on standardized functions shall be executable without any dependency on non-standardized functions/modules. Therefore the test setup shall be possible by knowing only the dependencies of the module on

Here, [BswModuleEntry](#page-34-0) stands for the root element for a function signature referred by the function declarations - e.g. [implementedEntry](#page-29-1) - listed above. The major amount of the aggregated or referred elements below [SwDataDefProps](#page-331-0) are not required for the ICS. Only those parts of [SwDataDefProps](#page-331-0) are needed, which uniquely specify the C data type of the [argument](#page-34-2)s and the [returnType](#page-34-1). Please refer to chapter "Implementation Data Type" of [\[6\]](#page-10-5) for example how to

c*[\(RS\\_BSWMD\\_00039,](#page-17-1) [RS\\_BSWMD\\_00040,](#page-17-9) [RS\\_BSWMD\\_00041,](#page-17-4) [RS\\_BSWMD\\_-](#page-17-8)*

The rest of the elements on the Interface level of the BSWMDT are not relevant for the

These elements are used to support the delegation of mode switching or triggering to the BSW Scheduler. These mechanisms are currently not referred by any standardized ICC3 specification; they are mainly targeted at Complex Drivers or IO HW Abstraction. Therefore is its currently not required to use these elements

221 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• [BswModuleDescription](#page-28-3).[bswModuleDependency](#page-28-4).[targetModuleId](#page-49-2)

<span id="page-221-3"></span>**[TPS\_BSWMDT\_04067] No relevant elements for ICS on Internal Behavior level** dOn the Internal Behavior level of the BSWMDT, there are no elements relevant for the

The main use case of these elements is to provide input for configuring the Basic Software Scheduler (part of the RTE). In addition, they provide information for timing or call-chain analysis. These elements are neither relevant for the ICS nor otherwise needed for the conformance test, since the conformance test does not

These elements are used to declare data that are local to the module, main use case is for measurement and calibration and for data needed to set up the configuration of the NVRAM Manager. They need not to be declared for the confor-

This element (and further elements aggregated by it) are used to declare requirements on the configuration of other standardized service modules like NVRAM Manager or DEM. It is not considered as relevant for the conformance test, since the conformance test environment does not have to simulate the behavior of these service modules in such detail, that is needs to be configured in response

<span id="page-221-2"></span>**[TPS\_BSWMDT\_04068] Relevant elements for ICS on Implementation level** dOn the Implementation level of the BSWMDT, a couple of elements are relevant for the Conformance Test. Though not part of the ICS in a strict sense, they are required for administrative reasons and to set up the test environment. The following Elements are

222 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

conformance testc*[\(RS\\_BSWMD\\_00030\)](#page-16-10)* as the following overview shows:

[BswInternalBehavior](#page-67-0).[triggerDirectImplementation](#page-70-1)

[BswInternalBehavior](#page-67-0).[internalTriggeringPoint](#page-68-3)

[BswInternalBehavior](#page-67-0).[modeSenderPolicy](#page-69-0)

need this information to call single C-functions.

• [BswInternalBehavior](#page-67-0).[serviceDependency](#page-70-2)

to [ServiceNeeds](#page-229-1) (see chapter [13\)](#page-224-0).

relevant on the implementation level of the BSWMDT:

[BswImplementation](#page-122-0).[swVersion](#page-130-7)

[BswImplementation](#page-122-0).[vendorId](#page-130-3)

• [BswImplementation](#page-122-0).[programmingLanguage](#page-129-8)

[BswImplementation](#page-122-0).[arReleaseVersion](#page-122-3)

[BswImplementation](#page-122-0).[vendorApiInfix](#page-122-1)

<span id="page-221-1"></span>**12.4 Implementation Level**

• [BswInternalBehavior](#page-67-0).[constantMemory](#page-66-3) [BswInternalBehavior](#page-67-0).[staticMemory](#page-67-1)

mance test.

<span id="page-221-0"></span>**12.3 Internal Behavior Level**

• [BswInternalBehavior](#page-67-0).[entity](#page-68-0) [BswInternalBehavior](#page-67-0).[event](#page-68-2)

[BswImplementation](#page-122-0).[codeDescriptor](#page-129-3)

Defining the programming language, version information, identifiers to expand the API names (in case of multiple instantiation), code files attached to the delivery,

This may be added in case there is a formal description of hardware dependency, especially for MCAL modules. However, the details and the amount of

The rest of the elements on the Implementation level of the BSWMDT are not relevant

Since only object code is delivered, information on code generation is not needed. Also as far as the test cases is concerned, there should be no dependencies on other artifacts except on other ICC3 modules, but the latter are already defined

[BswImplementation](#page-122-0).[mcSupport](#page-129-7) Information about resource consumption, measurement, calibration and data for debugging is not relevant for the confor-

This is not relevant to test the conformity of the "naked" ICC3 module. The additional specification of Ports on top of a BSW module does not change its code. They are relevant to generate the RTE but not to set up the test environment

<span id="page-222-1"></span>**[TPS\_BSWMDT\_04069] Configuration in ICS** dConfiguration parameters and configuration values also form part of the ICS. They shall be attached to the BSWMD as

223 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[BswImplementation](#page-122-0).[compiler](#page-129-2) [BswImplementation](#page-122-0).[linker](#page-129-6)

compiler and linker settings.

For details see chapters [7](#page-121-0) and [8.](#page-127-0)

mance test.

follows:

• [BswImplementation](#page-122-0).[hwElement](#page-129-1)

this information are not standardized.

c*[\(RS\\_BSWMD\\_00010,](#page-16-17) [RS\\_BSWMD\\_00025,](#page-16-9) [RS\\_BSWMD\\_00026\)](#page-16-13)*

for the conformance test. They are listed here for completeness:

[BswImplementation](#page-122-0).[requiredGeneratorTool](#page-130-6)

via [bswModuleDependency](#page-28-4) on the interface level.

• [BswImplementation](#page-122-0).[vendorSpecificModuleDef](#page-123-2)

• [BswImplementation](#page-122-0).[resourceConsumption](#page-130-5)

• [BswImplementation](#page-122-0).[swcBswMapping](#page-130-4)

<span id="page-222-0"></span>**12.5 Configuration and Variants**

• [BswImplementation](#page-122-0).[usedCodeGenerator](#page-130-8) [BswImplementation](#page-122-0).[requiredArtifact](#page-129-5)

[BswImplementation](#page-122-0).[generatedArtifact](#page-129-4)

1. It shall be possible to run the ICC3 test cases without knowledge of nonstandardized vendor specific configuration parameters. However, copies of the supported standardized parameter definitions is also part of the [ven](#page-123-2)[dorSpecificModuleDef](#page-123-2) (as usual) and is needed here, because the

2. Vendor specific parameter definitions which are "derived" from standardized ones have to be included for static test (i.e. whether they are derived according to the standard). Parameters should also declare the value range that is supported by the given release of the module - even if only some of

However, it is not required to include completely new vendor specific parameter definitions (no "origin" in the standardized configuration parameters), because in

Since each delivered implementation is a fully configured object code, for each such implementation a complete set of pre-configured values (i.e. values for all of the parameters given in the above [vendorSpecificModuleDef](#page-123-2)) shall be attached. Of course, if more than one configuration set shall be tested, there will be several such [preconfiguredConfiguration](#page-122-4)s (and likewise several [BswImplementation](#page-122-0)s and object files) but only one [vendorSpecificMod-](#page-123-2)

The following is obviously not relevant for the conformance test, because the tester

<span id="page-223-0"></span>**[TPS\_BSWMDT\_04070] No variants in ICS** dA BSWMD that describes an actual product can contain variation points. But since the conformance tester gets fully configured object code, this means also, that the ICS-version of a BSWMD shall be free of

If several variants of such a module shall be tested for conformance, for each variant a separate extract of the BSWMD (representing the ICS) plus object code shall be

224 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

any variation points, because the tester has no means to resolve the variants.

[preconfiguredConfiguration](#page-122-4) references them.

this case there is nothing to be tested for conformity.

• [BswImplementation](#page-122-0).[preconfiguredConfiguration](#page-122-4)

[uleDef](#page-123-2) (the one belonging to the release of this module).

c*[\(RS\\_BSWMD\\_00024,](#page-16-16) [RS\\_BSWMD\\_00027,](#page-16-15) [RS\\_BSWMD\\_00035\)](#page-17-15)*

• [BswImplementation](#page-122-0).[recommendedConfiguration](#page-122-5)

cannot change the configuration:

For more details see chapter [11.](#page-212-0)

delivered to the testerc*[\(RS\\_BSWMD\\_00049\)](#page-17-22)*.

the values are actually pre-configured and tested (see below).

This is needed for two reasons:

BswServiceDependency

+ role: Identifier [0..1]

+callbackHeader

0..\*

RoleBasedBswModuleEntryAssignment

+assignedEntryRole 0..\*

«atpVariation,atpSplitable»

Identifiable Code

The mechanism of so-called Service Dependencies and Service Needs is used by Software Components above the RTE to express their needs on the configuration of AUTOSAR Services. The same mechanism can be used also in the basic software in order to have a uniform approach, if an AUTOSAR Service has to be configured per

Figure [13.1](#page-224-4) shows the various meta-classes which can be used on the behavior level

ServiceDependency + diagnosticRelevance: ServiceDiagnosticRelevanceEnum [0..1]

Identifiable

+serviceNeeds 0..1

RoleBasedDataAssignment

«atpVariation,atpSplitable» +assignedData 0..\*

ServiceNeeds

**Figure 13.1: Concept of [ServiceDependency](#page-226-1) for BSW and SWC**

<span id="page-224-2"></span>**[TPS\_BSWMDT\_04029] Usage of [BswServiceDependency](#page-226-0)** d There is a set of [BswServiceDependency](#page-226-0)-s that represents the requirements of the module or cluster on the configuration of AUTOSAR Services like NVRAM Manager or Watchdog Manager. These requirements include not only the specific [ServiceNeeds](#page-229-1) attributes, but can optionally include references to local data (for example to declare RAM mirror or ROM default data for the NVRAM Manager) or to [BswModuleEntry](#page-34-0)-s (for example to declare which expected callbacks belong to a specific NvM block).c*[\(RS\\_BSWMD\\_-](#page-17-12)*

<span id="page-224-3"></span>**[TPS\_BSWMDT\_04127] Callback header declarations** dWhen a service configures callback functions the header files providing the callback function declarations needs to be identified. The reference [callbackHeader](#page-132-5) describes in which header files the function declarations of callback functions are provided for the AUTOSAR service im-

<span id="page-224-5"></span>**[constr\_4089] Association [callbackHeader](#page-132-5) is only applicable for BSW modules** dThe association [callbackHeader](#page-132-5) is only supported for [codeDescriptor](#page-129-3)s

225 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+ role: Identifier [0..1]

«atpVariation,atpSplitable» 0..\* +assignedData

of BSW modules and SWCs in order to express these dependencies.

AtpStructureElement Identifiable

0..1 +serviceNeeds

*[00045\)](#page-17-12)* The set of [BswServiceDependency](#page-226-0)-s are shown in figure [13.2.](#page-225-0)

Further explanation could be found in the class tables below.

plementing the [ServiceNeeds](#page-229-1).c*[\(RS\\_BSWMD\\_00045\)](#page-17-12)*

<span id="page-224-0"></span>**13 BSW Service Needs**

ECU for the needs of both BSW and SWCs.

SwcServiceDependency

+symbolicNameProps

0..1

<span id="page-224-4"></span>AtpStructureElement Identifiable

RoleBasedPortAssignment + role: Identifier [0..1]

«atpVariation,atpSplitable» +assignedPort 0..\*

ImplementationProps SymbolicNameProps

PortGroup

+representedPortGroup 0..1

<span id="page-224-1"></span>**13.1 Overview**

RoleBasedBswModuleEntryAssignment

«atpVariation,atpSplitable» +assignedEntryRole

BswModuleEntry

ARElement AtpBlueprint AtpBlueprintable

RoleBasedDataTypeAssignment + role: Identifier [0..1]

0..1

«atpVariation,atpSplitable» +assignedDataType

+ role: Identifier [0..1]

+assignedEntry 0..1

0..\*

of [BswImplementation](#page-122-0) and only permitted to reference [ServiceNeeds](#page-229-1) owned by

<span id="page-225-1"></span>**[constr\_4090] The [callbackHeader](#page-132-5) reference has to be consistent with behavior reference** dThe reference [callbackHeader](#page-132-5) is only allowed to reference [Ser](#page-229-1)[viceNeeds](#page-229-1) in the context of the [BswServiceDependency](#page-226-0) which in turn is referenced by the [BswImplementation](#page-122-0) behavior of the [BswImplementation](#page-122-0) owning

BswServiceDependency

--- 

-

 -

ServiceDependency + diagnosticRelevance: ServiceDiagnosticRelevanceEnum [0..1]

> 

RoleBasedDataAssignment + role: Identifier [0..1]

> +usedDataElement 0..1

+usedParameterElement 0..1

«atpVariation,atpSplitable» +assignedData 0..\*

AutosarVariableRef VariableDataPrototype

+localVariable 0..1

<span id="page-225-0"></span>AutosarDataPrototype AtpPrototype

+localParameter 0..1

**Figure 13.2: [BswServiceDependency](#page-226-0) attached to a [BswInternalBehavior](#page-67-0)**

226 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Identifiable

0..1

«atpVariation,atpSplitable»

+serviceDependency 0..\*

ServiceNeeds

+serviceNeeds

AutosarParameterRef

«instanceRef»

DataPrototype

+autosarParameter 0..1

[BswServiceDependency](#page-226-0).c*()*

the [codeDescriptor](#page-129-3).c*()*

BswInternalBehavior

AtpStructureElement InternalBehavior

«atpVariation,atpSplitable»

+constantMemory 0..\*

«atpVariation,atpSplitable»

+perInstanceParameter 0..\*

ParameterDataPrototype

+staticMemory 0..\*

«atpVariation,atpSplitable»

0..1 aggr This is the role of the assignment data type in the given

**Stereotypes:** atpSplitable; atpVariation

0..1 attr If this attribute indicates a relevance for diagnostics then

\* aggr Defines the role of an associated data object (owned by

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the role of an associated BswModuleEntry in the context of the ServiceNeeds element. **Stereotypes:** atpSplitable; atpVariation

0..1 aggr This adds the ability to become referrable to BswService

**Stereotypes:** atpIdentityContributor **Tags:**xml.sequenceOffset=-100

Role.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

this module or cluster) in the context of the ServiceNeeds

atp.Splitkey=assignedData, assignedData.variation

atp.Splitkey=assignedEntryRole, assignedEntry

Type.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=assignedDataType, assignedData

the integrator has a much easier time identifying the candidates for the configuration of the diagnostic stack. Example: identification of mode conditions (e.g. communication between application and BswM) relevant

*Class ServiceDependency* (abstract)

*Base ARObject*

<span id="page-226-5"></span>assignedData Type

diagnostic Relevance

symbolicName Props

<span id="page-226-3"></span>assignedEntry Role

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

ServiceSwComponentTypes.

*Subclasses* [BswServiceDependency,](#page-226-0) SwcServiceDependency *Attribute Type Mult. Kind Note*

> [RoleBasedDataType](#page-228-0) [Assignment](#page-228-0)

ServiceDiagnostic RelevanceEnum

*Class* **BswServiceDependency**

*Base ARObject*, *[ServiceDependency](#page-226-1)*

<span id="page-226-4"></span>[Assignment](#page-227-0)

assignedData [RoleBasedData](#page-227-0)

ident BswService

*Aggregated by* [BswInternalBehavior.](#page-67-0)[serviceDependency](#page-70-2)

[RoleBasedBswModule](#page-227-1) [EntryAssignment](#page-227-1)

<span id="page-226-2"></span>DependencyIdent

serviceNeeds [ServiceNeeds](#page-229-1) 0..1 aggr The associated ServiceNeeds.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* Collects all dependencies of a software module or component on an AUTOSAR Service related to a

Needs) of this item as well as (optionally) references to additional elements.

<span id="page-226-1"></span>specific item (e.g. an NVRAM Block, a diagnostic event etc.). It defines the quality of service (Service

This information is required for tools in order to generate the related basic software configuration and

context.

**Tags:**

for the Dcm.

symbolic name values.

SymbolicNameProps 0..1 aggr This attribute can be taken to contribute to the creation of

BswModuleEntries and data defined for a BSW module or cluster to a given ServiceNeeds element.

element.

Point.shortLabel

**Tags:**

**Tags:**

**Table 13.2: BswServiceDependency**

227 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Dependency.

<span id="page-226-0"></span>**Table 13.1: ServiceDependency**

*Note* Specialization of ServiceDependency in the context of an BswInternalBehavior. It allows to associate

<span id="page-227-1"></span>expectedEntry of the module or cluster that requires the

given context. The attribute is required (for example) because different kind of callbacks may be associated with the same ServiceNeeds (e.g. end-notification vs.

The value shall be the role name of a configurable function call (usually a callback) as standardized in the Software Specification of the related AUTOSAR Service.

<span id="page-227-4"></span>**[constr\_10257] Existence of attribute [BswServiceDependency](#page-226-0).[serviceNeeds](#page-226-2)** dFor each [BswServiceDependency](#page-226-0), the attribute [serviceNeeds](#page-226-2) shall exist **[at the time when the configuration of the BSW module is fin-](#page-13-3)**

*Note* This class specifies an assignment of a role to a particular BswModuleEntry (usually a configurable

<span id="page-227-2"></span>assignedEntry [BswModuleEntry](#page-34-0) 0..1 ref The assigned entry. It should be an implementedEntry or

<span id="page-227-3"></span>role Identifier 0..1 attr This is the role of the assigned BswModuleEntry in the

**Table 13.3: RoleBasedBswModuleEntryAssignment**

<span id="page-227-5"></span>**[constr\_10258] Existence of the reference in the role [RoleBasedBswModuleEn](#page-227-1)[tryAssignment](#page-227-1).[assignedEntry](#page-227-2)** dFor each [RoleBasedBswModuleEntryAs](#page-227-1)[signment](#page-227-1), the reference in the role [assignedEntry](#page-227-2) shall exist **[at the time when](#page-13-3)**

<span id="page-227-6"></span>**[constr\_10259] Existence of attribute [RoleBasedBswModuleEntryAssignment](#page-227-1)[.](#page-227-3) [role](#page-227-3)** dFor each [RoleBasedBswModuleEntryAssignment](#page-227-1), the attribute [role](#page-227-3) shall exist **[at the time when the configuration of the BSW module is](#page-13-3)**

<span id="page-227-0"></span>module or BSW cluster) in the context of an AUTOSAR Service or

5

228 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• the SwcInternalBehavior of a software component (or in the BswInternalBehavior of a BSW

• an NvBlockDescriptor to sort out the assignment of event-based writing strategies to data

With this assignment, the role of the data can be mapped to a DataPrototype that is used in the context of the definition of a specific ServiceNeeds or NvBlockDescriptor, so that a tool is able to create the

**[the configuration of the BSW module is finished](#page-13-3)**.c*()*

*Note* This class specifies an assignment of a role to a particular data object in either

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

elements in a PortPrototype.

correct access or writing strategy.

With this assignment, the role of the callback is mapped to a specific ServiceNeeds element, so that a tool is able to create appropriate configuration values for the module that implements the AUTOSAR

ServiceNeeds.

error-notification).

**[ished](#page-13-3)**.c*()*

*Class* **RoleBasedBswModuleEntryAssignment**

*Aggregated by* [BswServiceDependency](#page-226-0)[.assignedEntryRole](#page-226-3) *Attribute Type Mult. Kind Note*

callback).

Service.

*Base ARObject*

**[finished](#page-13-3)**.c*()*

*Base ARObject*

*Class* **RoleBasedDataAssignment**

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

Possible values need to be specified on M1 level. Additionally the TPS Software Component Template provides a list of applicable roles for various service dependencies and service use cases in chapter 13 "Service Dependencies and Service Use Cases" (e.g., ramBlock in case of the needs for a permanent RAM

> • Permanent RAM Block of an NVRAM Block which shall belong to the same SwcInternal

• In the role signalBasedDiagnostics it has to refer to a VariableDataPrototype in a SenderReceiver

• ROM Block of an NVRAM Block. It shall belong to the same SwcInternalBehavior or Bsw

• In the role signalBasedDiagnostics it has to refer to a ParameterDataPrototype in a Parameter

Behavior or BswInternalBehavior.

Interface or a NvDataInterface.

<span id="page-228-0"></span>as a Permanent RAM Block for an NVRAM Block).

Internalbehavior.

Interface.

4

*Aggregated by* [BswServiceDependency](#page-226-0)[.assignedData,](#page-226-4) NvBlockDescriptor.writingStrategy, SwcServiceDependency.

<span id="page-228-4"></span>role Identifier 0..1 attr This is the role of the assigned data in the given context.

block).

[AutosarVariableRef](#page-301-0) 0..1 aggr The VariableDataPrototype used in this role, e.g.

[AutosarParameterRef](#page-300-1) 0..1 aggr The ParameterDataPrototype used in this role, e.g.

<span id="page-228-3"></span>usedPim PerInstanceMemory 0..1 ref The (untyped) PerInstanceMemory used in this role (e.g.

**Table 13.4: RoleBasedDataAssignment**

*Note* This class specifies an assignment of a role to a particular data type of a software component (or in the BswModuleBehavior of a module or cluster) in the context of an AUTOSAR Service.

<span id="page-228-5"></span>role Identifier 0..1 attr This is the role of the associated data type in the given

**Table 13.5: RoleBasedDataTypeAssignment**

229 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

With this assignment, the role of the data type can be mapped to a specific ServiceNeeds element, so

context.

0..1 ref This represents the associated ImplementationDataType.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ServiceMapping

that a tool is able to create the correct access.

*Class* **RoleBasedDataAssignment**

<span id="page-228-1"></span>usedData Element

<span id="page-228-2"></span>usedParameter Element

assignedData

*Class* **RoleBasedDataTypeAssignment**

*Aggregated by [ServiceDependency](#page-226-1)*[.assignedDataType](#page-226-5)

[ImplementationData](#page-314-0)

[Type](#page-314-0)

*Attribute Type Mult. Kind Note*

*Base ARObject*

used

Implementation DataType

*Attribute Type Mult. Kind Note*

*Class ServiceNeeds* (abstract)

because they need RTE support:

**RoleBasedDataTypeAssignment**

by [RoleBasedDataAssignment](#page-227-0):

c*()*

*[BSWMD\\_00045\)](#page-17-12)*

<span id="page-229-2"></span><sup>1</sup>see [TPS\_STDT\_00033]

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note* – – – – –

• temporaryRamBlock [0..1]

Needs, V2xMUserNeeds, VendorSpecificServiceNeeds *Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Note* This expresses the abstract needs that a Software Component or Basic Software Module has on the

*Subclasses* BswMgrNeeds, [ComMgrUserNeeds,](#page-236-0) CryptoKeyManagementNeeds, CryptoServiceJobNeeds, [Crypto](#page-236-1)

model abstracts from the Configuration Parameters of the underlying Basic Software.

**Table 13.6: ServiceNeeds**

Note that several kinds of data assignments are restricted to be used within an SWC

<span id="page-229-3"></span>**[constr\_4051] [RoleBasedDataAssignment](#page-227-0) in BSW** dWhen used in the context of [BswServiceDependency](#page-226-0), the following restriction hold for date references described

• Within [RoleBasedDataAssignment](#page-227-0).[usedDataElement](#page-228-1), only the reference

• Within [RoleBasedDataAssignment](#page-227-0).[usedParameterElement](#page-228-2), only the ref-

used to calculate the NvBlock size and minimum Ram Mirror size.

erence [AutosarParameterRef](#page-300-1).[localParameter](#page-301-1) is applicable.

• The reference [RoleBasedDataAssignment](#page-227-0).[usedPim](#page-228-3) shall not be set.

<span id="page-229-0"></span>**[TPS\_BSWMDT\_04113] Rule for setting [RoleBasedBswModuleEntryAssign](#page-227-1)[ment](#page-227-1).[role](#page-227-3)** dThe value of [RoleBasedBswModuleEntryAssignment](#page-227-1).[role](#page-227-3) cannot arbitrarily set but shall to equal to the [shortName](#page-322-0) of the applicable [BswModuleEntry](#page-34-0) taken from the standardized AUTOSAR [BswModuleEntry](#page-34-0) model (this implies that the [category](#page-313-0) of the [ARPackage](#page-295-2) that owns the [BswModuleEntry](#page-34-0) is set to BLUEPRINT[1](#page-229-2) and the top-most [ARPackage](#page-295-2).[shortName](#page-322-0) is set to AUTOSAR, see also [\[22\]](#page-11-4)).c*[\(RS\\_-](#page-17-12)*

230 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[AutosarVariableRef](#page-301-0).[localVariable](#page-302-2) is applicable.

This denotes the type of a temporary Ram Block and used internal data structure in case of explicit synchronization with NvMReadRamBlockFromNvM and NvMWriteRamBlockToNvM interface respectively. The type information can be

<span id="page-229-1"></span>configuration of an AUTOSAR Service to which it will be connected. "Abstract needs" means that the

[ServiceNeeds,](#page-236-1) *[DiagnosticCapabilityElement](#page-237-0)*, [DltUserNeeds,](#page-237-1) *[DoIpServiceNeeds](#page-238-2)*, [EcuStateMgrUser](#page-236-2) [Needs,](#page-236-2) [ErrorTracerNeeds,](#page-264-0) [FunctionInhibitionAvailabilityNeeds,](#page-312-1) [FunctionInhibitionNeeds,](#page-238-3) [Global](#page-312-2) [SupervisionNeeds,](#page-312-2) [HardwareTestNeeds,](#page-265-2) IdsMgrCustomTimestampNeeds, IdsMgrNeeds, IndicatorStatus Needs, J1939DcmDm19Support, J1939RmIncomingRequestServiceNeeds, J1939RmOutgoingRequest ServiceNeeds, [NvBlockNeeds,](#page-232-0) SecureOnBoardCommunicationNeeds, [SupervisedEntityCheckpoint](#page-255-0) [Needs,](#page-255-0) [SupervisedEntityNeeds,](#page-235-0) [SyncTimeBaseMgrUserNeeds,](#page-237-2) V2xDataManagerNeeds, V2xFacUser

The abstract meta-class [ServiceNeeds](#page-229-1) and its more specific child classes are defined in the CommonStructure package of the meta-model. This class hierarchy is

The subsequent tables show those specialized [ServiceNeeds](#page-229-1) which are of interest

Note that several detailed meta-classes for diagnostic capabilities (derived from [Di](#page-237-0)[agnosticCapabilityElement](#page-237-0)) and for diagnostic over IP (derived from [DoIpSer](#page-238-2)[viceNeeds](#page-238-2)) are not shown here, because they are mainly of interest for application

Note that the [ServiceNeeds](#page-229-1) describes only the source data of an abstract dependency. How this is actually traced down to the configuration parameters is specified by the configuration parameters of the dependent modules itself. For a description of this mechanism see [TPS\_ECUC\_02047] under topic "Derived Parameter Definition" in [\[11\]](#page-10-10). To get the complete picture, it should be noted that also other templates can define source data for dependencies, for example the configuration of the COM stack

This information as defined by AUTOSAR for standardized configuration parameters is also called "Upstream Mapping". The Upstream Mapping relevant for BSWMDT is

If a BSW module implements an AUTOSAR Service, it is possible that parts of its own [ServiceNeeds](#page-229-1) are in turn influenced by the [ServiceNeeds](#page-229-1) of the SWCs and BSW modules integrated on an ECU. In this case, the [ServiceNeeds](#page-229-1) of that module shall be adjusted at ECU integration time before the initial ECU configuration is set up. For example, the [NvBlockNeeds](#page-232-0) of the Diagnostic Event Manager will be determined in response to the number of diagnostic events on an ECU which are given by the [DiagnosticEventNeeds](#page-259-1) of all integrated SWCs and BSW modules. Since parts of the XML-description of AUTOSAR Services (namely the SWC-part) are generated at integration time anyway, the adjustment of [ServiceNeeds](#page-229-1) can be done in the same

231 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-230-0"></span>**13.2 Specific Service Needs**

listed in this document in appendix [D.](#page-345-0)

step.

for the basic software.

shown in the three figures [\(13.3,](#page-231-0) [13.4](#page-231-1) and [13.5\)](#page-232-1).

software. For a detailed description of those refer to [\[6\]](#page-10-5).

depends on information defined via the AUTOSAR System Template.

SupervisedEntityNeeds

GlobalSupervisionNeeds

EcuStateMgrUserNeeds

CryptoServiceNeeds

ComMgrUserNeeds + maxCommMode: MaxCommModeEnum [0..1]

> apiUse observer

«enumeration» ObdRatioConnectionKindEnum

> +currentValue 0..1

+ activateAtStart: Boolean [0..1] + enableDeactivation: Boolean [0..1] + expectedAliveCycle: TimeValue [0..1] + maxAliveCycle: TimeValue [0..1] + minAliveCycle: TimeValue [0..1] + toleratedFailedCycles: PositiveInteger [0..1]

+ algorithmFamily: String [0..1] + algorithmMode: String [0..1] + cryptoKeyDescription: String [0..1] + maximumKeyLength: PositiveInteger [0..1]

DiagnosticValueNeeds

+ diagnosticValueAccess: DiagnosticValueAccessEnum [0..1]

DiagnosticIoControlNeeds

«enumeration» DiagnosticProcessingStyleEnum processingStyleSynchronous processingStyleAsynchronous processingStyleAsynchronousWithError

+ freezeCurrentStateSupported: Boolean [0..1] + resetToDefaultSupported: Boolean [0..1] + shortTermAdjustmentSupported: Boolean [0..1]

+ processingStyle: DiagnosticProcessingStyleEnum [0..1]

DiagnosticCommunicationManagerNeeds

DiagnosticServiceRequestCallbackTypeEnum [0..1]

+ dataLength: PositiveInteger [0..1]

AtpStructureElement Identifiable ServiceDependency SwcServiceDependency

DiagnosticRoutineNeeds

DiagnosticRoutineTypeEnum [0..1]

+ fixedLength: Boolean [0..1]

+ serviceRequestCallbackType:

+ diagRoutineType:

Identifiable

«enumeration» MaxCommModeEnum

> «enumeration» DiagnosticValueAccessEnum

 readOnly readWrite writeOnly

<span id="page-231-1"></span>**Figure 13.4: Class [ServiceNeeds](#page-229-1) from CommonStructure and derived classes for di-**

232 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

 none silent full

**Figure 13.3: Class [ServiceNeeds](#page-229-1) from CommonStructure and some derived classes**

+serviceNeeds 0..1

ServiceNeeds

DltUserNeeds

CryptoServiceJobNeeds

SyncTimeBaseMgrUserNeeds

BswMgrNeeds

DoIpServiceNeeds

SecureOnBoardCommunicationNeeds + verificationStatusIndicationMode:

> «enumeration» DiagnosticAudienceEnum

DiagnosticsCommunicationSecurityNeeds

DiagnosticComponentNeeds

DiagnosticControlNeeds

DiagnosticRequestFileTransferNeeds

«enumeration» DiagnosticServiceRequestCallbackTypeEnum requestCallbackTypeManufacturer requestCallbackTypeSupplier

> development manufacturing afterSales supplier aftermarket

**agnosis use cases**

VerificationStatusIndicationModeEnum [0..1]

«enumeration» VerificationStatusIndicationModeEnum

DiagnosticCapabilityElement

Identifiable ServiceNeeds

DiagnosticAudienceEnum [0..\*]

DiagRequirementIdString [0..1] + securityAccessLevel: PositiveInteger [0..1]

+ audience:

+ diagRequirement:

«enumeration» DiagnosticRoutineTypeEnum

 synchronous asynchronous

<span id="page-231-0"></span> failureOnly failureAndSuccess

VendorSpecificServiceNeeds

Identifiable ServiceNeeds

> Boolean [0..1] + usesMonitorData: Boolean [0..1]

+inhibitingSecondaryFid 0..\*

DiagnosticCapabilityElement

+serviceNeeds 0..1

DiagnosticAudienceEnum [0..\*]

DiagRequirementIdString [0..1] + securityAccessLevel: PositiveInteger

> «enumeration» StorageConditionStatusEnum eventStorageEnabled eventStorageDisabled

Boolean 0..1 attr Defines if CRC (re)calculation for the permanent RAM

Boolean 0..1 attr Defines if the Static Block Id check shall be enabled.

[TimeValue](#page-343-2) 0..1 attr This represents the period for cyclic writing of NvData to

Block is required.

store the associated RAM Block.

Blocks and RAM Blocks.

Block status is controlled.

false: no restriction

manager for this block. This is the total number of ROM

manager for this block. Please note that these multiple

ROM Blocks are given in a contiguous area.

normal operation (but protection can be disabled)

0..1 attr This attribute defines how the management of the RAM

**Figure 13.5: Class [ServiceNeeds](#page-229-1) from CommonStructure and derived classes for di-**

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) NvBlockDescriptor.nvBlockNeeds, SwcServiceDependency.

<span id="page-232-5"></span>nDataSets PositiveInteger 0..1 attr Number of data sets to be provided by the NVRAM

<span id="page-232-6"></span>nRomBlocks PositiveInteger 0..1 attr Number of ROM Blocks to be provided by the NVRAM

<span id="page-232-3"></span>readonly Boolean 0..1 attr true: data of this NVRAM Block are write protected for

5

233 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+ audience:

AtpStructureElement Identifiable ServiceDependency SwcServiceDependency

DiagnosticEventManagerNeeds

DiagnosticEnableConditionNeeds + initialStatus: EventAcceptanceStatusEnum [0..1]

DiagnosticStorageConditionNeeds + initialStatus: StorageConditionStatusEnum [0..1]

DtcStatusChangeNotificationNeeds

DiagnosticClearDtcNotificationEnum [0..1]

DiagnosticOperationCycleNeeds + operationCycle: OperationCycleTypeEnum [0..1]

«enumeration» DiagnosticClearDtcNotificationEnum

*Class* **NvBlockNeeds**

serviceNeeds

+ notificationTime:

<span id="page-232-1"></span> start finish

**agnosis use cases**

<span id="page-232-4"></span>calcRamBlock

<span id="page-232-7"></span>checkStatic BlockId

cyclicWriting Period

<span id="page-232-2"></span>ramBlockStatus Control

Crc

«enumeration» OperationCycleTypeEnum

 ignition obdDcy warmup power time other

[0..1]

<span id="page-232-0"></span>«enumeration» EventAcceptanceStatusEnum eventAcceptanceEnabled eventAcceptanceDisabled

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note*

[RamBlockStatusControl](#page-234-0)

[Enum](#page-234-0)

*Note* Specifies the abstract needs on the configuration of a single NVRAM Block. *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1)*

+ diagRequirement:

AUTOSAR CP R22-11

+deferringFid

0..\*

FunctionInhibitionNeeds

0..1

DiagnosticEventNeeds + prestoredFreezeframeStoredInNvm:

+inhibitingFid

DiagnosticEventInfoNeeds + obdDtcNumber: PositiveInteger [0..1] + udsDtcNumber: PositiveInteger [0..1]

WarningIndicatorRequestedBitNeeds

resistant to configuration changes (true) or not (false). For details how to handle initialization in the latter case,

implicitly restored during startup by the basic software.

implicitly stored during shutdown by the basic software.

be implicitly stored periodically by the basic software.

be implicitly stored in case of ECU failure (e.g. loss of power) by the basic software. If the attribute store Emergency is set to true the associated RAM Block shall

be implicitly stored immediately during or after execution of the according SW-C RunnableEntity by the basic

shall be stored immediately if the written value is different to the value stored in the associated RAM Block(s) during or after execution of the according SW-C RunnableEntity.

compared during a write job with the CRC which was calculated during the last successful read or write job in

true: This block is prevented from being changed/erased or being replaced with the default ROM data after first

application point of view. It has to be provided in "number

order to skip unnecessary NVRAM writings.

initialization by the software-component.

false: No such restriction.

of write access per year".

0..1 attr Requires the priority of writing this block in case of concurrent requests to write other blocks.

NVRAM Block.

<span id="page-233-9"></span>PositiveInteger 0..1 attr Provides the amount of updates to this block from the

0..1 attr Reliability against data loss on the non-volatile medium.

please refer to the NVRAM specification.

block in the NvM\_FirstInitAll() function.

be configured to have immediate priority.

4

restoreAtStart Boolean 0..1 attr Defines whether the associated RAM Block shall be

storeCyclic Boolean 0..1 attr Defines whether or not the associated RAM Block shall

storeImmediate Boolean 0..1 attr Defines whether or not the associated RAM Block shall

storeOnChange Boolean 0..1 attr This attribute defines whether the associated RAM Block

writeOnlyOnce Boolean 0..1 attr Defines write protection after first write:

writeVerification Boolean 0..1 attr Defines if Write Verification shall be enabled for this

**Table 13.7: NvBlockNeeds**

234 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-233-5"></span>Boolean 0..1 attr Defines whether an NVRAM Block shall be treated

<span id="page-233-6"></span>Boolean 0..1 attr If this attribute is set to true the NvM shall process this

Boolean 0..1 attr Defines whether or not the associated RAM Block shall be

<span id="page-233-2"></span>Boolean 0..1 attr Defines whether or not the associated RAM Block shall

software.

<span id="page-233-3"></span>Boolean 0..1 attr If set to true the RAM Block shall be auto validated during shutdown phase.

<span id="page-233-8"></span><span id="page-233-4"></span>Boolean 0..1 attr If set to true the CRC of the RAM Block shall be

<span id="page-233-0"></span>*Class* **NvBlockNeeds** reliability [NvBlockNeeds](#page-234-1)

resistantTo ChangedSw

selectBlockFor FirstInitAll

<span id="page-233-7"></span>storeAt Shutdown

store Emergency

useAuto ValidationAt ShutDown

writing Frequency

writingPriority [NvBlockNeedsWriting](#page-234-2)

<span id="page-233-1"></span>[PriorityEnum](#page-234-2)

useCRCComp Mechanism

[ReliabilityEnum](#page-234-1)

*Enumeration* **NvBlockNeedsReliabilityEnum**

achieved.

*Aggregated by* [NvBlockNeeds](#page-232-0)[.reliability](#page-233-0)

errorCorrection Errors shall be corrected

errorDetection Errors shall be detected

*Literal Description*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::SWComponentTemplate::NvBlockComponent

nvRamManager The ramBlock status is controlled exclusively by the Nv Ram Manager.

noProtection Data need not to be handled with protection

*Enumeration* **NvBlockNeedsWritingPriorityEnum**

*Aggregated by* [NvBlockNeeds](#page-232-0)[.writingPriority](#page-233-1)

high Writing priority is high.

low Writing priority is low.

medium Writing priority is medium.

*Enumeration* **RamBlockStatusControlEnum**

*Aggregated by* [NvBlockNeeds](#page-232-0)[.ramBlockStatusControl](#page-232-2)

*Literal Description*

*Literal Description*

*Enumeration* **MaxCommModeEnum**

*Aggregated by* [ComMgrUserNeeds](#page-236-0)[.maxCommMode](#page-236-3)

*Note* Reliability against data loss on the non-volatile medium. These requirements give only a relative indication, for example on the required degree of redundancy for storage.

<span id="page-234-2"></span>**Table 13.8: NvBlockNeedsReliabilityEnum**

<span id="page-234-0"></span>**Table 13.9: NvBlockNeedsWritingPriorityEnum**

*Note* This enumeration type defines options for how the management of the ramBlock status is controlled.

api The ramBlock status is controlled via service interface by usage of the SetRamBlockStatus operation.

<span id="page-234-3"></span>**Table 13.10: RamBlockStatusControlEnum**

*Note* Maximum bus communication mode required by a user of the Communication Manager Service.

5

235 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Note* Specifies the priority of writing this block in case of concurrent requests to write other blocks.

<span id="page-234-1"></span>They do, however, not specify by which means (e.g. software or hardware) the reliability is actually

Entity shall be enabled/disabled at start.

\* ref This reference indicates the checkpoints belonging to the

**Stereotypes:** atpSplitable; atpVariation

supervision of this SupervisedEntity

atp.Splitkey=checkpoints.supervisedEntityCheckpoint Needs, checkpoints.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

false: software-component shall be not allowed to deactivate supervision of this SupervisedEntity

SupervisedEntity which shall be tolerated until the supervision status of the SupervisedEntity is set to WDGM\_ALIVE\_EXPIRED (see SWS WdgM for more

Note that this value has to be recalculated with respect to the WdgM's own cycle time for ECU configuration.

Supervised Entity.

**Tags:**

Boolean 0..1 attr true: software-component shall be allowed to deactivate

[TimeValue](#page-343-2) 0..1 attr Expected cycle time of alive trigger of this Supervised

PositiveInteger 0..1 attr Number of consecutive failed alive cycles for this

details).

Entity (in seconds).

Entity (in seconds).

Entity (in seconds).

4

<span id="page-235-0"></span>**Table 13.11: MaxCommModeEnum**

*Note* Specifies the abstract needs on the configuration of the Watchdog Manager for one specific Supervised

activateAtStart Boolean 0..1 attr true/false: supervision activation status of Supervised

maxAliveCycle [TimeValue](#page-343-2) 0..1 attr Maximum cycle time of alive trigger of this Supervised

minAliveCycle [TimeValue](#page-343-2) 0..1 attr Minimum cycle time of alive trigger of this Supervised

**Table 13.12: SupervisedEntityNeeds**

236 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Enumeration* **MaxCommModeEnum**

*Class* **SupervisedEntityNeeds**

Entity.

checkpoints [SupervisedEntity](#page-255-0)

enable Deactivation

expectedAlive Cycle

<span id="page-235-1"></span>toleratedFailed Cycles

full Full communication is requested.

none No communication is requested.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1 silent Silent communication is requested: Only listening but not "talking". **Tags:**atp.EnumerationLiteralIndex=2

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note*

<span id="page-235-2"></span>[CheckpointNeeds](#page-255-0)

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1) Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Literal Description*

*Class* **ComMgrUserNeeds**

*Class* **EcuStateMgrUserNeeds**

*Class* **CryptoServiceNeeds**

<span id="page-236-3"></span>maxComm Mode

cryptoKey Description

maximumKey Length

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note*

software-component belong to this ConfigID.

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1) Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1) Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

viewpoint of the component or module which owns this class. *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1) Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Note* Specifies the abstract needs on the configuration of the Communication Manager for one "user".

<span id="page-236-2"></span><span id="page-236-0"></span>**Table 13.13: ComMgrUserNeeds**

*Note* Specifies the abstract needs on the configuration of the ECU State Manager for one "user". This class

<span id="page-236-1"></span>**Table 13.14: EcuStateMgrUserNeeds**

algorithmFamily [String](#page-329-2) 0..1 attr This attribute represents a description of the family (e.g.

**Table 13.15: CryptoServiceNeeds**

237 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

algorithmMode [String](#page-329-2) 0..1 attr This meta-class has the ability to represent a crypto

*Note* Specifies the needs on the configuration of the CryptoServiceManager for one ConfigID (see

[MaxCommModeEnum](#page-234-3) 0..1 attr Maximum communication mode requested by this ComM user.

currently contains no attributes. Its name can be regarded as a symbol identifying the user from the

Specification AUTOSAR\_SWS\_CSM.doc). An instance of this class is used to find out which ports of a

service use case.

service use case.

service use case.

configuration. Unit: bit.

PositiveInteger 0..1 attr The maximum length of a cryptographic key, that is used

[String](#page-329-2) 0..1 attr This attribute allows for a verbal description of the

AES) of crypto algorithm implemented by the crypto

applicable cryptographic key. The goal is to pass a hint for the integrator about how to treat the corresponding

by the software-component or module for this

*Class* **DltUserNeeds**

<span id="page-237-1"></span>SessionId.

specification.

*Class* **SyncTimeBaseMgrUserNeeds**

port specification.

*Class DiagnosticCapabilityElement* (abstract)

Needs

String

audience DiagnosticAudience Enum

diag Requirement

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

This class currently contains no attributes.

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note*

DiagRequirementId

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1) Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1) Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1)*

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Note* This meta-class specifies the needs on the configuration of the Diagnostic Log and Trace module for one

<span id="page-237-2"></span>**Table 13.16: DltUserNeeds**

*Note* Specifies the needs on the configuration of the Synchronized Time-base Manager for one time-base.

<span id="page-237-0"></span>**Table 13.17: SyncTimeBaseMgrUserNeeds**

*Note* This class identifies the capability to provide generic information about diagnostic capabilities

*Subclasses* [DiagnosticCommunicationManagerNeeds,](#page-249-0) [DiagnosticComponentNeeds,](#page-306-0) DiagnosticControlNeeds,

DiagnosticEnableConditionNeeds, [DiagnosticEventInfoNeeds,](#page-306-1) DiagnosticEventManagerNeeds, [DiagnosticEventNeeds,](#page-259-1) [DiagnosticIoControlNeeds,](#page-249-1) DiagnosticOperationCycleNeeds, DiagnosticRequest FileTransferNeeds, [DiagnosticRoutineNeeds,](#page-248-0) DiagnosticStorageConditionNeeds, [DiagnosticUpload](#page-253-1) [DownloadNeeds,](#page-253-1) [DiagnosticValueNeeds,](#page-246-1) [DiagnosticsCommunicationSecurityNeeds,](#page-249-2) DtcStatusChange NotificationNeeds, ObdControlServiceNeeds, [ObdInfoServiceNeeds,](#page-318-1) ObdMonitorServiceNeeds, [ObdPid](#page-318-2) [ServiceNeeds,](#page-318-2) ObdRatioDenominatorNeeds, ObdRatioServiceNeeds, WarningIndicatorRequestedBit

\* attr This specifies the intended audience for the diagnostic

0..1 attr This denotes the requirement identifier to which the object

can be linked to.

obsolete.

5

238 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

object. Note that this is not only for the documentation but also subsequent audience specific implementation.

Note that with the implementation of a generic tracing concept in AUTOSAR this attribute might become

This class currently contains no attributes. An instance of this class is used to find out which ports of a software-component belong to this time-base in order to group the request and response ports of the same time-base. The actual time-base value is stored in the PortDefinedArgumentValue of the respective

An instance of this class is used to find out which PortPrototypes of an AtomicSwComponentType belong to this SessionId in order to group the request and response PortPrototypes of the same SessionId. The actual SessionId value is stored in the PortDefinedArgumentValue of the respective PortPrototype

touched by the diagnostic object. The higher the level the

This level shall be mapped to the security level in the

more relevance for the security exists.

4

<span id="page-238-3"></span>**Table 13.18: DiagnosticCapabilityElement**

*Note* Specifies the abstract needs on the configuration of the Function Inhibition Manager for one Function

<span id="page-238-2"></span>**Table 13.19: FunctionInhibitionNeeds**

*Subclasses* DoIpActivationLineNeeds, DoIpGidNeeds, DoIpGidSynchronizationNeeds, DoIpPowerModeStatus

**Table 13.20: DoIpServiceNeeds**

This chapter describes the usage of the specific meta-classes derived from [Service-](#page-229-1)[Needs](#page-229-1) within a Basic Software Module. The meta-class [NvBlockNeeds](#page-232-0) is used to define requirements to configure the NVRAM Manager Service. There are several use cases how a Basic Software Module can interact with the NVRAM Manager

Scenario: a Basic Software Module is using an an NvBlock with a Permanent

239 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Needs, DoIpRoutingActivationAuthenticationNeeds, DoIpRoutingActivationConfirmationNeeds, Further

PositiveInteger 0..1 attr This attribute denotes the level of security which is

ECU.

Identifier (FID). This class currently contains no attributes. Its name can be regarded as a symbol identifying the FID from the viewpoint of the component or module which owns this class.

*Class DiagnosticCapabilityElement* (abstract)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Note* This represents an abstract base class for ServiceNeeds related to DoIP. *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1)*

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

service. Each use case is discussed in a separate sub-chapter.

<span id="page-238-1"></span>**13.2.1.1 Nvm Use Case: Permanent RAM Block**

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1) Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Class* **FunctionInhibitionNeeds**

*Class DoIpServiceNeeds* (abstract)

ActionByteNeeds

<span id="page-238-0"></span>**13.2.1 NvM Service Dependencies**

RAM Block.

*Attribute Type Mult. Kind Note* – – – – –

securityAccess Level

<span id="page-239-0"></span>**[TPS\_BSWMDT\_04116] Setup for Nvm Use Case: Permanent RAM Block** d

For every used [BswModuleEntry](#page-34-0) provided by the NvM it is necessary to create a [RoleBasedBswModuleEntryAssignment](#page-227-1) and set the value of the attribute [role](#page-227-3) of the [RoleBasedBswModuleEntryAssignment](#page-227-1) to the name of the used standardized [BswModuleEntry](#page-34-0). The following [BswModuleEntry](#page-34-0)s shall (i.e.

lower multiplicity > 0) or can (lower multiplicity = 0) be used in this context:

**ServiceNeeds kind [NvBlockNeeds](#page-232-0)**

**RoleBasedBswModuleEntryAssignment**

• NvM\_ReadBlock [0..1]

• NvM\_WriteBlock [0..1]

• NvM\_EraseNvBlock [0..1]

• NvM\_ReadPRAMBlock [0..1]

• NvM\_WritePRAMBlock [0..1]

• NvM\_SetDataIndex [0..1]

• NvM\_GetDataIndex [0..1]

• NvM\_GetErrorStatus [0..1]

• NvM\_CancelJobs [0..1]

**RoleBasedDataAssignment**

• NvM\_SetBlockProtection [0..1]

• NvM\_SetRamBlockStatus [0..1]

• NvM\_SetBlockLockStatus [0..1]

• InitBlockCallbackFunction [0..1]

• NvM\_SingleBlockCallbackFunction [0..1]

[RoleBasedDataAssignment](#page-227-0) shall be created that refers to the [Variable-](#page-109-0)[DataPrototype](#page-109-0) in the role [usedDataElement](#page-228-1). The value of the attribute

Optionally, it is possible to create an additional [RoleBasedDataAssignment](#page-227-0) to a [ParameterDataPrototype](#page-109-1) in the role [usedParameterElement](#page-228-2). The value of the [ParameterDataPrototype](#page-109-1) is then taken as the initial or default

240 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[role](#page-228-4) of the [RoleBasedDataAssignment](#page-227-0) shall be set to ramBlock.

• NvM\_InvalidateNvBlock [0..1]

• NvM\_RestoreBlockDefaults [0..1]

• NvM\_RestorePRAMBlockDefaults [0..1]

value for the NvBlock. In this case the value of the attribute [role](#page-228-4) of the [Role-](#page-227-0)

For more information please refer to [SWS\_NvM\_00734], [SWS\_NvM\_00735], [SWS\_-

Scenario: a Basic Software Module is using some NV blocks with a Tempo-

For every used [BswModuleEntry](#page-34-0) provided by the NvM it is necessary to create a [RoleBasedBswModuleEntryAssignment](#page-227-1) and set the value of the attribute [role](#page-227-3) of the [RoleBasedBswModuleEntryAssignment](#page-227-1) to the name of the used standardized [BswModuleEntry](#page-34-0). The following [BswModuleEntry](#page-34-0)s shall (i.e.

lower multiplicity > 0) or can (lower multiplicity = 0) be used in this context:

241 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-240-1"></span>**[TPS\_BSWMDT\_04117] Setup for Nvm Use Case: Temporary RAM Block** d

[BasedDataAssignment](#page-227-0) shall be set to defaultValue.

Therefore, the following roles are applicable:

<span id="page-240-0"></span>**13.2.1.2 Nvm Use Case: Temporary RAM Block**

**RoleBasedBswModuleEntryAssignment** valid roles:

• NvM\_RestoreBlockDefaults [0..1]

• ramBlock [1]

**RoleBasedDataTypeAssignment**

NvM\_00736], and [SWS\_NvM\_00737].

**ServiceNeeds kind [NvBlockNeeds](#page-232-0)**

• NvM\_ReadBlock [0..1]

• NvM\_WriteBlock [0..1]

• NvM\_EraseNvBlock [0..1]

• NvM\_SetDataIndex [0..1]

• NvM\_GetDataIndex [0..1]

• NvM\_GetErrorStatus [0..1]

• NvM\_InvalidateNvBlock [0..1]

• NvM\_SetBlockProtection [0..1]

• NvM\_SetRamBlockStatus [0..1]

• NvM\_SetBlockLockStatus [0..1]

N/A

rary RAM Block.

c*()*

• defaultValue [0 .. 1]

• NvM\_CancelJobs [0..1]

shall be set to defaultValue.

• defaultValue [0 .. 1]

• temporaryRamBlock [0 .. 1]

ists in the owning [BswServiceDependency](#page-226-0).c*()*

could only lead to potential inconsistencies.

**explicit synchronization** d

**RoleBasedDataTypeAssignment**

c*()*

**RoleBasedDataAssignment**

• NvM\_SingleBlockCallbackFunction [0..1]

[RoleBasedDataAssignment](#page-227-0) may be created that refers to a [ParameterDat](#page-109-1)[aPrototype](#page-109-1) in the role [usedParameterElement](#page-228-2). The value of the [Parame](#page-109-1)[terDataPrototype](#page-109-1) is then taken as the initial or default value for the NvBlock. In this case the value of the attribute [role](#page-228-4) of the [RoleBasedDataAssignment](#page-227-0)

This denotes the type of the temporary Ram Block. The type information can be

<span id="page-241-1"></span>**[constr\_4088] Existence of [RoleBasedDataTypeAssignment](#page-228-0).[role](#page-228-5) vs. [Role-](#page-227-0)[BasedDataAssignment](#page-227-0).[role](#page-228-4)** dThe usage of a [RoleBasedDataTypeAssignment](#page-228-0) with attribute [role](#page-228-5) set to the value temporaryRamBlock is only allowed if **no** [Role-](#page-227-0)[BasedDataAssignment](#page-227-0) defined with attribute [role](#page-228-4) set to value defaultValue ex-

The rationale for [\[constr\\_4088\]](#page-241-1) is that the existence of a [RoleBasedDataAssign](#page-227-0)[ment](#page-227-0) would already provide sufficient information for the intended purpose. The parallel existence of a [RoleBasedDataTypeAssignment](#page-228-0) is therefore fully redundant and

Scenario: a Basic Software Module is using some NV blocks where the RAM Block is synchronized by means of explicit synchronizatin using the mirror interfaces.

<span id="page-241-2"></span>**[TPS\_BSWMDT\_04118] Setup for Nvm Use Case: RAM Block synchronised with**

242 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

For every used [BswModuleEntry](#page-34-0) provided by the NvM it is necessary to create a [RoleBasedBswModuleEntryAssignment](#page-227-1) and set the value of the attribute [role](#page-227-3) of the [RoleBasedBswModuleEntryAssignment](#page-227-1) to the name of the used

• InitBlockCallbackFunction [0..1]

Therefore, the following roles are applicable:

used to calculate the NVRAM block. [\[constr\\_4088\]](#page-241-1) applies.

<span id="page-241-0"></span>**13.2.1.3 Nvm Use Case: RAM Block with explicit synchronization**

**RoleBasedBswModuleEntryAssignment** valid roles:

standardized [BswModuleEntry](#page-34-0). The following [BswModuleEntry](#page-34-0)s shall (i.e.

lower multiplicity > 0) or can (lower multiplicity = 0) be used in this context:

• NvM\_ReadBlock [0..1]

• NvM\_WriteBlock [0..1]

• NvM\_EraseNvBlock [0..1]

• NvM\_ReadPRAMBlock [0..1]

• NvM\_WritePRAMBlock [0..1]

• NvM\_SetDataIndex [0..1]

• NvM\_GetDataIndex [0..1]

• NvM\_GetErrorStatus [0..1]

• NvM\_CancelJobs [0..1]

shall be set to defaultValue.

• defaultValue [0 .. 1]

Therefore, the following roles are applicable:

**RoleBasedDataAssignment**

• NvM\_SetBlockProtection [0..1]

• NvM\_SetRamBlockStatus [0..1]

• NvM\_SetBlockLockStatus [0..1]

• InitBlockCallbackFunction [0..1]

• NvM\_ReadRamBlockFromNvm [1]

• NvM\_WriteRamBlockToNvm [1]

• NvM\_SingleBlockCallbackFunction [0..1]

[RoleBasedDataAssignment](#page-227-0) may be created that refers to a [ParameterDat](#page-109-1)[aPrototype](#page-109-1) in the role [usedParameterElement](#page-228-2). The value of the [Parame](#page-109-1)[terDataPrototype](#page-109-1) is then taken as the initial or default value for the NvBlock. In this case the value of the attribute [role](#page-228-4) of the [RoleBasedDataAssignment](#page-227-0)

243 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• NvM\_InvalidateNvBlock [0..1]

• NvM\_RestoreBlockDefaults [0..1]

• NvM\_RestorePRAMBlockDefaults [0..1]

This denotes the type of the internal data structure synchronized with NvMRead-RamBlockFromNvM and NvMWriteRamBlockToNvM interface. The type information can be used to calculate the NVRAM block size and minimum RAM Mir-

This chapter describes the usage of the specific diagnostic meta-classes derived from

The meta-class [FunctionInhibitionNeeds](#page-238-3) is used to define requirements in order

A [BswInternalBehavior](#page-67-0) may provide several [FunctionInhibitionNeeds](#page-238-3) elements, each defines the requirements related to one function inhibition ID (for the terms

**13.2.2.1.1 Function Inhibition Manager Service use Case: read function permis-**

<span id="page-243-2"></span>**[TPS\_BSWMDT\_04119] Setup for Function Inhibition Manager Service use Case:**

Scenario: a Basic Software Module reads the function permission from FiM in

244 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

order to enable or disable a functionality. In this case the following setup apply:

**RoleBasedDataTypeAssignment**

c*()*

ror size. [\[constr\\_4088\]](#page-241-1) applies.

<span id="page-243-0"></span>**13.2.2 Diagnostic Service Dependency**

<span id="page-243-1"></span>**13.2.2.1 Function Inhibition Needs**

**sion**

**read function permission** d

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

• temporaryRamBlock [0 .. 1]

[ServiceNeeds](#page-229-1) within a Basic Software Module.

to configure the Function Inhibition Manager.

**ServiceNeeds kind** [FunctionInhibitionNeeds](#page-238-3)

**RoleBasedBswModuleEntryAssignment** valid roles:

• FiM\_GetFunctionPermission [1]

related to the AUTOSAR Function Inhibition Manager, see [\[23\]](#page-11-5)).

**13.2.2.1.2 Function Inhibition Manager Service use Case: react on suppressed**

<span id="page-244-2"></span>**[TPS\_BSWMDT\_04167] Setup for Function Inhibition Manager Service use Case:**

Scenario: a Basic Software Module wants to react on suppressed or unavailable events and disable the permission to run for a FID. In this case, the following setup

Note: for variant coding [ClientServerInterface](#page-302-0), ControlFunctionAvailable is used to deactivate a certain functionality (e.g. to set the FID to not available).

The meta-classes [DiagnosticEventNeeds](#page-259-1) is used to define requirements in order

An [BswInternalBehavior](#page-67-0) may provide several [DiagnosticEventNeeds](#page-259-1) elements that each defines the requirements related to one diagnostic monitor. (For the

**13.2.2.2.1 Dem Service Use Case: diagnostic monitor, debouncing by Dem**

Scenario: a Basic Software Module implements a Diagnostic Monitor. The debouncing of the failure condition shall be configured and processed by the Dem. In this

<span id="page-244-1"></span>**[TPS\_BSWMDT\_04120] Dem Service Use Case: Basic Software Module im-**

245 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

terms related to the AUTOSAR Diagnostic Event Manager see [\[24\]](#page-11-6)).

**ServiceNeeds kind** [FunctionInhibitionAvailabilityNeeds](#page-312-1)

**RoleBasedBswModuleEntryAssignment** valid roles:

• FiM\_SetFunctionAvailable [1]

For more information please refer to [SWS\_Fim\_00106].

to configure the Diagnostic Event Manager Service.

**or unavailable events**

**read function permission** d

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

<span id="page-244-0"></span>**13.2.2.2 Diagnostic Event Needs**

case the following setup apply:

**plements a Diagnostic Monitor** d

**ServiceNeeds kind** [DiagnosticEventNeeds](#page-259-1)

**RoleBasedBswModuleEntryAssignment** valid roles:

applies:

N/A

N/A

c*()*

• Dem\_SetEventStatus [1]

• Dem\_GetEventStatus [0..1]

• Dem\_GetEventFailed [0..1]

• Dem\_GetEventTested [0..1]

• Dem\_GetDTCOfEvent [0..1]

• Dem\_SetEventDisabled [0..1]

• InitMonitorForEvent [0..1]

• DemClearEventAllowed [0..1]

**Hardware Shutdown**

**ServiceNeeds kind** [DiagnosticComponentNeeds](#page-306-0)

• DemTriggerOnComponentStatus [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

**plements a hardware shutdown** d

**RoleBasedDataAssignment**

**RepresentedPortGroups**

**RoleBasedPortAssignment** valid roles:

N/A

N/A

shutdown.

N/A

N/A

c*()*

c*()*

• DemTriggerOnEventStatus [0..1]

**13.2.2.2.2 Dem Service Use Case: Basic Software Module implements a**

Scenario: when a hardware component is detected as being defective, the Dem shall inform the Basic Software Module which is responsible for executing a hardware-

<span id="page-245-0"></span>**[TPS\_BSWMDT\_04139] Dem Service Use Case: Basic Software Module im-**

246 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• Dem\_ResetEventDebounceStatus [0..1]

**13.2.2.2.3 Dem Service Use Case: Basic Software Module checks whether**

Scenario: a Basic Software Module needs to check for the availability of the event in order to decide whether reporting of that event is cleared by the Dem. For this purpose the Basic Software Module exposes a [BswModuleEntry](#page-34-0) towards the Dem.

<span id="page-246-2"></span>**[TPS\_BSWMDT\_04173] Dem Service Use Case: Basic Software Module**

The meta-class [DiagnosticValueNeeds](#page-246-1) is used to define requirements in order to configure the Diagnostic Communication Manager Service as well as the Diagnostic Event Manager Service. The DcM and Dem can access local values via callback func-

The attribute [DiagnosticValueNeeds](#page-246-1).[diagnosticValueAccess](#page-247-0) of type [Diag](#page-247-1)[nosticValueAccessEnum](#page-247-1) allows for distinguishing between current values to read diagnostic information (readOnly) and data elements which are additionally classified

*Note* Specifies the general needs on the configuration of the Diagnostic Communication Manager (DCM)

conventions) are specified in the related software specifications (SWS).

5

247 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-246-1"></span>which are not related to a particular item (e.g. a PID). The main use case is the mapping of service ports

In the case of using a sender receiver communicated value, the related value shall be taken via assigned

In case of using a client/server communicated value, the related value shall be communicated via the port referenced by assignedPort. The details of this communication (e.g. appropriate naming

**an event is suppressed**

**checks whether an event is suppressed** d

**RoleBasedDataAssignment**

**RepresentedPortGroups**

as configurable (readWrite).

*Class* **DiagnosticValueNeeds**

**RoleBasedDataTypeAssignment**

N/A

N/A

N/A

c*()*

tions.

**ServiceNeeds kind** [DiagnosticEventInfoNeeds](#page-306-1)

**RoleBasedBswModuleEntryAssignment** valid roles:

• Dem\_GetEventAvailable [1]

<span id="page-246-0"></span>**13.2.2.3 Diagnostic Communication Needs**

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

Data in the role "signalBasedDiagnostics".

to the DCM which are not related to a particular item.

Needs is aggregated within a BswModuleDependency. This attribute represents the length of data (in bytes)

Needs is aggregated within a BswModuleDependency. This attribute controls whether the data can be read and written or whether it is to be handled read-only.

Needs is aggregated within a BswModuleDependency. This attribute controls whether the data length of the data

software-component to react synchronously on a request or whether it processes the request in background but still the DCM has to issue the call again to eventually obtain

provided for this particular PID signal.

0..1 attr This attribute is applicable only if the DiagnosticValue

0..1 attr This attribute controls whether interaction requires the

<span id="page-247-1"></span>the result of the request.

4

*Base ARObject*, *[DiagnosticCapabilityElement](#page-237-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[Service](#page-229-1)*

dataLength PositiveInteger 0..1 attr This attribute is applicable only if the DiagnosticValue

fixedLength Boolean 0..1 attr This attribute is applicable only if the DiagnosticValue

**Table 13.21: DiagnosticValueNeeds**

*Note* Defines the access of the configured diagnostic current values which will be used by the Dem or Dcm

readOnly The access to the data element is limited to read-only. This is typically used to read-out diagnostic

readWrite The value of the diagnostic data element is classified as configurable (read and write access is

writeOnly The access to the data element is limited to write-only. This supports the use case where the Dcm just writes data to the application software without the intention to read it back,

**Table 13.22: DiagnosticValueAccessEnum**

<span id="page-247-2"></span>5

248 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Note* This meta-class represents the ability to define the processing style of diagnostic requests.

is fixed.

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Attribute Type Mult. Kind Note*

[DiagnosticValueAccess](#page-247-1)

*Class* **DiagnosticValueNeeds**

*[Needs](#page-229-1)*

[Enum](#page-247-1)

<span id="page-247-3"></span>processingStyle [DiagnosticProcessing](#page-247-2) [StyleEnum](#page-247-2)

*Enumeration* **DiagnosticValueAccessEnum**

module.

possible).

*Enumeration* **DiagnosticProcessingStyleEnum**

*Aggregated by* [DiagnosticValueNeeds](#page-246-1)[.processingStyle](#page-247-3)

*Literal Description*

*Literal Description*

*Aggregated by* [DiagnosticValueNeeds](#page-246-1)[.diagnosticValueAccess](#page-247-0)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

information (e.g. current values). **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

<span id="page-247-0"></span>diagnosticValue Access

4

again to eventually obtain the result of the request or handle error code.

<span id="page-248-5"></span>The software-component is supposed to react synchronously on the request.

**Table 13.23: DiagnosticProcessingStyleEnum**

The meta-class [DiagnosticRoutineNeeds](#page-248-0) is used to define requirements to configure the Diagnostic Communication Manager Service. A Basic Software Module may provide [BswModuleEntry](#page-34-0)s (for example, "start", "stop", and "RequestResults"). The [BswModuleEntry](#page-34-0)s correspond to the diagnostic service RoutineControl for one routine identifier. The enumeration parameter [DiagnosticRoutineType-](#page-248-1)[Enum](#page-248-1) is used to define whether the diagnostic server or client is responsible for stop-

*Note* Specifies the general needs on the configuration of the Diagnostic Communication Manager (Dcm) which

**Table 13.24: DiagnosticRoutineNeeds**

asynchronous This indicates that the diagnostic server is not blocked while the diagnostic routine is running.

synchronous This indicates that the diagnostic routine blocks the diagnostic server in the ECU while the routine is

**Table 13.25: DiagnosticRoutineTypeEnum**

The meta-class [DiagnosticIoControlNeeds](#page-249-1) is used to define requirements to con-

249 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Base ARObject*, *[DiagnosticCapabilityElement](#page-237-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[Service](#page-229-1)*

<span id="page-248-0"></span>are not related to a particular item (e.g. a PID). The main use case is the mapping of service ports to the

<span id="page-248-1"></span>0..1 attr This denotes the type of diagnostic routine which is

implemented by the referenced server port.

<span id="page-248-3"></span>again to eventually obtain the result of the request.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note*

[DiagnosticRoutineType](#page-248-1)

*Aggregated by* [DiagnosticRoutineNeeds.](#page-248-0)[diagRoutineType](#page-248-2)

*Enumeration* **DiagnosticRoutineTypeEnum**

running.

Dcm which are not related to a particular item.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds *Note* This enumerator specifies the different types of diagnostic routines.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

figure the Diagnostic Communication Manager Service.

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

The software-component processes the request in background but still the Dcm has to issue the call

The software-component processes the request in background but still the Dcm has to issue the call

*Enumeration* **DiagnosticProcessingStyleEnum**

processingStyle Asynchronous

processingStyle AsynchronousWith

processingStyle Synchronous

ping the routine.

<span id="page-248-2"></span>diagRoutine Type

*Class* **DiagnosticRoutineNeeds**

*[Needs](#page-229-1)*

[Enum](#page-248-1)

*Literal Description*

<span id="page-248-4"></span>Error

access to the current value via signalBasedDiagnostics.

*Class* **DiagnosticIoControlNeeds**

*[Needs](#page-229-1)*

freezeCurrent StateSupported

resetToDefault Supported

shortTerm Adjustment Supported

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note*

*Class* **DiagnosticsCommunicationSecurityNeeds**

*Attribute Type Mult. Kind Note* – – – – –

*Class* **DiagnosticCommunicationManagerNeeds**

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note*

DiagnosticService RequestCallbackType

diagnostic services.

*[Needs](#page-229-1)*

*[Needs](#page-229-1)*

Enum

serviceRequest CallbackType

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

to the Dcm which are not related to a particular item.

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Note* Specifies the general needs on the configuration of the Diagnostic Communication Manager (DCM)

*Base ARObject*, *[DiagnosticCapabilityElement](#page-237-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[Service](#page-229-1)*

currentValue [DiagnosticValueNeeds](#page-246-1) 0..1 ref Reference to the DiagnosticValueNeeds indicating the

**Table 13.26: DiagnosticIoControlNeeds**

*Note* This meta-class represents the needs of a software-component to verify the access to security level via

**Table 13.27: DiagnosticsCommunicationSecurityNeeds**

*Note* Specifies the general needs on the configuration of the Diagnostic Communication Manager (Dcm) which

**Table 13.28: DiagnosticCommunicationManagerNeeds**

250 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

mapping of service ports to the Dcm which are not related to a particular item. *Base ARObject*, *[DiagnosticCapabilityElement](#page-237-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[Service](#page-229-1)*

are not related to a particular item (e.g. a PID or DiagnosticRoutineNeeds). The main use case is the

supplier.

0..1 attr This represents the ability to define whether the usage of

<span id="page-249-0"></span>PortInterface ServiceRequestNotification has the characteristics of being initiated by a manufacturer or by a

*Base ARObject*, *[DiagnosticCapabilityElement](#page-237-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[Service](#page-229-1)*

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

<span id="page-249-1"></span>which are not related to a particular item (e.g. a PID). The main use case is the mapping of service ports

<span id="page-249-3"></span>Boolean 0..1 attr This attribute determines, if the referenced port supports

Boolean 0..1 attr This represents a flag for the existence of the ResetTo

Boolean 0..1 attr This attribute determines, if the referenced port supports

temporary freezing of I/O value.

<span id="page-249-2"></span>provided by the diagnostic tester.

Default operation in the service interface.

temporarily setting of I/O value to a specific value

**13.2.2.3.1 Dcm Service Use Case: read/write current values by [BswModuleEn-](#page-34-0)**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-0)s to read/write

<span id="page-250-0"></span>**[TPS\_BSWMDT\_04121] Basic Software Module offers [BswModuleEntry](#page-34-0)s to**

**[try](#page-34-0)s**

current value via diagnostic services.

**read/write current value via diagnostic services** d

**RoleBasedBswModuleEntryAssignment** valid roles:

• Xxx\_ReadData [0..1] (1 in case read is supported)

• Xxx\_WriteData [0..1] (1 in case write is supported)

• Xxx\_ReadDataLength [0..1] (1 in case of variable length)

**13.2.2.3.2 Dcm Service Use Case: start/stop or request routine results**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-0)s to start/stop or

<span id="page-250-1"></span>**[TPS\_BSWMDT\_04122] Basic Software Module offers [BswModuleEntry](#page-34-0)s to**

251 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• Xxx\_ConditionCheckRead [0..1] ](1 in case the read condition is provided

**ServiceNeeds kind** [DiagnosticValueNeeds](#page-246-1)

by the BSW module)

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

request routines via diagnostic services.

• Xxx\_Start [1]

• Xxx\_Stop [0..1]

**start/stop or request routines via diagnostic services** d

**ServiceNeeds kind** [DiagnosticRoutineNeeds](#page-248-0)

• Xxx\_RequestResults [0..1]

• Xxx\_StartConfirmation [0..1]

• Xxx\_StopConfirmation [0..1]

• Xxx\_RequestResultsConfirmation [0..1]

**RoleBasedBswModuleEntryAssignment** valid roles:

N/A

N/A

c*()*

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

**13.2.2.3.3 Dcm Service Use Case: IO control**

trys to adjust the IO signal via diagnostic services.

**adjust the IO signal via diagnostic services** d

• Xxx\_ReadData [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

**Information**

tocol, session and security information.

N/A

N/A

c*()*

**ServiceNeeds kind** [DiagnosticIoControlNeeds](#page-249-1)

**RoleBasedBswModuleEntryAssignment** valid roles:

• Xxx\_ReturnControlToECU [0..1]

• Xxx\_FreezeCurrentState [0..1]

• Xxx\_ShortTermAdjustment [0..1]

**access protocol, session and security information** d

**RoleBasedBswModuleEntryAssignment** valid roles:

**ServiceNeeds kind** [DiagnosticCommunicationManagerNeeds](#page-249-0)

• Xxx\_ResetToDefault [0..1]

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-0)s BswModuleEn-

<span id="page-251-0"></span>**[TPS\_BSWMDT\_04123] Basic Software Module offers [BswModuleEntry](#page-34-0)s to**

**13.2.2.3.4 Dcm Service Use Case: Access to protocol, session and security**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-0)s to access pro-

<span id="page-251-1"></span>**[TPS\_BSWMDT\_04124] Basic Software Module offers [BswModuleEntry](#page-34-0)s to**

252 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

N/A

N/A

c*()*

• Dcm\_ResetToDefaultSession [0..1]

**13.2.2.3.5 Dcm Service Use Case: Seed / Key handling for security level access**

Scenario: a Basic Software Module offers [BswModuleEntry](#page-34-0)s for the Seed and Key handling for security level access and the optional security attempt counter han-

<span id="page-252-0"></span>**[TPS\_BSWMDT\_04125] Basic Software Module offers [BswModuleEntry](#page-34-0)s for the Seed adn Key handling for security level access and the optional security**

253 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**and the optional security attempt counter handling**

**ServiceNeeds kind** [DiagnosticsCommunicationSecurityNeeds](#page-249-2)

**RoleBasedBswModuleEntryAssignment** valid roles:

• Xxx\_GetSecurityAttemptCounter [0..1]

• Xxx\_SetSecurityAttemptCounter [0..1]

• Xxx\_CompareKey [1]

• Xxx\_GetSeed [1]

• Dcm\_GetSecurityLevel [0..1]

• Dcm\_GetSesCtrlTypel [0..1]

**RoleBasedDataAssignment**

**attempt counter handling** d

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

dling.

• Dcm\_GetActiveProtocol [0..1]

**13.2.2.3.6 Dcm Service Use Case: Upload and download of data**

**ServiceNeeds kind** [DiagnosticUploadDownloadNeeds](#page-253-1)

**RoleBasedBswModuleEntryAssignment** valid roles:

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note* – – – – –

• UploadDownloadServices [1]

**service component.** d

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

*[Needs](#page-229-1)*

<span id="page-253-0"></span>**13.2.2.4 OBD Service Needs**

trys to read value via OBD services.

**read value via OBD services** d

*Class* **DiagnosticUploadDownloadNeeds**

<span id="page-253-1"></span>diagnostic services.

N/A

N/A

c*()*

Scenario: a Basic Software Module implements the ability to accept data for upload and/or provide data for download. For this purpose the Basic Software Module provides a [BswModuleEntry](#page-34-0) that connects to the Dcm service component.

<span id="page-253-3"></span>**[TPS\_BSWMDT\_04172] Basic Software Module implements the ability to accept data for upload and/or provide data for download. For this purpose the Basic Software Module provides a [BswModuleEntry](#page-34-0) that connects to the Dcm**

*Note* This meta-class represents the ability to specify needs regarding upload and download by means of

*Base ARObject*, *[DiagnosticCapabilityElement](#page-237-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[Service](#page-229-1)*

**Table 13.29: DiagnosticUploadDownloadNeeds**

The meta-class [ObdPidServiceNeeds](#page-318-2) is used to define requirements to configure

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-0)s BswModuleEn-

<span id="page-253-2"></span>**[TPS\_BSWMDT\_04165] Basic Software Module offers [BswModuleEntry](#page-34-0)s to**

254 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

OBD Services in relation to a particular PID (parameter identifier).

**13.2.2.4.1 OBD Service Use Case: Read value via OBD services**

**ServiceNeeds kind** [ObdPidServiceNeeds](#page-318-2)

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

**RoleBasedBswModuleEntryAssignment** valid roles:

• Xxx\_ReadData [1] (1 in case read is supported)

OBD Services in relation to a given InfoType (OBD Service 09).

trys to read vehicle information via OBD services.

**read vehicle information via OBD services** d

**ServiceNeeds kind** [ObdInfoServiceNeeds](#page-318-1)

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

<span id="page-254-0"></span>**13.2.3 Watchdog Service Dependencies**

<span id="page-254-1"></span>**13.2.4 Watchdog Service use Case: Local Supervision**

N/A

N/A

c*()*

see [\[25\]](#page-11-7).

**RoleBasedBswModuleEntryAssignment** valid roles:

The meta-class [ObdInfoServiceNeeds](#page-318-1) is used to define requirements to configure

**13.2.2.4.2 OBD Service Use Case: Read vehicle information via OBD services**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-0)s BswModuleEn-

<span id="page-254-2"></span>**[TPS\_BSWMDT\_04166] Basic Software Module offers [BswModuleEntry](#page-34-0)s to**

• Xxx\_GetInfoTypeValueData [1] (1 in case read is supported)

The meta-class [SupervisedEntityNeeds](#page-235-0) is used to define requirements to configure the Watchdog Service. For the terms related to the AUTOSAR Watchdog Manager

255 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The service interaction with the *Watchdog Manager* consists of two aspects:

For each of the two aspects a separated [ServiceNeeds](#page-229-1) is defined. However, the [BswServiceDependency](#page-226-0)s that own these [ServiceNeeds](#page-229-1) are semantically bound

In other words, the usage of two kinds of [BswServiceDependency](#page-226-0) in concert creates a higher-level semantics. Of course, in order to express this higher-level semantics a

However, since the [BswServiceDependency](#page-226-0) represents a generic concept the actual reference needs to be implemented on the level of specific subclass of [Service-](#page-229-1)[Needs](#page-229-1), in this case the [SupervisedEntityNeeds](#page-235-0) and the [SupervisedEntity-](#page-255-0)

The former refers to the latter in order to express the relation of a supervised entity to

*Note* Specifies the abstract needs on the configuration of the Watchdog Manager to support a Checkpoint for a

**Table 13.30: SupervisedEntityCheckpointNeeds**

<span id="page-255-1"></span>**[TPS\_BSWMDT\_04129] Definition a Supervised Entity in a Basic Software**

For more information please refer to [SWS\_WdgM\_00333], and [SWS\_WdgM\_00335].

256 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

reference between the [BswServiceDependency](#page-226-0)s has to be available.

• supervised entity

and cannot be used independently of each other.

*Class* **SupervisedEntityCheckpointNeeds**

<span id="page-255-0"></span>Supervised Entity.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note* – – – – –

**ServiceNeeds kind** : [SupervisedEntityNeeds](#page-235-0)

• WdgM\_GetLocalStatus [0..1]

• WdgM\_LocalMode [0..1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

**RoleBasedBswModuleEntryAssignment** valid roles:

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1) Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

• checkpoint

[CheckpointNeeds](#page-255-0).

its checkpoints.

**Module** d

N/A

N/A

c*()*

Please note that an [BswInternalBehavior](#page-67-0) may provide several [SupervisedEn](#page-235-0)[tityNeeds](#page-235-0) elements where each defines the requirements in relation to one super-

<span id="page-256-1"></span>**[TPS\_BSWMDT\_04157] Definition of Checkpoints for a Supervised Entity in a**

For more information please refer to [SWS\_WdgM\_00333], and [SWS\_WdgM\_00335].

Please note that an [BswInternalBehavior](#page-67-0) may provide several [SupervisedEn](#page-255-0)[tityCheckpointNeeds](#page-255-0) elements where each defines the relation to one [Super-](#page-235-0)

<span id="page-256-0"></span>**13.2.5 Watchdog Service use Case: Control global supervision or get global**

Scenario: a Basic Software Module either controls the global operation of the watchdog manager or gets information about the current operations status requiring at

For instance the Basic Software Module sets the current mode of the Watchdog Manager according the operational state of the ECU or polls the global supervision

257 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**ServiceNeeds kind** : [SupervisedEntityCheckpointNeeds](#page-255-0)

**RoleBasedBswModuleEntryAssignment** valid roles:

• WdgM\_CheckpointReached [1]

vised entity.

N/A

N/A

[visedEntityNeeds](#page-235-0) .

c*()*

status.

**Basic Software Module** d

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

**supervision status**

least one of the following use cases:

In this case the following setup applies:

• Sets the current mode of Watchdog Manager

• Gets the current mode of the Watchdog Manager

• Gets the global supervision status of the Watchdog Manager

• Instructs the Watchdog Manager to cause a watchdog reset

• Identifier of the supervised entity that first reached the expired state

<span id="page-257-3"></span>**[TPS\_BSWMDT\_04158] Setup for a Basic Software Module which sets or gets**

The meta-class [EcuStateMgrUserNeeds](#page-236-2) is used to define the requirements to configure the ECU State Manager Service. There are actually two variants of AUTOSAR ECU management: flexible and fixed. An [BswInternalBehavior](#page-67-0) may provide several [EcuStateMgrUserNeeds](#page-236-2) elements where each defines the requirements from one "user" of the EcuM Service (for the terms related to the AUTOSAR ECU State

Scenario: a Basic Software Module wants to select a shutdown target. This cor-

<span id="page-257-2"></span>**[TPS\_BSWMDT\_04135] Basic Software Module wants to select a shutdown**

258 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Global Supervision Status** d

**ServiceNeeds kind** : [GlobalSupervisionNeeds](#page-312-2)

• WdgM\_GetGlobalStatus [0..1]

• WdgM\_GetLocalStatus [0..1]

• WdgM\_PerformReset [0..1]

<span id="page-257-0"></span>**13.2.6 ECU State Manager Service Needs**

<span id="page-257-1"></span>**13.2.6.1 EcuM Flex Use Case: select Shutdown Target**

**RoleBasedBswModuleEntryAssignment** valid roles:

• EcuM\_SelectShutdownTarget [1]

• EcuM\_GetShutdownTarget [1]

responds to the "select shutdown target" use case of the fix EcuM.

• WdgM\_GetFirstExpiredSEID [0..1]

**RoleBasedPortAssignment** valid roles:

• WdgM\_GetMode [0..1]

• WdgM\_SetMode [0..1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

In this case the following rules apply:

**target (flexible variant)** d

N/A

N/A

Manager see [\[26\]](#page-11-8)).

c*()*

• EcuM\_GetLastShutdownTarget [1]

• EcuM\_GetShutdownCause [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

In this case the following rules apply:

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

In this case the following rules apply:

N/A

N/A

**(flexible variant)** d

N/A

N/A

**(flexible variant)** d

c*()*

c*()*

• EcuM\_SelectShutdownCause [1]

<span id="page-258-0"></span>**13.2.6.2 EcuM Flex Use Case: select Boot Target**

**RoleBasedBswModuleEntryAssignment** valid roles:

• EcuM\_GetBootTarget [1]

• EcuM\_SelectBootTarget [1]

<span id="page-258-1"></span>**13.2.6.3 EcuM Flex Use Case: use Alarm Clock**

**RoleBasedBswModuleEntryAssignment** valid roles:

• EcuM\_SetRelWakeupAlarm [1]

• EcuM\_SetAbsWakeupAlarm [1]

Scenario: a Basic Software Module wants to use an alarm clock.

<span id="page-258-3"></span>**[TPS\_BSWMDT\_04137] Basic Software Module wants to use an alarm clock**

259 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Scenario: a Basic Software Module wants to select a boot target.

<span id="page-258-2"></span>**[TPS\_BSWMDT\_04136] Basic Software Module wants to select a boot target**

within the FiM which is used by the monitor before

used for inhibition of the diagnostic monitor. The FID might either inhibit the monitoring of a symptom or the

Identifier used for inhibition of the diagnostic monitor. Any of the FID inhibitions leads to an inhibition of the monitoring of a symptom or the reporting of detected

operations PrestoreFreezeFrame and ClearPrestored FreezeFrame of the service interface DiagnosticMonitor) this attribute indicates if the Event requires the data to be stored in non-volatile memory. TRUE = Dem shall store the prestored data in non-volatile memory, FALSE = Data

can be lost at shutdown (not stored in Nvm).

shall be added to the reporting of events.

0..1 aggr Specifies the abstract need on the Debounce Algorithm applied by the Diagnostic Event Manager.

reporting of detected faults.

• EcuM\_AbortWakeupAlarm [1]

<span id="page-259-0"></span>**13.3 Basic Software Production Errors**

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note*

the component or module which owns this element.

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

The meta-class [DiagnosticEventNeeds](#page-259-1) is used to specify production errors in a

*Note* Specifies the abstract needs on the configuration of the Diagnostic Event Manager for one diagnostic

*Base ARObject*, *[DiagnosticCapabilityElement](#page-237-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[Service](#page-229-1)*

deferringFid [FunctionInhibitionNeeds](#page-238-3) \* ref This reference contains the link to a function identifier

inhibitingFid [FunctionInhibitionNeeds](#page-238-3) 0..1 ref This represents the primary Function Inhibition Identifier

[FunctionInhibitionNeeds](#page-238-3) \* ref This represents the secondary Function Inhibition

faults.

Boolean 0..1 attr If the Event uses a prestored freeze-frame (using the

Boolean 0..1 attr This attribute defines whether additional monitor data

**Table 13.31: DiagnosticEventNeeds**

260 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-259-1"></span>event. Its shortName can be regarded as a symbol identifying the diagnostic event from the viewpoint of

delivering a result.

In case the diagnostic event specifies a production error, the shortName shall be the name of the

• EcuM\_SetClock [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

*Class* **DiagnosticEventNeeds**

production error.

[DiagEventDebounce](#page-260-0)

[Algorithm](#page-260-0)

*[Needs](#page-229-1)*

N/A

N/A

c*()*

BSWMD.

<span id="page-259-2"></span>diagEvent Debounce Algorithm

inhibiting SecondaryFid

prestored Freezeframe StoredInNvm

usesMonitor Data

*Class DiagEventDebounceAlgorithm* (abstract)

<span id="page-260-0"></span>by the particular monitor.

debouncing.

[Based](#page-261-1)

[Algorithm](#page-259-2)

*Class* **DiagEventDebounceCounterBased**

CounterBased.

[Algorithm](#page-259-2)

counterBased FdcThreshold StorageValue

<span id="page-260-3"></span>counterFailed Threshold

counter DecrementStep

counter IncrementStep

<span id="page-260-5"></span>counterJump Down

counterJump DownValue

<span id="page-260-4"></span>Size

<span id="page-260-2"></span>Size

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note*

used by the DEM for this diagnostic monitor.

*Attribute Type Mult. Kind Note* – – – – –

*Note* This class represents the ability to specify the pre-debounce algorithm which is selected and/or required

*Subclasses* [DiagEventDebounceCounterBased,](#page-260-1) [DiagEventDebounceMonitorInternal,](#page-261-0) [DiagEventDebounceTime](#page-261-1)

*Aggregated by* DiagnosticDebounceAlgorithmProps.debounceAlgorithm, [DiagnosticEventNeeds.](#page-259-1)[diagEventDebounce](#page-259-2)

<span id="page-260-1"></span>**Table 13.32: DiagEventDebounceAlgorithm**

*Note* This meta-class represents the ability to indicate that the counter-based debounce algorithm shall be

*Aggregated by* DiagnosticDebounceAlgorithmProps.debounceAlgorithm, [DiagnosticEventNeeds.](#page-259-1)[diagEventDebounce](#page-259-2)

*Base ARObject*, *[DiagEventDebounceAlgorithm](#page-260-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

This is related to set the ECUC choice container DemDebounceAlgorithmClass to DemDebounce

Integer 0..1 attr Threshold to allocate an event memory entry and to

Integer 0..1 attr This value shall be taken to decrement the internal

Integer 0..1 attr This value defines the event-specific limit that indicates

Integer 0..1 attr This value shall be taken to increment the internal

Boolean 0..1 attr This value activates or deactivates the counter

<span id="page-260-6"></span>Integer 0..1 attr This value represents the initial value of the internal

5

261 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

capture the Freeze Frame.

the "failed" counter status. **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

debounce counter if the counting direction changes from

debounce counter. **Stereotypes:** atpVariation

debounce counter. **Stereotypes:** atpVariation

jump-down behavior. **Stereotypes:** atpVariation

incrementing to decrementing. **Stereotypes:** atpVariation

This class inherits from Identifiable in order to allow further documentation of the expected or implemented debouncing and to use the category for the identification of the expected / implemented

4

counterJumpUp Boolean 0..1 attr This value activates or deactivates the counter jump-up

**Table 13.33: DiagEventDebounceCounterBased**

*Note* This meta-class represents the ability to indicate that the time-based pre-debounce algorithm shall be

*Aggregated by* DiagnosticDebounceAlgorithmProps.debounceAlgorithm, [DiagnosticEventNeeds.](#page-259-1)[diagEventDebounce](#page-259-2)

*Base ARObject*, *[DiagEventDebounceAlgorithm](#page-260-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

behavior.

<span id="page-261-2"></span>Integer 0..1 attr This value represents the initial value of the internal

Integer 0..1 attr This value defines the event-specific limit that indicates

This is related to set the EcuC choice container DemDebounceAlgorithmClass to DemDebounceTime

<span id="page-261-5"></span>[TimeValue](#page-343-2) 0..1 attr Threshold to allocate an event memory entry and to

[TimeValue](#page-343-2) 0..1 attr This value represents the event-specific delay indicating the "failed" status.

[TimeValue](#page-343-2) 0..1 attr This value represents the event-specific delay indicating

this diagnostic monitor. The SWC might implement an internal debouncing algorithm and report qualified

**Table 13.34: DiagEventDebounceTimeBased**

*Note* "This meta-class represents the ability to indicate that no Dem pre-debounce algorithm shall be used for

*Aggregated by* DiagnosticDebounceAlgorithmProps.debounceAlgorithm, [DiagnosticEventNeeds.](#page-259-1)[diagEventDebounce](#page-259-2)

**Table 13.35: DiagEventDebounceMonitorInternal**

262 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Base ARObject*, *[DiagEventDebounceAlgorithm](#page-260-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

capture the Freeze Frame. **Stereotypes:** atpVariation

**Stereotypes:** atpVariation

the "passed" status. **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

<span id="page-261-0"></span>**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

decrementing to incrementing. **Stereotypes:** atpVariation

the "passed" counter status. **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

<span id="page-261-1"></span>**Tags:**vh.latestBindingTime=preCompileTime

debounce counter if the counting direction changes from

*Class* **DiagEventDebounceCounterBased**

*Class* **DiagEventDebounceTimeBased**

Base.

[Algorithm](#page-259-2)

*Class* **DiagEventDebounceMonitorInternal**

[Algorithm](#page-259-2)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

(debounced) results to the Dem/DM.

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note*

used by the Dem for this diagnostic monitor.

counterJumpUp

<span id="page-261-4"></span>counterPassed Threshold

timeBasedFdc Threshold StorageValue

<span id="page-261-6"></span>timeFailed Threshold

<span id="page-261-7"></span>timePassed Threshold

<span id="page-261-3"></span>Value

<span id="page-262-0"></span>**[TPS\_BSWMDT\_04110] Declaration of production errors** dIf a BSW module reports diagnostic events to the module DEM (= Diagnostic Event Manager ,see [\[24\]](#page-11-6)), its [BswInternalBehavior](#page-67-0) shall contain for each kind of diagnostic event one [Ser-](#page-226-1)

This diagnostic event is further characterized by the element [ServiceDependency](#page-226-1)[.](#page-226-2) [serviceNeeds](#page-226-2) which shall be an instance of meta-class [DiagnosticEventNeeds](#page-259-1). If the diagnostic event describes a production error, its [DiagnosticEventNeeds](#page-259-1)[.](#page-313-0)

• **EXTENDED\_PRODUCTION\_ERROR** if it represents an extended production er-

Its [DiagnosticEventNeeds](#page-259-1).[shortName](#page-322-0) shall be equal to the error symbol defined in the AUTOSAR SWS of the respective module if the production error is standardized.c

Production errors and extended production errors are reported to the DEM via the Cfunction Dem\_SetEventStatus(). This scenario shall be specified in the following

<span id="page-262-1"></span>**[TPS\_BSWMDT\_04111] BswServiceDependency refers to Dem\_SetEventStatus()** dA [BswModuleEntry](#page-34-0) representing the signature of the C-function Dem\_SetEventStatus() shall be specified. According to the rules [\[TPS\\_BSWMDT\\_04008\]](#page-38-0) and [\[TPS\\_BSWMDT\\_04016\]](#page-50-1) defined earlier in this document, its [shortName](#page-322-0) shall have the value Dem\_SetEventStatus and the package

Each [BswServiceDependency](#page-226-0) representing a production error in a BSDWMD shall refer to this [BswModuleEntry](#page-34-0) via an aggregated [assignedEntryRole](#page-226-3) which has its [role](#page-227-3) attribute set to the value ReportErrorStatus.c*[\(RS\\_BSWMD\\_00045,](#page-17-12) [RS\\_-](#page-18-13)*

Note that in order to model the complete picture, the module in question should also

and one more [BswModuleCallPoint](#page-79-2)s representing the calls into Dem\_SetEventStatus(). This additional information is not mandatory to configure the DEM, but it can be used for documentation and call tree or timing analysis.

263 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

have a [BswModuleDescription](#page-28-3).[bswModuleDependency](#page-28-4).[expectedEntry](#page-29-2)[2](#page-262-2)

<span id="page-262-2"></span><sup>2</sup>This shall be modeled differently, if the call crosses partition boundaries, see [5.6.2](#page-55-0)

AUTOSAR\_Dem/BswModuleEntrys/Dem\_SetEventStatus

[viceDependency](#page-226-1) element in the role [serviceDependency](#page-70-2).

[category](#page-313-0) attribute shall have one of the following values:

*[\(RS\\_BSWMD\\_00045,](#page-17-12) [RS\\_BSWMD\\_00069\)](#page-18-13)*

ror.

way:

location in XML shall be:

*[BSWMD\\_00069\)](#page-18-13)*

ring to

AUTOSAR\_Dem/BswModuleEntrys/

• **PRODUCTION\_ERROR** if it represents a production error.

For further information on production error reporting refer to [\[27\]](#page-11-9).

AUTOSAR CP R22-11

refer-

If the diagnostic event is associated with a callback routine to be called by the DEM and implemented by the module in question, this shall also be modeled by a [BswMod](#page-34-0)[uleEntry](#page-34-0) which is referred as [BswServiceDependency](#page-226-0).[assignedEntryRole](#page-226-3). This holds namely for the standardized callback InitMonitorForEvent specified

<span id="page-263-1"></span>**[TPS\_BSWMDT\_04112] BswServiceDependency refers to InitMonitor-ForEvent** dIf a module implements the callback InitMonitorForEvent, a

The [BswServiceDependency](#page-226-0) representing this diagnostic event shall refer to this [BswModuleEntry](#page-34-0) via its [assignedEntry](#page-227-2) and its [assignedEntryRole](#page-226-3) shall have the value InitMonitorForEvent.c*[\(RS\\_BSWMD\\_00045,](#page-17-12) [RS\\_BSWMD\\_00069\)](#page-18-13)*

Note that in order to model the complete picture for such a callback, the module in question should also have a [BswModuleDescription](#page-28-3).[bswModuleDependency](#page-28-4)[.](#page-29-1)

signature and a [BswModuleEntity](#page-72-1) representing the implementation of the callback. This additional information is not mandatory to configure the DEM, but it can be used

The meta-class [ErrorTracerNeeds](#page-264-0) is used to define requirements in order to configure the Default Error Tracer and to implement the according transient fault handler.

**Figure 13.6: Modeling of [ErrorTracerNeeds](#page-264-0)**

<span id="page-263-3"></span>**[constr\_4092] Number of [ErrorTracerNeeds](#page-264-0) in [BswInternalBehavior](#page-67-0)** dA

This [ErrorTracerNeeds](#page-264-0) element provides the exhaustive list of all [tracedFail](#page-264-1)[ure](#page-264-1)s implemented in the BSW module. Each [tracedFailure](#page-264-1) relates to one ID. For

264 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswInternalBehavior shall provide at most one [ErrorTracerNeeds](#page-264-0) element.c*()*

<span id="page-263-2"></span><sup>3</sup>This shall be modeled differently, if the call crosses partition boundaries, see [5.6.2](#page-55-0)

--- 

+tracedFailure 0..\*

-

Identifiable

TracedFailure + id: PositiveInteger [0..1]

DevelopmentError RuntimeError

more suggestion see Specification of Default Error Tracer [\[28\]](#page-11-10).

referring to the [BswModuleEntry](#page-34-0) that describes the callback

 -

«atpVariation,atpSplitable»

• [shortName](#page-322-0) = Service name as defined in [SWS\_Dem\_00256]

in [SWS\_Dem\_00256]:

[implementedEntry](#page-29-1)[3](#page-263-2)

<span id="page-263-0"></span>**13.4 Error Tracer Needs**

[BswModuleEntry](#page-34-0) shall be defined with

for documentation and call tree or timing analysis.

AUTOSAR CP R22-11

ServiceNeeds ErrorTracerNeeds

**Stereotypes:** atpSplitable; atpVariation

Failure.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=tracedFailure.shortName, traced

**Tags:**

<span id="page-264-2"></span>**Table 13.36: ErrorTracerNeeds**

*Note* Specifies the ability to report a specific failure to the error tracer. The short name specifies the literal

id PositiveInteger 0..1 attr ID of detected failure used in reporting API as error or

<span id="page-264-3"></span>**Table 13.37: TracedFailure**

<span id="page-264-4"></span>**Table 13.38: DevelopmentError**

**Table 13.39: RuntimeError**

265 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

fault id.

<span id="page-264-0"></span>*Class* **ErrorTracerNeeds**

*Class TracedFailure* (abstract)

*Aggregated by* [ErrorTracerNeeds](#page-264-0)[.tracedFailure](#page-264-1)

*Aggregated by* [ErrorTracerNeeds](#page-264-0)[.tracedFailure](#page-264-1)

*Aggregated by* [ErrorTracerNeeds](#page-264-0)[.tracedFailure](#page-264-1)

*Class* **DevelopmentError**

*Class* **RuntimeError**

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds *Note* Specifies the need to report failures to the error tracer.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1) Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

<span id="page-264-1"></span>tracedFailure [TracedFailure](#page-264-2) \* aggr list of traced failures

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

applicable for the Default Error Tracer. *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Subclasses* [DevelopmentError,](#page-264-3) [RuntimeError,](#page-264-4) TransientFault

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds *Note* The reported failure is classified as development error.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Note* The reported failure is classified as runtime error.

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[TracedFailure](#page-264-2)*

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[TracedFailure](#page-264-2)*

<span id="page-265-0"></span>**13.4.1 Default Error Tracer Service use Case: report failure**

Tracer. In this case the following setup apply:

**RoleBasedBswModuleEntryAssignment** valid roles:

• Det\_ReportRuntimeError [0..1]

• Det\_ReportTransientFault [0..1]

**ServiceNeeds kind** [ErrorTracerNeeds](#page-264-0)

• Det\_ReportError [0..1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

<span id="page-265-1"></span>**13.5 Hardware Test Manager**

query the hardware test manager HtssM.

*Class* **HardwareTestNeeds**

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1) Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

N/A

N/A

c*()*

<span id="page-265-3"></span>**[TPS\_BSWMDT\_04152] Setup for Default Error Tracer Service use Case: report failure:** d Scenario: a Basic Software Module reports a failure to the Default Error

This meta-class represents the ability to indicate that a Basic Software Module is interested in the results of the hardware test and will establish a [BswModuleEntry](#page-34-0) to

Identifiable

HardwareTestNeeds

<span id="page-265-2"></span>**Figure 13.7: Modeling of [HardwareTestNeeds](#page-265-2)**

*Note* This meta-class represents the ability to indicate that a software-component is interested in the results of the hardware test and will establish a PortPrototype to query the hardware test manager.

**Table 13.40: HardwareTestNeeds**

266 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ServiceNeeds

<span id="page-266-0"></span>**13.5.1 HtssM Service Use Case: Query results of hardware tests**

sults of hardware tests conducted by the HtssM.

**ServiceNeeds kind** : [HardwareTestNeeds](#page-265-2)

• GetTestStatus [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

**RoleBasedBswModuleEntryAssignment** valid roles:

d

c*()*

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-0) to query the re-

<span id="page-266-1"></span>**[TPS\_BSWMDT\_04171] HtssM Service Use Case: Query results of hardware tests**

267 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[29\]](#page-11-11)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

268 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ates different views (class tables, list of constraints, diagrams, XML Schema etc.)

model represents aspects suitable to the intended use according to the

Strictly speaking, this is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is representable

The AUTOSAR XML description can consist of several files. Each individual file represents an AUTOSAR partial model and shall validate successfully against the

scribing AUTOSAR systems. The AUTOSAR meta-model is an UML representation of the AUTOSAR templates. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes, UML tags and OCL expressions (object constraint language) are used for defining specific semantics

converting information from other AUTOSAR XML files. Example: ECU Flattener

could say that the parameter values are Instances of the definitions. But in the meta model hierarchy of AUTOSAR, definitions are also instances of the meta model and therefore considered as a description. Examples for AUTOSAR definitions are: EcucParameterDef, PostBuildVariantCriterion, SwSys-

AUTOSAR tasks in the methodology. Depending on the supported tasks, an AUTOSAR tool can act as an authoring tool, a converter tool, a processor tool or

At a high level, an artifact is represented as a single conceptual file.

as a combination of those (see separate definitions).

XML Descriptions. Example: System Description Editor.

<span id="page-267-0"></span>**A Glossary**

temconst.

AUTOSAR XML schema.

on the AUTOSAR meta-model.

according to the AUTOSAR meta-model.

AUTOSAR methodology.

and constraints.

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

**Pattern in GST** This is an approach to simplify the definition of the meta model by ap-

269 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

plying a model transformation. This transformation creates an enhanced model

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

270 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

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

Properties are made variant by the atpVariation.

**Type** A type provides features that can appear in various roles of this type.

checking the consistency of profiles.

profiles.

instantiated.

E.g. list of referable constraints, meta-classes, meta-attributes or other reusable

of profiles for data exchange points. It e.g. provides support for the creation of profiles from scratch, modification of existing profiles or composition of existing

checking the compatibility of profiles for data exchange. Note that this compatibility check includes manual compatibility checks by engineers and automated

This is implemented by vh.LatestBindingtime at the related properties.

**Variation Definition Time** The variation definition time determines the step in the

**Variation Point** A variation point indicates that a property is subject to variation. Fur-

271 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

system context for the selection / setting of a concrete variant.

<span id="page-271-0"></span>**B Constraint and Specification History**

**R4.0.1**

**Number Heading**

N/A

<span id="page-271-2"></span>**B.1.1 Changed Constraints in R4.0.1**

<span id="page-271-3"></span>**B.1.2 Added Constraints in R4.0.1**

[\[constr\\_4013\]](#page-33-2) BSW service identifier

[\[constr\\_4019\]](#page-26-6) BSW module identifier

[\[constr\\_4029\]](#page-152-6) Measured stack usage [\[constr\\_4030\]](#page-155-5) Measured heap usage [\[constr\\_4031\]](#page-166-4) Analyzed execution time [\[constr\\_4032\]](#page-168-4) Measured execution time [\[constr\\_4033\]](#page-169-3) Simulated execution time

[\[constr\\_4014\]](#page-38-1) Call type and execution context [\[constr\\_4015\]](#page-80-2) [calledEntry](#page-80-0) constraints [\[constr\\_4016\]](#page-76-2) [BswCalledEntity](#page-76-1) constraints [\[constr\\_4017\]](#page-77-6) [BswSchedulableEntity](#page-77-3) constraints [\[constr\\_4018\]](#page-78-3) [BswInterruptEntity](#page-77-2) constraints

[\[constr\\_4020\]](#page-26-7) Categories of [BswModuleDescription](#page-28-3) [\[constr\\_4021\]](#page-41-2) Implementation policy of function pointer target[1](#page-271-4) [\[constr\\_4022\]](#page-75-5) [BswModuleEntry](#page-34-0) only uses the module's interface

[\[constr\\_4023\]](#page-92-4) External trigger shall belong to the interface [\[constr\\_4024\]](#page-94-2) Semantics of BSW mode switch event [\[constr\\_4025\]](#page-95-0) Modes used by BSW mode switch event

[\[constr\\_4034\]](#page-185-3) Target and context of MC emulation reference [constr\_4036] Entries linked to [BswModuleDescription](#page-28-3) [constr\_4037] Entries linked to [BswModuleDependency](#page-49-0)

[\[constr\\_4040\]](#page-117-1) Synchronized mode groups shall have same type [\[constr\\_4041\]](#page-117-2) Synchronized mode groups shall have same context [\[constr\\_4042\]](#page-117-3) Synchronized triggers shall have same context

[\[constr\\_4044\]](#page-183-2) Content of [McSwEmulationMethodSupport](#page-181-0)

[\[constr\\_4028\]](#page-149-3) Semantics of memory section type

[\[constr\\_4039\]](#page-116-0) Semantics of [SwcBswMapping](#page-112-1)

[\[constr\\_4043\]](#page-91-6) Period of [BswTimingEvent](#page-91-4)

1

[\[constr\\_4026\]](#page-95-1) Mode group used by BSW mode switch acknowledge event

[\[constr\\_4038\]](#page-48-2) [bswModuleDependency](#page-28-4) shall refer to a different module

[\[constr\\_4045\]](#page-126-2) [implementationConfigVariant](#page-308-1) of preconfigured configuration [\[constr\\_4046\]](#page-126-3) [implementationConfigVariant](#page-308-1) of recommended configuration

<span id="page-271-4"></span>this constraint was by mistake named **Bsw service identifier** in R4.0.1 and R4.0.2

**Table B.1: Added Constraints in R4.0.1**

272 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-271-1"></span>**B.1 Constraint History of this Document according to AUTOSAR**

<span id="page-272-1"></span>**B.2 Constraint History of this Document according to AUTOSAR**

**Table B.2: Added Constraints in R4.0.2**

<span id="page-272-5"></span>**B.3 Constraint History of this Document according to AUTOSAR**

<span id="page-272-0"></span>**B.1.3 Deleted Constraints**

**R4.0.2**

**Number Heading**

**R4.0.3**

<span id="page-272-2"></span>**B.2.1 Changed Constraints in R4.0.2**

<span id="page-272-3"></span>**B.2.2 Added Constraints in R4.0.2**

<span id="page-272-4"></span>**B.2.3 Deleted Constraints in R4.0.2**

<span id="page-272-6"></span>**B.3.1 Changed Constraints in R4.0.3**

<span id="page-272-7"></span>**B.3.2 Added Specification Items in R4.0.3**

[\[TPS\\_BSWMDT\\_04007\]](#page-32-2) [BswModuleEntry](#page-34-0)

[\[TPS\\_BSWMDT\\_04000\]](#page-23-2) BSW modules with AUTOSAR Interfaces

[\[TPS\\_BSWMDT\\_04002\]](#page-26-3) Usage of [BswModuleEntry](#page-34-0) [TPS\_BSWMDT\_04003] [BswModuleDependency](#page-49-0)

[\[TPS\\_BSWMDT\\_04001\]](#page-26-0) Attaching [SwComponentDocumentation](#page-330-0) to a BSWMD

273 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04004\]](#page-28-1) [BswModuleDescription](#page-28-3).[providedModeGroup](#page-30-0) [\[TPS\\_BSWMDT\\_04005\]](#page-28-2) [BswModuleDescription](#page-28-3).[releasedTrigger](#page-30-1) [\[TPS\\_BSWMDT\\_04006\]](#page-28-0) [BswModuleDescription](#page-28-3).[internalBehavior](#page-29-3)

**Number Heading**

[\[constr\\_4048\]](#page-125-4) Multiplicity of preconfigured values

[\[constr\\_4047\]](#page-125-3) Multiplicity of vendor specific configuration parameters

N/A

N/A

N/A

N/A

[SwServiceArg](#page-39-1).[swDataDefProps](#page-40-2).[implementationDataType](#page-332-0)

[SwServiceArg](#page-39-1).[swDataDefProps](#page-40-2).[swPointerTargetProps](#page-334-0)

[\[TPS\\_BSWMDT\\_04008\]](#page-38-0) C-symbol of [BswModuleEntry](#page-34-0) [\[TPS\\_BSWMDT\\_04009\]](#page-39-0) Usage of [SwServiceArg](#page-39-1)

[\[TPS\\_BSWMDT\\_04012\]](#page-42-0) [SwServiceArg](#page-39-1).[direction](#page-40-4) [\[TPS\\_BSWMDT\\_04014\]](#page-46-0) [ModeRequestTypeMap](#page-46-2) in BSW [\[TPS\\_BSWMDT\\_04015\]](#page-47-1) Usage of [Trigger](#page-47-2) in BSW

[\[TPS\\_BSWMDT\\_04019\]](#page-74-1) [BswModuleEntity](#page-72-1) attributes

[\[TPS\\_BSWMDT\\_04024\]](#page-92-2) External trigger event for BSW [\[TPS\\_BSWMDT\\_04025\]](#page-94-1) Mode switches and events in BSW

[\[TPS\\_BSWMDT\\_04021\]](#page-88-2) Usage of [BswEvent](#page-90-0)

[\[TPS\\_BSWMDT\\_04016\]](#page-50-1) Location of standardized [BswModuleEntry](#page-34-0)s [\[TPS\\_BSWMDT\\_04017\]](#page-50-2) Reference to standardized [BswModuleEntry](#page-34-0)-s

[\[TPS\\_BSWMDT\\_04018\]](#page-79-1) [BswDirectCallPoint](#page-80-1).[calledEntry](#page-80-0)

[\[TPS\\_BSWMDT\\_04020\]](#page-87-1) Usage of [BswSchedulerNamePrefix](#page-88-3)

[\[TPS\\_BSWMDT\\_04022\]](#page-91-1) Timing and background events for BSW [\[TPS\\_BSWMDT\\_04023\]](#page-92-1) Internal trigger and timing events for BSW

[\[TPS\\_BSWMDT\\_04029\]](#page-224-2) Usage of [BswServiceDependency](#page-226-0)

[\[TPS\\_BSWMDT\\_04031\]](#page-123-1) Instances of [BswImplementation](#page-122-0) [\[TPS\\_BSWMDT\\_04032\]](#page-124-0) [Implementation](#page-129-0).[hwElement](#page-129-1)

[\[TPS\\_BSWMDT\\_04040\]](#page-131-1) [Implementation](#page-129-0).[codeDescriptor](#page-129-3)

[\[TPS\\_BSWMDT\\_04042\]](#page-133-0) Usage of [DependencyOnArtifact](#page-133-1)

[\[TPS\\_BSWMDT\\_04048\]](#page-144-0) Scope of declared memory sections

[\[TPS\\_BSWMDT\\_04051\]](#page-162-2) [ExecutionTime](#page-161-0) references an ECU

[\[TPS\\_BSWMDT\\_04054\]](#page-164-1) [ExecutionTime](#page-161-0).[softwareContext](#page-162-5) [\[TPS\\_BSWMDT\\_04055\]](#page-165-2) [ExecutionTime](#page-161-0).[includedLibrary](#page-162-8)

[\[TPS\\_BSWMDT\\_04056\]](#page-173-0) Multiplicity of [McSupportData](#page-173-1) [\[TPS\\_BSWMDT\\_04057\]](#page-174-0) Self-contained MC support artifact

[\[TPS\\_BSWMDT\\_04045\]](#page-138-3) [Implementation](#page-129-0).[resourceConsumption](#page-130-5)

[\[TPS\\_BSWMDT\\_04049\]](#page-150-3) Usage of [MemorySection](#page-145-0).[executableEntity](#page-145-3)

[\[TPS\\_BSWMDT\\_04052\]](#page-162-3) [ExecutionTime](#page-161-0).[hardwareConfiguration](#page-162-4) [\[TPS\\_BSWMDT\\_04053\]](#page-163-1) [ExecutionTime](#page-161-0).[memorySectionLocation](#page-162-7)

[\[TPS\\_BSWMDT\\_04059\]](#page-179-0) Granularity of [McDataInstance](#page-178-0).[subElement](#page-179-1)s [\[TPS\\_BSWMDT\\_04060\]](#page-180-1) [McDataInstance](#page-178-0).[resultingProperties](#page-178-1) [\[TPS\\_BSWMDT\\_04061\]](#page-183-0) [McSwEmulationMethodSupport](#page-181-0).[category](#page-313-0)

[\[TPS\\_BSWMDT\\_04058\]](#page-174-1) [McSupportData](#page-173-1).[measurableSystemConstantValues](#page-173-2)

274 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04035\]](#page-126-1) Published parameter values

[\[TPS\\_BSWMDT\\_04041\]](#page-132-1) [DependencyOnArtifact](#page-133-1)

[\[TPS\\_BSWMDT\\_04046\]](#page-142-0) Memory section name [\[TPS\\_BSWMDT\\_04047\]](#page-142-1) Memory section prefix

[\[TPS\\_BSWMDT\\_04050\]](#page-160-2) [ExecutionTime](#page-161-0)

[\[TPS\\_BSWMDT\\_04043\]](#page-135-2) [Compiler](#page-135-3) [\[TPS\\_BSWMDT\\_04044\]](#page-135-5) [Linker](#page-136-3)

[\[TPS\\_BSWMDT\\_04030\]](#page-123-0) [BswImplementation](#page-122-0).[arReleaseVersion](#page-122-3)

[\[TPS\\_BSWMDT\\_04026\]](#page-107-1) Local BSW data without RTE or BSW Scheduler support [\[TPS\\_BSWMDT\\_04027\]](#page-108-0) Local BSW data accessed via BSW Scheduler API

[\[TPS\\_BSWMDT\\_04033\]](#page-125-1) Reference to vendor specific configuration parameters

[\[TPS\\_BSWMDT\\_04034\]](#page-125-2) Reference to predefined or recommended configuration values

[\[TPS\\_BSWMDT\\_04036\]](#page-126-0) Back-reference from [EcucModuleConfigurationValues](#page-307-1) [\[TPS\\_BSWMDT\\_04039\]](#page-130-2) Association of an [Implementation](#page-129-0) with a component or module

[\[TPS\\_BSWMDT\\_04028\]](#page-114-0) Determination of argument names for BSW functions called via ports

[\[TPS\\_BSWMDT\\_04010\]](#page-40-0)

[\[TPS\\_BSWMDT\\_04011\]](#page-40-1)

[\[TPS\\_BSWMDT\\_04062\]](#page-183-1) Upstream reference for emulation support

[\[TPS\\_BSWMDT\\_04067\]](#page-221-3) No relevant elements for ICS on Internal Behavior level [\[TPS\\_BSWMDT\\_04068\]](#page-221-2) Relevant elements for ICS on Implementation level

**Table B.3: Added Specification Items in 4.0.3**

[\[constr\\_4058\]](#page-117-4) Different mode groups in mapped BSWM and SWC shall have different names

[\[constr\\_4059\]](#page-46-3) Different mode groups referred by a BSWM shall have different names

[\[constr\\_4065\]](#page-93-6) Allowed values of [BswInternalTriggeringPoint](#page-93-0).[swImplPolicy](#page-93-3)

**Table B.4: Added Constraints in R4.0.3**

<span id="page-274-2"></span>**B.4 Constraint History of this Document according to AUTOSAR**

**Table B.5: Changed Specification Items in 4.1.1**

275 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[constr\\_4060\]](#page-47-5) Allowed values of [Trigger](#page-47-2).[swImplPolicy](#page-47-3) for BSW

[\[TPS\\_BSWMDT\\_04063\]](#page-212-2) BSW Interface Variation Points [\[TPS\\_BSWMDT\\_04064\]](#page-215-1) BSW Behavior Variation Points [\[TPS\\_BSWMDT\\_04065\]](#page-217-1) BSW Implementation Variation Points [\[TPS\\_BSWMDT\\_04066\]](#page-219-3) Relevant elements for ICS on Interface level

[\[TPS\\_BSWMDT\\_04069\]](#page-222-1) Configuration in ICS [\[TPS\\_BSWMDT\\_04070\]](#page-223-0) No variants in ICS

[\[constr\\_4051\]](#page-229-3) [RoleBasedDataAssignment](#page-227-0) in BSW [\[constr\\_4052\]](#page-42-5) [BswModuleEntry](#page-34-0) returnType direction [\[constr\\_4053\]](#page-42-6) [BswModuleEntry](#page-34-0) argument direction [\[constr\\_4054\]](#page-149-4) Unambiguous links to addressing method [\[constr\\_4056\]](#page-41-3) [BswModuleEntry](#page-34-0) with no [returnType](#page-34-1) [\[constr\\_4057\]](#page-41-4) [BswModuleEntry](#page-34-0) with no argument

[\[constr\\_4061\]](#page-185-4) Completeness of MC emulation reference [\[constr\\_4062\]](#page-179-6) Mandatory symbol for [McDataInstance](#page-178-0) root [\[constr\\_4063\]](#page-46-4) Restrictions of [ModeRequestTypeMap](#page-46-2) in BSW [\[constr\\_4064\]](#page-117-5) Synchronized triggers shall implement same policy

<span id="page-274-1"></span>**B.3.4 Deleted Constraints in R4.0.3**

<span id="page-274-3"></span>**B.4.1 Changed Specification Items in R4.1.1**

[\[TPS\\_BSWMDT\\_04021\]](#page-88-2) Usage of [BswEvent](#page-90-0)

[\[TPS\\_BSWMDT\\_04025\]](#page-94-1) Mode switches and events in BSW [\[TPS\\_BSWMDT\\_04057\]](#page-174-0) Self-contained MC support artifact [\[TPS\\_BSWMDT\\_04063\]](#page-212-2) BSW Interface Variation Points [\[TPS\\_BSWMDT\\_04064\]](#page-215-1) BSW Behavior Variation Points

**Number Heading**

N/A

**R4.1.1**

<span id="page-274-0"></span>**B.3.3 Added Constraints in R4.0.3**

**Number Heading**

<span id="page-275-0"></span>**B.4.2 Changed Constraints in R4.1.1**

[\[constr\\_4015\]](#page-80-2) [calledEntry](#page-80-0) constraints for direct calls

<span id="page-275-1"></span>**B.4.3 Added Specification Items in R4.1.1**

[\[TPS\\_BSWMDT\\_04072\]](#page-71-2) Executable entity in BSW [\[TPS\\_BSWMDT\\_04073\]](#page-84-1) Exclusive area in BSW

[\[TPS\\_BSWMDT\\_04078\]](#page-186-1) Semantics of [McFunction](#page-187-0) [\[TPS\\_BSWMDT\\_04079\]](#page-26-2) Usage of module [shortName](#page-322-0) [\[TPS\\_BSWMDT\\_04080\]](#page-149-0) Options for inline code sections [\[TPS\\_BSWMDT\\_04081\]](#page-87-2) [ExclusiveAreaNestingOrder](#page-86-0)

**Number Heading**

[\[TPS\\_BSWMDT\\_04076\]](#page-19-0) ECUC features

[\[constr\\_4022\]](#page-75-5) [BswModuleEntry](#page-34-0) only uses the module's interface

[\[TPS\\_BSWMDT\\_04071\]](#page-26-1) Usage of module identifier and category

[\[TPS\\_BSWMDT\\_04126\]](#page-18-0) General meta-model methodology

[\[TPS\\_BSWMDT\\_04077\]](#page-19-1) Timing requirements and guarantees

[tity](#page-72-1)

[gOrder](#page-86-0)

[fest](#page-136-2) [\[TPS\\_BSWMDT\\_04087\]](#page-188-0) Scope of [McFunctionDataRefSet](#page-188-2)s

[\[TPS\\_BSWMDT\\_04088\]](#page-188-1) Usage of [McFunction](#page-187-0) [\[TPS\\_BSWMDT\\_04089\]](#page-102-0) Access to activation reason

[\[TPS\\_BSWMDT\\_04074\]](#page-110-1) Synchronization of mode switches or triggers [\[TPS\\_BSWMDT\\_04075\]](#page-110-3) [RunnableEntity](#page-325-0) in BSW for RTE access

**Table B.6: Changed Constraints in R4.1.1**

[\[TPS\\_BSWMDT\\_04082\]](#page-87-3) Indicate that the locking behavior is fully described for [BswModuleEn-](#page-72-1)

[\[TPS\\_BSWMDT\\_04084\]](#page-87-5) Relation of [BswModuleCallPoint](#page-79-2) to [ExclusiveAreaNestin-](#page-86-0)

[\[TPS\\_BSWMDT\\_04086\]](#page-137-0) Artifacts referred in [Implementation](#page-129-0) and/or [BuildActionMani-](#page-136-2)

[\[TPS\\_BSWMDT\\_04083\]](#page-87-4) Locking behavior is not described for [BswModuleEntity](#page-72-1)-s

[\[TPS\\_BSWMDT\\_04085\]](#page-136-1) [Implementation](#page-129-0) refers to a [BuildActionManifest](#page-136-2)

[\[TPS\\_BSWMDT\\_04090\]](#page-212-3) Variation Points for [BswModuleEntry](#page-34-0) arguments [\[TPS\\_BSWMDT\\_04091\]](#page-42-1) Function signature containing the keyword **enum** in C

[\[TPS\\_BSWMDT\\_04094\]](#page-195-0) Details of [McDataInstance](#page-178-0) for rapid prototyping [\[TPS\\_BSWMDT\\_04095\]](#page-196-0) Relationships between [McDataInstance](#page-178-0)s

[\[TPS\\_BSWMDT\\_04096\]](#page-197-0) Split between different use cases of [McSupportData](#page-173-1) [\[TPS\\_BSWMDT\\_04097\]](#page-143-1) Assigning different header files per section prefix [\[TPS\\_BSWMDT\\_04098\]](#page-55-1) Declaration of [BswModuleClientServerEntry](#page-55-2)

[\[TPS\\_BSWMDT\\_04099\]](#page-56-0) Semantics of [BswModuleClientServerEntry](#page-55-2) attributes

[\[TPS\\_BSWMDT\\_04105\]](#page-82-0) Usage of [BswAsynchronousServerCallResultPoint](#page-82-2) [\[TPS\\_BSWMDT\\_04106\]](#page-84-2) [BswModuleEntity](#page-72-1) attributes for sender-receiver data exchange

276 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04092\]](#page-143-0) Provide memory mapping header file names [TPS\_BSWMDT\_04093] Memory classes for compiler abstraction

[\[TPS\\_BSWMDT\\_04100\]](#page-56-1) Different ways of referring [BswModuleEntry](#page-34-0) [\[TPS\\_BSWMDT\\_04101\]](#page-57-1) Declaration of [providedData](#page-29-5) and [requiredData](#page-30-3) [\[TPS\\_BSWMDT\\_04102\]](#page-81-1) Usage of [BswSynchronousServerCallPoint](#page-81-3)

[\[TPS\\_BSWMDT\\_04104\]](#page-81-2) Usage of [BswAsynchronousServerCallPoint](#page-82-1)

[\[TPS\\_BSWMDT\\_04103\]](#page-74-2) [BswModuleEntity](#page-72-1) reentrancy level

[\[TPS\\_BSWMDT\\_04107\]](#page-106-0) Data reception policy

**Number Heading**

[\[TPS\\_BSWMDT\\_04108\]](#page-118-0) [BswInternalBehavior](#page-67-0) containing [BswModuleEntity](#page-72-1)-s executed

[\[TPS\\_BSWMDT\\_04109\]](#page-119-0) [BswInternalBehavior](#page-67-0) for the same AUTOSAR Service provided

[\[TPS\\_BSWMDT\\_04114\]](#page-180-2) Use the hierarchical structuring of [McDataInstance](#page-178-0).[subElement](#page-179-1)s

**Table B.7: Added Specification Items in 4.1.1**

on different partitions

on different partitions

[\[TPS\\_BSWMDT\\_04115\]](#page-180-3) Use of indexing for array element of [subElement](#page-179-1)s

[\[constr\\_1275\]](#page-90-5) Applicability of reference [startsOnEvent](#page-90-2) for [BswScheduleEvent](#page-90-1)

[\[constr\\_4071\]](#page-116-1) Synchronized runnables and schedulable entities shall be consistent

[\[constr\\_4066\]](#page-94-3) [BswModeSwitchEvent](#page-96-0) and the definition of [ModeTransition](#page-45-2) [constr\_4067] Exclusive usage of data references in [McFunctionDataRefSet](#page-188-2)

[\[constr\\_4068\]](#page-189-0) Semantics of [McFunctionDataRefSet](#page-188-2).[flatMapEntry](#page-188-3) [\[constr\\_4069\]](#page-189-1) Semantics of [McFunctionDataRefSet](#page-188-2).[mcDataInstance](#page-188-4) [\[constr\\_4070\]](#page-103-2) Applicability of [BswModuleEntity](#page-72-1).[activationReason](#page-72-3)

[\[constr\\_4072\]](#page-144-1) Constraints of [SectionNamePrefix](#page-149-1).[implementedIn](#page-149-2) [\[constr\\_4073\]](#page-196-4) [McDataAccessDetails](#page-196-1) shall refer to one ECU Extract [\[constr\\_4074\]](#page-55-7) Compatibility of [BswModuleClientServerEntry](#page-55-2)-s [\[constr\\_4075\]](#page-57-4) Constraints for [providedData](#page-29-5) and [requiredData](#page-30-3) [\[constr\\_4076\]](#page-57-3) Constraints on [BswModuleEntry](#page-34-0) used for Client-Server [\[constr\\_4077\]](#page-75-2) Constraints for [BswModuleEntity](#page-72-1).[reentrancyLevel](#page-72-2) [\[constr\\_4078\]](#page-100-4) Consistent usage of [BswOperationInvokedEvent](#page-99-0) [\[constr\\_4079\]](#page-82-5) [calledEntry](#page-81-5) constraints for client-server calls

[\[constr\\_4081\]](#page-95-2) Mode group used by BSW mode manager error event

[\[constr\\_4084\]](#page-116-2) Consistency of references of [InternalBehavior](#page-66-0) [\[constr\\_4085\]](#page-116-3) Consistency of references of [InternalBehavior](#page-66-0)

[BswInternalBehavior](#page-67-0)

<span id="page-276-1"></span>**B.4.5 Deleted Specification Items in R4.1.1**

<span id="page-276-2"></span>**B.4.6 Deleted Constraints in R4.1.1**

N/A

N/A

[\[constr\\_1276\]](#page-90-6) Applicability of reference [startsOnEvent](#page-90-2) for [BswOperationInvokedEvent](#page-99-0)

[\[constr\\_4083\]](#page-120-1) [BswDistinguishedPartition](#page-120-0) shall be used only in the context of a particular

**Table B.8: Added Constraints in R4.1.1**

277 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04111\]](#page-262-1) BswServiceDependency refers to Dem\_SetEventStatus() [\[TPS\\_BSWMDT\\_04112\]](#page-263-1) BswServiceDependency refers to InitMonitorForEvent [\[TPS\\_BSWMDT\\_04113\]](#page-229-0) Rule for setting [RoleBasedPortAssignment](#page-323-2).[role](#page-323-3)

[\[TPS\\_BSWMDT\\_04110\]](#page-262-0) Declaration of production errors

<span id="page-276-0"></span>**B.4.4 Added Constraints in R4.1.1**

[\[constr\\_4080\]](#page-107-5) Existence of reception policy

**Number Heading**

<span id="page-277-0"></span>**B.5 Constraint History of this Document according to AUTOSAR**

[\[constr\\_4086\]](#page-37-6) invocation of [ExecutableEntity](#page-72-0)s by direct function call dependent from [BswExe-](#page-36-0)

[\[constr\\_4088\]](#page-241-1) Existence of [RoleBasedDataTypeAssignment](#page-228-0).[role](#page-228-5) vs. [RoleBasedDataAs-](#page-227-0)

**Table B.9: Added Constraints in R4.2.1**

[\[TPS\\_BSWMDT\\_04113\]](#page-229-0) Rule for setting [RoleBasedBswModuleEntryAssignment](#page-227-1).[role](#page-323-3)

**Table B.10: Changed Specification Items in 4.2.1**

[\[TPS\\_BSWMDT\\_04118\]](#page-241-2) Setup for Nvm Use Case: RAM Block synchronised with explicit syn-

[\[TPS\\_BSWMDT\\_04119\]](#page-243-2) Setup for Function Inhibition Manager Service use Case: read function

[\[TPS\\_BSWMDT\\_04121\]](#page-250-0) Basic Software Module offers [BswModuleEntry](#page-34-0)s to read/write current value via diagnostic services [\[TPS\\_BSWMDT\\_04122\]](#page-250-1) Basic Software Module offers [BswModuleEntry](#page-34-0)s to start/stop or request routines via diagnostic services [\[TPS\\_BSWMDT\\_04123\]](#page-251-0) Basic Software Module offers [BswModuleEntry](#page-34-0)s BswMod-

278 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

uleEntrys to adjust the IO signal via diagnostic services

[\[TPS\\_BSWMDT\\_04120\]](#page-244-1) Basic Software Module implements a Diagnostic Monitor

[\[TPS\\_BSWMDT\\_04116\]](#page-239-0) Setup for Nvm Use Case: Permanent RAM Block [\[TPS\\_BSWMDT\\_04117\]](#page-240-1) Setup for Nvm Use Case: Temporary RAM Block

chronisation

permission

**R4.2.1**

**Number Heading**

N/A

N/A

<span id="page-277-1"></span>**B.5.1 Changed Constraints in R4.2.1**

<span id="page-277-2"></span>**B.5.2 Added Constraints in R4.2.1**

[cutionContext](#page-36-0) [\[constr\\_4087\]](#page-41-1) Usage of category "MACRO"

[signment](#page-227-0).[role](#page-228-4)

<span id="page-277-4"></span>**B.5.4 Changed Specification Items in R4.2.1**

<span id="page-277-5"></span>**B.5.5 Added Specification Items in R4.2.1**

<span id="page-277-3"></span>**B.5.3 Deleted Constraints in R4.2.1**

**Number Heading**

**Number Heading**

[\[TPS\\_BSWMDT\\_04124\]](#page-251-1) Basic Software Module offers [BswModuleEntry](#page-34-0)s to access protocol, session and security information [\[TPS\\_BSWMDT\\_04125\]](#page-252-0) Basic Software Module offers [BswModuleEntry](#page-34-0)s for the Seed adn Key handling for security level access

**Table B.11: Added Specification Items in 4.2.1**

<span id="page-278-1"></span>**B.6 Constraint History of this Document according to AUTOSAR**

[\[TPS\\_BSWMDT\\_04118\]](#page-241-2) Setup for Nvm Use Case: RAM Block synchronised with explicit syn-

**Table B.12: Added Traceables in 4.2.2**

**Table B.13: Changed Traceables in 4.2.2**

[\[TPS\\_BSWMDT\\_04118\]](#page-241-2) Setup for Nvm Use Case: RAM Block synchronised with explicit syn-

279 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-278-0"></span>**B.5.6 Deleted Specification Items in R4.2.1**

N/A

**R4.2.2**

<span id="page-278-2"></span>**B.6.1 Added Traceables in 4.2.2**

**Id Heading** [\[TPS\\_BSWMDT\\_04076\]](#page-19-0) ECUC features

<span id="page-278-3"></span>**B.6.2 Changed Traceables in 4.2.2**

**Id Heading**

<span id="page-278-4"></span>**B.6.3 Deleted Traceables in 4.2.2**

**Id Heading**

[TPS\_BSWMDT\_GEN\_-

04076]

[\[TPS\\_BSWMDT\\_04077\]](#page-19-1) Timing requirements and guarantees

[\[TPS\\_BSWMDT\\_04126\]](#page-18-0) General meta-model methodology [\[TPS\\_BSWMDT\\_04127\]](#page-224-3) Callback header declarations

[\[TPS\\_BSWMDT\\_04116\]](#page-239-0) Setup for Nvm Use Case: Permanent RAM Block [\[TPS\\_BSWMDT\\_04117\]](#page-240-1) Setup for Nvm Use Case: Temporary RAM Block

[\[TPS\\_BSWMDT\\_04027\]](#page-108-0) Local BSW data accessed via BSW Scheduler API

[\[TPS\\_BSWMDT\\_04116\]](#page-239-0) Setup for Nvm Use Case: Permanent RAM Block [\[TPS\\_BSWMDT\\_04117\]](#page-240-1) Setup for Nvm Use Case: Temporary RAM Block

chronization

ECUC features

[TPS\_BSWMDT\_GEN] General meta-model methodology

[\[TPS\\_BSWMDT\\_04128\]](#page-108-1) BSW measurement data accessed via BSW Scheduler API

chronization

Timing requirements and guarantees

**Table B.14: Deleted Traceables in 4.2.2**

[\[constr\\_4089\]](#page-224-5) Association [callbackHeader](#page-132-5) is only applicable for BSW modules

[\[constr\\_4090\]](#page-225-1) The [callbackHeader](#page-132-5) reference has to be consistent with behavior reference

**Table B.15: Added Constraints in 4.2.2**

<span id="page-279-3"></span>**B.7 Constraint History of this Document according to AUTOSAR**

[\[TPS\\_BSWMDT\\_04129\]](#page-255-1) Definition a Supervised Entity in a Basic Software Module

[TPS\_BSWMDT\_04131] Basic Software Module reads the current ECU mode (fixed vari-

[TPS\_BSWMDT\_04132] Basic Software Module shall keep the ECU alive (fixed variant) [TPS\_BSWMDT\_04133] Basic Software Module wants to select a shutdown target (fixed

[TPS\_BSWMDT\_04134] Basic Software Module wants to select a boot target (fixed vari-

[\[TPS\\_BSWMDT\\_04135\]](#page-257-2) Basic Software Module wants to select a shutdown target (flexi-

[\[TPS\\_BSWMDT\\_04136\]](#page-258-2) Basic Software Module wants to select a boot target (flexible vari-

[\[TPS\\_BSWMDT\\_04137\]](#page-258-3) Basic Software Module wants to use an alarm clock (flexible vari-

[\[TPS\\_BSWMDT\\_04139\]](#page-245-0) Dem Use Case: Bsw Module implements a hardware shutdown

280 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[TPS\_BSWMDT\_GEN\_-

**Id Heading**

<span id="page-279-0"></span>**B.6.4 Added Constraints in 4.2.2**

<span id="page-279-1"></span>**B.6.5 Changed Constraints in 4.2.2**

<span id="page-279-2"></span>**B.6.6 Deleted Constraints in 4.2.2**

<span id="page-279-4"></span>**B.7.1 Added Traceables in 4.3.0**

**Id Heading**

[\[TPS\\_BSWMDT\\_04130\]](#page-27-0) Linkage of [BswModuleEntry](#page-34-0)

ant)

ant)

ant)

ant)

variant)

ble variant)

[\[TPS\\_BSWMDT\\_04138\]](#page-115-0) Determination of the [BswModuleEntry](#page-34-0) symbol

[\[TPS\\_BSWMDT\\_04140\]](#page-59-2) [AccessCount](#page-58-4).[value](#page-59-1) describes an intrinsic property [\[TPS\\_BSWMDT\\_04141\]](#page-60-1) The attribute [countProfile](#page-58-5) denotes the counting rules

04077]

none

none

**R4.3.0**

[\[TPS\\_BSWMDT\\_04142\]](#page-60-2) Standardized values of attribute [countProfile](#page-58-5)

[\[TPS\\_BSWMDT\\_04149\]](#page-62-3) Structuring according [ExecutableEntity](#page-72-0)s

[\[TPS\\_BSWMDT\\_04156\]](#page-33-0) Usage of [functionPrototypeEmitter](#page-34-8)

[role](#page-323-1)

module

[\[TPS\\_BSWMDT\\_04164\]](#page-206-0) Description of implicit communication buffers

[\[TPS\\_BSWMDT\\_04016\]](#page-50-1) Location of standardized [BswModuleEntry](#page-34-0)-s [\[TPS\\_BSWMDT\\_04017\]](#page-50-2) Reference to standardized [BswModuleEntry](#page-34-0)-s

[\[TPS\\_BSWMDT\\_04066\]](#page-219-3) Relevant elements for ICS on Interface level [\[TPS\\_BSWMDT\\_04087\]](#page-188-0) Scope of [McFunctionDataRefSet](#page-188-2)s

[\[TPS\\_BSWMDT\\_04100\]](#page-56-1) Different ways of referring [BswModuleEntry](#page-34-0)

[\[TPS\\_BSWMDT\\_04026\]](#page-107-1) Local BSW data without RTE or BSW Scheduler support

[\[TPS\\_BSWMDT\\_04111\]](#page-262-1) BswServiceDependency refers to Dem\_SetEventStatus()

281 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04002\]](#page-26-3) Provision of [BswModuleEntry](#page-34-0)

[\[TPS\\_BSWMDT\\_04025\]](#page-94-1) Mode switches and events in BSW

<span id="page-280-0"></span>**B.7.2 Changed Traceables in 4.3.0**

**Id Heading**

ware Module

pervision Status

[\[TPS\\_BSWMDT\\_04151\]](#page-63-0) Structuring according different [countProfile](#page-58-5) definitions [\[TPS\\_BSWMDT\\_04152\]](#page-265-3) Setup for Default Error Tracer Service use Case: report failure:

[\[TPS\\_BSWMDT\\_04154\]](#page-85-0) [ExclusiveArea](#page-84-3) is entered and exit by common set of API [\[TPS\\_BSWMDT\\_04155\]](#page-85-1) [ExclusiveArea](#page-84-3) is entered and exit by individual set of API

[\[TPS\\_BSWMDT\\_04150\]](#page-62-4) Structuring according Variants

[\[TPS\\_BSWMDT\\_04153\]](#page-26-4) Usage of [BswModuleEntry](#page-34-0)

[\[TPS\\_BSWMDT\\_04143\]](#page-61-0) [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES, Explicit Communication, single access [\[TPS\\_BSWMDT\\_04144\]](#page-61-1) [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES, Explicit Communication, multiple accesses [\[TPS\\_BSWMDT\\_04145\]](#page-61-2) [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES, Implicit

[\[TPS\\_BSWMDT\\_04146\]](#page-61-3) [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES, Implicit

[\[TPS\\_BSWMDT\\_04147\]](#page-62-1) [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES, Server

[\[TPS\\_BSWMDT\\_04148\]](#page-62-2) [countProfile](#page-58-5) DISTINGUISH\_SINGULAR\_ACCESSES, Server

[\[TPS\\_BSWMDT\\_04157\]](#page-256-1) Definition of Checkpoints for a Supervised Entity in a Basic Soft-

[\[TPS\\_BSWMDT\\_04158\]](#page-257-3) Setup for a Basic Software Module which sets or gets Global Su-

[\[TPS\\_BSWMDT\\_04159\]](#page-197-1) Standardized values of attribute [RoleBasedMcDataAssignment](#page-323-0)[.](#page-323-1)

[\[TPS\\_BSWMDT\\_04160\]](#page-200-0) [RptComponent](#page-200-1) represents a software component or basic software

[\[TPS\\_BSWMDT\\_04161\]](#page-201-0) [RptExecutableEntity](#page-201-1) represents a [ExecutableEntity](#page-72-0) with

[\[TPS\\_BSWMDT\\_04162\]](#page-202-0) [RptExecutableEntityEvent](#page-202-1) represents a [RTEEvent](#page-320-1) or [Bsw-](#page-90-0)[Event](#page-90-0) for with rapid prototyping support [\[TPS\\_BSWMDT\\_04163\]](#page-205-1) [RptExecutionContext](#page-206-1) represents a common environment for a set

**Table B.16: Added Traceables in 4.3.0**

[\[TPS\\_BSWMDT\\_04010\]](#page-40-0) [SwServiceArg](#page-39-1).[swDataDefProps](#page-40-2).[implementationDataType](#page-332-0) [\[TPS\\_BSWMDT\\_04011\]](#page-40-1) [SwServiceArg](#page-39-1).[swDataDefProps](#page-40-2).[swPointerTargetProps](#page-334-0)

of [RptExecutableEntity](#page-201-1)s or [McDataInstance](#page-178-0)s

rapid prototyping support

Communication and parameter accesses, single access

Communication and parameter accesses, multiple accesses

calls, issued Triggers, Mode Switch Notifications, single access

calls, issued Triggers, Mode Switch Notifications, multiple accesses

[\[TPS\\_BSWMDT\\_04120\]](#page-244-1) Basic Software Module implements a Diagnostic Monitor

[\[TPS\\_BSWMDT\\_04128\]](#page-108-1) BSW measurement data accessed via BSW Scheduler API

<span id="page-281-0"></span>**B.7.3 Deleted Traceables in 4.3.0**

**Id Heading**

<span id="page-281-1"></span>**B.7.4 Added Constraints in 4.3.0**

<span id="page-281-2"></span>**B.7.5 Changed Constraints in 4.3.0**

[\[constr\\_4015\]](#page-80-2) [calledEntry](#page-80-0) constraints for direct calls [\[constr\\_4020\]](#page-26-7) Categories of [BswModuleDescription](#page-28-3) [\[constr\\_4021\]](#page-41-2) Implementation policy of function pointer target [\[constr\\_4022\]](#page-75-5) [BswModuleEntity](#page-72-1) only uses the module's interface

[ecutionContext](#page-36-0)

<span id="page-281-3"></span>**B.7.6 Deleted Constraints in 4.3.0**

**Id Heading**

**Id Heading**

**Id Heading**

[TPS\_BSWMDT\_04037] BswDebugInfo

[TPS\_BSWMDT\_04003] [BswModuleDependency](#page-49-0)

[TPS\_BSWMDT\_04038] Data types for debug data

[\[constr\\_4091\]](#page-62-5) [AccessCount](#page-58-4).[value](#page-59-1) needs to be unambiguous

[\[constr\\_4094\]](#page-27-2) compatibility of [SwServiceArg](#page-39-1) in role [returnType](#page-34-1) [\[constr\\_4095\]](#page-27-3) Compatibility of [SwServiceArg](#page-39-1) in role [argument](#page-34-2)

[\[constr\\_4092\]](#page-263-3) Number of [ErrorTracerNeeds](#page-264-0) in [BswInternalBehavior](#page-67-0)

[\[constr\\_4096\]](#page-27-4) Matching [BswModuleEntry](#page-34-0)s should have compatible attributes [\[constr\\_4097\]](#page-86-1) Limitation on the number of [BswExclusiveAreaPolicy](#page-84-4)s

[\[constr\\_4093\]](#page-27-1) Entries linked to [BswModuleEntry](#page-34-0)s shall have compatible signature

[\[constr\\_4071\]](#page-116-1) Synchronized runnables and schedulable entities must be consistent

[\[constr\\_4077\]](#page-75-2) Constraints for [BswModuleEntity](#page-72-1).[reentrancyLevel](#page-72-2)

[\[constr\\_4079\]](#page-82-5) [calledEntry](#page-81-5) constraints for client-server calls

[constr\_4036] Entries linked to [BswModuleDescription](#page-28-3) [constr\_4037] Entries linked to [BswModuleDependency](#page-49-0)

[\[TPS\\_BSWMDT\\_04122\]](#page-250-1) Basic Software Module offers [BswModuleEntry](#page-34-0)s to start/stop or request routines via diagnostic services

**Table B.17: Changed Traceables in 4.3.0**

**Table B.18: Deleted Traceables in 4.3.0**

**Table B.19: Added Constraints in 4.3.0**

[\[constr\\_4086\]](#page-37-6) invocation of [ExecutableEntity](#page-72-0)s by direct function call dependent from [BswEx-](#page-36-0)

**Table B.20: Changed Constraints in 4.3.0**

282 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Basic Software Module offers [BswModuleEntry](#page-34-0)s to read value

Basic Software Module offers [BswModuleEntry](#page-34-0)s to read vehi-

Setup for Function Inhibition Manager Service use Case: read function

Basic Software Module offers [BswModuleEntry](#page-34-0)s for the Seed adn Key handling for security level access and the optional security

**Table B.21: Deleted Constraints in 4.3.0**

<span id="page-282-0"></span>**B.8 Constraint History of this Document according to AUTOSAR**

cle information via OBD services

attempt counter handling

**Table B.23: Changed Traceables in 4.3.1**

**Table B.24: Added Constraints in 4.3.1**

283 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Table B.22: Added Traceables in 4.3.1**

via OBD services

permission

[\[constr\\_4098\]](#page-100-5) No mode disabling for [BswOperationInvokedEvent](#page-99-0)

**R4.3.1**

[\[TPS\\_BSWMDT\\_04165\]](#page-253-2)

[\[TPS\\_BSWMDT\\_04166\]](#page-254-2)

[\[TPS\\_BSWMDT\\_04167\]](#page-244-2)

[\[TPS\\_BSWMDT\\_04125\]](#page-252-0)

none

<span id="page-282-1"></span>**B.8.1 Added Traceables in 4.3.1**

**Number Heading**

<span id="page-282-2"></span>**B.8.2 Changed Traceables in 4.3.1**

**Number Heading**

<span id="page-282-3"></span>**B.8.3 Deleted Traceables in 4.3.1**

<span id="page-282-4"></span>**B.8.4 Added Constraints in 4.3.1**

**Number Heading**

<span id="page-283-0"></span>**B.8.5 Changed Constraints in 4.3.1**

<span id="page-283-1"></span>**B.8.6 Deleted Constraints in 4.3.1**

<span id="page-283-3"></span>**B.9.1 Added Traceables in 4.4.0**

**Number Heading**

<span id="page-283-4"></span>**B.9.2 Changed Traceables in 4.4.0**

**Number Heading**

[\[TPS\\_BSWMDT\\_04168\]](#page-190-1) Semantics of [McGroup](#page-191-0)

[\[TPS\\_BSWMDT\\_04170\]](#page-193-0) Usage of [McGroup](#page-191-0)

[\[TPS\\_BSWMDT\\_04169\]](#page-192-0) Scope of [McGroupDataRefSet](#page-192-1)s

[\[TPS\\_BSWMDT\\_04032\]](#page-124-0) [Implementation](#page-129-0).[hwElement](#page-129-1)

<span id="page-283-2"></span>**B.9 Constraint History of this Document according to AUTOSAR**

[\[TPS\\_BSWMDT\\_04171\]](#page-266-1) HtssM Service Use Case: Query results of hardware tests

the Dcm service component.

**Table B.25: Added Traceables in 4.4.0**

**Table B.26: Changed Traceables in 4.4.0**

284 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Basic Software Module implements the ability to accept data for upload and/or provide data for download. For this purpose the Basic Software Module provides a [BswModuleEntry](#page-34-0) that connects to

none

none

**R4.4.0**

[\[TPS\\_BSWMDT\\_04172\]](#page-253-3)

[TPS\_BSWMDT\_04131] Basic Software Module reads the current ECU mode (fixed vari-

[TPS\_BSWMDT\_04132] Basic Software Module shall keep the ECU alive (fixed variant) [TPS\_BSWMDT\_04133] Basic Software Module wants to select a shutdown target (fixed

[TPS\_BSWMDT\_04134] Basic Software Module wants to select a boot target (fixed vari-

**Table B.27: Deleted Traceables in 4.4.0**

**Table B.28: Added Constraints in 4.4.0**

**Table B.29: Changed Constraints in 4.4.0**

**Table B.30: Deleted Constraints in 4.4.0**

285 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-284-0"></span>**B.9.3 Deleted Traceables in 4.4.0**

**Number Heading**

<span id="page-284-1"></span>**B.9.4 Added Constraints in 4.4.0**

[\[constr\\_4099\]](#page-123-3) Support of multiple instantiation

<span id="page-284-2"></span>**B.9.5 Changed Constraints in 4.4.0**

<span id="page-284-3"></span>**B.9.6 Deleted Constraints in 4.4.0**

**Number Heading**

**Number Heading**

**Number Heading**

ant)

variant)

ant)

[\[constr\\_4100\]](#page-123-4) Uniqueness of module implementation prefixes

[\[constr\\_4103\]](#page-143-3) Name convention for [SectionNamePrefix](#page-149-1)

[\[constr\\_4101\]](#page-193-1) Semantics of [McGroupDataRefSet](#page-192-1).[flatMapEntry](#page-192-4) [\[constr\\_4102\]](#page-193-2) Semantics of [McGroupDataRefSet](#page-192-1).[mcDataInstance](#page-192-5)

[\[constr\\_4104\]](#page-143-4) Referencing of [MemorySection](#page-145-0)s to [SectionNamePrefix](#page-149-1)

[\[constr\\_4068\]](#page-189-0) [McFunctionDataRefSet](#page-188-2).[flatMapEntry](#page-188-3)'s semantic [\[constr\\_4069\]](#page-189-1) [McFunctionDataRefSet](#page-188-2).[mcDataInstance](#page-188-4)'s semantic

[\[constr\\_4071\]](#page-116-1) Synchronized runnables and schedulable entities must be consistent

[constr\_4067] Exclusive usage of data references in [McFunctionDataRefSet](#page-188-2)

[BswInternalBehavior](#page-67-0) containing [BswModuleEntity](#page-72-1)-s executed

[BswInternalBehavior](#page-67-0) for the same AUTOSAR Service provided

Dem Service Use Case: Basic Software Module implements a

Dem Service Use Case: Basic Software Module implements a

[RptExecutionContext](#page-206-1) represents a common environment for a set

of [RptExecutableEntity](#page-201-1)s or [McDataInstance](#page-178-0)s

**Table B.31: Changed Traceables in 19-11**

**Table B.32: Added Constraints in 19-11**

286 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-285-0"></span>**B.10 Constraint History of this Document according to AUTOSAR**

**R19-11**

[\[TPS\\_BSWMDT\\_04108\]](#page-118-0)

[\[TPS\\_BSWMDT\\_04109\]](#page-119-0)

[\[TPS\\_BSWMDT\\_04120\]](#page-244-1)

[\[TPS\\_BSWMDT\\_04139\]](#page-245-0)

[\[TPS\\_BSWMDT\\_04163\]](#page-205-1)

none

<span id="page-285-3"></span>**B.10.3 Deleted Traceables in 19-11**

<span id="page-285-4"></span>**B.10.4 Added Constraints in 19-11**

[\[constr\\_4105\]](#page-104-5) Use of attribute task or cat2Isr

**Number Heading**

none

<span id="page-285-1"></span>**B.10.1 Added Traceables in 19-11**

<span id="page-285-2"></span>**B.10.2 Changed Traceables in 19-11**

[\[TPS\\_BSWMDT\\_04021\]](#page-88-2) Usage of [BswEvent](#page-90-0)

[\[TPS\\_BSWMDT\\_04000\]](#page-23-2) BSW modules with AUTOSAR Interfaces

[\[TPS\\_BSWMDT\\_04074\]](#page-110-1) Synchronization of mode switches or triggers [\[TPS\\_BSWMDT\\_04098\]](#page-55-1) Declaration of [BswModuleClientServerEntry](#page-55-2) [\[TPS\\_BSWMDT\\_04101\]](#page-57-1) Declaration of [providedData](#page-29-5) and [requiredData](#page-30-3)

on different partitions

on different partitions

Diagnostic Monitor

hardware shutdown

[\[TPS\\_BSWMDT\\_04057\]](#page-174-0) Self-contained MC support artifact

[\[TPS\\_BSWMDT\\_04169\]](#page-192-0) Scope of [McGroupDataRefSet](#page-192-1)s

[\[TPS\\_BSWMDT\\_04013\]](#page-43-1) Usage of [BswModuleDescription](#page-28-3).[providedModeGroup](#page-30-0)

**Number Heading**

<span id="page-286-0"></span>**B.10.5 Changed Constraints in 19-11**

[\[constr\\_4015\]](#page-80-2) [calledEntry](#page-80-0) constraints for direct calls

[\[constr\\_4017\]](#page-77-6) [BswSchedulableEntity](#page-77-3) constraints [\[constr\\_4018\]](#page-78-3) [BswInterruptEntity](#page-77-2) constraints

[\[constr\\_4023\]](#page-92-4) External trigger shall belong to the interface [\[constr\\_4025\]](#page-95-0) Modes used by BSW mode switch event

[\[constr\\_4034\]](#page-185-3) Target and context of MC emulation reference

[\[constr\\_4040\]](#page-117-1) Synchronized mode groups shall have same type [\[constr\\_4041\]](#page-117-2) Synchronized mode groups shall have same context

[\[constr\\_4042\]](#page-117-3) Synchronized triggers shall have same context [\[constr\\_4044\]](#page-183-2) Content of [McSwEmulationMethodSupport](#page-181-0)

[\[constr\\_4052\]](#page-42-5) [BswModuleEntry](#page-34-0) returnType direction [\[constr\\_4053\]](#page-42-6) [BswModuleEntry](#page-34-0) argument direction [\[constr\\_4054\]](#page-149-4) Unambiguous links to addressing method

[\[constr\\_4061\]](#page-185-4) Completeness of MC emulation reference [\[constr\\_4062\]](#page-179-6) Mandatory symbol for [McDataInstance](#page-178-0) root [\[constr\\_4064\]](#page-117-5) Synchronized triggers shall implement same policy

[\[constr\\_4028\]](#page-149-3) Semantics of memory section type

[\[constr\\_4022\]](#page-75-5) [BswModuleEntity](#page-72-1) only uses the module's interface

[\[constr\\_4026\]](#page-95-1) Mode group used by BSW mode switch acknowledge event

[\[constr\\_4038\]](#page-48-2) [bswModuleDependency](#page-28-4) shall refer to a different module

[\[constr\\_4058\]](#page-117-4) Different mode groups in mapped BSWM and SWC shall have different names

5

287 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[constr\\_4059\]](#page-46-3) Different mode groups referred by a BSWM shall have different names

[\[constr\\_4071\]](#page-116-1) Synchronized runnables and schedulable entities shall be consistent

[\[constr\\_4072\]](#page-144-1) Constraints of [SectionNamePrefix](#page-149-1).[implementedIn](#page-149-2) [\[constr\\_4073\]](#page-196-4) [McDataAccessDetails](#page-196-1) shall refer to one ECU Extract [\[constr\\_4076\]](#page-57-3) Constraints on [BswModuleEntry](#page-34-0) used for Client-Server

[\[constr\\_4079\]](#page-82-5) [calledEntry](#page-81-5) constraints for client-server calls

[\[constr\\_4080\]](#page-107-5) Existence of reception policy

[\[constr\\_4016\]](#page-76-2) [BswCalledEntity](#page-76-1) constraints

[\[constr\\_4013\]](#page-33-2) BSW service identifier

[\[constr\\_4019\]](#page-26-6) BSW module identifier

[\[constr\\_4029\]](#page-152-6) Measured stack usage [\[constr\\_4030\]](#page-155-5) Measured heap usage [\[constr\\_4031\]](#page-166-4) Analyzed execution time [\[constr\\_4032\]](#page-168-4) Measured execution time [\[constr\\_4033\]](#page-169-3) Simulated execution time

**Number Heading**

4

**Table B.33: Changed Constraints in 19-11**

<span id="page-287-1"></span>**B.11 Constraint History of this Document according to AUTOSAR**

**Table B.34: Added Traceables in R20-11**

**Table B.35: Changed Traceables in R20-11**

288 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

an event is suppressed

Dem Service Use Case: Basic Software Module checks whether

[\[constr\\_4081\]](#page-95-2) Mode group used by BSW mode manager error event

**Number Heading**

**R20-11**

[\[TPS\\_BSWMDT\\_04173\]](#page-246-2)

none

none

<span id="page-287-0"></span>**B.10.6 Deleted Constraints in 19-11**

<span id="page-287-2"></span>**B.11.1 Added Traceables in R20-11**

**Number Heading**

<span id="page-287-3"></span>**B.11.2 Changed Traceables in R20-11**

**Number Heading**

<span id="page-287-4"></span>**B.11.3 Deleted Traceables in R20-11**

[\[TPS\\_BSWMDT\\_04174\]](#page-174-2) Association to [FlatMap](#page-311-0) [\[TPS\\_BSWMDT\\_04175\]](#page-174-3) Support software emulation

[\[TPS\\_BSWMDT\\_04176\]](#page-174-4) Self-contained MC support artifact [\[TPS\\_BSWMDT\\_04177\]](#page-174-5) Support of functional modeling [\[TPS\\_BSWMDT\\_04178\]](#page-174-6) Support of rapid prototyping

[\[TPS\\_BSWMDT\\_04057\]](#page-174-0) Self-contained MC support artifact

<span id="page-288-0"></span>**B.11.4 Added Constraints in R20-11**

<span id="page-288-1"></span>**B.11.5 Changed Constraints in R20-11**

<span id="page-288-2"></span>**B.11.6 Deleted Constraints in R20-11**

<span id="page-288-4"></span>**B.12.1 Added Traceables in R21-11**

<span id="page-288-5"></span>**B.12.2 Changed Traceables in R21-11**

**Number Heading**

[\[TPS\\_BSWMDT\\_-](#page-108-0)

[\[TPS\\_BSWMDT\\_-](#page-114-0)

[\[TPS\\_BSWMDT\\_-](#page-150-3)

[\[TPS\\_BSWMDT\\_-](#page-143-0)

[\[TPS\\_BSWMDT\\_-](#page-74-2)

[\[TPS\\_BSWMDT\\_-](#page-262-0)

[04027\]](#page-108-0)

[04028\]](#page-114-0)

[04049\]](#page-150-3)

[04092\]](#page-143-0)

[04103\]](#page-74-2)

[04110\]](#page-262-0)

**R21-11**

[\[constr\\_4071\]](#page-116-1) Synchronized runnables and schedulable entities shall be consistent **Table B.36: Changed Constraints in R20-11**

<span id="page-288-3"></span>**B.12 Constraint History of this Document according to AUTOSAR**

Local BSW data accessed via BSW Scheduler API

Usage of [MemorySection](#page-145-0).[executableEntity](#page-145-3)

5

289 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Provide memory mapping header file names

[BswModuleEntity](#page-72-1) reentrancy level

Declaration of production errors

Determination of argument names for BSW functions called via ports

**Number Heading**

none

none

none

4

BswServiceDependency refers to Dem\_SetEventStatus()

BswServiceDependency refers to InitMonitorForEvent

BSW measurement data accessed via BSW Scheduler API

**Table B.37: Changed Traceables in R21-11**

**Table B.38: Deleted Traceables in R21-11**

event is suppressed

04093] Memory classes for compiler abstraction

Dem Service Use Case: Basic Software Module checks whether an

**Number Heading**

<span id="page-289-0"></span>**B.12.3 Deleted Traceables in R21-11**

<span id="page-289-1"></span>**B.12.4 Added Constraints in R21-11**

<span id="page-289-2"></span>**B.12.5 Changed Constraints in R21-11**

[\[constr\\_4014\]](#page-38-1) Call type and execution context

[\[constr\\_4028\]](#page-149-3) Semantics of memory section type [\[constr\\_4051\]](#page-229-3) [RoleBasedDataAssignment](#page-227-0) in BSW [\[constr\\_4054\]](#page-149-4) Unambiguous links to addressing method

[\[constr\\_4015\]](#page-80-2) [calledEntry](#page-80-0) constraints for direct calls

[\[constr\\_4022\]](#page-75-5) [BswModuleEntity](#page-72-1) only uses the module's interface

[\[constr\\_4068\]](#page-189-0) [McFunctionDataRefSet](#page-188-2).[flatMapEntry](#page-188-3)'s semantic [\[constr\\_4073\]](#page-196-4) [McDataAccessDetails](#page-196-1) shall refer to one ECU Extract [\[constr\\_4074\]](#page-55-7) Compatibility of [BswModuleClientServerEntry](#page-55-2)-s

[\[constr\\_4066\]](#page-94-3) [BswModeSwitchEvent](#page-96-0) and the definition of [ModeTransition](#page-45-2)

5

290 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Number Heading**

**Number Heading**

[\[TPS\\_BSWMDT\\_-](#page-262-1)

[\[TPS\\_BSWMDT\\_-](#page-263-1)

[\[TPS\\_BSWMDT\\_-](#page-108-1)

[\[TPS\\_BSWMDT\\_-](#page-246-2)

[TPS\_BSWMDT\_-

none

[04111\]](#page-262-1)

[04112\]](#page-263-1)

[04128\]](#page-108-1)

[04173\]](#page-246-2)

4

invocation of [ExecutableEntity](#page-72-0)s by direct function call dependent from

**Table B.39: Changed Constraints in R21-11**

<span id="page-290-1"></span>**B.13 Constraint History of this Document according to AUTOSAR**

291 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[constr\\_4075\]](#page-57-4) Constraints for [providedData](#page-29-5) and [requiredData](#page-30-3) [\[constr\\_4076\]](#page-57-3) Constraints on [BswModuleEntry](#page-34-0) used for Client-Server [\[constr\\_4077\]](#page-75-2) Constraints for [BswModuleEntity](#page-72-1).[reentrancyLevel](#page-72-2) [\[constr\\_4078\]](#page-100-4) Consistent usage of [BswOperationInvokedEvent](#page-99-0)

[\[constr\\_4079\]](#page-82-5) [calledEntry](#page-81-5) constraints for client-server calls [\[constr\\_4084\]](#page-116-2) Consistency of references of [InternalBehavior](#page-66-0)

[BswExecutionContext](#page-36-0)

[\[constr\\_4105\]](#page-104-5) Use of attribute task or cat2Isr

<span id="page-290-0"></span>**B.12.6 Deleted Constraints in R21-11**

<span id="page-290-2"></span>**B.13.1 Added Traceables in R22-11**

<span id="page-290-3"></span>**B.13.2 Changed Traceables in R22-11**

<span id="page-290-4"></span>**B.13.3 Deleted Traceables in R22-11**

**R22-11**

[\[constr\\_4101\]](#page-193-1) Semantics of [McGroupDataRefSet](#page-192-1).[flatMapEntry](#page-192-4)

**Number Heading**

[\[constr\\_4086\]](#page-37-6)

none

none

none

none

<span id="page-291-0"></span>**B.13.4 Added Constraints in R22-11**

[\[constr\\_4107\]](#page-39-5) [swImplPolicy](#page-333-0) for [SwServiceArg](#page-39-1)

[assignedEntry](#page-227-2)

[encapsulatedEntry](#page-55-3)

[\[constr\\_10271\]](#page-59-3) Existence of attribute [AccessCount](#page-58-4).[value](#page-59-1)

[calledEntry](#page-81-5)

[calledEntry](#page-82-3)

[exclusiveArea](#page-85-3)

[eventSource](#page-93-4)

[trigger](#page-93-5)

[\[constr\\_4106\]](#page-39-4) Restriction for the value of [SwServiceArg](#page-39-1).[swImplPolicy](#page-333-0)

[\[constr\\_4108\]](#page-39-6) Restriction regarding the value of [SwServiceArg](#page-39-1).[category](#page-313-0) [\[constr\\_10257\]](#page-227-4) Existence of attribute [BswServiceDependency](#page-226-0).[serviceNeeds](#page-226-2)

[\[constr\\_10261\]](#page-35-4) Existence of attribute [BswModuleEntry](#page-34-0).[executionContext](#page-34-4)

[\[constr\\_10264\]](#page-35-7) Existence of attribute [BswModuleEntry](#page-34-0).[swServiceImplPolicy](#page-35-1)

[\[constr\\_10267\]](#page-53-7) Existence of reference in the role [BswEntryRelationship](#page-53-0).[from](#page-53-1) [\[constr\\_10268\]](#page-53-8) Existence of reference in the role [BswEntryRelationship](#page-53-0).[to](#page-53-2)

[\[constr\\_10265\]](#page-53-5) Existence of attribute [BswEntryRelationshipSet](#page-52-1).[bswEntryRelationship](#page-52-2) [\[constr\\_10266\]](#page-53-6) Existence of attribute [BswEntryRelationship](#page-53-0).[bswEntryRelationshipType](#page-53-4)

[\[constr\\_10272\]](#page-74-4) Existence of the reference in the role [BswModuleEntity](#page-72-1).[implementedEntry](#page-73-0)

[\[constr\\_10275\]](#page-80-3) Existence of the reference in the role [BswDirectCallPoint](#page-80-1).[calledEntry](#page-80-0)

[\[constr\\_10279\]](#page-84-6) Existence of the reference in the role [BswVariableAccess](#page-83-1).[accessedVariable](#page-83-2)

5

292 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Existence of the reference in the role [BswExclusiveAreaPolicy](#page-84-4)[.](#page-85-3)

[\[constr\\_10273\]](#page-77-7) Existence of attribute [BswInterruptEntity](#page-77-2).[interruptCategory](#page-77-4) [\[constr\\_10274\]](#page-78-4) Existence of attribute [BswInterruptEntity](#page-77-2).[interruptSource](#page-77-5)

[BswAsynchronousServerCallResultPoint](#page-82-2)[.](#page-82-4)

Existence of the reference in the role [BswModuleClientServerEntry](#page-55-2)[.](#page-55-3)

Existence of the reference in the role [BswSynchronousServerCallPoint](#page-81-3)[.](#page-81-5)

Existence of the reference in the role [BswAsynchronousServerCallPoint](#page-82-1)[.](#page-82-3)

Existence of the reference in the role [BswInternalTriggerOccurredEvent](#page-93-2)[.](#page-93-4)

Existence of the reference in the role [BswExternalTriggerOccurredEvent](#page-93-1)[.](#page-93-5)

[\[constr\\_10260\]](#page-35-3) Existence of attribute [BswModuleEntry](#page-34-0).[callType](#page-34-3)

[\[constr\\_10262\]](#page-35-5) Existence of attribute [BswModuleEntry](#page-34-0).[isReentrant](#page-34-5) [\[constr\\_10263\]](#page-35-6) Existence of attribute [BswModuleEntry](#page-34-0).[isSynchronous](#page-34-6)

[\[constr\\_10270\]](#page-58-7) Existence of attribute [AccessCountSet](#page-58-3).[countProfile](#page-58-5)

Existence of the reference in the role

[asynchronousServerCallPoint](#page-82-4)

[\[constr\\_10281\]](#page-91-7) Existence of attribute [BswTimingEvent](#page-91-4).[period](#page-91-5)

[\[constr\\_10259\]](#page-227-6) Existence of attribute [RoleBasedBswModuleEntryAssignment](#page-227-1).[role](#page-227-3)

Existence of the reference in the role [RoleBasedBswModuleEntryAssignment](#page-227-1)[.](#page-227-2)

**Number Heading**

[\[constr\\_10258\]](#page-227-5)

[\[constr\\_10269\]](#page-55-8)

[\[constr\\_10276\]](#page-81-6)

[\[constr\\_10277\]](#page-82-6)

[\[constr\\_10278\]](#page-82-7)

[\[constr\\_10280\]](#page-85-5)

[\[constr\\_10282\]](#page-93-7)

[\[constr\\_10283\]](#page-94-4)

4

[\[constr\\_10285\]](#page-97-6) Existence of the reference in the role [BswModeSwitchedAckEvent](#page-97-1).[modeGroup](#page-97-3) [\[constr\\_10286\]](#page-97-7) Existence of the reference in the role [BswModeManagerErrorEvent](#page-97-0).[modeGroup](#page-97-4) [\[constr\\_10287\]](#page-99-3) Existence of the reference in the role [BswOperationInvokedEvent](#page-99-0).[entry](#page-99-2)

[BswAsynchronousServerCallReturnsEvent](#page-100-1).[eventSource](#page-100-2)

Existence of the reference in the role [BswModeSenderPolicy](#page-104-0)[.](#page-104-3)

Existence of the reference in the role [BswModeReceiverPolicy](#page-105-0)[.](#page-105-4)

[\[constr\\_10296\]](#page-107-6) Existence of reference in the role [BswDataReceptionPolicy](#page-106-1).[receivedData](#page-107-3) [\[constr\\_10297\]](#page-107-7) Existence of attribute [BswQueuedDataReceptionPolicy](#page-107-2).[queueLength](#page-107-4) [\[constr\\_10298\]](#page-112-9) Existence of the reference in the role [SwcBswRunnableMapping](#page-112-0).[bswEntity](#page-112-3) [\[constr\\_10299\]](#page-113-6) Existence of the reference in the role [SwcBswRunnableMapping](#page-112-0).[swcRunnable](#page-112-4)

Existence of the reference in the role [SwcBswSynchronizedTrigger](#page-113-1)[.](#page-113-4)

Existence of the instanceRef in the role [SwcBswSynchronizedTrigger](#page-113-1)[.](#page-113-5)

Existence of the reference in the role [BswTriggerDirectImplementation](#page-104-1)[.](#page-104-2)

[\[constr\\_10289\]](#page-101-4) Existence of the reference in the role [BswDataReceivedEvent](#page-101-1).[data](#page-101-3)

[\[constr\\_10292\]](#page-105-7) Existence of attribute [BswModeSenderPolicy](#page-104-0).[queueLength](#page-105-2) [\[constr\\_10293\]](#page-105-8) Existence of attribute [BswModeSwitchAckRequest](#page-105-1).[timeout](#page-105-3)

[supportsAsynchronousModeSwitch](#page-105-5)

Existence of attribute [BswModeReceiverPolicy](#page-105-0)[.](#page-105-5)

[\[constr\\_10302\]](#page-123-5) Existence of attribute [BswImplementation](#page-122-0).[arReleaseVersion](#page-122-3) [\[constr\\_10303\]](#page-123-6) Existence of the reference in the role [BswImplementation](#page-122-0).[behavior](#page-122-2)

[\[constr\\_10305\]](#page-152-7) Existence of attribute [WorstCaseStackUsage](#page-152-1).[memoryConsumption](#page-152-2)

[\[constr\\_10309\]](#page-154-8) Existence of attribute [WorstCaseHeapUsage](#page-154-2).[memoryConsumption](#page-154-3)

[\[constr\\_10313\]](#page-162-9) Existence of attribute [ExecutionTime](#page-161-0).[hardwareConfiguration](#page-162-4)

[\[constr\\_10316\]](#page-163-7) Existence of attribute [HardwareConfiguration](#page-163-2).[processorMode](#page-163-4) [\[constr\\_10317\]](#page-163-8) Existence of attribute [HardwareConfiguration](#page-163-2).[processorSpeed](#page-163-3)

[\[constr\\_10314\]](#page-162-10) Existence of attribute [ExecutionTime](#page-161-0).[softwareContext](#page-162-5)

[\[constr\\_10306\]](#page-152-8) Existence of attribute [MeasuredStackUsage](#page-152-0).[averageMemoryConsumption](#page-152-3) [\[constr\\_10307\]](#page-152-9) Existence of attribute [MeasuredStackUsage](#page-152-0).[maximumMemoryConsumption](#page-152-4) [\[constr\\_10308\]](#page-153-4) Existence of attribute [RoughEstimateStackUsage](#page-153-1).[memoryConsumption](#page-153-2)

[\[constr\\_10310\]](#page-155-6) Existence of attribute [MeasuredHeapUsage](#page-154-1).[averageMemoryConsumption](#page-154-4) [\[constr\\_10311\]](#page-155-7) Existence of attribute [MeasuredHeapUsage](#page-154-1).[maximumMemoryConsumption](#page-154-5) [\[constr\\_10312\]](#page-155-8) Existence of attribute [RoughEstimateHeapUsage](#page-155-2).[memoryConsumption](#page-155-4)

[\[constr\\_10315\]](#page-163-6) Existence of attribute [HardwareConfiguration](#page-163-2).[additionalInformation](#page-163-5)

5

293 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[constr\\_10304\]](#page-133-5) Existence of attribute [DependencyOnArtifact](#page-133-1).[usage](#page-133-3)

[\[constr\\_10284\]](#page-97-5) Existence of attribute [BswModeSwitchEvent](#page-96-0).[activation](#page-97-2)

Existence of the reference in the role

[masteredTrigger](#page-104-2)

[providedModeGroup](#page-104-3)

[requiredModeGroup](#page-105-4)

[bswTrigger](#page-113-4)

[swcTrigger](#page-113-5)

**Number Heading**

[\[constr\\_10288\]](#page-100-6)

[\[constr\\_10290\]](#page-104-6)

[\[constr\\_10291\]](#page-105-6)

[\[constr\\_10294\]](#page-106-3)

[\[constr\\_10295\]](#page-106-4)

[\[constr\\_10300\]](#page-113-7)

[\[constr\\_10301\]](#page-114-1)

4

[\[constr\\_10319\]](#page-164-6) Existence of reference [MemorySectionLocation](#page-164-2).[softwareMemorySection](#page-164-4)

[\[constr\\_10323\]](#page-166-5) Existence of attribute [AnalyzedExecutionTime](#page-166-1).[bestCaseExecutionTime](#page-166-2) [\[constr\\_10324\]](#page-166-6) Existence of attribute [AnalyzedExecutionTime](#page-166-1).[worstCaseExecutionTime](#page-166-3) [\[constr\\_10325\]](#page-168-5) Existence of attribute [MeasuredExecutionTime](#page-167-0).[maximumExecutionTime](#page-167-1) [\[constr\\_10326\]](#page-168-6) Existence of attribute [MeasuredExecutionTime](#page-167-0).[minimumExecutionTime](#page-167-2) [\[constr\\_10327\]](#page-168-7) Existence of attribute [MeasuredExecutionTime](#page-167-0).[nominalExecutionTime](#page-167-3)

Existence of the instanceRef in the role [McDataAccessDetails](#page-196-1)[.](#page-196-2)

[\[constr\\_10331\]](#page-168-8) Existence of attribute [SimulatedExecutionTime](#page-168-0).[maximumExecutionTime](#page-168-1) [\[constr\\_10332\]](#page-169-4) Existence of attribute [SimulatedExecutionTime](#page-168-0).[minimumExecutionTime](#page-168-2) [\[constr\\_10333\]](#page-169-5) Existence of attribute [SimulatedExecutionTime](#page-168-0).[nominalExecutionTime](#page-168-3)

Existence of attribute [RoughEstimateOfExecutionTime](#page-169-0)[.](#page-169-2)

Existence of attribute [RoughEstimateOfExecutionTime](#page-169-0)[.](#page-169-1)

[SwcBswSynchronizedModeGroupPrototype](#page-113-0).[bswModeGroup](#page-113-2)

[SwcBswSynchronizedModeGroupPrototype](#page-113-0).[swcModeGroup](#page-113-3)

Existence of the reference in the role [McParameterElementGroup](#page-182-0)[.](#page-182-2)

Existence of the reference in the role [McParameterElementGroup](#page-182-0)[.](#page-182-3)

[ImplementationElementInParameterInstanceRef](#page-185-0).[context](#page-185-1)

[ImplementationElementInParameterInstanceRef](#page-185-0).[target](#page-185-2)

5

294 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[constr\\_10347\]](#page-196-6) Existence of the instanceRef in the role [McDataAccessDetails](#page-196-1).[rteEvent](#page-196-3)

[\[constr\\_10318\]](#page-164-5) Existence of reference [MemorySectionLocation](#page-164-2).[providedMemory](#page-164-3)

[\[constr\\_10328\]](#page-90-7) Existence of the reference in the role [BswEvent](#page-90-0).[startsOnEvent](#page-90-2)

[\[constr\\_10320\]](#page-165-6) Existence of attribute [SoftwareContext](#page-165-3).[input](#page-165-4) [\[constr\\_10321\]](#page-165-7) Existence of attribute [SoftwareContext](#page-165-3).[state](#page-165-5)

[variableAccess](#page-196-2)

[ramLocation](#page-182-2)

[romLocation](#page-182-3)

[\[constr\\_10330\]](#page-207-4) Existence of attribute [RptServicePoint](#page-207-0).[symbol](#page-207-2)

[additionalInformation](#page-169-2)

[estimatedExecutionTime](#page-169-1)

Existence of the reference in the role

Existence of the instanceRef in the role

[\[constr\\_10338\]](#page-167-6) Existence of attribute [MultidimensionalTime](#page-166-0).[cseCode](#page-167-4)

[\[constr\\_10339\]](#page-167-7) Existence of attribute [MultidimensionalTime](#page-166-0).[cseCodeFactor](#page-167-5) [\[constr\\_10340\]](#page-182-6) Existence of attribute [McSwEmulationMethodSupport](#page-181-0).[category](#page-181-2) [\[constr\\_10341\]](#page-182-7) Existence of attribute [McSwEmulationMethodSupport](#page-181-0).[shortLabel](#page-182-1)

[\[constr\\_10344\]](#page-182-10) Existence of attribute [McParameterElementGroup](#page-182-0).[shortLabel](#page-182-4)

[\[constr\\_10349\]](#page-199-5) Existence of attribute [RptSupportData](#page-199-0).[executionContext](#page-199-2) [\[constr\\_10350\]](#page-199-6) Existence of attribute [RptSupportData](#page-199-0).[rptComponent](#page-199-3) [\[constr\\_10351\]](#page-199-7) Existence of attribute [RptSupportData](#page-199-0).[rptServicePoint](#page-199-4) [\[constr\\_10352\]](#page-200-7) Existence of attribute [RptComponent](#page-200-1).[rptExecutableEntity](#page-200-2)

Existence of the reference in the role

Existence of the reference in the role

**Number Heading**

[\[constr\\_10329\]](#page-196-5)

[\[constr\\_10334\]](#page-169-6)

[\[constr\\_10335\]](#page-169-7)

[\[constr\\_10336\]](#page-113-8)

[\[constr\\_10337\]](#page-113-9)

[\[constr\\_10342\]](#page-182-8)

[\[constr\\_10343\]](#page-182-9)

[\[constr\\_10345\]](#page-185-5)

[\[constr\\_10346\]](#page-185-6)

4

[\[constr\\_10353\]](#page-202-8) Existence of attribute [RptExecutableEntity](#page-201-1).[rptExecutableEntityEvent](#page-201-2)

Existence of the reference in the role [RptExecutableEntityEvent](#page-202-1)[.](#page-202-2)

Existence of the reference in the role [RptExecutableEntityEvent](#page-202-1)[.](#page-202-5)

Existence of the reference in the role [RptExecutableEntityEvent](#page-202-1)[.](#page-202-6)

**Table B.40: Added Constraints in R22-11**

invocation of [ExecutableEntity](#page-72-0)s by direct function call dependent from

**Table B.41: Changed Constraints in R22-11**

295 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[constr\\_10354\]](#page-202-9) Existence of attribute [RptExecutableEntity](#page-201-1).[symbol](#page-201-3)

[rptExecutableEntityProperties](#page-202-4)

[\[constr\\_10360\]](#page-207-5) Existence of attribute [RptServicePoint](#page-207-0).[serviceId](#page-207-1) [\[constr\\_10362\]](#page-175-3) Existence of attribute [AliasNameSet](#page-175-0).[aliasName](#page-175-2)

[\[constr\\_4020\]](#page-26-7) Allowed categories of [BswModuleDescription](#page-28-3)

[BswExecutionContext](#page-36-0)

[\[constr\\_4068\]](#page-189-0) [McFunctionDataRefSet](#page-188-2).[flatMapEntry](#page-188-3)'s semantic [\[constr\\_4069\]](#page-189-1) [McFunctionDataRefSet](#page-188-2).[mcDataInstance](#page-188-4)'s semantic [\[constr\\_4074\]](#page-55-7) Compatibility of [BswModuleClientServerEntry](#page-55-2)-s

[\[constr\\_4101\]](#page-193-1) Semantics of [McGroupDataRefSet](#page-192-1).[flatMapEntry](#page-192-4) [\[constr\\_4102\]](#page-193-2) Semantics of [McGroupDataRefSet](#page-192-1).[mcDataInstance](#page-192-5) [\[constr\\_4103\]](#page-143-3) Name convention for [SectionNamePrefix](#page-149-1).[symbol](#page-146-1)

[\[constr\\_10363\]](#page-176-3) Existence of attribute [AliasNameAssignment](#page-176-1).[shortLabel](#page-176-2)

[\[constr\\_10356\]](#page-202-11) Existence of attribute [RptExecutableEntityEvent](#page-202-1).[rptEventId](#page-202-3)

Existence of attribute [RptExecutableEntityEvent](#page-202-1)[.](#page-202-4)

[executionContext](#page-202-2)

[rptServicePointPost](#page-202-5)

[rptServicePointPre](#page-202-6)

<span id="page-294-0"></span>**B.13.5 Changed Constraints in R22-11**

<span id="page-294-1"></span>**B.13.6 Deleted Constraints in R22-11**

**Number Heading**

[\[constr\\_4086\]](#page-37-6)

none

**Number Heading**

[\[constr\\_10355\]](#page-202-10)

[\[constr\\_10357\]](#page-203-4)

[\[constr\\_10358\]](#page-203-5)

[\[constr\\_10359\]](#page-203-6)

<span id="page-295-0"></span>**C Mentioned Class Tables**

<span id="page-295-1"></span>packages of course).

Set, Unit, UnitGroup, ViewMapSet

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class* **ARPackage**

*[Referrable](#page-322-1)*

*Aggregated by* [ARPackage](#page-295-2)[.arPackage,](#page-296-2) [AUTOSAR](#page-296-0)[.arPackage](#page-296-3) *Attribute Type Mult. Kind Note*

*Class ARElement* (abstract)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-322-1) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, [AliasNameSet,](#page-175-0) ApplicationPartition, *[AutosarData](#page-300-2)*

<span id="page-295-2"></span>**Table C.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

5

296 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ARPackages are open sets. This means that in a file based description system multiple files can be used

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*[Type](#page-300-2)*, *BaseType*, BlueprintMappingSet, [BswEntryRelationshipSet,](#page-52-1) [BswModuleDescription,](#page-28-3) [BswModule](#page-34-0) [Entry,](#page-34-0) [BuildActionManifest,](#page-136-2) CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceTo BswModuleEntryBlueprintMapping, Collection, [CompuMethod,](#page-304-1) ConsistencyNeedsBlueprintSet, Constant Specification, ConstantSpecificationMappingSet, CpSoftwareCluster, CpSoftwareClusterBinaryManifest Descriptor, CpSoftwareClusterMappingSet, CpSoftwareClusterResourcePool, CryptoEllipticCurveProps, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, Crypto SignatureScheme, DataConstr, DataExchangePoint, DataTransformationSet, [DataTypeMappingSet,](#page-305-0) *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2EProfileCompatibilityProps, EcucDefinitionCollection, EcucDestinationUriDefSet, [EcucModuleConfigurationValues,](#page-307-1) [EcucModuleDef,](#page-308-0) EcucValueCollection, EndToEndProtectionSet, EthIp Props, EthTcpIpIcmpProps, EthTcpIpProps, EvaluatedVariantSet, FMFeature, FMFeatureMap, FM FeatureModel, FMFeatureSelectionSet, [FlatMap,](#page-311-0) GeneralPurposeConnection, HwCategory, HwElement, HwType, IPSecConfigProps, IPv6ExtHeaderFilterSet, *IdsCommonElement*, IdsDesign, *[Implementation](#page-129-0)*, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, LifeCycleInfoSet, LifeCycle StateDefinitionGroup, LogAndTraceMessageCollectionSet, MacSecGlobalKayProps, MacSecParticipant Set, [McFunction,](#page-187-0) [McGroup,](#page-191-0) [ModeDeclarationGroup,](#page-44-1) ModeDeclarationMappingSet, OsTaskProxy, PhysicalDimension, PhysicalDimensionMappingSet, *PortInterface*, PortInterfaceMappingSet, Port PrototypeBlueprint, PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, [RapidPrototypingScenario,](#page-321-0) SdgDef, SignalServiceTranslationPropsSet, SomeipSdClientEventGroup TimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroupTimingConfig, SomeipSdServerServiceInstanceConfig, [SwAddrMethod,](#page-146-0) SwAxisType, SwComponentMapping Constraints, *SwComponentType*, SwRecordLayout, [SwSystemconst,](#page-336-0) SwSystemconstantValueSet, [Swc](#page-112-1) [BswMapping,](#page-112-1) [System,](#page-341-1) SystemSignal, SystemSignalGroup, TDCpSoftwareClusterMappingSet, Tcp OptionFilterSet, *TimingExtension*, TlsConnectionGroup, TlvDataIdDefinitionSet, TransformationProps

thus allowing for an unlimited package hierarchy.

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=element.shortName, element.variation

the basis for all relative references within the package. The base needs to be selected according to the base

atp.Splitkey=arPackage.shortName, arPackage.variation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

4

**Tags:**

**Tags:**

**Tags:**

<span id="page-296-4"></span>referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

**Table C.2: ARPackage**

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

Point.shortLabel

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

**Tags:**xml.sequenceOffset=20

<span id="page-296-3"></span>arPackage [ARPackage](#page-295-2) \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table C.3: AUTOSAR**

297 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=10

attribute within the references. **Stereotypes:** atpSplitable

**Tags:**xml.sequenceOffset=10

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

intended for example to represent disclaimers and legal

atp.Splitkey=referenceBase.shortLabel

<span id="page-296-2"></span>arPackage [ARPackage](#page-295-2) \* aggr This represents a sub package within an ARPackage,

<span id="page-296-1"></span>element PackageableElement \* aggr Elements that are part of this package

*Class* **ARPackage**

*Class* **AUTOSAR**

*Base ARObject*

fileInfo Comment

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-296-0"></span>**Tags:**xml.globalElement=true

*Attribute Type Mult. Kind Note*

*Enumeration* **AdditionalBindingTimeEnum**

*Literal Description*

blueprintDerivation

<span id="page-297-3"></span>Time

variation points.

postBuild After the executable has been built.

*Class ApplicationDataType* (abstract)

Types only.

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class* **ArgumentDataPrototype**

<span id="page-297-1"></span>direction [ArgumentDirection](#page-42-2) [Enum](#page-42-2)

serverArgument ImplPolicy

*Referrable*, *[Referrable](#page-322-1)*

ServerArgumentImpl PolicyEnum

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, ApplicationPrimitiveDataType

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

owned by a particular ClientServerOperation.

*Aggregated by AtpClassifier*.atpFeature, [ClientServerOperation](#page-303-0)[.argument](#page-303-1) *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Note* This enumeration specifies the additional binding times applicable for vh.latestBindingTime of

<span id="page-297-2"></span>**Table C.4: AdditionalBindingTimeEnum**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-300-2)*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-322-1)*

<span id="page-297-0"></span>**Table C.5: ApplicationDataType**

*Note* An argument of an operation, much like a data element, but also carries direction information and is

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-299-1)*, *[DataPrototype](#page-304-2)*, *[Identifiable](#page-312-0)*, *Multilanguage*

**Table C.6: ArgumentDataPrototype**

298 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1 attr This attribute specifies the direction of the argument

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

primitive arguments and structures.

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for

prototype.

The point in time when an object is created from a blueprint.

Specifications aggregated by ArrayValueSpecification

atp.Splitkey=element, element.variationPoint.shortLabel

arrays and shall be taken as a sanity check: the number filled in the attribute shall be identical to the number of

If the attribute does not exist it means that no partial

shall have the same structure.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

ArrayValueSpecification.element.

<span id="page-298-0"></span>0..1 ref The referenced Asynchronous Server Call Point defines

the asynchronous server call from which the results are

<span id="page-298-1"></span>initialization is intended.

*Class* **ArrayValueSpecification**

<span id="page-298-3"></span>element (ordered)

intendedPartial Initialization Count

asynchronous ServerCallPoint

*Note* Specifies the values for an array.

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

*Attribute Type Mult. Kind Note*

*Class* **AsynchronousServerCallResultPoint**

*MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

distributed across multiple ECUs.

*Attribute Type Mult. Kind Note*

AsynchronousServer

*Class AtomicSwComponentType* (abstract)

CallPoint

*Base ARObject*, *CompositeValueSpecification*, *ValueSpecification*

*Aggregated by* ApplicationAssocMapElementValueSpecification.key, ApplicationAssocMapElementValueSpecification.

Value, [SwDataDefProps](#page-331-0)[.invalidValue,](#page-333-2) [VariableDataPrototype.](#page-109-0)[initValue](#page-110-2)

<span id="page-298-2"></span>value, [ArrayValueSpecification.](#page-298-2)[element,](#page-298-3) CalibrationParameterValue.applInitValue, CalibrationParameter Value.implInitValue, CompositeRuleBasedValueSpecification.argument, ConstantSpecification.value Spec, CryptoServiceKey.developmentValue, DiagnosticEnvDataCondition.compareValue, DiagnosticEnv DataElementCondition.compareValue, FieldSenderComSpec.initValue, ISignal.initValue, ISignal.timeout SubstitutionValue, NonqueuedReceiverComSpec.initValue, NonqueuedReceiverComSpec.timeout SubstitutionValue, NonqueuedSenderComSpec.initValue, NvProvideComSpec.ramBlockInitValue, Nv ProvideComSpec.romBlockInitValue, NvRequireComSpec.initValue, [ParameterDataPrototype.](#page-109-1)[initValue,](#page-109-2) ParameterProvideComSpec.initValue, ParameterRequireComSpec.initValue, PersistencyDataRequired ComSpec.initValue, PersistencyKeyValuePair.initValue, [PortDefinedArgumentValue](#page-319-1)[.value,](#page-320-2) PortPrototype BlueprintInitValue.value, [RecordValueSpecification.](#page-321-1)[field,](#page-322-2) *StateManagementCompareCondition*.compare

ValueSpecification \* aggr The value for a single array element. All Value

**Tags:**

PositiveInteger 0..1 attr This attribute shall only have a meaning for dynamic

referenced AsynchronousServerCallPoint. If it is associated with AsynchronousServerCallReturnsEvent,

occurrence of this event can either unblock a WaitPoint or can lead to the invocation of a RunnableEntity.

returned.

**Table C.8: AsynchronousServerCallResultPoint**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

299 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-322-1)*, *SwComponentType* 5

this RTEEvent notifies the completion of the required ClientServerOperation or a timeout. The

**Table C.7: ArrayValueSpecification**

*Note* If a RunnableEntity owns a AsynchronousServerCallResultPoint it is entitled to get the result of the

*Base ARObject*, *[AbstractAccessPoint](#page-59-0)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ServerCall

*Aggregated by AtpClassifier*.atpFeature, [RunnableEntity](#page-325-0)[.asynchronousServerCallResultPoint](#page-325-5)

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:**atp.Splitkey=symbolProps.shortName

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

*Subclasses* ApplicationSwComponentType, [ComplexDeviceDriverSwComponentType,](#page-304-0) [EcuAbstractionSwComponent](#page-307-0)

internalBehavior [SwcInternalBehavior](#page-337-0) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to act as a Blueprint. As this class is an abstract one, particular

*Subclasses* [ARPackage,](#page-295-2) *AbstractImplementationDataType*, AclObjectSet, AclOperation, AclPermission, AclRole,

blueprintPolicy BlueprintPolicy \* aggr This role indicates whether the blueprintable element will

<span id="page-299-1"></span>**Table C.10: AtpBlueprint**

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-304-2)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

**Table C.11: AutosarDataPrototype**

300 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

type [AutosarDataType](#page-300-2) 0..1 tref This represents the corresponding data type.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses* [ArgumentDataPrototype,](#page-297-0) [ParameterDataPrototype,](#page-109-1) [VariableDataPrototype](#page-109-0)

[AliasNameSet,](#page-175-0) *[ApplicationDataType](#page-297-2)*, [BswEntryRelationshipSet,](#page-52-1) [BswModuleDescription,](#page-28-3) [BswModule](#page-34-0) [Entry,](#page-34-0) *BuildActionEntity*, BuildActionEnvironment, [BuildActionManifest,](#page-136-2) ClientServerInterfaceToBsw ModuleEntryBlueprintMapping, [CompuMethod,](#page-304-1) ConsistencyNeeds, DataConstr, [DataTypeMappingSet,](#page-305-0) EcucDefinitionCollection, EcucDestinationUriDefSet, [EcucModuleDef,](#page-308-0) [FlatMap,](#page-311-0) KeywordSet, LifeCycle State, LifeCycleStateDefinitionGroup, [ModeDeclarationGroup,](#page-44-1) *PortInterface*, *PortInterfaceMapping*, Port InterfaceMappingSet, PortPrototypeBlueprint, [SwAddrMethod,](#page-146-0) [SwBaseType,](#page-329-1) *SwComponentType*, Vfb

<span id="page-299-0"></span>**Table C.9: AtomicSwComponentType**

[Type,](#page-307-0) NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

ComponentType.

**Stereotypes:** atpSplitable

be modifiable or not modifiable.

**Stereotypes:** isOfType

*Class AtomicSwComponentType* (abstract)

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class AtpBlueprint* (abstract)

Timing

*Class AutosarDataPrototype* (abstract)

*Aggregated by AtpClassifier*.atpFeature

<span id="page-299-2"></span>Type, [ServiceSwComponentType](#page-329-0)

*Attribute Type Mult. Kind Note*

blueprint meta-classes inherit from this one. *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

*Note* Base class for prototypical roles of an AutosarDataType.

*Attribute Type Mult. Kind Note*

*Class AutosarDataType* (abstract)

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class* **AutosarParameterRef**

cases:

*Base ARObject*

autosar Parameter localParameter:

autosarVariable:

for a curve)

autosarParameterInImplDatatype:

*Attribute Type Mult. Kind Note*

(e.g. sharedAxis for a curve)

ImplementationDatatype

<span id="page-300-0"></span>swDataDef Props

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for software.

<span id="page-300-2"></span>*Referrable*, *PackageableElement*, *[Referrable](#page-322-1)*

*Subclasses AbstractImplementationDataType*, *[ApplicationDataType](#page-297-2)*

*Attribute Type Mult. Kind Note*

*Base [ARElement](#page-295-1)*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-312-0)*, *Multilanguage*

[SwDataDefProps](#page-331-0) 0..1 aggr The properties of this AutosarDataType.

<span id="page-300-1"></span>**Table C.12: AutosarDataType**

*Note* This class represents a reference to a parameter within AUTOSAR which can be one of the following use

• a parameter provided via PortPrototype which is used as whole (e.g. parameterAccess)

• an element inside of a composite local parameter typed by ImplementationDatatype • an element inside of a composite parameter provided via PortPrototype and typed by

[DataPrototype](#page-304-2) 0..1 iref This instance reference is used if the calibration

• an element inside of a composite local parameter typed by ApplicationDatatype (e.g. sharedAxis

• an element inside of a composite parameter provided via Port and typed by ApplicationDatatype

composite data structure.

TypeInstanceRef

parameter is either imported via a port or is part of a

**InstanceRef implemented by:**ParameterInAtomicSWC

• localParameter which is used as whole (e.g. sharedAxis for curve)

*Aggregated by* InstantiationDataDefProps.parameterInstance, [ParameterAccess](#page-319-0)[.accessedParameter,](#page-319-3) [RoleBasedData](#page-227-0)

5

301 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[Assignment.](#page-227-0)[usedParameterElement,](#page-228-2) SwCalprmRefProxy.arParameter

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=swDataDefProps

DataPrototypes rather than VariableDataPrototypes. Pointing the reference to a VariableDataPrototype is limited to special use cases, e.g. if the AutosarParameter Ref is used in the context of an SwAxisGrouped. This reference is used if the arParameter is local to the

Of course, it would technically also be feasible to use an InstanceRef for this case. However, the InstanceRef would not have a contextElement (because the current

Hence, the local instance is a special case which may provide further optimization. Therefore an explicit

4

<span id="page-301-1"></span>localParameter [DataPrototype](#page-304-2) 0..1 ref In the majority of cases this reference goes to Parameter

<span id="page-301-0"></span>**Table C.13: AutosarParameterRef**

*Note* This class represents a reference to a variable within AUTOSAR which can be one of the following use

• a variable provided via Port which is used as whole (e.g. dataAccesspoints)

*Aggregated by* InstantiationDataDefProps.variableInstance, NvBlockDataMapping.nvRamBlockElement, NvBlockData

autosarVariable [DataPrototype](#page-304-2) 0..1 iref This references a variable which is provided by a port

5

302 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• localVariable which is used as whole (e.g. InterRunnableVariable, inputValue for curve)

• an element inside of a composite local variable typed by ApplicationDatatype (e.g. inputValue for

• an element inside of a composite variable provided via Port and typed by ApplicationDatatype

• an element inside of a composite local variable typed by ImplementationDatatype (e.g. nvram

• an element inside of a composite variable provided via Port and typed by Implementation

Mapping.readNvData, NvBlockDataMapping.writtenNvData, NvBlockDataMapping.writtenReadNvData, [RoleBasedDataAssignment](#page-227-0)[.usedDataElement,](#page-228-1) SwVariableRefProxy.autosarVariable, [VariableAccess.](#page-343-1)

TypeInstanceRef

and/or which is part of a CompositeDataType. **InstanceRef implemented by:**VariableInAtomicSWC

0..1 aggr This is used if the target variable is inside of variableData Prototype typed by an ImplementationDataType.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements

current component.

instance is the context).

reference is provided for this case.

*Class* **AutosarParameterRef**

*Class* **AutosarVariableRef**

*Base ARObject*

autosarVariable InImplDatatype

cases: localVariable:

autosarVariable:

[accessedVariable](#page-343-3)

ArVariableIn ImplementationData InstanceRef

a curve)

autosarVariableInImplDatatype:

Data mapping)

*Attribute Type Mult. Kind Note*

(e.g. inputValue for a curve)

Datatype (e.g. inputValue for a curve)

component. It would also be possible to use the instance refence here. Such an instance ref would not have a contextElement, since the current instance is the context. But the local instance is a special case which may provide further optimization. Therefore an explicit reference is

4

<span id="page-302-2"></span>localVariable [VariableDataPrototype](#page-109-0) 0..1 ref This reference is used if the variable is local to the current

**Table C.14: AutosarVariableRef**

*Aggregated by AttributeValueVariationPoint*.bindingTime, ConditionByFormula.bindingTime, FMFeature.maximum

SelectedBindingTime, FMFeatureSelection.minimumSelectedBindingTime

• Only code for the selected variant(s) is actually generated.

linkTime Configure what is included in object code, and what is omitted Based on which variant(s) are selected

preCompileTime This is typically the C-Preprocessor. Exclude parts of the code from the compilation process, e.g.,

• SWC Prototypes and the Connections between SWCprototypes.

<span id="page-302-0"></span>**Table C.15: BindingTimeEnum**

*Note* A client/server interface declares a number of operations that can be invoked on a server by a client.

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-322-1)* 5

303 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• Designing the Communication Matrix and Data Mapping

• Software Component types (PortInterfaces).

• ECUs and interconnecting Networks

IntendedBindingTime, FMFeature.minimumIntendedBindingTime, FMFeatureSelection.maximum

E.g. for modules that are delivered as object code (as opposed to those that are delivered as source

because they are not required for the selected variant, because they are incompatible with the selected variant, because they require resources that are not present in the selected variant. Object code is only generated for the selected variant(s). The code that is excluded at this stage code will

*Note* This enumerator specifies the applicable binding times for the pre build variation points.

• Coding by hand, based on requirements document. • Tool based code generation, e.g. from a model.

provided for this case.

*Class* **AutosarVariableRef**

*Enumeration* **BindingTimeEnum**

*Literal Description*

code)

systemDesignTime • Designing the VFB.

*Class* **ClientServerInterface**

codeGeneration

Time

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

• The model may contain variants.

**Tags:**atp.EnumerationLiteralIndex=0

<span id="page-302-1"></span>**Tags:**atp.EnumerationLiteralIndex=1

not be available at later stages. **Tags:**atp.EnumerationLiteralIndex=2

• Designing the Topology

**Tags:**atp.EnumerationLiteralIndex=3

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

diagnostic routines to support the case where input and output arguments are allocated in a shared buffer and might unintentionally overwrite input arguments by tentative write operations to output arguments.

This situation can happen during sliced execution or while output parameters are arrays (call by reference). The value true means that the ClientServerOperation is aware of the usage of a shared buffer and takes precautions to avoid unintentional overwrite of input arguments. If the attribute does not exist or is set to false the Client ServerOperation does not have to consider the usage of a

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=operation.shortName, operation.variation

vh.latestBindingTime=blueprintDerivationTime

4

<span id="page-303-2"></span>operation [ClientServerOperation](#page-303-0) \* aggr ClientServerOperation(s) of this ClientServerInterface.

possibleError ApplicationError \* aggr Application errors that are defined as part of this interface. **Table C.16: ClientServerInterface**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

*Aggregated by* ApplicationInterface.command, *AtpClassifier*.atpFeature, [ClientServerInterface.](#page-302-0)[operation,](#page-303-2) Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, ServiceInterface.method

[ArgumentDataPrototype](#page-297-0) \* aggr An argument of this ClientServerOperation

diagArgIntegrity Boolean 0..1 attr This attribute shall only be used in the implementation of

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

**Table C.17: ClientServerOperation**

304 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:**

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

**Tags:**

Point.shortLabel

shared buffer.

operation.

Point.shortLabel

*Class* **ClientServerInterface** *Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class* **ClientServerOperation**

<span id="page-303-1"></span>argument (ordered)

<span id="page-303-0"></span>*[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

<span id="page-304-0"></span>Type to the description of the used HwElements.

*Class* **ComplexDeviceDriverSwComponentType**

*ComponentType*

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class* **CompuMethod**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class DataPrototype* (abstract)

*Aggregated by AtpClassifier*.atpFeature

*Note* Base class for prototypical roles of any data type.

hardware Element

compuInternal ToPhys

compuPhysTo Internal

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:**atp.recommendedPackage=SwComponentTypes

*Note* The ComplexDeviceDriverSwComponentType is a special AtomicSwComponentType that has direct

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtomicSwComponentType](#page-298-0)*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-304-1"></span>**Table C.18: ComplexDeviceDriverSwComponentType**

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-312-0)*, *Multilanguage*

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-304-2"></span>**Table C.19: CompuMethod**

5

305 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses ApplicationCompositeElementDataPrototype*, *[AutosarDataPrototype](#page-299-1)*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

formula how the internal value corresponds to its physical pendant.

**Tags:**atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-322-1)*

ComplexDeviceDriverSwComponentType introduces the possibility to link from the software representation to its hardware description provided by the ECU Resource Template.

access to hardware on an ECU and which is therefore linked to a specific ECU or specific hardware. The

*Type*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-322-1)*, *Sw*

HwDescriptionEntity \* ref Reference from the ComplexDeviceDriverSwComponent

Note that this is still independent of the technical implementation in data types. It only specifies the

Compu 0..1 aggr This specifies the computation from internal values to physical values.

Compu 0..1 aggr This represents the computation from physical values to

the internal values.

calibration tools.

**Tags:**xml.sequenceOffset=80

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=20

the CompuMethod applies. **Tags:**xml.sequenceOffset=30

displayed e.g. in documents or measurement and

DataType and its AbstractImplementationDataType.

DeclarationGroup and its AbstractImplementationData

of the Describable. It affects the expected existence of attributes and the applicability of constraints.

4

<span id="page-305-0"></span>**Table C.20: DataPrototype**

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-312-0)*, *Multilanguage*

dataTypeMap DataTypeMap \* aggr This is one particular association between an Application

<span id="page-305-3"></span>**Table C.21: DataTypeMappingSet**

*Note* This meta-class represents the ability to add a descriptive documentation to non identifiable elements.

*Subclasses* CyclicTiming, EventControlledTiming, HwElementConnector, HwPinConnector, HwPinGroupConnector, I PduTiming, Ipv4DhcpServerConfiguration, Ipv6DhcpServerConfiguration, PncMapping, Socket Connection, *TransformationComSpecProps*, *TransformationDescription*, *TransformationISignalProps*

category CategoryString 0..1 attr The category is a keyword that specializes the semantics

5

306 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-305-4"></span>adminData AdminData 0..1 aggr This represents the administrative data for the

[SwDataDefProps](#page-331-0) 0..1 aggr This property allows to specify data definition properties

In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

[ModeRequestTypeMap](#page-46-2) \* aggr This is one particular association between an Mode

Type.

describable object. **Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-20

**Tags:**xml.sequenceOffset=-50

**Tags:**

which apply on data prototype level.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=swDataDefProps

*Class DataPrototype* (abstract)

*Class* **DataTypeMappingSet**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class Describable* (abstract)

*Base ARObject*

<span id="page-305-2"></span>swDataDef Props

<span id="page-305-1"></span>modeRequest TypeMap

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=DataTypeMappingSets

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Referrable*, *PackageableElement*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

This allows to predefine the Diagnostic Trouble Code, e.g. if the function developer has received a particular requirement from the OEM or from a standardization

This attribute applies for the OBD diagnostics use case.

This allows to predefine the Diagnostic Trouble Code, e.g. if the function developer has received a particular requirement from the OEM or from a standardization

This attribute applies for the UDS diagnostics use case.

question is built or is used. Therefore it is a

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

4

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-306-0"></span>**Table C.22: Describable**

*Note* This meta-class represents the ability to specify the service needs for the configuration of component

*Base ARObject*, *[DiagnosticCapabilityElement](#page-237-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[Service](#page-229-1)*

<span id="page-306-1"></span>**Table C.23: DiagnosticComponentNeeds**

*Note* This meta-class represents the needs of a software-component interested to get information regarding

obdDtcNumber PositiveInteger 0..1 attr This represents a reasonable Diagnostic Trouble Code.

udsDtcNumber PositiveInteger 0..1 attr This represents a reasonable Diagnostic Trouble Code.

**Table C.24: DiagnosticEventInfoNeeds**

307 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

body.

body.

*Base ARObject*, *[DiagnosticCapabilityElement](#page-237-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[Service](#page-229-1)*

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Class Describable* (abstract) desc MultiLanguageOverview Paragraph

*Class* **DiagnosticComponentNeeds**

events.

*[Needs](#page-229-1)*

*Class* **DiagnosticEventInfoNeeds**

*[Needs](#page-229-1)*

specific DTCs.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

*Class* **EcuAbstractionSwComponentType**

*ComponentType*

*Class* **EcucModuleConfigurationValues**

Infrastructure.

*Element*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

roles:

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

implementation and cannot be changed.

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

hardware Element

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

description provided by the ECU Resource Template. **Tags:**atp.recommendedPackage=SwComponentTypes

*Note* The ECUAbstraction is a special AtomicSwComponentType that resides between a software-component

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtomicSwComponentType](#page-298-0)*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

**Table C.25: EcuAbstractionSwComponentType**

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as the RTE and ECU

<span id="page-307-0"></span>that wants to access ECU periphery and the Microcontroller Abstraction. The EcuAbstractionSw ComponentType introduces the possibility to link from the software representation to its hardware

*Type*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-322-1)*, *Sw*

HwDescriptionEntity \* ref Reference from the EcuAbstractionComponentType to the

As part of the BSW module description, the EcucModuleConfigurationValues element has two different

The recommendedConfiguration contains parameter values recommended by the BSW module vendor.

These two EcucModuleConfigurationValues are used when the base EcucModuleConfigurationValues

configuration.

Point.shortLabel

**Tags:**

based on.

atpVariation: [RS\_ECUC\_00078] **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=10

specific module configuration. **Tags:**xml.sequenceOffset=-10

atp.Splitkey=container.shortName, container.variation

ConfigurationValues element. Typically, this is a vendor

Parameter definition to which this values conform to / are

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules between the definition and value revision labels is up to the module's vendor.

The preconfiguredConfiguration contains values for those parameters which are fixed by the

(as part of the base ECU configuration) is created to fill parameters with initial values.

**Tags:**atp.recommendedPackage=EcucModuleConfigurationValuess

*Base [ARElement](#page-295-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *Packageable*

container EcucContainerValue \* aggr Aggregates all containers that belong to this module

definition [EcucModuleDef](#page-308-0) 0..1 ref Reference to the definition of this EcucModule

ecucDefEdition RevisionLabelString 0..1 attr This is the version info of the ModuleDef ECUC

5

308 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-307-1"></span>description of the used HwElements.

ConfigurationValues element provides. If this element is not used in a particular role (e.g. preconfigured Configuration or recommendedConfiguration) then the value shall be one of VariantPreCompile, VariantLink

EcucModuleConfigurationValues element is configuring. This is optional because the EcucModuleConfiguration Values element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common" published

to have (i.e., introduced at link or post-build time) new post-build variation points. TRUE means yes, FALSE means no. If the attribute is not defined, FALSE

be defined the apiServicePrefix defines the API namespace of the derived instances, e.g. Cdd, Xfrm

(previously known as post-build selectable configuration

Definition to the Standardized Module Definition it refines.

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this EcucModuleDef has the category VENDOR\_SPECIFIC\_MODULE\_ DEFINITION this reference is mandatory.

sets). TRUE means yes, FALSE means no.

In case this EcucModuleDef has the category

(ComXf, SomeIpXf, E2EXf).

specific module definition. **Stereotypes:** atpSplitable

**Stereotypes:** atpUriDef

atp.Splitkey=container.shortName xml.sequenceOffset=11

**Tags:**

[EcucModuleDef](#page-308-0) 0..1 ref Optional reference from the Vendor Specific Module

5

309 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Boolean 0..1 attr Indicates if a module supports different post-build variants

0..1 attr Specifies the kind of deliverable this EcucModule

Time, VariantPostBuild.

semantics shall be assumed.

[BswImplementation](#page-122-0) 0..1 ref Referencing the BSW module description, which this

information.

Boolean 0..1 attr Indicates whether a module implementation has or plans

<span id="page-308-0"></span>**Table C.26: EcucModuleConfigurationValues**

*Note* Used as the top-level element for configuration definition for Software Modules, including BSW and RTE

apiServicePrefix CIdentifier 0..1 attr For modules where several instances of the VSMD can

container EcucContainerDef \* aggr Aggregates the top-level container definitions of this

*DefinitionElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-322-1)*

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *AtpDefinition*, *CollectableElement*, *Ecuc*

4

*Class* **EcucModuleConfigurationValues**

<span id="page-308-1"></span>EcucConfiguration VariantEnum

implementation ConfigVariant

postBuildVariant

postBuildVariant Support

refinedModule

Def

*Class* **EcucModuleDef**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:**atp.recommendedPackage=EcucModuleDefs

as well as ECU Infrastructure.

*Attribute Type Mult. Kind Note*

Used

module Description

this software module. This attribute is optional if the Ecuc ModuleDef has the category STANDARDIZED\_ MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_ MODULE\_DEFINITION then this attribute is mandatory.

enclosing ExecutableEntityActivationReason in the

0..1 aggr The aggregation in the role ident provides the ability to make the ExternalTriggeringPoint identifiable.

> **Stereotypes:** atpIdentityContributor **Tags:**xml.sequenceOffset=-100

xml.namePlural=TRIGGER-IREF

xml.roleElement=false xml.roleWrapperElement=true xml.typeElement=true xml.typeWrapperElement=false

From the semantical point of view, the ExternalTriggering Point is considered a first-class Identifiable and therefore the aggregation in the role ident shall always exist (until it may be possible to let ModeAccessPoint directly inherit

**InstanceRef implemented by:**PTriggerInAtomicSwcType

activation vector.

from Identifiable).

**Tags:**

InstanceRef

\* attr Specifies which ConfigurationVariants are supported by

4

<span id="page-309-1"></span>**Table C.27: EcucModuleDef**

*Note* This meta-class represents the ability to define the reason for the activation of the enclosing Executable

<span id="page-309-2"></span>bitPosition PositiveInteger 0..1 attr This attribute allows for defining the position of the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Trigger

<span id="page-309-0"></span>**Table C.28: ExecutableEntityActivationReason**

*Note* If a RunnableEntity owns an ExternalTriggeringPoint it is entitled to raise an ExternalTriggerOccurred

trigger [Trigger](#page-47-2) 0..1 iref The trigger taken for the ExternalTriggeringPoint.

**Table C.29: ExternalTriggeringPoint**

310 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **EcucModuleDef**

EcucConfiguration VariantEnum

*Class* **ExecutableEntityActivationReason**

*Aggregated by [ExecutableEntity](#page-72-0)*[.activationReason](#page-72-3)

*Base ARObject*, *[ImplementationProps](#page-88-5)*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

Entity.

*Class* **ExternalTriggeringPoint**

Event.

ident ExternalTriggeringPoint Ident

*Aggregated by* [RunnableEntity.](#page-325-0)[externalTriggeringPoint](#page-326-3)

*Attribute Type Mult. Kind Note*

*Base ARObject*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

supported ConfigVariant

only, if the FlatMap is used in the context of an ECU

**InstanceRef implemented by:**AnyInstanceRef

the utilization of RTE Implementation Plug-in.

memory location described by this FlatInstanceDescriptor. It applies to use case where one upstream object results in multiple downstream objects, e.g. ModeDeclaration GroupPrototypes which are measurable. In this case the RTE will provide locations for current mode, previous

particular SwcInternalBehavior. **Tags:**xml.sequenceOffset=40

mode and next mode.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=rtePluginProps

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=swDataDefProps

The reference shall be such that it uniquely defines the object instance. For example, if a data prototype is declared as a role within an SwcInternalBehavior, it is not enough to state the SwcInternalBehavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying instance of the component prototype and the Atomic SoftwareComponentType, which is refered by the

*Class* **FlatInstanceDescriptor**

Use cases:

*Aggregated by* [FlatMap](#page-311-0)[.instance](#page-311-1)

ecuExtract Reference

<span id="page-310-1"></span>swDataDef Props

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

system description

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Note* Represents exactly one node (e.g. a component instance or data element) of the instance tree of a

instance to a flat representation and assign a unique name (shortName) to it.

• Specify unique names of measurable data to be used by MCD tools • Specify unique names of calibration data to be used by MCD tool

Note that in addition it is possible to assign alias names via AliasNameAssignment.

role Identifier 0..1 attr The role denotes the particular role of the downstream

rtePluginProps RtePluginProps 0..1 aggr The properties of a communication graph with respect to

5

311 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[SwDataDefProps](#page-331-0) 0..1 aggr The properties of this FlatInstanceDescriptor.

<span id="page-310-0"></span>software system. The purpose of this element is to map the various nested representations of this

• Specify a unique name for an instance of a component prototype in the ECU extract of the

AtpFeature 0..1 iref Refers to the instance in the ECU extract. This is valid

extract.

descriptions, wich could be the system or system extract description, the basic software module description or (if a flat map is used in preliminary context) a description of an atomic component or composition. This reference is optional in case the flat map is used in ECU context. The reference shall be such that it uniquely defines the object instance in the given context. For example, if a data prototype is declared as a role within an SwcInternal Behavior, it is not enough to state the SwcInternal Behavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying the instance of the component prototype that contains the particular instance of Swc

4

<span id="page-311-0"></span>**Table C.30: FlatInstanceDescriptor**

*Note* Contains a flat list of references to software objects. This list is used to identify instances and to resolve

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-312-0)*, *Multilanguage*

<span id="page-311-1"></span>instance [FlatInstanceDescriptor](#page-310-0) 1..\* aggr A descriptor instance aggregated in the flat map.

AtpFeature 0..1 iref Refers to the instance in the context of an "upstream"

InternalBehavior.

name conflicts. The scope is given by the RootSwCompositionPrototype for which it is used, i.e. it can be

An instance of FlatMap may also be used in a preliminary context, e.g. in the scope of a software component before integration into a system. In this case it is not referred by a RootSwComposition

**Tags:**

**Table C.31: FlatMap**

312 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Point.shortLabel

**Tags:**xml.sequenceOffset=20

**InstanceRef implemented by:**AnyInstanceRef

The variation point accounts for the fact, that the system in scope can be subject to variability, and thus the existence of some instances is variable.

The aggregation has been made splitable because the content might be contributed by different stakeholders at different times in the workflow. Plus, the overall size might be so big that eventually it becomes more manageable if

atp.Splitkey=instance.shortName, instance.variation

it is distributed over several files. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

*Class* **FlatInstanceDescriptor**

*Class* **FlatMap**

Prototype.

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

applied to a system, system extract or ECU-extract.

**Tags:**atp.recommendedPackage=FlatMaps

*Referrable*, *PackageableElement*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

upstream Reference

*Class* **FunctionInhibitionAvailabilityNeeds**

*Class* **GlobalSupervisionNeeds**

*Class Identifiable* (abstract)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

Supervision control and status interface.

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1) Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Attribute Type Mult. Kind Note*

control function for one Function Identifier (FID). *Base ARObject*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[ServiceNeeds](#page-229-1) Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Note* Specifies the abstract needs on the configuration of the Function Inhibition Manager to provide the

controlledFid [FunctionInhibitionNeeds](#page-238-3) 0..1 ref This reference represents the controlled FID

<span id="page-312-2"></span><span id="page-312-1"></span>**Table C.32: FunctionInhibitionAvailabilityNeeds**

*Note* Specifies the abstract needs on the configuration of the Watchdog Manager to get access on the Global

<span id="page-312-0"></span>**Table C.33: GlobalSupervisionNeeds**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* [ARPackage,](#page-295-2) *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

5

313 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, AppOsTask ProxyToEcuTaskProxyMapping, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartition Mapping, [AsynchronousServerCallResultPoint,](#page-298-1) *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *AtpClassifier*, *Atp Feature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifestAddressable Object*, BinaryManifestItemDefinition, *BinaryManifestResource*, BinaryManifestResourceDefinition, BlockState, [BswInternalTriggeringPoint,](#page-93-0) [BswModuleDependency,](#page-49-0) *BuildActionEntity*, BuildAction Environment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContentConditional, ClientId Definition, [ClientServerOperation,](#page-303-0) [Code,](#page-132-2) *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, [Compiler,](#page-135-3) ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *CpSoftwareClusterResource*, Cp SoftwareClusterResourceToApplicationPartitionMapping, CpSoftwareClusterToEcuInstanceMapping, Cp SoftwareClusterToResourceMapping, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, [DependencyOnArtifact,](#page-133-1) *[DiagEventDebounceAlgorithm](#page-260-0)*, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibitSource, DiagnosticParameter Element, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltLogChannel, DltMessage, DoIp Interface, DoIpLogicAddress, DoIpRoutingActivation, ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumeration LiteralDef, EcucQuery, EcucValidationCondition, EndToEndProtection, EthernetWakeupSleepOnDataline Config, EventHandler, [ExclusiveArea,](#page-84-3) *[ExecutableEntity](#page-72-0)*, *[ExecutionTime](#page-161-0)*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, [FlatInstanceDescriptor,](#page-310-0) FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTp Node, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *[HeapUsage](#page-154-0)*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, [InternalTriggeringPoint,](#page-316-0) J1939SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, [Linker,](#page-136-3) MacMulticastGroup, MacSecKayParticipant, [McDataInstance,](#page-178-0) [MemorySection,](#page-145-0) [ModeDeclaration,](#page-45-1) 5

4

<span id="page-313-1"></span>adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-313-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

5

314 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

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

VariationPointProxy, ViewMap, VlanConfig, WaitPoint

*Attribute Type Mult. Kind Note*

4 ModeDeclarationMapping, [ModeSwitchPoint,](#page-317-0) NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlock Descriptor, *PackageableElement*, [ParameterAccess,](#page-319-0) PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, PortElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, [ResourceConsumption,](#page-139-0) RootSwComposition Prototype, [RptComponent,](#page-200-1) RptContainer, [RptExecutableEntity,](#page-201-1) [RptExecutableEntityEvent,](#page-202-1) [RptExecution](#page-206-1) [Context,](#page-206-1) RptProfile, [RptServicePoint,](#page-207-0) RteEventInCompositionSeparation, RteEventInCompositionToOs TaskProxyMapping, RteEventInSystemSeparation, RteEventInSystemToOsTaskProxyMapping, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, Secure CommunicationFreshnessProps, SecurityEventContextProps, *[ServerCallPoint](#page-328-0)*, *[ServiceNeeds](#page-229-1)*, Signal ServiceTranslationElementProps, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *[StackUsage](#page-151-0)*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, [SwServiceArg,](#page-39-1) SwcServiceDependency, SwcToApplication PartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TDCpSoftwareCluster Mapping, TDCpSoftwareClusterResourceMapping, TcpOptionFilterList, *TimingClock*, TimingClockSync Accuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, Timing ModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, Topic1, TpAddress, TraceableTable, TraceableText, *[TracedFailure](#page-264-2)*, *TransformationProps*, TransformationTechnology, [Trigger,](#page-47-2) [VariableAccess,](#page-343-1)

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

4

<span id="page-314-0"></span>**Table C.34: Identifiable**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base [ARElement](#page-295-1)*, *ARObject*, *AbstractImplementationDataType*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *[AutosarDataType](#page-300-2)*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *Packageable*

[String](#page-329-2) 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

5

315 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

uuid [String](#page-329-2) 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

*Class* **ImplementationDataType**

C-code.

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Element*, *[Referrable](#page-322-1)*

<span id="page-314-1"></span>[ImplementationData](#page-315-0) [TypeElement](#page-315-0)

*Attribute Type Mult. Kind Note*

4

<span id="page-315-1"></span>symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table C.35: ImplementationDataType**

*Note* Declares a data object which is locally aggregated. Such an element can only be used within the scope

*Base ARObject*, *AbstractImplementationDataTypeElement*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*,

*Aggregated by AtpClassifier*.atpFeature, [ImplementationDataType.](#page-314-0)[subElement,](#page-314-1) [ImplementationDataTypeElement.](#page-315-0)[sub](#page-316-2)

arrayImplPolicy ArrayImplPolicyEnum 0..1 attr This attribute controls the implementation of the payload

<span id="page-315-2"></span>arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0) defines

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

5

316 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

array element.

variable size array.

therefore be ignored.

validity at the receiving end.

array size.

**Stereotypes:** atpVariation

• It can represent an element of a struct, defining its type • It can be the local declaration of a debug element.

This element either consists of further subElements or it is further defined via its swDataDefProps. There are several use cases within the system of ImplementationDataTypes fur such a local declaration:

• It can represent the elements of an array, defining the element type and array size

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

*[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

DataType.

<span id="page-315-0"></span>definitions.

**Stereotypes:** atpSplitable

**Tags:**atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

of an array. It shall only be used if the enclosing ImplementationDataType constitutes an array.

**Tags:**vh.latestBindingTime=preCompileTime

0..1 attr The way how the size of the array is handled in case of a

0..1 attr This attribute controls the meaning of the value of the

the size of an array and declares that this Implementation DataTypeElement represents the type of each single

enclosing ImplementationDataTypeElement as optional. This means that, at runtime, the ImplementationDataType Element may or may not have a valid value and shall

The underlying runtime software provides means to set the CppImplementationDataTypeElement as not valid at the sending end of a communication and determine its

*Class* **ImplementationDataType**

*Class* **ImplementationDataTypeElement**

[Element](#page-316-2)

ArraySizeHandling

ArraySizeSemantics

Enum

Enum

arraySize Handling

arraySize Semantics where it is aggregated.

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Element of an array, struct, or union in case of a nested declaration (i.e. without using "typedefs").

> DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=swDataDefProps

queued processing of Triggers.

make the ModeAccessPoint identifiable.

**Stereotypes:** atpIdentityContributor **Tags:**xml.sequenceOffset=-100

From the semantical point of view, the ModeAccessPoint is considered a first-class Identifiable and therefore the aggregation in the role ident shall always exist (until it may be possible to let ModeAccessPoint directly inherit

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

<span id="page-316-0"></span>**Table C.36: ImplementationDataTypeElement**

*Note* If a RunnableEntity owns an InternalTriggeringPoint it is entitled to trigger the execution of Runnable

<span id="page-316-4"></span>swImplPolicy [SwImplPolicyEnum](#page-335-0) 0..1 attr This attribute, when set to value queued, allows for a

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ModeDeclarationGroup *Note* A ModeAccessPoint is required by a RunnableEntity owned by a Mode Manager or Mode User. Its

ident ModeAccessPointIdent 0..1 aggr The aggregation in the role ident provides the ability to

5

317 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-316-1"></span>**Table C.37: InternalTriggeringPoint**

semantics implies the ability to access the current mode (provided by the RTE) of a ModeDeclaration

from Identifiable).

*Base ARObject*, *[AbstractAccessPoint](#page-59-0)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Trigger

Entities of the corresponding software-component.

*MultilanguageReferrable*, *[Referrable](#page-322-1) Aggregated by AtpClassifier*.atpFeature, [RunnableEntity](#page-325-0)[.internalTriggeringPoint](#page-326-4)

GroupPrototype's ModeDeclarationGroup.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

**Tags:**

[SwDataDefProps](#page-331-0) 0..1 aggr The properties of this ImplementationDataTypeElement.

*Class* **ImplementationDataTypeElement**

*Class* **InternalTriggeringPoint**

*Class* **ModeAccessPoint**

*Aggregated by* [RunnableEntity.](#page-325-0)[modeAccessPoint](#page-327-1)

*Base ARObject*

<span id="page-316-2"></span>[ImplementationData](#page-315-0) [TypeElement](#page-315-0)

subElement (ordered)

<span id="page-316-3"></span>swDataDef Props

**InstanceRef implemented by:**ModeGroupInAtomicSwc

0..1 iref The mode declaration group that is accessed by this

0..1 iref The mode declaration group that is switched by this

**InstanceRef implemented by:**PModeGroupInAtomic

value. The latest binding time of the VariationPoint shall

vh.latestBindingTime=preCompileTime

**Tags:**xml.typeElement=true

4

<span id="page-317-0"></span>**Table C.38: ModeAccessPoint**

<span id="page-317-1"></span>**Table C.39: ModeSwitchPoint**

*Note* This meta-class represents the ability to yield either a numerical or a string. A typical use case is that two

<span id="page-317-2"></span>vf Numerical 0..1 attr This attribute represents the ability to provide a numerical

vt [String](#page-329-2) 0..1 attr This attribute represents the ability to provide a textual

<span id="page-317-3"></span>**Table C.40: NumericalOrText**

*Note* A numerical ValueSpecification which is intended to be assigned to a Primitive data element. Note that

5

318 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the numerical value is a variant, it can be computed by a formula.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ModeDeclarationGroup *Note* A ModeSwitchPoint is required by a RunnableEntity owned a Mode Manager. Its semantics implies the

*Base ARObject*, *[AbstractAccessPoint](#page-59-0)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*,

runnable.

InstanceRef

runnable.

or more instances of this meta-class are aggregated with a VariationPoint where some instances yield strings while other instances yield numerical depending on the resolution of the binding expression.

**Tags:**

value.

be preCompileTime. **Stereotypes:** atpVariation

xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=20

SwcInstanceRef

*Class* **ModeAccessPoint** modeGroup [ModeDeclarationGroup](#page-44-0) [Prototype](#page-44-0)

*Class* **ModeSwitchPoint**

modeGroup [ModeDeclarationGroup](#page-44-0) [Prototype](#page-44-0)

*Class* **NumericalOrText**

*Aggregated by* [RuleArguments.](#page-323-4)[vtf,](#page-324-0) SwValues.vtf

*Class* **NumericalValueSpecification**

*Base ARObject*, *ValueSpecification*

*Base ARObject*

ability to initiate a mode switch.

*MultilanguageReferrable*, *[Referrable](#page-322-1) Aggregated by AtpClassifier*.atpFeature, [RunnableEntity](#page-325-0)[.modeSwitchPoint](#page-327-2) *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

4

*Aggregated by* ApplicationAssocMapElementValueSpecification.key, ApplicationAssocMapElementValueSpecification.

<span id="page-318-1"></span>**Table C.41: NumericalValueSpecification**

*Note* Specifies the abstract needs of a component or module on the configuration of OBD Services in relation to a given InfoType (OBD Service 09) which is supported by this component or module. *Base ARObject*, *[DiagnosticCapabilityElement](#page-237-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[Service](#page-229-1)*

<span id="page-318-2"></span>**Table C.42: ObdInfoServiceNeeds**

*Note* Specifies the abstract needs of a component or module on the configuration of OBD Services in relation to a particular PID (parameter identifier) which is supported by this component or module.

<span id="page-318-0"></span>**Table C.43: ObdPidServiceNeeds**

*Note* This event is raised when the ClientServerOperation referenced in OperationInvokedEvent.operation

5

319 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

conventions) are specified in the related software specifications (SWS). *Base ARObject*, *[DiagnosticCapabilityElement](#page-237-0)*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*, *[Service](#page-229-1)*

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

In case of using a client/server communicated value, the related value shall be communicated via the port referenced by assignedPort. The details of this communication (e.g. appropriate naming

value, [ArrayValueSpecification.](#page-298-2)[element,](#page-298-3) CalibrationParameterValue.applInitValue, CalibrationParameter Value.implInitValue, ConstantSpecification.valueSpec, CryptoServiceKey.developmentValue, Diagnostic EnvDataCondition.compareValue, DiagnosticEnvDataElementCondition.compareValue, FieldSenderCom Spec.initValue, ISignal.initValue, ISignal.timeoutSubstitutionValue, NonqueuedReceiverComSpec.init Value, NonqueuedReceiverComSpec.timeoutSubstitutionValue, NonqueuedSenderComSpec.initValue, NvProvideComSpec.ramBlockInitValue, NvProvideComSpec.romBlockInitValue, NvRequireComSpec.init Value, [ParameterDataPrototype.](#page-109-1)[initValue,](#page-109-2) ParameterProvideComSpec.initValue, ParameterRequireCom Spec.initValue, PersistencyDataRequiredComSpec.initValue, PersistencyKeyValuePair.initValue, [Port](#page-319-1) [DefinedArgumentValue.](#page-319-1)[value,](#page-320-2) PortPrototypeBlueprintInitValue.value, [RecordValueSpecification.](#page-321-1)[field,](#page-322-2) *StateManagementCompareCondition*.compareValue, [SwDataDefProps](#page-331-0)[.invalidValue,](#page-333-2) [VariableData](#page-109-0)

**Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=preCompileTime

*Class* **NumericalValueSpecification**

[Prototype.](#page-109-0)[initValue](#page-110-2)

*Class* **ObdInfoServiceNeeds**

*[Needs](#page-229-1)*

*Class* **ObdPidServiceNeeds**

*[Needs](#page-229-1)*

*Class* **OperationInvokedEvent**

shall be invoked.

*Attribute Type Mult. Kind Note*

<span id="page-318-3"></span>value Numerical 0..1 attr This is the value itself.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* [BswServiceDependency](#page-226-0)[.serviceNeeds,](#page-226-2) SwcServiceDependency.serviceNeeds

**InstanceRef implemented by:**POperationInAtomicSwc

4

*Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*, *Multilanguage*

operation [ClientServerOperation](#page-303-0) 0..1 iref This represents the ClientServerOperation which shall be

<span id="page-319-2"></span>**Table C.44: OperationInvokedEvent**

<span id="page-319-0"></span>**Table C.45: PRPortPrototype**

*Note* The presence of a ParameterAccess implies that a RunnableEntity needs access to a ParameterData

<span id="page-319-3"></span>[AutosarParameterRef](#page-300-1) 0..1 aggr Reference to the accessed calibration parameter.

[SwDataDefProps](#page-331-0) 0..1 aggr This allows denote instance and access specific

provided by a given PortPrototype. Note that this is restricted to PPortPrototypes of a ClientServer

<span id="page-319-1"></span>**Table C.46: ParameterAccess**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPIOptions

*Note* A PortDefinedArgumentValue is passed to a RunnableEntity dealing with the ClientServerOperations

5

320 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *Atp Feature*, *AtpPrototype*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[PortPrototype](#page-320-0)*, *[Referrable](#page-322-1)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements

*Base ARObject*, *[AbstractAccessPoint](#page-59-0)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*,

invoked.

InstanceRef

PortInterface 0..1 tref This represents the PortInterface used to type the PRPort Prototype

**Stereotypes:** isOfType

properties, mainly input values and common axis.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=swDataDefProps

*Class* **OperationInvokedEvent**

*Class* **PRPortPrototype**

*Class* **ParameterAccess**

Prototype.

*Class* **PortDefinedArgumentValue**

Interface.

*Aggregated by* PortAPIOption.portArgValue

*Base ARObject*

provided Required Interface

accessed Parameter

<span id="page-319-4"></span>swDataDef Props

*Referrable*, *[RTEEvent](#page-320-1)*, *[Referrable](#page-322-1) Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-337-0)[event](#page-338-2) *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *[Referrable](#page-322-1) Aggregated by AtpClassifier*.atpFeature, [RunnableEntity](#page-325-0)[.parameterAccess](#page-327-3) *Attribute Type Mult. Kind Note*

0..1 tref The implementation type of this argument value. It should not be composite type or a pointer.

**Stereotypes:** isOfType

4

<span id="page-320-0"></span>**Table C.47: PortDefinedArgumentValue**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *[Referrable](#page-322-1)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

<span id="page-320-1"></span>**Table C.48: PortPrototype**

*Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*, *Multilanguage*

*Subclasses* AsynchronousServerCallReturnsEvent, BackgroundEvent, DataReceiveErrorEvent, DataReceivedEvent,

5

321 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

DataSendCompletedEvent, DataWriteCompletedEvent, ExternalTriggerOccurredEvent, InitEvent, InternalTriggerOccurredEvent, ModeSwitchedAckEvent, [OperationInvokedEvent,](#page-318-0) OsTaskExecutionEvent, SwcModeManagerErrorEvent, SwcModeSwitchEvent, TimingEvent, TransformerHardErrorEvent

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

*Class* **PortDefinedArgumentValue**

valueType [ImplementationData](#page-314-0) [Type](#page-314-0)

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

*Note* Abstract base class for all RTE-related events

*Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-337-0)[event](#page-338-2) *Attribute Type Mult. Kind Note*

*Referrable*, *[Referrable](#page-322-1)*

*Class RTEEvent* (abstract)

Annotation

IoHwAbstractionServer

*Attribute Type Mult. Kind Note*

<span id="page-320-2"></span>value ValueSpecification 0..1 aggr Specifies the actual value.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

**Tags:**atp.Splitkey=disabledMode.contextPort, disabled Mode.contextModeDeclarationGroupPrototype, disabled

**InstanceRef implemented by:**RModeInAtomicSwc

**Stereotypes:** atpSplitable

Mode.targetModeDeclaration

corresponding RTEEvent is raised.

InstanceRef

Scenario consist out of two main aspects, the description of the byPassPoints and the relation to an rpt

host ECU.

**Tags:**

prototyping scenario.

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=rptSystem

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=rptContainer.shortName, rpt Container.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=rptProfile.shortName

the format of AUTOSAR Software Components.

especially defining the smbol of the service functions and the valid id range. The order of the RptProfiles determines the order of the service function invocation by RTE.

4

disabledMode [ModeDeclaration](#page-45-1) \* iref Reference to the Modes that disable the Event.

startOnEvent [RunnableEntity](#page-325-0) 0..1 ref The referenced RunnableEntity starts when the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::RPTScenario

**Tags:**atp.recommendedPackage=RapidPrototypingScenarios

<span id="page-321-0"></span>**Table C.49: RTEEvent**

*Note* This meta-class provides the ability to describe a Rapid Prototyping Scenario. Such a Rapid Prototyping

hostSystem [System](#page-341-1) 0..1 ref System which describes the software components of the

rptProfile RptProfile \* aggr Defiens the applicable Rapid Prototyping profils which are

rptSystem [System](#page-341-1) 0..1 ref System which describes the rapid prototyping algorithm in

<span id="page-321-1"></span>**Table C.50: RapidPrototypingScenario**

5

322 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

rptContainer RptContainer \* aggr Top-level rptContainer definitions of this specific rapid

*Base [ARElement](#page-295-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *Packageable*

*Class RTEEvent* (abstract)

*Class* **RapidPrototypingScenario**

Hook.

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class* **RecordValueSpecification**

*Note* Specifies the values for a record.

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

*Base ARObject*, *CompositeValueSpecification*, *ValueSpecification*

*Element*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

mapped explicitly to a record element of the data type using the shortName of the ValueSpecification. But this would introduce a relationship to the data type that is too strong. As of now, it is only important that the structure of the data type matches the structure of the Value Specification independently of the shortNames. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=field, field.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

4

*Aggregated by* ApplicationAssocMapElementValueSpecification.key, ApplicationAssocMapElementValueSpecification.

Value, [SwDataDefProps](#page-331-0)[.invalidValue,](#page-333-2) [VariableDataPrototype.](#page-109-0)[initValue](#page-110-2)

<span id="page-322-2"></span>field (ordered) ValueSpecification \* aggr The value for a single record field. This could also be

<span id="page-322-1"></span>**Table C.51: RecordValueSpecification**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, [BswDistinguishedPartition,](#page-120-0) *[BswModuleCallPoint](#page-79-2)*, [BswModuleClientServerEntry,](#page-55-2) [Bsw](#page-83-1)

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

value, [ArrayValueSpecification.](#page-298-2)[element,](#page-298-3) CalibrationParameterValue.applInitValue, CalibrationParameter Value.implInitValue, CompositeRuleBasedValueSpecification.argument, ConstantSpecification.value Spec, CryptoServiceKey.developmentValue, DiagnosticEnvDataCondition.compareValue, DiagnosticEnv DataElementCondition.compareValue, FieldSenderComSpec.initValue, ISignal.initValue, ISignal.timeout SubstitutionValue, NonqueuedReceiverComSpec.initValue, NonqueuedReceiverComSpec.timeout SubstitutionValue, NonqueuedSenderComSpec.initValue, NvProvideComSpec.ramBlockInitValue, Nv ProvideComSpec.romBlockInitValue, NvRequireComSpec.initValue, [ParameterDataPrototype.](#page-109-1)[initValue,](#page-109-2) ParameterProvideComSpec.initValue, ParameterRequireComSpec.initValue, PersistencyDataRequired ComSpec.initValue, PersistencyKeyValuePair.initValue, [PortDefinedArgumentValue](#page-319-1)[.value,](#page-320-2) PortPrototype BlueprintInitValue.value, [RecordValueSpecification.](#page-321-1)[field,](#page-322-2) *StateManagementCompareCondition*.compare

**Tags:**

[VariableAccess,](#page-83-1) CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, [ExclusiveAreaNestingOrder,](#page-86-0) *HwDescriptionEntity*, *[ImplementationProps](#page-88-5)*, LinSlaveConfig Ident, [ModeTransition,](#page-45-2) *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table C.52: Referrable**

323 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-322-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

*Class* **RecordValueSpecification**

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

Instance describing a local (e.g Task-Local) buffer of a

instance in relation to the instance that owns the

The standardized roles of the RoleBasedMcData

PortPrototype shall either belong to the same AtomicSw ComponentType as the SwcInternalBehavior which owns the ServiceDependency or to the same NvBlockSw ComponentType as the NvBlockDescriptor.

The value shall be a shortName of the Blueprint of a Port Interface as standardized in the Software Specification of

the related AUTOSAR Service.

• GlobalMeasurementBuffer

• RpRunnableDisablerFlag

*Class* **RoleBasedMcDataAssignment**

*Class* **RoleBasedPortAssignment**

*Class* <<atpMixed>> **RuleArguments**

*Base ARObject*

*Base ARObject*

*Attribute Type Mult. Kind Note*

*Base ARObject*

execution Context

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

accessed by MC tools) which have relationships to each other.

mcDataInstance [McDataInstance](#page-178-0) \* ref The target of the assignment.

*Note* This meta-class allows to define links that specify logical relationships between single McDataInstances. The details on the existence and semantics of such links are not standardized.

*Aggregated by* [McDataInstance](#page-178-0)[.mcDataAssignment,](#page-178-4) [RptComponent.](#page-200-1)[mcDataAssignment,](#page-200-8) [RptExecutableEntity.](#page-201-1)[rptRead,](#page-201-4) [RptExecutableEntity](#page-201-1)[.rptWrite,](#page-201-5) [RptExecutableEntityEvent](#page-202-1)[.mcDataAssignment](#page-202-12)

<span id="page-323-1"></span>role Identifier 0..1 attr Shall be used to specify the role of the assigned data

<span id="page-323-2"></span>**Table C.53: RoleBasedMcDataAssignment**

Prototype) of an AtomicSwComponentType. With this assignment, the role of the service port can be mapped to a specific ServiceNeeds element, so that a tool is able to create the correct connector.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ServiceMapping *Note* This class specifies an assignment of a role to a particular service port (RPortPrototype or PPort

portPrototype [PortPrototype](#page-320-0) 0..1 ref Service PortPrototype used in the assigned role. This

<span id="page-323-3"></span>role Identifier 0..1 attr This is the role of the assigned Port in the given context.

**Table C.54: RoleBasedPortAssignment**

<span id="page-323-4"></span>5

324 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Aggregated by* NvBlockDescriptor.clientServerPort, SwcServiceDependency.assignedPort

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

*Note* This represents the arguments for a rule-based value specification.

<span id="page-323-0"></span>Possible Use Case: Rapid Prototyping solutions in which additional communication buffers and switches are implemented in the RTE that allow to switch between the usage of the original and the bypass buffers. The different buffers and the switch can be represented by McDataInstances (in order to be

[RptExecutionContext](#page-206-1) \* ref Determines the executionContext in which the McData

assignment.

global buffer is valid.

Assignment.role attribute are:

• RpEnablerFlag

• BufferOf

ValueSpecification which may subject to variability. The latest binding time of the VariationPoint shall be pre

that is either numerical or text which existence is subject

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=30

calculated the values. **Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=40

atp.Splitkey=arguments, arguments.variationPoint.short

determines until which size the rule shall fill the values.

Specification. The rule determines the calculation specification according which the arguments are used to

atp.Splitkey=vtf, vtf.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

v Numerical 0..1 attr This represents a numerical value for the RuleBased

<span id="page-324-3"></span>vf Numerical 0..1 attr This represents a numerical value for the RuleBased

vt VerbatimString 0..1 attr This represents a textual value for the RuleBasedValue

<span id="page-324-0"></span>vtf [NumericalOrText](#page-317-1) 0..1 aggr This aggregation represents the ability to provide a value

<span id="page-324-1"></span>**Table C.55: RuleArguments**

*Note* This meta-class is used to support a rule-based initialization approach for data types with an array-nature

*Aggregated by* NumericalRuleBasedValueSpecification.ruleBasedValues, RuleBasedAxisCont.ruleBasedValues, Rule

<span id="page-324-2"></span>arguments [RuleArguments](#page-323-4) 0..1 aggr This represents the arguments for the RuleBasedValue

maxSizeToFill Integer 0..1 attr If a rule is chosen which does not fill until the end, this

rule Identifier 0..1 attr This denotes the name of the rule of the RuleBasedValue

**Table C.56: RuleBasedValueSpecification**

325 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

PrimitiveDataType (which also boils down to an array-nature).

ValueSpecification.

**Stereotypes:** atpVariation

CompileTime.

Specification.

to variability.

(ApplicationArrayDataType and ImplementationDataType of category ARRAY) or a compound Application

Specification.

**Tags:**

Label

**Tags:**

*Class* <<atpMixed>> **RuleArguments**

*Class* **RuleBasedValueSpecification**

*Base ARObject*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

BasedValueCont.ruleBasedValues *Attribute Type Mult. Kind Note*

*Aggregated by* [RuleBasedValueSpecification.](#page-324-1)[arguments](#page-324-2)

*Attribute Type Mult. Kind Note*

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

PortPrototype. The result is passed back to the application by means of an argument in the function

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

atp.Splitkey=dataReceivePointByArgument.shortName, dataReceivePointByArgument.variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Class* **RunnableEntity**

<span id="page-325-3"></span>argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

<span id="page-325-2"></span>dataRead Access

<span id="page-325-1"></span>dataReceive PointBy Argument

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Referrable*, *[Referrable](#page-322-1)*

RunnableEntity Argument

<span id="page-325-5"></span>[AsynchronousServer](#page-298-1) [CallResultPoint](#page-298-1)

*Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-337-0)[runnable](#page-340-1) *Attribute Type Mult. Kind Note*

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[ExecutableEntity](#page-72-0)*, *[Identifiable](#page-312-0)*, *Multilanguage*

<span id="page-325-0"></span>Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

Point.shortLabel

form of concurrency.

**Tags:**

<span id="page-325-4"></span>Boolean 0..1 attr If the value of this attribute is set to "true" the enclosing

[VariableAccess](#page-343-1) \* aggr RunnableEntity has implicit read access to dataElement

**Tags:**

[VariableAccess](#page-343-1) \* aggr RunnableEntity has explicit read access to dataElement

signature.

**Tags:**

5

326 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

implementation.

PortPrototype.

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

<span id="page-326-0"></span>[VariableAccess](#page-343-1) \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

PortPrototype.

**Tags:**

**Tags:**

[VariableAccess](#page-343-1) \* aggr RunnableEntity has implicit write access to dataElement

**Tags:**

<span id="page-326-3"></span>[ExternalTriggeringPoint](#page-309-0) \* aggr The aggregation of ExternalTriggeringPoint is subject to

**Tags:**

<span id="page-326-4"></span>[InternalTriggeringPoint](#page-316-0) \* aggr The aggregation of InternalTriggeringPoint is subject to

**Tags:**

5

327 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

implementation.

PortPrototype.

<span id="page-326-1"></span>dataSendPoint [VariableAccess](#page-343-1) \* aggr RunnableEntity has explicit write access to dataElement

*Class* **RunnableEntity**

dataReceive PointByValue

<span id="page-326-2"></span>dataWrite Access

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

[ModeAccessPoint](#page-316-1) \* aggr The runnable has a mode access point. The aggregation

**Tags:**

[ModeSwitchPoint](#page-317-0) \* aggr The runnable has a mode switch point. The aggregation

**Tags:**

[ParameterAccess](#page-319-0) \* aggr The presence of a ParameterAccess implies that a

Prototype.

**Tags:**

[VariableAccess](#page-343-1) \* aggr The presence of a readLocalVariable implies that a

**Tags:**

**Tags:**

5

328 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-327-4"></span>serverCallPoint [ServerCallPoint](#page-328-0) \* aggr The RunnableEntity has a ServerCallPoint. The

implementation.

the implementation.

*Class* **RunnableEntity**

<span id="page-327-1"></span>modeAccess Point

<span id="page-327-2"></span>modeSwitch Point

<span id="page-327-3"></span>parameter Access

<span id="page-327-0"></span>readLocal Variable

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

atp.Splitkey=writtenLocalVariable.shortName, written

associated with dataElements of the enclosing Sender

**InstanceRef implemented by:**ROperationInAtomicSwc

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

LocalVariable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

required during the RTE contract phase.

explicitInterRunnableVariable.

4

<span id="page-328-4"></span>symbol CIdentifier 0..1 attr The symbol describing this RunnableEntity's entry point.

[VariableAccess](#page-343-1) \* aggr The presence of a writtenLocalVariable implies that a

**Tags:**

*DataInterface*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-322-1)*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

ReceiverInterface

InstanceRef

<span id="page-328-3"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

<span id="page-328-0"></span>**Table C.58: SenderReceiverInterface**

*Note* If a RunnableEntity owns a ServerCallPoint it is entitled to invoke a particular ClientServerOperation of a

5

329 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ServerCall

specific RPortPrototype of the corresponding AtomicSwComponentType *Base ARObject*, *[AbstractAccessPoint](#page-59-0)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*,

operation [ClientServerOperation](#page-303-0) 0..1 iref The operation that is called by this runnable.

<span id="page-328-2"></span>**Table C.57: RunnableEntity**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-109-0) \* aggr The data elements of this SenderReceiverInterface.

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

*Class* **SenderReceiverInterface**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class ServerCallPoint* (abstract)

invalidation Policy

Set

metaDataItem

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *[Referrable](#page-322-1) Subclasses* AsynchronousServerCallPoint, SynchronousServerCallPoint *Aggregated by AtpClassifier*.atpFeature, [RunnableEntity](#page-325-0)[.serverCallPoint](#page-327-4) *Attribute Type Mult. Kind Note*

<span id="page-328-1"></span>writtenLocal Variable

returns with an error message. It depends on the call type (synchronous or asynchronous) how this is reported.

4

<span id="page-329-0"></span>**Table C.59: ServerCallPoint**

*Note* ServiceSwComponentType is used for configuring services for a given ECU. Instances of this class are

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtomicSwComponentType](#page-298-0)*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-329-2"></span>**Table C.60: ServiceSwComponentType**

*Note* This represents a String in which white-space shall be normalized before processing. For example: in

• consecutive white-space (blank, cr, lf, tab) needs to be replaced by one blank.

<span id="page-329-1"></span>**Table C.61: String**

*Base [ARElement](#page-295-1)*, *ARObject*, *[AtpBlueprint](#page-299-0)*, *AtpBlueprintable*, *BaseType*, *CollectableElement*, *[Identifiable](#page-312-0)*,

**Table C.62: SwBaseType**

330 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

• leading and trailing white-space needs to be removed

only to be created in ECU Configuration phase for the specific purpose of the service configuration.

*Type*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-322-1)*, *Sw*

timeout [TimeValue](#page-343-2) 0..1 attr Time in seconds before the server call times out and

*Class ServerCallPoint* (abstract)

*Class* **ServiceSwComponentType**

*ComponentType*

*Attribute Type Mult. Kind Note* – – – – –

order to compare two Strings:

xml.xsd.customType=STRING

*Attribute Type Mult. Kind Note* – – – – –

*Note* This meta-class represents a base type used within ECU software. **Tags:**atp.recommendedPackage=BaseTypes

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-322-1)*

xml.xsd.type=string

*Package* M2::MSR::AsamHdo::BaseTypes

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

**Tags:**

*Class* **SwBaseType**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Primitive* **String**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:**atp.recommendedPackage=SwComponentTypes

software component that do not fit in the other chapters. Note that this is subject to variation because Chapter aggregations in the role chapter are variant within the

documentation in general.

vh.latestBindingTime=postBuild

**Tags:**

Chapter 0..1 aggr This element contains calibration instructions and hints

**Tags:**

CARB. **Tags:**

Chapter 0..1 aggr This element contains general information about

5

331 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:**

swCarbDoc Chapter 0..1 aggr This element records the documentation requested by

Point.shortLabel

xml.roleElement=true xml.roleWrapperElement=false xml.sequenceOffset=100 xml.typeElement=false

for a calibration engineer.

xml.roleElement=true xml.sequenceOffset=60 xml.typeElement=false

xml.roleElement=true xml.sequenceOffset=80 xml.typeElement=false

xml.roleElement=true xml.sequenceOffset=75 xml.typeElement=false

diagnostics issues within the component.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=chapter.shortName, chapter.variation

*Enumeration* **SwCalibrationAccessEnum**

*Class* **SwComponentDocumentation**

FSX.

*Base ARObject*

swCalibration Notes

swDiagnostics Notes

*Literal Description*

*Package* M2::MSR::DataDictionary::DataDefProperties

<span id="page-330-2"></span><span id="page-330-1"></span>[DefProps.](#page-331-0)[swCalibrationAccess](#page-333-1)

<span id="page-330-4"></span>**Tags:**atp.EnumerationLiteralIndex=0 readOnly The element will only appear as read-only in an ASAP file. **Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

*Attribute Type Mult. Kind Note*

<span id="page-330-3"></span>readWrite The element will appear in the ASAP file with both read and write access.

*Note* Determines the access rights to a data object w.r.t. measurement and calibration.

notAccessible The element will not be accessible via MCD tools, i.e. will not appear in the ASAP file.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SoftwareComponentDocumentation

*Aggregated by* [ModeDeclarationGroupPrototype.](#page-44-0)[swCalibrationAccess,](#page-44-2) SwCalprmAxis.swCalibrationAccess, [SwData](#page-331-0)

<span id="page-330-0"></span>**Table C.63: SwCalibrationAccessEnum**

*Note* This class specifies the ability to write dedicated documentation to a component type according to ASAM

*Aggregated by* [BswModuleDescription.](#page-28-3)[bswModuleDocumentation,](#page-28-5) *SwComponentType*.swComponentDocumentation

chapter Chapter \* aggr These chapters provide additional information about the

functionality of this software component. This definition is more or less formal and is intended to be delivered from

software functionality of this software component. Expert

of the software functionality of this software component.

4

modeling tools.

xml.roleElement=true xml.sequenceOffset=20 xml.typeElement=false

xml.roleElement=true xml.sequenceOffset=30 xml.typeElement=false

xml.roleElement=true xml.sequenceOffset=70 xml.typeElement=false

<span id="page-331-0"></span>xml.roleElement=true xml.sequenceOffset=50 xml.typeElement=false

should write this description.

maintenance of the component.

**Tags:**

**Tags:**

Chapter 0..1 aggr This element contains information regarding the software

**Tags:**

**Tags:**

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

5

332 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

swFeatureDef Chapter 0..1 aggr This element contains the definition of the physical

swFeatureDesc Chapter 0..1 aggr This element contains the textual description of the

swTestDesc Chapter 0..1 aggr This element contains suggestions and hints for the test

**Table C.64: SwComponentDocumentation**

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

• Code generation policy provided by swRecordLayout

**Tags:**vh.latestBindingTime=codeGenerationTime

*Class* **SwComponentDocumentation**

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

TypeQualifier

invalidValue

*Base ARObject*

SwDataDefProps covers various aspects:

swMaintenance Notes

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

4

*[Prototype](#page-304-2)*[.swDataDefProps,](#page-305-2) DataPrototypeTransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, DiagnosticEnvDataElementCondition.swDataDefProps, Dlt Argument.networkRepresentation, [FlatInstanceDescriptor.](#page-310-0)[swDataDefProps,](#page-310-1) [ImplementationDataType](#page-315-0) [Element](#page-315-0)[.swDataDefProps,](#page-316-3) InstantiationDataDefProps.swDataDefProps, ISignal.networkRepresentation Props, [McDataInstance](#page-178-0)[.resultingProperties,](#page-178-1) [ParameterAccess](#page-319-0)[.swDataDefProps,](#page-319-4) PerInstanceMemory.sw DataDefProps, *ReceiverComSpec*.networkRepresentation, *SenderComSpec*.networkRepresentation, SomeipDataPrototypeTransformationProps.networkRepresentation, [SwPointerTargetProps.](#page-40-3)[swDataDef](#page-41-5) [Props,](#page-41-5) [SwServiceArg](#page-39-1)[.swDataDefProps,](#page-40-2) [SwSystemconst](#page-336-0)[.swDataDefProps,](#page-336-1) SystemSignal.physicalProps

<span id="page-332-1"></span>NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

**Tags:**xml.sequenceOffset=235

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=180

**Tags:**xml.sequenceOffset=190

**Tags:**xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

a base type directly

**Tags:**xml.sequenceOffset=215

refer to a base type directly

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

...) related to the current data object.

*Aggregated by [AutosarDataType](#page-300-2)*[.swDataDefProps,](#page-300-0) CompositeNetworkRepresentation.networkRepresentation, *[Data](#page-304-2)*

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType [SwBaseType](#page-329-1) 0..1 ref Base type associated with the containing data object.

compuMethod [CompuMethod](#page-304-1) 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

5

333 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

dataConstr DataConstr 0..1 ref Data constraint for this data object.

*Class* <<atpVariation>> **SwDataDefProps**

additionalNative TypeQualifier

display Presentation

<span id="page-332-0"></span>implementation DataType

*Attribute Type Mult. Kind Note*

DisplayPresentation

AbstractImplementation

Enum

DataType

added to or subtracted from the value of a DataPrototype

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

4

element.

section itself.

AddrMethod.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects. **Tags:**

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

5

334 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-333-0"></span>swImplPolicy [SwImplPolicyEnum](#page-335-0) 0..1 attr Implementation policy for this data object.

MCD system).

**Tags:**xml.sequenceOffset=255

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=33

**Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=200

xml.sequenceOffset=220 xml.typeElement=false

**Tags:**xml.sequenceOffset=230

xml.sequenceOffset=170 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

<span id="page-333-2"></span>invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod [SwAddrMethod](#page-146-0) 0..1 ref Addressing method related to this data object. Via an

swAlignment [AlignmentType](#page-146-3) 0..1 attr The attribute describes the intended typical alignment of

*Class* <<atpVariation>> **SwDataDefProps**

[SwCalibrationAccess](#page-330-1)

[Enum](#page-330-1)

swBit

Set

Representation

<span id="page-333-1"></span>swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

implicitly in the conversion formula).

according to the property "unit". **Tags:**xml.sequenceOffset=240

**Tags:**xml.sequenceOffset=250

have a swDataDependency . **Tags:**xml.sequenceOffset=260

**Tags:**xml.sequenceOffset=280

**Tags:**xml.sequenceOffset=290

**Tags:**xml.sequenceOffset=300

**Tags:**xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=80

another data object.

swIntendedResolution.

4

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

[SwPointerTargetProps](#page-40-3) 0..1 aggr Specifies that the containing data object is a pointer to

[MultidimensionalTime](#page-166-0) 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps [SwTextProps](#page-336-2) 0..1 aggr the specific properties if the data object is a text object.

<span id="page-334-2"></span>Numerical 0..1 attr This represents the size of a Value Block

5

335 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:**

*Class* <<atpVariation>> **SwDataDefProps**

swIntended Resolution

swInterpolation Method

swPointerTarget

<span id="page-334-0"></span>Props

swRecord Layout

<span id="page-334-1"></span>swRefresh Timing

<span id="page-334-3"></span>swValueBlock Size

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:**vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:**xml.sequenceOffset=355

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

4

unit Unit 0..1 ref Physical unit associated with the semantics of this data

<span id="page-335-0"></span>**Table C.65: SwDataDefProps**

*Note* Specifies the implementation strategy with respect to consistency mechanisms of variables.

*Aggregated by* [BswInternalTriggeringPoint.](#page-93-0)[swImplPolicy,](#page-93-3) [InternalTriggeringPoint](#page-316-0)[.swImplPolicy,](#page-316-4) [SwDataDefProps.](#page-331-0)[sw](#page-333-0)

<span id="page-335-1"></span>const forced implementation such that the running software within the ECU shall not modify it. For example

fixed This data element is fixed. In particular this indicates, that it might also be implemented e.g. as in

measurementPoint The data element is created for measurement purposes only. The data element is never read directly

this unconnection is guaranteed for measurementPoint data elements.

<span id="page-335-3"></span>queued The content of the data element is queued and the data element has 'event' semantics, i.e. data

<span id="page-335-2"></span>standard This is applicable for all kinds of data elements. For variable data prototypes the 'last is best'

semantics applies. For parameter there is no specific implementation directive.

**Table C.66: SwImplPolicyEnum**

336 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

implemented with the "const" modifier in C. This can be applied for parameters (not for those in

within the ECU software. In contrast to a "standard" data element in an unconnected provide port is,

elements are stored in a queue and all data elements are processed in 'first in first out' order. The queuing is intended to be implemented by RTE Generator. This value is not applicable for parameters.

Numerical \* attr This attribute is used to specify the dimensions of a value

on.

more than one dimension.

**Stereotypes:** atpVariation

**Tags:**xml.sequenceOffset=350

*Class* <<atpVariation>> **SwDataDefProps**

ApplicationPrimitive

*Package* M2::MSR::DataDictionary::DataDefProperties

place data, (#DEFINE).

[ImplPolicy,](#page-333-0) [Trigger.](#page-47-2)[swImplPolicy](#page-47-3)

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=3

**Tags:**atp.EnumerationLiteralIndex=4

NVRAM) as well as argument data prototypes.

DataType

*Enumeration* **SwImplPolicyEnum**

*Literal Description*

<span id="page-335-4"></span>swValueBlock SizeMult (ordered)

valueAxisData Type

constant. This supports to express the limits and optionally a conversion within the internal to physical

*Class* **SwSystemconst**

point.

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

*Class* **SwTextProps**

*Base ARObject*

arraySize Semantics

<span id="page-336-1"></span>swDataDef Props

constants.

*Package* M2::MSR::DataDictionary::SystemConstant

*PackageableElement*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mult. Kind Note*

parameters.

*Aggregated by* [SwDataDefProps.](#page-331-0)[swTextProps](#page-334-2)

Enum

ArraySizeSemantics

**Tags:**atp.recommendedPackage=SwSystemconsts

*Note* This element defines a system constant which serves an input to select a particular variation point. In

*Base [ARElement](#page-295-1)*, *ARObject*, *AtpDefinition*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*,

<span id="page-336-0"></span>particular a system constant serves as an operand of the binding function (swSyscond) in a Variation

Note that the binding process can only happen if a value was assigned to to the referenced system

[SwDataDefProps](#page-331-0) 0..1 aggr This denotes the data definition properties of the system

**Tags:**

DataType.

SAE J1939.

filler character.

Semantics.

Type.

<span id="page-336-2"></span>**Table C.67: SwSystemconst**

*Note* This meta-class expresses particular properties applicable to strings in variables or calibration

baseType [SwBaseType](#page-329-1) 0..1 ref This is the base type of one character in the string. In

swFillCharacter Integer 0..1 attr Filler character for text parameter to pad up to the

5

337 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

values by a compu method. **Stereotypes:** atpSplitable

atp.Splitkey=swDataDefProps xml.sequenceOffset=40

0..1 attr This attribute controls the semantics of the arraysize for

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=40

maximum length swMaxTextSize.

the array representing the string in an Implementation

particular this baseType denotes the intended encoding of the characters in the string on level of ApplicationData

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as

The usage of the fill character depends on the arraySize

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for Support of

size in bytes depends on the encoding in the

vh.latestBindingTime=preCompileTime

\* aggr Allows a definition of the size of the per-instance memory

objects, in this case PerInstanceMemory. **Stereotypes:** atpSplitable; atpVariation

MemorySize.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=perInstanceMemorySize, perInstance

potentially important at the time of integrating (in particular: linking) the application code with the RTE. The

semantics is that (if the association exists) the corresponding code has been created to fit to the vendor-mode RTE provided by this specific vendor. Attempting to integrate the code with another RTE generated in vendor mode is in general not possible.

for this implementation. The aggregation of PerInstance MemorySize is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

corresponding baseType. **Stereotypes:** atpVariation

xml.sequenceOffset=20

Implementation.

**Tags:**

[String](#page-329-2) 0..1 attr Identify a specific RTE vendor. This information is

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

<span id="page-337-0"></span>**Table C.69: SwcImplementation**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*, *[InternalBehavior](#page-66-0)*, *Multilanguage*

5

338 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

*Aggregated by [AtomicSwComponentType](#page-298-0)*[.internalBehavior,](#page-299-2) *AtpClassifier*.atpFeature

**Tags:**

4

<span id="page-337-3"></span>swMaxTextSize Integer 0..1 attr Specifies the maximum text size in characters. Note the

<span id="page-337-1"></span>**Table C.68: SwTextProps**

*Note* This meta-class represents a specialization of the general Implementation meta-class with respect to the

*Base [ARElement](#page-295-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-312-0)*, *[Implementation](#page-129-0)*, *MultilanguageReferrable*,

<span id="page-337-2"></span>behavior [SwcInternalBehavior](#page-337-0) 0..1 ref The internal behavior implemented by this

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcImplementation

**Tags:**atp.recommendedPackage=SwcImplementations

usage in application software.

*PackageableElement*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

PerInstanceMemory

*Class* **SwTextProps**

*Class* **SwcImplementation**

*Aggregated by* [ARPackage](#page-295-2)[.element](#page-296-1)

Size

*Class* **SwcInternalBehavior**

to.

*Referrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

perInstance MemorySize

required RTEVendor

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

[VariableDataPrototype](#page-109-0) \* aggr Defines an AUTOSAR typed memory-block that needs to

**Tags:**

InternalBehavior.

algorithms.

**Tags:**

Label

**Tags:**

[VariableDataPrototype](#page-109-0) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

5

339 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-338-2"></span>event [RTEEvent](#page-320-1) \* aggr This is a RTEEvent specified for the particular Swc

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

<span id="page-338-1"></span>arTypedPer Instance Memory

exclusiveArea Policy

<span id="page-338-0"></span>explicitInter Runnable Variable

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

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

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

[VariableDataPrototype](#page-109-0) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

**Tags:**

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

objects.

**Tags:**

5

340 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

*Class* **SwcInternalBehavior**

IncludedMode DeclarationGroupSet

Props

InstantiationDataDef

<span id="page-339-0"></span>implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

instantiation DataDefProps

perInstance Memory

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

Dependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

number of memory objects.

**Tags:**

**Tags:**

**Tags:**

Point.shortLabel

InternalBehavior.

Point.shortLabel

particular item.

ServiceNeeds.

Splitable>>.

**Tags:**

5

341 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of ports.

atp.Splitkey=portAPIOption, portAPIOption.variation

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

atp.Splitkey=runnable.shortName, runnable.variation

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is <<atp

atp.Splitkey=serviceDependency.shortName, service

4

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

<span id="page-340-1"></span>runnable [RunnableEntity](#page-325-0) \* aggr This is a RunnableEntity specified for the particular Swc

*Class* **SwcInternalBehavior**

<span id="page-340-0"></span>[ParameterData](#page-109-1) [Prototype](#page-109-1)

perInstance Parameter

service Dependency SwcService Dependency

between SwComponentPrototypes of the same Sw ComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

atp.Splitkey=sharedParameter.shortName, shared

**Tags:**atp.Splitkey=variationPointProxy.shortName

client-server communication in the System.

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

Communication and Topology.

Elements can be optional.

be referenced from the System Element.

**Stereotypes:** atpSplitable; atpVariation

Element.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=fibexElement.fibexElement, fibex

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

\* aggr Defines parameter(s) or characteristic value(s) shared

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

Parameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

**Tags:**

Boolean 0..1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX description specifying Communication and

ClientIdDefinitionSet \* ref Set of Client Identifiers that are used for inter-ECU

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in ContainerIPdus.

**Tags:**

<span id="page-341-1"></span>**Table C.70: SwcInternalBehavior**

*Note* The top level element of the System Description. The System description defines five major elements: Topology, Software, Communication, Mapping and Mapping Constraints.

RevisionLabelString 0..1 attr Version number of the Ecu Extract.

5

342 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

*Base [ARElement](#page-295-1)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-312-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-322-1)*

**Stereotypes:** atpSplitable

*Class* **SwcInternalBehavior**

<span id="page-341-0"></span>[ParameterData](#page-109-1) [Prototype](#page-109-1)

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

clientId DefinitionSet

containerIPdu HeaderByte Order

ecuExtract Version

*Class* **System**

*Package* M2::AUTOSARTemplates::SystemTemplate

*Aggregated by* [ARPackage](#page-295-2)[.element,](#page-296-1) *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=Systems

Topology.

Sets that are relevant in the context of the enclosing

atp.Splitkey=j1939SharedAddressCluster.shortName, j1939SharedAddressCluster.variationPoint.shortLabel

components to ECUs, mapping of data elements to

In order to support OEM / Tier 1 interaction and shared development for one common System this aggregation is atpSplitable and atpVariation. The content of System Mapping can be provided by several parties using different names for the SystemMapping.

This element is not required when the System description

atp.Splitkey=mapping.shortName, mapping.variation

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

\* ref This reference identifies the InterpolationRoutineMapping

address space for the routing of messages. **Stereotypes:** atpSplitable; atpVariation

\* aggr Collection of J1939Clusters that share a common

vh.latestBindingTime=postBuild

signals, and mapping constraints).

is used for a network-only use-case. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

4

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of SW

System.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Chapter \* aggr Possibility to provide additional documentation while

**Tags:**

5

343 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

atp.Status=draft

PositiveInteger 0..1 attr Length of the partial networking request release

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

swCluster CpSoftwareCluster \* ref CP Software Clusters of this System

Point.shortLabel

*Class* **System**

InterpolationRoutine MappingSet

J1939SharedAddress

RootSwComposition

Prototype

Cluster

interpolation Routine MappingSet

j1939Shared AddressCluster

pncVector Length

rootSoftware Composition

system Documentation

4

**Table C.71: System**

*Note* This primitive type is taken for expressing time values. The numerical value is supposed to be interpreted

<span id="page-343-0"></span>**Table C.72: TimeValue**

*Aggregated by* RuleBasedAxisCont.swArraysize, RuleBasedValueCont.swArraysize, SwAxisCont.swArraysize, [Sw](#page-39-1)

v Numerical 0..1 attr This is a particular numerical value without variation.

<span id="page-343-1"></span>**Table C.73: ValueList**

*Aggregated by AtpClassifier*.atpFeature, *ReceiverComSpec*.replaceWith, [RunnableEntity](#page-325-0)[.dataReadAccess,](#page-325-2) [Runnable](#page-325-0)

[AutosarVariableRef](#page-301-0) 0..1 aggr This denotes the accessed variable.

5

344 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[Entity.](#page-325-0)[dataReceivePointByArgument,](#page-325-1) [RunnableEntity.](#page-325-0)[dataReceivePointByValue,](#page-326-0) [RunnableEntity.](#page-325-0)[data](#page-326-1) [SendPoint,](#page-326-1) [RunnableEntity.](#page-325-0)[dataWriteAccess,](#page-326-2) [RunnableEntity.](#page-325-0)[readLocalVariable,](#page-327-0) [RunnableEntity](#page-325-0)[.written](#page-328-1)

<span id="page-343-4"></span>vf (ordered) Numerical \* attr This is one entry in the list of numerical values

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements *Note* The presence of a VariableAccess implies that a RunnableEntity needs access to a VariableData

The kind of access is specified by the role in which the class is used. *Base ARObject*, *[AbstractAccessPoint](#page-59-0)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-312-0)*,

**Tags:**xml.sequenceOffset=30

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.roleElement=true xml.roleWrapperElement=false xml.typeElement=false xml.typeWrapperElement=false

**Tags:**

[ServiceArg.](#page-39-1)[swArraysize,](#page-40-5) SwValueCont.swArraysize

systemVersion RevisionLabelString 1 attr Version number of the System Description.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Class* **System**

*Primitive* **TimeValue**

**Tags:**

*Class* <<atpMixed>> **ValueList**

*Base ARObject*

*Class* **VariableAccess**

<span id="page-343-3"></span>accessed Variable

Prototype.

[LocalVariable](#page-328-1)

*MultilanguageReferrable*, *[Referrable](#page-322-1)*

*Attribute Type Mult. Kind Note*

<span id="page-343-2"></span>in the physical unit second.

xml.xsd.type=double

*Package* M2::MSR::DataDictionary::DataDefProperties *Note* This is a generic list of numerical values.

*Attribute Type Mult. Kind Note*

xml.xsd.customType=TIME-VALUE

corresponding communication. For example, it possible to express whether the communication is intended to cross the boundary of an ECU or whether it is intended not to

0..1 attr This attribute allows for constraining the scope of the

cross the boundary of a single partition.

4

**Table C.74: VariableAccess**

345 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **VariableAccess** scope VariableAccessScope Enum

This chapter describes the mapping of the ECU Configuration parameters (M1 model)

The relationships between BSWMDT and ECU Configuration are described in order to

• How shall a supplier use the information in a System Description in order to fulfill

• How is a tool vendor supposed to generate an ECU Configuration Description out of an ECU Extract of System Description and BSWMDs delivered for an ECU?

**Mapping Rule:** Textual description on how to transform between M2 and BSW do-

346 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• local: no mapping needed since parameter local to BSW

• partial: some data can be automatically mapped but not all

<span id="page-345-0"></span>**D Upstream Mapping**

onto the meta-classes and attributes of the BSWMDT.

the needs defined by the systems engineer?

Please note that the tables contain the following columns:

**BSW Description:** Description from the configuration document

**M2 Description:** Description from the upstream template definition

**M2 Parameter:** Name of the upstream template parameter

• full: all data can be automatically mapped

**BSW Context:** Reference to parameter container

**BSW Parameter:** Name of the BSW parameter

<span id="page-345-1"></span>**D.1 Introduction**

answer typical questions like:

**BSW Module:** Name of BSW module

**M2 Template:** The upstream templates

**BSW Type:** Type of parameter

mains

**Mapping Type:**

<span id="page-346-0"></span>**D.2 NvM**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

[storeEmergency](#page-233-2)

Needs.writingPriority.

priority. **M2 Parameter**

**Template Description**

**NvBlockNeeds.writingPriority:**

**NvBlockNeeds.storeEmergency:**

**BSW Module BSW Context**

**BSW Parameter BSW Type**

Specifies the abstract needs on the configuration of a single NVRAM Block.

Name = {capitalizedMip}\_{ServiceDependency.symbolicNameProps.symbol}.

**BSW Parameter BSW Type**

Defines the job priority for a NVRAM block (0 = Immediate priority).

In case the owner of the NvBlockNeeds is a BSW module then the NvMBlockDescriptor.short

NvMBlockJobPriority ECUC-INTEGER-PARAM-DEF

Requires the priority of writing this block in case of concurrent requests to write other blocks.

It is the integrators job to secure the value-monotonic assignment of writingPriority to NvMBlock JobPriority. This means that the lowest assigned value of writingPriority=MEDIUM shall be greater than highest assigned value of writingPriority=HIGH etc.If NvBlockNeeds.storeEmergency is set to True then NvMBlockJobPriority shall be 0 (Immediate priority). If NvBlockNeeds.storeEmergency

is set to False then the value of NvMBlockJobPriority depends on the value of NvBlock

descriptors are condensed in the NVRAM block descriptor table.

CommonStructure::ServiceNeeds::[NvBlockNeeds](#page-232-0)

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

NvMBlockDescriptor ECUC-PARAM-CONF-CONTAINER-DEF

Container for a management structure to configure the composition of a given NVRAM Block Management Type. Its multiplicity describes the number of configured NVRAM blocks, one block is required to be configured. The NVRAM block

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00061]

Defines whether or not the associated RAM Block shall be implicitly stored in case of ECU failure (e.g. loss of power) by the basic software. If the attribute storeEmergency is set to true the associated RAM Block shall be configured to have immediate

CommonStructure::ServiceNeeds::NvBlockNeeds.[writingPriority](#page-233-1), CommonStructure::ServiceNeeds::NvBlockNeeds[.](#page-233-2)

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00477]

347 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Mapping Rule Mapping Type**

NvM NvM

AUTOSAR CP R22-11

full

**BSW Module BSW Context**

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**Template Description**

NvM NvM/NvMBlockDescriptor

Reliability against data loss on the non-volatile medium.

BLOCK\_REDUNDANT. [constr\_1095] applies.

**BSW Module BSW Context**

**BSW Module BSW Context**

the last successful read or write job.

NvM NvM/NvMBlockDescriptor

true: if compare mechanism is used, false: otherwise

NvM NvM/NvMBlockDescriptor

true: if auto validation mechanism is used, false: otherwise

CommonStructure::ServiceNeeds::NvBlockNeeds.[reliability](#page-233-0)

**BSW Parameter BSW Type**

Defines the block management type for the NVRAM block.[SWS\_NvM\_00137]

**BSW Parameter BSW Type**

Defines whether the RAM Block shall be auto validated during shutdown phase.

If set to true the RAM Block shall be auto validated during shutdown phase.

**BSW Parameter BSW Type**

last successful read or write job in order to skip unnecessary NVRAM writings.

CommonStructure::ServiceNeeds::NvBlockNeeds.[useCRCCompMechanism](#page-233-4)

CommonStructure::ServiceNeeds::NvBlockNeeds.[useAutoValidationAtShutDown](#page-233-3)

NvMBlockManagementType ECUC-ENUMERATION-PARAM-DEF

if (reliability == errorDetection | noProtection) && nDataSets==0 then NvmBlockManagementType = NVM\_BLOCK\_NATIVE. if reliability == errorCorrection then NvmBlockManagementType = NVM\_

NvMBlockUseAutoValidation ECUC-BOOLEAN-PARAM-DEF

**Mapping Rule Mapping Type**

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00557]

Defines whether the CRC of the RAM Block shall be compared during a write job with the CRC which was calculated during

If set to true the CRC of the RAM Block shall be compared during a write job with the CRC which was calculated during the

5

348 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

1:1 mapping full

NvMBlockUseCRCCompMechanism ECUC-BOOLEAN-PARAM-DEF

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00062]

AUTOSAR CP R22-11

4

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00556]

Note: Configuring CRC for a block with immediate priority is not recommended, since the CRC calculation may extend over more than one NvM main function and this could increase the time of writing the immediate data significantly, thus defeating

**Mapping Rule Mapping Type**

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00552]

349 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00036]

**Mapping Rule Mapping Type**

1:1 mapping full

NvMBlockUseCrc ECUC-BOOLEAN-PARAM-DEF

true: CRC will be used for this NVRAM block. false: CRC will not be used for this NVRAM block.

reliability == errorCorrection | errorDetection means that NvmBlockUseCrc shall bet set to true,

NvMBlockUseSetRamBlockStatus ECUC-BOOLEAN-PARAM-DEF

Note: If NvMSetRamBlockStatusApi is disabled this configuration parameter shall be ignored. true: calling of NvMSetRamBlockStatus for this RAM block shall set the status of the RAM block.

If the value of NvBlockNeeds.ramBlockStatusControl is set to RamBlockStatusControlEnum.api the parameter shall be set to true. If the value of NvBlockNeeds.ramBlockStatusControl is set to

Defines CRC usage for the NVRAM block, i.e. memory space for CRC is reserved in RAM and NV memory.

**BSW Module BSW Context**

the purpose of immediate priority.

else NvmBlockUseCrc = false

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

NvM NvM/NvMBlockDescriptor

Reliability against data loss on the non-volatile medium.

CommonStructure::ServiceNeeds::NvBlockNeeds.[reliability](#page-233-0)

**BSW Parameter BSW Type**

Defines if NvMSetRamBlockStatusApi shall be used for this block or not.

false: calling of NvMSetRamBlockStatus for this RAM block shall be ignored.

This attribute defines how the management of the RAM Block status is controlled.

CommonStructure::ServiceNeeds::NvBlockNeeds.[ramBlockStatusControl](#page-232-2)

RamBlockStatusControlEnum.nvRamManager it shall be set to false.

**BSW Parameter BSW Type**

AUTOSAR CP R22-11

full

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

NvM NvM/NvMBlockDescriptor

**BSW Parameter BSW Type**

Defines if CRC (re)calculation for the permanent RAM Block is required.

CommonStructure::ServiceNeeds::NvBlockNeeds.[calcRamBlockCrc](#page-232-4)

**BSW Parameter BSW Type**

NvMNvBlockNum ECUC-INTEGER-PARAM-DEF

1 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_NATIVE 2 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_REDUNDANT

Defines the number of multiple NV blocks in a contiguous area according to the given block management type.

1-255 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_DATASET. The actual range is limited

5

350 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**BSW Description**

**Template Description**

false: no restriction **M2 Parameter**

**BSW Description**

block.

synchronization mechanism.

**Template Description**

**M2 Parameter**

**BSW Description**

according to SWS\_NvM\_00444.

NvM NvM/NvMBlockDescriptor

Defines an initial write protection of the NV block

CommonStructure::ServiceNeeds::NvBlockNeeds.[readonly](#page-232-3)

**BSW Parameter BSW Type**

NvMBlockWriteProt ECUC-BOOLEAN-PARAM-DEF

true: data of this NVRAM Block are write protected for normal operation (but protection can be disabled)

1:1 mapping full

NvMCalcRamBlockCrc ECUC-BOOLEAN-PARAM-DEF

Defines CRC (re)calculation for the permanent RAM block or NVRAM blocks which are configured to use explicit

true: CRC will be (re)calculated for this permanent RAM block. false: CRC will not be (re)calculated for this permanent RAM

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00119]

1:1 mapping full

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00033]

true: Initial block write protection is enabled. false: Initial block write protection is disabled.

4

Number of data sets to be provided by the NVRAM manager for this block. This is the total number of ROM Blocks and RAM

CommonStructure::ServiceNeeds::NvBlockNeeds.[nDataSets](#page-232-5), CommonStructure::ServiceNeeds::NvBlockNeeds[.](#page-233-0)

if (nDataSets == 0 && reliability ==noProtection | errorDetection) then NvMNvBlockNum = 1. if (n DataSets >0 && reliability ==noProtection | errorDetection) then NvMNvBlockNum = nDataSets.

NvMResistantToChangedSw ECUC-BOOLEAN-PARAM-DEF

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00480]

Defines whether a NVRAM block shall be treated resistant to configuration changes or not. If there is no default data available at configuration time then the application shall be responsible for providing the default initialization data. In this case the application has to use NvM\_GetErrorStatus()to be able to distinguish between first initialization and corrupted data. true: NVRAM block is resistant to changed software. false: NVRAM block is not resistant to changed software.

Defines whether an NVRAM Block shall be treated resistant to configuration changes (true) or not (false). For details how to

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00483]

1:1 Mapping full

**Template Description NvBlockNeeds.nDataSets:**

**NvBlockNeeds.reliability:**

**BSW Module BSW Context**

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

NvM NvM/NvMBlockDescriptor

**BSW Parameter BSW Type**

handle initialization in the latter case, please refer to the NVRAM specification.

CommonStructure::ServiceNeeds::NvBlockNeeds.[resistantToChangedSw](#page-233-5)

**BSW Parameter BSW Type**

NvMRomBlockNum ECUC-INTEGER-PARAM-DEF

0-1 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_NATIVE 0-1 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_REDUNDANT

Defines the number of multiple ROM blocks in a contiguous area according to the given block management type.

0-254 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_DATASET. The actual range is limited

5

351 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Reliability against data loss on the non-volatile medium.

Blocks.

**M2 Parameter**

[reliability](#page-233-0)

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

according to SWS\_NvM\_00444.

AUTOSAR CP R22-11

4 Number of ROM Blocks to be provided by the NVRAM manager for this block. Please note that these multiple ROM Blocks

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00485]

Defines whether a NVRAM block shall be processed during NvM\_ReadAll or not. This configuration parameter has only influence on those NVRAM blocks which are configured to have a permanent RAM block or which are configured to use

true: NVRAM block shall be processed by NvM\_ReadAll false: NVRAM block shall not be processed by NvM\_ReadAll

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00117]

Defines whether a NVRAM block shall be processed during NvM\_WriteAll or not. This configuration parameter has only influence on those NVRAM blocks which are configured to have a permanent RAM block or which are configured to use

true: NVRAM block shall be processed by NvM\_WriteAll false: NVRAM block shall not be processed by NvM\_WriteAll

Defines whether or not the associated RAM Block shall be implicitly stored during shutdown by the basic software.

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00549]

352 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

1:1 Mapping full

Defines whether the associated RAM Block shall be implicitly restored during startup by the basic software.

1:1 Mapping full

NvMSelectBlockForWriteAll ECUC-BOOLEAN-PARAM-DEF

1:1 mapping full

NvMSelectBlockForReadAll ECUC-BOOLEAN-PARAM-DEF

are given in a contiguous area.

**BSW Module BSW Context**

explicit synchronization mechanism.

**BSW Module BSW Context**

explicit synchronization mechanism.

NvM NvM/NvMBlockDescriptor

NvM NvM/NvMBlockDescriptor

**BSW Parameter BSW Type**

CommonStructure::ServiceNeeds::NvBlockNeeds.[restoreAtStart](#page-233-6)

**BSW Parameter BSW Type**

CommonStructure::ServiceNeeds::NvBlockNeeds.[storeAtShutdown](#page-233-7)

CommonStructure::ServiceNeeds::NvBlockNeeds.[nRomBlocks](#page-232-6)

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Module BSW Context**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

by the software-component. false: No such restriction.

NvM NvM/NvMBlockDescriptor

Defines if the Static Block ID check is enabled.

**BSW Module BSW Context**

Defines write protection after first write:

**BSW Module BSW Context**

Defines if Write Verification is enabled.

NvM NvM/NvMBlockDescriptor

NvM NvM/NvMBlockDescriptor

true: Defines write protection after first write is enabled. false: Defines write protection after first write is disabled.

CommonStructure::ServiceNeeds::NvBlockNeeds.[writeOnlyOnce](#page-233-8)

**BSW Parameter BSW Type**

false: Write verification is disabled. true: Write Verification is enabled.

Defines if the Static Block Id check shall be enabled.

**BSW Parameter BSW Type**

false: Static Block ID check is disabled. true: Static Block ID check is enabled.

CommonStructure::ServiceNeeds::NvBlockNeeds.[checkStaticBlockId](#page-232-7)

**BSW Parameter BSW Type**

NvMStaticBlockIDCheck ECUC-BOOLEAN-PARAM-DEF

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00532]

Defines write protection after first write. The NVRAM manager sets the write protection bit either after the NV block was written the first time or if the block was already written and it is detected as valid and consistent during a read for it.

true: This block is prevented from being changed/erased or being replaced with the default ROM data after first initialization

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00072]

5

353 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

1:1 mapping full

NvMWriteVerification ECUC-BOOLEAN-PARAM-DEF

1:1 mapping full

NvMWriteBlockOnce ECUC-BOOLEAN-PARAM-DEF

4

**Mapping Rule Mapping Type**

This parameter shall contain the acceptable amount of reference cycles with incorrect/failed alive supervisions for this

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_WdgM\_-

This container collects all common (mode-independent) parameters of a Supervised Entity to be supervised by the Watchdog

Note that this value has to be recalculated with respect to the WdgM's own cycle time for ECU configuration.

1:1 full

WdgMSupervisedEntity ECUC-PARAM-CONF-CONTAINER-DEF

Specifies the abstract needs on the configuration of the Watchdog Manager for one specific Supervised Entity.

In case the owner of the SupervisedEntityNeeds is a BSW module then the WdgMSupervised Entity.shortName = {capitalizedMip}\_{ServiceDependency.symbolicNameProps.symbol}.

**Mapping Rule Mapping Type**

5

354 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Number of consecutive failed alive cycles for this SupervisedEntity which shall be tolerated until the supervision status of the

**Mapping Status ECUC Parameter ID** valid [ECUC\_NvM\_00534]

1:1 mapping full

WdgM WdgM/WdgMConfigSet/WdgMMode/WdgMLocalStatusParams

SupervisedEntity is set to WDGM\_ALIVE\_EXPIRED (see SWS WdgM for more details).

CommonStructure::ServiceNeeds::SupervisedEntityNeeds.[toleratedFailedCycles](#page-235-1)

**BSW Parameter BSW Type**

CommonStructure::ServiceNeeds::[SupervisedEntityNeeds](#page-235-0)

WdgMFailedAliveSupervisionRefCycleTol ECUC-INTEGER-PARAM-DEF

**BSW Parameter BSW Type**

Defines if Write Verification shall be enabled for this NVRAM Block.

CommonStructure::ServiceNeeds::NvBlockNeeds.[writeVerification](#page-233-9)

**M2 Parameter**

<span id="page-353-0"></span>**D.3 WdgM**

**BSW Description**

Supervised Entity. **Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

Manager.

**M2 Parameter**

**BSW Module BSW Context**

**BSW Module BSW Context** WdgM WdgM/WdgMGeneral AUTOSAR CP R22-11

00327]

4 **Mapping Status ECUC Parameter ID** valid [ECUC\_WdgM\_-

WdgMCheckpoint ECUC-PARAM-CONF-CONTAINER-DEF

This container collects all Checkpoints of this Supervised Entity. Each Supervised Entity has at least one Checkpoint.

**Mapping Rule Mapping Type**

Specifies the abstract needs on the configuration of the Watchdog Manager to support a Checkpoint for a Supervised Entity.

**Mapping Status ECUC Parameter ID** valid [ECUC\_WdgM\_-

**BSW Module BSW Context**

**BSW Description**

**M2 Parameter**

<span id="page-354-0"></span>**D.4 Dcm**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Module BSW Context**

**Template Description**

WdgM WdgM/WdgMGeneral/WdgMSupervisedEntity **BSW Parameter BSW Type**

CommonStructure::ServiceNeeds::[SupervisedEntityCheckpointNeeds](#page-255-0)

Dcm Dcm/DcmConfigSet/DcmDsp/DcmDspData **BSW Parameter BSW Type**

This parameter is related to the interface Xxx\_FreezeCurrentState.

**DiagnosticServiceSwMapping.mappedBswServiceDependency:**

**DiagnosticIoControlNeeds.freezeCurrentStateSupported:**

In case the owner of the SupervisedEntityCheckpointNeeds is a BSW module then the Wdg MCheckpoint.shortName = {capitalizedMip}\_{ServiceDependency.symbolicNameProps.symbol}.

DcmDspDataFreezeCurrentStateFnc ECUC-FUNCTION-NAME-DEF

This attribute determines, if the referenced port supports temporary freezing of I/O value.

Function name to request to application to freeze the current state of an IOControl. (FreezeCurrentState-function).

This is supposed to represent a reference to a BswServiceDependency. the latter is not derived from Referrable and therefore this detour needs to be implemented to still let BswServiceDependency become the target of a reference.

**Mapping Status ECUC Parameter ID** valid [ECUC\_Dcm\_00674]

355 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

CommonStructure::ServiceNeeds::DiagnosticIoControlNeeds.[freezeCurrentStateSupported](#page-249-3), Diagnostic Extract::DiagnosticMapping::ServiceMapping::DiagnosticServiceSwMapping.mappedBswServiceDependency **Mapping Rule Mapping Type**

It could be possible to get the FNC name via BswServiceDependency full

AUTOSAR CP R22-11

00303]

full

00305]

**BSW Module BSW Context**

**BSW Description**

as IN parameter. **Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

operation.

**M2 Parameter**

**BSW Description**

**Template Description**

valid

valid

obtain the result of the request.

**BSW Module BSW Context**

obtain the result of the request or handle error code.

**BSW Module BSW Context**

Status parameter is not existing in the prototype.

Dcm Dcm/DcmConfigSet/DcmDsp/DcmDspData/DcmDspDataUsePort

USE\_DATA\_ASYNCH\_FNC ECUC-ENUMERATION-LITERAL-DEF

CommonStructure::ServiceNeeds::DiagnosticProcessingStyleEnum.[processingStyleAsynchronous](#page-248-3)

DiagnosticServiceSwMapping is having a BswServiceDependency and ServiceNeeds::Diagnostic

Dcm Dcm/DcmConfigSet/DcmDsp/DcmDspData/DcmDspDataUsePort

USE\_DATA\_ASYNCH\_FNC\_ERROR ECUC-ENUMERATION-LITERAL-DEF

DiagnosticServiceSwMapping is having a BswServiceDependency and ServiceNeeds::Diagnostic

Dcm Dcm/DcmConfigSet/DcmDsp/DcmDspData/DcmDspDataUsePort

USE\_DATA\_SYNCH\_FNC ECUC-ENUMERATION-LITERAL-DEF

**BSW Parameter BSW Type**

ProcessingStyleEnum is equal to processingStyleAsynchronousWithError

**BSW Parameter BSW Type**

The DCM will access the Data using the functions that are defined in parameters of type EcucFunctionNameDef (but without DcmDspDataReadDataLengthFnc) in the DcmDspData container. DCM\_E\_PENDING return is allowed. OpStatus is existing

The software-component processes the request in background but still the Dcm has to issue the call again to eventually

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID**

The DCM will access the Data using the functions that are defined in parameters of type EcucFunctionNameDef (but without DcmDspDataReadDataLengthFnc) in the DcmDspData container. DCM\_E\_PENDING return is allowed. OpStatus is existing as IN parameter. The parameter ErrorCode can be returned to allow the application to trigger a negative response during the

The software-component processes the request in background but still the Dcm has to issue the call again to eventually

CommonStructure::ServiceNeeds::DiagnosticProcessingStyleEnum.[processingStyleAsynchronousWithError](#page-248-4) **Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID**

The DCM will access the Data using the functions that are defined in parameters of type EcucFunctionNameDef (but without DcmDspDataReadDataLengthFnc) in the DcmDspData container. DCM\_E\_PENDING return value is not allowed and Op

5

356 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**BSW Parameter BSW Type**

ProcessingStyleEnum is equal to processingStyleAsynchronous

AUTOSAR CP R22-11

full

4

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID**

CommonStructure::ServiceNeeds::DiagnosticProcessingStyleEnum.[processingStyleSynchronous](#page-248-5)

DemEventParameter ECUC-PARAM-CONF-CONTAINER-DEF

Specifies the abstract needs on the configuration of the Diagnostic Event Manager for one diagnostic event. Its shortName can be regarded as a symbol identifying the diagnostic event from the viewpoint of the component or module which owns this

In case the diagnostic event specifies a production error, the shortName shall be the name of the production error.

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_Dem\_00661]

Indicates the reporting behavior of the BSW Module (DemEventKind == DEM\_EVENT\_KIND\_BSW) in order to determine the

5

357 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

CommonStructure::ServiceNeeds::[DiagnosticEventNeeds](#page-259-1), DiagnosticExtract::Dem::DiagnosticEvent::

DemReportBehavior ECUC-ENUMERATION-PARAM-DEF

In case the owner of the DiagnosticEventNeeds is a BSW module then the DemEvent Parameter.shortName = {capitalizedMip}\_{ServiceDependency.symbolicNameProps.symbol}.

DiagnosticServiceSwMapping is having a BswServiceDependency and ServiceNeeds::Diagnostic

The software-component is supposed to react synchronously on the request.

**BSW Parameter BSW Type**

This container contains the configuration (parameters) for events.

This element is used to configure DiagnosticEvents.

ProcessingStyleEnum is equal to processingStyleSynchronous

**M2 Parameter**

<span id="page-356-0"></span>**D.5 Dem**

**BSW Description**

**DiagnosticEvent:**

DiagnosticEvent

For DiagnosticEvent: 1:1

**BSW Description**

size of the reporting queue.

**Template Description**

**BSW Module BSW Context**

Dem Dem/DemConfigSet/DemEventParameter **BSW Parameter BSW Type**

If the parameter is not defined it means REPORT\_BEFORE\_INIT.

**M2 Parameter**

element.

**Template Description DiagnosticEventNeeds:**

**BSW Module BSW Context** Dem Dem/DemConfigSet

valid

AUTOSAR CP R22-11

full

4

**Mapping Rule Mapping Type**

**Mapping Rule Mapping Type**

**Mapping Rule Mapping Type**

DemRatio ECUC-PARAM-CONF-CONTAINER-DEF

**Mapping Status ECUC Parameter ID**

This container contains the OBD-specific in-use-monitor performance ratio configuration. It is related to a specific event, a

5

358 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Mapping Status ECUC Parameter ID**

**Mapping Status ECUC Parameter ID** valid [ECUC\_Dem\_00894]

1:1 mapping full

REPORT\_AFTER\_INIT ECUC-ENUMERATION-LITERAL-DEF

CommonStructure::ServiceNeeds::DiagnosticEventNeeds.reportBehavior

Dem Dem/DemConfigSet/DemEventParameter/DemReportBehavior

Dem Dem/DemConfigSet/DemEventParameter/DemReportBehavior

REPORT\_BEFORE\_INIT ECUC-ENUMERATION-LITERAL-DEF

**BSW Parameter BSW Type**

CommonStructure::ServiceNeeds::ReportBehaviorEnum.reportBeforeInit

**BSW Parameter BSW Type**

Indicates that the Event may be reported before Dem\_Init().

**BSW Parameter BSW Type**

CommonStructure::ServiceNeeds::ReportBehaviorEnum.reportAfterInit

Indicates that the Event will not be reported before Dem\_Init().

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

FID, and an IUMPR group. **Template Description**

valid

**Template Description**

valid

**Template Description**

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Module BSW Context** Dem Dem/DemGeneral AUTOSAR CP R22-11

full

4

Specifies the abstract needs of a component or module on the configuration of OBD Services in relation to a particular "ratio

CommonStructure::ServiceNeeds::ObdRatioServiceNeeds, DiagnosticExtract::Dem::DiagnosticEvent::

FiMFID ECUC-PARAM-CONF-CONTAINER-DEF

Specifies the abstract needs on the configuration of the Function Inhibition Manager for one Function Identifier (FID). This class currently contains no attributes. Its name can be regarded as a symbol identifying the FID from the viewpoint of the

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_FiM\_00039]

359 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

In case the owner of the ObdRatioServiceNeeds is a BSW module then the DemRatio.shortName

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_Dem\_00734]

**ObdRatioServiceNeeds:**

**DiagnosticIumprGroup:**

DiagnosticIumprGroup

**M2 Parameter**

<span id="page-358-0"></span>**D.6 FiM**

**BSW Description**

**M2 Parameter**

**Template Description FunctionInhibitionNeeds:**

monitoring" which is supported by this component or module.

This meta-class represents the ability to model a IUMPR groups.

= {capitalizedMip}\_{ServiceDependency.symbolicNameProps.symbol}.

**BSW Parameter BSW Type**

This meta-class represents a diagnostic function identifier (a.k.a. FID).

{capitalizedMip}\_{ServiceDependency.symbolicNameProps.symbol}.

CommonStructure::ServiceNeeds::[FunctionInhibitionNeeds](#page-238-3), DiagnosticExtract::Fim::

In case the owner of the FunctionInhibitionNeeds is a BSW module then the FiMFID.shortName=

For the DiagnosticIumprGroup the mapping rule is 1:1

**BSW Module BSW Context** FiM FiM/FiMConfigSet

This container includes symbolic names of all FIDs.

component or module which owns this class.

**DiagnosticFunctionIdentifier:**

DiagnosticFunctionIdentifier

AUTOSAR CP R22-11

full

<span id="page-359-0"></span>**D.7 ComM**

**BSW Description**

**M2 Parameter**

<span id="page-359-1"></span>**D.8 StbM**

**BSW Description**

**M2 Parameter**

**Template Description**

this GlobalTimeDomain

**BSW Module BSW Context**

StbM StbM

Communication modes. **Template Description**

**BSW Module BSW Context**

ComM ComM/ComMConfigSet

CommonStructure::ServiceNeeds::[ComMgrUserNeeds](#page-236-0)

{capitalizedMip}\_{ServiceDependency.symbolicNameProps.symbol}.

**BSW Parameter BSW Type**

This represents the ability to define a global time domain.

an instance of StbMSynchronizedTimeBase shall be created.

SystemTemplate::GlobalTime::GlobalTimeDomain

**BSW Parameter BSW Type**

ComMUser ECUC-PARAM-CONF-CONTAINER-DEF

Specifies the abstract needs on the configuration of the Communication Manager for one "user".

In case the owner of the ComMgrUserNeeds is a BSW module then the ComMUser.shortName =

StbMSynchronizedTimeBase ECUC-PARAM-CONF-CONTAINER-DEF

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_StbM\_00003]

360 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Synchronized time.base collects the information about a specific time-base provider within the system.

For each GlobalTimeDomain where - the configured Ecu is connected to as slave or - the configured Ecu is connected to as master if the Ecu is not in the role of a GlobalTimeGateway for

This container contains a list of identifiers that are needed to refer to a user in the system which is designated to request

**Mapping Rule Mapping Type**

**Mapping Status ECUC Parameter ID** valid [ECUC\_ComM\_-

AUTOSAR CP R22-11

full

00653]

<span id="page-360-0"></span>**E Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[1\]](#page-10-0).

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in the table consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

[AccessCountSet](#page-58-3)[.accessCount](#page-58-6) accessCount, accessCount.variationPoint.short

[ARPackage](#page-295-2)[.element](#page-296-1) element.shortName, element.variationPoint.short

[BswInternalBehavior](#page-67-0)[.arTypedPerInstanceMemory](#page-67-2) arTypedPerInstanceMemory.shortName, arTypedPer

[BswInternalBehavior](#page-67-0)[.bswPerInstanceMemoryPolicy](#page-67-3) bswPerInstanceMemoryPolicy, bswPerInstance

[BswInternalBehavior](#page-67-0)[.clientPolicy](#page-68-5) clientPolicy, clientPolicy.variationPoint.shortLabel [BswInternalBehavior](#page-67-0)[.distinguishedPartition](#page-68-4) distinguishedPartition.shortName, distinguished

[BswInternalBehavior](#page-67-0)[.entity](#page-68-0) entity.shortName, entity.variationPoint.shortLabel [BswInternalBehavior](#page-67-0)[.event](#page-68-2) event.shortName, event.variationPoint.shortLabel [BswInternalBehavior](#page-67-0)[.exclusiveAreaPolicy](#page-68-1) exclusiveAreaPolicy, exclusiveAreaPolicy.variation

[BswInternalBehavior](#page-67-0)[.internalTriggeringPointPolicy](#page-69-4) internalTriggeringPointPolicy, internalTriggeringPoint

[BswInternalBehavior](#page-67-0)[.modeReceiverPolicy](#page-69-1) modeReceiverPolicy, modeReceiverPolicy.variation

[BswInternalBehavior](#page-67-0)[.modeSenderPolicy](#page-69-0) modeSenderPolicy, modeSenderPolicy.variation

[BswInternalBehavior](#page-67-0)[.perInstanceParameter](#page-69-3) perInstanceParameter.shortName, perInstance

[BswInternalBehavior](#page-67-0)[.receptionPolicy](#page-69-2) receptionPolicy, receptionPolicy.variationPoint.short

[BswInternalBehavior](#page-67-0)[.schedulerNamePrefix](#page-70-0) schedulerNamePrefix.shortName, schedulerName

361 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[BswInternalBehavior](#page-67-0)[.sendPolicy](#page-70-4) sendPolicy, sendPolicy.variationPoint.shortLabel 5

[BswInternalBehavior](#page-67-0)[.parameterPolicy](#page-69-5) parameterPolicy, parameterPolicy.variation

[BswInternalBehavior](#page-67-0)[.releasedTriggerPolicy](#page-70-3) releasedTriggerPolicy, releasedTrigger

[ARPackage](#page-295-2)[.arPackage](#page-296-2) arPackage.shortName, arPackage.variation

[ArrayValueSpecification](#page-298-2)[.element](#page-298-3) element, element.variationPoint.shortLabel [BswEvent.](#page-90-0)[disabledInMode](#page-90-3) disabledInMode.contextModeDeclarationGroup,

[ARPackage](#page-295-2)[.referenceBase](#page-296-4) referenceBase.shortLabel

[BswInternalBehavior](#page-67-0)[.includedDataTypeSet](#page-68-6) includedDataTypeSet

[BswInternalBehavior](#page-67-0)[.includedModeDeclarationGroupSet](#page-68-7) includedModeDeclarationGroupSet [BswInternalBehavior](#page-67-0)[.internalTriggeringPoint](#page-68-3) internalTriggeringPoint.shortName, internal

Label

Label

Point.shortLabel

disabledInMode.targetMode

InstanceMemory.variationPoint.shortLabel

MemoryPolicy.variationPoint.shortLabel

TriggeringPoint.variationPoint.shortLabel

Policy.variationPoint.shortLabel

Parameter.variationPoint.shortLabel

Policy.variationPoint.shortLabel

Prefix.variationPoint.shortLabel

Partition.variationPoint.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Label

and the applicable value of the tagged value atp.Splitkey.

*Name of splitable element Splitkey*

Dependency.variationPoint.shortLabel

ModuleRef.variationPoint.shortLabel

Dependency.variationPoint.shortLabel

Entry.variationPoint.shortLabel

Entry.variationPoint.shortLabel

Group.variationPoint.shortLabel

Trigger.variationPoint.shortLabel

Group.variationPoint.shortLabel

Point.variationPoint.shortLabel

Point.variationPoint.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Label

Label

Label

Label

Label

Documentation.variationPoint.shortLabel

ClientServerEntry.variationPoint.shortLabel

ClientServerEntry.variationPoint.shortLabel

Prototype, accessedModeGroup.variationPoint.short

Prototype, managedModeGroup.variationPoint.short

Implementation.variationPoint.shortLabel

4

[BswInternalBehavior](#page-67-0)[.serviceDependency](#page-70-2) serviceDependency.ident.shortName, service

[BswModuleDependency](#page-49-0)[.targetModuleRef](#page-49-3) targetModuleRef.bswModuleDescription, target

[BswModuleDescription](#page-28-3)[.bswModuleDependency](#page-28-4) bswModuleDependency.shortName, bswModule

[BswModuleDescription](#page-28-3)[.implementedEntry](#page-29-1) implementedEntry.bswModuleEntry, implemented

[BswModuleDescription](#page-28-3)[.providedClientServerEntry](#page-29-4) providedClientServerEntry.shortName, provided

[BswModuleDescription](#page-28-3)[.providedData](#page-29-5) providedData.shortName, providedData.variation

[BswModuleDescription](#page-28-3)[.providedModeGroup](#page-30-0) providedModeGroup.shortName, providedMode

[BswModuleDescription](#page-28-3)[.requiredClientServerEntry](#page-30-2) requiredClientServerEntry.shortName, required

[BswModuleDescription](#page-28-3)[.requiredData](#page-30-3) requiredData.shortName, requiredData.variation

[BswModuleDescription](#page-28-3)[.requiredModeGroup](#page-31-0) requiredModeGroup.shortName, requiredMode

[BswModuleEntity](#page-72-1)[.accessedModeGroup](#page-73-1) accessedModeGroup.modeDeclarationGroup

[BswModuleDescription](#page-28-3)[.requiredTrigger](#page-31-1) requiredTrigger.shortName, requiredTrigger.variation

[BswModuleEntity](#page-72-1)[.activationPoint](#page-73-6) activationPoint.bswInternalTriggeringPoint, activation

[BswModuleEntity](#page-72-1)[.callPoint](#page-73-3) callPoint.shortName, callPoint.variationPoint.short

[BswModuleEntity](#page-72-1)[.dataSendPoint](#page-73-4) dataSendPoint.shortName, dataSendPoint.variation

[BswModuleEntry](#page-34-0)[.argument](#page-34-2) argument.shortName, argument.variationPoint.short

[BswServiceDependency.](#page-226-0)[assignedData](#page-226-4) assignedData, assignedData.variationPoint.short

[BswServiceDependency.](#page-226-0)[assignedEntryRole](#page-226-3) assignedEntryRole, assignedEntryRole.variation

5

362 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[Describable.](#page-305-3)[adminData](#page-305-4) adminData

[BswModuleEntity](#page-72-1)[.dataReceivePoint](#page-73-5) dataReceivePoint.shortName, dataReceive

[BswModuleEntity](#page-72-1)[.issuedTrigger](#page-73-2) issuedTrigger.trigger, issuedTrigger.variation

[BswModuleEntity](#page-72-1)[.managedModeGroup](#page-74-3) managedModeGroup.modeDeclarationGroup

[BswModuleDescription](#page-28-3)[.releasedTrigger](#page-30-1) releasedTrigger.shortName, released

[BswInternalBehavior](#page-67-0)[.triggerDirectImplementation](#page-70-1) triggerDirectImplementation, triggerDirect

[BswModuleDescription](#page-28-3)[.bswModuleDocumentation](#page-28-5) bswModuleDocumentation, bswModule

[BswModuleDescription](#page-28-3)[.expectedEntry](#page-29-2) expectedEntry.bswModuleEntry, expected

[BswInternalBehavior](#page-67-0)[.variationPointProxy](#page-70-5) variationPointProxy.shortName

[BswModuleDescription](#page-28-3)[.internalBehavior](#page-29-3) internalBehavior.shortName

*Name of splitable element Splitkey*

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Pattern)>

Pattern)>

Point.shortLabel

Instance.variationPoint.shortLabel

Manifest.variationPoint.shortLabel

Artifact.variationPoint.shortLabel

Artifact.variationPoint.shortLabel

Memory.variationPoint.shortLabel

AreaNestingOrder.variationPoint.shortLabel

GeneratorTool.variationPoint.shortLabel

4

[ErrorTracerNeeds](#page-264-0)[.tracedFailure](#page-264-1) tracedFailure.shortName, tracedFailure.variation

[ExecutableEntity.](#page-72-0)[canEnter](#page-72-6) canEnter.exclusiveArea, canEnter.variation

[Implementation.](#page-129-0)[generatedArtifact](#page-129-4) generatedArtifact.shortName, generated

[Implementation.](#page-129-0)[requiredArtifact](#page-129-5) requiredArtifact.shortName, required

[Implementation.](#page-129-0)[resourceConsumption](#page-130-5) resourceConsumption.shortName

[ImplementationDataType](#page-314-0)[.symbolProps](#page-315-1) symbolProps.shortName

[ImplementationDataTypeElement.](#page-315-0)[swDataDefProps](#page-316-3) swDataDefProps

[InternalBehavior](#page-66-0)[.constantValueMapping](#page-66-4) constantValueMapping [InternalBehavior](#page-66-0)[.dataTypeMapping](#page-66-5) dataTypeMapping

[McDataInstance](#page-178-0)[.resultingProperties](#page-178-1) resultingProperties

[McDataInstance](#page-178-0)[.symbol](#page-179-2) symbol [McFunction.](#page-187-0)[defCalprmSet](#page-187-1) defCalprmSet [McFunction.](#page-187-0)[inMeasurementSet](#page-187-2) inMeasurementSet [McFunction.](#page-187-0)[locMeasurementSet](#page-187-3) locMeasurementSet [McFunction.](#page-187-0)[outMeasurementSet](#page-187-4) outMeasurementSet [McFunction.](#page-187-0)[refCalprmSet](#page-187-5) refCalprmSet [McFunction.](#page-187-0)[subFunction](#page-187-6) subFunction

[Implementation.](#page-129-0)[requiredGeneratorTool](#page-130-6) requiredGeneratorTool.shortName, required

[ImplementationDataType](#page-314-0)[.subElement](#page-314-1) subElement.shortName, subElement.variation

[ImplementationDataTypeElement.](#page-315-0)[subElement](#page-316-2) subElement.shortName, subElement.variation

[InternalBehavior](#page-66-0)[.exclusiveArea](#page-66-1) exclusiveArea.shortName, exclusiveArea.variation

[InternalBehavior](#page-66-0)[.exclusiveAreaNestingOrder](#page-66-2) exclusiveAreaNestingOrder.shortName, exclusive

[InternalBehavior](#page-66-0)[.staticMemory](#page-67-1) staticMemory.shortName, staticMemory.variation

[McDataInstance](#page-178-0)[.subElement](#page-179-1) subElement.shortName, subElement.variation

[McFunctionDataRefSet.](#page-188-2)[flatMapEntry](#page-188-3) <Not applicable due to atpVariation (PropertySet

[McFunctionDataRefSet.](#page-188-2)[mcDataInstance](#page-188-4) <Not applicable due to atpVariation (PropertySet

[McSupportData](#page-173-1)[.emulationSupport](#page-173-5) emulationSupport, emulationSupport.variation

[McSupportData](#page-173-1)[.mcParameterInstance](#page-173-3) mcParameterInstance.shortName, mcParameter

5

363 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[InternalBehavior](#page-66-0)[.constantMemory](#page-66-3) constantMemory.shortName, constant

[ExecutableEntity.](#page-72-0)[runsInside](#page-72-7) runsInside.exclusiveArea, runsInside.variation

[Implementation.](#page-129-0)[buildActionManifest](#page-129-9) buildActionManifest.buildActionManifest, buildAction

*Name of splitable element Splitkey*

[Identifiable.](#page-312-0)[adminData](#page-313-1) adminData

[Implementation.](#page-129-0)[mcSupport](#page-129-7) mcSupport

Instance.variationPoint.shortLabel

Declaration.variationPoint.shortLabel

Section.variationPoint.shortLabel

Prefix.variationPoint.shortLabel

Entity.variationPoint.shortLabel

Point.variationPoint.shortLabel

checkpoints.variationPoint.shortLabel

Group.variationPoint.shortLabel

EntityEvent.variationPoint.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

4

[McSupportData](#page-173-1)[.mcVariableInstance](#page-173-4) mcVariableInstance.shortName, mcVariable

[ResourceConsumption](#page-139-0)[.accessCountSet](#page-139-1) accessCountSet, accessCountSet.variation

[ResourceConsumption](#page-139-0)[.heapUsage](#page-140-3) heapUsage.shortName, heapUsage.variation

[ResourceConsumption](#page-139-0)[.sectionNamePrefix](#page-140-1) sectionNamePrefix.shortName, sectionName

[ResourceConsumption](#page-139-0)[.stackUsage](#page-140-2) stackUsage.shortName, stackUsage.variation

[RptComponent](#page-200-1)[.rptExecutableEntity](#page-200-2) rptExecutableEntity.shortName, rptExecutable

[RptExecutableEntity.](#page-201-1)[rptRead](#page-201-4) rptRead, rptRead.variationPoint.shortLabel [RptExecutableEntity.](#page-201-1)[rptWrite](#page-201-5) rptWrite, rptWrite.variationPoint.shortLabel

[RptSupportData.](#page-199-0)[rptServicePoint](#page-199-4) rptServicePoint.shortName, rptService

[RuleArguments](#page-323-4)[.vtf](#page-324-0) vtf, vtf.variationPoint.shortLabel

[SwPointerTargetProps](#page-40-3)[.swDataDefProps](#page-41-5) swDataDefProps [SwServiceArg.](#page-39-1)[swDataDefProps](#page-40-2) swDataDefProps [SwSystemconst](#page-336-0)[.swDataDefProps](#page-336-1) swDataDefProps

[RptExecutableEntity.](#page-201-1)[rptExecutableEntityEvent](#page-201-2) rptExecutableEntityEvent.shortName, rptExecutable

[RptSupportData.](#page-199-0)[rptComponent](#page-199-3) rptComponent.shortName, rptComponent.variation

[RuleBasedValueSpecification.](#page-324-1)[arguments](#page-324-2) arguments, arguments.variationPoint.shortLabel [ServiceDependency](#page-226-1)[.assignedDataType](#page-226-5) assignedDataType, assignedDataType.variation

[SupervisedEntityNeeds](#page-235-0)[.checkpoints](#page-235-2) checkpoints.supervisedEntityCheckpointNeeds,

[SwcBswMapping.](#page-112-1)[runnableMapping](#page-112-2) runnableMapping, runnableMapping.variation

[SwcBswMapping.](#page-112-1)[synchronizedModeGroup](#page-112-5) synchronizedModeGroup, synchronizedMode

[SwcBswMapping.](#page-112-1)[synchronizedTrigger](#page-112-6) synchronizedTrigger, synchronizedTrigger.variation

**Table E.1: Usage of splitable elements**

364 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[ResourceConsumption](#page-139-0)[.memorySection](#page-140-0) memorySection.shortName, memory

[ResourceConsumption](#page-139-0)[.executionTime](#page-140-4) executionTime.shortName, executionTime.variation

[ModeDeclarationGroup.](#page-44-1)[modeDeclaration](#page-44-3) modeDeclaration.shortName, mode

[RecordValueSpecification](#page-321-1)[.field](#page-322-2) field, field.variationPoint.shortLabel

*Name of splitable element Splitkey*

[McSupportData](#page-173-1)[.rptSupportData](#page-173-6) rptSupportData

<span id="page-364-0"></span>**F Variation Points in the Scope of this Document**

applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[1\]](#page-10-0).

in the scope of this document.

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the table consists of the identification of the model element itself and the

For more information about the concept of variation points and how model elements

5

365 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Variation Point Latest Binding Time* [AccessCount.](#page-58-4)[value](#page-59-1) preCompileTime [AccessCountSet](#page-58-3)[.accessCount](#page-58-6) preCompileTime [ARPackage](#page-295-2)[.arPackage](#page-296-2) blueprintDerivationTime [ARPackage](#page-295-2)[.element](#page-296-1) systemDesignTime [ArrayValueSpecification](#page-298-2)[.element](#page-298-3) preCompileTime [BswInternalBehavior](#page-67-0)[.arTypedPerInstanceMemory](#page-67-2) preCompileTime [BswInternalBehavior](#page-67-0)[.bswPerInstanceMemoryPolicy](#page-67-3) preCompileTime [BswInternalBehavior](#page-67-0)[.clientPolicy](#page-68-5) preCompileTime [BswInternalBehavior](#page-67-0)[.distinguishedPartition](#page-68-4) preCompileTime [BswInternalBehavior](#page-67-0)[.entity](#page-68-0) preCompileTime [BswInternalBehavior](#page-67-0)[.event](#page-68-2) preCompileTime [BswInternalBehavior](#page-67-0)[.exclusiveAreaPolicy](#page-68-1) preCompileTime [BswInternalBehavior](#page-67-0)[.internalTriggeringPoint](#page-68-3) preCompileTime [BswInternalBehavior](#page-67-0)[.internalTriggeringPointPolicy](#page-69-4) preCompileTime [BswInternalBehavior](#page-67-0)[.modeReceiverPolicy](#page-69-1) preCompileTime [BswInternalBehavior](#page-67-0)[.modeSenderPolicy](#page-69-0) preCompileTime [BswInternalBehavior](#page-67-0)[.parameterPolicy](#page-69-5) preCompileTime [BswInternalBehavior](#page-67-0)[.perInstanceParameter](#page-69-3) preCompileTime [BswInternalBehavior](#page-67-0)[.receptionPolicy](#page-69-2) preCompileTime [BswInternalBehavior](#page-67-0)[.releasedTriggerPolicy](#page-70-3) preCompileTime [BswInternalBehavior](#page-67-0)[.schedulerNamePrefix](#page-70-0) preCompileTime [BswInternalBehavior](#page-67-0)[.sendPolicy](#page-70-4) preCompileTime [BswInternalBehavior](#page-67-0)[.serviceDependency](#page-70-2) preCompileTime [BswInternalBehavior](#page-67-0)[.triggerDirectImplementation](#page-70-1) preCompileTime [BswModuleDependency](#page-49-0)[.targetModuleRef](#page-49-3) preCompileTime [BswModuleDescription](#page-28-3)[.bswModuleDependency](#page-28-4) preCompileTime [BswModuleDescription](#page-28-3)[.bswModuleDocumentation](#page-28-5) preCompileTime [BswModuleDescription](#page-28-3)[.expectedEntry](#page-29-2) preCompileTime [BswModuleDescription](#page-28-3)[.implementedEntry](#page-29-1) preCompileTime [BswModuleDescription](#page-28-3)[.providedClientServerEntry](#page-29-4) preCompileTime [BswModuleDescription](#page-28-3)[.providedData](#page-29-5) preCompileTime [BswModuleDescription](#page-28-3)[.providedModeGroup](#page-30-0) preCompileTime [BswModuleDescription](#page-28-3)[.releasedTrigger](#page-30-1) preCompileTime [BswModuleDescription](#page-28-3)[.requiredClientServerEntry](#page-30-2) preCompileTime [BswModuleDescription](#page-28-3)[.requiredData](#page-30-3) preCompileTime

4

*Variation Point Latest Binding Time* [BswModuleDescription](#page-28-3)[.requiredModeGroup](#page-31-0) preCompileTime [BswModuleDescription](#page-28-3)[.requiredTrigger](#page-31-1) preCompileTime [BswModuleEntity](#page-72-1)[.accessedModeGroup](#page-73-1) preCompileTime [BswModuleEntity](#page-72-1)[.activationPoint](#page-73-6) preCompileTime [BswModuleEntity](#page-72-1)[.callPoint](#page-73-3) preCompileTime [BswModuleEntity](#page-72-1)[.dataReceivePoint](#page-73-5) preCompileTime [BswModuleEntity](#page-72-1)[.dataSendPoint](#page-73-4) preCompileTime [BswModuleEntity](#page-72-1)[.issuedTrigger](#page-73-2) preCompileTime [BswModuleEntity](#page-72-1)[.managedModeGroup](#page-74-3) preCompileTime [BswModuleEntry](#page-34-0)[.argument](#page-34-2) blueprintDerivationTime [BswServiceDependency.](#page-226-0)[assignedData](#page-226-4) preCompileTime [BswServiceDependency.](#page-226-0)[assignedEntryRole](#page-226-3) preCompileTime [DiagEventDebounceCounterBased](#page-260-1)[.counterDecrementStepSize](#page-260-2) preCompileTime [DiagEventDebounceCounterBased](#page-260-1)[.counterFailedThreshold](#page-260-3) preCompileTime [DiagEventDebounceCounterBased](#page-260-1)[.counterIncrementStepSize](#page-260-4) preCompileTime [DiagEventDebounceCounterBased](#page-260-1)[.counterJumpDown](#page-260-5) preCompileTime [DiagEventDebounceCounterBased](#page-260-1)[.counterJumpDownValue](#page-260-6) preCompileTime [DiagEventDebounceCounterBased](#page-260-1)[.counterJumpUp](#page-261-2) preCompileTime [DiagEventDebounceCounterBased](#page-260-1)[.counterJumpUpValue](#page-261-3) preCompileTime [DiagEventDebounceCounterBased](#page-260-1)[.counterPassedThreshold](#page-261-4) preCompileTime [DiagEventDebounceTimeBased.](#page-261-1)[timeBasedFdcThresholdStorageValue](#page-261-5) preCompileTime [DiagEventDebounceTimeBased.](#page-261-1)[timeFailedThreshold](#page-261-6) preCompileTime [DiagEventDebounceTimeBased.](#page-261-1)[timePassedThreshold](#page-261-7) preCompileTime [ErrorTracerNeeds](#page-264-0)[.tracedFailure](#page-264-1) preCompileTime [ExecutableEntity.](#page-72-0)[canEnter](#page-72-6) preCompileTime [ExecutableEntity.](#page-72-0)[runsInside](#page-72-7) preCompileTime [Implementation.](#page-129-0)[buildActionManifest](#page-129-9) codeGenerationTime [Implementation.](#page-129-0)[generatedArtifact](#page-129-4) preCompileTime [Implementation.](#page-129-0)[requiredArtifact](#page-129-5) preCompileTime [Implementation.](#page-129-0)[requiredGeneratorTool](#page-130-6) preCompileTime [ImplementationDataType](#page-314-0)[.subElement](#page-314-1) preCompileTime [ImplementationDataTypeElement.](#page-315-0)[arraySize](#page-315-2) preCompileTime [ImplementationDataTypeElement.](#page-315-0)[subElement](#page-316-2) preCompileTime [InternalBehavior](#page-66-0)[.constantMemory](#page-66-3) preCompileTime [InternalBehavior](#page-66-0)[.exclusiveArea](#page-66-1) preCompileTime [InternalBehavior](#page-66-0)[.exclusiveAreaNestingOrder](#page-66-2) preCompileTime [InternalBehavior](#page-66-0)[.staticMemory](#page-67-1) preCompileTime [McDataInstance](#page-178-0)[.subElement](#page-179-1) preCompileTime [McFunctionDataRefSet](#page-188-2) preCompileTime [McSupportData](#page-173-1)[.emulationSupport](#page-173-5) preCompileTime [McSupportData](#page-173-1)[.mcParameterInstance](#page-173-3) postBuild [McSupportData](#page-173-1)[.mcVariableInstance](#page-173-4) postBuild

[ModeDeclarationGroup.](#page-44-1)[modeDeclaration](#page-44-3) blueprintDerivationTime [NumericalOrText](#page-317-1)[.vf](#page-317-2) preCompileTime

5

366 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

4

**Table F.1: Usage of variation points**

367 of 367 Document ID 89: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Variation Point Latest Binding Time* [NumericalValueSpecification.](#page-317-3)[value](#page-318-3) preCompileTime [RecordValueSpecification](#page-321-1)[.field](#page-322-2) preCompileTime [ResourceConsumption](#page-139-0)[.accessCountSet](#page-139-1) preCompileTime [ResourceConsumption](#page-139-0)[.executionTime](#page-140-4) preCompileTime [ResourceConsumption](#page-139-0)[.heapUsage](#page-140-3) preCompileTime [ResourceConsumption](#page-139-0)[.memorySection](#page-140-0) preCompileTime [ResourceConsumption](#page-139-0)[.sectionNamePrefix](#page-140-1) preCompileTime [ResourceConsumption](#page-139-0)[.stackUsage](#page-140-2) preCompileTime [RptComponent](#page-200-1)[.rptExecutableEntity](#page-200-2) preCompileTime [RptExecutableEntity.](#page-201-1)[rptExecutableEntityEvent](#page-201-2) preCompileTime [RptExecutableEntity.](#page-201-1)[rptRead](#page-201-4) preCompileTime [RptExecutableEntity.](#page-201-1)[rptWrite](#page-201-5) preCompileTime [RptSupportData.](#page-199-0)[rptComponent](#page-199-3) preCompileTime [RptSupportData.](#page-199-0)[rptServicePoint](#page-199-4) preCompileTime [RuleArguments](#page-323-4)[.vf](#page-324-3) preCompileTime [RuleArguments](#page-323-4)[.vtf](#page-324-0) preCompileTime [RuleBasedValueSpecification.](#page-324-1)[arguments](#page-324-2) preCompileTime [ServiceDependency](#page-226-1)[.assignedDataType](#page-226-5) preCompileTime [SupervisedEntityNeeds](#page-235-0)[.checkpoints](#page-235-2) preCompileTime [SwcBswMapping.](#page-112-1)[runnableMapping](#page-112-2) preCompileTime [SwcBswMapping.](#page-112-1)[synchronizedModeGroup](#page-112-5) preCompileTime [SwcBswMapping.](#page-112-1)[synchronizedTrigger](#page-112-6) preCompileTime [SwDataDefProps](#page-331-0) codeGenerationTime [SwDataDefProps](#page-331-0)[.swValueBlockSize](#page-334-3) preCompileTime [SwDataDefProps](#page-331-0)[.swValueBlockSizeMult](#page-335-4) preCompileTime [SwTextProps.](#page-336-2)[swMaxTextSize](#page-337-3) preCompileTime [ValueList.](#page-343-0)[vf](#page-343-4) preCompileTime