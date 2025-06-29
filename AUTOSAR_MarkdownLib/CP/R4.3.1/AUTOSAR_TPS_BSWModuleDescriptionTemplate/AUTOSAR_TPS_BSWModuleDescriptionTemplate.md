• Added Use-Case description for

• Extended Use-Case descrpitions for

• Standarization of Rapid Prototyping

• Extended Use-Case descrpitions for

• Minor corrections / clarifications /

• Extended Upstream mapping for

• Added support for indexing of array

• Various fixes and clarifications

• Extended splitables for BSW • Added Use-Case descrpitions for

editorial changes; For details please refer to the ChangeDocumentation

• Improve Callout handling

OBD services

BSW modules • Editorial changes

BSW modules • Editorial changes

BSW modules • Editorial changes

• Editorial changes

• Editorial changes

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BSW

— AUTOSAR CONFIDENTIAL —

elements

Support

Description Template

**Document Title** Basic Software Module

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 089

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

1 of 346

• Meta-model extensions for multicore

• Meta-model extensions for functional modeling of measurement and

• Meta-model extensions for rapid

• Improved support for production

• Added appendix [C](#page-327-0) on Upstream

• Added several clarifications, examples and constraints • Improved support for AUTOSAR Services, memory mapping and

explanations and model attributes • Added hyper-links to requirements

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

• Added several clarifications,

prototyping use cases

and model elements

use cases

calibration

error modeling

Mapping

History

calibration

model

Section

etc.)

Template

calibration

description

• Layout adaptations

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Administration • Added OBD Features

— AUTOSAR CONFIDENTIAL —

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2 of 346

Administration

Administration

Administration

Administration

Administration

Administration • Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

2007-12-21 3.0.1 AUTOSAR

3 of 346

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

4 of 346

writing from the publisher.

[1 General Information](#page-11-0) 12

[2 Requirements Traceability](#page-16-0) 17

[3 Use Cases and Modeling Approach](#page-21-0) 22

[4 BSW Module Description Overview](#page-26-0) 27

[5 BSW Interface](#page-33-0) 34

[5.1 BSW Module Entry](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [5.2 BSW Mode Declaration](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [5.3 BSW Trigger Declaration](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [5.4 BSW Module Dependency](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [5.4.1 General](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [5.4.2 Dependency and Packages](#page-50-0) . . . . . . . . . . . . . . . . . . . 51 [5.4.3 Dependency: Examples and Constraints](#page-51-0) . . . . . . . . . . . 52 5.5 [BswModuleEntry](#page-52-0) Relationship Set . . . . . . . . . . . . . . . . . . . 53 [5.6 BSW Inter-Partition Interface](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [5.6.1 Overview](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [5.6.2 Client-Server](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [5.6.3 Sender-Receiver](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . 58 [5.7 Count Value Sets](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [5.7.1 Background](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [5.7.2 AccessCountSets](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . 59

[5.7.3 Definition of countProfile: DISTIN-](#page-61-0)

[6 BSW Behavior](#page-64-0) 65

— AUTOSAR CONFIDENTIAL —

[6.1 BSW Behavior Overview](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [6.2 BSW Module Entity](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [6.2.1 Overview](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [6.2.2 BSW Module Entity Attributes](#page-75-0) . . . . . . . . . . . . . . . . . 76 [6.2.3 BSW Module Entity Constraints](#page-76-0) . . . . . . . . . . . . . . . . 77 [6.2.4 BswCalledEntity](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [6.2.5 BswSchedulableEntity](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . 79

[5.7.4 Structuring of AccessCountSets](#page-62-0) . . . . . . . . . . . . . . . . 63

[GUISH\\_SINGULAR\\_ACCESSES](#page-61-0) . . . . . . . . . . . . . . . 62

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[3.1 Use Cases](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [3.2 Three Layer Approach](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.3 Several Implementations of the same BSW Module or BSW Cluster](#page-24-0) . . 25 [3.4 Relation to SwComponentType](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25

[1.1 Document Scope](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.2 Input Documents](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.3 Abbreviations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.4 Document Conventions](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Table of Contents**

5 of 346

[6.2.6 BswInterruptEntity](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . 79 [6.3 BSW Module Call Point](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [6.3.1 Overview](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [6.3.2 Direct Call Points](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . 81 [6.3.3 Client-Server Call Points](#page-81-0) . . . . . . . . . . . . . . . . . . . . 82 [6.4 BSW Sender-Receiver Data Access](#page-83-0) . . . . . . . . . . . . . . . . . . . 84 [6.5 BSW Exclusive Areas](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [6.6 BSW Scheduler Name Prefix](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . 89 [6.7 BSW Event](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [6.7.1 Overview](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [6.7.2 Timing and Background Events](#page-91-0) . . . . . . . . . . . . . . . . . 92 [6.7.3 Trigger Events](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [6.7.4 Mode Events](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [6.7.5 BSW Events for Client-Server Communication](#page-98-0) . . . . . . . . 99 [6.7.6 BSW Events for Sender-Receiver Communication](#page-99-0) . . . . . . 100 [6.8 Activation Reason of a BSW Module Entity](#page-100-0) . . . . . . . . . . . . . . . . 101 [6.9 BSW Communication Policy](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . 103 [6.10 BSW Local Data](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [6.11 Synchronization with a Corresponding SWC](#page-108-0) . . . . . . . . . . . . . . . 109 [6.12 BSW Behavior Distributed over Partitions](#page-114-0) . . . . . . . . . . . . . . . . 115

[7 BSW Implementation](#page-118-0) 119

[8 Implementation](#page-124-0) 125

[9 ResourceConsumption](#page-135-0) 136

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

6 of 346

[9.1 Static and Dynamic Resources](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . 136 [9.2 Resource consumption overview](#page-135-2) . . . . . . . . . . . . . . . . . . . . . 136 [9.3 Static Memory Needs](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [9.3.1 General](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [9.3.2 Memory Sections](#page-138-2) . . . . . . . . . . . . . . . . . . . . . . . . 139 [9.4 Dynamic Memory Needs](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [9.4.1 General](#page-149-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [9.4.2 Stack](#page-149-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [9.4.3 Heap](#page-152-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 153 [9.5 Execution Time](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 155

[7.1 Overview](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [7.2 Configuration Parameter Definitions and Values as Part of a BSWMD](#page-122-0) . 123

[8.1 Introduction](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [8.2 Implementation Description Overview](#page-124-2) . . . . . . . . . . . . . . . . . . . 125 [8.3 Assertions and Requirements](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . 128 [8.4 Implementation of a Software Component](#page-127-1) . . . . . . . . . . . . . . . . 128 [8.5 Linking to Code](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [8.6 Dependencies](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [8.7 Compiler](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [8.8 Linker](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [8.9 Build Action Manifest](#page-133-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134

[9.5.1 General](#page-154-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 155 [9.5.2 Preliminaries](#page-154-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 155 [9.5.3 Scope](#page-154-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 155 [9.5.3.1 Assertions Versus Requirements](#page-154-4) . . . . . . . . . . . 155 [9.5.3.2 In Scope](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.5.3.3 Out of Scope](#page-155-1) . . . . . . . . . . . . . . . . . . . . . . 156 [9.5.4 Background](#page-155-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.5.4.1 Dependency of the Execution Time on Hardware](#page-156-0) . . 157 [9.5.4.2 Dependency on Hardware State](#page-157-0) . . . . . . . . . . . 158 [9.5.4.3 Dependency on Logical Context](#page-157-1) . . . . . . . . . . . . 158 [9.5.4.4 Dependency on External Code](#page-157-2) . . . . . . . . . . . . 158 [9.5.5 Description-Model for the Execution Time](#page-158-0) . . . . . . . . . . . 159 [9.5.5.1 Detailed Structure of an Execution-Time Description](#page-158-1) 159 [9.5.5.2 ExecutionTime References an "ECU"](#page-161-0) . . . . . . . . . 162 [9.5.5.3 ExecutionTime Includes a HW-Configuration](#page-161-1) . . . . . 162 [9.5.5.4 ExecutionTime Includes a MemorySectionLocation](#page-162-0) . 163 [9.5.5.5 ExecutionTime Includes a SoftwareContext](#page-162-1) . . . . . 163 [9.5.5.6 Dependency on External Libraries](#page-163-0) . . . . . . . . . . 164 [9.5.5.7 Several Qualities of Execution Times](#page-163-1) . . . . . . . . . 164

[10 Measurement and Calibration Support](#page-167-0) 168

[10.1 Overview on McSupportData](#page-167-1) . . . . . . . . . . . . . . . . . . . . . . . 168 [10.2 Attributes for McSupportData](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . 173 [10.3 Support for Software Emulation of Calibration Data](#page-177-0) . . . . . . . . . . . 178 [10.4 Support for Functional Modeling of Measurement and Calibration](#page-182-0) . . . 183 [10.5 McSupportData for Rapid Prototyping](#page-187-0) . . . . . . . . . . . . . . . . . . 188 [10.6 Rapid Prototyping support data](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . 193 [10.6.1 Rapid Prototyping support for software components or basic](#page-192-1)

[software modules](#page-192-1) . . . . . . . . . . . . . . . . . . . . . . . . 193

[10.6.2 Differentiation of execution contexts](#page-198-0) . . . . . . . . . . . . . . 199

[11 BSW Variant Handling](#page-205-0) 206

[12 Implementation Conformance Statement](#page-211-0) 212

[13 BSW Service Needs](#page-216-0) 217

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

7 of 346

[13.1 Overview](#page-216-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 217 [13.2 Specific Service Needs](#page-222-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 223 [13.2.1 NvM Service Dependencies](#page-232-0) . . . . . . . . . . . . . . . . . . 233

[12.1 Background](#page-211-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 212 [12.2 Interface Level](#page-211-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 212 [12.3 Internal Behavior Level](#page-213-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 214 [12.4 Implementation Level](#page-213-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 214 [12.5 Configuration and Variants](#page-214-0) . . . . . . . . . . . . . . . . . . . . . . . . . 215

[11.1 BSW Interface Variation Points](#page-205-1) . . . . . . . . . . . . . . . . . . . . . . 206 [11.2 BSW Behavior Variation Points](#page-207-0) . . . . . . . . . . . . . . . . . . . . . . 208 [11.3 BSW Implementation Variation Points](#page-209-0) . . . . . . . . . . . . . . . . . . . 210

13.2.1.1 Nvm [Use Case: Permanent RAM Block](#page-232-1) . . . . . . . . 233 [13.2.1.2 Nvm Use Case:](#page-233-0) Temporary RAM Block . . . . . . 234

[nization](#page-235-0) . . . . . . . . . . . . . . . . . . . . . . . . . 236

[get global supervision status](#page-250-0) . . . . . . . . . . . . . . . . . . 251

[13.2.1.3 Nvm Use Case: RAM Block with explicit synchro-](#page-235-0)

[13.2.2 Diagnostic Service Dependency](#page-236-0) . . . . . . . . . . . . . . . . 237 [13.2.2.1 Function Inhibition Needs](#page-236-1) . . . . . . . . . . . . . . . 237 [13.2.2.2 Diagnostic Event Needs](#page-238-0) . . . . . . . . . . . . . . . . 239 [13.2.2.3 Diagnostic Communication Needs](#page-239-0) . . . . . . . . . . 240 [13.2.2.4 OBD Service Needs](#page-246-0) . . . . . . . . . . . . . . . . . . 247 [13.2.3 Watchdog Service Dependencies](#page-247-0) . . . . . . . . . . . . . . . 248 [13.2.4 Watchdog Service use Case: Local Supervision](#page-247-1) . . . . . . . 248

[13.2.5 Watchdog Service use Case: Control global supervision or](#page-250-0)

[13.3 Basic Software Production Errors](#page-255-0) . . . . . . . . . . . . . . . . . . . . . 256 [13.4 Error Tracer Needs](#page-260-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 261 [13.4.1 Default Error Tracer Service use Case: report failure](#page-262-0) . . . . . 263

[A Constraint and Specification History](#page-263-0) 264

[A.3 Constraint and Specification History of this Document according to](#page-264-5)

[A.4 Constraint and Specification History of this Document according to](#page-266-2)

— AUTOSAR CONFIDENTIAL —

8 of 346

[AUTOSAR R4.0.3](#page-264-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 265 [A.3.1 Changed Constraints in R4.0.3](#page-264-6) . . . . . . . . . . . . . . . . . 265 [A.3.2 Added Specification Items in R4.0.3](#page-264-7) . . . . . . . . . . . . . . 265 [A.3.3 Added Constraints in R4.0.3](#page-266-0) . . . . . . . . . . . . . . . . . . 267 [A.3.4 Deleted Constraints in R4.0.3](#page-266-1) . . . . . . . . . . . . . . . . . . 267

[AUTOSAR R4.1.1](#page-266-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 267 [A.4.1 Changed Specification Items in R4.1.1](#page-266-3) . . . . . . . . . . . . 267 [A.4.2 Changed Constraints in R4.1.1](#page-267-0) . . . . . . . . . . . . . . . . . 268 [A.4.3 Added Specification Items in R4.1.1](#page-267-1) . . . . . . . . . . . . . . 268 [A.4.4 Added Constraints in R4.1.1](#page-268-0) . . . . . . . . . . . . . . . . . . 269

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[A.1 Constraint History of this Document according to AUTOSAR R4.0.1](#page-263-1) . . 264 [A.1.1 Changed Constraints in R4.0.1](#page-263-2) . . . . . . . . . . . . . . . . . 264 [A.1.2 Added Constraints in R4.0.1](#page-263-3) . . . . . . . . . . . . . . . . . . 264 [A.1.3 Deleted Constraints](#page-264-0) . . . . . . . . . . . . . . . . . . . . . . . 265 [A.2 Constraint History of this Document according to AUTOSAR R4.0.2](#page-264-1) . . 265 [A.2.1 Changed Constraints in R4.0.2](#page-264-2) . . . . . . . . . . . . . . . . . 265 [A.2.2 Added Constraints in R4.0.2](#page-264-3) . . . . . . . . . . . . . . . . . . 265 [A.2.3 Deleted Constraints in R4.0.2](#page-264-4) . . . . . . . . . . . . . . . . . . 265

[13.2.6 ECU State Manager Service Needs](#page-251-0) . . . . . . . . . . . . . . 252 [13.2.6.1 EcuM Fixed Use Case: read current ECU Mode](#page-251-1) . . . 252 [13.2.6.2 EcuM Fixed Use Case: request a certain ECU state](#page-252-0) 253 [13.2.6.3 EcuM Fixed Use Case: select Shutdown Target](#page-252-1) . . . 253 [13.2.6.4 EcuM Fixed Use Case: select Boot Target](#page-253-0) . . . . . . 254 [13.2.6.5 EcuM Flex Use Case: select Shutdown Target](#page-253-1) . . . . 254 [13.2.6.6 EcuM Flex Use Case: select Boot Target](#page-254-0) . . . . . . . 255 [13.2.6.7 EcuM Flex Use Case: use Alarm Clock](#page-254-1) . . . . . . . 255

[A.4.5 Deleted Specification Items in R4.1.1](#page-268-1) . . . . . . . . . . . . . 269 [A.4.6 Deleted Constraints in R4.1.1](#page-268-2) . . . . . . . . . . . . . . . . . . 269 [A.5 Constraint History of this Document according to AUTOSAR R4.2.1](#page-269-0) . . 270 [A.5.1 Changed Constraints in R4.2.1](#page-269-1) . . . . . . . . . . . . . . . . . 270 [A.5.2 Added Constraints in R4.2.1](#page-269-2) . . . . . . . . . . . . . . . . . . 270 [A.5.3 Deleted Constraints in R4.2.1](#page-269-3) . . . . . . . . . . . . . . . . . . 270 [A.5.4 Changed Specification Items in R4.2.1](#page-269-4) . . . . . . . . . . . . 270 [A.5.5 Added Specification Items in R4.2.1](#page-269-5) . . . . . . . . . . . . . . 270 [A.5.6 Deleted Specification Items in R4.2.1](#page-270-0) . . . . . . . . . . . . . 271 [A.6 Constraint History of this Document according to AUTOSAR R4.2.2](#page-270-1) . . 271 [A.6.1 Added Traceables in 4.2.2](#page-270-2) . . . . . . . . . . . . . . . . . . . . 271 [A.6.2 Changed Traceables in 4.2.2](#page-270-3) . . . . . . . . . . . . . . . . . . 271 [A.6.3 Deleted Traceables in 4.2.2](#page-270-4) . . . . . . . . . . . . . . . . . . . 271 [A.6.4 Added Constraints in 4.2.2](#page-271-0) . . . . . . . . . . . . . . . . . . . 272 [A.6.5 Changed Constraints in 4.2.2](#page-271-1) . . . . . . . . . . . . . . . . . . 272 [A.6.6 Deleted Constraints in 4.2.2](#page-271-2) . . . . . . . . . . . . . . . . . . 272 [A.7 Constraint History of this Document according to AUTOSAR R4.3.0](#page-271-3) . . 272 [A.7.1 Added Traceables in 4.3.0](#page-271-4) . . . . . . . . . . . . . . . . . . . . 272 [A.7.2 Changed Traceables in 4.3.0](#page-272-0) . . . . . . . . . . . . . . . . . . 273 [A.7.3 Deleted Traceables in 4.3.0](#page-273-0) . . . . . . . . . . . . . . . . . . . 274 [A.7.4 Added Constraints in 4.3.0](#page-273-1) . . . . . . . . . . . . . . . . . . . 274 [A.7.5 Changed Constraints in 4.3.0](#page-273-2) . . . . . . . . . . . . . . . . . . 274 [A.7.6 Deleted Constraints in 4.3.0](#page-273-3) . . . . . . . . . . . . . . . . . . 274 [A.8 Constraint History of this Document according to AUTOSAR R4.3.1](#page-274-0) . . 275 [A.8.1 Added Traceables in 4.3.1](#page-274-1) . . . . . . . . . . . . . . . . . . . . 275 [A.8.2 Changed Traceables in 4.3.1](#page-274-2) . . . . . . . . . . . . . . . . . . 275 [A.8.3 Deleted Traceables in 4.3.1](#page-274-3) . . . . . . . . . . . . . . . . . . . 275 [A.8.4 Added Constraints in 4.3.1](#page-274-4) . . . . . . . . . . . . . . . . . . . 275 [A.8.5 Changed Constraints in 4.3.1](#page-274-5) . . . . . . . . . . . . . . . . . . 275 [A.8.6 Deleted Constraints in 4.3.1](#page-274-6) . . . . . . . . . . . . . . . . . . 275

[B Mentioned Class Tables](#page-275-0) 276

[C Upstream Mapping](#page-327-0) 328

[D Splitable Elements in the Scope of this Document](#page-342-0) 343

[E Variation Points in the Scope of this Document](#page-344-0) 345

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

9 of 346

[C.1 Introduction](#page-327-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 328 [C.2 NvM](#page-327-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 328 [C.3 WdgM](#page-335-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 336 [C.4 Dcm](#page-336-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 337 [C.5 Dem](#page-338-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 339 [C.6 FiM](#page-340-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 341 [C.7 ComM](#page-340-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 341 [C.8 StbM](#page-340-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 341

**Bibliography**

<span id="page-9-3"></span>[4] Methodology

<span id="page-9-6"></span>[7] System Template

<span id="page-9-4"></span>[5] Glossary

<span id="page-9-0"></span>[1] Generic Structure Template

AUTOSAR\_SRS\_BSWGeneral

AUTOSAR\_TR\_Methodology

AUTOSAR\_TR\_Glossary

<span id="page-9-5"></span>[6] Software Component Template

<span id="page-9-7"></span>[8] XML Schema Production Rules

<span id="page-9-10"></span>[11] Specification of ECU Configuration

<span id="page-9-11"></span>[12] Specification of Timing Extensions

<span id="page-9-12"></span>[13] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-9-13"></span>[14] List of Basic Software Modules

ASAM-AE-MDX-V1\_0\_0.pdf

<http://www.asam.net>

<span id="page-9-15"></span>[16] Guide to BSW Distribution

<span id="page-9-16"></span>[17] Virtual Functional Bus AUTOSAR\_EXP\_VFB

10 of 346

AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_EXP\_BSWDistributionGuide

AUTOSAR\_TPS\_ECUConfiguration

AUTOSAR\_TPS\_TimingExtensions

<span id="page-9-8"></span>[9] Standardization Template

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_RS\_BSWModuleDescriptionTemplate

<span id="page-9-2"></span>[3] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_TPS\_XMLSchemaProductionRules

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-9-14"></span>[15] Meta Data Exchange Format for Software Module Sharing V1.0 (MDX V1.0)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-9-9"></span>[10] Basic Software Module Description Template

<span id="page-9-1"></span>[2] Requirements on Basic Software Module Description Template

<span id="page-10-0"></span>[18] Specification of Operating System

<span id="page-10-1"></span>[19] Specification of Memory Mapping

AUTOSAR\_SWS\_MemoryMapping

AUTOSAR\_SWS\_CompilerAbstraction

AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-10-4"></span>[22] ASAM MCD 2MC ASAP2 Interface Specification

AUTOSAR\_EXP\_AcceptanceTestsOverview

<span id="page-10-6"></span>[24] Collection of blueprints for AUTOSAR M1 models

AUTOSAR\_SWS\_FunctionInhibitionManager

AUTOSAR\_SWS\_DiagnosticEventManager

<span id="page-10-11"></span>[29] General Specification of Basic Software Modules

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AUTOSAR\_MOD\_GeneralBlueprints

<span id="page-10-7"></span>[25] Specification of Function Inhibition Manager

<span id="page-10-8"></span>[26] Specification of Diagnostic Event Manager

AUTOSAR\_SWS\_WatchdogManager

AUTOSAR\_SWS\_ECUStateManager

AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-10-9"></span>[27] Specification of Watchdog Manager

<span id="page-10-10"></span>[28] Specification of ECU State Manager

AUTOSAR\_SWS\_BSWGeneral

<span id="page-10-12"></span>[30] Specification of Default Error Tracer

11 of 346

<span id="page-10-3"></span>[21] Specification of ECU Resource Template

<span id="page-10-2"></span>[20] Specification of Compiler Abstraction

AUTOSAR\_SWS\_OS

<http://www.asam.net> ASAP2-V1.51.pdf

<span id="page-10-5"></span>[23] Overview of Acceptance Tests

This is the documentation of the template for the Basic Software Module Description

The BSWMD is a formal notation of all information belonging to a certain BSW artifact (BSW module or BSW cluster) in addition to the implementation of that artifact. There

The BSWMDT - the *template* to be used for the BSWMD - is the standardized format which has to be used for this description in AUTOSAR. The template is represented in UML as part of the overall AUTOSAR meta-model and is part of the XML schema generated out of this meta-model. This document describes all the elements which belong to this template. These elements are maintained in two different packages of

• The package BswModuleTemplate contains all elements which are used exclu-

• Some elements of the BSWMDT, for example for the description of implementation aspects and resource consumption, are used also within the Software Component Template (SWCT). These elements belong to the CommonStructure

package of the meta-model and are also described within this document.

For clarification, please note that the GenericStructure package of the meta-model contains some fundamental infrastructure meta-classes and common patterns that are described in [\[1\]](#page-9-0). These elements are also used within the BswModuleTemplate but

This document addresses people who need to have a deeper understanding of the BSWMDT part of the meta-model, for example tool developers and those who maintain the meta-model. It is not intended as a guideline for the BSW developers who will have

For further information on the overall goal of this document refer to the related require-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

to provide the actual BSWMD, i.e. who have to "fill out" the template.

are several possible use cases for such a description, see [3.1](#page-21-1) for details.

<span id="page-11-0"></span>**1 General Information**

<span id="page-11-1"></span>**1.1 Document Scope**

the AUTOSR meta-model:

for details refer to [\[1\]](#page-9-0).

• Variant handling

• Documentation

ments document, see [\[2\]](#page-9-1).

12 of 346

sively by the BSWMDT.

Generic Structure provides details about

• Commonly used meta-classes and primitives

• AUTOSAR top level structure

(BSWMDT).

Due to the complexity of the meta-model, the text in some class-diagrams in this document is too small to be read on printed paper of normal size. It is recommended to use the electronic document and enlarge these diagrams on a computer screen if required.

The following table contains a list of abbreviations used in the scope of this document

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The following input documents have been used to develop the BSWMDT:

• Requirements on BSW Module Description Template [\[2\]](#page-9-1)

• General Requirements on Basic Software Modules [\[3\]](#page-9-2)

along with the spelled-out meaning of each of the abbreviations.

BSWMDT Basic Software Module Description Template

ICS Implementation Conformance Statement IOC Inter OS-Application Communication MC Measurement and Calibration MSR Manufacturer Supplier Relationship

ICC1, ICC2, ICC3 AUTOSAR Implementation Conformance Class 1...3

BSWMD Basic Software Module Description

DEM Diagnostic Event Manager ECU Electronic Control Unit ECUC ECU Configuration

ISR Interrupt Service Routine

NvM Non Volatile Memory NVRAM Non Volatile RAM OS Operating System

13 of 346

RAM Random Access Memory ROM Read-only Memory SWC Software Component SWS Software Specification

SWCT Software Component Template

<span id="page-12-0"></span>**1.2 Input Documents**

• Generic Structure Template [\[1\]](#page-9-0)

• AUTOSAR Methodology [\[4\]](#page-9-3)

• Software Component Template [\[6\]](#page-9-5)

• XML Schema Production Rules [\[8\]](#page-9-7)

• AUTOSAR Glossary [\[5\]](#page-9-4)

• System Template [\[7\]](#page-9-6)

<span id="page-12-1"></span>**1.3 Abbreviations**

*Abbreviation meaning* BSW Basic Software

UML Unified Modeling Language

XML Extensible Markup Language

**Table 1.1: Abbreviations used in the scope of this Document**

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-301-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-301-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

*Note* Root element of an AUTOSAR description, also the root element in corresponding

adminData AdminData 0..1 aggr This represents the administrative data of an

arPackage [ARPackage](#page-275-1) \* aggr This is the top level package in an AUTOSAR

Autosar file.

Point.shortLabel

xml.sequenceOffset=30

model.

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.sequenceOffset=10

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

vh.latestBindingTime=blueprintDerivationTime

text starting after the d character and terminated by the c character.

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:** xml.globalElement=true

*Attribute Type Mul. Kind Note*

behavior implemented in an instance of the meta-model (i.e. on M1 level).

ARXML AUTOSAR XML

<span id="page-13-0"></span>**1.4 Document Conventions**

AUTOSAR XML Schema.

*Class* **AUTOSAR**

*Base* ARObject

XML documents.

tool.

14 of 346

structured comment in an AUTOSAR file.

Offset=-10; xml.typeElement=false

0..1 aggr This represents an introduction on the Autosar file.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.roleElement=true; xml.sequence

It is intended for example to rpresent disclaimers

0..1 aggr This represents a possibility to provide a

and legal notes.

**Table 1.2: AUTOSAR**

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Attribute Type Mul. Kind Note*

The first rows in the table have the following meaning:

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

FileInfoComme

Documentation

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

nt

Block

fileInfoCo mment

introductio

n

field.

ventions of the standard.

Traceability ([\[9\]](#page-9-8)).

15 of 346

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

([\[9\]](#page-9-8)).

16 of 346

[\[TPS\\_BSWMDT\\_04000\]](#page-24-2) [\[TPS\\_BSWMDT\\_04001\]](#page-27-0) [\[TPS\\_BSWMDT\\_04016\]](#page-50-1) [\[TPS\\_BSWMDT\\_04017\]](#page-50-2) [\[TPS\\_BSWMDT\\_04030\]](#page-120-0) [\[TPS\\_BSWMDT\\_04031\]](#page-120-1) [\[TPS\\_BSWMDT\\_04036\]](#page-123-0) [\[TPS\\_BSWMDT\\_04039\]](#page-127-2) [\[TPS\\_BSWMDT\\_04040\]](#page-128-1) [\[TPS\\_BSWMDT\\_04045\]](#page-135-3) [\[TPS\\_BSWMDT\\_04071\]](#page-27-1) [\[TPS\\_BSWMDT\\_04079\]](#page-26-1) [\[TPS\\_BSWMDT\\_04085\]](#page-133-2) [\[TPS\\_BSWMDT\\_04086\]](#page-134-0)

[\[TPS\\_BSWMDT\\_04045\]](#page-135-3) [\[TPS\\_BSWMDT\\_04046\]](#page-139-0) [\[TPS\\_BSWMDT\\_04048\]](#page-140-0) [\[TPS\\_BSWMDT\\_04049\]](#page-148-0) [\[TPS\\_BSWMDT\\_04080\]](#page-148-1)

[\[TPS\\_BSWMDT\\_04033\]](#page-122-1) [\[TPS\\_BSWMDT\\_04034\]](#page-122-2)

[\[TPS\\_BSWMDT\\_04126\]](#page-20-0)

[\[TPS\\_BSWMDT\\_04032\]](#page-121-0)

[\[TPS\\_BSWMDT\\_04068\]](#page-213-2)

[\[TPS\\_BSWMDT\\_04007\]](#page-33-2) [\[TPS\\_BSWMDT\\_04156\]](#page-34-0)

[\[TPS\\_BSWMDT\\_04076\]](#page-20-1)

[\[TPS\\_BSWMDT\\_04047\]](#page-139-1) [\[TPS\\_BSWMDT\\_04049\]](#page-148-0) [\[TPS\\_BSWMDT\\_04071\]](#page-27-1)

[\[TPS\\_BSWMDT\\_04051\]](#page-161-2) [\[TPS\\_BSWMDT\\_04052\]](#page-161-3) [\[TPS\\_BSWMDT\\_04053\]](#page-162-2) [\[TPS\\_BSWMDT\\_04054\]](#page-162-3) [\[TPS\\_BSWMDT\\_04055\]](#page-163-2) [\[TPS\\_BSWMDT\\_04077\]](#page-20-2)

[\[TPS\\_BSWMDT\\_04035\]](#page-123-1) [\[TPS\\_BSWMDT\\_04069\]](#page-214-1)

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-16-0"></span>**2 Requirements Traceability**

<span id="page-16-5"></span>**[RS\_BSWMD\_00001]** Main source of information on

<span id="page-16-12"></span>**[RS\_BSWMD\_00005]** Description of the memory

<span id="page-16-9"></span>**[RS\_BSWMD\_00007]** Provide vendor-specific

<span id="page-16-1"></span>**[RS\_BSWMD\_00008]** BSW Module Description

<span id="page-16-8"></span>**[RS\_BSWMD\_00009]** Description of peripheral register usage

<span id="page-16-7"></span>**[RS\_BSWMD\_00011]** Guaranteed execution context of API calls

<span id="page-16-2"></span>**[RS\_BSWMD\_00013]** Describe configuration class of

<span id="page-16-10"></span>**[RS\_BSWMD\_00024]** Support description of module

17 of 346

are satisfied in this document.

The following table references the requirements specified in [\[10\]](#page-9-9) and denotes how they

BSW Module ECU Configuration

**Requirement Description Satisfied by**

activity and integration

needs of the software implementation

published information

SHALL be tool processable

<span id="page-16-11"></span>**[RS\_BSWMD\_00010]** Compiler version and settings [\[TPS\\_BSWMDT\\_04043\]](#page-132-1)

ECU Configuration Parameters

<span id="page-16-6"></span>**[RS\_BSWMD\_00014]** Support of BSW Module clusters [\[TPS\\_BSWMDT\\_04020\]](#page-88-1)

<span id="page-16-4"></span><span id="page-16-3"></span>**[RS\_BSWMD\_00015]** Timing requirements [\[TPS\\_BSWMDT\\_04077\]](#page-20-2) **[RS\_BSWMD\_00016]** Timing guarantees [\[TPS\\_BSWMDT\\_04050\]](#page-158-2)

specific published information

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_BSWMDT\\_04030\]](#page-120-0) [\[TPS\\_BSWMDT\\_04031\]](#page-120-1) [\[TPS\\_BSWMDT\\_04040\]](#page-128-1) [\[TPS\\_BSWMDT\\_04068\]](#page-213-2) [\[TPS\\_BSWMDT\\_04085\]](#page-133-2) [\[TPS\\_BSWMDT\\_04086\]](#page-134-0) [\[TPS\\_BSWMDT\\_04092\]](#page-140-1) [\[TPS\\_BSWMDT\\_04097\]](#page-140-2)

[\[TPS\\_BSWMDT\\_04032\]](#page-121-0) [\[TPS\\_BSWMDT\\_04068\]](#page-213-2)

[\[TPS\\_BSWMDT\\_04033\]](#page-122-1) [\[TPS\\_BSWMDT\\_04069\]](#page-214-1)

[\[TPS\\_BSWMDT\\_04016\]](#page-50-1) [\[TPS\\_BSWMDT\\_04017\]](#page-50-2) [\[TPS\\_BSWMDT\\_04126\]](#page-20-0)

[\[TPS\\_BSWMDT\\_04126\]](#page-20-0)

[\[TPS\\_BSWMDT\\_04006\]](#page-29-0) [\[TPS\\_BSWMDT\\_04019\]](#page-75-1) [\[TPS\\_BSWMDT\\_04020\]](#page-88-1) [\[TPS\\_BSWMDT\\_04027\]](#page-105-1) [\[TPS\\_BSWMDT\\_04067\]](#page-213-3) [\[TPS\\_BSWMDT\\_04072\]](#page-72-0) [\[TPS\\_BSWMDT\\_04128\]](#page-106-0)

[\[TPS\\_BSWMDT\\_04046\]](#page-139-0) [\[TPS\\_BSWMDT\\_04047\]](#page-139-1) [\[TPS\\_BSWMDT\\_04049\]](#page-148-0) [\[TPS\\_BSWMDT\\_04080\]](#page-148-1)

[\[TPS\\_BSWMDT\\_04034\]](#page-122-2)

[\[TPS\\_BSWMDT\\_04034\]](#page-122-2) [\[TPS\\_BSWMDT\\_04035\]](#page-123-1)

[\[TPS\\_BSWMDT\\_04041\]](#page-129-1) [\[TPS\\_BSWMDT\\_04042\]](#page-130-0)

[\[TPS\\_BSWMDT\\_04033\]](#page-122-1) [\[TPS\\_BSWMDT\\_04069\]](#page-214-1)

[\[TPS\\_BSWMDT\\_04042\]](#page-130-0)

[\[TPS\\_BSWMDT\\_04007\]](#page-33-2) [\[TPS\\_BSWMDT\\_04156\]](#page-34-0)

[\[TPS\\_BSWMDT\\_04000\]](#page-24-2) [\[TPS\\_BSWMDT\\_04002\]](#page-27-2) [\[TPS\\_BSWMDT\\_04008\]](#page-38-0) [\[TPS\\_BSWMDT\\_04009\]](#page-39-0) [\[TPS\\_BSWMDT\\_04028\]](#page-111-0) [\[TPS\\_BSWMDT\\_04066\]](#page-211-3) [\[TPS\\_BSWMDT\\_04130\]](#page-27-3) [\[TPS\\_BSWMDT\\_04153\]](#page-27-4)

<span id="page-17-3"></span>**[RS\_BSWMD\_00025]** Support for shipment information [\[TPS\\_BSWMDT\\_04001\]](#page-27-0)

AUTOSAR Generic Structure

template modeling according to the AUTOSAR XML Schema

Template document

Production Rules

BSW Scheduler

section names

Configuration Values

Configuration Values

Generation supported tool version information

<span id="page-17-12"></span>**[RS\_BSWMD\_00037]** Needed libraries [\[TPS\\_BSWMDT\\_04041\]](#page-129-1)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-17-6"></span>**[RS\_BSWMD\_00026]** Description of supported

hardware

<span id="page-17-7"></span>**[RS\_BSWMD\_00027]** Provide Vendor-Specific Module Definition

<span id="page-17-0"></span>**[RS\_BSWMD\_00028]** Development according to the

<span id="page-17-1"></span>**[RS\_BSWMD\_00029]** Transformation of BSWMD

<span id="page-17-4"></span>**[RS\_BSWMD\_00030]** Publish resource needs for the

<span id="page-17-13"></span>**[RS\_BSWMD\_00031]** Description of used memory

<span id="page-17-11"></span>**[RS\_BSWMD\_00034]** ECU Configuration Editor and

<span id="page-17-8"></span>**[RS\_BSWMD\_00035]** Provide Standardized Module

<span id="page-17-5"></span>**[RS\_BSWMD\_00038]** Required execution context of

<span id="page-17-2"></span>**[RS\_BSWMD\_00039]** Identification of implemented

18 of 346

Definition

API calls

API and functions

<span id="page-17-9"></span>**[RS\_BSWMD\_00032]** Recommended ECU

<span id="page-17-10"></span>**[RS\_BSWMD\_00033]** Pre-configured ECU

[\[TPS\\_BSWMDT\\_04008\]](#page-38-0) [\[TPS\\_BSWMDT\\_04009\]](#page-39-0) [\[TPS\\_BSWMDT\\_04066\]](#page-211-3)

[\[TPS\\_BSWMDT\\_04002\]](#page-27-2) [\[TPS\\_BSWMDT\\_04007\]](#page-33-2) [\[TPS\\_BSWMDT\\_04009\]](#page-39-0) [\[TPS\\_BSWMDT\\_04010\]](#page-39-1) [\[TPS\\_BSWMDT\\_04011\]](#page-40-0) [\[TPS\\_BSWMDT\\_04012\]](#page-41-0) [\[TPS\\_BSWMDT\\_04066\]](#page-211-3) [\[TPS\\_BSWMDT\\_04091\]](#page-42-1) [\[TPS\\_BSWMDT\\_04130\]](#page-27-3) [\[TPS\\_BSWMDT\\_04153\]](#page-27-4) [\[TPS\\_BSWMDT\\_04156\]](#page-34-0)

[\[TPS\\_BSWMDT\\_04007\]](#page-33-2) [\[TPS\\_BSWMDT\\_04009\]](#page-39-0) [\[TPS\\_BSWMDT\\_04010\]](#page-39-1) [\[TPS\\_BSWMDT\\_04011\]](#page-40-0) [\[TPS\\_BSWMDT\\_04012\]](#page-41-0) [\[TPS\\_BSWMDT\\_04066\]](#page-211-3) [\[TPS\\_BSWMDT\\_04091\]](#page-42-1) [\[TPS\\_BSWMDT\\_04156\]](#page-34-0)

[\[TPS\\_BSWMDT\\_04030\]](#page-120-0) [\[TPS\\_BSWMDT\\_04031\]](#page-120-1) [\[TPS\\_BSWMDT\\_04035\]](#page-123-1)

[\[TPS\\_BSWMDT\\_04041\]](#page-129-1) [\[TPS\\_BSWMDT\\_04042\]](#page-130-0)

[\[TPS\\_BSWMDT\\_04026\]](#page-105-2) [\[TPS\\_BSWMDT\\_04029\]](#page-216-2) [\[TPS\\_BSWMDT\\_04110\]](#page-259-0) [\[TPS\\_BSWMDT\\_04111\]](#page-259-1) [\[TPS\\_BSWMDT\\_04112\]](#page-260-1) [\[TPS\\_BSWMDT\\_04113\]](#page-222-1) [\[TPS\\_BSWMDT\\_04127\]](#page-216-3)

[\[TPS\\_BSWMDT\\_04072\]](#page-72-0)

[\[TPS\\_BSWMDT\\_04018\]](#page-80-1)

[\[TPS\\_BSWMDT\\_04076\]](#page-20-1)

[\[TPS\\_BSWMDT\\_04063\]](#page-205-2) [\[TPS\\_BSWMDT\\_04064\]](#page-207-1) [\[TPS\\_BSWMDT\\_04065\]](#page-209-1) [\[TPS\\_BSWMDT\\_04070\]](#page-215-0) [\[TPS\\_BSWMDT\\_04090\]](#page-205-3)

[\[TPS\\_BSWMDT\\_04033\]](#page-122-1)

[\[TPS\\_BSWMDT\\_04026\]](#page-105-2) [\[TPS\\_BSWMDT\\_04048\]](#page-140-0)

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-18-5"></span>**[RS\_BSWMD\_00040]** Identification of required API and functions

<span id="page-18-2"></span>**[RS\_BSWMD\_00041]** Declaration of the provided API

<span id="page-18-4"></span>**[RS\_BSWMD\_00042]** Description of the required API

<span id="page-18-9"></span>**[RS\_BSWMD\_00043]** Support description of common

<span id="page-18-7"></span>**[RS\_BSWMD\_00045]** Publish resources needed from

artifacts

Modules

elements

Module Definition

Module Definition

<span id="page-18-11"></span>**[RS\_BSWMD\_00044]** Description of generated

<span id="page-18-6"></span>**[RS\_BSWMD\_00047]** Modeling of call-chain

<span id="page-18-10"></span>**[RS\_BSWMD\_00050]** Allow vendor-specific

19 of 346

<span id="page-18-8"></span>**[RS\_BSWMD\_00052]** Description of the generated RTE

<span id="page-18-0"></span>**[RS\_BSWMD\_00048]** Tagging of Vendor-Specific

<span id="page-18-12"></span>**[RS\_BSWMD\_00049]** Describe optional and required

argument data types

argument data types

published information

AUTOSAR Services

<span id="page-18-3"></span>**[RS\_BSWMD\_00046]** Publish OS resource usage [\[TPS\\_BSWMDT\\_04006\]](#page-29-0)

dependencies between BSW

modification of Standardized

<span id="page-18-1"></span>**[RS\_BSWMD\_00051]** Description of libraries [\[TPS\\_BSWMDT\\_04071\]](#page-27-1)

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_BSWMDT\\_04021\]](#page-89-2) [\[TPS\\_BSWMDT\\_04022\]](#page-91-1) [\[TPS\\_BSWMDT\\_04023\]](#page-92-1)

[\[TPS\\_BSWMDT\\_04004\]](#page-28-0) [\[TPS\\_BSWMDT\\_04013\]](#page-42-2) [\[TPS\\_BSWMDT\\_04021\]](#page-89-2) [\[TPS\\_BSWMDT\\_04025\]](#page-94-1)

[\[TPS\\_BSWMDT\\_04074\]](#page-108-1)

[\[TPS\\_BSWMDT\\_04004\]](#page-28-0) [\[TPS\\_BSWMDT\\_04013\]](#page-42-2) [\[TPS\\_BSWMDT\\_04014\]](#page-46-0) [\[TPS\\_BSWMDT\\_04019\]](#page-75-1) [\[TPS\\_BSWMDT\\_04025\]](#page-94-1)

[\[TPS\\_BSWMDT\\_04005\]](#page-29-1) [\[TPS\\_BSWMDT\\_04015\]](#page-47-1) [\[TPS\\_BSWMDT\\_04021\]](#page-89-2) [\[TPS\\_BSWMDT\\_04023\]](#page-92-1) [\[TPS\\_BSWMDT\\_04024\]](#page-92-2)

[\[TPS\\_BSWMDT\\_04000\]](#page-24-2) [\[TPS\\_BSWMDT\\_04074\]](#page-108-1)

[\[TPS\\_BSWMDT\\_04015\]](#page-47-1) [\[TPS\\_BSWMDT\\_04019\]](#page-75-1)

[\[TPS\\_BSWMDT\\_04073\]](#page-84-1)

[\[TPS\\_BSWMDT\\_04026\]](#page-105-2) [\[TPS\\_BSWMDT\\_04027\]](#page-105-1) [\[TPS\\_BSWMDT\\_04056\]](#page-170-0) [\[TPS\\_BSWMDT\\_04057\]](#page-171-0) [\[TPS\\_BSWMDT\\_04058\]](#page-171-1) [\[TPS\\_BSWMDT\\_04059\]](#page-176-0) [\[TPS\\_BSWMDT\\_04060\]](#page-176-1) [\[TPS\\_BSWMDT\\_04061\]](#page-179-0) [\[TPS\\_BSWMDT\\_04062\]](#page-179-1) [\[TPS\\_BSWMDT\\_04078\]](#page-182-1) [\[TPS\\_BSWMDT\\_04087\]](#page-185-0) [\[TPS\\_BSWMDT\\_04088\]](#page-185-1) [\[TPS\\_BSWMDT\\_04114\]](#page-177-1) [\[TPS\\_BSWMDT\\_04115\]](#page-177-2) [\[TPS\\_BSWMDT\\_04128\]](#page-106-0)

[\[TPS\\_BSWMDT\\_04089\]](#page-101-0)

[\[TPS\\_BSWMDT\\_04081\]](#page-87-0) [\[TPS\\_BSWMDT\\_04082\]](#page-87-1) [\[TPS\\_BSWMDT\\_04083\]](#page-87-2) [\[TPS\\_BSWMDT\\_04084\]](#page-87-3) [\[TPS\\_BSWMDT\\_04154\]](#page-86-0) [\[TPS\\_BSWMDT\\_04155\]](#page-86-1)

<span id="page-19-8"></span>**[RS\_BSWMD\_00053]** Cyclic time based scheduling of

<span id="page-19-3"></span>**[RS\_BSWMD\_00056]** API for Mode switch notification

<span id="page-19-2"></span>**[RS\_BSWMD\_00054]** Mode Switches for BSW

<span id="page-19-4"></span>**[RS\_BSWMD\_00057]** Triggering of BSW Main

<span id="page-19-1"></span>**[RS\_BSWMD\_00058]** Simultaneous Triggering by

<span id="page-19-10"></span>**[RS\_BSWMD\_00062]** Provide Measurement and

<span id="page-19-9"></span>**[RS\_BSWMD\_00063]** Allow enabling of providing

20 of 346

<span id="page-19-7"></span>**[RS\_BSWMD\_00064]** Support optional configuration of

<span id="page-19-5"></span>**[RS\_BSWMD\_00059]** API for Triggering BSW modules

<span id="page-19-6"></span>**[RS\_BSWMD\_00060]** Support exclusive areas in BSW

BSW Main Functions

of BSW modules

Triggered Events

by Triggered Events

Calibration Support

Modules and Application Software Components

Activating Bsw Event API

BSWModuleEntities

ExclusiveArea usage within

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

modules shall be supported

<span id="page-19-0"></span>**[RS\_BSWMD\_00055]** Simultaneous Mode transitions [\[TPS\\_BSWMDT\\_04000\]](#page-24-2)

Functions by Triggered Events

[\[TPS\\_BSWMDT\\_04094\]](#page-188-0) [\[TPS\\_BSWMDT\\_04095\]](#page-189-0) [\[TPS\\_BSWMDT\\_04096\]](#page-190-0) [\[TPS\\_BSWMDT\\_04159\]](#page-190-1) [\[TPS\\_BSWMDT\\_04160\]](#page-193-0) [\[TPS\\_BSWMDT\\_04161\]](#page-194-0) [\[TPS\\_BSWMDT\\_04162\]](#page-194-1) [\[TPS\\_BSWMDT\\_04163\]](#page-198-1) [\[TPS\\_BSWMDT\\_04164\]](#page-199-0)

[\[TPS\\_BSWMDT\\_04098\]](#page-55-1) [\[TPS\\_BSWMDT\\_04099\]](#page-56-0) [\[TPS\\_BSWMDT\\_04100\]](#page-56-1) [\[TPS\\_BSWMDT\\_04102\]](#page-81-1) [\[TPS\\_BSWMDT\\_04103\]](#page-75-2) [\[TPS\\_BSWMDT\\_04104\]](#page-82-0) [\[TPS\\_BSWMDT\\_04105\]](#page-82-1)

[\[TPS\\_BSWMDT\\_04101\]](#page-57-1) [\[TPS\\_BSWMDT\\_04106\]](#page-84-2) [\[TPS\\_BSWMDT\\_04107\]](#page-104-0)

[\[TPS\\_BSWMDT\\_04108\]](#page-115-0) [\[TPS\\_BSWMDT\\_04109\]](#page-116-0)

[\[TPS\\_BSWMDT\\_04110\]](#page-259-0) [\[TPS\\_BSWMDT\\_04111\]](#page-259-1) [\[TPS\\_BSWMDT\\_04112\]](#page-260-1)

<span id="page-20-6"></span>**[RS\_BSWMD\_00065]** Provide Rapid Prototyping

Support

<span id="page-20-3"></span>**[RS\_BSWMD\_00066]** BSW inter-partition client-server

<span id="page-20-4"></span>**[RS\_BSWMD\_00067]** BSW inter-partition

<span id="page-20-1"></span>*[RS\\_BSWMD\\_00028,](#page-17-0) [RS\\_BSWMD\\_00029\)](#page-17-1)*

*[\(RS\\_BSWMD\\_00015,](#page-16-3) [RS\\_BSWMD\\_00016\)](#page-16-4)*

<span id="page-20-2"></span>*[RS\\_BSWMD\\_00048\)](#page-18-0)*

21 of 346

<span id="page-20-5"></span>**[RS\_BSWMD\_00068]** BSW Service Execution on

<span id="page-20-7"></span>**[RS\_BSWMD\_00069]** Configuration for production

errors

together with other documents as listed in the following:

communication

sender-receiver communication

errors and extended production

Some input requirements cannot (or not completely) be traced down to single specification items found in this document. They are satisfied by BSWMDT in a general way

<span id="page-20-0"></span>**[TPS\_BSWMDT\_04126] General meta-model methodology** dThese requirements are implicitly fulfilled because the BSWMDT follows the general methodology of the AUTOSAR meta-model defined in [\[1\]](#page-9-0) and [\[8\]](#page-9-7). c*[\(RS\\_BSWMD\\_00008,](#page-16-1)*

**[TPS\_BSWMDT\_04076] ECUC features** dThese requirements are fulfilled by BSWMDT in general due to the possibility of linking ECU configuration artifacts with a BSWMD. For the specific features see [\[11\]](#page-9-10). c*[\(RS\\_BSWMD\\_00013,](#page-16-2)*

**[TPS\_BSWMDT\_04077] Timing requirements and guarantees** dThese requirements are fulfilled by the Specification of Timing Extensions, see [\[12\]](#page-9-11) due to the fact, that timing models can be linked to a BSWMD. The BSWMDT supports this by the specification of meta-model elements for execution time values. c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Local or Remote Partition

<span id="page-21-0"></span>**3 Use Cases and Modeling Approach**

in this document as a synonym for all three types of artifacts.

There are several possible use cases for the BSWMDT. The following uses cases can be applied for BSW modules (ICC3 conformance class) or for BSW clusters (ICC2 conformance class) and for libraries. For convenience we often use the word "module"

A library can be seen as a special kind of module which provides services to be used within the basic or application software and which are accessed via direct function calls. Thus the following use cases can also be applied to a library. The main difference between a library and a "normal" BSW module is, that library services can directly be called from application SWCs without going via the RTE. As a consequence, there will be certain restrictions on the model elements which can be used for libraries, e.g. a library should not have scheduled functions. However, these restrictions are currently

• The BSWMDT can be used to *specify* a BSW module or cluster (or a set of those) in terms of interfaces and dependencies before it is actually implemented. Details of the internal behavior and implementation are not filled out for this use case. Since the BSWMDT includes variation points, several variants of a BSW module or cluster can be described by a single specification (for details see chapter [11\)](#page-205-0). According to the Methodology [\[4\]](#page-9-3), artifacts on this level are delivered as **BSW**

• The BSWMDT can be used as input for a *conformance test* which tests the conformance of the product (a module, cluster or library) with respect to the AUTOSAR standard. In other words this means that for a conformance test the BSWMD must be usable as an ICS (implementation conformance statement). See [12](#page-211-0) for details. According to the Methodology, artifacts on this level are delivered as **BSW Module ICS Bundle**. Note that this delivery has to be distinguished from the following one (the BSW Module Delivered Bundle) because

• The BSWMDT can be used to describe an *actually implemented* BSW module or cluster delivered to the integrator of an AUTOSAR ECU. It will contain details of the internal behavior, the implementation and constraints w.r.t. the specification. Especially, there may be more than one implementation (for example for different processors) which have the same specification. According to the Methodology, artifacts on this level are part of a **BSW Module Delivered Bundle** as a result of the activity **Develop BSW Module** (the same delivery also contains the code, as

• The BSWMDT does not only serve as an "upstream" template - i.e. as a format for information provided prior to ECU configuration time - but certain parts of the BSWMD can be used by the *integrator* to add further information or adjust information which was not available at the delivery time of the module. In

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Design Bundle** as a result of the activity **Design Basic Software**.

conformance tests require completely configured software.

far it is not generated during integration).

<span id="page-21-1"></span>**3.1 Use Cases**

not formalized.

22 of 346

the Methodology, artifacts on this level are part of the **BSW Module Integration Bundle** and they are created or refined during the activity **Integrate Software**

This use case includes for example adding documentation about the actual resource consumption and adding information in response to the needs of software components and other BSW modules integrated on the ECU (see chapter [5.4\)](#page-48-0).

• Similar to the last case, the BSWMDT allows to add data which are generated from the 'upstream" descriptions in order to support measurement and calibration

• The source code which implements the RTE and the BSW Scheduler is typically generated completely during ECU integration. Therefore the parts of the BSWMD which documents the implementation of this code (e.g. version information, memory sections, data structures for calibration support), shall be generated or updated by the RTE generator (see [\[13\]](#page-9-12) for mandatory parts to be generated).

Details of the work flow for the different use cases are not in the scope of this document (please refer to [\[4\]](#page-9-3)), but the information to be provided in these various steps influences

There is only limited use for the BSWMDT to describe software according to ICC1 conformance class, because in this case the complete BSW (including RTE) on an ECU consists of one single cluster, so that no interfaces or dependencies within the BSW can be described by this template, which means that the relevant parts of the template will be empty. However, even in this case the BSWMDT may be used to document implementation aspects (e.g. the required compiler, resource consumption

The meta-model of the BSWMDT consists of three abstraction layers similar to the SWCT. This approach allows for a better reuse of the more abstract parts of the de-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**for ECU**.

tools (see chapter [10\)](#page-167-0).

the meta-model of the BSWMDT.

or vendor specific configuration parameters).

scription. An overview is shown in Figure [3.1.](#page-23-0)

<span id="page-22-0"></span>**3.2 Three Layer Approach**

23 of 346

InternalBehavior

Implementation

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswInternalBehavior

«atpSplitable»

BswImplementation

**Figure 3.1: Three Layers of the BSW Module Description**

The upper layer, the [BswModuleDescription](#page-29-2), contains the specification of all the

The middle layer, the [BswInternalBehavior](#page-67-0), contains a model of some basic activity inside the module. This model defines the requirements of the module for the configuration of the OS and the BSW Scheduler. There may be several different instances of [BswInternalBehavior](#page-67-0) based on the same [BswModuleDescription](#page-29-2) (even on the same CPU, for example several drivers adhering to the same [BswMod](#page-29-2)[uleDescription](#page-29-2)). The term "behavior" has been chosen in analogy to a similar term in the SWCT. Note that it is restricted only to the scheduling behavior here and does

The bottom layer, the [BswImplementation](#page-119-0) contains information on the individual code. Again, there may be several instances of [BswImplementation](#page-119-0) for the same

The usage of splitable aggregations resp. references between these layers instead of "ordinary" aggregations allows for more flexibility in the XML artifacts: If for example the [BswInternalBehavior](#page-67-0) would aggregate [BswImplementation](#page-119-0), a concrete XML artifact of a [BswInternalBehavior](#page-67-0) would have to be duplicated for every instance of [BswImplementation](#page-119-0). By using splitable aggregations and references, the layers may be kept in separate files and also the lower layers can be modified in later project phases. This is analog to the inclusion of header files in a C-source file: Several implementation files can share the same header file which typically declares more abstract things as function prototypes and the like. The relation from [BswMod](#page-29-2)[uleDescription](#page-29-2) to [BswInternalBehavior](#page-67-0) is a splitable aggregation instead

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+behavior 1

+internalBehavior 0..\*

<span id="page-23-0"></span>+ arReleaseVersion :RevisionLabelString + vendorApiInfix :Identifier [0..1]

provided and required interfaces including the dependencies to other modules.

not describe the algorithmic behavior of the module or cluster.

of a reference for semantical reasons and in analogy to the SWCT.

[BswInternalBehavior](#page-67-0).

24 of 346

BswModuleDescription

+ moduleId :PositiveInteger [0..1]

<span id="page-24-0"></span>**3.3 Several Implementations of the same BSW Module or BSW**

According to the three layer approach, the meta-class [BswModuleDescription](#page-29-2) and an aggregated [BswInternalBehavior](#page-67-0) describe a type of a BSW module or cluster, for which different implementations may exist which are represented by different [BswImplementation](#page-119-0)s (note that the name of the meta-class [BswModuleDescrip](#page-29-2)[tion](#page-29-2) is misleading here, because this meta-class does not contain the complete de-

In case the different implementations of a BSW module or cluster are compiled for different CPUs, the corresponding BSWMDs can be treated as separate artifacts which

In case the implementations are compiled for the same CPU, i.e. are integrated on the same ECU and same address space (for example CAN drivers for several CAN channels), their BSWMDs still should share the [BswModuleDescription](#page-29-2) and (in case it is equal) the [BswInternalBehavior](#page-67-0), but there must be a mechanism to ensure, that the globally visible C symbols derived from the [BswModuleDescription](#page-29-2) and [BswInternalBehavior](#page-67-0) are unique. This is handled with infixes defined in the

Some BSW modules or clusters not only have interfaces to other BSW modules or clusters, but have also more abstract interfaces accessed from Application SW-Cs via the RTE. These BSW modules or clusters can be AUTOSAR Services, part of the ECU

The more abstract interfaces required here are called AUTOSAR Interfaces (see [\[6\]](#page-9-5)

These AUTOSAR Interfaces are described by means of the Software Component Template (SWCT), they consist of ports, port interfaces and their further detailing. The root classes of the SWCT used to describe these elements for BSW modules are [Ser](#page-309-0)[viceSwComponentType](#page-309-0), [EcuAbstractionSwComponentType](#page-285-0) and [ComplexDe](#page-283-0)[viceDriverSwComponentType](#page-283-0) (see [\[6\]](#page-9-5)) which all are derived from [AtomicSwCom-](#page-278-0)

In addition, the function calls from the RTE into these BSW module must be modeled as [RunnableEntity](#page-304-0)-s which are also contained in the SWCT. The root class of the SWCT used to describe the [RunnableEntity](#page-304-0)-s (and a few other things) is called

**[TPS\_BSWMDT\_04000] BSW modules with AUTOSAR Interfaces** d Thus for BSW modules or clusters which can be accessed via AUTOSAR Interfaces there must [b](#page-319-0)e an XML-artifact defining an [AtomicSwComponentType](#page-278-0) and an [SwcInternal-](#page-319-0)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

may share the [BswModuleDescription](#page-29-2) and/or [BswInternalBehavior](#page-67-0).

implementation part of the BSWMDT (see chapters [5.1](#page-33-1) and [7\)](#page-118-0).

<span id="page-24-1"></span>**3.4 Relation to SwComponentType**

Abstraction, or Complex Drivers.

and [\[5\]](#page-9-4)).

[ponentType](#page-278-0).

25 of 346

<span id="page-24-2"></span>[SwcInternalBehavior](#page-319-0).

**Cluster**

scription of a module or cluster).

[Behavior](#page-319-0) *in addition* to the BSWMD. c*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00039,](#page-17-2)*

These additional descriptions are required to generate the RTE. Note that in the case of AUTOSAR Services the content of these additional descriptions can vary between different ECUs (for example due to the number of ports the RTE has to create for an AUTOSAR Service) and thus must be created per ECU. The detailed steps for creating

In order to trace the dependencies between these additional SWCT descriptions and the associated BSWMD, there is a mapping between the classes [SwcInternalBe-](#page-319-0)

Due to the usage of two different templates for the description of modules mentioned above (i.e. those which have ports for connection to the application software) there is a certain ambiguity how to described the scheduling: With the help of an event model defined in the BSWMDT (see chapter [6](#page-64-0) in this document) or with an event model defined in the [SwcInternalBehavior](#page-319-0) of the SWCT. The two different event models result in different interfaces toward the RTE (the BSW-Scheduler-style C-interfaces resp. the SWC-style C-interfaces which are both generated during RTE contract phase). For the standardized AUTOSAR Services defined up to now the SWC-style interfaces are only used for function calls directly related to communication via ports, whereas for e.g. cyclic events the BSW-Scheduler interfaces shall be used. Note, that there is no such rule for the BSW parts which are not standardized (ECU Abstraction and Complex

Another special case arises when the BSW Scheduler or an interrupt routine triggers a cyclic function which then has to call into the RTE in order to access an SWC. In order to generate the RTE API with the means of the current SWCT, it is required to specify

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

a [RunnableEntity](#page-304-0) in this case even if it is not triggered by an RTE event.

[havior](#page-319-0) and [BswInternalBehavior](#page-67-0), see chapter [6.11](#page-108-0) for details.

*[RS\\_BSWMD\\_00055,](#page-19-0) [RS\\_BSWMD\\_00058\)](#page-19-1)*

these artifacts are described in [\[6\]](#page-9-5).

Drivers).

26 of 346

<span id="page-26-0"></span>**4 BSW Module Description Overview**

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription + moduleId :PositiveInteger [0..1]

InternalBehavior

BswInternalBehavior

«atpSplitable»

+internalBehavior 0..\*

*[\(RS\\_BSWMD\\_00001\)](#page-16-5)*

27 of 346

the BswModuleDescription.

Figure [4.1](#page-26-2) and the following class table show all the relations of the BSWMDT top layer,

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpUriDef,atpVariation»

0..\*

0..\*

«atpVariation,atpSplitable» +providedModeGroup

+targetModuleRef

0..1

«atpVariation,atpSplitable» +requiredModeGroup

+bswModuleDependency

+implementedEntry

+expectedEntry 0..\*

+bswModuleDocumentation

0..\*

0..1

0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+requiredClientServerEntry

<span id="page-26-2"></span>+arTypedPerInstanceMemory «atpVariation,atpSplitable» 0..\*

**Figure 4.1: BSW Module Description Overview**

<span id="page-26-1"></span>**[TPS\_BSWMDT\_04079] Usage of module [shortName](#page-303-0)** d For a standardized module of ICC3 conformance class the [BswModuleDescription](#page-29-2).[shortName](#page-303-0) shall be chosen identical to the module abbreviation (resp. library abbreviation) defined in [\[14\]](#page-9-13). c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-26-3"></span>In addition, the [BswModuleDescription](#page-29-2) contains an attribute [moduleId](#page-30-0):

+providedClientServerEntry

+requiredTrigger 0..\*

+releasedTrigger 0..\*

0..\*

+requiredData 0..\*

+providedData 0..\*

0..\*

AUTOSAR CP Release 4.3.1

ARElement AtpBlueprint AtpBlueprintable

A

Identifiable

AtpPrototype

AtpStructureElement Identifiable

AutosarDataPrototype

Referrable

VariableDataPrototype

BswModuleEntry

SwComponentDocumentation

BswModuleDependency + targetModuleId :PositiveInteger [0..1]

Trigger + swImplPolicy :SwImplPolicyEnum [0..1]

BswModuleClientServerEntry + isReentrant :Boolean [0..1] + isSynchronous :Boolean [0..1]

ModeDeclarationGroupPrototype + swCalibrationAccess :SwCalibrationAccessEnum [0..1]

**[constr\_4019] BSW module identifier** d [BswModuleDescription](#page-29-2).[moduleId](#page-30-0) shall refer to the identifier of the standardized AUTOSAR modules according to [\[14\]](#page-9-13), if appli-

<span id="page-27-1"></span>**[TPS\_BSWMDT\_04071] Usage of module identifier and category** d In any case, this identifier in the BSWMD shall be used to document the relation of an artifact to the standard and thus is a useful information for the conformance test. In addition to this, the generic [category](#page-293-0) attribute (inherited from [Identifiable](#page-292-0)) shall be used for a general classification of a [BswModuleDescription](#page-29-2) as shown in the following table. This allows to check for constraints. c*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00014,](#page-16-6)*

<span id="page-27-7"></span>**[constr\_4020] Categories of [BswModuleDescription](#page-29-2)** d Only categories listed in

**Table 4.1: BSWMD Categories**

<span id="page-27-0"></span>**[TPS\_BSWMDT\_04001] Attaching [SwComponentDocumentation](#page-311-0) to a BSWMD** dIt is possible to attach documentation to a [BswModuleDescription](#page-29-2) by using the metaclass [SwComponentDocumentation](#page-311-0). This uses the same concept as the documentation for software components and is described in detail in [\[6\]](#page-9-5).c*[\(RS\\_BSWMD\\_00001,](#page-16-5)*

The meta-class [BswModuleEntry](#page-34-1) describes a single C-function prototype (see chap-

<span id="page-27-2"></span>**[TPS\_BSWMDT\_04002] Provision of [BswModuleEntry](#page-34-1)** dThe interface exported by a [BswModuleDescription](#page-29-2) is the set of [implementedEntry](#page-30-1)-s provided for the usage by other modules (including "main"-functions called by the BSW Scheduler). c

**[TPS\_BSWMDT\_04153] Usage of [BswModuleEntry](#page-34-1)** dThe interface required by a [BswModuleDescription](#page-29-2) is the set of [expectedEntry](#page-30-2)-s implemented by other

<span id="page-27-3"></span>**[TPS\_BSWMDT\_04130] Linkage of [BswModuleEntry](#page-34-1)** d[BswModuleEntry](#page-34-1) referenced as [implementedEntry](#page-30-1) by one [BswModuleDescription](#page-29-2) and a [BswMod](#page-34-1)[uleEntry](#page-34-1) referenced as [expectedEntry](#page-30-2) by another [BswModuleDescription](#page-29-2) are

<span id="page-27-5"></span><sup>1</sup>Note that there may be more than one module in an ECU software with the same identifier, e.g.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

table [4.1](#page-27-6) are allowed. Other values or an empty value are not allowed. c*()*

**LIBRARY** Specifies a Library (not restricted to be used within the BSW).

**BSW\_MODULE** Specifies a single BSW module (ICC3 granularity). **BSW\_CLUSTER** Specifies a BSW module cluster (ICC2 granularity).

. Otherwise (e.g. for ICC2 clusters) the identifier must either be empty or chosen

cable[1](#page-27-5)

*[RS\\_BSWMD\\_00051\)](#page-18-1)*

*[RS\\_BSWMD\\_00025\)](#page-17-3)*

or

28 of 346

ter [5.1\)](#page-33-1) and is used here as follows:

<span id="page-27-4"></span>*[\(RS\\_BSWMD\\_00039,](#page-17-2) [RS\\_BSWMD\\_00041\)](#page-18-2)*

matching if one of the following applies:

modules. c*[\(RS\\_BSWMD\\_00039,](#page-17-2) [RS\\_BSWMD\\_00041\)](#page-18-2)*

• The identical [BswModuleEntry](#page-34-1) is referenced

according to the standard Complex Drivers all have the same identifier.

<span id="page-27-6"></span>*category Explanation*

differently from the ones given in [\[14\]](#page-9-13). c*()*

• the 2 [BswModuleEntry](#page-34-1).[shortName](#page-303-0)s are identical.

<span id="page-28-1"></span>**[constr\_4093] Entries linked to [BswModuleEntry](#page-34-1)s shall have compatible signature** d Matching [BswModuleEntry](#page-34-1)s according to [\[TPS\\_BSWMDT\\_04130\]](#page-27-3) are com-

• when the [returnType](#page-35-0)s are defined, the [SwServiceArg](#page-39-2)s in the role [return-](#page-35-0)

<span id="page-28-2"></span>**[constr\_4094] compatibility of [SwServiceArg](#page-39-2) in role [returnType](#page-35-0)** d [SwSer-](#page-39-2)

<span id="page-28-3"></span>**[constr\_4095] Compatibility of [SwServiceArg](#page-39-2) in role [argument](#page-34-2)** d [SwSer-](#page-39-2)

<span id="page-28-4"></span>**[constr\_4096] Matching [BswModuleEntry](#page-34-1)s should have compatible attributes** d Matching [BswModuleEntry](#page-34-1)s according to [\[TPS\\_BSWMDT\\_04130\]](#page-27-3) should be defined

<span id="page-28-0"></span>**[TPS\_BSWMDT\_04004] [BswModuleDescription](#page-29-2).[providedModeGroup](#page-31-0)** dWith the optional attribute [providedModeGroup](#page-31-0) a BSW module can provide a set of modes (mode group) in order to control other BSW modules which in turn

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• both define the same number of compatible arguments in same order

[viceArg](#page-39-2) in role [returnType](#page-35-0) are compatible if they are identically typed c*()*

c*[\(RS\\_BSWMD\\_00039,](#page-17-2) [RS\\_BSWMD\\_00041\)](#page-18-2)*

patible if the following condtions are fullfilled:

[viceArg](#page-39-2) in role [returnType](#page-35-0) are compatible if:

• if both do have the same [shortName](#page-303-0)

[Type](#page-35-0) shall be compatible

• they are identically typed

with identical values of the attributes

• [executionContext](#page-34-4)

• [swServiceImplPolicy](#page-35-4)

• [callType](#page-34-3)

• [isReentrant](#page-35-1)

• [serviceId](#page-35-3)

• [isSynchronous](#page-35-2)

• [bswEntryKind](#page-34-5)

c*()*

and

c*()*

c*()*

29 of 346

• both or neither of them define a [returnType](#page-35-0)

have to declare a corresponding [requiredModeGroup](#page-32-0).c*[\(RS\\_BSWMD\\_00054,](#page-19-2)*

<span id="page-29-1"></span>**[TPS\_BSWMDT\_04005] [BswModuleDescription](#page-29-2).[releasedTrigger](#page-31-1)** dWith the optional attribute [releasedTrigger](#page-31-1) a BSW module can declare a trigger which it releases. A trigger is used to raise events in other BSW modules which in turn have to

<span id="page-29-0"></span>**[TPS\_BSWMDT\_04006] [BswModuleDescription](#page-29-2).[internalBehavior](#page-30-3)** dBy the aggregation of class [BswInternalBehavior](#page-67-0) in [BswModuleDescription](#page-29-2) it is possible to add scheduling aspects to the description.c*[\(RS\\_BSWMD\\_00030,](#page-17-4)*

The declaration of function calls, dependencies, triggers and modes make up the interface of a module or cluster to be used for communication among modules on the same

For communication between partition and/or core boundaries, additional declarations

*Note* Root element for the description of a single BSW module or BSW cluster. In case it

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, AtpClassifier, AtpFeature, Atp StructureElement, CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=BswModuleDescriptions

<span id="page-29-2"></span>describes a BSW module, the short name of this element equals the name of the

module.

Point.shortLabel

xml.sequenceOffset=20

variationPoint.shortLabel

xml.sequenceOffset=6

\* aggr Describes the dependency to another BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=bswModuleDocumentation,

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1 aggr This adds a documentation to the BSW module.

declare a corresponding [requiredTrigger](#page-32-1).c*[\(RS\\_BSWMD\\_00057\)](#page-19-4)*

memory and processor core. The details are described in chapter [5.](#page-33-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

*[RS\\_BSWMD\\_00056\)](#page-19-3)*

*[RS\\_BSWMD\\_00046\)](#page-18-3)*

<span id="page-29-3"></span>bswModul eDepende ncy

<span id="page-29-4"></span>bswModul eDocumen tation

30 of 346

are required, see chapter [5.6](#page-54-0)

*Class* **BswModuleDescription**

BSW module.

[BswModuleDep](#page-49-0)

[SwComponentD](#page-311-0) [ocumentation](#page-311-0)

[endency](#page-49-0)

For [BswInternalBehavior](#page-67-0) see chapter [6.](#page-64-0)

PackageableElement, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

module. Replacement of outgoingCallback /

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=expectedEntry, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr The various BswInternalBehaviors associated with

can be called by other modules. This includes "main" functions, interrupt routines, and callbacks.

**Tags:** atp.Splitkey=implementedEntry, variation

a BswModuleDescription can be distributed over several physical files. Therefore the aggregation is

the AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally

entry which can be called from another parition or core.This entry is declared locally to this context

requiredClientServerEntry of another or the same

\* ref Specifies an entry provided by this module which

Replacement of providedEntry /

\* ref Indicates an entry which is required by this

requiredEntry.

Point.shortLabel

expectedCallback.

Point.shortLabel

«atpSplitable».

<span id="page-30-0"></span>moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by

chosen.

Scheduler.

— AUTOSAR CONFIDENTIAL —

Point.shortLabel

xml.sequenceOffset=45

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=65

**Tags:** xml.sequenceOffset=5

and will be connected to the

\* aggr Specifies that this module provides a client server

module via the configuration of the BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Attribute Type Mul. Kind Note*

[BswModuleEntr](#page-34-1)

[BswModuleEntr](#page-34-1)

[BswInternalBeh](#page-67-0)

[BswModuleClie](#page-55-2) [ntServerEntry](#page-55-2)

[avior](#page-67-0)

[y](#page-34-1)

[y](#page-34-1)

<span id="page-30-2"></span>expectedE ntry

<span id="page-30-1"></span>implement edEntry

<span id="page-30-3"></span>internalBe havior

<span id="page-30-4"></span>providedCli entServerE

ntry

31 of 346

\* aggr Specifies a data prototype provided by this module in order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData

> of another or the same module via the configuration of the BSW Scheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

this module or cluster. It can be connected to the requiredModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via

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

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

providedClientServerEntry of another or the same

\* aggr Specifies that this module requires a client server

be connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated

Point.shortLabel

xml.sequenceOffset=55

ports by an associated ServiceSwComponentType,

Point.shortLabel

[Trigger](#page-47-2) \* aggr A Trigger released by this module or cluster. It can

Point.shortLabel

Scheduler.

— AUTOSAR CONFIDENTIAL —

Point.shortLabel

xml.sequenceOffset=50

xml.sequenceOffset=35

xml.sequenceOffset=25

ServiceSwComponentType,

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-107-0)

[ModeDeclaratio](#page-43-0) [nGroupPrototyp](#page-43-0)

[BswModuleClie](#page-55-2) [ntServerEntry](#page-55-2)

[e](#page-43-0)

[ototype](#page-107-0)

<span id="page-31-3"></span>providedD ata

<span id="page-31-0"></span>providedM odeGroup

<span id="page-31-1"></span>releasedTri gger

<span id="page-31-2"></span>requiredCli entServerE

ntry

32 of 346

in oder to be provided from another partition or core.The requiredData is declared locally to this context and will be connected to the providedData

\* aggr Specifies a data prototype required by this module

of another or the same module via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

certain mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster

an external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via

via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

\* aggr Specifies that this module or cluster depends on a

Point.shortLabel

Point.shortLabel

[Trigger](#page-47-2) \* aggr Specifies that this module or cluster reacts upon

Point.shortLabel

**Table 4.2: BswModuleDescription**

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=40

xml.sequenceOffset=30

xml.sequenceOffset=60

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-107-0)

[ModeDeclaratio](#page-43-0) [nGroupPrototyp](#page-43-0)

[e](#page-43-0)

[ototype](#page-107-0)

<span id="page-32-2"></span>requiredDa

<span id="page-32-0"></span>requiredM odeGroup

<span id="page-32-1"></span>requiredTri gger

33 of 346

ta

This chapter describes the meta-model elements which are used to define the interface level of a BSW module: The description of [implementedEntry](#page-30-1)-s, [expectedEn](#page-30-2)[try](#page-30-2)-s, declaration of mode groups, declaration of triggers, dependencies from other

<span id="page-33-2"></span>**[TPS\_BSWMDT\_04007] [BswModuleEntry](#page-34-1)** dThe meta-class [BswModuleEntry](#page-34-1) is used to model the signature of a C-function callc*[\(RS\\_BSWMD\\_00011,](#page-16-7) [RS\\_BSWMD\\_00038,](#page-17-5) [RS\\_BSWMD\\_00041,](#page-18-2) [RS\\_BSWMD\\_00042\)](#page-18-4)*, see figure [5.1.](#page-33-3)

> «enumeration» SwServiceImplPolicyEnum

+functionPointerSignature

«atpVariation»

 standard inline macro inlineConditional

0..1

+swDataDefProps

+implementationDataType

0..1

modules and the interfaces for inter-partition communication.

ARElement AtpBlueprint AtpBlueprintable

BswModuleEntry + bswEntryKind :BswEntryKindEnum [0..1]

+ swServiceImplPolicy :SwServiceImplPolicyEnum

+ executionContext :BswExecutionContext + functionPrototypeEmitter :NameToken [0..1]

> AtpBlueprint AtpBlueprintable BaseType

ImplementationDataType + dynamicArraySizeProfile :String [0..1] + typeEmitter :NameToken [0..1]

> «atpVariation» +subElement

0..\* {ordered}

«atpVariation»

34 of 346

+ arraySize :PositiveInteger [0..1]

A

0..1

+baseType 0..1

AtpBlueprint AtpBlueprintable AutosarDataType

<span id="page-33-3"></span>ImplementationDataTypeElement

+ arraySizeHandling :ArraySizeHandlingEnum [0..1] + arraySizeSemantics :ArraySizeSemanticsEnum [0..1]

0..1

+swPointerTargetProps

«enumeration» BswCallType regular callback interrupt scheduled callout

SwPointerTargetProps + targetCategory :Identifier [0..1]

SwBaseType

+ callType :BswCallType

+ isReentrant :Boolean + isSynchronous :Boolean + role :Identifier [0..1] + serviceId :PositiveInteger [0..1]

«enumeration» BswExecutionContext

 task interruptCat1 interruptCat2 hook unspecified

<span id="page-33-0"></span>**5 BSW Interface**

<span id="page-33-1"></span>**5.1 BSW Module Entry**

AUTOSAR CP Release 4.3.1

Identifiable

SwServiceArg

:ArgumentDirectionEnum

+swDataDefProps 0..1

+ direction

[0..1]

+returnType 0..1

+argument 0..\* {ordered}

«atpVariation» SwDataDefProps + additionalNativeTypeQualifier :NativeDeclarationString

+ swCalibrationAccess :SwCalibrationAccessEnum [0..1] + swImplPolicy :SwImplPolicyEnum [0..1] + swIntendedResolution :Numerical [0..1] + swInterpolationMethod :Identifier [0..1] + swIsVirtual :Boolean [0..1] «atpVariation»

«atpVariation»

+subElement 0..\* {ordered}

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+ displayFormat :DisplayFormatString [0..1]

+ swValueBlockSize :Numerical [0..1]

+swDataDefProps 0..1

[0..1]

AtpStructureElement Identifiable

**Figure 5.1: Details of meta-class BswModuleEntry**

— AUTOSAR CONFIDENTIAL —

+ stepSize :Float [0..1] + swAlignment :AlignmentType [0..1]

The attributes of meta-class [BswModuleEntry](#page-34-1) are shown in the following table. The attribute [serviceId](#page-35-3) is used to identify the C-function and thus is an important infor-

**[constr\_4013] BSW service identifier** d For Standardized Interfaces, this identifier is defined in the AUTOSAR Software Specification (SWS) of the module. In case the C-function prototype represented by the entry is not standardized, it still can be used

<span id="page-34-0"></span>**[TPS\_BSWMDT\_04156] Usage of [functionPrototypeEmitter](#page-35-5)** dIf attribute [functionPrototypeEmitter](#page-35-5) is set to "RTE" the RTE shall generate the function prototypes in the Module Interlink Header File. If the attribute is set to any other value or does not exist, the BSW module shall generate and provide the prototype in its header file(s). c*[\(RS\\_BSWMD\\_00011,](#page-16-7) [RS\\_BSWMD\\_00038,](#page-17-5) [RS\\_BSWMD\\_00041,](#page-18-2)*

*Note* This class represents a single API entry (C-function prototype) into the BSW module

[Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

Time

service.

— AUTOSAR CONFIDENTIAL —

<span id="page-34-3"></span>callType [BswCallType](#page-37-0) 1 attr The type of call associated with this service.

for "infixes" apply, see description of class BswImplementation.

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, CollectableElement,

**Tags:** atp.recommendedPackage=BswModuleEntrys

The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules

[SwServiceArg](#page-39-2) \* aggr An argument belonging to this BswModuleEntry.

**Stereotypes:** atpVariation

xml.sequenceOffset=45

considered as concrete.

0..1 attr This describes whether the entry is concrete or

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=30

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

1 attr Specifies the execution context which is required

**Tags:** vh.latestBindingTime=blueprintDerivation

abstract. If the attribute is missing the entry is

(in case of entries into this module) or guaranteed (in case of entries called from this module) for this

optionally, but its value must differ from the standardized ones. c*()*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

<span id="page-34-6"></span>mation for an AUTOSAR conformance test.

*[RS\\_BSWMD\\_00042\)](#page-18-4)*

<span id="page-34-2"></span>argument (ordered)

<span id="page-34-5"></span>bswEntryKi

<span id="page-34-4"></span>executionC ontext

35 of 346

nd

*Class* **BswModuleEntry**

<span id="page-34-1"></span>or cluster.

*Attribute Type Mul. Kind Note*

[BswEntryKindE](#page-36-0)

[BswExecutionC](#page-36-1)

[ontext](#page-36-1)

[num](#page-36-0)

function prototypes. If set to "RTE", the RTE generates the function prototypes in the Module

again before is has finished.

**Tags:** xml.sequenceOffset=15

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

used for proprietary identification.

1 attr Denotes the implementation policy as a standard

be specified on interface level because it determines the signature of the call.

**Tags:** xml.sequenceOffset=5

**Tags:** xml.sequenceOffset=35

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Interfaces of AUTOSAR basic software. For non-standardized interfaces, it can optionally be

function call, inline function or macro. This has to

returns.

• True: Enables the service to be invoked again, before the service has finished. • False: It is prohibited to invoke the service

• True: This calls a synchronous service, i.e. the service is completed when the call

• False: The service (on semantical level) may not be complete when the call returns.

It shall be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one

NameToken 0..1 attr This attribute is used to control the generation of

[Boolean](#page-282-0) 1 attr Reentrancy from the viewpoint of function callers:

[Boolean](#page-282-0) 1 attr Synchronicity from the viewpoint of function callers:

<span id="page-35-0"></span>returnType [SwServiceArg](#page-39-2) 0..1 aggr The return type belonging to this bswModuleEntry.

role Identifier 0..1 attr Specifies the role of the entry in the given context.

<span id="page-35-3"></span>serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

**Table 5.1: BswModuleEntry**

— AUTOSAR CONFIDENTIAL —

instance).

Interlink Header File.

*Attribute Type Mul. Kind Note*

<span id="page-35-5"></span>functionPr ototypeEmi

<span id="page-35-1"></span>isReentran

<span id="page-35-2"></span>isSynchron

<span id="page-35-4"></span>swServiceI mplPolicy

36 of 346

[SwServiceImplP](#page-37-1) [olicyEnum](#page-37-1)

ous

tter

t

*Enumeration* **BswEntryKindEnum**

*Enumeration* **BswExecutionContext**

*Literal Description*

this service.

interruptCat1 CAT1 interrupt context always

interruptCat2 CAT2 interrupt context always

<span id="page-36-5"></span>task Task context always

<span id="page-36-2"></span>.9 caller's [BswExecution-](#page-36-1)

[Context](#page-36-1)[1](#page-36-3)

37 of 346

hook Context of an OS "hook" routine always

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3 unspecified The execution context is not specified by the API

**Tags:** atp.EnumerationValue=4

permissions. The table [5.4](#page-36-2) lists the supported combinations.

<span id="page-36-4"></span><span id="page-36-3"></span><sup>1</sup>The execution context of a [RunnableEntity](#page-304-0) is considered as task <sup>2</sup>The execution context of a [RunnableEntity](#page-304-0) is considered as task

*Literal Description*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Note* Denotes the mechanism by which the entry into the Bsw module shall be called.

<span id="page-36-0"></span>needs to be implemented by concrete BswModuleEntrys

concrete This BswModuleEntry specifies a concrete C-function with its signature.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

abstract This BswModuleEntry specifies an abstract signature of C-functions. The signature

<span id="page-36-1"></span>**Table 5.2: BswEntryKindEnum**

*Note* Specifies the execution context required or guaranteed for the call associated with

**Table 5.3: BswExecutionContext**

The RTE and *Basic Software Scheduler* do support the invocation of triggered ExecutableEntity via direct function call in some special cases. Nevertheless it shall be prevented that an [ExecutableEntity](#page-72-1) from a particular execution context calls a triggered ExecutableEntity which requires an execution context with more

— AUTOSAR CONFIDENTIAL —

callee's [BswExecutionContext](#page-36-1)[2](#page-36-4)

**task interruptCat2 interruptCat1 hook unspecified**

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**task** Supported Supported Supported Supported **interruptCat2** Supported Supported Supported **interruptCat1** Supported Supported

**unspecified** Supported Supported

**Table 5.4: Possible invocation of [ExecutableEntity](#page-72-1)s by direct function call dependent**

<span id="page-37-4"></span>**[constr\_4086] invocation of [ExecutableEntity](#page-72-1)s by direct function call depen-**

For example, if we take the fourth column in table [5.4](#page-36-2) , the invocation of an [Ex](#page-72-1)[ecutableEntity](#page-72-1) with an interruptCat1 [BswExecutionContext](#page-36-1) can be implemented with a direct function call if the [BswExecutionContext](#page-36-1) of the caller [BswMod-](#page-34-1)

This applies to the invocation of a triggered ExecutableEntity by the SchM\_Trigger, SchM\_ActMain or Rte\_Trigger APIs, or to the invocation of an OnEntry ExecutableEntity, OnTransition ExecutableEntity, OnExit ExecutableEntity or mode switch acknowledge ExecutableEntity by the SchM\_Switch or Rte\_Switch APIs. For more information about the technical terms

*Note* Denotes the mechanism by which the entry into the Bsw module shall be called.

callout Callout - provide defined means to extend the functionality of an existing module.

<span id="page-37-1"></span>**Table 5.5: BswCallType**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[uleEntry](#page-34-1) is set to task, interruptCat2, or interruptCat1.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

<span id="page-37-3"></span>callback Callback (i.e. the caller specifies the signature)

<span id="page-37-0"></span>**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=4

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

In this case caller specifies the signature.

**hook**

refer to [\[13\]](#page-9-12)

*Enumeration* **BswCallType**

*Literal Description*

interrupt Interrupt routine

<span id="page-37-2"></span>regular Regular API call

scheduled Called by the scheduler

*Enumeration* **SwServiceImplPolicyEnum**

c*()*

38 of 346

**from [BswExecutionContext](#page-36-1)**

**dent from [BswExecutionContext](#page-36-1)** d

*Package* M2::MSR::DataDictionary::ServiceProcessTask

AUTOSAR: BswModuleEntry-s).

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

standard Standard service and default value, if nothing is defined.

• [callType=](#page-34-3)='interrupt' is not allowed together with [executionContext=](#page-34-4)='task' or =='hook'

• [callType=](#page-34-3)='scheduled' is not allowed together with

• other combinations of these two enums are allowed

at a later point in time.

configuration values.

the following constraint holds for its attributes:

*Literal Description*

inlineConditional

c*()*

details see [7.](#page-118-0)

39 of 346

inline inline service definition.

macro macro service definition.

*Note* This specifies the legal values for the implementation policies for services (in

The service (in AUTOSAR: BswModuleEntry) is implemented in a way that it either resolves to an inline function or to a standard function depending on conditions set

This could be handled by using the AUTOSAR compiler abstraction macros (INLINE, LOCAL\_INLINE) and/or by further compiler switches depending on ECU

**Table 5.6: SwServiceImplPolicyEnum**

<span id="page-38-1"></span>**[constr\_4014] Call type and execution context** d Within a given [BswModuleEntry](#page-34-1),

[executionContext=](#page-34-4)='interruptCat1' or =='interruptCat2'

<span id="page-38-0"></span>**[TPS\_BSWMDT\_04008] C-symbol of [BswModuleEntry](#page-34-1)** dThe [shortName](#page-303-0) of a [BswModuleEntry](#page-34-1) shall be equal to the name of the C-function implementing it, with one exception: In case of several instances of the same module (e.g. several CAN drivers) on a single CPU, the C-function names must be made unique by inserting additional characters called "infixes". Since each BSW module instance is implemented by a separate piece of code, the infixes are defined as part of each single BswImplementation of the providing module.c*[\(RS\\_BSWMD\\_00039,](#page-17-2) [RS\\_BSWMD\\_00040\)](#page-18-5)* For

As a result, also the code of a module requiring a [BswModuleEntry](#page-34-1) with infixes needs some adjustment, but this adjustment can be made only at integration time. Currently there is no standardized mechanisms for this task in AUTOSAR, but it can be solved

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

with vendor specific configuration parameters (of the requiring modules) whose values are set at integration time according to the infixes of the actually providing modules.

used to declare the properties of the function arguments as well as of the return type. c*[\(RS\\_BSWMD\\_00039,](#page-17-2) [RS\\_BSWMD\\_00040,](#page-18-5) [RS\\_BSWMD\\_00041,](#page-18-2)*

*Note* Specifies the properties of a data object exchanged during the call of an SwService,

purpose the category shall be set to "MACRO". A reference to

The SwServiceArg can also be used in the argument list of a C-macro. For this

implementationDataType can optional be added if the actual argument has an

arguments in C.

ValueList 0..1 aggr This turns the argument of the service to an array.

**Table 5.7: SwServiceArg**

<span id="page-39-1"></span>**[TPS\_BSWMDT\_04010] [SwServiceArg](#page-39-2).[swDataDefProps](#page-39-4).[implementation-](#page-314-0)[DataType](#page-314-0)** d shall be used to relate the data definition to a reusable type definition (corresponds to a C typedef). Because [ImplementationDataType](#page-294-0) is an [AREle](#page-275-2)[ment](#page-275-2) and itself contains [SwDataDefProps](#page-313-0), it is possible to declare the required data

<span id="page-39-3"></span><sup>3</sup>[SwServiceArg](#page-39-2) and its attributes belong to the meta-model part re-engineered from MSR-SW. This subset of MSR-SW is defined by the AUTOSAR meta-model and the XML schema published as part of an AUTOSAR release. The relevant classes are shown as green in the class diagrams. See [\[6\]](#page-9-5) and [\[15\]](#page-9-14)

— AUTOSAR CONFIDENTIAL —

0..1 attr Specifies the direction of the data transfer. The

The attribute is optional for backwards

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1 aggr Data properties of this SwServiceArg.

direction shall indicate the direction of the actual information that is being consumed by the caller and/or the callee, not the direction of formal

compatibility reasons. For example, if a pointer is used to pass a memory address for the expected result, the direction shall be "out". If a pointer is used to pass a memory address with content to be read by the callee, its direction shall be "in".

<span id="page-39-0"></span>**[TPS\_BSWMDT\_04009] Usage of [SwServiceArg](#page-39-2)** dClass [SwServiceArg](#page-39-2) [3](#page-39-3)

*[RS\\_BSWMD\\_00042\)](#page-18-4)*

*Class* **SwServiceArg**

<span id="page-39-5"></span>direction [ArgumentDirecti](#page-41-1) [onEnum](#page-41-1)

swArraysiz

<span id="page-39-4"></span>swDataDef Props

for more explanation.

40 of 346

e

*Package* M2::MSR::DataDictionary::ServiceProcessTask

<span id="page-39-2"></span>e.g. an argument or a return value.

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

implementationDataType.

*Attribute Type Mul. Kind Note*

[SwDataDefProp](#page-313-0)

[s](#page-313-0)

AUTOSAR CP Release 4.3.1

is

properties as part of an [ImplementationDataType](#page-294-0) and reuse it as a data type by

[ImplementationDataTypeElement](#page-295-0) within an [ImplementationDataType](#page-294-0) allows

<span id="page-40-0"></span>**[TPS\_BSWMDT\_04011] [SwServiceArg](#page-39-2).[swDataDefProps](#page-39-4).[swPointerTarget-](#page-316-0)[Props](#page-316-0)** d together with its category (see [\[6\]](#page-9-5)) is used to declare an argument or return type as a pointer to either another data object or to a function: c*[\(RS\\_BSWMD\\_00041,](#page-18-2)*

*Note* This element defines, that the data object (which is specified by the aggregating

target which is either a data description or a function signature.

<span id="page-40-1"></span>element) contains a reference to another data object or to a function in the CPU code.

The attributes of this element describe the category and the detailed properties of the

other function.

Identifier 0..1 attr This specifies the category of the target:

**Table 5.8: SwPointerTargetProps**

A [BswModuleEntry](#page-34-1) can only be used as target of a function pointer ([SwPoint](#page-40-1)[erTargetProps](#page-40-1).[functionPointerSignature](#page-40-2)), if its [swServiceImplPolicy](#page-35-4) is

For more information on [ImplementationDataType](#page-294-0), [SwBaseType](#page-311-1) and the usage of [SwServiceArg](#page-39-2).[category](#page-293-0) in relation to [SwDataDefProps](#page-313-0) see [\[6\]](#page-9-5). Note that due

— AUTOSAR CONFIDENTIAL —

<span id="page-40-3"></span>**[constr\_4021] Implementation policy of function pointer target** d

0..1 ref The referenced BswModuleEntry serves as the

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=5

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1 aggr The properties of the target data type.

signature of a function pointer definition. Primary use case: function pointer passed as argument to

• In case of a data pointer, it shall specify the

currently no categories for BswModuleEntry

category of the referenced data.

are defined it will be empty.

• In case of a function pointer, it could be used to denote the category of the referenced BswModuleEntry. Since

referring to it. c*[\(RS\\_BSWMD\\_00041,](#page-18-2) [RS\\_BSWMD\\_00042\)](#page-18-4)*

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mul. Kind Note*

[BswModuleEntr](#page-34-1)

[SwDataDefProp](#page-313-0)

*[RS\\_BSWMD\\_00042\)](#page-18-4)*

*Base* ARObject

[y](#page-34-1)

[s](#page-313-0)

<span id="page-40-2"></span>functionPoi nterSignat ure

swDataDef Props

targetCate gory

'standard'. c*()*

41 of 346

*Class* **SwPointerTargetProps**

to declare composite types (corresponding to C-structs or -arrays).

This corresponds to a pointer in the C-language.

to constraints on [SwServiceArg](#page-39-2).[category](#page-293-0) (the category VALUE is not allowed), it is not possible to base the declaration of [SwServiceArg](#page-39-2) directly on a [SwBaseType](#page-311-1),

In case of an empty return type ("void" in C) the reference [BswModuleEntry](#page-34-1).[return-](#page-35-0)

In case of an empty argument list ("void" in C) no reference [BswModuleEntry](#page-34-1).[argu-](#page-34-2)

Note that nonetheless a [SwBaseType](#page-311-1) exists which represents the **void** type as a

It is only allowed to use the category "MACRO" for [SwServiceArg](#page-39-2) if the owning

Furthermore the usage of category "MACRO" defined in chapter "Data Categories" in [\[6\]](#page-9-5) is restricted to [SwServiceArg](#page-39-2) like defined in [\[constr\\_4087\]](#page-41-2). It is still supported that [BswModuleEntry](#page-34-1) being a macro describes its [SwServiceArg](#page-39-2) with other categories defined in table 5.7 in [\[6\]](#page-9-5) in order to express the assumed type of the return value and

<span id="page-41-0"></span>**[TPS\_BSWMDT\_04012] [SwServiceArg](#page-39-2).[direction](#page-39-5)** d allows to declare the direction of data flow c*[\(RS\\_BSWMD\\_00041,](#page-18-2) [RS\\_BSWMD\\_00042\)](#page-18-4)* (the attribute was introduced

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

<span id="page-41-3"></span>inout The argument value is passed to the callee but also passed back from the callee to

— AUTOSAR CONFIDENTIAL —

<span id="page-41-1"></span>• Arguments in ClientServerOperation can have different directions that need to be formally indicated because they have an impact on how the function

• Arguments in BswModuleEntry already determine a function signature, but the direction is used to specify the semantics, especially of pointer

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[BswModuleEntry](#page-34-1) has its [swServiceImplPolicy](#page-35-4) attribute set to macro.c*()*

in R4.0.3 and is optional for backwards compatibility reasons):

signature looks like eventually.

arguments.

in The argument value is passed to the callee.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

<span id="page-41-4"></span>Function signatures containing the keyword **void** in C deserve special attention:

i.e. [SwServiceArg](#page-39-2).[swDataDefProps](#page-39-4).[baseType](#page-313-1) must never be set.

**[constr\_4056] [BswModuleEntry](#page-34-1) with no [returnType](#page-35-0)** d

<span id="page-41-5"></span>**[constr\_4057] [BswModuleEntry](#page-34-1) with no argument** d

<span id="page-41-2"></span>**[constr\_4087] Usage of category "MACRO"** d

*Enumeration* **ArgumentDirectionEnum**

Types

*Note* Use cases:

*Literal Description*

42 of 346

the caller.

[Type](#page-35-0) shall not be set. c*()*

[ment](#page-34-2) shall be set. c*()*

pointer target.

macro argument.

out The argument value is passed from the callee to the caller.

**Table 5.9: ArgumentDirectionEnum**

This value must be chosen compatible to the role and the formal signature of the

[BswModuleEntry](#page-34-1).[returnType](#page-35-0).[direction](#page-39-5) must not have the value **in** or **inout**. c*()*

If [BswModuleEntry](#page-34-1).[argument](#page-34-2).[direction](#page-39-5) has the value **out** or **inout**, the corresponding [BswModuleEntry](#page-34-1).[argument](#page-34-2).[swDataDefProps](#page-39-4) plus eventually referred [ImplementationDataType](#page-294-0) must be such that they result in a pointer declaration.

It is also possible to specify function signatures containing the keyword **enum** in C[4](#page-42-3)

<span id="page-42-1"></span>**[TPS\_BSWMDT\_04091] Function signature containing the keyword enum in C** dThe respective [ImplementationDataType](#page-294-0) or [ImplementationDataType-](#page-295-0)[Element](#page-295-0) has to include the string "enum" in the associated [SwDataDef-](#page-313-0)[Props](#page-313-0).additionalNativeTypeDeclaration and use an associated [Com-](#page-283-1)

Hints: This information can be used by a code generator to create the correct signature. In case this method is applied to generate C-style enums it should be avoided to use the same [CompuMethod](#page-283-1) as input to a generator (for example the RTE generator) that produces preprocessor literals instead. Otherwise, the enumliterals and the preprocessor-literals might get in conflict. c*[\(RS\\_BSWMD\\_00041,](#page-18-2)*

<span id="page-42-2"></span>**[TPS\_BSWMDT\_04013] Usage of [BswModuleDescription](#page-29-2).[providedMode-](#page-31-0)[Group](#page-31-0)** d With the optional attribute [providedModeGroup](#page-31-0) a BSW module can declare one or more [ModeDeclarationGroupPrototype](#page-43-0)s, each defining a set of modes (mode group) which is used to control the activity of other BSW modules. Those other modules which require to be controlled by the mode group, must declare a compatible [ModeDeclarationGroupPrototype](#page-43-0) as attribute [requiredModeGroup](#page-32-0). See

<span id="page-42-3"></span><sup>4</sup>Note that the usage of C-enum types is not allowed for signatures created by the RTE generator.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** atp.EnumerationValue=2

**[constr\_4052] [BswModuleEntry](#page-34-1) returnType direction** d

<span id="page-42-5"></span>**[constr\_4053] [BswModuleEntry](#page-34-1) argument direction** d

<span id="page-42-4"></span>[SwServiceArg](#page-39-2) instance:

[puMethod](#page-283-1) with category TEXTTABLE.

<span id="page-42-0"></span>**5.2 BSW Mode Declaration**

figure [5.2.](#page-43-1) c*[\(RS\\_BSWMD\\_00054,](#page-19-2) [RS\\_BSWMD\\_00056\)](#page-19-3)*

*[RS\\_BSWMD\\_00042\)](#page-18-4)*

43 of 346

c*()*

AUTOSAR CP Release 4.3.1

:

ModeDeclarationGroup + onTransitionValue :PositiveInteger [0..1]

ModeErrorBehavior

+modeUserErrorBehavior 0..1 +modeManagerErrorBehavior 0..1

+ errorReactionPolicy :ModeErrorReactionPolicyEnum

ModeDeclarationGroupPrototype + swCalibrationAccess :SwCalibrationAccessEnum [0..1]

«isOfType»

1 {redefines atpType}

+type

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+requiredModeGroup

+providedModeGroup

**Figure 5.2: Details of BSW Interfaces for modes**

For the compatibility of [ModeDeclarationGroupPrototype](#page-43-0)s see [\[6\]](#page-9-5) [constr\_1074]. These declarations allow for the appropriate API generation and coordination of mode switches by the BSW Scheduler. Note that the configuration of the BSW Scheduler actually determines which provided mode group is connected to which required one. This makes the specification of the individual module independent of the overall BSW

A [ModeDeclarationGroupPrototype](#page-43-0) is based on a type definition by meta-class [ModeDeclarationGroup](#page-44-0). It is possible to use the same [ModeDeclarationGroup](#page-44-0) within the basic software and for software components above the RTE as well, therefore [ModeDeclarationGroupPrototype](#page-43-0) and [ModeDeclarationGroup](#page-44-0) are part of the CommonStructure package of the meta-model. For more information on the

By aggregation of [ModeErrorBehavior](#page-45-0) a [ModeDeclarationGroup](#page-44-0) can define the behavior of mode managers and/or mode users in case of errors. This is further ex-

(ModeDeclarationGroup) which is provided or required in the given context.

— AUTOSAR CONFIDENTIAL —

0..1 attr This allows for specifying whether or not the

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

be measured at run-time.

<span id="page-43-0"></span>enclosing ModeDeclarationGroupPrototype can

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration *Note* The ModeDeclarationGroupPrototype specifies a set of Modes

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-292-0) MultilanguageReferrable,

0..\*

0..\*

«enumeration» ModeErrorReactionPolicyEnum

<span id="page-43-1"></span> lastMode defaultMode

setup.

semantics of modes see [\[6\]](#page-9-5).

plained in [\[6\]](#page-9-5), chapter "Mode Error Behavior".

*Class* **ModeDeclarationGroupPrototype**

*Attribute Type Mul. Kind Note*

[Referrable](#page-303-1)

[SwCalibrationA](#page-311-2) [ccessEnum](#page-311-2)

<span id="page-43-2"></span>swCalibrati onAccess

44 of 346

BswModuleDescription + moduleId :PositiveInteger [0..1] AUTOSAR CP Release 4.3.1

AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

1 tref The "collection of ModeDeclarations" ( =

**Stereotypes:** isOfType

component

<span id="page-44-0"></span>**Table 5.10: ModeDeclarationGroupPrototype**

Note that by aggregating [SwCalibrationAccessEnum](#page-311-2) in the role [swCalibra](#page-43-2)[tionAccess](#page-43-2) [ModeDeclarationGroupPrototype](#page-43-0) gains the ability to become measurable. For the constraint on the possible values of [swCalibrationAccess](#page-43-2) please

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified.

CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement,

occurred.

Time

mode user).

[ModeTransition](#page-45-2) \* aggr This represents the avaliable ModeTransitions of

manager).

PositiveInteger 0..1 attr The value of this attribute shall be taken into

**Table 5.11: ModeDeclarationGroup**

— AUTOSAR CONFIDENTIAL —

1 ref The initial mode of the ModeDeclarationGroup.

1..\* aggr The ModeDeclarations collected in this ModeDeclarationGroup.

**Stereotypes:** atpVariation

0..1 aggr This represents the ability to define the error

the ModeDeclarationGroup

0..1 aggr This represents the definition of the error behavior

account by the RTE generator for

the transition between two statuses.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

This mode is active before any mode switches

**Tags:** vh.latestBindingTime=blueprintDerivation

behavior expected by the mode manager in case of errors on the mode user side (e.g. terminated

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode

programmatically representing a value used for

**Tags:** atp.recommendedPackage=ModeDeclarationGroups *Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, AtpClassifier, AtpType,

ModeDeclarationGroup) supported by a

*Attribute Type Mul. Kind Note*

type [ModeDeclaratio](#page-44-0) [nGroup](#page-44-0)

*Class* **ModeDeclarationGroup**

[Referrable](#page-303-1)

[ModeDeclaratio](#page-45-1)

[ModeErrorBeha](#page-45-0)

[ModeErrorBeha](#page-45-0)

initialMode [ModeDeclaratio](#page-45-1) [n](#page-45-1)

[n](#page-45-1)

[vior](#page-45-0)

[vior](#page-45-0)

*Attribute Type Mul. Kind Note*

refer to [\[6\]](#page-9-5).

<span id="page-44-2"></span>modeDecl aration

modeMana gerErrorBe havior

modeTran sition

modeUser ErrorBeha vior

<span id="page-44-1"></span>onTransitio nValue

45 of 346

generating the source code representation of this

*Class* **ModeDeclaration**

*Class* **ModeTransition**

[n](#page-45-1)

[n](#page-45-1)

*Class* **ModeErrorBehavior**

*Base* ARObject

[n](#page-45-1)

*Literal Description*

<span id="page-45-6"></span>enteredMo

<span id="page-45-5"></span>exitedMod

defaultMod

errorReacti onPolicy

46 of 346

e

de

e

<span id="page-45-1"></span>in the meta-model.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration *Note* This represents the ability to specify the reaction on a mode error.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-292-0)

MultilanguageReferrable, [Referrable](#page-303-1)

context of a ModeDeclarationGroup.

MultilanguageReferrable, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[ModeDeclaratio](#page-45-1)

[ModeErrorReac](#page-45-3) [tionPolicyEnum](#page-45-3)

*Enumeration* **ModeErrorReactionPolicyEnum**

**Tags:** atp.EnumerationValue=0

[ModeDeclaratio](#page-45-1)

[ModeDeclaratio](#page-45-1)

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-292-0)

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined

<span id="page-45-4"></span>value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

<span id="page-45-2"></span>**Table 5.12: ModeDeclaration**

*Note* This meta-class represents the ability to describe possible ModeTransitions in the

<span id="page-45-0"></span>**Table 5.13: ModeTransition**

*Note* This represents the ability to define the error behavior in the context of mode handling.

**Table 5.14: ModeErrorBehavior**

defaultMode This represents the ability to switch to the defaultMode in case of a mode error.

— AUTOSAR CONFIDENTIAL —

ModeDeclaration.

1 ref This represents the entered model of the

1 ref This represents the exited mode of the

0..1 ref This represents the ModeDeclaration that is

enclosing ModeDeclarationGroup.

1 attr This represents the ability to define the policy in

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

considered the error mode in the context of the

terms of which default model shall apply in case

ModeTransition.

ModeTransition

<span id="page-45-3"></span>an error occurs.

lastMode This represents the ability to keep the last mode in case of a mode error.

**Table 5.15: ModeErrorReactionPolicyEnum**

In order to avoid conflicts in generated header files which might be included in the same

**[constr\_4059] Different mode groups referred by a BSWM must have different names** d A [BswModuleDescription](#page-29-2) may not refer to different [ModeDeclara](#page-44-0)[tionGroup](#page-44-0)s (via [requiredModeGroup](#page-32-0) and/or [providedModeGroup](#page-31-0)) having the

The attributes [ModeDeclaration](#page-45-1).[value](#page-45-4) and [ModeDeclarationGroup](#page-44-0).[onTran](#page-44-1)[sitionValue](#page-44-1) and the [category](#page-293-0) of [ModeDeclarationGroup](#page-44-0) allow to determine the generation of source code from the formal definition. For constraints on these

**[TPS\_BSWMDT\_04014] [ModeRequestTypeMap](#page-46-1) in BSW** dFurthermore, it is required to define a [ModeRequestTypeMap](#page-46-1) in order to explicitly specify by which data type a

ImplementationDataType. This ImplementationDataType shall be used to implement

<span id="page-46-1"></span>1 ref This is the corresponding

type.

**Table 5.16: ModeRequestTypeMap**

<span id="page-46-3"></span>**[constr\_4063] Restrictions of [ModeRequestTypeMap](#page-46-1) in BSW** d For every [Mod](#page-44-0)[eDeclarationGroup](#page-44-0) referenced by a [ModeDeclarationGroupPrototype](#page-43-0) used in a [BswModuleDescription](#page-29-2) a [ModeRequestTypeMap](#page-46-1) shall exist that points to the [ModeDeclarationGroup](#page-44-0) and also to an eligible [ImplementationDataType](#page-294-0).

The [ModeRequestTypeMap](#page-46-1) shall be aggregated by a [DataTypeMappingSet](#page-284-0) which is referenced from the [BswInternalBehavior](#page-67-0) that is aggregated by the [BswMod-](#page-29-2)

Refer to [\[6\]](#page-9-5) for restrictions on the [ImplementationDataType](#page-294-0) that can be used for such a mapping. Since provided and required modes are connected via ECU config-

— AUTOSAR CONFIDENTIAL —

ImplementationDataType. It shall be modeled along the idea of an "unsigned integer-like" data

1 ref This is the corresponding ModeDeclarationGroup.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[ModeDeclarationGroup](#page-44-0) is implemented: c*[\(RS\\_BSWMD\\_00056\)](#page-19-3)*

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration *Note* Specifies a mapping between a ModeDeclarationGroup and an

**Tags:** atp.EnumerationValue=1

<span id="page-46-2"></span>C-file, the following constraint holds:

*Class* **ModeRequestTypeMap**

the ModeDeclarationGroup.

*Attribute Type Mul. Kind Note*

[Implementation](#page-294-0) [DataType](#page-294-0)

[ModeDeclaratio](#page-44-0)

[nGroup](#page-44-0)

<span id="page-46-0"></span>attributes refer to [\[6\]](#page-9-5).

*Base* ARObject

[uleDescription](#page-29-2). c*()*

47 of 346

implement ationDataT

modeGrou

ype

p

same [shortName](#page-303-0) but different elements. c*()*

uration, it is not possible to check constraints on these [ImplementationDataType](#page-294-0)s

<span id="page-47-1"></span>**[TPS\_BSWMDT\_04015] Usage of [Trigger](#page-47-2) in BSW** dWith the optional attribute [re](#page-31-1)[leasedTrigger](#page-31-1) a BSW module can declare that it releases one or more [Trig](#page-47-2)[ger](#page-47-2)s which are used to trigger events across BSW modules. Other modules which want to react on such a trigger, must declare a compatible [Trigger](#page-47-2) as attribute [requiredTrigger](#page-32-1) (for the compatibility of [Trigger](#page-47-2)s refer to [\[6\]](#page-9-5) [constr\_1038]). These declarations together with the associated event model (see chapter [6.7\)](#page-89-0) allow for the appropriate API generation and coordination by the BSW Scheduler. c

Note that the configuration of the BSW Scheduler actually determines which released trigger is connected to which required one. This makes the specification of the individ-

*Note* A trigger which is provided (i.e. released) or required (i.e. used to activate something)

**Table 5.17: Trigger**

A [Trigger](#page-47-2) declaration can optionally set an attribute to define its queuing behavior. This is in more detail explained in [\[6\]](#page-9-5). The usage of the enumeration type [SwImplPol-](#page-317-0)

<span id="page-47-4"></span>**[constr\_4060] Allowed values of [Trigger](#page-47-2).[swImplPolicy](#page-47-3) for BSW** d The **only** allowed values for the attribute [Trigger](#page-47-2).[swImplPolicy](#page-47-3) are either STANDARD (in which case the [Trigger](#page-47-2) processing does not use a queue) or QUEUED (in which case the

— AUTOSAR CONFIDENTIAL —

0..1 attr This attribute, when set to value queued, allows for a queued processing of Triggers.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

periodically (time or angle) driven external trigger.

0..1 aggr Optional definition of a period in case of a

on the level of BSWMDs only.

*Class* **Trigger**

<span id="page-47-3"></span>swImplPoli

triggerPeri

cy

od

48 of 346

<span id="page-47-0"></span>**5.3 BSW Trigger Declaration**

*[\(RS\\_BSWMD\\_00057,](#page-19-4) [RS\\_BSWMD\\_00059\)](#page-19-5)*

<span id="page-47-2"></span>in the given context.

[SwImplPolicyEn](#page-317-0)

Multidimensiona

[um](#page-317-0)

lTime

*Attribute Type Mul. Kind Note*

ual module independent of the overall BSW setup.

MultilanguageReferrable, [Referrable](#page-303-1)

processing of [Trigger](#page-47-2)s positively uses a queue). c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::TriggerDeclaration

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-292-0)

[icyEnum](#page-317-0) in [Trigger](#page-47-2).[swImplPolicy](#page-47-3) is restricted in the following way:

Figure [5.3](#page-49-1) and the following table show the details of class [BswModuleDependency](#page-49-0). This class represents the expectations of one BSW module or cluster on another BSW

It should be noted, that in order to define a dependency it is not required to have a complete model of the the targeted [BswModuleDescription](#page-29-2). This allows to maintain each BSWMD separately. Nonetheless, the target module needs to be identified by the attribute [BswModuleDependency](#page-49-0).[targetModuleId](#page-50-3) and/or the «atpUriDef» reference [BswModuleDependency](#page-49-0).[targetModuleRef](#page-50-4). Of course, if both attributes

Because the module identifier is not always sufficient to identify the target module (e.g. Complex Drivers all have the same module ID), the usage of [targetModuleRef](#page-50-4) is

• [BswModuleDescription](#page-29-2).[bswModuleDependency](#page-29-3).[targetModuleId](#page-50-3) (if given) must differ from [BswModuleDescription](#page-29-2).[moduleId](#page-30-0). This does not hold if the value is 254 (used for IO Hardware Abstraction modules) or 255 (used

• [BswModuleDependency](#page-49-0).[targetModuleRef](#page-50-4) (if given) must differ from the package location of the [BswModuleDescription](#page-29-2) that owns the [BswMod-](#page-49-0)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-48-2"></span>**[constr\_4038] [bswModuleDependency](#page-29-3) must refer to a different module** d

<span id="page-48-0"></span>**5.4 BSW Module Dependency**

are used their values must be consistent.

A module cannot state a dependency to itself:

for Complex Driver modules).

[uleDependency](#page-49-0).

<span id="page-48-1"></span>**5.4.1 General**

module or cluster.

recommended.

c*()*

49 of 346

Identifiable

Identifiable

deprecated association

ServiceNeeds

The aggregation is marked as «atpSplitable» to allow for extension during the ECU configuration

This association is deprecated since R4.0.3, since ServiceNeeds shall be associated with the new element BswServiceDependency within the

«atpSplitable» +serviceItem 0..\*

ARElement AtpBlueprint AtpBlueprintable

BswModuleDependency + targetModuleId :PositiveInteger [0..1]

+ swServiceImplPolicy :SwServiceImplPolicyEnum

BswModuleEntry + bswEntryKind :BswEntryKindEnum [0..1]

+ executionContext :BswExecutionContext + functionPrototypeEmitter :NameToken [0..1]

+ callType :BswCallType

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription + moduleId :PositiveInteger

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +bswModuleDependency

<span id="page-49-1"></span>«atpUriDef,atpVariation»

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

«atpVariation,atpSplitable»

+expectedEntry 0..\*

0..\*

0..\*

<span id="page-49-0"></span>**Figure 5.3: Details of class BswModuleDependency**

*Note* This class collects the dependencies of a BSW module or cluster on a certain other

[ServiceNeeds](#page-221-0) \* aggr A single item (example: Nv block) for which the

process.

BswInternalBehavior.

Status=removed

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** atpSplitable

xml.sequenceOffset=20

**Tags:** atp.Splitkey=shortName; atp.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

quality of a service is defined.

+implementedEntry

[0..1]

+targetModuleRef 0..1

*Class* **BswModuleDependency**

BSW module.

<span id="page-49-2"></span>serviceIte

m

50 of 346

*Attribute Type Mul. Kind Note*

+ isReentrant :Boolean + isSynchronous :Boolean + role :Identifier [0..1] + serviceId :PositiveInteger [0..1]

This information is optional, because the target

«atpUriDef» because the reference shall be used to identify the target module without actually needing the description of that target module.

**Tags:** vh.latestBindingTime=preCompileTime

PositiveInteger 0..1 attr AUTOSAR identifier of the target module of which

targetModuleRef.

the dependencies are defined.

module may also be identified by

**Stereotypes:** atpUriDef; atpVariation

**Tags:** xml.sequenceOffset=5

0..1 ref Reference to the target module. It is an

xml.sequenceOffset=7

**Table 5.18: BswModuleDependency**

The set of [expectedEntry](#page-30-2)-s represent the interface imported from another module

It is important to note that via [BswModuleDependency](#page-49-0) the module description that owns the dependency refers to model elements which are also referred by the description of the module it depends on. This holds especially for instances of [BswMod](#page-34-1)[uleEntry](#page-34-1) but also for other [ARElement](#page-275-2)s like data types referred from there. In order to avoid inconsistencies, one should put such mutually used M1 elements under a well

Rules for the package location of standardized M1 model elements are given in [\[1\]](#page-9-0),

<span id="page-50-1"></span>**[TPS\_BSWMDT\_04016] Location of standardized [BswModuleEntry](#page-34-1)-s** d Instances of standardized [BswModuleEntry](#page-34-1)s defined for an AUTOSAR module <module>[5](#page-50-5) shall be located under a package AUTOSAR\_<module>/BswModuleEntrys/c

**[TPS\_BSWMDT\_04017] Reference to standardized [BswModuleEntry](#page-34-1)-s** d If a BSWMD refers to a standardized [BswModuleEntry](#page-34-1) via [implementedEntry](#page-30-1) or [ex](#page-30-2)[pectedEntry](#page-30-2) it shall also use the path AUTOSAR\_<module>/BswModuleEntrys/

<span id="page-50-5"></span><sup>5</sup>Here <module> is the module abbreviation of the standardized ICC3 module to which the API is

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

chapter *Identifying M1 elements in packages*. As a consequence we can state:

*Attribute Type Mul. Kind Note*

[BswModuleDes](#page-29-2)

[cription](#page-29-2)

in terms of function calls.

<span id="page-50-0"></span>**5.4.2 Dependency and Packages**

defined location in terms of [ARPackage](#page-275-1)s.

*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00028\)](#page-17-0)*

<span id="page-50-2"></span>AUTOSAR\_Can/BswModuleEntrys/Can\_SetControllerMode

<span id="page-50-3"></span>targetMod uleId

<span id="page-50-4"></span>targetMod uleRef

for example

belongs.

51 of 346

thus indicating that it relies on the AUTOSAR compliant implementation of the referred

It is highly recommended to follow an analog pattern (but not starting with AUTOSAR)

this would indicate that the BSWMD relies on a vendor specific function resp. callback

In this example, we would instead of *Can* use a non-standardized module name if the referred module is a Complex Driver. In this case, the module name would be equal to the [BswModuleDescription](#page-29-2).[shortName](#page-303-0) of the BSWMD of that Complex Driver.

Note that [expectedEntry](#page-30-2)-s do also include calls in interrupt context. An example

Consider we want to describe the callback-dependencies of an external EEPROM driver module from the (standardized) AUTOSAR SPI module. Consider the SPI driver offers an outgoing callback "EndJobNotification" always called in interrupt context. To describe the dependency we would have to create an instance [BswModuleDescrip-](#page-29-2)

• [bswModuleDependency](#page-29-3).[targetModuleId](#page-50-3) = module identifier of the SPI driver (alternatively, we could use [bswModuleDependency](#page-29-3).[targetMod-](#page-50-4)

Figure [5.4](#page-52-1) shows another example for an M1 model of a dependency between two hypothetical BSW modules. The dependency includes one regular function implemented by the lower layer module "Any" (which could stand for an MCAL module) and two

<span id="page-51-1"></span><sup>6</sup>The recommended name of the package that should be the immediate container of instances of a given meta-class derived from [ARElement](#page-275-2) is defined as an UML-tag and can be seen in the respective

<span id="page-51-2"></span><sup>7</sup>The AUTOSAR BSW architecture distinguishes the semantics of *callback* and *callout*: Whereas a *callback* notifies something to an upper layer module, a *callout* is used to add functionality to the calling

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[tion](#page-29-2).[bswModuleDependency](#page-29-3) and do the following assignments:

callbacks implemented by the upper layer Module "MyComplexDriver"[7](#page-51-2)

module. Within the BSWMD, these two mechanisms can be described in the same way.

API functions. c*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00028\)](#page-17-0)*

<vendor\_specific\_prefix>\_<module>/BswModuleEntrys/

In addition, the value of [targetModuleRef](#page-50-4) should be set to

VendorX\_Can/BswModuleEntrys/Can\_SpecialFunction

<span id="page-51-0"></span>**5.4.3 Dependency: Examples and Constraints**

of the referred module (for example *Can*).

VendorX\_Can/BswModuleDescriptions/Can

its dependency to a path like

for example

could be as follows:

[uleRef](#page-50-4))

class table.

52 of 346

for the package names of non-standardized [ARElement](#page-275-2)s too.[6](#page-51-1)

AUTOSAR CP Release 4.3.1

.

If a BSWMD refers in

:BswModuleDescription shortName = MyComplexDriver

:BswModuleDescription

+expectedEntry +implementedEntry +expectedEntry

**Figure 5.4: Example for an M1 model of a dependency between two modules**

Note that the model of the outgoing callbacks can (in general) only be completed at configuration time, because the number and names of the [BswModuleEntry](#page-34-1)s used as callbacks might be unknown at the time the BSWMD of the lower level module is delivered. However at that point in time it is still possible to describe the signature of the callback function by using an [AtpBlueprint](#page-278-1) of the intended [BswModuleEntry](#page-34-1) and to deliver this description together with the BSWMD of the lower level module. For

In addition to direct function calls, two BSW modules can also be connected via triggers or modes declared in their interfaces. This does not show up as a dependency, because the actual connection is created by the configuration of the BSW Scheduler.

Note that a [BswModuleDependency](#page-49-0) can also contain [ServiceNeeds](#page-221-0). However, this is a deprecated relationship (only allowed for backwards compatibility) since the declaration of [ServiceNeeds](#page-221-0) has been moved to the internal behavior level, see chap-

The [BswEntryRelationshipSet](#page-53-0) describes a collection of [BswEntryRelation](#page-53-1)[ship](#page-53-1)s. A [BswEntryRelationship](#page-53-1) describes a relationship between two [BswMod](#page-34-1)[uleEntry](#page-34-1)s and the type of relationship. This is typically used to express that a concrete [BswModuleEntry](#page-34-1) is derived from an abstract [BswModuleEntry](#page-34-1). In this case the bswEntryRelationshipType is set to drivedFrom, the [BswEntryRelation](#page-53-1)[ship](#page-53-1).[from](#page-53-2) references the abstract [BswModuleEntry](#page-34-1) and the [BswEntryRelation-](#page-53-1)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

:BswModuleEntry callType = callback shortName = Any\_Job1Done

+expectedEntry +implementedEntry

+implementedEntry

moduleId = 42 shortName = Any

:BswModuleEntry serviceId = 111 callType = regular shortName = Any\_DoJob

+bswModuleDependency

:BswModuleDependency targetModuleId = 42 shortName = MyDependency

<span id="page-52-1"></span>+targetModuleRef

more details on the blueprint concept refer to [\[9\]](#page-9-8).

<span id="page-52-0"></span>**5.5 [BswModuleEntry](#page-34-1) Relationship Set**

[ship](#page-53-1).[to](#page-53-3) references the concrete [BswModuleEntry](#page-34-1).

ter [13.](#page-216-0)

53 of 346

AUTOSAR CP Release 4.3.1

:BswModuleEntry callType = callback shortName = Any\_Job2Done

BswModuleEntry

+from 1 +to 1

BswEntryRelationship + bswEntryRelationshipType :BswEntryRelationshipEnum

+ bswEntryKind :BswEntryKindEnum [0..1]

+ executionContext :BswExecutionContext + functionPrototypeEmitter :NameToken [0..1]

1..\* aggr Relationship between two BswModuleEntrys.

1 attr Denotes the type of the relationship.

drivedFrom.

**Table 5.20: BswEntryRelationship**

— AUTOSAR CONFIDENTIAL —

<span id="page-53-4"></span>BswModuleEntry

**Tags:** xml.sequenceOffset=5

1 ref Type of relationship that refers to the abstract

1 ref Type of relationship that refers to the concrete

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswModuleEntry. Please notice that in this case the bswEntryRelationshipType shall be set to

+ swServiceImplPolicy :SwServiceImplPolicyEnum

+ callType :BswCallType

+ isReentrant :Boolean + isSynchronous :Boolean + role :Identifier [0..1] + serviceId :PositiveInteger [0..1]

ARElement AtpBlueprint AtpBlueprintable BswEntryRelationshipSet

*Class* **BswEntryRelationshipSet**

[BswEntryRelati](#page-53-1)

[onship](#page-53-1)

*Class* **BswEntryRelationship**

[BswEntryRelati](#page-53-4) [onshipEnum](#page-53-4)

*Enumeration* **BswEntryRelationshipEnum**

*Base* ARObject

<span id="page-53-2"></span>from [BswModuleEntr](#page-34-1) [y](#page-34-1)

<span id="page-53-3"></span>to [BswModuleEntr](#page-34-1) [y](#page-34-1)

bswEntryR elationship

bswEntryR elationship Type

*Note*

54 of 346

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

«enumeration» BswEntryKindEnum

«enumeration» BswEntryRelationshipEnum derivedFrom

+bswEntryRelationship

1..\*

<span id="page-53-0"></span>**Figure 5.5: BswEntryRelationshipSet**

[Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

<span id="page-53-1"></span>**Table 5.19: BswEntryRelationshipSet**

*Note* Describes a relationship between two BswModuleEntrys and the type of relationship.

 abstract concrete

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces *Note* Describes a set of relationships between two BswModuleEntrys.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.recommendedPackage=BswEntryRelationshipSets *Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, CollectableElement,

AUTOSAR CP Release 4.3.1

ARElement AtpBlueprint AtpBlueprintable

derivedFrom Describes that the BswModuleEntry referenced as "to" needs to have the same signature as the "abstract" BswModuleEntry referenced as "from".

**Table 5.21: BswEntryRelationshipEnum**

AUTOSAR BSW has the ability to communicate across partition boundaries which in-

While this is in general possible over the RTE by using Ports and Software Components (e.g. Complex Drivers) on top of the BSW modules, there exist more efficient mechanisms of doing this with the help of "glue code" provided by the BSW Scheduler

These mechanisms follow the Client-Server communication pattern or the Sender-Receiver communication pattern of the VFB - see [\[17\]](#page-9-16) - but cannot be used for inter-

> +expectedEntry 0..\*

+implementedEntry

0..\*

+providedClientServerEntry

+requiredClientServerEntry

+providedData 0..\*

0..\*

0..\*

+requiredData 0..\*

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-54-3"></span>**Figure 5.6: BSW Interfaces for inter-partition and multicore communication**

— AUTOSAR CONFIDENTIAL —

<span id="page-54-2"></span><sup>8</sup>AUTOSAR currently supports at most one BSW partition per core. However, the meta-model part

**Tags:** atp.EnumerationValue=0

cludes communication across processor core boundaries.[8](#page-54-2)

part of the RTE. See [\[16\]](#page-9-15) for a detailed guideline.

The required meta-model part is shown in Figure [5.6.](#page-54-3)

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription + moduleId :PositiveInteger [0..1]

described here is independent on this restriction.

55 of 346

<span id="page-54-0"></span>**5.6 BSW Inter-Partition Interface**

*Literal Description*

<span id="page-54-1"></span>**5.6.1 Overview**

ECU communication.

AUTOSAR CP Release 4.3.1

ARElement AtpBlueprint AtpBlueprintable

AutosarDataPrototype

Referrable

VariableDataPrototype

BswModuleClientServerEntry + isReentrant :Boolean [0..1] + isSynchronous :Boolean [0..1]

BswModuleEntry + bswEntryKind :BswEntryKindEnum [0..1]

+ swServiceImplPolicy :SwServiceImplPolicyEnum

+ executionContext :BswExecutionContext + functionPrototypeEmitter :NameToken [0..1]

+encapsulatedEntry 1

+ callType :BswCallType

+ isReentrant :Boolean + isSynchronous :Boolean + role :Identifier [0..1] + serviceId :PositiveInteger [0..1]

<span id="page-55-0"></span>**5.6.2 Client-Server**

*Class* **BswModuleClientServerEntry**

*Base* ARObject, [Referrable](#page-303-1)

[y](#page-34-1)

[BswModuleEntr](#page-34-1)

<span id="page-55-5"></span>encapsulat edEntry

<span id="page-55-4"></span>isReentran

<span id="page-55-6"></span>isSynchron

ous

56 of 346

t

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.recommendedPackage=BswModuleEntrys

*Note* This meta-class represents a single API entry into the BSW module or cluster that has the ability to be called in client-server fashion via the BSW Scheduler.

<span id="page-55-2"></span>In this regard it is more special than BswModuleEntry and can be seen as a wrapper

1 ref The underlying BswModuleEntry.

[Boolean](#page-282-0) 0..1 attr Reentrancy from the viewpoint of clients invoking

[Boolean](#page-282-0) 0..1 attr Synchronicity from the viewpoint of clients

**Table 5.22: BswModuleClientServerEntry**

<span id="page-55-1"></span>**[TPS\_BSWMDT\_04098] Declaration of [BswModuleClientServerEntry](#page-55-2)** d With the optional attribute [providedClientServerEntry](#page-30-4) a BSW module can declare that it provides a [BswModuleClientServerEntry](#page-55-2) that can be used in the server

(which may be a different or the same module) must declare a compatible [BswModule-](#page-55-2)[ClientServerEntry](#page-55-2) as attribute [requiredClientServerEntry](#page-31-2). These declarations together with the associated event model (see chapter [6.7\)](#page-89-0) allow for the appropriate API generation and coordination by the BSW Scheduler. c*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

<span id="page-55-7"></span><span id="page-55-3"></span><sup>9</sup>This does not exclude configurations where client and server are executed in the same partition.

— AUTOSAR CONFIDENTIAL —

role for client-server communication across partition boundaries.[9](#page-55-3)

**Tags:** xml.sequenceOffset=5

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=15

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

returns.

the service via the BSW Scheduler:

again before is has finished.

invoking the service via the BSW Scheduler:

• True: This calls a synchronous service, i.e. the service is completed when the call

• False: The service (on semantical level) may not be complete when the call returns.

. The client module

• True: Enables the service to be invoked again, before the service has finished. • False: It is prohibited to invoke the service

around the BswModuleEntry to which it refers (property encapsulatedEntry).

**[constr\_4074] Compatibility of [BswModuleClientServerEntry](#page-55-2)-s** dTwo [BswMod](#page-55-2)[uleClientServerEntry](#page-55-2)-s are compatible if and only if all of the following conditions

• Their reentrancy values are identical. These values are taken from the attribute [isReentrant](#page-55-4) or, if this is undefined, from [encapsulatedEntry](#page-55-5).[isReen-](#page-35-1)

• Their synchronicity values are identical. These values are taken from the attribute [isSynchronous](#page-55-6) or, if this is undefined, from [encapsulatedEntry](#page-55-5).[isSyn-](#page-35-2)

• The two [BswModuleEntry](#page-34-1)-s referred as [encapsulatedEntry](#page-55-5) have com-

Note that the configuration of the BSW Scheduler determines which [provided-](#page-30-4)[ClientServerEntry](#page-30-4) is actually connected to which [requiredClientServerEn](#page-31-2)[try](#page-31-2). This makes the specification of the individual module independent of the overall

<span id="page-56-0"></span>**[TPS\_BSWMDT\_04099] Semantics of [BswModuleClientServerEntry](#page-55-2) attributes** d The optional attributes [BswModuleClientServerEntry](#page-55-2).[isReentrant](#page-55-4) and [BswModuleClientServerEntry](#page-55-2).[isSynchronous](#page-55-6) can have different values than the corresponding attributes of the referred [BswModuleClientServerEntry](#page-55-2).[en](#page-55-5)[capsulatedEntry](#page-55-5), because the first two attributes describe properties seen by a client calling via the BSW Scheduler wheres the latter contains the properties seen by

If one of these attributes is undefined, its value is considered as equal to the respective

<span id="page-56-1"></span>**[TPS\_BSWMDT\_04100] Different ways of referring [BswModuleEntry](#page-34-1)** d In a given BSWMD a [BswModuleEntry](#page-34-1), i.e. the declaration of a function signature, can be

1. as part of the "direct" module interface, namely as [implementedEntry](#page-30-1) or [ex-](#page-30-2)

2. as part of the client-server "remote" interface via [BswModuleClientServer-](#page-55-2)

The two possibilities may be combined for one [BswModuleEntry](#page-34-1) in the same BSWMD if the entry is called directly and via client-server as well. However, if the [BswMod](#page-34-1)[uleEntry](#page-34-1) is *only* used in client-server manner it is recommended not to use the first

Especially, it is not required to state a [bswModuleDependency](#page-29-3) in this case, since the actual connection is done at configuration time and the two module environments

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

attribute of the referred [encapsulatedEntry](#page-55-5). c*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

hold:

c*()*

BSW setup.

direct callers.

referred in two different ways:

[Entry](#page-55-2).[encapsulatedEntry](#page-55-5)

[pectedEntry](#page-30-2)

possibility *in addition*.

57 of 346

[trant](#page-35-1).

[chronous](#page-35-2).

pletely identical attributes.

need not to exchange header files. c*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

<span id="page-57-3"></span>nature of the function call on the server side:

• executionContext must be [task](#page-36-5).

<span id="page-57-0"></span>**5.6.3 Sender-Receiver**

[uleDescription](#page-29-2).[requiredData](#page-32-2):

• It shall not have an [initValue](#page-108-2).

c*()*

*()*

58 of 346

[latedEntry](#page-55-5) must have attribute values as follows:

• callType must be [regular](#page-37-2) or [callback](#page-37-3).

coordination by the BSW Scheduler. c*[\(RS\\_BSWMD\\_00067\)](#page-20-4)*

the individual module independent of the overall BSW setup.

• Its swDataDefProps.[swImplPolicy](#page-315-0) shall be set to [queued](#page-317-1).

Client-Server communication via the BSW Scheduler implies some constraints on the

**[constr\_4076] Constraints on [BswModuleEntry](#page-34-1) used for Client-Server** d A [BswModuleEntry](#page-34-1) used in the role [BswModuleClientServerEntry](#page-55-2).[encapsu-](#page-55-5)

<span id="page-57-1"></span>**[TPS\_BSWMDT\_04101] Declaration of [providedData](#page-31-3) and [requiredData](#page-32-2)** d With the optional attribute [providedData](#page-31-3) a BSW module can declare that it provides a [VariableDataPrototype](#page-107-0) that can be used in the sender role for sender-server communication across partition boundaries.[10](#page-57-2) The receiver module (which may be a different or the same module) shall declare a compatible [VariableDataPrototype](#page-107-0) as attribute [requiredData](#page-32-2) (for the compatibility of [VariableDataPrototype](#page-107-0)s refer to [\[6\]](#page-9-5) [constr\_1068]). These declarations together with the associated event model (see chapter [6.7\)](#page-89-0) and ECU configuration allow for the appropriate API generation and

<span id="page-57-4"></span>**[constr\_4075] Constraints for [providedData](#page-31-3) and [requiredData](#page-32-2)** d Sender-Receiver communication in BSW is restricted to the pattern of so-called *explicit communication* (in the same way as described for software components in [\[6\]](#page-9-5)) with queued behavior. This leads to some constraints for the [VariableDataProto](#page-107-0)[type](#page-107-0) referred in the role [BswModuleDescription](#page-29-2).[providedData](#page-31-3) or [BswMod-](#page-29-2)

• Its swDataDefProps.calibrationAccess shall be set to notAccessable.

There are no further formal constraints on the attributes of the [VariableDataPro](#page-107-0)[totype](#page-107-0) to be used in these roles or on the underlying [AutosarDataPrototype](#page-278-2). c

Note that the ECU configuration of the BSW Scheduler determines which [provided-](#page-31-3)[Data](#page-31-3) is actually connected to which [requiredData](#page-32-2). This makes the specification of

<span id="page-57-2"></span><sup>10</sup>This does not exclude configurations where sender and receiver are executed in the same partition.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

When a high number of software components are integrated on an ECU the allocation of the RTE communication buffers (e.g. for implicit communication) or allocation of specific functions is getting a crucial performance factor. With the knowledge how often RTE API is invoked and consequential how often accesses to data are executed it is possible to optimize the implementation. For instance buffers with a high access

The meta-class [AccessCountSet](#page-58-3) provides a collection of count values how often an implementation invokes RTE / SchM APIs provided for certain [AbstractAccess-](#page-59-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Access

*Note* This meta-class provides a set of count values evaluated according to the rules of a

[AccessCount](#page-58-4) 1..\* aggr Count value for a AbstractAccessPoint.

**Stereotypes:** atpVariation

NameToken 1 attr This attribute defines the name of the count profile

numbers.

applicable.

— AUTOSAR CONFIDENTIAL —

determined accesses

**Stereotypes:** atpVariation

<span id="page-58-4"></span>**Table 5.23: AccessCountSet**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Access

*Note* This meta-class provides one count value for a AbstractAccessPoint.

<span id="page-58-5"></span>value PositiveInteger 1 attr This attribute represents the number of

**Tags:** vh.latestBindingTime=preCompileTime

used to determine the AccessCount.value

1 ref AbstractAccessPoint for which the count value is

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** vh.latestBindingTime=preCompileTime

<span id="page-58-0"></span>**5.7 Count Value Sets**

<span id="page-58-2"></span>**5.7.2 AccessCountSets**

*Class* **AccessCountSet**

<span id="page-58-3"></span>Count

*Base* ARObject

*Class* **AccessCount**

*Base* ARObject

Count

[Point](#page-59-0)

accessCou

<span id="page-58-6"></span>countProfil

accessPoi

nt

59 of 346

nt

e

frequency are put to a memory with low latency.

[Point](#page-59-0) of a specific [ExecutableEntity](#page-72-1).

specific countProfile.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[AbstractAccess](#page-59-0)

<span id="page-58-1"></span>**5.7.1 Background**

*Attribute Type Mul. Kind Note*

*Class* **AbstractAccessPoint (abstract)**

Count

60 of 346

<span id="page-59-0"></span>**Table 5.24: AccessCount**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Access

**Table 5.25: AbstractAccessPoint**

<span id="page-59-1"></span>**[TPS\_BSWMDT\_04140] [AccessCount](#page-58-4).[value](#page-58-5) describes an intrinsic property** d The [AccessCount](#page-58-4).[value](#page-58-5)s in an [AccessCountSet](#page-58-3) are statements about the implementation of single [ExecutableEntity](#page-72-1)s with respect to RTE/SchM API usage when the code is executed. Those values are independent from the later integration of the

This means, that the numbers are a characteristic of a single [AbstractAccessPoint](#page-59-0) of a specific [ExecutableEntity](#page-72-1) and depending on the resulting call graph it might be required to calculate the consolidated numbers of accesses as the basis for the integration decisions. For instance if a server runnable is called **5** times in a loop by direct function call from a periodically scheduled runnable, the intrinsic count values for the data accesses in the server runnable needs to multiplied by **5** in order to get the

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

respective [AbstractAccessPoint](#page-59-0) of a specific [ExecutableEntity](#page-72-1)s. c*()*

*Note* Abstract class indicating an access point from an ExecutableEntity. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-292-0)

MultilanguageReferrable, [Referrable](#page-303-1)

consolidated effective number of access per time period.

*Attribute Type Mul. Kind Note* – – – – –

AccessCountSet + countProfile :NameToken

+accessCountSet 0..\*

«atpVariation,atpSplitable»

AccessCount

«atpVariation»

AtpStructureElement AbstractAccessPoint

IdentCaption

ExternalTriggeringPointIdent

AtpStructureElement Identifiable ServerCallPoint + timeout :TimeValue

> AtpStructureElement Identifiable

> AtpStructureElement Identifiable ModeSwitchPoint

InternalTriggeringPoint + swImplPolicy :SwImplPolicyEnum [0..1]

«atpVariation» + value :PositiveInteger

+accessCount 1..\*

+accessPoint 1

AtpStructureElement Identifiable

AsynchronousServerCallResultPoint

**Figure 5.7: Overview AccessCountSet**

In general the provider of the count values and the consumer of the count values need a common understanding how the values are determined in order to consider them appropriately for the optimization. Since the topic of optimizations may be a subject of further enhancements the [AccessCountSet](#page-58-3) provides information about the counting

<span id="page-60-0"></span>**[TPS\_BSWMDT\_04141] The attribute [countProfile](#page-58-6) denotes the counting rules** d The attribute [countProfile](#page-58-6) denotes the set of applicable counting rules used to

<span id="page-60-1"></span>**[TPS\_BSWMDT\_04142] Standardized values of attribute [countProfile](#page-58-6)** d AUTOSAR defines following standardized values of the attribute [countProfile](#page-58-6):

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

IdentCaption ModeAccessPointIdent

AtpStructureElement Identifiable

strategy with the attribute [countProfile](#page-58-6).

determine the [AccessCount](#page-58-4).[value](#page-58-5)s. c*()*

c*()*

61 of 346

• DISTINGUISH\_SINGULAR\_ACCESSES

Please note that further count profiles might be defined in future.

AtpStructureElement Identifiable ParameterAccess

VariableAccess + scope :VariableAccessScopeEnum [0..1] ResourceConsumption

Identifiable

<span id="page-61-0"></span>**5.7.3 Definition of countProfile: DISTINGUISH\_SINGULAR\_ACCESSES**

<span id="page-61-1"></span>reference is important.

condition. c*()*

dition. c*()*

62 of 346

The purpose of the [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES is to determine on one hand the typical frequentness of RTE API invocation supporting the adjustment of the memory allocation. On the other hand it shall be information rich enough to provide precise information about the maximum number of access to data via implicit communication pattern which can also be used to optimize the memory allocation or even to question the existence of buffers at all. The [AccessCountSet](#page-58-3)s provide a collection of count values how often an implementation invokes RTE / SchM APIs provided for certain [AbstractAccessPoint](#page-59-0) of a specific [ExecutableEntity](#page-72-1). In case of implicit communication accesses to data the RTE API may return data references to the location in memory where the data can be accessed. For that kind of [AbstractAccessPoint](#page-59-0) the counting of the API invocations would not be sufficient but rather the number of implemented access to composite data elements via the data

**[TPS\_BSWMDT\_04143] [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES, Explicit Communication, single access** d The [AccessCount](#page-58-4).[value](#page-58-5) applied to a [VariableAccess](#page-325-0) in role [dataReceivePointByArgument](#page-305-0), [dataReceivePoint-](#page-305-1)[ByValue](#page-305-1), [dataSendPoint](#page-306-0) or a [VariableAccess](#page-325-0) in role [writtenLocalVari](#page-308-0)[able](#page-308-0) / [readLocalVariable](#page-308-1) referencing an [explicitInterRunnableVariable](#page-320-0) shall be given as **1**, if the according implementation of the [RunnableEntity](#page-304-0) invokes the according RTE API at most once per execution of the [RunnableEntity](#page-304-0) in any

<span id="page-61-2"></span>**[TPS\_BSWMDT\_04144] [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES, Explicit Communication, multiple accesses** d The [AccessCount](#page-58-4).[value](#page-58-5) applied to a [VariableAccess](#page-325-0) in role [dataReceivePointByArgument](#page-305-0), [dataReceive-](#page-305-1)[PointByValue](#page-305-1), [dataSendPoint](#page-306-0) or a [VariableAccess](#page-325-0) in role [writtenLo](#page-308-0)[calVariable](#page-308-0) / [readLocalVariable](#page-308-1) referencing an [explicitInterRunnabl](#page-320-0)[eVariable](#page-320-0) shall be given greater than **1**, if the according implementation of the [RunnableEntity](#page-304-0) may invoke the according RTE API multiple times per execution of the [RunnableEntity](#page-304-0). Thereby the [AccessCount](#page-58-4).[value](#page-58-5) shall state the number

<span id="page-61-3"></span>**[TPS\_BSWMDT\_04145] [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES, Implicit Communication and parameter accesses, single access** d The [Ac](#page-58-4)[cessCount](#page-58-4).[value](#page-58-5) applied to a [ParameterAccess](#page-301-1) or a [VariableAccess](#page-325-0) in role [dataWriteAccess](#page-306-1), [dataReadAccess](#page-305-2) or a [VariableAccess](#page-325-0) in role [writtenLo](#page-308-0)[calVariable](#page-308-0) or [readLocalVariable](#page-308-1) referencing an [implicitInterRunnabl](#page-320-1)[eVariable](#page-320-1) shall be given as **1**, if the according implementation of the [Exe](#page-72-1)[cutableEntity](#page-72-1) access at most one-time one primitive data or at most one-time one primitive composite data element per execution of the [RunnableEntity](#page-304-0) in any con-

<span id="page-61-4"></span>**[TPS\_BSWMDT\_04146] [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES, Implicit Communication and parameter accesses, multiple accesses** d The [Ac](#page-58-4)[cessCount](#page-58-4).[value](#page-58-5) applied to a [ParameterAccess](#page-301-1) or a [VariableAccess](#page-325-0) in role

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

of invocations in typically execution conditions. c*()*

[dataWriteAccess](#page-306-1), [dataReadAccess](#page-305-2) or a [VariableAccess](#page-325-0) in role [writtenLo](#page-308-0)[calVariable](#page-308-0) or [readLocalVariable](#page-308-1) referencing an [implicitInterRunnabl](#page-320-1)[eVariable](#page-320-1) shall be given greater than **1**, if the according implementation of the [RunnableEntity](#page-304-0) may access primitive data multiple times or multiple primitive composite data element per execution of the [RunnableEntity](#page-304-0). Thereby the [Access-](#page-58-4)[Count](#page-58-4).[value](#page-58-5) shall state the number of accesses to primitive data or accesses to

For instance accessing a structure with **3** elements of type uint8, uint16 and uint64 in

For instance a [RunnableEntity](#page-304-0) accesses an array of size **42** in a way, that for each execution of the [RunnableEntity](#page-304-0) exactly one element of this array is read by implicit

**[TPS\_BSWMDT\_04147] [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES, Server calls, issued Triggers, Mode Switch Notifications, single access** d The [AccessCount](#page-58-4).[value](#page-58-5) applied to a [ServerCallPoint](#page-309-1), [AsynchronousServer-](#page-277-0)[CallResultPoint](#page-277-0), [InternalTriggeringPoint](#page-296-0), [ExternalTriggeringPoint](#page-288-0), [ModeSwitchPoint](#page-299-0), [ModeAccessPoint](#page-298-0) shall be given as **1**, if the according implementation of the [ExecutableEntity](#page-72-1) invokes the according RTE API at most once

<span id="page-62-2"></span>**[TPS\_BSWMDT\_04148] [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES, Server calls, issued Triggers, Mode Switch Notifications, multiple accesses** d The [AccessCount](#page-58-4).[value](#page-58-5) applied to a [ServerCallPoint](#page-309-1), [AsynchronousServer-](#page-277-0)[CallResultPoint](#page-277-0), [InternalTriggeringPoint](#page-296-0), [ExternalTriggeringPoint](#page-288-0), [ModeSwitchPoint](#page-299-0), [ModeAccessPoint](#page-298-0) shall be given greater than **1**, if the according implementation of the [ExecutableEntity](#page-72-1) invokes the according RTE API multiple times per execution of the [ExecutableEntity](#page-72-1). Thereby the [Access-](#page-58-4)[Count](#page-58-4).[value](#page-58-5) shall state the number of invocations in typically execution conditions. c

For instance if a server is invoked in a loop the [AccessCount](#page-58-4).[value](#page-58-5) is set to the

In general the detailed usage how [AccessCountSet](#page-58-3)s are used to structure a M1 model is not standardized. Nevertheless this section provides some hints how it might be applied for different use cases. Regardless how the [AccessCountSet](#page-58-3)s are substructured in detail a valid AUTOSAR model can only provide at most one value according a specific [countProfile](#page-58-6) for a particular [AbstractAccessPoint](#page-59-0). Otherwise the count values would be ambiguous since multiple values would be stated for one kind

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

primitive composite data elements in typically execution conditions. c*()*

per execution of the [ExecutableEntity](#page-72-1) in any condition. c*()*

a loop executed **5** times counts a **15**.

<span id="page-62-1"></span>access. This counts as **1**.

number of typical loop iterations.

<span id="page-62-0"></span>**5.7.4 Structuring of AccessCountSets**

*()*

<span id="page-62-3"></span>of access.

63 of 346

**[constr\_4091] [AccessCount](#page-58-4).[value](#page-58-5) needs to be unambiguous** d AUTOSAR model shall define at most one [AccessCount](#page-58-4).[value](#page-58-5) per [countProfile](#page-58-6) for a specific [Ab-](#page-59-0)

<span id="page-63-0"></span>**[TPS\_BSWMDT\_04149] Structuring according [ExecutableEntity](#page-72-1)s** d The metaclass [AccessCountSet](#page-58-3) should be used to group the [AccessCount](#page-58-4).[value](#page-58-5)s for one

<span id="page-63-1"></span>**[TPS\_BSWMDT\_04150] Structuring according Variants** d The meta-class [Access-](#page-58-3)[CountSet](#page-58-3) should be used to group the [AccessCount](#page-58-4).[value](#page-58-5)s which are valid for one particular variant of the software. The grouping might be used if the [Access-](#page-58-4)[Count](#page-58-4).[value](#page-58-5)s are evaluated by code parsing since the parsing might be done for a

<span id="page-63-2"></span>**[TPS\_BSWMDT\_04151] Structuring according different [countProfile](#page-58-6) definitions** d The meta-class [AccessCountSet](#page-58-3) should be used to group the [Access-](#page-58-4)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[Count](#page-58-4).[value](#page-58-5)s which are valid for one particular [countProfile](#page-58-6) value. c*()*

[stractAccessPoint](#page-59-0). c*()*

64 of 346

particular [ExecutableEntity](#page-72-1). c*()*

specific variant of the C-implementation. c*()*

<span id="page-64-0"></span>**6 BSW Behavior**

65 of 346

<span id="page-64-1"></span>**6.1 BSW Behavior Overview**

Figure [6.1](#page-65-0) and the following class table show the attributes and description of class [BswInternalBehavior](#page-67-0). Since several attributes on this level are the same for BSW modules and SWCs, these are aggregated by the abstract class [InternalBehavior](#page-66-0)

The following subsections give a more detailed explanation of the various attributes.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

which is shown in the same figure and in a separate class table.

Identifiable

Referrable

0..\*

AutosarDataPrototype

AutosarDataPrototype

ExecutableEntity

AbstractEvent

BswModuleEntity

1

+startsOnEvent

+perInstanceParameter 0..\*

ExclusiveArea

ExclusiveAreaNestingOrder

VariableDataPrototype

ParameterDataPrototype

«atpVariation,atpSplitable»

BswEvent

BswTriggerDirectImplementation

BswModeSenderPolicy

BswModeReceiverPolicy

BswServiceDependency

BswDataReceptionPolicy

BswInternalTriggeringPoint

BswDistinguishedPartition

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ServiceDependency

BswApiOptions

Identifiable

Referrable

BswInternalBehavior

66 of 346

AtpStructureElement InternalBehavior

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +exclusiveAreaNestingOrder

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+triggerDirectImplementation

<span id="page-65-0"></span>«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+serviceDependency

+receptionPolicy 0..\*

+modeReceiverPolicy

+modeSenderPolicy

+distinguishedPartition

+internalTriggeringPoint

0..\*

0..\*

0..\*

+event 0..\*

+entity 0..\*

0..\*

0..\*

**Figure 6.1: Overview of meta-class [BswInternalBehavior](#page-67-0)**

— AUTOSAR CONFIDENTIAL —

0..\*

+exclusiveArea 0..\*

+staticMemory 0..\*

+constantMemory

0..\*

0..\*

AUTOSAR CP Release 4.3.1

+arTypedPerInstanceMemory

«atpVariation,atpSplitable»

\* aggr Describes a read only memory object containing

InternalBehavior.

SwComponentType.

of memory objects.

Point.shortLabel

constant.

characteristic value(s) implemented by this

The characteristic value(s) might be shared between SwComponentPrototypes of the same

the software component or module

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=constantValueMapping

\* ref Reference to the ConstanSpecificationMapping to

\* ref Reference to the DataTypeMapping to be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=dataTypeMapping

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

InternalBehavior. The exclusiveArea is local to the component resp. module. The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

BswModuleEntities.

Point.shortLabel

[ExclusiveArea](#page-85-0) \* aggr This specifies an ExclusiveArea for this

— AUTOSAR CONFIDENTIAL —

The aggregation of constantMemory is subject to variability with the purpose to support variability in

implementations. Typically different algorithms in the implementation are requiring different number

The shortName of ParameterDataPrototype has to be equal to the "C' identifier of the described

*Class* **InternalBehavior (abstract)**

[ParameterData](#page-107-1) [Prototype](#page-107-1)

ConstantSpecifi cationMappingS

[DataTypeMappi](#page-284-0)

et

[ngSet](#page-284-0)

<span id="page-66-1"></span>constantM emory

<span id="page-66-2"></span>constantVa lueMappin

<span id="page-66-3"></span>dataTypeM apping

<span id="page-66-4"></span>exclusiveA

rea

67 of 346

g

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-292-0)

<span id="page-66-0"></span>and basic software modules/clusters.

MultilanguageReferrable, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

*Note* Common base class (abstract) for the internal behavior of both software components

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

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Typically different algorithms in the implementation are requiring different number of memory objects.

\* aggr Describes a read and writeable static memory

\* aggr This represents the set of

InternalBehavior.

Point.shortLabel

FALSE.

variable.

Point.shortLabel

<span id="page-67-0"></span>**Table 6.1: InternalBehavior**

*Note* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW Scheduler. It is possible to have several different BswInternalBehaviors referring to the same BswModuleDescription. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-292-0) [Internal](#page-66-0)

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

[Behavior,](#page-66-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[ExclusiveAreaN](#page-87-4) [estingOrder](#page-87-4)

[VariableDataPr](#page-107-0)

[ototype](#page-107-0)

*Class* **BswInternalBehavior**

68 of 346

<span id="page-67-2"></span>exclusiveA reaNesting Order

<span id="page-67-1"></span>staticMem ory

needs to be available for each instance of the Basic Software Module. The aggregation of arTypedPerInstanceMemory is subject to

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

policy selects the options of the Schedule

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=clientPolicy, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variationPoint.

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

\* aggr A code entity for which the behavior is described

enclosing BswModuleEntity can be executed.

\* aggr Indicates an abstract partition context in which the

selects the options of the Schedule Manager API

\* aggr Policy for a arTypedPerInstanceMemory The

Manager API generation.

Point.shortLabel

Point.shortLabel

Point.shortLabel

generation.

ShortLabel

Point.shortLabel

Point.shortLabel

<span id="page-68-1"></span>event [BswEvent](#page-90-0) \* aggr An event required by this module behavior.

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=5

xml.sequenceOffset=10

xml.sequenceOffset=60

<span id="page-68-4"></span>clientPolicy BswClientPolicy \* aggr Policy for a requiredClientServerEntry. The policy

variability with the purpose to support variability in the Basic Software Module's implementations. Typically different algorithms in the implementation are requiring different number of memory objects.

\* aggr Defines an AUTOSAR typed memory-block that

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-107-0)

BswPerInstance MemoryPolicy

[BswDistinguish](#page-117-0) [edPartition](#page-117-0)

<span id="page-68-0"></span>entity [BswModuleEntit](#page-73-0) [y](#page-73-0)

[ototype](#page-107-0)

<span id="page-68-2"></span>arTypedPe rInstanceM emory

<span id="page-68-3"></span>bswPerInst anceMemo ryPolicy

<span id="page-68-5"></span>distinguish edPartition

69 of 346

BswInternalBehavior. The policy selects the options of the Schedule Manager API generation.

**Tags:** atp.Splitkey=exclusiveAreaPolicy, variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

software module for its implementation.

**Tags:** atp.Splitkey=includedDataTypeSet

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=parameterPolicy, variatio

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswInternalBehavior. The policy selects the options of the Schedule Manager API generation.

\* aggr Implementation policy for providing a mode group.

\* aggr Implementation policy for the reception of mode

BswInternalBehavior.. The policy selects the options of the Schedule Manager API generation.

**Tags:** atp.Splitkey=internalTriggeringPointPolicy,

**Tags:** atp.Splitkey=modeReceiverPolicy, variation

**Tags:** atp.Splitkey=modeSenderPolicy, variation

\* aggr The includedDataTypeSet is used by a basic

**Stereotypes:** atpSplitable

\* aggr Policy for an ExclusiveArea in this

Point.shortLabel

\* aggr An internal triggering point.

Point.shortLabel

xml.sequenceOffset=2

variationPoint.shortPoint

switches.

Point.shortLabel

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=25

xml.sequenceOffset=20

\* aggr Policy for a perInstanceParameter in this

\* aggr Policy for an internalTriggeringPoint in this

*Attribute Type Mul. Kind Note*

[BswExclusiveAr](#page-85-1)

IncludedDataTy

[BswInternalTrig](#page-93-0) [geringPoint](#page-93-0)

BswInternalTrig geringPointPolic

[BswModeRecei](#page-104-1) [verPolicy](#page-104-1)

[BswModeSende](#page-103-0)

BswParameterP

[rPolicy](#page-103-0)

olicy

y

peSet

[eaPolicy](#page-85-1)

<span id="page-69-1"></span>exclusiveA reaPolicy

<span id="page-69-2"></span>includedDa taTypeSet

<span id="page-69-3"></span>internalTrig geringPoin

<span id="page-69-4"></span>internalTrig geringPoin tPolicy

<span id="page-69-5"></span>modeRece iverPolicy

<span id="page-69-0"></span>modeSend erPolicy

<span id="page-69-6"></span>parameter Policy

70 of 346

t

perInstanceParameter is chosen in analogy to the similar role in the context of SwcInternalBehavior.

In contrast to constantMemory, this object is not allocated locally by the module's code, but by the BSW Scheduler and it is accessed from the BSW module via the BSW Scheduler API. The main use case is the support of software emulation of

The aggregation is subject to variability with the purpose to support implementation variants.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=atp.Splitkey shortName,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=receptionPolicy, variation

vh.latestBindingTime=preCompileTime

\* aggr Policy for a releasedTrigger. The policy selects the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=releasedTriggerPolicy,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=schedulerNamePrefix,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=sendPolicy, variation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

options of the Schedule Manager API generation.

\* aggr Policy for a providedData. The policy selects the

\* aggr Optional definition of one or more prefixes to be used for the BswScheduler.

options of the Schedule Manager API generation.

\* aggr Describes a read only memory object containing characteristic value(s) needed by this BswInternalBehavior. The role name

calibration data.

variationPoint.shortLabel

xml.sequenceOffset=45

xml.sequenceOffset=55

variationPoint.shortLabel

variationPoint.ShortLabel

xml.sequenceOffset=50

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

Point.shortLabel

\* aggr Data reception policy for inter-partition and/or inter-core communication.

*Attribute Type Mul. Kind Note*

[ParameterData](#page-107-1) [Prototype](#page-107-1)

[BswDataRecept](#page-105-3) [ionPolicy](#page-105-3)

BswReleasedTri ggerPolicy

[BswSchedulerN](#page-89-3) [amePrefix](#page-89-3)

<span id="page-70-4"></span>sendPolicy BswDataSendP olicy

<span id="page-70-0"></span>perInstanc eParamete

<span id="page-70-1"></span>receptionP olicy

<span id="page-70-2"></span>releasedTri ggerPolicy

<span id="page-70-3"></span>scheduler NamePrefi

x

71 of 346

r

The aggregation is subject to variability with the purpose to support the conditional existence of

The aggregation is splitable in order to support that ServiceNeeds might be provided in later

**Tags:** atp.Splitkey=serviceDependency, variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=triggerDirectImplementation,

\* aggr Specifies a trigger to be directly implemented via

\* aggr Defines the requirements on AUTOSAR Services

for a particular item.

ServiceNeeds.

development steps.

Point.shortLabel

OS calls.

xml.sequenceOffset=40

variationPoint.shortLabel

xml.sequenceOffset=15

implementation.

**Table 6.2: BswInternalBehavior**

Figure [6.2](#page-72-2) and the next class tables shows the attributes of [BswModuleEntity](#page-73-0), its base class [ExecutableEntity](#page-72-1) and its specializations for called, scheduled and interrupt entities. These attributes are mainly required to configure the BSW Scheduler.

It is important to understand the difference between [BswModuleEntity](#page-73-0) and [BswMod](#page-34-1)[uleEntry](#page-34-1): The first one describes properties of a code fragment whereas the second one describes only the interface (i.e. the signature) used to invoke a code fragment.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

\* aggr Proxy of a variation points in the C/C++

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

*Attribute Type Mul. Kind Note*

[BswServiceDep](#page-218-0)

[BswTriggerDire](#page-102-1) [ctImplementatio](#page-102-1)

VariationPointPr

[n](#page-102-1)

oxy

<span id="page-71-0"></span>**6.2 BSW Module Entity**

<span id="page-71-1"></span>**6.2.1 Overview**

72 of 346

[endency](#page-218-0)

<span id="page-71-2"></span>serviceDep endency

<span id="page-71-3"></span>triggerDire ctImpleme ntation

<span id="page-71-4"></span>variationPo intProxy

«enumeration» ReentrancyLevelEnum multicoreReentrant singleCoreReentrant nonReentrant

BswSchedulableEntity

**Figure 6.2: Relationships of meta-class BswModuleEntity**

<span id="page-72-0"></span>**[TPS\_BSWMDT\_04072] Executable entity in BSW** d The abstract meta-class [ExecutableEntity](#page-72-1) is not specific for the Basic Software, it is imported from the CommonStructure package of the meta-model and is defined as follows: c

«atpVariation»

<span id="page-72-2"></span>BswCalledEntity

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

Identifiable

«atpVariation»

«atpVariation»

«atpVariation»

«atpVariation» +accessedModeGroup

+callPoint 0..\*

+issuedTrigger 0..\*

ExecutableEntity + minimumStartInterval :TimeValue + reentrancyLevel :ReentrancyLevelEnum [0..1]

BswInternalBehavior BswModuleEntity

«atpVariation,atpSplitable»

*[\(RS\\_BSWMD\\_00030,](#page-17-4) [RS\\_BSWMD\\_00046\)](#page-18-3)*

*Class* **ExecutableEntity (abstract)**

*Note* Abstraction of executable code.

[ExecutableEntit](#page-288-1) [yActivationReas](#page-288-1)

[on](#page-288-1)

<span id="page-72-3"></span>activationR eason

73 of 346

*Attribute Type Mul. Kind Note*

+entity 0..\*

AtpStructureElement InternalBehavior

AUTOSAR CP Release 4.3.1

ARElement AtpBlueprint AtpBlueprintable

Referrable

AtpPrototype

Referrable

AtpStructureElement Identifiable

BswModuleEntry

BswModuleCallPoint

ModeDeclarationGroupPrototype

Trigger + swImplPolicy :SwImplPolicyEnum [0..1]

+ swCalibrationAccess :SwCalibrationAccessEnum [0..1]

«atpVariation» BswVariableAccess

0..\*

0..\*

0..\*

1

+dataReceivePoint

+managedModeGroup

+implementedEntry

+dataSendPoint 0..\*

<span id="page-72-1"></span>\* aggr If the ExecutableEntity provides at least one

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

execution.

— AUTOSAR CONFIDENTIAL —

activationReason element the RTE resp. BSW Scheduler shall provide means to read the activation vector of this executable entity

If no activationReason element is provided the feature of being able to determine the activating RTEEvent is disabled for this ExecutableEntity.

BswInterruptEntity + interruptCategory :BswInterruptCategory

«enumeration» BswInterruptCategory cat1 cat2

+ interruptSource :String

enter/leave the referenced exclusive area through

ExclusiveAreaNestingOrders recognized by this

consecutive starts of an ExecutableEntity are

the documentation of the enumeration type

Please note that nonReentrant interfaces can have also reentrant or multicoreReentrant implementations, and reentrant interfaces can also have multicoreReentrant implementations.

an association to the same SwAddrMethod, it can be specified that several code entities (even of different modules or components) shall be located in the same memory without already specifying

[ExclusiveArea](#page-85-0) \* ref This means that the executable entity can

explicit API calls.

ExecutableEntity.

guaranteed to be separated.

referenced exclusive area.

the memory section itself.

\* ref A mode group which is accessed via API call by

ModeDeclarationGroupPrototype required by this

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

this entity. It must be a

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

\* ref Activation point used by the module entity to activate one or more internal triggers.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

module or cluster.

0..1 attr The reentrancy level of this ExecutableEntity. See

ReentrancyLevelEnum for details.

\* ref This represents the set of

[ExclusiveArea](#page-85-0) \* ref The executable entity runs completely inside the

[SwAddrMethod](#page-144-0) 0..1 ref Addressing method related to this code entity. Via

<span id="page-73-0"></span>**Table 6.3: ExecutableEntity**

*Note* Specifies the smallest code fragment which can be described for a BSW module or

— AUTOSAR CONFIDENTIAL —

*Base* ARObject, [ExecutableEntity,](#page-72-1) [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

[TimeValue](#page-325-1) 1 attr Specifies the time in seconds by which two

*Attribute Type Mul. Kind Note*

[ExclusiveAreaN](#page-87-4) [estingOrder](#page-87-4)

[ReentrancyLeve](#page-75-3)

*Class* **BswModuleEntity (abstract)**

[ModeDeclaratio](#page-43-0) [nGroupPrototyp](#page-43-0)

[BswInternalTrig](#page-93-0) [geringPoint](#page-93-0)

[e](#page-43-0)

cluster within AUTOSAR.

*Attribute Type Mul. Kind Note*

[lEnum](#page-75-3)

canEnterE xclusiveAr

exclusiveA reaNesting Order

<span id="page-73-2"></span>minimumSt artInterval

reentrancy Level

runsInside ExclusiveA

<span id="page-73-3"></span>swAddrMet

<span id="page-73-1"></span>accessed ModeGrou

<span id="page-73-4"></span>activationP

oint

74 of 346

p

rea

hod

ea

The variablity of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which doesn't.

**Tags:** vh.latestBindingTime=preCompileTime

The variablity of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which doesn't.

Note that this relation has been merked as obsolete, since the more powerful definition of a

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

API call. It must be a BswTrigger released (i.e.

**Tags:** vh.latestBindingTime=preCompileTime

must be a ModeDeclarationGroupPrototype

**Tags:** vh.latestBindingTime=preCompileTime

which is called by this entry (usually via C function call). This information allows to set up a model of

\* aggr A call point used in the code of this entitiy.

**Stereotypes:** atpVariation

callPoint should be used.

**Stereotypes:** atpVariation **Tags:** atp.Status=removed

**Stereotypes:** atpVariation

\* aggr The data is sent via the BSW Scheduler.

**Stereotypes:** atpVariation

entity.

— AUTOSAR CONFIDENTIAL —

[Trigger](#page-47-2) \* ref A trigger issued by this entity via BSW Scheduler

1 ref The entry which is implemented by this module

owned) by this module or cluster.

\* ref A mode group which is managed by this entity. It

provided by this module or cluster.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

\* aggr The data is received via the BSW Scheduler.

call chains.

\* ref The entry of another (or the same) BSW module

*Attribute Type Mul. Kind Note*

<span id="page-74-2"></span>callPoint [BswModuleCall](#page-80-2) [Point](#page-80-2)

<span id="page-74-6"></span>calledEntry [BswModuleEntr](#page-34-1) [y](#page-34-1)

<span id="page-74-4"></span>dataReceiv ePoint

<span id="page-74-3"></span>dataSendP

<span id="page-74-5"></span>implement edEntry

<span id="page-74-1"></span>issuedTrig ger

<span id="page-74-0"></span>managedM odeGroup

75 of 346

oint

[BswVariableAcc](#page-84-3)

[BswVariableAcc](#page-84-3)

[BswModuleEntr](#page-34-1)

[ModeDeclaratio](#page-43-0) [nGroupPrototyp](#page-43-0)

[ess](#page-84-3)

[ess](#page-84-3)

[y](#page-34-1)

[e](#page-43-0)

0..1 ref A prefix to be used in generated names for the

areas, header file names.

of those names.

**Table 6.4: BswModuleEntity**

<span id="page-75-1"></span>**[TPS\_BSWMDT\_04019] [BswModuleEntity](#page-73-0) attributes for exchange of modes and triggers** d The attributes [BswModuleEntity](#page-73-0).[managedModeGroup](#page-74-0), [BswModuleEn](#page-73-0)[tity](#page-73-0).[accessedModeGroup](#page-73-1) and [BswModuleEntity](#page-73-0).[issuedTrigger](#page-74-1) specify, that this [BswModuleEntity](#page-73-0) initiates resp. receives mode switches or activates triggers for other modules by using the BSW Scheduler API. This is mandatory information to configure the BSW Scheduler. c*[\(RS\\_BSWMD\\_00030,](#page-17-4) [RS\\_BSWMD\\_00056,](#page-19-3)*

For an explanation of the attributes [dataSendPoint](#page-74-3) and [dataReceivePoint](#page-74-4) see

<span id="page-75-2"></span>**[TPS\_BSWMDT\_04103] [BswModuleEntity](#page-73-0) reentrancy level** d With the optional attribute reentrancyLevel a [BswModuleEntity](#page-73-0) can state its implemented reentrancy level within the limits given by its interface(see [\[constr\\_4077\]](#page-76-1)). This attribute is

If this attribute is omitted, reentrancy is assumed to be implemented as defined by the attribute [BswModuleEntity](#page-73-0).[implementedEntry](#page-74-5).[isReentrant](#page-35-1), in which case

— AUTOSAR CONFIDENTIAL —

<span id="page-75-3"></span>Unlimited concurrent execution of this entity is possible, including preemption and

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

For an explanation of the attribute [callPoint](#page-74-2) see chapter [6.3](#page-79-0)

true means single core reentrancy. c*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior *Note* Specifies if and in which kinds of environments an entity is reentrant.

parallel execution on multi core systems.

**Tags:** atp.EnumerationValue=0 nonReentrant Concurrent execution of this entity is not possible.

**Tags:** atp.EnumerationValue=1

BswModuleScheduler in the context of this BswModuleEntity, for example entry point prototypes, macros for dealing with exclusive

The prefix supersedes default rules for the prefix

Details are defined in the SWS RTE.

*Attribute Type Mul. Kind Note*

[BswSchedulerN](#page-89-3) [amePrefix](#page-89-3)

<span id="page-75-0"></span>**6.2.2 BSW Module Entity Attributes**

especially targeted at multicore scenarios.

*Enumeration* **ReentrancyLevelEnum**

*Literal Description*

*[RS\\_BSWMD\\_00059\)](#page-19-5)*

chapter [6.4.](#page-83-0)

multicore Reentrant

76 of 346

scheduler NamePrefi

x

Pseudo-concurrent execution (i.e. preemption) of this entity is possible on single

**Table 6.5: ReentrancyLevelEnum**

The actually implemented reentrancy level can only be "better" than stated on the in-

• If the attribute [isReentrant](#page-35-1) of a [BswModuleEntry](#page-34-1) referred by an [BswMod](#page-73-0)[uleEntity](#page-73-0) in the role implementedEntry has the value true, then the attribute reentrancyLevel of the same [BswModuleEntity](#page-73-0) (if it exists) can only

• If the attribute [isReentrant](#page-35-1) of a [BswModuleEntry](#page-34-1) referred by an [BswMod](#page-73-0)[uleEntity](#page-73-0) in the role implementedEntry has the values false, then there are no retrictions for the values of the attribute reentrancyLevel of the same

A [BswModuleEntity](#page-73-0) can only implement resp. use elements which have been de-

• [BswModuleEntity](#page-73-0).[implementedEntry](#page-74-5) must refer to an element declared as

• [BswModuleEntity](#page-73-0).[callPoint](#page-74-2).[calledEntry](#page-81-2) - where [callPoint](#page-74-2) is instantiated from [BswDirectCallPoint](#page-80-3) - must refer to an element declared as [ex](#page-30-2)[pectedEntry](#page-30-2) or [implementedEntry](#page-30-1) of the enclosing [BswModuleDescrip-](#page-29-2)

• [BswModuleEntity](#page-73-0).[callPoint](#page-74-2).[calledEntry](#page-81-2) - where [callPoint](#page-74-2) is instantiated from [BswSynchronousServerCallPoint](#page-82-2) or [BswAsyn](#page-82-3)[chronousServerCallPoint](#page-82-3) - must refer to an element declared as [re](#page-31-2)[quiredClientServerEntry](#page-31-2) of the enclosing [BswModuleDescription](#page-29-2).

• [BswModuleEntity](#page-73-0).[callPoint](#page-74-2) - where [callPoint](#page-74-2) is instantiated from [BswAsynchronousServerCallResultPoint](#page-83-1) - must refer to an [BswAsyn](#page-82-3)[chronousServerCallPoint](#page-82-3) declared in turn as callPoint of the same

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

clared on the interface level of the respective module or cluster, in other words:

[implementedEntry](#page-30-1) of the enclosing [BswModuleDescription](#page-29-2)

<span id="page-76-3"></span>**[constr\_4022] [BswModuleEntity](#page-73-0) only uses the module's interface** d

have the values [singleCoreReentrant](#page-76-2) or multiCoreReentrant.

<span id="page-76-1"></span>**[constr\_4077] Constraints for [BswModuleEntity](#page-73-0).reentrancyLevel** d

<span id="page-76-2"></span>singleCore Reentrant

c*()*

[tion](#page-29-2).

77 of 346

[BswModuleEntity](#page-73-0).

core systems.

<span id="page-76-0"></span>**6.2.3 BSW Module Entity Constraints**

terface level, as the following constraint says:

[BswModuleEntity](#page-73-0) (if it exists).

**Tags:** atp.EnumerationValue=2

• [BswModuleEntity](#page-73-0).[issuedTrigger](#page-74-1) must refer to an element declared as [re-](#page-31-1)

• [BswModuleEntity](#page-73-0).[managedModeGroup](#page-74-0) must refer to an element declared as

• [BswModuleEntity](#page-73-0).[accessedModeGroup](#page-73-1) must refer to an element declared

• [BswModuleEntity](#page-73-0).[dataSendPoint](#page-74-3).[accessedVariable](#page-84-4) must refer to an element declared as [providedData](#page-31-3) of the enclosing [BswModuleDescription](#page-29-2)

• [BswModuleEntity](#page-73-0).[dataReceivePoint](#page-74-4).[accessedVariable](#page-84-4) must refer to an element declared as [requiredData](#page-32-2) of the enclosing [BswModuleDescrip-](#page-29-2)

• an [accessedModeGroup](#page-73-1) should be allowed to refer to an element declared as

[leasedTrigger](#page-31-1) of the enclosing [BswModuleDescription](#page-29-2)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* BSW module entity which is designed to be called from another BSW module or

*Base* ARObject, [BswModuleEntity,](#page-73-0) [ExecutableEntity,](#page-72-1) [Identifiable,](#page-292-0) MultilanguageReferrable,

**Table 6.6: BswCalledEntity**

[BswCalledEntity](#page-77-1) represents an "ordinary" function call for which the following con-

• [BswCalledEntity](#page-77-1).[implementedEntry](#page-74-5).[callType](#page-34-3) must be 'regular' or

• [BswCalledEntity](#page-77-1).[implementedEntry](#page-74-5).[executionContext](#page-34-4) is in general not restricted, but see [\[constr\\_4076\]](#page-57-3) for constraints on the server side of a Client-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[tion](#page-29-2)

<span id="page-77-2"></span>straints apply:

c*()*

78 of 346

'callback'

Server communication.

c*()*

[providedModeGroup](#page-31-0)

<span id="page-77-0"></span>**6.2.4 BswCalledEntity**

*Class* **BswCalledEntity**

<span id="page-77-1"></span>cluster.

[Referrable](#page-303-1)

*Attribute Type Mul. Kind Note* – – – – –

**[constr\_4016] [BswCalledEntity](#page-77-1) constraints** d

[providedModeGroup](#page-31-0) of the enclosing [BswModuleDescription](#page-29-2)

as [requiredModeGroup](#page-32-0) of the enclosing [BswModuleDescription](#page-29-2)

<span id="page-78-0"></span>**6.2.5 BswSchedulableEntity**

*Class* **BswSchedulableEntity**

[Referrable](#page-303-1)

<span id="page-78-6"></span>constraints apply:

'task'

<span id="page-78-5"></span>interruptCa tegory

interruptSo urce

79 of 346

<span id="page-78-1"></span>**6.2.6 BswInterruptEntity**

*Class* **BswInterruptEntity**

[Referrable](#page-303-1)

[egory](#page-78-3)

[BswInterruptCat](#page-78-3)

*Enumeration* **BswInterruptCategory**

*Literal Description*

*Note* Category of the interrupt service

*Attribute Type Mul. Kind Note*

c*()*

*Attribute Type Mul. Kind Note* – – – – –

**[constr\_4017] [BswSchedulableEntity](#page-78-2) constraints** d

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* BSW module entity, which is designed to be triggered by an interrupt.

*Base* ARObject, [BswModuleEntity,](#page-73-0) [ExecutableEntity,](#page-72-1) [Identifiable,](#page-292-0) MultilanguageReferrable,

<span id="page-78-3"></span>**Table 6.8: BswInterruptEntity**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-78-4"></span>1 attr Category of the interrupt

[String](#page-310-0) 1 attr Allows a textual documentation of the intended interrupt source.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

<span id="page-78-2"></span>example implement a so-called "main" function.

*Note* BSW module entity, which is designed for control by the BSW Scheduler. It may for

*Base* ARObject, [BswModuleEntity,](#page-73-0) [ExecutableEntity,](#page-72-1) [Identifiable,](#page-292-0) MultilanguageReferrable,

**Table 6.7: BswSchedulableEntity**

[BswSchedulableEntity](#page-78-2) represents a scheduled function call for which the following

• [BswModuleEntity](#page-73-0).[implementedEntry](#page-74-5).[callType](#page-34-3) must be 'scheduled'

• [BswModuleEntity](#page-73-0).[implementedEntry](#page-74-5).[executionContext](#page-34-4) must be

cat1 Cat1 interrupt routines are not controlled by the OS and are only allowed to make a very limited selection of OS calls to enable and disable all interrupts. The

cat2 Cat2 interrupt routines are controlled by the OS and they are allowed to make OS

**Table 6.9: BswInterruptCategory**

[BswInterruptEntity](#page-78-4) represents an interrupt routine for which the following con-

• [BswInterruptEntity](#page-78-4).[implementedEntry](#page-74-5).[callType](#page-34-3) must be 'inter-

• [BswInterruptEntity](#page-78-4).[implementedEntry](#page-74-5).[executionContext](#page-34-4) must be 'interruptCat1' if and only if [BswInterruptEntity](#page-78-4).[interruptCate-](#page-78-5)

• [BswInterruptEntity](#page-78-4).[implementedEntry](#page-74-5).[executionContext](#page-34-4) must be 'interruptCat2' if and only if [BswInterruptEntity](#page-78-4).[interruptCate-](#page-78-5)

By aggregation of [BswModuleCallPoint](#page-80-2)s a [BswModuleEntity](#page-73-0) defines how it uses

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[BswModuleEntry](#page-34-1)-s in order to call into other (or the same) BSW module.

called from the interrupt vector (not via the OS).

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

<span id="page-79-2"></span>**[constr\_4018] [BswInterruptEntity](#page-78-4) constraints** d

called from the OS.

straints apply:

rupt'

<span id="page-79-1"></span>**6.3.1 Overview**

80 of 346

c*()*

[gory](#page-78-5) is 'Cat1'

[gory](#page-78-5) is 'Cat2'

<span id="page-79-0"></span>**6.3 BSW Module Call Point**

BswInterruptEntity is implemented by the interrupt service routine, which is directly

calls. The BswInterruptEntity is implemented by the interrupt handler, which is

+encapsulatedEntry 1

+calledEntry

+calledEntry

+calledEntry

1

1

1

\* ref The existence of this reference indicates that the

BswDistinguishedPartitions.

call point is used only in the context of the referred

Referrable BswModuleCallPoint

*Class* **BswModuleCallPoint (abstract)**

*Attribute Type Mul. Kind Note*

*Base* ARObject, [Referrable](#page-303-1)

<span id="page-80-0"></span>**6.3.2 Direct Call Points**

*[\(RS\\_BSWMD\\_00047\)](#page-18-6)*

81 of 346

*Class* **BswDirectCallPoint**

[BswDistinguish](#page-117-0) [edPartition](#page-117-0)

<span id="page-80-4"></span>contextLim itation

BswSynchronousServerCallPoint

BswDirectCallPoint

BswAsynchronousServerCallPoint

+asynchronousServerCallPoint 1

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

<span id="page-80-3"></span>directly, i.e. not via the BSW Scheduler.

*Base* ARObject, [BswModuleCallPoint,](#page-80-2) [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

not needed to configure the BSW Scheduler.

BswAsynchronousServerCallResultPoint

*Note* Represents a point at which a BswModuleEntity handles a procedure call into a BswModuleEntry, either directly or via the BSW Scheduler.

<span id="page-80-2"></span>**Figure 6.3: Details of BswModuleCallPoint**

**Table 6.10: BswModuleCallPoint**

<span id="page-80-1"></span>**[TPS\_BSWMDT\_04018] Usage of [BswDirectCallPoint](#page-80-3)** d The meta-class [BswDi](#page-80-3)[rectCallPoint](#page-80-3) aggregated in the role [callPoint](#page-74-2) in a [BswModuleEntity](#page-73-0) allows to declare which entry of another module (or the same module) is called in the code of the given [BswModuleEntity](#page-73-0) directly, i.e. not via the BSW Scheduler. c

*Note* Represents a concrete point in the code from where a BswModuleEntry is called

— AUTOSAR CONFIDENTIAL —

This information can be used to analyze call tree and resource locking scenarios. It is

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AUTOSAR CP Release 4.3.1

ARElement AtpBlueprint AtpBlueprintable

Referrable

BswInterfaces:: BswModuleClientServerEntry

BswInterfaces::BswModuleEntry

deepest level inside one or more ExclusiveAreas

1 ref The BswModuleEntry called at this point.

**Table 6.11: BswDirectCallPoint**

Note that this is not a mandatory information in order to be able to integrate a module, but it is a very important information if an integrator wants to analyze a call chain among several modules in order to setup a proper scheduling. It is further important to note that this attribute contains additional information in comparison to [BswMod](#page-29-2)[uleDescription](#page-29-2).[bswModuleDependency](#page-29-3), because the latter only denotes the dependencies between the module interfaces whereas [calledEntry](#page-74-6) shows from which

In addition, a [BswDirectCallPoint](#page-80-3) contains information about resource locking

Of course, the execution context (like task, interrupt, etc.) is preserved during a direct

**[constr\_4015] [calledEntry](#page-81-2) constraints for direct calls** d The following holds if

• [BswModuleEntity](#page-73-0).callPoint.[calledEntry](#page-81-2).[executionContext](#page-34-4) must be identical to [BswModuleEntity](#page-73-0).[implementedEntry](#page-74-5).[executionContext](#page-34-4)

• [BswModuleEntity](#page-73-0).callPoint.[calledEntry](#page-81-2).[callType](#page-34-3) must have the

<span id="page-81-1"></span>**[TPS\_BSWMDT\_04102] Usage of [BswSynchronousServerCallPoint](#page-82-2)** d The meta-class [BswSynchronousServerCallPoint](#page-82-2) aggregated in the role [callPoint](#page-74-2) in a [BswModuleEntity](#page-73-0) allows to declare which entry of another module (or the same module) is called synchronously in the code of the client-side [BswModuleEntity](#page-73-0) via

The intended use case is inter-partition or inter-core communication.[1](#page-81-3) Note that it is a valid use case for a given [BswInternalBehavior](#page-67-0) to have two different [BswMod](#page-73-0)[uleEntity](#page-73-0)-s which eventually run on different partitions and/or processor cores. c

<span id="page-81-3"></span><sup>1</sup>This does not exclude configurations where client and server are executed in the same partition

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

callPoint is aggregated as an instance of [BswDirectCallPoint](#page-80-3):

0..1 ref This indicates that the call point is located at the

that are nested in the given order.

*Attribute Type Mul. Kind Note*

[ExclusiveAreaN](#page-87-4) [estingOrder](#page-87-4)

code fragment a call is actually invoked.

value 'regular' or 'callback'

<span id="page-81-0"></span>**6.3.3 Client-Server Call Points**

within the limits defined by [contextLimitation](#page-80-4).

the BSW Scheduler.

*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

82 of 346

<span id="page-81-2"></span>calledEntry [BswModuleEntr](#page-34-1) [y](#page-34-1)

calledFrom WithinExcl usiveArea

see [6.5.](#page-84-0)

<span id="page-81-4"></span>call:

c*()*

deepest level inside one or more ExclusiveAreas

*Class* **BswSynchronousServerCallPoint**

<span id="page-82-4"></span>calledEntry [BswModuleClie](#page-55-2)

calledFrom WithinExcl usiveArea

[ntServerEntry](#page-55-2)

[uleEntity](#page-73-0) via the BSW Scheduler.

*Class* **BswAsynchronousServerCallPoint**

*Base* ARObject, [BswModuleCallPoint,](#page-80-2) [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

<span id="page-82-5"></span>calledEntry [BswModuleClie](#page-55-2)

[ntServerEntry](#page-55-2)

[CallPoint](#page-82-3). c*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

83 of 346

[ExclusiveAreaN](#page-87-4) [estingOrder](#page-87-4)

*Base* ARObject, [BswModuleCallPoint,](#page-80-2) [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

[CallPoint](#page-82-2) contains information about resource locking see [6.5.](#page-84-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* Represents an asynchronous procedure call point via the BSW Scheduler.

*Note* Represents a synchronous procedure call point via the BSW Scheduler.

<span id="page-82-2"></span>1 ref The entry to be called.

**Table 6.12: BswSynchronousServerCallPoint**

In the same way as a [BswDirectCallPoint](#page-80-3) also a [BswSynchronousServer-](#page-82-2)

<span id="page-82-0"></span>**[TPS\_BSWMDT\_04104] Usage of [BswAsynchronousServerCallPoint](#page-82-3)** d The meta-class [BswAsynchronousServerCallPoint](#page-82-3) aggregated in the role [call-](#page-74-2)[Point](#page-74-2) in a [BswModuleEntity](#page-73-0) allows to declare which entry of another module (or the same module) is called asynchronously in the code of the client-side [BswMod-](#page-73-0)

The intended use case is inter-partition or inter-core communication. Note that it is a valid use case for a given [BswInternalBehavior](#page-67-0) to have two different [BswMod](#page-73-0)[uleEntity](#page-73-0)-s which eventually run on different partitions and/or processor cores. c

<span id="page-82-3"></span>1 ref The entry to be called.

**Table 6.13: BswAsynchronousServerCallPoint**

<span id="page-82-1"></span>**[TPS\_BSWMDT\_04105] Usage of [BswAsynchronousServerCallResultPoint](#page-83-1)** d The meta-class [BswAsynchronousServerCallResultPoint](#page-83-1) aggregated in the role [callPoint](#page-74-2) in a [BswModuleEntity](#page-73-0) indicates that the client-side [BswMod](#page-73-0)[uleEntity](#page-73-0) has the possibility to retrieve the results (return value and arguments) of a former asynchronous call done via the associated [BswAsynchronousServer-](#page-82-3)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1 ref This indicates that the call point is located at the

that are nested in the given order.

1 ref The call point invoking the call to which the result

*Class* **BswAsynchronousServerCallResultPoint**

*Base* ARObject, [BswModuleCallPoint,](#page-80-2) [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

> [BswAsynchrono](#page-82-3) [usServerCallPoi](#page-82-3)

and/or by other kind of [BswEvent](#page-90-0)s.

[chronous](#page-55-6) = true.

[chronous](#page-55-6) = false.

same) BSW module.

84 of 346

<span id="page-83-0"></span>**6.4 BSW Sender-Receiver Data Access**

[nt](#page-82-3)

asynchron ousServer CallPoint

c*()*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

result can be retrieved from the BSW Scheduler.

<span id="page-83-2"></span>**[constr\_4079] [calledEntry](#page-82-4) constraints for client-server calls** d

*Note* The callback point for an BswAsynchronousServerCallPoint i.e. the point at which the

**Table 6.14: BswAsynchronousServerCallResultPoint**

Note that the [BswModuleEntity](#page-73-0) that retrieves such a result may be scheduled in different ways: It may be started via a [BswAsynchronousServerCallReturnsEvent](#page-99-1)

• The [BswModuleClientServerEntry](#page-55-2) aggregated as [calledEntry](#page-82-4) in a [BswSynchronousServerCallPoint](#page-82-2) must have the attribute [isSyn-](#page-55-6)

• The [BswModuleClientServerEntry](#page-55-2) aggregated as [calledEntry](#page-82-5) in a [BswAsynchronousServerCallPoint](#page-82-3) must have the attribute [isSyn-](#page-55-6)

By aggregation of meta-class [BswVariableAccess](#page-84-3) a [BswModuleEntity](#page-73-0) defines how it accesses data for (potential) inter-partition communication with another (or the

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-83-1"></span>belongs.

AutosarDataPrototype

ExecutableEntity

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

to a VariableDataPrototype via the BSW Scheduler.

c*[\(RS\\_BSWMD\\_00067\)](#page-20-4)*

InternalBehavior

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation»

<span id="page-84-3"></span>**Figure 6.4: Usage of BswVariableAccess**

*Note* The presence of a BswVariableAccess implies that a BswModuleEntity needs access

The kind of access is specified by the role in which the class is used.

**Table 6.15: BswVariableAccess**

<span id="page-84-2"></span>**[TPS\_BSWMDT\_04106] [BswModuleEntity](#page-73-0) attributes for sender-receiver data exchange** d The attributes [BswModuleEntity](#page-73-0).[dataSendPoint](#page-74-3) and [BswMod](#page-73-0)[uleEntity](#page-73-0).[dataReceivePoint](#page-74-4) specify, that this [BswModuleEntity](#page-73-0) has access to the BSW Scheduler in order to send resp. receive the data declared in the referred [VariableDataPrototype](#page-107-0). This is targeted at inter-partition and/or multicore com-

<span id="page-84-1"></span>**[TPS\_BSWMDT\_04073] Exclusive area in BSW** d The meta-class [ExclusiveArea](#page-85-0) (including the associations from [ExecutableEntity](#page-72-1)) is not specific for the Basic

<span id="page-84-5"></span><sup>2</sup>This does not exclude configurations where sender and receiver are executed in the same partition

— AUTOSAR CONFIDENTIAL —

«atpVariation»

+dataReceivePoint

+dataSendPoint 0..\*

0..\*

1 ref The data accessed via the BSW Scheduler.

\* ref The existence of this reference indicates that the

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

variable is recevied resp. sent only in the context of the referred BswDistinguishedPartitions.

+providedData 0..\*

+requiredData 0..\*

BswModuleEntity

*Attribute Type Mul. Kind Note*

BswInternalBehavior

«atpVariation,atpSplitable» +entity 0..\*

+internalBehavior 0..\*

*Class* **BswVariableAccess**

*Base* ARObject, [Referrable](#page-303-1)

[ototype](#page-107-0)

munication scenarios.[2](#page-84-5)

85 of 346

<span id="page-84-0"></span>**6.5 BSW Exclusive Areas**

within the limits defined by [contextLimitation](#page-84-6).

[VariableDataPr](#page-107-0)

[BswDistinguish](#page-117-0) [edPartition](#page-117-0)

<span id="page-84-4"></span>accessedV ariable

<span id="page-84-6"></span>contextLim itation

«atpSplitable»

BswModuleDescription

AUTOSAR CP Release 4.3.1

Referrable

BswVariableAccess

VariableDataPrototype

+accessedVariable 1

Software, is is imported from the CommonStructure package of the meta-model and

<span id="page-85-0"></span>**Table 6.16: ExclusiveArea**

For certain implementations of the [ExclusiveArea](#page-85-0) mechanisms it is advantageous if each [BswModuleEntity](#page-73-0) uses a distinct set of enter and exit APIs. This distinct set of APIs support [ExclusiveArea](#page-85-0) implementations where for the highest prior [RunnableEntity](#page-304-0)(s) the lock is omitted. This is possible when the highest prior [BswModuleEntity](#page-73-0)(s) cannot get interrupted by [BswModuleEntity](#page-73-0)s scheduled with lower priority in any circumstance. To support this kind of implementations the software component description has to state that it requests APIs individually for each [BswMod](#page-73-0)[uleEntity](#page-73-0) accessing an [ExclusiveArea](#page-85-0) with the canEnterExclusiveArea manner.

<span id="page-85-1"></span>0..1 attr Specifies for this ExclusiveArea if either one

[ExclusiveArea](#page-85-0) 1 ref The ExclusiveArea for which the BSW Scheduler using this policy.

<span id="page-85-2"></span>**Table 6.17: BswExclusiveAreaPolicy**

*Note* This enumeration represents the ability to control the granularity of API generation.

common The Rte or SchM API is provided for the whole software component / BSW Module

**Table 6.18: ApiPrincipleEnum**

— AUTOSAR CONFIDENTIAL —

The Rte or SchM API is provided for a specific ExecutableEntity of a software

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

common set of Enter and Exit APIs for the whole BSW module is requested from the SchM or if the

BswModuleEntity. The default value is "common".

set of Enter and Exit APIs is expected per

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* The ExclusiveArea for which the BSW Scheduler using this policy.

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

component / BSW Module

*Note* Prevents an executable entity running in the area from being preempted.

is defined as follows: c*[\(RS\\_BSWMD\\_00060\)](#page-19-6)*

*Attribute Type Mul. Kind Note* – – – – –

*Class* **BswExclusiveAreaPolicy**

*Base* ARObject, BswApiOptions

[m](#page-85-2)

*Enumeration* **ApiPrincipleEnum**

*Literal Description*

[ApiPrincipleEnu](#page-85-2)

<span id="page-85-3"></span>apiPrincipl

exclusiveA

perExecutable

86 of 346

e

rea

*Attribute Type Mul. Kind Note*

*Class* **ExclusiveArea**

<span id="page-86-0"></span>**[TPS\_BSWMDT\_04154] [ExclusiveArea](#page-85-0) is entered and exit by common set of API** d If the [BswExclusiveAreaPolicy](#page-85-1).[apiPrinciple](#page-85-3) is set to "common" the SchM provides one sets of enter and exit APIs for the whole BSW module. c

In this case the same enter and exit code is executed by all affected [BswModuleEn](#page-73-0)[tity](#page-73-0)s and there is no way to have a special treatment for the [BswModuleEntity](#page-73-0)s

**[TPS\_BSWMDT\_04155] [ExclusiveArea](#page-85-0) is entered and exit by individual set of API** d If the [BswExclusiveAreaPolicy](#page-85-1).[apiPrinciple](#page-85-3) is set to "perExecutable" the SchM provides individual sets of enter and exit APIs for each affected [BswMod-](#page-73-0)

In this case enter and exit code for the [BswModuleEntity](#page-73-0) executed in the highest

To avoid contradicting settings of [BswExclusiveAreaPolicy](#page-85-1)s for one [Exclu-](#page-85-0)

**[constr\_4097] Limitation on the number of [BswExclusiveAreaPolicy](#page-85-1)s** d An [Ex](#page-85-0)[clusiveArea](#page-85-0) can only be referenced by at most one [BswExclusiveAreaPolicy](#page-85-1).

Identifiable

+exclusiveAreaNestingOrder

+exclusiveArea 0..\* {ordered}

0..\*

Identifiable

BswDirectCallPoint

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswSynchronousServerCallPoint

ExclusiveArea

«atpVariation,atpSplitable»

+exclusiveArea 0..\*

ExecutableEntity

+canEnterExclusiveArea 0..\* 0..\* +runsInsideExclusiveArea

Referrable BswModuleCallPoint

<span id="page-86-3"></span>**Figure 6.5: Details of defining [ExclusiveArea](#page-85-0)s in BSWMDT**

— AUTOSAR CONFIDENTIAL —

«atpVariation» +callPoint 0..\*

Figure [6.5](#page-86-3) shows the detailed meta-model of exclusive areas in BSW.

«atpVariation,atpSplitable»

BswInternalBehavior BswModuleEntity

+entity 0..\*

«atpVariation,atpSplitable»

*[\(RS\\_BSWMD\\_00064\)](#page-19-7)*

<span id="page-86-1"></span>executed in the highest prior context.

[uleEntity](#page-73-0). c*[\(RS\\_BSWMD\\_00064\)](#page-19-7)*

priority context can be left empty.

<span id="page-86-2"></span>[siveArea](#page-85-0) [\[constr\\_4097\]](#page-86-2) applies.

AtpStructureElement InternalBehavior

c*()*

87 of 346

AUTOSAR CP Release 4.3.1

Referrable

+calledFromWithinExclusiveArea

0..1

ExclusiveAreaNestingOrder

0..\*

+calledFromWithinExclusiveArea

+exclusiveAreaNestingOrder

0..1

<span id="page-87-4"></span>ExclusiveAreas can be used in terms of the

In addition to defining that a [BswModuleEntity](#page-73-0) can enter an exclusive area or completely runs in an exclusive area, it is possible to define possible nesting orders of exclusive areas. Furthermore one can define at which level of a nesting order function calls are invoked from the [BswModuleEntity](#page-73-0). The information on nesting orders can

*Note* This meta-class represents the ability to define a nesting order of ExclusiveAreas. A

nesting order (that may occur in the executable code) is formally defined to be able to

nesting order.

[ExclusiveArea](#page-85-0) \* ref This represents a specific scenario of how

**Table 6.19: ExclusiveAreaNestingOrder**

<span id="page-87-0"></span>**[TPS\_BSWMDT\_04081] [ExclusiveAreaNestingOrder](#page-87-4)** d The optional [Exclu](#page-87-4)[siveAreaNestingOrder](#page-87-4)s shall (if used at all) describe possible nesting orders (including single [ExclusiveArea](#page-85-0)s) which can occur in the [BswModuleEntity](#page-73-0). Each possible locking situation requires its own [ExclusiveAreaNestingOrder](#page-87-4). c

**[TPS\_BSWMDT\_04082] Indicate that the locking behavior is fully described for [BswModuleEntity](#page-73-0)** d All [ExclusiveArea](#page-85-0)s which are configured in the [Internal-](#page-66-0)[Behavior](#page-66-0) should be referenced by an [ExclusiveAreaNestingOrder](#page-87-4) to indicate that the locking behavior is fully described for the corresponding [BswModuleEntity](#page-73-0)-

<span id="page-87-2"></span>**[TPS\_BSWMDT\_04083] Locking behavior is not described for [BswModuleEn](#page-73-0)[tity](#page-73-0)-s** d If [ExclusiveArea](#page-85-0)s are not referenced by any [ExclusiveAreaNestin](#page-87-4)[gOrder](#page-87-4) (this is the default scenario), this means that the locking behavior is not described for the corresponding [BswModuleEntity](#page-73-0)-s and the provided information might be incomplete and cannot be used for a global offline analysis of locking behav-

<span id="page-87-3"></span>**[TPS\_BSWMDT\_04084] Relation of [BswModuleCallPoint](#page-80-2) to [ExclusiveAre](#page-87-4)[aNestingOrder](#page-87-4)** d In case other [BswModuleEntity](#page-73-0)s are called from within the [BswModuleEntity](#page-73-0) the [ExclusiveAreaNestingOrder](#page-87-4) can then be referenced by one or several [BswModuleCallPoint](#page-80-2)s to specify the calling environment of the in-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

voked function with regard to [ExclusiveArea](#page-85-0)s. c*[\(RS\\_BSWMD\\_00064\)](#page-19-7)*

be used to analyze the call tree with respect to resource locking scenarios.

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

analyze the resource locking behavior.

*Attribute Type Mul. Kind Note*

*Class* **ExclusiveAreaNestingOrder**

*Base* ARObject, [Referrable](#page-303-1)

<span id="page-87-1"></span>*[\(RS\\_BSWMD\\_00064\)](#page-19-7)*

s. c*[\(RS\\_BSWMD\\_00064\)](#page-19-7)*

ior. c*[\(RS\\_BSWMD\\_00064\)](#page-19-7)*

88 of 346

exclusi veArea (ordered)

call point is used only in the context of the referred

ExecutableEntity BswModuleEntity

+entity 0..\*

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

\* ref The existence of this reference indicates that the

BswDistinguishedPartitions.

*Class* **BswModuleCallPoint (abstract)**

*Attribute Type Mul. Kind Note*

*Base* ARObject, [Referrable](#page-303-1)

[BswDistinguish](#page-117-0) [edPartition](#page-117-0)

<span id="page-88-0"></span>**6.6 BSW Scheduler Name Prefix**

tribute [BswModuleDescription](#page-29-2).[shortName](#page-303-0).

*[\(RS\\_BSWMD\\_00014,](#page-16-6) [RS\\_BSWMD\\_00030\)](#page-17-4)*

[try](#page-34-1).[shortName](#page-303-0) cannot be superseded by it.

InternalBehavior BswInternalBehavior

mation is used by the RTE generator.

89 of 346

contextLim itation

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* Represents a point at which a BswModuleEntity handles a procedure call into a BswModuleEntry, either directly or via the BSW Scheduler.

**Table 6.20: BswModuleCallPoint**

<span id="page-88-1"></span>**[TPS\_BSWMDT\_04020] Usage of [BswSchedulerNamePrefix](#page-89-3)** d The Basic Software Scheduler API defines several generated artifacts (macro code and header file names) containing a so-called **module prefix**. This is by default derived from the at-

However in order to allow a more fine granular definition of these artifacts, it is possible to specify own prefixes within a [BswInternalBehavior](#page-67-0) and assign them individually to each [BswSchedulableEntity](#page-78-2). Such an assignment will supersede the prefix given by [BswModuleDescription](#page-29-2).[shortName](#page-303-0). This is especially useful if the BSWMD in questions represents a cluster of several other modules. c

Note that this prefix cannot be used to modify any names visible in the module's interface to other modules, namely module abbreviations being part of [BswModuleEn-](#page-34-1)

Figure [6.6](#page-88-2) and the following class table show how the meta-class [BswScheduler-](#page-89-3)[NamePrefix](#page-89-3) is placed in the meta-model. Refer to [\[13\]](#page-9-12) for the details how this infor-

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

0..\*

<span id="page-88-2"></span>**Figure 6.6: Name Prefix for BSW Scheduler artifacts**

— AUTOSAR CONFIDENTIAL —

+schedulerNamePrefix

ImplementationProps BswSchedulerNamePrefix

+schedulerNamePrefix 0..1

concrete case) either a complete replacement or a

*Class* **BswSchedulerNamePrefix**

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

replacement or a prefix when generating code artifacts.

of a BSW module to the BswScheduler.

*Base* ARObject, [ImplementationProps,](#page-89-4) [Referrable](#page-303-1) *Attribute Type Mul. Kind Note* – – – – –

*Class* **ImplementationProps (abstract)**

*Attribute Type Mul. Kind Note*

*Base* ARObject, [Referrable](#page-303-1)

<span id="page-89-0"></span>**6.7 BSW Event**

*[RS\\_BSWMD\\_00057\)](#page-19-4)*

90 of 346

<span id="page-89-1"></span>**6.7.1 Overview**

*Note* A prefix to be used in names of generated code artifacts which make up the interface

<span id="page-89-4"></span><span id="page-89-3"></span>**Table 6.21: BswSchedulerNamePrefix**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete

symbol CIdentifier 1 attr The symbol to be used as (depending on the

prefix.

**Table 6.22: ImplementationProps**

<span id="page-89-2"></span>**[TPS\_BSWMDT\_04021] Usage of [BswEvent](#page-90-0)** d The abstract class [BswEvent](#page-90-0) is used as base class for all kinds of events which can start a [BswModuleEntity](#page-73-0) (which means it does not include direct function calls that are not visible to the BSW Scheduler). Figure [6.7](#page-90-1) gives an overview on these events and their association to the different kinds of [BswModuleEntity](#page-73-0). c*[\(RS\\_BSWMD\\_00053,](#page-19-8) [RS\\_BSWMD\\_00054,](#page-19-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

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

BswModeSwitchEvent + activation :ModeActivationKind

BswModeSwitchedAckEvent

BswDataReceivedEvent

BswModeManagerErrorEvent

<span id="page-90-1"></span>BswAsynchronousServerCallReturnsEvent

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

required API of the BSW Scheduler.

*Attribute Type Mul. Kind Note*

<span id="page-90-0"></span>**Figure 6.7: Overview on [BswEvent](#page-90-0)s**

*Note* Base class of various kinds of events which are used to trigger a BswModuleEntity of

— AUTOSAR CONFIDENTIAL —

*Base* ARObject, AbstractEvent, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

this BSW module or cluster. The event is local to the BSW module or cluster. The short name of the meta-class instance is intended as an input to configure the

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+ period :TimeValue

BswInternalBehavior

+startsOnEvent

1

BswEvent

«atpVariation,atpSplitable» +event 0..\*

BswScheduleEvent

*Class* **BswEvent (abstract)**

91 of 346

AUTOSAR CP Release 4.3.1

BswSchedulableEntity

usage of the event is limited to the context of the

\* ref The existence of this reference indicates that the

referred BswDistinguishedPartitions.

**Tags:** atp.Splitkey=disabledInMode

\* iref The modes, in which this event is disabled.

**Stereotypes:** atpSplitable

1 ref The entity which is started by the event.

<span id="page-91-3"></span>**Table 6.23: BswEvent**

**Table 6.24: BswScheduleEvent**

<span id="page-91-8"></span>**[constr\_1275] Applicability of reference [startsOnEvent](#page-91-2) for [BswScheduleEvent](#page-91-3)** d The reference [BswScheduleEvent](#page-91-3).[startsOnEvent](#page-91-2) shall only refer to a

<span id="page-91-9"></span>**[constr\_1276] Applicability of reference [startsOnEvent](#page-91-2) for [BswOperationIn](#page-98-1)[vokedEvent](#page-98-1)** d The reference [BswOperationInvokedEvent](#page-98-1).[startsOnEvent](#page-91-2)

<span id="page-91-1"></span>**[TPS\_BSWMDT\_04022] Timing and background events for BSW** d A [BswTimingEvent](#page-91-4) and [BswBackgroundEvent](#page-92-3) are directly driven by the Scheduler

*Base* ARObject, AbstractEvent, [BswEvent,](#page-90-0) [BswScheduleEvent,](#page-91-3) [Identifiable,](#page-292-0) Multilanguage

<span id="page-91-5"></span>period [TimeValue](#page-325-1) 1 attr Requirement for the time period (in seconds) by

<span id="page-91-4"></span>**Table 6.25: BswTimingEvent**

— AUTOSAR CONFIDENTIAL —

which this event is triggered.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Base* ARObject, AbstractEvent, [BswEvent,](#page-90-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

*Note* BswEvent that is able to start a BswSchedulabeEntity.

*Attribute Type Mul. Kind Note*

[BswDistinguish](#page-117-0) [edPartition](#page-117-0)

[ModeDeclaratio](#page-45-1)

[BswModuleEntit](#page-73-0)

*Class* **BswScheduleEvent (abstract)**

*Attribute Type Mul. Kind Note* – – – – –

shall only refer to a [BswCalledEntity](#page-77-1). c*()*

<span id="page-91-0"></span>**6.7.2 Timing and Background Events**

resp. OS without external sources. c*[\(RS\\_BSWMD\\_00053\)](#page-19-8)*

*Note* A recurring BswEvent driven by a time period.

Referrable, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

[Referrable](#page-303-1)

[BswSchedulableEntity](#page-78-2). c*()*

*Class* **BswTimingEvent**

92 of 346

[n](#page-45-1)

[y](#page-73-0)

<span id="page-91-7"></span>contextLim itation

<span id="page-91-6"></span>disabledIn Mode

<span id="page-91-2"></span>startsOnEv

ent

<span id="page-92-5"></span>**[constr\_4043] Period of [BswTimingEvent](#page-91-4)** d [BswTimingEvent](#page-91-4).[period](#page-91-5) shall be

*Note* A recurring BswEvent which is used to perform background activities. It is similar to a

*Base* ARObject, AbstractEvent, [BswEvent,](#page-90-0) [BswScheduleEvent,](#page-91-3) [Identifiable,](#page-292-0) Multilanguage

**Table 6.26: BswBackgroundEvent**

Figure [6.8](#page-93-1) and the following tables give a more detailed picture on the events driven by

<span id="page-92-1"></span>Note the difference in the activation of internally triggered events and timing events:

**[TPS\_BSWMDT\_04023] Internal trigger and timing events for BSW** d A [BswMod](#page-73-0)[uleEntity](#page-73-0) can trigger a [BswInternalTriggerOccurredEvent](#page-94-2) (of the same module) with the help of an API generated by the BSW Scheduler, whereas a [BswTimingEvent](#page-91-4) is triggered by the BswScheduler via the OS timer. c *[\(RS\\_BSWMD\\_00053,](#page-19-8) [RS\\_BSWMD\\_00057\)](#page-19-4)* Further information can be found in [\[13\]](#page-9-12).

<span id="page-92-2"></span>**[TPS\_BSWMDT\_04024] External trigger event for BSW** d The [BswExternalTrig](#page-94-3)[gerOccurredEvent](#page-94-3) specifies the fact that the event is raised in response to a trigger issued by another BSW module. This can for example be used to communicate ECU-external events, like wakeup-events or crank-shaft-events directly between BSW

<span id="page-92-4"></span>**[constr\_4023] External trigger must belong to the interface** d A [BswExternal-](#page-94-3)[TriggerOccurredEvent](#page-94-3) must refer to a [Trigger](#page-47-2) that is declared via [BswMod-](#page-29-2)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[uleDescription](#page-29-2).[requiredTrigger](#page-32-1) for the same module. c*()*

<span id="page-92-3"></span>BswTimingEvent but has no fixed time period and is activated only with low priority.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

greater than 0. c*()*

<span id="page-92-0"></span>**6.7.3 Trigger Events**

internal or external triggers.

modules. c*[\(RS\\_BSWMD\\_00057\)](#page-19-4)*

93 of 346

*Class* **BswBackgroundEvent**

Referrable, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note* – – – – –

AtpStructureElement Identifiable

AbstractEvent

BswExternalTriggerOccurredEvent

BswSchedulableEntity

BswModuleEntity

Trigger + swImplPolicy :SwImplPolicyEnum [0..1]

1 «atpVariation,atpSplitable»

+entity 0..\*

+startsOnEvent 1

+requiredTrigger 0..\*

«atpVariation»

«atpVariation,atpSplitable»

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription

BswInternalBehavior

«atpSplitable»

+internalBehavior 0..\*

BswInternalTriggeringPoint + swImplPolicy :SwImplPolicyEnum [0..1]

+internalTriggeringPoint 0..\*

*Class* **BswInternalTriggeringPoint**

[SwImplPolicyEn](#page-317-0)

<span id="page-93-3"></span>an attribute to define its queuing behavior:

[um](#page-317-0)

<span id="page-93-2"></span>swImplPoli

uses a queue). c*()*

94 of 346

cy

*Attribute Type Mul. Kind Note*

InternalBehavior

Identifiable

+activationPoint

<span id="page-93-1"></span><span id="page-93-0"></span>+eventSource 1

0..\*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

ExecutableEntity

BswEvent

BswScheduleEvent

0..1 attr This attribute, when set to value queued, specifies

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

a queued processing of the internal trigger event.

BswInternalTriggerOccurredEvent

**Figure 6.8: Details on BSW Trigger Events**

*Note* Represents the activation point for one or more BswInternalTriggerOccurredEvents.

**Table 6.27: BswInternalTriggeringPoint**

In a similar way as for external triggers, the [BswInternalTriggeringPoint](#page-93-0) can set

**[constr\_4065] Allowed values of [BswInternalTriggeringPoint](#page-93-0).[swImplPol](#page-93-2)[icy](#page-93-2)** d The **only** allowed values for the attribute [BswInternalTriggering-](#page-93-0)[Point](#page-93-0).[swImplPolicy](#page-93-2) are either STANDARD (in which case the internal trigger processing does not use a queue) or QUEUED (in which case the internal trigger processing

— AUTOSAR CONFIDENTIAL —

+event 0..\* AUTOSAR CP Release 4.3.1

+trigger

*Class* **BswInternalTriggerOccurredEvent**

Referrable, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

*Class* **BswExternalTriggerOccurredEvent**

Referrable, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

further classes related to mode switches.

to be suppressed in a certain mode.

[BswInternalTrig](#page-93-0) [geringPoint](#page-93-0)

eventSour

<span id="page-94-0"></span>**6.7.4 Mode Events**

95 of 346

ce

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* A BswEvent resulting from a trigger released by another module or cluster.

*Note* A BswEvent, which can happen sporadically. The event is activated by explicit calls

*Base* ARObject, AbstractEvent, [BswEvent,](#page-90-0) [BswScheduleEvent,](#page-91-3) [Identifiable,](#page-292-0) Multilanguage

**Table 6.28: BswInternalTriggerOccurredEvent**

*Base* ARObject, AbstractEvent, [BswEvent,](#page-90-0) [BswScheduleEvent,](#page-91-3) [Identifiable,](#page-292-0) Multilanguage

trigger [Trigger](#page-47-2) 1 ref The trigger associated with this event. The trigger

**Table 6.29: BswExternalTriggerOccurredEvent**

In addition to these mechanisms, external events can directly trigger a [BswInter](#page-78-4)[ruptEntity](#page-78-4) by the means of an interrupt. This situation is not part of the event model,

Figure [6.9](#page-96-0) and the following tables give a more detailed picture on the events and

Mode switches can influence the activation of [BswEvent](#page-90-0)s by different mechanisms:

• Via the optional attribute [disabledInMode](#page-91-6) a [BswEvent](#page-90-0) can specify, that it has

• A special kind of event, the [BswModeSwitchEvent](#page-96-1) can be used to start a

• At the sender side of a mode switch (i.e. in the module managing the mode group), a [BswModeSwitchedAckEvent](#page-97-0) can be used to start a [BswModuleEn-](#page-73-0)

[tity](#page-73-0) after a mode switch has been acknowledged by the BSW Scheduler.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-94-1"></span>**[TPS\_BSWMDT\_04025] Mode switches and events in BSW** d

[BswModuleEntity](#page-73-0) at the entry or exit of a specific mode.

because it is not handled via the BSW Scheduler and is local to a BSW module.

switching are handled within the same module or cluster only.

from the module to the BSW Scheduler. The main purpose for such an event is to cause a context switch, e.g. from an ISR context into a task context. Activation and

<span id="page-94-3"></span><span id="page-94-2"></span>1 ref The activation point is the source of this event.

is external to this module.

• At the sender side of a mode switch (i.e. in the module managing the mode group), a [BswModeManagerErrorEvent](#page-97-1) can be used to start a [BswMod](#page-73-0)[uleEntity](#page-73-0) after an error has been announced. This event will be thrown by the BSW Scheduler after an error that lead to the termination of one of the partitions involved. This could be the partition in which the mode switch was managed

The referred [ModeDeclaration](#page-45-1) and the enumeration [ModeActivationKind](#page-97-2) are

<span id="page-95-0"></span>**[constr\_4024] Semantics of BSW mode switch event** d If [BswMod](#page-96-1)[eSwitchEvent](#page-96-1).[activation](#page-96-2) has the value [onTransition](#page-97-3) [BswModeSwitchEvent](#page-96-1) shall refer to two different modes belonging to the same instance of ModeDeclarationGroup, their order defining the direction of the transition. In all other cases,

<span id="page-95-3"></span>**[constr\_4066] [BswModeSwitchEvent](#page-96-1) and the definition of [ModeTransition](#page-45-2)** d For each pair of [ModeDeclaration](#page-45-1)s referenced by a [BswModeSwitchEvent](#page-96-1) with attribute [activation](#page-96-2) set to [onTransition](#page-97-3) a [ModeTransition](#page-45-2) shall be defined in the corresponding direction (i.e. from [exitedMode](#page-45-5) to [enteredMode](#page-45-6)). This constraint shall only apply if the respective [ModeDeclarationGroup](#page-44-0) defines at least one mod-

<span id="page-95-1"></span>**[constr\_4025] Modes used by BSW mode switch event** d The [ModeDeclaration](#page-45-1) used by [BswModeSwitchEvent](#page-96-1) must belong to the [ModeDeclarationGroupPro](#page-43-0)[totype](#page-43-0) referred as [BswInternalBehavior](#page-67-0).[entity](#page-68-0).[accessedModeGroup](#page-73-1) of the

<span id="page-95-2"></span>**[constr\_4026] Mode group used by BSW mode switch acknowledge event** d The [ModeDeclarationGroupPrototype](#page-43-0) used by [BswModeSwitchedAckEvent](#page-97-0) must be referred as [BswModuleDescription](#page-29-2).[providedModeGroup](#page-31-0) by the same mod-

<span id="page-95-4"></span>**[constr\_4081] Mode group used by BSW mode manager error event** d The [Mod](#page-43-0)[eDeclarationGroupPrototype](#page-43-0) used by [BswModeManagerErrorEvent](#page-97-1) must be referred as [BswModuleDescription](#page-29-2).[providedModeGroup](#page-31-0) by the same module. c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

both imported from the CommonStructure package of the meta-model.

[BswModeSwitchEvent](#page-96-1) shall refer to exactly one mode. c*()*

or the partition in which it was used.

c*[\(RS\\_BSWMD\\_00054,](#page-19-2) [RS\\_BSWMD\\_00056\)](#page-19-3)*

eTransition. c*()*

ule. c*()*

96 of 346

*()*

enclosing [BswInternalBehavior](#page-67-0). c*()*

ModeDeclarationGroupPrototype + swCalibrationAccess :SwCalibrationAccessEnum [0..1]

> +modeGroup 1

BswModeSwitchEvent

BswModeSwitchedAckEvent

BswModeManagerErrorEvent

+ activation :ModeActivationKind

+modeDeclaration 1..\* «atpVariation»

«atpVariation»

+accessedModeGroup 0..\*

0..\*

0..\*

AtpStructureElement Identifiable

«instanceRef» +mode 1..2 {ordered}

ModeDeclaration + value :PositiveInteger [0..1]

+defaultMode 0..1

**Figure 6.9: Details on BSW Events related to Mode Switches**

*Base* ARObject, AbstractEvent, [BswEvent,](#page-90-0) [BswScheduleEvent,](#page-91-3) [Identifiable,](#page-292-0) Multilanguage

— AUTOSAR CONFIDENTIAL —

ExecutableEntity BswModuleEntity

+providedModeGroup

+requiredModeGroup

BswSchedulableEntity

«enumeration» ModeActivationKind onEntry onExit onTransition

«enumeration» ModeErrorReactionPolicyEnum

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

<span id="page-96-1"></span><span id="page-96-0"></span> lastMode defaultMode

+disabledInMode

0..\*

BswScheduleEvent

«atpVariation,atpSplitable»

+startsOnEvent <sup>1</sup>

+entity 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

AbstractEvent

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

InternalBehavior

BswEvent

«atpVariation,atpSplitable» +event 0..\*

«instanceRef»

*Class* **BswModeSwitchEvent**

<span id="page-96-2"></span>activation [ModeActivation](#page-97-2) [Kind](#page-97-2)

[n](#page-45-1)

mode (ordered)

97 of 346

*Note* A BswEvent resulting from a mode switch.

Referrable, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

[ModeDeclaratio](#page-45-1)

BswInternalBehavior

«atpSplitable» +internalBehavior 0..\*

AUTOSAR CP Release 4.3.1

+modeGroup 1

AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

+type

«isOfType»

ModeDeclarationGroup + onTransitionValue :PositiveInteger [0..1]

1 {redefines atpType}

+modeManagerErrorBehavior0..1

ModeErrorBehavior

+ errorReactionPolicy :ModeErrorReactionPolicyEnum

+modeUserErrorBehavior 0..1

1 attr Kind of activation w.r.t. to the referred mode.

1..2 iref Reference to one or two Modes that initiate the

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Mode Switch Event.

*Attribute Type Mul. Kind Note*

*Class* **BswModeSwitchedAckEvent**

this module.

[ModeDeclaratio](#page-43-0) [nGroupPrototyp](#page-43-0)

*Class* **BswModeManagerErrorEvent**

Referrable, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

> [ModeDeclaratio](#page-43-0) [nGroupPrototyp](#page-43-0)

*Enumeration* **ModeActivationKind**

[e](#page-43-0)

[e](#page-43-0)

*Literal Description*

modeGrou

modeGrou

p

98 of 346

p

Referrable, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

<span id="page-97-0"></span>**Table 6.30: BswModeSwitchEvent**

*Base* ARObject, AbstractEvent, [BswEvent,](#page-90-0) [BswScheduleEvent,](#page-91-3) [Identifiable,](#page-292-0) Multilanguage

**Table 6.31: BswModeSwitchedAckEvent**

*Base* ARObject, AbstractEvent, [BswEvent,](#page-90-0) [BswScheduleEvent,](#page-91-3) [Identifiable,](#page-292-0) Multilanguage

1 ref This represents the

<span id="page-97-2"></span>**Table 6.32: BswModeManagerErrorEvent**

*Note* Kind of mode switch condition used for activation of an event, as further described

**Table 6.33: ModeActivationKind**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Note* This represents the ability to react on errors occurring during mode handling.

acknowledged or an error occurs. The referenced mode group must be provided by

<span id="page-97-1"></span>this event.

1 ref A mode group provided by this module. The

acknowledgement of a switch of this group raises

ModeDeclarationGroupPrototype for which the error behavior of the mode manager applies.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

<span id="page-97-3"></span>onTransition On transition of the 1st referred mode to the 2nd referred mode.

for each enumeration field.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

onEntry On entering the referred mode.

onExit On exiting the referred mode.

*Note* The event is raised after a switch of the referenced mode group has been

<span id="page-98-0"></span>**6.7.5 BSW Events for Client-Server Communication**

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription + moduleId :PositiveInteger [0..1]

BswInternalBehavior

*Class* **BswOperationInvokedEvent**

called subsequently.

*Attribute Type Mul. Kind Note*

[Referrable](#page-303-1)

[ntServerEntry](#page-55-2)

<span id="page-98-4"></span>entry [BswModuleClie](#page-55-2)

99 of 346

«atpSplitable»

+internalBehavior 0..\*

InternalBehavior

munication.[3](#page-98-3)

Figure [6.10](#page-98-2) and the following tables give a more detailed picture on the events driven by client-server calls. The intended use case is inter-partition and/or inter-core com-

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

BswSchedulableEntity

+event 0..\*

+entity 0..\*

«atpVariation,atpSplitable»

<span id="page-98-2"></span>BswAsynchronousServerCallResultPoint

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

«atpVariation,atpSplitable»

AbstractEvent

BswAsynchronousServerCallReturnsEvent BswModuleCallPoint

1 ref The providedClientServerEntry invoked by this

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswModuleEntity

+requiredClientServerEntry

+providedClientServerEntry

+startsOnEvent 1

ExecutableEntity

0..\*

0..\*

BswCalledEntity

BswEvent

BswScheduleEvent

<span id="page-98-1"></span>+eventSource 1

**Figure 6.10: Details on BSW Events related to Client-Server Communication**

*Note* This event is thrown on operation invocation in Client-Server-Communication via the

Note this event is not needed in case of direct function calls. *Base* ARObject, AbstractEvent, [BswEvent,](#page-90-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

BSW Scheduler. Its "entry" reference provides the BswClientServerEntry that is

event.

**Table 6.34: BswOperationInvokedEvent**

<span id="page-98-5"></span><span id="page-98-3"></span><sup>3</sup>This does not exclude configurations where client and server are executed in the same partition.

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

Referrable

+entry 1

BswModuleClientServerEntry + isReentrant :Boolean [0..1] + isSynchronous :Boolean [0..1]

BswOperationInvokedEvent

**[constr\_4078] Consistent usage of [BswOperationInvokedEvent](#page-98-1)** d The [BswCalledEntity](#page-77-1) referred by the attribute [BswOperationInvokedE](#page-98-1)[vent](#page-98-1).startsOnEvent shall refer to the same [BswModuleEntry](#page-34-1) (via its atttribute [implementedEntry](#page-74-5)) as the [BswOperationInvokedEvent](#page-98-1) (via its attribute

<span id="page-99-3"></span>**[constr\_4098] No mode disabling for [BswOperationInvokedEvent](#page-98-1)** d A [BswOp](#page-98-1)[erationInvokedEvent](#page-98-1) shall not have a reference to a [ModeDeclaration](#page-45-1) in the

*Note* This is the "callback" event for asynchronous Client-Server-Communication via the

Its eventSource specifies the call point to be used for retrieving the result. *Base* ARObject, AbstractEvent, [BswEvent,](#page-90-0) [BswScheduleEvent,](#page-91-3) [Identifiable,](#page-292-0) Multilanguage

**Table 6.35: BswAsynchronousServerCallReturnsEvent**

Figure [6.11](#page-100-1) and the following table give a more detailed picture on the events driven by sender-receiver calls. The intended use case is inter-partition and/or inter-core

<span id="page-99-2"></span><sup>4</sup>This does not exclude configurations where sender and receiver are executed in the same partition.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BSW Scheduler which is thrown after completion of the asynchronous Client-Server

<span id="page-99-1"></span>1 ref The call point to be used for retrieving the result.

[entry](#page-98-4).[encapsulatedEntry](#page-55-5). c*()*

*Class* **BswAsynchronousServerCallReturnsEvent**

Referrable, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

> [BswAsynchrono](#page-83-1) [usServerCallRe](#page-83-1) [sultPoint](#page-83-1)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

<span id="page-99-0"></span>**6.7.6 BSW Events for Sender-Receiver Communication**

role [disabledInMode](#page-91-6). c*()*

call.

eventSour

communication.[4](#page-99-2)

100 of 346

ce

VariableDataPrototype

AbstractEvent

ExecutableEntity

BswScheduleEvent

BswEvent

BswModuleEntity

+startsOnEvent 1

+providedData 0..\*

+requiredData 0..\*

BswSchedulableEntity

+event 0..\*

<span id="page-100-1"></span>**Figure 6.11: Details on BSW Events related to Sender-Receiver Communication**

*Base* ARObject, AbstractEvent, [BswEvent,](#page-90-0) [BswScheduleEvent,](#page-91-3) [Identifiable,](#page-292-0) Multilanguage

1 ref The received data.

**Table 6.36: BswDataReceivedEvent**

It is feasible to activate a given [BswModuleEntity](#page-73-0) by means of several [BswEvent](#page-90-0)s. In many cases, it is therefore necessary to retrieve the information about the activating

As a typical use case, consider a [BswSchedulableEntity](#page-78-2) that is cyclically activated (by means of a [BswTimingEvent](#page-91-4)) and in addition it shall also be executed sporadi-

By using the meta-model extract shown in Figure [6.12](#page-101-1) (which is further explained in [\[6\]](#page-9-5)) it is possible to generate the RTE in a way that it provides a bit vector representing the

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+entity 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* This event is thrown on reception of the referenced data via

<span id="page-100-0"></span>**6.8 Activation Reason of a BSW Module Entity**

[BswEvent](#page-90-0) from within the implementation of the [BswModuleEntity](#page-73-0).

cally, e.g. in response to mode switch ([BswModeSwitchEvent](#page-96-1)).

Sender-Receiver-Communication over the BSW Scheduler.

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

InternalBehavior

BswModuleDescription

BswInternalBehavior

*Class* **BswDataReceivedEvent**

data [VariableDataPr](#page-107-0) [ototype](#page-107-0)

Referrable, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

activation reason to the [BswModuleEntity](#page-73-0).

101 of 346

+internalBehavior 0..\*

«atpSplitable»

AUTOSAR CP Release 4.3.1

AutosarDataPrototype

+data 1

BswDataReceivedEvent

Identifiable

ExecutableEntity

BswSchedulableEntity

BswScheduleEvent

BswModuleEntity

BswEvent

<span id="page-101-1"></span>**Figure 6.12: [BswModuleEntity](#page-73-0) and activation reason**

<span id="page-101-0"></span>**[TPS\_BSWMDT\_04089] Access to activation reason** dThe same mechanism is available for both application software and basic software, therefore the following spec-

An activation reason can only be provided to those [BswModuleEntity](#page-73-0)-s that are potentially triggered by [BswEvent](#page-90-0)s and thus are handled by the RTE. As a further restriction, the current RTE Specification [\[13\]](#page-9-12) does not support retrieving the activation reason for [BswCalledEntity](#page-77-1)s even if they are triggered via the BSW Scheduler. This

**[constr\_4070] Applicability of [BswModuleEntity](#page-73-0).[activationReason](#page-72-3)** d An [ac-](#page-72-3)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ification items and constraints defined in [\[6\]](#page-9-5) also hold for the BSWMDT:

• [TPS\_SWCT\_01469]

<span id="page-101-2"></span>leads to the following constraint:

[tivationReason](#page-72-3) shall not be set

• [constr\_1226]

• [constr\_1227]

c*[\(RS\\_BSWMD\\_00063\)](#page-19-9)*

102 of 346

ExecutableEntityActivationReason

0..1 +activationReasonRepresentation 0..\* +activationReason

Referrable ImplementationProps + symbol :CIdentifier

+ bitPosition :PositiveInteger

Identifiable AbstractEvent

+startsOnEvent 1

• for instances of [BswInterruptEntity](#page-78-4)

• for instances of [BswCalledEntity](#page-77-1)

<span id="page-102-0"></span>**6.9 BSW Communication Policy**

for VFB communication, see [\[6\]](#page-9-5).

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

InternalBehavior

*Class* **BswTriggerDirectImplementation**

Complex Driver module.

*Attribute Type Mul. Kind Note*

*Base* ARObject

103 of 346

BswInternalBehavior

«atpSplitable» +internalBehavior 0..\*

The implementation of triggers, mode switches and sender-receiver-communication can follow various policies which have to be known by the generator of the RTE resp. BSW Scheduler in order to generate the correct "glue" code. The required attributes

This kind of information is similar to what is represented by the so-called ComSpecs

are shown in Figures [6.13](#page-102-2) and [6.14](#page-104-2) and are explained in the class tables below.

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

BswModeSwitchAckRequest + timeout :TimeValue

0..\*

<span id="page-102-2"></span>«atpVariation,atpSplitable»

**Figure 6.13: Special Implementation Policy for Modes and Triggers**

*Note* Specifies a released trigger to be directly implemented via OS calls, for example in a

— AUTOSAR CONFIDENTIAL —

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +triggerDirectImplementation

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

«atpVariation,atpSplitable»

+releasedTrigger 0..\*

> BswTriggerDirectImplementation + task :Identifier

> > +ackRequest 0..1

<span id="page-102-1"></span>+modeReceiverPolicy

0..\*

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..\*

0..\*

Trigger + swImplPolicy :SwImplPolicyEnum [0..1]

+requiredModeGroup

+providedModeGroup

+masteredTrigger 1

+modeSenderPolicy

c*()*

AUTOSAR CP Release 4.3.1

AtpPrototype

ModeDeclarationGroupPrototype + swCalibrationAccess :SwCalibrationAccessEnum

+requiredModeGroup 1

BswModeReceiverPolicy + enhancedModeApi :Boolean [0..1] + supportsAsynchronousModeSwitch :Boolean

[0..1]

+providedModeGroup 1

BswModeSenderPolicy + enhancedModeApi :Boolean [0..1] + queueLength :PositiveInteger

AtpStructureElement Identifiable

0..\*

0..\*

BswTriggerDirectImplementations mastering the same Trigger. This may be required e.g. due to

the referred trigger. This means, that the module uses the trigger condition to directly activate an

BswScheduler. The task name is required by the RTE generator resp. BswScheduler to raise the appropriate events in components or modules

API that returns information about the previous mode and the next mode. If set to TRUE the enhanced mode API is supposed to be generated. For more details please refer to the SWS\_RTE.

resp.BswScheduler. The value must be greater or equal to 0. Setting the value of queueLength to 0

1 ref The provided mode group for which the policy is

queue is implemented by the RTE

<span id="page-103-1"></span>implies non-queued communication.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

OS task instead of calling an API of the

[Trigger](#page-47-2) 1 ref The trigger which is directly mastered by this module.

task Identifier 1 attr The name of the OS task, which is controlled by

<span id="page-103-0"></span>**Table 6.37: BswTriggerDirectImplementation**

*Note* Specifies the details for the sending of a mode switch for the referred mode group.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

There may be several different

memory partitioning.

receiving the trigger.

0..1 aggr Request for acknowledgement

[Boolean](#page-282-0) 0..1 attr This controls the creation of the enhanced mode

specified.

PositiveInteger 1 attr Length of call queue on the sender side. The

**Table 6.38: BswModeSenderPolicy**

*Note* Requests acknowledgements that a mode switch has been processed successfully

timeout [TimeValue](#page-325-1) 1 attr Number of seconds before an error is reported.

**Table 6.39: BswModeSwitchAckRequest**

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

*Class* **BswModeSenderPolicy**

[BswModeSwitc](#page-103-1) [hAckRequest](#page-103-1)

[ModeDeclaratio](#page-43-0) [nGroupPrototyp](#page-43-0)

*Class* **BswModeSwitchAckRequest**

*Attribute Type Mul. Kind Note*

[e](#page-43-0)

*Base* ARObject

104 of 346

*Attribute Type Mul. Kind Note*

*Base* ARObject

ackReques

enhanced ModeApi

providedM odeGroup

queueLeng

th

t

masteredT rigger

<span id="page-104-1"></span>API that returns information about the previous mode and the next mode. If set to TRUE the enhanced mode API is supposed to be generated. For more details please refer to the SWS\_RTE.

reception of an asynchronous mode switch (true)

BswApiOptions

AutosarDataPrototype VariableDataPrototype

BswDataReceptionPolicy

+receivedData 1

BswQueuedDataReceptionPolicy + queueLength :PositiveInteger

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

1 ref The required mode group for which the policy is

*Class* **BswModeReceiverPolicy**

[ModeDeclaratio](#page-43-0) [nGroupPrototyp](#page-43-0)

*Attribute Type Mul. Kind Note*

*Base* ARObject

[e](#page-43-0)

enhanced ModeApi

requiredM odeGroup

supportsAs ynchronou sModeSwit

ch

105 of 346

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* Specifies the details for the reception of a mode switch for the referred mode group.

[Boolean](#page-282-0) 0..1 attr This controls the creation of the enhanced mode

specified.

[Boolean](#page-282-0) 1 attr Specifies whether the module can handle the

**Table 6.40: BswModeReceiverPolicy**

<span id="page-104-0"></span>**[TPS\_BSWMDT\_04107] Data reception policy** d By aggregating a [BswDataRecep](#page-105-3)[tionPolicy](#page-105-3) a [BswInternalBehavior](#page-67-0) specifies the detailed reception policy of the referred [VariableDataPrototype](#page-107-0). Note the reception policy is the same for all reception points - defined via [BswModuleEntity](#page-73-0).[dataReceivePoint](#page-74-4) - of the re-

Note that due to limitations of the sender-receiver communication mechanism in BSW (in contrast to VFB communication) it is only possible to specify queued reception.

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-104-2"></span>**Figure 6.14: Implementation Policy for BSW Sender-Receiver Communication**

— AUTOSAR CONFIDENTIAL —

+requiredData 0..\*

+receptionPolicy 0..\*

spective [VariableDataPrototype](#page-107-0) in this module. c*[\(RS\\_BSWMD\\_00067\)](#page-20-4)*

Furthermore, there are no communication attributes on the sender side.

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

InternalBehavior

BswInternalBehavior

«atpSplitable» +internalBehavior 0..\*

or not (false).

<span id="page-105-3"></span>1 ref The data received over the BSW Scheduler using

*Class* **BswDataReceptionPolicy (abstract)**

*Attribute Type Mul. Kind Note*

communication. *Base* ARObject, BswApiOptions

[VariableDataPr](#page-107-0)

*Class* **BswQueuedDataReceptionPolicy**

*Attribute Type Mul. Kind Note*

aggregated by this [BswInternalBehavior](#page-67-0). c*()*

<span id="page-105-0"></span>**6.10 BSW Local Data**

(see chapter [13\)](#page-216-0)

ter [10\)](#page-167-0)

106 of 346

[ototype](#page-107-0)

receivedD ata

queueLeng

th

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* Reception policy attributes specific for queued receiving. *Base* ARObject, BswApiOptions, [BswDataReceptionPolicy](#page-105-3)

*Note* Specifies the reception policy for the referred data in sender-receiver communication over the BSW Scheduler. To be used for inter-partition and/or inter-core

**Table 6.41: BswDataReceptionPolicy**

PositiveInteger 1 attr Length of queue for received events.

**Table 6.42: BswQueuedDataReceptionPolicy**

<span id="page-105-4"></span>**[constr\_4080] Existence of reception policy** d If a [VariableDataPrototype](#page-107-0) is referred from a [dataReceivePoint](#page-74-4) of any [BswModuleEntity](#page-73-0) in a given [BswInter](#page-67-0)[nalBehavior](#page-67-0), then exactly one corresponding [BswDataReceptionPolicy](#page-105-3) must by

A BSW module (or cluster) needs the ability to declare data in its BSWMD, for example

• in order to make them available for measurement and calibration tools (see chap-

• in order to declare these data in relation to ServiceNeeds, e.g. as NvM blocks

<span id="page-105-2"></span>**[TPS\_BSWMDT\_04026] Local BSW data without RTE or BSW Scheduler support** d In many cases such data in the context of a module (or cluster) do not need any support by the RTE resp. BSW Scheduler. They are simply allocated by the module's code but they still may be accessed from outside of the module for measurement,

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

calibration or as NvM mirrors. These data are described by the following roles:

• [BswInternalBehavior](#page-67-0).[staticMemory](#page-67-1) for variable data

<span id="page-105-1"></span>c*[\(RS\\_BSWMD\\_00045,](#page-18-7) [RS\\_BSWMD\\_00052,](#page-18-8) [RS\\_BSWMD\\_00062\)](#page-19-10)*

• [BswInternalBehavior](#page-67-0).[constantMemory](#page-66-1) for constant data

this policy.

+arTypedPerInstanceMemory

«atpVariation,atpSplitable»

0..\*

**[TPS\_BSWMDT\_04027] Local BSW data accessed via BSW Scheduler API** d However it is also possible to have local data allocated by the BSW Scheduler. This is especially required in the case of calibration with software emulation. These kind of

For compatibility reasons with the SWCT these various data are declared on the behavior level using the abstract class [InternalBehavior](#page-66-0) as shown in figure [6.15.](#page-106-1) The

AutosarDataPrototype

AutosarDataPrototype

VariableDataPrototype

ParameterDataPrototype

+perInstanceParameter 0..\*

class table for [InternalBehavior](#page-66-0) has already been listed in chapter [6.1.](#page-64-1)

0..\*

<span id="page-106-1"></span>**Figure 6.15: BSW Local Data**

<span id="page-106-0"></span>**[TPS\_BSWMDT\_04128] BSW measurement data accessed via BSW Scheduler API** d BSW measurement data accessed via BSW Scheduler API It is also possible to

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

have local data allocated by the BSW Scheduler. This kind of data is declared by

«atpVariation,atpSplitable» +staticMemory 0..\*

«atpVariation,atpSplitable» +constantMemory

«atpVariation,atpSplitable»

• [BswInternalBehavior](#page-67-0).ArTypedPerInstanceMemory

• [BswInternalBehavior](#page-67-0).perInstanceParameter

c*[\(RS\\_BSWMD\\_00030,](#page-17-4) [RS\\_BSWMD\\_00062\)](#page-19-10)*

AtpStructureElement InternalBehavior

BswInternalBehavior

c*[\(RS\\_BSWMD\\_00030,](#page-17-4) [RS\\_BSWMD\\_00062\)](#page-19-10)*

107 of 346

data are declared by:

BswPerInstanceMemoryPolicy

«atpVariation,atpSplitable»

+bswPerInstanceMemoryPolicy 0..\*

BswApiOptions + enableTakeAddress :Boolean [0..1]

BswInternalBehavior

+arTypedPerInstanceMemory

<span id="page-107-1"></span>**Figure 6.16: BSW Measurement Data**

These data use the type system of [AutosarDataPrototype](#page-278-2)s which is explained in

signal like parameter and characteristic value communication patterns and parameter

0..1 aggr Specifies initial value(s) of the

ParameterDataPrototype

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* A parameter element used for parameter interface and internal behavior, supporting

*Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-278-2) [DataPrototype,](#page-284-1)

<span id="page-107-0"></span>**Table 6.43: ParameterDataPrototype**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means

— AUTOSAR CONFIDENTIAL —

that most likely a VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies might lead to a situation where the memory

In particular, the value of a VariableDataPrototype is likely to change as the ECU on

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-278-2) [DataPrototype,](#page-284-1)

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

AutosarDataPrototype VariableDataPrototype

«atpVariation,atpSplitable»

+arTypedPerInstanceMemory 0..\*

more detail in [\[6\]](#page-9-5):

*Class* **ParameterDataPrototype**

initValue ValueSpecificati on

108 of 346

*Class* **VariableDataPrototype**

and characteristic value definition.

*Attribute Type Mul. Kind Note*

allocation can be avoided.

which it is used executes.

*Attribute Type Mul. Kind Note*

1

AtpStructureElement InternalBehavior

0..1 aggr Specifies initial value(s) of the

**Table 6.44: VariableDataPrototype**

BSW modules which implement a [ServiceSwComponentType](#page-309-0), [EcuAbstraction-](#page-285-0)[SwComponentType](#page-285-0) or [ComplexDeviceDriverSwComponentType](#page-283-0) require several mappings between their SWC description and BSWM description in order to generate

**[TPS\_BSWMDT\_04074] Synchronization of mode switches or triggers** d A BSW module which communicates via the RTE is able to provide triggers and mode switches within the basic software and toward SWCs above the RTE as well (for example a BSW module implementing an [EcuAbstractionSwComponentType](#page-285-0)). It may happen, that a module wants to issue a mode switch or a trigger to both BSW and to SWCs "above the RTE" , i.e. a call via the BSW Scheduler API shall result in the same trigger resp. mode switch as a call via the RTE port-API (details are specified in [\[13\]](#page-9-12)). In this case the [Trigger](#page-47-2) resp. [ModeDeclarationGroupPrototype](#page-43-0) provided within the BSW must be mapped to the [Trigger](#page-47-2) resp. [ModeDeclarationGroupPrototype](#page-43-0) provided by the port interface. This information is an input to configure the RTE accord-

Another use case is the specification of a [RunnableEntity](#page-304-0) in a BSW module in order

**[TPS\_BSWMDT\_04075] [RunnableEntity](#page-304-0) in BSW for RTE access** d In this case, a [BswModuleEntity](#page-73-0) should be specified in addition to allow for the BSW specific descriptions and the two elements have to be associated. This is e.g. required, if the

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

RTE needs to find out whether a [RunnableEntity](#page-304-0) runs in interrupt context. c*()*

VariableDataPrototype

*Attribute Type Mul. Kind Note*

ingly. c*[\(RS\\_BSWMD\\_00055,](#page-19-0) [RS\\_BSWMD\\_00058\)](#page-19-1)*

<span id="page-108-3"></span>to allow calls to or from the RTE via ports:

109 of 346

<span id="page-108-0"></span>**6.11 Synchronization with a Corresponding SWC**

<span id="page-108-2"></span>initValue ValueSpecificati on

the RTE resp. the BSW Scheduler.

<span id="page-108-1"></span>One use case is as follows:

ARElement AtpStructureElement SwcBswMapping

+swcBehavior 1

+swcBswMapping 0..1

ARElement Implementation

AUTOSAR CP Release 4.3.1

SwComponentType

AtomicSwComponentType

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

> AtpStructureElement Identifiable

+trigger 1..\*

PortInterface TriggerInterface

PortInterface ModeSwitchInterface

Port interfaces of this AtomicSwComponentType

Trigger

0..\* +releasedTrigger

AtpPrototype

0..\*

+providedModeGroup

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+modeGroup 1

ModeDeclarationGroupPrototype

0..\*

+bswModeGroup 1

ExecutableEntity BswModuleEntity

«atpVariation»

+accessedModeGroup

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

«atpSplitable» +internalBehavior

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

«atpVariation,atpSplitable»

SwcBswSynchronizedModeGroupPrototype

+bswTrigger 1

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+swcTrigger 1

«instanceRef»

**Figure 6.17: Mapping between an SWC and a BSW module.**

— AUTOSAR CONFIDENTIAL —

«instanceRef»

1

+swcModeGroup

+bswEntity 1

0..\*

SwcBswSynchronizedTrigger

AtpStructureElement ExecutableEntity

SwcBswRunnableMapping

InternalBehavior SwcInternalBehavior

> InternalBehavior BswInternalBehavior

0..1

«atpVariation,atpSplitable» +entity 0..\*

0..\*

+internalBehavior

RunnableEntity

+swcRunnable 1

+runnable 0..\*

«atpVariation,atpSplitable»

0..\*

+bswBehavior

1

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

«atpVariation» +runnableMapping

> «atpVariation» Tags: vh.latestBindingTime = preCompileTime

«atpVariation» +synchronizedTrigger

110 of 346

«atpVariation»

0..\*

+synchronizedModeGroup

*Class* **SwcBswMapping**

<span id="page-110-2"></span>bswBehavi

<span id="page-110-5"></span>runnableM apping

swcBehavi

<span id="page-110-6"></span>synchroniz edModeGr oup

<span id="page-110-7"></span>synchroniz edTrigger

or

or

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

**Tags:** atp.recommendedPackage=SwcBswMappings

RTE and the BSW scheduling mechanisms.

*Attribute Type Mul. Kind Note*

[BswInternalBeh](#page-67-0)

[SwcBswRunnab](#page-110-0) [leMapping](#page-110-0)

[SwcInternalBeh](#page-319-0)

[SwcBswSynchr](#page-111-1) [onizedModeGro](#page-111-1) [upPrototype](#page-111-1)

[SwcBswSynchr](#page-111-2) [onizedTrigger](#page-111-2)

*Class* **SwcBswRunnableMapping**

*Attribute Type Mul. Kind Note*

*Base* ARObject

<span id="page-110-3"></span>swcRunna

111 of 346

ble

<span id="page-110-4"></span>bswEntity [BswModuleEntit](#page-73-0) [y](#page-73-0)

[avior](#page-67-0)

[avior](#page-319-0)

*Note* Maps an SwcInternalBehavior to an BswInternalBehavior. This is required to

<span id="page-110-1"></span>coordinate the API generation and the scheduling for AUTOSAR Service

*Base* [ARElement,](#page-275-2) ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Collectable

Components, ECU Abstraction Components and Complex Driver Components by the

Element, [Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

runnables.

<span id="page-110-0"></span>**Table 6.45: SwcBswMapping**

*Note* Maps a BswModuleEntity to a RunnableEntity if it is implemented as part of a BSW module (in the case of an AUTOSAR Service, a Complex Driver or an ECU

[RunnableEntity](#page-304-0) 1 ref The mapped SWC runnable.

behavior, e.g. whether the bswEntity shall be running in interrupt context.

**Table 6.46: SwcBswRunnableMapping**

— AUTOSAR CONFIDENTIAL —

Abstraction). The mapping can be used by a tool to find relevant information on the

1 ref The mapped BswModuleEntity

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

1 ref The mapped BswInternalBehavior

\* aggr A mapping between a pair of SWC and BSW

\* aggr A pair of SWC and BSW mode group prototypes to be synchronized by the scheduler.

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

\* aggr A pair of SWC and BSW Triggers to be synchronized by the scheduler.

**Stereotypes:** atpVariation

1 ref The mapped SwcInternalBehavior.

*Class* **SwcBswSynchronizedModeGroupPrototype**

*Attribute Type Mul. Kind Note*

[ModeDeclaratio](#page-43-0) [nGroupPrototyp](#page-43-0)

[ModeDeclaratio](#page-43-0) [nGroupPrototyp](#page-43-0)

*Class* **SwcBswSynchronizedTrigger**

a BSW module or cluster.

*Attribute Type Mul. Kind Note*

<span id="page-111-4"></span>bswTrigger [Trigger](#page-47-2) 1 ref The BSW Trigger.

*Base* ARObject

[e](#page-43-0)

[e](#page-43-0)

*Base* ARObject

The rule is:

- the [shortName](#page-303-0)s of the

- [BswModuleEntry](#page-34-1) referenced by the - [BswModuleEntity](#page-73-0) mapped in the - [SwcBswRunnableMapping](#page-110-0) to the - [RunnableEntity](#page-304-0) referenced by the

- [PortPrototype](#page-301-0) in question.

guments as well.

112 of 346

bswMode Group

swcModeG roup

provided by a BSW module or cluster.

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

*Note* Synchronizes a mode group provided by a component via a port with a mode group

**Table 6.47: SwcBswSynchronizedModeGroupPrototype**

*Note* Synchronizes a Trigger provided by a component via a port with a Trigger provided by

<span id="page-111-3"></span>swcTrigger [Trigger](#page-47-2) 1 iref The SWC Trigger provided by a particular port.

**Table 6.48: SwcBswSynchronizedTrigger**

<span id="page-111-0"></span>**[TPS\_BSWMDT\_04028] Determination of argument names for BSW functions called via ports** d In the case of functions calls via ports over the RTE, the RTE API generator shall determine the name of function arguments (for declaration purposes

This rule applies to [PortDefinedArgumentValue](#page-301-2) and "ordinary" port operation ar-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

only) from the signature of the [BswModuleEntry](#page-34-1) referred via the mapping.

The name of the function arguments shall be taken (in the given order) from

- [SwServiceArg](#page-39-2)s (according to the given order) defined in the

- [OperationInvokedEvent](#page-300-0) that in turn references the

- [ClientServerOperation](#page-283-2) that belongs to the - [ClientServerInterface](#page-282-1) that types the

<span id="page-111-1"></span>1 ref The BSW mode group prototype.

<span id="page-111-2"></span>particular port.

1 iref The SWC mode group prototype provided by a

BswModuleEntity

+bswEntity 1

BswModuleEntry

+implementedEntry 1

SwServiceArg

«atpVariation» +argument 0..\* {ordered}

BSWM Description

If a [SwcBswRunnableMapping](#page-110-0) exists, the above rule supersedes the definition of any argument identifiers by the attribute(s) [RunnableEn-](#page-304-0)

The meta-model elements involved in this rule are shown in the following diagram.

RunnableEntity

+startOnEvent 0..1

+swcRunnable 1

RTEEvent

OperationInvokedEvent

«instanceRef» +operation 1

ArgumentDataPrototype

+argument \* {ordered} «atpVariation»

SWC Description

**Figure 6.18: Mapping of function arguments between an SWC and a BSW module.**

All mappings for one component/module are aggregated in [SwcBswMapping](#page-110-1) which belongs to the CommonStructure of the meta-model. The mapping is considered as an add-on to the internal behavior (because it is mainly required to set up the RTE) but can be specified as a separate artifact which can be referred by the [Implementation](#page-126-0)

**[TPS\_BSWMDT\_04138] Determination of the [BswModuleEntry](#page-34-1) symbol** d The symbol of the [BswModuleEntry](#page-34-1) is composed as following:

<bsnp> the [BswModuleDescription](#page-29-2) shortName if no [BswSchedulerNamePre](#page-89-3)[fix](#page-89-3) is defined or the value of the symbol attribute of the [BswSchedulerNamePrefix](#page-89-3)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-112-0"></span>of the module. Therefore [SwcBswMapping](#page-110-1) is derived from [ARElement](#page-275-2).

of the [BswModuleEntity](#page-73-0) if a [BswSchedulerNamePrefix](#page-89-3) is defined,

ClientServerOperation

1..\* +operation «atpVariation»

SwcBswRunnableMapping

[tity](#page-304-0).runnableEntityArgument. c*[\(RS\\_BSWMD\\_00039\)](#page-17-2)*

{redefines atpType}

PortDefinedArgumentValue

<bsnp>[\_<vi>\_<ai>]\_<name> where:

<vi> is the [vendorId](#page-127-3) of the BSW module,

113 of 346

<ai> is the [vendorApiInfix](#page-120-2) of the BSW module,

+portArgValue 0..\* {ordered}

PortAPIOption

PortPrototype

+port 1

PPortPrototype

«isOfType»

AbstractProvidedPortPrototype

PortInterface

+providedInterface 1

ClientServerInterface

<name> is the substring after "<bsnp>\_" of the [BswModuleEntry](#page-34-1) [shortName](#page-303-0) re-

However if <bsnp>\_ is not the prefix of the related [BswModuleEntry](#page-34-1) [shortName](#page-303-0)

This synchronization mechanism between software components and BSW modules is

**[constr\_4039] Semantics of [SwcBswMapping](#page-110-1)** d An [SwcBswMapping](#page-110-1) is only valid, if the referred [SwcInternalBehavior](#page-319-0) is aggregated by a [ServiceSwComponent-](#page-309-0)[Type](#page-309-0), [EcuAbstractionSwComponentType](#page-285-0) or [ComplexDeviceDriverSwCompo-](#page-283-0)

<span id="page-113-2"></span>**[constr\_4084] Consistency of references of [InternalBehavior](#page-66-0)** d The [SwcIn](#page-319-0)[ternalBehavior](#page-319-0) referenced by [SwcBswMapping](#page-110-1).SwcBehavior in the [SwcB](#page-110-1)[swMapping](#page-110-1) determined by [SwcImplementation](#page-318-0).[swcBswMapping](#page-127-4) shall be identical to the [SwcInternalBehavior](#page-319-0) referenced by [SwcImplementation](#page-318-0).[behavior](#page-318-1). c*()*

<span id="page-113-3"></span>**[constr\_4085] Consistency of references of [InternalBehavior](#page-66-0)** d The [BswIn](#page-67-0)[ternalBehavior](#page-67-0) referenced by [SwcBswMapping](#page-110-1).[bswBehavior](#page-110-2) in the [SwcB](#page-110-1)[swMapping](#page-110-1) determined by [BswImplementation](#page-119-0).[swcBswMapping](#page-127-4) shall be identical to the [BswInternalBehavior](#page-67-0) referenced by [BswImplementation](#page-119-0).[behavior](#page-119-1). c*()*

**[constr\_4071] Synchronized runnables and schedulable entities must be consistent** d In the case that a [RunnableEntity](#page-304-0) is mapped to a [BswSchedulableEntity](#page-78-2) the RTE Generator may emit an Entry Point Prototype for the [RunnableEntity](#page-304-0) as well as an Entry Point Prototype for the [BswSchedulableEntity](#page-78-2) (depending on the specified events for SWC resp. BSW). The [SwcBswRunnableMapping](#page-110-0) instance controlling this case is only valid if several attributes of the mapped [RunnableEntity](#page-304-0) and [BswSchedulableEntity](#page-78-2) are consistent, especially all of the following constraints

• [swcRunnable](#page-110-3).[symbol](#page-308-2) must be identical to the symbol of [bswEntity](#page-110-4) as de-

• [swcRunnable](#page-110-3).[minimumStartInterval](#page-73-2) must be identical to [bswEn-](#page-110-4)

• [swcRunnable](#page-110-3).[canBeInvokedConcurrently](#page-305-3) must be identical to [bswEn-](#page-110-4)

• [swcRunnable](#page-110-3).[swAddrMethod](#page-73-3) must either be empty or must have identical attributes as the SwAddrmethod defined via [bswEntity](#page-110-4).[swAddrMethod](#page-73-3). This is required to ensure a unique configuration for the memory segment of the under-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

apply to the attributes of the given instance of [SwcBswRunnableMapping](#page-110-0):

then <name> is identical to [BswModuleEntry](#page-34-1).[shortName](#page-303-0).

Please note also the SWS\_RTE for further details. c*()*

<span id="page-113-0"></span>limited to the relevant parts of the basic software:

ferred as [implementedEntry](#page-74-5).

[nentType](#page-283-0). c*()*

<span id="page-113-1"></span>Further constraints are:

fined in [\[TPS\\_BSWMDT\\_04138\]](#page-112-0).

[tity](#page-110-4).[minimumStartInterval](#page-73-2).

lying code entity.

114 of 346

[tity](#page-110-4).[implementedEntry](#page-74-5).[isReentrant](#page-35-1).

• [swcRunnable](#page-110-3).[activationReason](#page-72-3) and [bswEntity](#page-110-4).[activationReason](#page-72-3) must have identical [shortName](#page-303-0) if they define the same [bitPosition](#page-288-2) and must

<span id="page-114-2"></span>**[constr\_4040] Synchronized mode groups must have same type** d [SwcBswSyn](#page-111-1)[chronizedModeGroupPrototype](#page-111-1) can only refer to equally typed [ModeDeclara](#page-43-0)[tionGroupPrototype](#page-43-0)s, i.e. which have identical [ModeDeclarationGroup](#page-44-0)s. c*()*

<span id="page-114-3"></span>**[constr\_4041] Synchronized mode groups must have same context** d The mapping defined by [SwcBswSynchronizedModeGroupPrototype](#page-111-1) implies that the component providing the one mode group prototype is also mapped to the module which provides the other mode group prototype by means of synchronizing their respective

<span id="page-114-4"></span>**[constr\_4042] Synchronized triggers must have same context** d The mapping defined by [SwcBswSynchronizedTrigger](#page-111-2) implies that the component providing the one trigger is also mapped to the module which provides the other trigger by means of

<span id="page-114-6"></span>**[constr\_4064] Synchronized triggers must implement same policy** d The mapping defined by [SwcBswSynchronizedTrigger](#page-111-2) is only valid if the attribute [SwcB](#page-111-2)[swSynchronizedTrigger](#page-111-2).[swcTrigger](#page-111-3).[swImplPolicy](#page-47-3) has the same value as the

The next constraint is to avoid conflicts in generated header files for the same reason

<span id="page-114-5"></span>**[constr\_4058] Different mode groups in mapped BSWM and SWC must have different names** d If an [SwcInternalBehavior](#page-319-0) is mapped to a [BswInternalBehav](#page-67-0)[ior](#page-67-0) the corresponding SWC and BSW module descriptions may not refer to different [ModeDeclarationGroup](#page-44-0)s having the same [shortName](#page-303-0) but different elements. This holds especially if these mode groups are not synchronized but used independently. c

There a valid use cases in which parts of a given BSW module are executed on different partitions related to different processor cores[5](#page-114-1) within one ECU (see [\[RS\\_BSWMD\\_00068\]](#page-20-5) and [\[16\]](#page-9-15)). This includes the case, that on a given ECU different services of the same module run within different partitions and also the case, that on the same ECU the same service is available within different partitions.

In a BSWMD there is no strict information on the association of software entities to partitions or processor cores. This information is added later in the ECU configuration

<span id="page-114-1"></span><sup>5</sup>AUTOSAR currently supports at most one BSW partition per core. However, the rules outlined here

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

attribute [SwcBswSynchronizedTrigger](#page-111-2).[bswTrigger](#page-111-4).[swImplPolicy](#page-47-3). c*()*

synchronizing their respective behaviors in [SwcBswMapping](#page-110-1). c*()*

as constraint [\[constr\\_4059\]](#page-46-2) does within one module (see [5.2\)](#page-42-0):

<span id="page-114-0"></span>**6.12 BSW Behavior Distributed over Partitions**

have identical [bitPosition](#page-288-2) if they define the same [shortName](#page-303-0)

Please note also the SWS\_RTE for further details. c*()*

behaviors in [SwcBswMapping](#page-110-1). c*()*

are independent on this restriction.

115 of 346

*()*

phase through the mapping of [BswEvent](#page-90-0)s to OS tasks which in turn are mapped to OsApplications which are assigned to a partition and/or processor core (see [\[18\]](#page-10-0)). The [BswModuleEntity](#page-73-0)-s that are driven by these [BswEvent](#page-90-0)s are then indirectly

Note that under certain circumstances (e.g. no memory protection, reentrancy) it is possible to use [BswModuleEntity](#page-73-0)-s and [BswOperationInvokedEvent](#page-98-1)s that are not mapped to tasks but still can be accessed from several partitions (see [\[16\]](#page-9-15) for

Likewise, the information whether a service is potentially called across partition boundaries is added via ECU configuration of the BSW Scheduler (in case of BSW communication) or via port connectors created at ECU configuration time (in case of AUTOSAR

Nonetheless the [BswInternalBehavior](#page-67-0) must be prepared for such a configuration because pieces of a module's code that potentially will run in different partitions and shall be explicitly mapped to different tasks must be driven by separate [BswEvent](#page-90-0)s. In addition, it is useful to distinguish the communication behavior of a [BswModuleEntity](#page-73-0) per partition, for example if it sends out data when running on one processor core and receives them when running on another core. Such information may be needed for the fine grained configuration of the RTE and IOC as well as for documentation, timing and

<span id="page-115-0"></span>**[TPS\_BSWMDT\_04108] [BswInternalBehavior](#page-67-0) containing [BswModuleEntity](#page-73-0)s executed on different partitions** d If a module is designed to let the same code entities (after proper ECU configuration) run in different partitions, each code entity shall be described by only one [BswModuleEntity](#page-73-0). In other words, for a given code

Furthermore, in case the behavior per partition shall be distinguished, the following

cess as part of the configuration of the "virtual" module EcuC, see [\[11\]](#page-9-10).

• Each potential partition context in which some of the contained [BswModuleEn](#page-73-0)[tity](#page-73-0)-s are able to run shall be modeled by an aggregation of an instance of meta-class [BswDistinguishedPartition](#page-117-0), see figure [6.19.](#page-116-1) Note that this is an abstract notation and the concrete partition must be defined later in the pro-

• The [BswEvent](#page-90-0)s starting the [BswModuleEntity](#page-73-0)s of this [BswInternalBehav](#page-67-0)[ior](#page-67-0) must be separate per potential partition and - in case there are limitations shall indicate by the reference [BswEvent](#page-90-0).[contextLimitation](#page-91-7) to which parti-

<span id="page-115-1"></span><sup>6</sup>The code has the possibility to retrieve information on which processor core it is running - see [\[16\]](#page-9-15)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

mapped to partitions and cores.

details).

Services).

call tree analysis.[6](#page-115-1)

In particular, the following rules can be stated:

tion they are allowed to be mapped.

and/or by which event it was started, see [6.8.](#page-100-0)

116 of 346

there shall be no separate [BswModuleEntity](#page-73-0)-s per partition.

elements shall be provided in the module's [BswInternalBehavior](#page-67-0):

• The [BswModuleCallPoint](#page-80-2)s of this [BswInternalBehavior](#page-67-0) shall - in case there are limitations - indicate by the reference [BswModuleCallPoint](#page-80-2).[con-](#page-80-4)

• The [BswVariableAccess](#page-84-3) elements of this [BswInternalBehavior](#page-67-0) shall in case there are limitations - indicate by the reference [BswVariableAc-](#page-84-3)

Note that no [BswOperationInvokedEvent](#page-98-1) and no [BswModuleClientServerEn](#page-55-2)[try](#page-55-2) are needed for a function that is provided only for callers within one partition.

Furthermore, this rule is not applicable for [BswCalledEntity](#page-77-1)-s that shall always run

<span id="page-116-0"></span>**[TPS\_BSWMDT\_04109] [BswInternalBehavior](#page-67-0) for the same AUTOSAR Service provided on different partitions** d If a module is designed to implement an AUTOSAR Service - represented as a particular [ServiceSwComponentType](#page-309-0) - which shall run (after proper ECU configuration) by the same code on several different BSW partitions in explicitly mapped tasks, then it is enough to define for each [RunnableEntity](#page-304-0) one [SwcBswRunnableMapping](#page-110-0) and one mapped [BswModuleEntity](#page-73-0). However, the

This rule does not apply for those [RTEEvent](#page-302-0)s and their corresponding [RunnableEn-](#page-304-0)

Rule [\[TPS\\_BSWMDT\\_04108\]](#page-115-0) applies in addition, if the behavior of the involved [BswModuleEntity](#page-73-0)-s shall be distinguished per partition. c*[\(RS\\_BSWMD\\_00068\)](#page-20-5)*

BswInternalBehavior

BswEvent

«atpVariation,atpSplitable» +event 0..\*

BswModuleCallPoint

BswVariableAccess

**Figure 6.19: Usage of [BswDistinguishedPartition](#page-117-0).**

— AUTOSAR CONFIDENTIAL —

AbstractEvent

Referrable

Referrable

+contextLimitation

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+contextLimitation

+contextLimitation

0..\*

0..\*

0..\*

+distinguishedPartition 0..\*

[cess](#page-84-3).[contextLimitation](#page-84-6) in which partitions they are accessed.

[textLimitation](#page-80-4) in which partitions they are used.

in the task context of the caller. c*[\(RS\\_BSWMD\\_00068\)](#page-20-5)*

ExecutableEntity BswModuleEntity

117 of 346

«atpVariation,atpSplitable» +entity 0..\*

> +startsOnEvent 1

> > «atpVariation» +dataReceivePoint

«atpVariation»

<span id="page-116-1"></span>«atpVariation» +dataSendPoint 0..\*

0..\*

+callPoint 0..\*

necessary [RTEEvent](#page-302-0)s must be different for each potential partition.

[tity](#page-304-0)-s and [BswModuleEntity](#page-73-0)-s which shall not be mapped to tasks.

AUTOSAR CP Release 4.3.1

InternalBehavior

Referrable

BswDistinguishedPartition

«atpVariation,atpSplitable»

*Class* **BswDistinguishedPartition**

*Base* ARObject, [Referrable](#page-303-1)

118 of 346

*Attribute Type Mul. Kind Note* – – – – –

referred [BswDistinguishedPartition](#page-117-0). c*()*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* Each instance of this meta-class represents an abstract partition in which context the

**Table 6.49: BswDistinguishedPartition**

<span id="page-117-1"></span>**[constr\_4083] [BswDistinguishedPartition](#page-117-0) shall be used only in the context of a particular [BswInternalBehavior](#page-67-0)** d All instances of [BswEvent](#page-90-0), [BswModule-](#page-80-2)[CallPoint](#page-80-2) and [BswVariableAccess](#page-84-3) which refer to a [BswDistinguishedPar](#page-117-0)[tition](#page-117-0) shall belong to the same [BswInternalBehavior](#page-67-0) that also aggregates the

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The intended use case is to distinguish between several partitions in order to implement different behavior per partition, for example to behave either as a master

<span id="page-117-0"></span>code of the enclosing BswModuleBehavior can be executed.

or satellite in a multicore ECU with shared BSW code.

The template elements to be used by the developer in order to document the actual implementation of a BSW module or cluster are very similar to what is needed for the same purpose in the case of SWCs. Therefore it is based on the CommonStructure part or the meta-model. This includes also the documentation of resource consumption. The generic classes of the meta-model used to document implementation and resource consumption are described in chapter [8](#page-124-0) and chapter [9](#page-135-0) in this document.

There are however some special features in describing the implementation of BSW. This is the purpose of the meta-class [BswImplementation](#page-119-0) (see Figure [7.1](#page-118-2) and the

> +hwElement \*

> > +behavior 1

+vendorSpecificModuleDef

+preconfiguredConfiguration

<span id="page-118-2"></span>+recommendedConfiguration

**Figure 7.1: Overview of class BswImplementation**

— AUTOSAR CONFIDENTIAL —

0..\*

0..\*

0..\*

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-118-0"></span>**7 BSW Implementation**

BswImplementation + arReleaseVersion :RevisionLabelString + vendorApiInfix :Identifier [0..1]

Implementation::Implementation

+ programmingLanguage :ProgramminglanguageEnum + swVersion :RevisionLabelString + usedCodeGenerator :String [0..1] + vendorId :PositiveInteger

ARElement

+moduleDescription

0..1

<span id="page-118-1"></span>**7.1 Overview**

following class table).

119 of 346

AUTOSAR CP Release 4.3.1

InternalBehavior

ARElement HwDescriptionEntity

ARElement

ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

BswBehavior::BswInternalBehavior

EcuResourceTemplate::HwElement

ECUCDescriptionTemplate:: EcucModuleConfigurationValues + ecucDefEdition :RevisionLabelString + implementationConfigVariant :EcucConfigurationVariantEnum

ECUCParameterDefTemplate::EcucModuleDef

+definition 1

+refinedModuleDef 0..1

«atpUriDef»

*Class* **BswImplementation**

<span id="page-119-2"></span>arRelease Version

<span id="page-119-3"></span>preconfigur edConfigur ation

<span id="page-119-4"></span>recommen dedConfig uration

120 of 346

*Attribute Type Mul. Kind Note*

RevisionLabelSt

[EcucModuleCo](#page-286-0) [nfigurationValue](#page-286-0)

[EcucModuleCo](#page-286-0) [nfigurationValue](#page-286-0)

ring

<span id="page-119-1"></span>behavior [BswInternalBeh](#page-67-0) [avior](#page-67-0)

[s](#page-286-0)

[s](#page-286-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation *Note* Contains the implementation specific information in addition to the generic

**Tags:** atp.recommendedPackage=BswImplementations *Base* [ARElement,](#page-275-2) ARObject, CollectableElement, [Identifiable,](#page-292-0) [Implementation,](#page-126-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

different BswImplementations referring to the same BswBehavior.

<span id="page-119-0"></span>specification (BswModuleDescription and BswBehavior). It is possible to have several

1 attr Version of the AUTOSAR Release on which this

defined by AUTOSAR.

1 ref The behavior of this implementation.

BswBehavior

\* ref Reference to the set of preconfigured (i.e. fixed)

several modules, more than one

implementation is based. The numbering contains three levels (major, minor, revision) which are

This relation is made as an association because • it follows the pattern of the SWCT

configuration values for this BswImplementation.

If the BswImplementation represents a cluster of

EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at

configuration values for this module or module

most one such element can be referred.

**Tags:** xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

cluster.

— AUTOSAR CONFIDENTIAL —

• since ARElement cannot be splitted, but we want supply the implementation later, the BswImplementation is not aggregated in

several times on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a vendor specific name. This parameter is used to specify the vendor specific name. In total, the implementation

specific API name is generated as follows:

<vendorApiInfix>\_<API name from SWS>.

implementer is 123 and the implementer chose a

This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for

• the vendor specific EcucModuleDef used in this BswImplementation if it represents a

BswImplementation if it represents a cluster

• several EcucModuleDefs used in this

• one or no EcucModuleDefs used in this BswImplementation if it represents a library

**Tags:** xml.roleWrapperElement=true

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

E.g. assuming that the vendorId of the

modules with upper multiplicity =1.

See also SWS\_BSW\_00102.

single module

of modules

**Table 7.1: BswImplementation**

<span id="page-120-0"></span>**[TPS\_BSWMDT\_04030] [BswImplementation](#page-119-0).[arReleaseVersion](#page-119-2)** d The inclusion of the AUTOSAR version information [arReleaseVersion](#page-119-2) is specific for AUTOSAR BSW and specified per instance of [BswImplementation](#page-119-0). c

**[TPS\_BSWMDT\_04031] Instances of [BswImplementation](#page-119-0)** d Note that in case a BSW module is used in multiple implementations on the same ECU (which means, that the code has to be there multiple times with the exception of shared libraries), for each module implementation there has to be a separate instance of [BswIm](#page-119-0)[plementation](#page-119-0). This allows to define name expansions required for global symbols via the attribute [vendorApiInfix](#page-120-2). c*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00025,](#page-17-3)*

— AUTOSAR CONFIDENTIAL —

vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS will translate to

<ModuleName>\_<vendorId>\_

Can\_123\_v11r456\_Write.

Identifier 0..1 attr In driver modules which can be instantiated

*Attribute Type Mul. Kind Note*

[EcucModuleDef](#page-287-0) \* ref Reference to

<span id="page-120-1"></span>*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00025,](#page-17-3) [RS\\_BSWMD\\_00043\)](#page-18-9)*

<span id="page-120-2"></span>vendorApiI

<span id="page-120-3"></span>vendorSpe cificModule

*[RS\\_BSWMD\\_00043\)](#page-18-9)*

121 of 346

Def

nfix

The mechanism of [vendorApiInfix](#page-120-2)es can be seen as a special method of resolving

The notation "Wayx" in Figure [7.2](#page-121-1) and Figure [7.3](#page-121-2) describes that a different HW mechanism (e.g. register set) can be used to achieve the same functionality (e.g. calculation

Use-case for [vendorApiInfix](#page-120-2)es would be that the microcontroller on chip and an off chip device provide the same functionality like e.g. CanDriver capabilities. Here the

<span id="page-121-1"></span>**Figure 7.2: Example of a use case for [vendorApiInfix](#page-120-2)**

Non use-case for vendorApiInfixes would be that the microcontroller provides on chip for the calculation of a PWM different mechanisms for different channels. Here the

<span id="page-121-2"></span>**Figure 7.3: Example of a none use case for [vendorApiInfix](#page-120-2)**

With attribute debugInfo it is possible to specify information for the AUTOSAR BSW

**[TPS\_BSWMDT\_04032] [Implementation](#page-126-0).[hwElement](#page-126-1)** d The attribute [hwEle](#page-126-1)[ment](#page-126-1) allows to document special hardware dependencies of a BSW module or cluster in addition to what can be expressed by the generic attributes [Implementation](#page-126-0).processor and [Implementation](#page-126-0).[resourceConsumption](#page-127-5) c *[\(RS\\_BSWMD\\_00009,](#page-16-8) [RS\\_BSWMD\\_00026\)](#page-17-6)* (see also chapter [9\)](#page-135-0). The intended use case of this attribute is to document hardware dependencies of BSW modules or clus-

Finally it is possible to specify vendor specific configuration parameter definitions and predefined or recommended configuration parameter values within the scope of a BSW implementation and deliver them as part of a BSWMD. This is further explained in the

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

abstraction shall be done via the handled ChannelNumber of the PWM.

ters namely in the layers MCAL, ECU Abstraction or Complex Drivers.

name conflicts. This aspect is further explained in [\[4\]](#page-9-3) [TR\_METH\_03010].

abstraction shall be done via the [vendorApiInfix](#page-120-2)es.

of a PWM output).

<span id="page-121-0"></span>Debug Module.

next chapter.

122 of 346

<span id="page-122-0"></span>**7.2 Configuration Parameter Definitions and Values as Part of a**

<span id="page-122-1"></span>**[TPS\_BSWMDT\_04033] Reference to vendor specific configuration parameters** d Vendor specific configuration parameters are expressed by an association from [BswImplementation](#page-119-0) to [EcucModuleDef](#page-287-0). c*[\(RS\\_BSWMD\\_00007,](#page-16-9)*

**[TPS\_BSWMDT\_04034] Reference to predefined or recommended configuration values** d Predefined or recommended configuration parameter values are expressed by associations from [BswImplementation](#page-119-0) to [EcucModuleConfigurationVal-](#page-286-0)

The meta-classes [EcucModuleDef](#page-287-0) and [EcucModuleConfigurationValues](#page-286-0) are

Note that different implementations of the same [BswModuleDescription](#page-29-2) can have different predefined or recommended parameter values and different sets of vendor specific configuration parameters. Of course it is also possible that different implementations of the same module refer to the same configuration parameter definitions resp.

A [BswImplementation](#page-119-0) can either represent the implementation of a single module (or library) or the implementation of a cluster of modules. Therefore the following constraints hold for the multiplicities of the vendor specific configuration parameters and

**[constr\_4047] Multiplicity of vendor specific configuration parameters** d The association [BswImplementation](#page-119-0).[vendorSpecificModuleDef](#page-120-3) shall be implemented as reference to one or more instances of [EcucModuleDef](#page-287-0) if the underlying [BswModuleDescription](#page-29-2) has the [category](#page-293-0) BSW\_CLUSTER. In all other cases, it shall refer to exactly one instance of [EcucModuleDef](#page-287-0) (the one belonging to this mod-

<span id="page-122-5"></span>**[constr\_4048] Multiplicity of preconfigured values** d The association [BswImple](#page-119-0)[mentation](#page-119-0).[preconfiguredConfiguration](#page-119-3) shall be implemented as reference to zero or more different instances of [EcucModuleConfigurationValues](#page-286-0) if the underlying [BswModuleDescription](#page-29-2) has the [category](#page-293-0) BSW\_CLUSTER. In all other cases, it shall refer to at most one instance of [EcucModuleConfigurationValues](#page-286-0)

In order to specify the roles of predefined or recommended parameter values and distinguish them from the parameter value sets used finally in the ECU configuration, the following constraints hold for the enumeration attribute [EcucModuleConfigura](#page-286-0)[tionValues](#page-286-0).[implementationConfigVariant](#page-286-1) (see [\[11\]](#page-9-10) for definition and further

<span id="page-122-3"></span>**[constr\_4045] [implementationConfigVariant](#page-286-1) of preconfigured configuration** d An [EcucModuleConfigurationValues](#page-286-0) element with the [implementationCon](#page-286-1)[figVariant](#page-286-1) set to the value PreconfiguredConfiguration shall only be refer-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-122-2"></span>*[RS\\_BSWMD\\_00027,](#page-17-7) [RS\\_BSWMD\\_00035,](#page-17-8) [RS\\_BSWMD\\_00050\)](#page-18-10)*

specified in the ECU Configuration Specification document [\[11\]](#page-9-10).

[ues](#page-286-0). c*[\(RS\\_BSWMD\\_00007,](#page-16-9) [RS\\_BSWMD\\_00032,](#page-17-9) [RS\\_BSWMD\\_00033\)](#page-17-10)*

to the same predefined or recommended configuration parameter values.

**BSWMD**

<span id="page-122-4"></span>predefined configuration values:

(the one belonging to this module). c*()*

usage of this attribute in the ECU configuration):

ule). c*()*

123 of 346

enced in the role [preconfiguredConfiguration](#page-119-3) and no other value for [imple-](#page-286-1)

<span id="page-123-2"></span>**[constr\_4046] [implementationConfigVariant](#page-286-1) of recommended configuration** d An [EcucModuleConfigurationValues](#page-286-0) element with the [implementationCon](#page-286-1)[figVariant](#page-286-1) set to the value RecommendedConfiguration shall only be referenced in the role [recommendedConfiguration](#page-119-4) and no other value for [implemen-](#page-286-1)

**[TPS\_BSWMDT\_04035] Published parameter values** dSome AUTOSAR modules define so-called published parameters. A value of a published parameter cannot be set by the integrator, but has to be known. Thus the existence of published parameters always requires that their values have to be given as part of the [preconfiguredCon](#page-119-3)[figuration](#page-119-3). c*[\(RS\\_BSWMD\\_00024,](#page-16-10) [RS\\_BSWMD\\_00033,](#page-17-10) [RS\\_BSWMD\\_00043\)](#page-18-9)*

<span id="page-123-0"></span>**[TPS\_BSWMDT\_04036] Back-reference from [EcucModuleConfigurationVal](#page-286-0)[ues](#page-286-0)** d In addition the [EcucModuleConfigurationValues](#page-286-0) from the ECU Configuration Template can refer to the [BswImplementation](#page-119-0) for which it defines the configuration parameters. This relation is intended to be used by the integrator or tester to indicate for which [BswImplementation](#page-119-0) an actual ECU configuration has been set

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[mentationConfigVariant](#page-286-1) is allowed in this role. c*()*

<span id="page-123-1"></span>[tationConfigVariant](#page-286-1) is allowed in this role. c*()*

up. c*[\(RS\\_BSWMD\\_00001\)](#page-16-5)*

124 of 346

This chapter explains, how the implementation details of AUTOSAR Software Components and Basic Software can be described. While AUTOSAR contains various component types, only Atomic Software Components and Basic Software Modules possess an [Implementation](#page-126-0). In the meta model this means that [Implementation](#page-126-0) can be provided for [AtomicSwComponentType](#page-278-0) or its derived classes and [BswMod-](#page-29-2)

On the other hand, compositions simply structure and encapsulate their contained components in a hierarchical manner, without adding any implementation relevant behavior or functionality. So they cannot be implemented directly. Instead, the leaf components in such a composition tree which by definition are again atomic, are imple-

The [Implementation](#page-126-0) class shown in Figure [8.1](#page-125-0) serves the following main purposes:

• provide information about the resource consumption (chapter [9\)](#page-135-0)

• specify data to support measurement and calibration tools (chapter [10\)](#page-167-0)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-124-2"></span>**8.2 Implementation Description Overview**

• link to code (source code, object code) (chapter [8.5\)](#page-128-0)

• specify required and generated artifacts (chapter [8.6\)](#page-129-0)

• specify the compiler (chapter [8.7\)](#page-132-0)

• specify the linker (chapter [8.8\)](#page-133-0)

<span id="page-124-0"></span>**8 Implementation**

<span id="page-124-1"></span>**8.1 Introduction**

[uleDescription](#page-29-2) only.

mented.

125 of 346

Code

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

ResourceConsumption

DependencyOnArtifact

Compiler

Linker

McSupportData

BuildActionManifest

«atpVariation» Tags: vh.latestBindingTime = codeGenerationTime

+buildActionManifest

+swcBswMapping 0..1

+mcSupport 0..1

+linker \*

0..1

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«atpVariation»

<span id="page-125-0"></span>**Figure 8.1: Overview of implementation description**

As the figure shows, [Implementation](#page-126-0) is derived from [ARElement](#page-275-2), i.e. it may be shipped as a separate engineering artifact, e.g. independent of the description of

The following table lists all attributes shown in Figure [8.1,](#page-125-0) thereby explaining the meaning of the remaining simple assertions and requirements of class [Implementation](#page-126-0).

— AUTOSAR CONFIDENTIAL —

«atpSplitable»

+ name :String + options :String + vendor :String + version :String

+ name :String + options :String + vendor :String + version :String

ARElement

«enumeration» ProgramminglanguageEnum

«atpVariation»

«atpVariation»

«atpVariation»

+requiredGeneratorTool

+requiredArtifact 0..\*

+codeDescriptor 1..\*

+resourceConsumption «atpSplitable» 1

+generatedArtifact

0..\*

+hwElement \*

+compiler \*

0..\*

 c cpp java

Implementation + programmingLanguage :ProgramminglanguageEnum + swVersion :RevisionLabelString + usedCodeGenerator :String

+ vendorId :PositiveInteger

interfaces, ports and the component type.

126 of 346

[0..1]

AUTOSAR CP Release 4.3.1

Identifiable

Identifiable

Identifiable

Identifiable

ARElement HwDescriptionEntity HwElement

Identifiable

ARElement AtpStructureElement SwcBswMapping

> ARElement AtpBlueprint AtpBlueprintable

for the software delivered with this implementation.

**Tags:** vh.latestBindingTime=codeGenerationTime

<span id="page-126-0"></span>0..1 ref A manifest specifying the intended build actions

implementation has been released

\* aggr Relates to an artifact that will be generated during the integration of this Implementation by an associated generator tool. Note that this is an optional information since it might not always be in the scope of a single module or component to

**Tags:** vh.latestBindingTime=preCompileTime

belonging to this implementation. The aggregtion is «atpSplitable» because in case of an already exisiting BSW Implementation model, this description will be added later in the process,

**Stereotypes:** atpVariation

provide this information.

has been released.

**Stereotypes:** atpVariation

required for this implementation.

namely at code generation time.

1 attr Programming language the implementation was

\* aggr Specifies that this Implementation depends on the

implementation might cause different

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Stereotypes:** atpVariation

existance of another artifact (e.g. a library). This aggregation of DependencyOnArtifact is subject to variability with the purpose to support variability in the implementations. Different algorithms in the

dependencies, e.g. the number of used libraries.

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=mcSupport

created in.

— AUTOSAR CONFIDENTIAL —

[Code](#page-129-2) 1..\* aggr Specifies the provided implementation code.

*Class* **Implementation (abstract)**

[BuildActionMani](#page-133-3)

[DependencyOn](#page-130-1)

Programmingla nguageEnum

[DependencyOn](#page-130-1)

[Artifact](#page-130-1)

[Artifact](#page-130-1)

[fest](#page-133-3)

<span id="page-126-9"></span>buildAction Manifest

<span id="page-126-3"></span>codeDescri

<span id="page-126-5"></span>generated Artifact

<span id="page-126-6"></span>programmi ngLanguag

<span id="page-126-4"></span>requiredArt ifact

127 of 346

e

ptor

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

PackageableElement, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

*Note* Description of an implementation a single software component or module.

<span id="page-126-2"></span>compiler [Compiler](#page-132-2) \* aggr Specifies the compiler for which this

<span id="page-126-1"></span>hwElement [HwElement](#page-292-1) \* ref The hardware elements (e.g. the processor)

<span id="page-126-8"></span>mcSupport [McSupportData](#page-170-1) 0..1 aggr The measurement & calibration support data

<span id="page-126-7"></span>linker [Linker](#page-133-4) \* aggr Specifies the linker for which this implementation

*Base* [ARElement,](#page-275-2) ARObject, CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable,

\* aggr Relates this Implementation to a generator tool in

**Stereotypes:** atpVariation

1 aggr All static and dynamic resources for each

ResourceConsumption class.

1 attr Software version of this implementation. The

0..1 ref This allows a mapping between an SWC and a BSW behavior to be attached to an

AUTOSAR vendor list

patch), its values are vendor specific.

implementation description (for AUTOSAR Service, ECU Abstraction and Complex Driver Components). It is up to the methodology to define whether this reference has to be set for the

Swc- or BswImplementtion or for both.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

integration.

[String](#page-310-0) 0..1 attr Optional: code generator used.

<span id="page-127-3"></span>vendorId PositiveInteger 1 attr Vendor ID of this Implementation according to the

**Table 8.1: Implementation**

For some of the attributes mentioned below it is ambiguous whether they describe a requirement on the target environment or whether they are assertions made by the particular component implementation. The [Implementation](#page-126-0) description's [compiler](#page-126-2) attribute is an example for this: does it describe a requirement for source code to be compiled with the named compiler, or is this simply information which compiler was used in the process of creating an object file? The simple answer is: if possible, this is derived from the context. Otherwise the attribute needs to have proper documentation. For the [compiler](#page-126-2) example just mentioned, the situation is straightforward: for source code, the attribute describes a requirement, for object code it is documented

<span id="page-127-2"></span>**[TPS\_BSWMDT\_04039] Association of an [Implementation](#page-126-0) with a component or module** dProbably the most important information in [Implementation](#page-126-0) is which

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

information. The same needs to be applied to all attributes in this section.

<span id="page-127-1"></span>**8.4 Implementation of a Software Component**

order to generate additional artifacts during

**Tags:** vh.latestBindingTime=preCompileTime

numbering contains three levels (like major, minor,

implementation are described within the

*Attribute Type Mul. Kind Note*

[DependencyOn](#page-130-1)

[ResourceConsu](#page-136-0)

[SwcBswMappin](#page-110-1)

<span id="page-127-0"></span>**8.3 Assertions and Requirements**

[Artifact](#page-130-1)

[mption](#page-136-0)

<span id="page-127-6"></span>swVersion RevisionLabelSt ring

[g](#page-110-1)

<span id="page-127-8"></span>requiredGe neratorToo

<span id="page-127-5"></span>resourceC onsumptio

<span id="page-127-4"></span>swcBswMa pping

<span id="page-127-7"></span>usedCode Generator

128 of 346

l

n

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

«atpSplitable»

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+internalBehavior 0..\*

+behavior 1

Atomic Software Component or BSW Module is actually implemented. At first glance, this link seems to be missing in the overview in Figure [8.1.](#page-125-0) However, implementations are actually given for a particular component behavior, specified through the class [SwcInternalBehavior](#page-319-0) respectively [BswInternalBehavior](#page-67-0). The contents of such a behavior are not of interest here, but as Figure [8.2](#page-128-2) shows, it in turn is associated with a single [AtomicSwComponentType](#page-278-0) or [BswModuleDescription](#page-29-2). c

Implementation

SwcImplementation BswImplementation

AtpStructureElement InternalBehavior

SwcInternalBehavior BswInternalBehavior

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

<span id="page-128-2"></span>**Figure 8.2: An implementation is associated with a single software component or mod-**

When a component is released the descriptions are accompanied by actual implementation code. This code can come in different ways: Source code in C, C++ or Java,

<span id="page-128-1"></span>**[TPS\_BSWMDT\_04040] [Implementation](#page-126-0).[codeDescriptor](#page-126-3)** dFor each available form of component code a [Code](#page-129-2) element is used. For each [codeDescriptor](#page-126-3), all relevant artifacts are then referenced through the attribute artifactDescriptor (class [AutosarEngineeringObject](#page-131-0)) which in turn references to a catalog of available files

— AUTOSAR CONFIDENTIAL —

.

Figure [8.3](#page-129-3) shows how an [Implementation](#page-126-0) is linked to [Code](#page-129-2).

<span id="page-128-3"></span><sup>1</sup>Delivery of executable code is currently not supported by AUTOSAR.

SwComponentType

+internalBehavior 0..1

AtomicSwComponentType

«atpVariation,atpSplitable»

+behavior 1

ARElement

*[\(RS\\_BSWMD\\_00001\)](#page-16-5)*

**ule**

129 of 346

<span id="page-128-0"></span>**8.5 Linking to Code**

object code or even executable code[1](#page-128-3)

through a set of attributes as shown below. If for instance a component implementation is given as source code only, then the respective [Implementation](#page-126-0) would contain exactly one [codeDescriptor](#page-126-3), whose artifactDescriptor.[category](#page-293-0) attribute would denote the files to be source files. c*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00025\)](#page-17-3)*

Implementation

Code

+codeDescriptor 1..\*

+artifactDescriptor 1..\*

EngineeringObject

<span id="page-129-3"></span>**Figure 8.3: An [Implementation](#page-126-0) references the code artifacts through the [Code](#page-129-2) class**

*Note* A generic code descriptor. The type of the code (source or object) is defined via the

descriptor.

[ServiceNeeds](#page-221-0) \* ref The association callbackHeader describes in

**Table 8.2: Code**

An implementation can generally depend on other artifacts, e.g. files. Such files could

**[TPS\_BSWMDT\_04041] [DependencyOnArtifact](#page-130-1)** dThis is described by the class [DependencyOnArtifact](#page-130-1) which relates to meta-information via the class [Au-](#page-131-0)

— AUTOSAR CONFIDENTIAL —

configuration files.

AutosarEngineeringObject

+ category :NameToken + domain :NameToken [0..1] + revisionLabel :RevisionLabelString [0..\*]

+ shortLabel :NameToken

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

<span id="page-129-1"></span>for example be required header, configuration or library files.

*Attribute Type Mul. Kind Note*

[AutosarEnginee](#page-131-0) [ringObject](#page-131-0)

<span id="page-129-2"></span>category attribute of the associated engineering object.

*Class* **Code**

artifactDes criptor

<span id="page-129-4"></span>callbackHe ader

130 of 346

<span id="page-129-0"></span>**8.6 Dependencies**

ARElement

Identifiable

1..\* aggr Refers to the artifact belonging to this code

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

which header files the function declarations of callback functions are provided to a service module. With this information the service module can include the appropriate header files in its

[tosarEngineeringObject](#page-131-0) as shown in Figure [8.4.](#page-130-2) c*[\(RS\\_BSWMD\\_00034,](#page-17-11)*

**[TPS\_BSWMDT\_04042] Usage of [DependencyOnArtifact](#page-130-1)** dThe class [Depen](#page-130-1)[dencyOnArtifact](#page-130-1) can be aggregated by [Implementation](#page-126-0) in several different roles. By this it can also be used to specify that a certain generator tool is required

For libraries, like e.g. a math.lib, the desired version numbers can be specified via the attribute [revisionLabel](#page-132-3), therefore trying to ensure compatibility. Note that the specification of version numbers and other attributes is a meta-information about certain artifacts which must refer to a concrete catalog description. c*[\(RS\\_BSWMD\\_00034,](#page-17-11) [RS\\_BSWMD\\_00037,](#page-17-12) [RS\\_BSWMD\\_00044\)](#page-18-11)*This mechanism is described in more detail

AutosarEngineeringObject

<span id="page-130-2"></span>**Figure 8.4: Dependencies of an [Implementation](#page-126-0)**

<span id="page-130-3"></span>**Table 8.3: DependencyOnArtifact**

— AUTOSAR CONFIDENTIAL —

EngineeringObject

+ category :NameToken + domain :NameToken [0..1] + revisionLabel :RevisionLabelString [0..\*]

+ shortLabel :NameToken

<span id="page-130-1"></span>1 aggr The specified artifact needs to exist.

1..\* attr Specification for which process step(s) this dependency is required.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Identifiable

<span id="page-130-0"></span>*[RS\\_BSWMD\\_00037,](#page-17-12) [RS\\_BSWMD\\_00044\)](#page-18-11)*

in the AUTOSAR Methodology, see [\[4\]](#page-9-3).

*Class* **DependencyOnArtifact**

artifactDes criptor

131 of 346

to integrate a module and/or that a certain artifact is generated.

DependencyOnArtifact + usage :DependencyUsageEnum [1..\*]

«enumeration» DependencyUsageEnum codegeneration compile link build execute

*Attribute Type Mul. Kind Note*

[AutosarEnginee](#page-131-0) [ringObject](#page-131-0)

*Enumeration* **DependencyUsageEnum**

usage [DependencyUs](#page-130-3)

*Literal Description*

[ageEnum](#page-130-3)

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation *Note* Dependency on the existence of another artifact, e.g. a library. *Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation *Note* Enumeration describing the process steps a dependency is valid in.

+artifactDescriptor 1

build The object referred by the dependency is required during the build process.

codegeneration The object referred by the dependency is required during code generation

compile The object referred by the dependency is required during compilation.

execute The object referred by the dependency is required at execution time.

<span id="page-131-0"></span>**Table 8.4: DependencyUsageEnum**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Engineering

*Note* This denotes an engineering object being part of the process. It is a specialization of the abstract class EngineeringObject for usage within AUTOSAR.

<span id="page-131-1"></span>**Table 8.5: AutosarEngineeringObject**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Engineering

*Note* This class specifies an engineering object. Usually such an object is represented by a

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

file artifact. The properties of engineering object are such that the artifact can be

link The object referred by the dependency is required during linking.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=4

*Class* **AutosarEngineeringObject**

*Base* ARObject, [EngineeringObject](#page-131-1)

*Class* **EngineeringObject (abstract)**

Object

*Base* ARObject

132 of 346

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

found by querying an ASAM catalog file.

The engineering object is uniquely identified by domain+category+shortLabel+revisionLabel.

Object

the development cycle. Categories are such as

Further roles need to be defined via Methodology.

object is stored. This allows to indicate various

engineering objects. The domain may segregate companies, as well as automotive domains. Details need to be defined by the Methodology.

Attribute is optional to support a default domain.

Note that it is modeled as NameToken and not as

Identifier since in ASAM-CC it is also a

segments in the repository keeping the

• SWSRC for source code • SWOBJ for object code • SWHDR for a C-header file

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

\* attr This is a revision label denoting a particular version of the engineering object.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Attribute Type Mul. Kind Note*

<span id="page-132-3"></span>revisionLa

<span id="page-132-0"></span>**8.7 Compiler**

*Class* **Compiler**

133 of 346

compiler settings.

*Attribute Type Mul. Kind Note*

RevisionLabelSt

ring

bel

<span id="page-132-4"></span>category NameToken 1 attr This denotes the role of the engineering object in

domain NameToken 0..1 attr This denotes the domain in which the engineering

shortLabel NameToken 1 attr This is the short name of the engineering object.

**Table 8.6: EngineeringObject**

<span id="page-132-1"></span>**[TPS\_BSWMDT\_04043] [Compiler](#page-132-2)** dFor the specification of the used (or to be used)

*Note* Specifies the compiler attributes. In case of source code this specifies requirements

— AUTOSAR CONFIDENTIAL —

<span id="page-132-2"></span>how the compiler shall be invoked. In case of object code this documents the used

compiler the [Compiler](#page-132-2) element shall be used: c*[\(RS\\_BSWMD\\_00010\)](#page-16-11)*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

name [String](#page-310-0) 1 attr Compiler name (like gcc). options [String](#page-310-0) 1 attr Specifies the compiler options.

vendor [String](#page-310-0) 1 attr Vendor of compiler.

NameToken.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

name [String](#page-310-0) 1 attr Linker name.

vendor [String](#page-310-0) 1 attr Vendor of linker.

[Linker](#page-133-4) element shall be used: c*()*

<span id="page-133-1"></span>**8.9 Build Action Manifest**

*Class* **BuildActionManifest**

134 of 346

c*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00025\)](#page-17-3)*

xml.globalElement=false

*Attribute Type Mul. Kind Note*

<span id="page-133-0"></span>**8.8 Linker**

<span id="page-133-4"></span>*Class* **Linker**

version [String](#page-310-0) 1 attr Exact version of compiler executable.

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

options [String](#page-310-0) 1 attr Specifies the linker options.

version [String](#page-310-0) 1 attr Exact version of linker executable.

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest

<span id="page-133-3"></span>**Tags:** atp.recommendedPackage=BuildActionManifests

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, CollectableElement,

**Table 8.7: Compiler**

<span id="page-133-5"></span>**[TPS\_BSWMDT\_04044] [Linker](#page-133-4)** dFor the specification of the to be used linker the

**Table 8.8: Linker**

<span id="page-133-2"></span>**[TPS\_BSWMDT\_04085] [Implementation](#page-126-0) refers to a [BuildActionManifest](#page-133-3)** dAn [Implementation](#page-126-0) can optionally be linked to a [BuildActionManifest](#page-133-3) in order to specify the intended build actions for the software delivered with this implementation.

*Note* This meta-class represents the ability to specify a manifest for processing artifacts. An example use case is the processing of ECUC parameter values.

[Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

chain.

Time

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** atpVariation

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** vh.latestBindingTime=blueprintDerivation

buildAction BuildAction \* aggr This represents a particular action in the build

*Note* Specifies the linker attributes used to describe how the linker shall be invoked.

**Tags:** vh.latestBindingTime=blueprintDerivation

performed after all other actions in the manifest

\* aggr This represents a build action environment.

part of the dynamic action set.

the beginning of the process.

**Tags:** xml.sequenceOffset=-90

**Tags:** xml.sequenceOffset=-80

**Stereotypes:** atpVariation

Time

startAction BuildAction \* ref This specifies the list of actions to be performed at

**Table 8.9: BuildActionManifest**

**[TPS\_BSWMDT\_04086] Artifacts referred in [Implementation](#page-126-0) and/or [BuildAc](#page-133-3)[tionManifest](#page-133-3)** d It should be noted that the [Implementation](#page-126-0) instance as well as the [BuildActionManifest](#page-133-3) instance can aggregate descriptive elements derived from meta-class [EngineeringObject](#page-131-1) which eventually represent file artifacts to be used by the integrator. These two sets of artifacts may differ but are not necessarily exclusive, i.e. it shall be allowed to describe the same artifact under [Implementation](#page-126-0) and

Especially, the element [Implementation](#page-126-0).[codeDescriptor](#page-126-3) is mandatory, so this element cannot be omitted even if an equivalent [EngineeringObject](#page-131-1) describing the code file is part of the [BuildActionManifest](#page-133-3). c*[\(RS\\_BSWMD\\_00001,](#page-16-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-134-0"></span>The setup of such a manifest is further explained in [\[1\]](#page-9-0), see [TPS\_GST\_00294].

under [BuildActionManifest](#page-133-3) as well (of course not in contradiction).

BuildAction \* ref This denots an Action which is to be executed as

BuildAction \* ref This specifies the set of action which shall be

were performed.

*Attribute Type Mul. Kind Note*

BuildActionEnvir

onment

buildAction Environme

dynamicAc

tearDownA ction

*[RS\\_BSWMD\\_00025\)](#page-17-3)*

135 of 346

nt

tion

<span id="page-135-0"></span>**9 ResourceConsumption**

each [SwcImplementation](#page-318-0) or [BswImplementation](#page-119-0).

Resources can be divided into static and dynamic resources.

amount of data can be stored that is provided by the storage capacity.

<span id="page-135-1"></span>**9.1 Static and Dynamic Resources**

<span id="page-135-2"></span>**9.2 Resource consumption overview**

*[RS\\_BSWMD\\_00005\)](#page-16-12)*

136 of 346

AUTOSAR software needs to be mapped on ECUs at some point during the development. Application Software Components can be basically mapped to any ECU available within the car. The mapping freedom is limited by the *System Constraints* [\[7\]](#page-9-6) and the available resources on each ECU. BSW Modules are present in each ECU which provides the corresponding service. The [ResourceConsumption](#page-136-0) element provides information about the needed resources concerning memory and execution time for

**Static resources** can only be allocated by one entity and stay with this entity. If the required amount of resources is bigger than the available resources the mapping does not fit physically. ROM is an example of a spare resource where obviously only the

**Dynamic resources** are shared and therefore can be allocated dynamically to different control threads over time. Processing time is a good example, where different tasks are given the processor for some time. If some runnable entity uses more processing time than originally planned, it can lead to functional failure. Also some sections of RAM can be seen as dynamic resources (e.g. stack, heap which grow and shrink dynamically).

In Figure [9.1,](#page-136-1) the meta-model of the [ResourceConsumption](#page-136-0) description is depicted.

<span id="page-135-3"></span>**[TPS\_BSWMDT\_04045] [Implementation](#page-126-0).[resourceConsumption](#page-127-5)** dThe [Re](#page-136-0)[sourceConsumption](#page-136-0) is attached to an [Implementation](#page-126-0). For each [Implemen](#page-126-0)[tation](#page-126-0), there is one [ResourceConsumption](#page-136-0) description. c*[\(RS\\_BSWMD\\_00001,](#page-16-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Implementation

«atpSplitable»

ResourceConsumption

+resourceConsumption 1

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

Identifiable

ExecutionTime

+executionTime 0..\* «atpVariation,atpSplitable»

<span id="page-136-1"></span>**Figure 9.1: Resource consumption overview**

As depicted by Figure [9.1,](#page-136-1) all resources are described within the [ResourceConsump-](#page-136-0)

[ExecutionTime](#page-160-0) (chapter [9.5\)](#page-154-0) and [StackUsage](#page-150-0) (chapter [9.4.2\)](#page-149-2) are used to provide information on the implementation specific resource usage of the [ExecutableEntity](#page-72-1) defined in the [InternalBehavior](#page-66-0) of SW-Component respectively in the [BswInter-](#page-67-0)

[MemorySection](#page-142-0) (chapter [9.3.2\)](#page-138-2) documents the resources needed to load the object

<span id="page-136-0"></span>\* aggr Set of access count values

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[HeapUsage](#page-153-0) (chapter [9.4.3\)](#page-152-0) describes the dynamic memory usage of the software.

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Description of consumed resources by one implementation of a software.

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

Identifiable

A

StackUsage

+stackUsage 0..\* «atpVariation,atpSplitable»

Identifiable ExecutableEntity

+executableEntity

file containing the implementation on the ECU.

*Attribute Type Mul. Kind Note*

[AccessCountSe](#page-58-3)

[t](#page-58-3)

+executableEntity 0..1

+executableEntity

0..1

0..\*

[nalBehavior](#page-67-0) of BSW Module.

*Class* **ResourceConsumption**

[tion](#page-136-0) meta-class.

<span id="page-136-2"></span>accessCou ntSet

137 of 346

ARElement

AUTOSAR CP Release 4.3.1

Identifiable

«atpVariation,atpSplitable»

Identifiable HeapUsage

+heapUsage 0..\*

Identifiable MemorySection

+memorySection 0..\*

«atpVariation,atpSplitable»

this implementation. The aggregation of executionTime is subject to variability with the purpose to support the conditional existence of

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

runnable entity of this implementation. The aggregation of StackUsage is subject to variability with the purpose to support the conditional

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

\* aggr A prefix to be used for the memory section symbol

**Stereotypes:** atpVariation

existence of runnable entities.

[ExecutionTime](#page-160-0) \* aggr Collection of the execution time descriptions for

runnable entities.

Point.shortLabel

Point.shortLabel

Point.shortLabel

in the code.

[StackUsage](#page-150-0) \* aggr Collection of the stack memory usage for each

Point.shortLabel

**Table 9.1: ResourceConsumption**

— AUTOSAR CONFIDENTIAL —

[MemorySection](#page-142-0) \* aggr An abstract memory section required by this Implementation.

[HeapUsage](#page-153-0) \* aggr Collection of the heap memory allocated by this implementation.

*Attribute Type Mul. Kind Note*

<span id="page-137-1"></span>executionT

<span id="page-137-2"></span>heapUsag

<span id="page-137-0"></span>memorySe ction

<span id="page-137-4"></span>sectionNa mePrefix

<span id="page-137-3"></span>stackUsag

138 of 346

e

[SectionNamePr](#page-147-0)

[efix](#page-147-0)

e

ime

This sub-chapter describes how the static memory needs for the [Implementation](#page-126-0) are specified. This includes all memory needs of software for code or data both at the

• stack space needed in the task that activates an [ExecutableEntity](#page-72-1) of the

• dynamic heap-behavior of the software (in case the software uses malloc/free

Memory will be needed to load the object-file containing an implementation of the software on an ECU. In which kind of memory the code and data of the software have to be allocated has to be defined in an abstract (i.e. platform and compiler independent)

To support the integration and configuration of the software component or module the used (abstract) memory sections and their attributes have to be described also in XML

<span id="page-138-3"></span><sup>1</sup> This is often problematic in embedded and real-time systems: most software will only need static

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

)

<span id="page-138-0"></span>**9.3 Static Memory Needs**

<span id="page-138-2"></span>**9.3.2 Memory Sections**

139 of 346

class and at the instance level except for:

implementation (see chapter [9.4.2](#page-149-2) )

to get/free buffers from the heap, see chapter [9.4.3](#page-152-0)[1](#page-138-3)

way in the source code of the software according to [\[19\]](#page-10-1).

memory blocks and stack-size but will not require dynamic memory allocation

via the [MemorySection](#page-142-0) element from figure [9.2.](#page-139-2)

<span id="page-138-1"></span>**9.3.1 General**

Identifiable

ExecutableEntity

Identifiable

<span id="page-139-2"></span>**Figure 9.2: Meta-model related to the [MemorySection](#page-142-0)**

<span id="page-139-0"></span>**[TPS\_BSWMDT\_04046] Memory section name** d The actual section name is given by the [MemorySection](#page-142-0).[symbol](#page-144-1), if this attribute is missing the [MemorySection](#page-142-0).[short-](#page-303-0)[Name](#page-303-0) is taken as default (this is for backwards compatibility reasons). The section name of each [MemorySection](#page-142-0) instance shall be a part of the so-called memory allocation keyword used in preprocessor statements in the actual code. c

For example for a memory section entered by the macro RTE\_START\_SEC\_VAR\_FAST\_8 the [MemorySection](#page-142-0).[symbol](#page-144-1) shall be

The preprocessor macros contain in addition so-called prefixes which set up a kind of name space and by default are equal to the [shortName](#page-303-0) of the enclosing [BswMod](#page-29-2)[uleDescription](#page-29-2) or the [AtomicSwComponentType](#page-278-0) (in the above example, the pre-

**[TPS\_BSWMDT\_04047] Memory section prefix** dIt is possible to supersede these prefixes by more fine granular values using the meta-class [SectionNamePre](#page-147-0)[fix](#page-147-0). The details are explained in the diagrams, tables and constraints below. c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Identifiable

«atpSplitable»

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

+executableEntity 0..\*

+swAddrmethod

1

ARElement

Implementation

MemorySection + alignment :AlignmentType [0..1] + memClassSymbol :CIdentifier [0..1] + option :Identifier [0..\*] + size :PositiveInteger [0..1] + symbol :Identifier [0..1]

+memorySection 0..\*

«enumeration» MemoryAllocationKeywordPolicyType

 addrMethodShortName addrMethodShortNameAndAlignment

ResourceConsumption

+resourceConsumption 1

«atpVariation,atpSplitable»

«atpVariation»

+sectionNamePrefix

«atpVariation» +requiredArtifact 0..\*

«atpVariation» +generatedArtifact

0..\*

*[\(RS\\_BSWMD\\_00005,](#page-16-12) [RS\\_BSWMD\\_00031\)](#page-17-13)*

*[\(RS\\_BSWMD\\_00031,](#page-17-13) [RS\\_BSWMD\\_00014\)](#page-16-6)*

VAR\_FAST\_8.

<span id="page-139-1"></span>fix is RTE).

140 of 346

0..\*

ImplementationProps SectionNamePrefix

+prefix 0..1

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

Identifiable

DependencyOnArtifact

+implementedIn 0..1

AUTOSAR CP Release 4.3.1

«atpVariation» SwDataDefProps

> ARElement AtpBlueprint AtpBlueprintable

+swAddrMethod 0..1

SwAddrMethod + memoryAllocationKeywordPolicy :MemoryAllocationKeywordPolicyType

> «enumeration» MemorySectionType

[0..1] + option :Identifier [0..\*] + sectionInitializationPolicy :SectionInitializationPolicyType [0..1] + sectionType :MemorySectionType [0..1]

+swAddrMethod 0..1

 var code const calprm configData excludeFromFlash calibrationVariables

The mapping of the allocation keywords to the compiler specific code is done via header files. It is possible to generate these header files from an ECU configuration description, which in turn is constrained by the [MemorySection](#page-142-0)s and [SwAddrMethod](#page-144-0)s

<span id="page-140-1"></span>**[TPS\_BSWMDT\_04092] Provide memory mapping header file names** dAs a default rule, there is one memory mapping header file per BSW module or per SWC and the name of this file includes the [shortName](#page-303-0) of the [BswModuleDescription](#page-29-2) resp. the

However, for BSW modules or clusters it is possible to supersede the default rule by explicit reference to one or more files with specific names and granularity. This is specified by defining one or more [DependencyOnArtifact](#page-130-1) elements aggregated by [BswImplementation](#page-119-0) in the role [requiredArtifact](#page-126-4) and with [DependencyOnAr-](#page-130-1)

The detailed rules on how these header file names are derived are given in [\[19\]](#page-10-1): [SWS\_MemMap\_00028], [SWS\_MemMap\_00029], [SWS\_MemMap\_00032],

**[TPS\_BSWMDT\_04097] Assigning different header files per section prefix** dIn case more than one memory mapping header is referred by one [BswImplemen](#page-119-0)[tation](#page-119-0) according to [\[TPS\\_BSWMDT\\_04092\]](#page-140-1), the different header files have to be assigned to individual memory section prefixes by setting the references [Section-](#page-147-0)

• The [SectionNamePrefix](#page-147-0) and the [DependencyOnArtifact](#page-130-1) connected via

• The [DependencyOnArtifact](#page-130-1) referred by this link must be aggregated by

• The [DependencyOnArtifact](#page-130-1) referred by this link must have the [category](#page-132-4)

For a list of standardized allocation keywords, further explanation of the memory map-

<span id="page-140-0"></span>**[TPS\_BSWMDT\_04048] Scope of declared memory sections** dIt is further important to note, that a BSW module or an SWC shall declare only those sections which are actually part of its implemented code. c*[\(RS\\_BSWMD\\_00005,](#page-16-12) [RS\\_BSWMD\\_00052\)](#page-18-8)*

That means in particular, if an SWC requires some data to be allocated by the RTE, for example shared calibration parameters or buffers for communication via ports, the

<span id="page-140-3"></span><sup>2</sup>Note that in any case the AUTOSAR memory mapping header files are considered as implementation of an own virtual BSW module MemMap, therefore other modules need to refer to these headers via the role [requiredArtifact](#page-126-4). In contrast, a [BswImplementation](#page-119-0) representing the implementation of

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-140-4"></span>**[constr\_4072] Constraints of [SectionNamePrefix](#page-147-0).[implementedIn](#page-147-1)** d

this link must belong to the same [BswImplementation](#page-119-0).

[BswImplementation](#page-119-0) in the role [requiredArtifact](#page-126-4).

ping header files and their configuration parameters see [\[19\]](#page-10-1).

module MemMap would refer to these files via the role [generatedArtifact](#page-126-5).

[2](#page-140-3)

used in the "upstream" descriptions of modules and components.

[AtomicSwComponentType](#page-278-0) as a prefix.

[tifact](#page-130-1).category set to the value MEMMAP.

<span id="page-140-2"></span>[SWS\_MemMap\_00035] c*[\(RS\\_BSWMD\\_00025\)](#page-17-3)*

value set to MEMMAP.

c*()*

141 of 346

[NamePrefix](#page-147-0).[implementedIn](#page-147-1). c*[\(RS\\_BSWMD\\_00025\)](#page-17-3)*

memory sections of these data have to be declared via an [BswImplementation](#page-119-0) which is generated by the RTE and represents the implementation of the module RTE.

Several different instances of [MemorySection](#page-142-0) (also across module or component boundaries) can refer to the same [SwAddrMethod](#page-144-0), indicating that these abstract sections share a common means of being handled which is further characterized by [SwAd-](#page-144-0)

The attributes of [SwAddrMethod](#page-144-0) (namely [sectionType](#page-145-0), [memoryAllocationKey](#page-145-1)[wordPolicy](#page-145-1) ,[option](#page-145-2) and [sectionInitializationPolicy](#page-145-3)) as well as [Memory-](#page-142-0)[Section](#page-142-0).[alignment](#page-142-1) put constraints on the selection of appropriate allocation key-

Note that the [shortName](#page-303-0) of [SwAddrMethod](#page-144-0) also has some relationship to the allocation keyword and thus to the section name defined by [MemorySection](#page-142-0), which is an

[SwAddrMethod](#page-144-0) is also referred by the "upstream" specifications of the data or executable entities belonging to these sections, so that the section type can be predefined

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

words resp. their configuration values. This is further explained in [\[19\]](#page-10-1).

The attributes of [MemorySection](#page-142-0) and [SwAddrMethod](#page-144-0) are shown below:

[drMethod](#page-144-0).[sectionType](#page-145-0).

intended redundancy.

early in the process.

142 of 346

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::Memory

*Note* Provides a description of an abstract memory section used in the Implementation for

Description of the RTE shall contain the corresponding MemorySections.

The attribute "symbol" (if symbol is missing: "shortName") defines the module or component specific section name used in the code. For details see the document "Specification of Memory Mapping". Typically the section name is build according the

<SwAddrMethod shortName>[\_<further specialization nominator>][\_<alignment>]

• **[<SwAddrMethod shortName>]** is the shortName of the referenced

SwAddrMethod is set to addrMethodShortNameAndAlignment

MemorySection used to Implement the code of RunnableEntitys and

referred SwAddrMethod to conform to the generated RTE header files.

<span id="page-142-1"></span>alignment [AlignmentType](#page-144-2) 0..1 attr The attribute describes the alignment of objects

— AUTOSAR CONFIDENTIAL —

• **[\_<further specialization nominator>]** is an optional infix to indicate the

specialization in the case that several MemorySections for different purpose of the same Implementation Description referring to the same or equally named

• **[\_<alignment>]** is the alignment attributes value and is only applicable in the case that the memoryAllocationKeywordPolicy value of the referenced

BswSchedulableEntitys shall have a symbol (if missing: shortName) identical to the

In addition to the section name described above, a prefix is used in the corresponding macro code in order to define a name space. This prefix is by default given by the shortName of the BswModuleDescription resp. the SwComponentType. It can be

within this memory section.

\* ref Reference to the ExecutableEntitites located in

this section. This allows to locate different ExecutableEntitities in different sections even if the associated SwAddrmethod is the same.

This is applicable to code sections only.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

code or data. It shall be declared by the Implementation Description of the module or component, which actually allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the generated Implementation

*Class* **MemorySection**

<span id="page-142-0"></span>SectionUsage

pattern:

where

SwAddrMethod

SwAddrMethods.

superseded by the prefix attribute.

*Attribute Type Mul. Kind Note*

[ExecutableEntit](#page-72-1)

[y](#page-72-1)

<span id="page-142-2"></span>executable Entity

143 of 346

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

compiler abstraction "memclass" code for this MemorySection. The existence of this attribute

swAddrmethod.shortName for this purpose.

The complete name of the "memclass" preprocessor symbol is constructed as <prefix>\_<memClassSymbol> where prefix is defined in the same way as for the enclosing

AUTOSAR\_SWS\_CompilerAbstraction

further intended properties of this MemorySection. The following two values are standardized (to be used for code sections only and exclusively to

• INLINE - The code section is declared with the compiler abstraction macro INLINE.

• LOCAL\_INLINE - The code section is declared with the compiler abstraction

In both cases (INLINE and LOCAL\_INLINE) the inline expansion depends on the compiler specific implementation of these macros. Depending on this, the code section either corresponds to an actual section in memory or is put into the section

AUTOSAR\_SWS\_CompilerAbstraction for more

namespace in the code. The existence of a prefix element supersedes rules for a default prefix (such as the BswModuleDescription's

shortName). This allows the user to define several name spaces for memory sections within the scope of one module, cluster or SWC.

macro LOCAL\_INLINE

CIdentifier 0..1 attr Defines a specific symbol in order to generate the

supersedes the usage of

MemorySection. See also

SWS\_COMPILER\_00040.

each other):

of the caller. See

0..1 ref The prefix used to set the memory section's

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

details.

— AUTOSAR CONFIDENTIAL —

size PositiveInteger 0..1 attr The size in bytes of the section.

<span id="page-143-0"></span>option Identifier \* attr This attribute introduces the ability to specify

*Attribute Type Mul. Kind Note*

<span id="page-143-2"></span>memClass Symbol

<span id="page-143-1"></span>prefix [SectionNamePr](#page-147-0) [efix](#page-147-0)

144 of 346

(abstract) memory section is part of an overall SwAddrMethod, referred by the upstream declarations (e.g. calibration parameters, data element prototypes, code entities) which share a common addressing strategy. This can be evaluated for the ECU configuration of the build

This association shall always be declared by the Implementation description of the module or component, which allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the software components only declare the grouping of its data prototypes to SwAddrMethods, and the generated Implementation Description of the RTE actually

description. By using this attribute for code generation (instead of the shortName) it is

MemorySections having the same name - e.g.

possible to define several different

symbol = CODE - but using different

[SwAddrMethod](#page-144-0) 1 ref This association indicates that this module specific

support.

<span id="page-144-1"></span>symbol Identifier 0..1 attr Defines the section name as explained in the main

<span id="page-144-2"></span>**Table 9.2: MemorySection**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

BOOLEAN, or PTR. Typical values for numbers are 8, 16, 32.

*Note* This primitive represents the alignment of objects within a memory section. The value is in number of bits or UNKNOWN (deprecated), 8 , 16, 32 UNSPECIFIED,

<span id="page-144-0"></span>**Table 9.3: AlignmentType**

*Note* Used to assign a common addressing method, e.g. common memory section, to data

[Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=SwAddrMethods

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, CollectableElement,

or code objects. These objects could actually live in different modules or components.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** xml.xsd.customType=ALIGNMENT-TYPE; xml.xsd.pattern=[1-9][0-9]\*|0[x X][0-9a-fA-F]\*|0[bB][0-1]+|0[0-7]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR;

sets up this association.

sectionNamePrefixes.

*Attribute Type Mul. Kind Note*

swAddrmet

*Primitive* **AlignmentType**

*Class* **SwAddrMethod**

145 of 346

Types

xml.xsd.type=string

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Attribute Type Mul. Kind Note*

hod

further intended properties of the MemorySection

These properties are handled as to be selected. The intended options are mentioned in the list.

In the Memory Mapping configuration, this option

variables (inclusive those which are implementing VariableDataPrototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarDataPrototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical

<span id="page-145-4"></span>semantic as the attribute value "INIT"

0..1 attr Defines the type of memory sections which can be associated with this addresssing method.

in with the related objects shall be placed.

list is used to determine an appropriate

MemMapAddressingModeSet.

0..1 attr Specifies the expected initialization of the

mapped.

**Table 9.4: SwAddrMethod**

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of

Thereby the alignment postfix needs to be consistent with the alignment attribute of

<span id="page-145-5"></span>Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the SwAddrMethod. This is the default value if the attribute does not exist.

**Table 9.5: MemoryAllocationKeywordPolicyType**

— AUTOSAR CONFIDENTIAL —

*Note* Enumeration to specify the name pattern of the Memory Allocation Keyword.

the SwAddrMethod and a variable alignment postfix.

0..1 attr Enumeration to specify the name pattern of the Memory Allocation Keyword.

<span id="page-145-2"></span>option Identifier \* attr This attribute introduces the ability to specify

*Attribute Type Mul. Kind Note*

[MemoryAllocati](#page-145-4) [onKeywordPolic](#page-145-4)

[SectionInitializat](#page-145-5) [ionPolicyType](#page-145-5)

[MemorySection](#page-146-0)

*Enumeration* **MemoryAllocationKeywordPolicyType** *Package* M2::MSR::DataDictionary::AuxillaryObjects

**Tags:** atp.EnumerationValue=0

the related MemorySection.

*Primitive* **SectionInitializationPolicyType**

**Tags:** atp.EnumerationValue=1

[Type](#page-146-0)

*Literal Description*

[yType](#page-145-4)

<span id="page-145-1"></span>memoryAll ocationKey wordPolicy

<span id="page-145-3"></span>sectionIniti alizationPo

<span id="page-145-0"></span>sectionTyp

addrMethod ShortName

addrMethod ShortName AndAlignment

146 of 346

e

licy

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

shall not be read before one has written a value into it.

types in the XML schema to ensure backward compatibility.

**Tags:** xml.xsd.customType=SECTION-INITIALIZATION-POLICY-TYPE;

<span id="page-146-0"></span>**Table 9.6: SectionInitializationPolicyType**

*Note* Enumeration to specify the essential nature of the data which can be allocated in a

code To be used for mapping code to application block, boot block, external flash etc.

configData Constants with attributes that show that they reside in one segment for module

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

common memory class by the means of the AUTOSAR Memory Mapping.

This memory section is reserved for "virtual variables" that are computed by an MCD system during a measurement session but do not exist in the ECU memory.

MemorySections. The following values are standardized in AUTOSAR Methodology: • **NO-INIT**: No initialization and no clearing is performed. Such data elements

• **INIT**: To be used for data that are initialized by every reset to the specified

• **CLEARED**: To be used for data that are initialized by every reset to zero.

Please note that the values are defined similar to the representation of enumeration

• **POWER-ON-INIT**: To be used for data that are initialized by "Power On" to the specified value (initValue). Note: there might be several resets between power

• **POWER-ON-CLEARED**: To be used for data that are initialized by "Power On" to zero. Note: there might be several resets between power on resets.

*Note* SectionInitializationPolicyType describes the intended initialization of

value (initValue).

on resets.

xml.xsd.type=NMTOKEN

*Package* M2::MSR::DataDictionary::AuxillaryObjects

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=4

**Tags:** atp.EnumerationValue=5

**Tags:** atp.EnumerationValue=6

const To be used for global or static constants.

configuration.

calprm To be used for calibratable constants of ECU-functions.

*Enumeration* **MemorySectionType**

*Literal Description*

calibration Variables

147 of 346

Types

This memory section is reserved for "virtual parameters" that are taken for computing the values of so-called dependent parameter of an MCD system. Dependent Parameters that are not at the same time "virtual parameters" are

Virtual parameters, on the other hand, are not allocated in the ECU memory. Virtual parameters exist in the ECU Hex file for the purpose of being considered (for computing the values of dependent parameters) during an offline-calibration

var To be used for global or static variables. The expected initialization is specified with

<span id="page-147-0"></span>**Table 9.7: MemorySectionType**

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::Memory

*Note* A prefix to be used for generated code artifacts defining a memory section name in

prefix.

**Table 9.8: SectionNamePrefix**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete

symbol CIdentifier 1 attr The symbol to be used as (depending on the

prefix.

**Table 9.9: ImplementationProps**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

replacement or a prefix when generating code artifacts.

shortName).

0..1 ref Optional reference that allows to Indicate the code

artifact (header file) containing the preprocessor implementation of memory sections with this

The usage of this link supersedes the usage of a memory mapping header with the default name (derived from the BswModuleDescription's

concrete case) either a complete replacement or a

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

allocated in the ECU memory.

**Tags:** atp.EnumerationValue=7

**Tags:** atp.EnumerationValue=9

the source code of the using module.

*Base* ARObject, [ImplementationProps,](#page-89-4) [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

the attribute sectionInitializationPolicy.

session.

*Class* **SectionNamePrefix**

SectionUsage

[DependencyOn](#page-130-1)

*Class* **ImplementationProps (abstract)**

*Attribute Type Mul. Kind Note*

*Base* ARObject, [Referrable](#page-303-1)

[Artifact](#page-130-1)

excludeFrom

<span id="page-147-1"></span>implement edIn

<span id="page-147-2"></span>148 of 346

Flash

**[constr\_4028] Semantics of memory section type** d [sectionType](#page-145-0) must be semantically compatible to the usage of the enclosing [SwAddrMethod](#page-144-0), this means especially that if [SwAddrMethod](#page-144-0) is associated by [ExecutableEntity](#page-72-1)-s, the sectionType must be usable as code section, if it is associated by [SwDataDefProps](#page-313-0), [section-](#page-145-0)

In case [sectionType](#page-145-0) has the value userDefined, additional documentation is needed to support the integrator in selecting the proper memory segment from the

Note: The section type userDefined is deprecated. Instead of this, user defined selection criteria shall be given by the attribute [SwAddrMethod](#page-144-0).[option](#page-145-2). This allows a more formal support for selecting the memory segment during integration. (see [\[19\]](#page-10-1)).

Several values that can be used both for [SwAddrMethod](#page-144-0).[option](#page-145-2) and [MemorySec](#page-142-0)[tion](#page-142-0).[option](#page-143-0) are predefined by AUTOSAR, see [TPS\_SWCT\_01456] in [\[6\]](#page-9-5). In addi-

**[TPS\_BSWMDT\_04080] Options for inline code sections** dFor code sections the following two values of [MemorySection](#page-142-0).[option](#page-143-0) are standardized (to be used exclu-

• INLINE - The code section is declared with the compiler abstraction macro IN-

• LOCAL\_INLINE - The code section is declared with the compiler abstraction

In both cases the inline expansion depends on the compiler specific implementation of these macros. Depending on this, the code section either corresponds to an actual section in memory or is put into the section of the caller. See [\[20\]](#page-10-2) for more details. c

**[constr\_4054] Unambiguous links to addressing method** d [MemorySection](#page-142-0).[ex](#page-142-2)[ecutableEntity](#page-142-2) must not be defined, if [MemorySection](#page-142-0).swAddrMethod represents a data section. [MemorySection](#page-142-0).[executableEntity](#page-142-2) must not refer to an [ExecutableEntity](#page-72-1) which is linked to a different [SwAddrMethod](#page-144-0) than [MemorySec-](#page-142-0)

<span id="page-148-0"></span>**[TPS\_BSWMDT\_04049] Usage of [MemorySection](#page-142-0).[executableEntity](#page-142-2)** d It is in general not mandatory to define the relation [MemorySection](#page-142-0).[executableEntity](#page-142-2) for code sections because this relationship might be sufficiently determined via the [SwAddrMethod](#page-144-0) referred by both [MemorySection](#page-142-0) and [ExecutableEntity](#page-72-1). However, if explicit name spaces are defined using the [MemorySection](#page-142-0).[prefix](#page-143-1) attribute and if [MemorySection](#page-142-0).sectionType defines a code section, it is mandatory to assign all [ExecutableEntity](#page-72-1)-s running in this section explicitly via [MemorySec](#page-142-0)[tion](#page-142-0).[executableEntity](#page-142-2). Note that this is not a constraint that can be checked on ARXML level. c*[\(RS\\_BSWMD\\_00005,](#page-16-12) [RS\\_BSWMD\\_00014,](#page-16-6) [RS\\_BSWMD\\_00031\)](#page-17-13)*

The meta-classes described in this chapter are also used to predefine the so-called compiler abstraction memory class per memory section, so that the macro mem-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[Type](#page-145-0) must be usable as data section. c*()*

<span id="page-148-1"></span>tion to this, the following two values are standardized:

ECU.

sively to each other):

macro LOCAL\_INLINE

[tion](#page-142-0).swAddrMethod. c*()*

149 of 346

<span id="page-148-2"></span>*[\(RS\\_BSWMD\\_00005,](#page-16-12) [RS\\_BSWMD\\_00031\)](#page-17-13)*

LINE.

class can be generated as part of the AUTOSAR compiler abstraction header Com-

**[TPS\_BSWMDT\_04093] Memory classes for compiler abstraction** dAs a default rule, the memclass symbols for basic software are constructed with a prefix defined in the same way as for the associated memory section plus the [SwAddrMethod](#page-144-0).[short-](#page-303-0)[Name](#page-303-0) referred by the individual [MemorySection](#page-142-0)s. However, it is possible to supersede the rule for the 2nd part of the name (after the prefix) and define an individual memclass symbol by the value [MemorySection](#page-142-0).[memClassSymbol](#page-143-2). This is e.g.

For application software, the memclass symbols are always constructed from the [AtomicSwComponentType](#page-278-0).[shortName](#page-303-0) plus the [SwAddrMethod](#page-144-0).[shortName](#page-303-0) re-

The dynamic memory is mainly divided into two categories, the stack and the heap. While the stack is almost always used in embedded software, the heap is avoided as much as possible due to the complexity of its implementation, and fragmentation issues. The dynamic memory consumption of software has a much different quality than the static memory consumption. The amount of the static memory consumption can be retrieved from the compiler and is only dependent on the compiler and processor

Dynamic memory consumption is heavily dependent on the actual code being executed which is dependent on the state of the software and the parameters. With the introduction of recursive concepts the uncertainty is even higher. Therefore the approach for dynamic memory consumption is far more related to the description of the execution

The stack is an area in memory that is used to store temporary information like parameters and local variables of function calls. Therefore the stack usage is highly dependent on the calling hierarchy and the nesting level of function calls. The stack is organized in a LIFO (last in first out) manner. So each time a function is called the necessary stack memory is occupied. After leaving the function also the associated memory area is freed again and can be used for the next function call. Among tasks, that do not interrupt each other, fragmentation is not a problem for a stack. Only the available amount of stack memory is relevant from the software point of view. However, there can be

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

useful if many small callout code sections share a common [SwAddrMethod](#page-144-0).

For the detailed rule refer to [\[20\]](#page-10-2), [SWS\_COMPILER\_00040]. c*()*

ferred by the individual [MemorySection](#page-142-0)s.

<span id="page-149-0"></span>**9.4 Dynamic Memory Needs**

used as well as on the number of instances.

time introduced in chapter [9.5.](#page-154-0)

<span id="page-149-2"></span>**9.4.2 Stack**

150 of 346

<span id="page-149-3"></span>piler\_Cfg.h:

<span id="page-149-1"></span>**9.4.1 General**

several stacks in a concurrent task environment. Note that it is not in the scope of a module or component to define the number of stacks, only the amount of used stack

Different mechanisms can be used to describe the stack memory needs of software. Needed stack size can either be *calculated*, *measured* or *estimated*. This is shown in

ResourceConsumption

+stackUsage 0..\* «atpVariation,atpSplitable»

Identifiable

Identifiable StackUsage

A

MeasuredStackUsage + averageMemoryConsumption :PositiveInteger + maximumMemoryConsumption :PositiveInteger + minimumMemoryConsumption :PositiveInteger [0..1]

**Figure 9.3: Stack Memory Consumption**

The given stack memory consumption is dependent on the ECU, the software context and maybe also on the hardware configuration. The software context and the hardware configuration describe the state of the software and hardware under which the given stack usage was gathered. So for each given stack memory consumption these

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::StackUsage

— AUTOSAR CONFIDENTIAL —

described.

<span id="page-150-1"></span>+ testPattern :String [0..1]

memory can be given.

WorstCaseStackUsage + memoryConsumption :PositiveInteger

*Class* **StackUsage (abstract)**

executable Entity

hardwareC onfiguratio

151 of 346

n

environmental descriptions have to be provided.

*Attribute Type Mul. Kind Note*

[ExecutableEntit](#page-72-1)

[HardwareConfig](#page-161-4)

[y](#page-72-1)

[uration](#page-161-4)

*Note* Describes the stack memory usage of a software.

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

Identifiable

+executableEntity

0..1

ExecutableEntity

Figure [9.3.](#page-150-1)

AUTOSAR CP Release 4.3.1

RoughEstimateStackUsage + memoryConsumption :PositiveInteger

SoftwareContext

ARElement HwDescriptionEntity HwElement

HardwareConfiguration + additionalInformation :String + processorMode :String + processorSpeed :String

+ input :String + state :String

+softwareContext 0..1

+hardwareConfiguration

<span id="page-150-0"></span>0..1 ref The executable entity for which this stack usage is

0..1 aggr Contains information about the hardware context this stack usage is describing.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1

+hwElement 0..1

*Attribute Type Mul. Kind Note*

*Note* Provides a formal worst case stack usage.

*Attribute Type Mul. Kind Note*

*Note* The stack usage has been measured.

*Attribute Type Mul. Kind Note*

[SoftwareContex](#page-163-3)

*Class* **WorstCaseStackUsage**

*Class* **MeasuredStackUsage**

[t](#page-163-3)

softwareC ontext

memoryCo nsumption

<span id="page-151-2"></span>averageMe moryCons umption

<span id="page-151-3"></span>maximum MemoryCo nsumption

<span id="page-151-1"></span>minimumM emoryCon sumption

152 of 346

[StackUsage](#page-151-0) must fulfill:

[MemoryConsumption](#page-151-3) c*()*

*Class* **RoughEstimateStackUsage**

*Note* Rough estimation of the stack usage.

*Attribute Type Mul. Kind Note*

hwElement [HwElement](#page-292-1) 0..1 ref Specifies for which hardware element (e.g. ECU)

**Table 9.10: StackUsage**

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::StackUsage

PositiveInteger 1 attr Worst case stack consumption. Unit: byte.

PositiveInteger 1 attr The average stack usage measured. Unit: byte.

PositiveInteger 1 attr The maximum stack usage measured. Unit: byte.

PositiveInteger 0..1 attr The minimum stack usage measured. Unit: byte.

measured values.

testPattern [String](#page-310-0) 0..1 attr Description of the test pattern used to acquire the

**Table 9.12: MeasuredStackUsage**

<span id="page-151-4"></span>**[constr\_4029] Measured stack usage** d The attribute values of [Measured-](#page-151-0)

[minimumMemoryConsumption](#page-151-1) <= [averageMemoryConsumption](#page-151-2) <= [maximum-](#page-151-3)

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::StackUsage

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [StackUsage](#page-150-0)

<span id="page-151-0"></span>**Table 9.11: WorstCaseStackUsage**

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::StackUsage

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [StackUsage](#page-150-0)

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [StackUsage](#page-150-0)

this stack usage is given.

0..1 aggr Contains details about the software context this stack usage is provided for.

PositiveInteger 1 attr Rough estimate of the stack usage. Unit: byte.

**Table 9.13: RoughEstimateStackUsage**

Heap is the memory segment that is used to cover dynamic memory needs with explicit memory allocation and de-allocation. Since the allocation of the memory is controlled by the application program it also survives changes in the context of invocation from entering a function nesting level and leaving it again. So a memory block allocated in the subroutine can be used in the calling routine after the subroutine has returned.

Because of the independence of the heap consumption from processes and tasks only the whole software component or BSW Module heap consumption is provided in the

> MeasuredHeapUsage + averageMemoryConsumption :PositiveInteger + maximumMemoryConsumption :PositiveInteger + minimumMemoryConsumption :PositiveInteger [0..1]

**Figure 9.4: Heap Memory Consumption**

The heap memory consumption also depends on the ECU, the software context and

Due to the highly dynamic nature of heap memory one problem is the fragmentation of the available memory area. So in some cases there can be not enough memory allocated, even though the total amount of free heap memory is big enough, because

— AUTOSAR CONFIDENTIAL —

Also the allocated memory can be freed again in a different context.

ResourceConsumption

+heapUsage 0..\* «atpVariation,atpSplitable»

> Identifiable HeapUsage

<span id="page-152-1"></span>+ testPattern :String [0..1]

the available memory space is not available contiguously.

Identifiable

description. The meta-model is shown in Figure [9.4.](#page-152-1)

WorstCaseHeapUsage + memoryConsumption :PositiveInteger

the hardware configuration.

153 of 346

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

*Attribute Type Mul. Kind Note*

memoryCo nsumption

<span id="page-152-0"></span>**9.4.3 Heap**

AUTOSAR CP Release 4.3.1

RoughEstimateHeapUsage + memoryConsumption :PositiveInteger

SoftwareContext

ARElement HwDescriptionEntity HwElement

HardwareConfiguration + additionalInformation :String + processorMode :String + processorSpeed :String

+ input :String + state :String

+hardwareConfiguration

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1

+hwElement 0..1

+softwareContext 0..1

<span id="page-153-0"></span>0..1 aggr Contains information about the hardware context this heap usage is describing.

this heap usage usage is given.

0..1 aggr Contains details about the software context this heap usage is provided for.

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::HeapUsage

hwElement [HwElement](#page-292-1) 0..1 ref Specifies for which hardware element (e.g. ECU)

**Table 9.14: HeapUsage**

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::HeapUsage

PositiveInteger 1 attr Worst case heap consumption. Unit: byte.

PositiveInteger 1 attr The average heap usage measured. Unit: byte.

PositiveInteger 1 attr The maximum heap usage measured. Unit: byte.

PositiveInteger 0..1 attr The minimum heap usage measured. Unit: byte.

measured values.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

testPattern [String](#page-310-0) 0..1 attr Description of the test pattern used to acquire the

**Table 9.16: MeasuredHeapUsage**

<span id="page-153-5"></span>**[constr\_4030] Measured heap usage** d The attribute values of [MeasuredHea-](#page-153-1)

[minimumMemoryConsumption](#page-153-2) <= [averageMemoryConsumption](#page-153-3) <= [maximum-](#page-153-4)

— AUTOSAR CONFIDENTIAL —

<span id="page-153-1"></span>**Table 9.15: WorstCaseHeapUsage**

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::HeapUsage

*Base* ARObject, [HeapUsage,](#page-153-0) [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Base* ARObject, [HeapUsage,](#page-153-0) [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Note* Describes the heap memory usage of a SW-Component. *Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

*Note* Provides a formal worst case heap usage.

*Attribute Type Mul. Kind Note*

*Note* The heap usage has been measured.

*Attribute Type Mul. Kind Note*

[HardwareConfig](#page-161-4)

[SoftwareContex](#page-163-3)

*Class* **WorstCaseHeapUsage**

*Class* **MeasuredHeapUsage**

*Class* **HeapUsage (abstract)**

[uration](#page-161-4)

[t](#page-163-3)

hardwareC onfiguratio

softwareC ontext

memoryCo nsumption

<span id="page-153-3"></span>averageMe moryCons umption

<span id="page-153-4"></span>maximum MemoryCo nsumption

<span id="page-153-2"></span>minimumM emoryCon sumption

[pUsage](#page-153-1) must fulfill:

154 of 346

[MemoryConsumption](#page-153-4) c*()*

n

*Class* **RoughEstimateHeapUsage**

memoryCo nsumption

<span id="page-154-1"></span>**9.5.1 General**

posed.

<span id="page-154-0"></span>**9.5 Execution Time**

is described in chapter [9.5.5.](#page-158-0)

<span id="page-154-2"></span>**9.5.2 Preliminaries**

• task

• thread

• process

<span id="page-154-3"></span>**9.5.3 Scope**

155 of 346

• executable entity

• (worst case) execution time

• (worst case) response time

<span id="page-154-4"></span>**9.5.3.1 Assertions Versus Requirements**

*Note* Rough estimation of the heap usage.

*Attribute Type Mul. Kind Note*

[cutableEntity](#page-72-1) of a specific [Implementation](#page-126-0).

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::HeapUsage

**Table 9.17: RoughEstimateHeapUsage**

This subsection defines a model to describe the [ExecutionTime](#page-160-0) of a specific [Exe-](#page-72-1)

Chapter [9.5.3](#page-154-3) describes the goals and scope of the [ExecutionTime](#page-160-0) description pro-

Chapter [9.5.4](#page-155-2) lists all the thoughts and observations that lead to the actual model which

This subsection assumes that the reader is familiar with the definition of the following

The [ExecutionTime](#page-160-0) is an ASSERTION: a statement about the duration of the execution of a piece of code in a given situation. The execution time is NOT a REQUIRE-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

MENT on the software, on the hardware or on the scheduling policy.

terminology (please see the AUTOSAR Glossary [\[5\]](#page-9-4) for details):

PositiveInteger 1 attr Rough estimate of the heap usage. Unit: byte.

*Base* ARObject, [HeapUsage,](#page-153-0) [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

This section proposes a description of the [ExecutionTime](#page-160-0) of an [ExecutableEn-](#page-72-1)

• a description of the entire context in which the execution time measurement or

The goal is to find a good compromise between flexibility and precision. The description must be flexible enough so that the entire range between analytic results ("worst-case execution time") and rough estimates can be described. The description should be precise enough so that it is entirely clear what the relevance or meaning of the stated execution time is. This implies that a large amount of context information needs to be provided. The following sections analyze what this context is and provide an appropri-

It is however not in the scope of this section to specify how the execution time of a runnable entity can be or should be measured or analyzed. We will not discuss what tools or techniques can be used to find the execution time or worst-case execution time

It also is not in the scope of this section to define how information about execution times is used when integrating various software onto one ECU. Similarly this section does not deal with the response time of the system to certain events. The response time does not only depend on the execution times of the involved software but also on

The focus also is on the description of the execution time of assembly instructions (typically generated out of compiled C or C++ code). The execution time of e.g. Java

This section provides some background to the proposed solution. Readers who want to skip to the result should go to chapter [9.5.5.](#page-158-0) The execution time can be described for a specific sequence of assembly instructions. It does not make sense to describe the execution time of a runnable provided as source-code unless a precise compiler (and compiler options) are also provided so that a unique set of assembly instructions can be generated out of the source-code. In addition, the execution time of such a

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the infrastructure overhead and on the scheduling policies which are used.

byte-code on a virtual machine has not been explicitly considered.

sequence of assembly instructions depends on:

[tity](#page-72-1) of an [Implementation](#page-126-0). Very roughly, this description includes:

• the nominal execution time ("0.000137 s") or a range of times

• some indication of the quality of this measurement or estimation

<span id="page-155-0"></span>**9.5.3.2 In Scope**

analysis has been made

ate structure for this information.

<span id="page-155-1"></span>**9.5.3.3 Out of Scope**

of a piece of software.

<span id="page-155-2"></span>**9.5.4 Background**

156 of 346

1. the hardware-platform

3. the logical (software) context

4. execution time of external pieces of code called from the software

The execution time depends both on the CPU-hardware and on certain parts of the

**–** configuration of the MMU (data-cache, code-cache, write-back,...)

In addition, when other devices (I/O) are eventually accessed *as memory* by the I/O Hardware Abstraction, the speed of those devices potentially has a large influence on

On top of this, the ECU might provide several ways to store the code and data that needs to be executed. This might also have a large influence on the execution time.

• execution of assembly instructions stored in RAM versus execution out of ROM

• when caching is present, the relative physical location of data accessed in mem-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• The execution time depends on a complete description of the processor, includ-

These dependencies are discussed in detail in the following sections.

<span id="page-156-0"></span>**9.5.4.1 Dependency of the Execution Time on Hardware**

**–** the internal Processor frequency ("100 MHz")

• Aspects of the periphery that need to be described include:

**–** configuration of CPU (e.g. power-mode)

**–** kind of processor (e.g. "PPC603")

**–** MMU (memory management unit)

**–** memory (kind of RAM, RAM speed)

might have very different execution times

ory might also influence the execution time

**–** amount of processor cache

**–** external bus-speed

**–** external cache

the execution time of software.

For example:

157 of 346

2. the hardware state

peripheral hardware:

ing:

<span id="page-157-0"></span>**9.5.4.2 Dependency on Hardware State**

need to be read from external RAM

• potentially, the state of the processor pipeline

will not provide explicit attributes for this purpose.

1. the input parameters with which the runnable is called

<span id="page-157-1"></span>**9.5.4.3 Dependency on Logical Context**

This logical context includes:

subset of logical contexts.

158 of 346

<span id="page-157-2"></span>**9.5.4.4 Dependency on External Code**

can be given an execution time

take one of the following approaches:

state are:

In addition to the static configuration of the hardware and location of the code and data on this hardware, the dynamically changing state of the hardware might have a large influence on the execution time of a piece of code : some examples of this hardware

• which parts of the code are available in the execution cache and what parts will

• what part of the data is stored in data cache versus must be fetched from RAM

Although this influence is not relevant on simple or deterministic processors (without cache), the influence of the cache state on modern processors can be enormous (an order of magnitude difference is not impossible). Despite the potential importance of this initial hardware-state when caching is present, it is almost impossible and definitely impractical to describe this hardware state. Therefore it is important and clear that we

2. also the logical "state" of the component to which the runnable belongs (or more

While a description of the input-parameters is relatively straight-forward to specify, it might be very hard to describe the entire logical state that the software depends on.

In addition, in certain cases, one wants to provide a specific (e.g. measured or simulated) execution time for a very specific logical context; whereas in other cases, one wants to describe a *worst-case execution time* over all valid logical contexts or over a

Things get very complex when the piece of code whose execution time is described makes calls into ("jumps into") external libraries. To deal with this problem, we could

1. Do not support this case at all: only code that does not rely on external libraries

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

precisely: the contents of all the memory that is used by the runnable)

2. Support a description of the execution time for a very specific version (again at object-code level) of the libraries. The exact versions of external libraries used would be described together with the execution time. In addition, the relative location in memory of the runnable and the library, the HW-state with respect to the library (e.g. whether this code is in cache or not) and the logical state of the

3. Conceptually, it might be possible to support a description of the software which explicitly describes the dependency on the execution times of the library. This

(b) a specification of which external library-calls are made (with what parame-

Option 3 is deemed unrealistic and impractical and is not supported. Option 2 however is important as many software might depend on very simple but very common external libraries (like a math-library that provides floating-point capability in software). Option 2 will therefore be supported for the case that the external library does not have an

Figure [9.5](#page-159-0) shows how the [ExecutionTime](#page-160-0) is part of the overall description of the

**[TPS\_BSWMDT\_04050] [ExecutionTime](#page-160-0)** dTo each [ExecutableEntity](#page-72-1) (of a specific [Implementation](#page-126-0)) an arbitrary number of [ExecutionTime](#page-160-0) descriptions can be related. Thereby this [ExecutionTime](#page-160-0) description may also depend on code or data

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

(a) the execution time of the code provided by the software itself

library might have an influence.

ters, how often, in what order, ...)

<span id="page-158-0"></span>**9.5.5 Description-Model for the Execution Time**

variant of the [Implementation](#page-126-0). c*[\(RS\\_BSWMD\\_00016\)](#page-16-4)*

159 of 346

additional logical context which influences its execution time.

<span id="page-158-1"></span>**9.5.5.1 Detailed Structure of an Execution-Time Description**

<span id="page-158-2"></span>[Implementation](#page-126-0) and how it relates to various other model elements.

description would include:

Identifiable ExecutionTime

+softwareMemorySection

Identifiable

+executableEntity

0..1

+executionTime 0..\*

1

MemorySection + alignment :AlignmentType [0..1] + memClassSymbol :CIdentifier [0..1] + option :Identifier [0..\*] + size :PositiveInteger [0..1] + symbol :Identifier [0..1]

Identifiable

ExecutableEntity + minimumStartInterval :TimeValue + reentrancyLevel :ReentrancyLevelEnum [0..1]

+executableEntity 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +memorySection 0..\*

Identifiable

ExclusiveArea

0..\*

0..\*

Identifiable DependencyOnArtifact

> +includedLibrary 0..\*

**Figure 9.5: Detailed relations of an [ExecutionTime](#page-160-0) description**

It is expected that many [ExecutableEntity](#page-72-1)-s will not have an associated [Execu](#page-160-0)[tionTime](#page-160-0) description. For [ExecutableEntity](#page-72-1)-s that do have [ExecutionTime](#page-160-0) descriptions, the software-implementor can provide several such descriptions with different scope: For example one per specific ECU on which the [Implementation](#page-126-0) can run and on which the time was measured or estimated. Furthermore, even in a given ECU context it is possible to specify several different types of execution times, as will

If an [ExecutableEntity](#page-72-1) is defined to be running completely in an [ExclusiveArea](#page-85-0) the related [ExecutionTime](#page-160-0) can be considered as a constraint for configuring the data

If an [ExecutableEntity](#page-72-1) is defined to be able to enter an [ExclusiveArea](#page-85-0) the [Exe](#page-160-0)[cutionTime](#page-160-0) can be specified for each area. The time provided is the time consumed AFTER the call to enter the [ExclusiveArea](#page-85-0) and BEFORE the call to leave the [Ex-](#page-85-0)

Figure [9.6](#page-160-1) shows the various sub-classes of [ExecutionTime](#page-160-0). The following paragraphs describe the aspects of this model in more detail. For the definition of class

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+runsInsideExclusiveArea 0..\*

> +exclusiveArea 0..1

Identifiable ResourceConsumption

1 +resourceConsumption

ARElement Implementation

«atpSplitable»

be explained below.

[clusiveArea](#page-85-0).

160 of 346

«atpVariation»

consistency mechanism in the RTE.

[TimeValue](#page-325-1) refer to the timing specification ( [\[12\]](#page-9-11)).

«atpVariation»

«atpVariation» +requiredGeneratorTool

+canEnterExclusiveArea

<span id="page-159-0"></span>+generatedArtifact

+requiredArtifact 0..\*

0..\*

AUTOSAR CP Release 4.3.1

MemorySectionLocation

+memorySectionLocation \*

+softwareContext

+hwElement 0..1

1

+hardwareConfiguration 1

HardwareConfiguration + additionalInformation :String + processorMode :String + processorSpeed :String

+providedMemory 1

ARElement HwDescriptionEntity HwElement

SoftwareContext + input :String + state :String

+ additionalInformation :String

+estimatedExecutionTime 1

+nominalExecutionTime

+maximumExecutionTime

+minimumExecutionTime

1

1

1

Identifiable

ExecutionTime

MeasuredExecutionTime RoughEstimateOfExecutionTime

+nominalExecutionTime

AnalyzedExecutionTime MultidimensionalTime::MultidimensionalTime SimulatedExecutionTime

**Figure 9.6: Sub-classes of [ExecutionTime](#page-160-0) and their usage of [TimeValue](#page-325-1)**

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::Execution

*Note* Base class for several means how to describe the ExecutionTime of software. The

<span id="page-160-2"></span>hwElement [HwElement](#page-292-1) 0..1 ref The hardware element (e.g. type of ECU) for

**Table 9.18: ExecutionTime**

— AUTOSAR CONFIDENTIAL —

[ExclusiveArea](#page-85-0) 0..1 ref Reference to the ExclusiveArea this execution

is described.

1 aggr Provides information on the

ExecutionTime.

\* aggr Provides information on the

data for the runnable.

1 aggr Provides information on the detailed

ExecutionTime description.

ExecutionTime description.

time is provided for.

0..1 ref The executable entity for which this execution time

which the execution time is specified.

\* ref If this dependency is specified, the execution time

SoftwareContext used to provide the

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

HardwareConfiguration used to specify this

of the library code is included in the execution time

MemorySectionLocation which is involved in the

1 +maximumExecutionTime

+ cseCode :CseCodeType + cseCodeFactor :Integer

+minimumExecutionTime1 1

The following shows the attributes of the [ExecutionTime](#page-160-0) in tabular form:

required context information is provided through this class.

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

<span id="page-160-1"></span>+worstCaseExecutionTime

*Attribute Type Mul. Kind Note*

*Class* **ExecutionTime (abstract)**

[ExecutableEntit](#page-72-1)

[HardwareConfig](#page-161-4)

[DependencyOn](#page-130-1)

[MemorySection](#page-162-4) [Location](#page-162-4)

[SoftwareContex](#page-163-3)

<span id="page-160-0"></span>Time

[y](#page-72-1)

[uration](#page-161-4)

[Artifact](#page-130-1)

[t](#page-163-3)

exclusiveA

executable Entity

<span id="page-160-3"></span>hardwareC onfiguratio

<span id="page-160-6"></span>includedLi brary

<span id="page-160-4"></span>memorySe ctionLocati

<span id="page-160-5"></span>softwareC ontext

161 of 346

on

rea

n

+bestCaseExecutionTime

1

1

<span id="page-161-0"></span>**9.5.5.2 ExecutionTime References an "ECU"**

<span id="page-161-1"></span>**9.5.5.3 ExecutionTime Includes a HW-Configuration**

available,...

software.

the specific mode of the ECU.

*Class* **HardwareConfiguration**

consumption.

*Attribute Type Mul. Kind Note*

*Base* ARObject

<span id="page-161-7"></span>additionalI nformation

<span id="page-161-6"></span>processor Mode

<span id="page-161-5"></span>processor Speed

162 of 346

<span id="page-161-2"></span>**[TPS\_BSWMDT\_04051] [ExecutionTime](#page-160-0) references an ECU** dThe [Execution-](#page-160-0)[Time](#page-160-0) references an ECU (the concept ECU is defined by the ECU-Resource-Template [\[21\]](#page-10-3)) via the attribute [hwElement](#page-160-2). This reference uniquely describes the hardware for which the [ExecutionTime](#page-160-0) is provided. c*[\(RS\\_BSWMD\\_00016\)](#page-16-4)* This includes: the kind of processor, the type of MMU, the type of caches, type of memory

Note that this reference to an [HwElement](#page-292-1) has a different semantic than the attribute processor in the [Implementation](#page-126-0). The processor defines the family of processors on which the provided implementation may run (it is a requirement on the hardware on which the component may be deployed). The ECU on the other hand (of which the processor only is one part) is a statement on the context of the [ExecutionTime](#page-160-0). Of course, the processor of the ECU should be equal to the processor specified in the [Implementation](#page-126-0). Note that the ECU might include specific hardware that has no influence on the [ExecutionTime](#page-160-0). Despite of this, it seems better to specify a reference to the entire hardware-platform used rather than introduce another hardware sub-system that includes all hardware-elements that influence the [ExecutionTime](#page-160-0) of

<span id="page-161-3"></span>**[TPS\_BSWMDT\_04052] [ExecutionTime](#page-160-0).[hardwareConfiguration](#page-160-3)** dThe ECU described through the [hwElement](#page-160-2) attribute can still run in several HW-modes. For example, many ECUs can run in several "speed"-modes (for example a normal fastmode and a low-power slow mode). The goal of the [HardwareConfiguration](#page-161-4) is to describe this. The attributes [processorSpeed](#page-161-5) and [processorMode](#page-161-6) should describe

Because of the potential dependency on many other HW-Configuration settings (such as caching policy, MMU-settings, ...), a generic attribute [additionalInformation](#page-161-7) is provided. Because the exact structure of the information seems to depend so much

on the specific case, all attributes are unstructured text. c*[\(RS\\_BSWMD\\_00016\)](#page-16-4)*

*Note* Describes in which mode the hardware is operating while needing this resource

[String](#page-310-0) 1 attr Specifies additional information on the

— AUTOSAR CONFIDENTIAL —

[String](#page-310-0) 1 attr Specifies in which mode the processor is operating.

[String](#page-310-0) 1 attr Specifies the speed the processor is operating.

<span id="page-161-4"></span>HardwareConfiguration.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption

*Attribute Type Mul. Kind Note*

<span id="page-162-0"></span>**9.5.5.4 ExecutionTime Includes a MemorySectionLocation**

hardware memory section on the ECU. c*[\(RS\\_BSWMD\\_00016\)](#page-16-4)*

*Class* **MemorySectionLocation**

is located.

*Attribute Type Mul. Kind Note*

<span id="page-162-1"></span>**9.5.5.5 ExecutionTime Includes a SoftwareContext**

1. the values of the input-parameters to the software

2. the state the logic of the runnable depends on

describing this state. c*[\(RS\\_BSWMD\\_00016\)](#page-16-4)*

<span id="page-162-4"></span>Time

*Base* ARObject

providedM emory

softwareM emorySecti

two aspects:

163 of 346

on

**Table 9.19: HardwareConfiguration**

<span id="page-162-2"></span>**[TPS\_BSWMDT\_04053] [ExecutionTime](#page-160-0).[memorySectionLocation](#page-160-4)** dFor each [memorySection](#page-137-0) of the [Implementation](#page-126-0), the [ExecutionTime](#page-160-0) must specify where this section was located on the physical memory of the ECU. The [memorySection](#page-137-0)s of the software are described in the [resourceConsumption](#page-127-5) of the [Implementation](#page-126-0). The available memory-regions on the hardware are described inside the description of the ECU. The [ExecutionTime](#page-160-0) contains descriptions of the location of the memory sections [MemorySectionLocation](#page-162-4) which link a software memory section to a

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::Execution

[HwElement](#page-292-1) 1 ref Reference to the hardware

*Note* Specifies in which hardware ProvidedMemorySegment the softwareMemorySection

**Table 9.20: MemorySectionLocation**

<span id="page-162-3"></span>**[TPS\_BSWMDT\_04054] [ExecutionTime](#page-160-0).[softwareContext](#page-160-5)** dThe [Software-](#page-163-3)[Context](#page-163-3) is the logical context for which the [ExecutionTime](#page-160-0) is given. This includes

In the current form, both attributes are of type [String](#page-310-0) and can contain free-form text

For the attribute [input](#page-163-4), it might be appropriate to refine this into a more formal description of the values of the parameters. For the attribute [state](#page-163-5), it is difficult to go beyond an informal text-field, because the state is a private matter of the component

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ProvidedMemorySegment.

on a certain hardware memory segment.

[MemorySection](#page-142-0) 1 ref Reference to the MemorySection which is mapped

and there currently is no explicit mechanism in AUTOSAR to describe the value of this

Further, it is possible to provide several execution times of a runnable entity, for example, in case of different values of the input-parameters. This is one of the reasons why

<span id="page-163-4"></span>input [String](#page-310-0) 1 attr Specifies the input vector which is used to provide

**Table 9.21: SoftwareContext**

<span id="page-163-2"></span>**[TPS\_BSWMDT\_04055] [ExecutionTime](#page-160-0).[includedLibrary](#page-160-6)** dThe [Execution-](#page-160-0)[Time](#page-160-0) measurements can depend on the precise version of external libraries (such as a math-emulation library) that have been used. This information can be included by adding a reference to an object of type [DependencyOnArtifact](#page-130-1) which must be

If such a reference is specified, the [ExecutionTime](#page-160-0) includes the execution time of

In case the [Implementation](#page-126-0) aggregates attributes of type [DependencyOnArti](#page-130-1)[fact](#page-130-1), to which the [ExecutionTime](#page-160-0) does not refer, it means that the execution time of the library code is NOT included in the execution time of the [ExecutableEntity](#page-72-1).

The [AnalyzedExecutionTime](#page-164-0) means that an "analytic" method was used to find guaranteed boundaries. These boundaries have a lower-limit (best case) and an

Considering the cache processor ECU, an execution time could be computed, and it depends on cache level. A [bestCaseExecutionTime](#page-164-1) and a [bestCaseExecu-](#page-164-1)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-163-5"></span>state [String](#page-310-0) 1 attr Specifies the state the software is in when the

<span id="page-163-3"></span>the ExecutionTime.

ExecutionTime is provided.

the template supports an arbitrary number of [ExecutionTime](#page-160-0)s.

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Specifies the context of the software for this resource consumption.

state.

*Class* **SoftwareContext**

*Attribute Type Mul. Kind Note*

<span id="page-163-0"></span>**9.5.5.6 Dependency on External Libraries**

aggregated by the corresponding [Implementation](#page-126-0).

<span id="page-163-1"></span>**9.5.5.7 Several Qualities of Execution Times**

**9.5.5.7.1 AnalyzedExecutionTime**

*Base* ARObject

that specific library version.

c*[\(RS\\_BSWMD\\_00016\)](#page-16-4)*

upper-limit (worst case).

[tionTime](#page-164-1) have to be filled.

164 of 346

<span id="page-164-0"></span>1 aggr The best case execution time (BCET) defines the

entity requires for its execution.

1 aggr The worst case execution time (WCET) defines

the maximum amount of time the related executable entity requires for its execution.

minimum amount of time the related executable

*Class* **AnalyzedExecutionTime**

worst case execution time.

*Attribute Type Mul. Kind Note*

Multidimensiona

Multidimensiona

**9.5.5.7.2 MeasuredExecutionTime**

*Class* **MeasuredExecutionTime**

*Attribute Type Mul. Kind Note*

Multidimensiona

Multidimensiona

Multidimensiona

Time

lTime

lTime

lTime

[tionTime](#page-164-2) must fulfill:

Time

lTime

lTime

[tionTime](#page-164-0) must fulfill:

<span id="page-164-1"></span>bestCaseE xecutionTi me

worstCase ExecutionT

ime

ECU.

<span id="page-164-5"></span>maximumE xecutionTi me

<span id="page-164-3"></span>minimumE xecutionTi me

<span id="page-164-4"></span>nominalEx ecutionTim

[Time](#page-164-5) c*()*

165 of 346

e

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::Execution

*Note* AnalyzedExecutionTime provides an analytic method for specifying the best and

**Table 9.22: AnalyzedExecutionTime**

<span id="page-164-6"></span>**[constr\_4031] Analyzed execution time** d The attribute values of [AnalyzedExecu-](#page-164-0)

The [MeasuredExecutionTime](#page-164-2) describes the [ExecutableEntity](#page-72-1) runtime on an

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::Execution

*Note* Specifies the ExecutionTime which has been gathered using measurement means.

**Table 9.23: MeasuredExecutionTime**

<span id="page-164-7"></span>**[constr\_4032] Measured execution time** d The attribute values of [MeasuredExecu-](#page-164-2)

[minimumExecutionTime](#page-164-3) <= [nominalExecutionTime](#page-164-4) <= [maximumExecution-](#page-164-5)

— AUTOSAR CONFIDENTIAL —

<span id="page-164-2"></span>1 aggr The maximum measured execution time.

1 aggr The minimum measured execution time.

1 aggr The nominal measured execution time.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Base* ARObject, [ExecutionTime,](#page-160-0) [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

[bestCaseExecutionTime](#page-164-1) <= [bestCaseExecutionTime](#page-164-1) c*()*

*Base* ARObject, [ExecutionTime,](#page-160-0) [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

A [SimulatedExecutionTime](#page-165-0) describes the time information which are coming from

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::Execution

*Note* Specifies the ExecutionTime which has been gathered using simulation means. *Base* ARObject, [ExecutionTime,](#page-160-0) [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

**Table 9.24: SimulatedExecutionTime**

<span id="page-165-5"></span>**[constr\_4033] Simulated execution time** d The attribute values of [SimulatedExe-](#page-165-0)

[minimumExecutionTime](#page-165-1) <= [nominalExecutionTime](#page-165-2) <= [maximumExecution-](#page-165-3)

A [RoughEstimateOfExecutionTime](#page-165-4) describes the time information which are

— AUTOSAR CONFIDENTIAL —

[String](#page-310-0) 1 attr Provides description on the rough estimate of the ExecutionTime.

<span id="page-165-4"></span>1 aggr The estimated execution time.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::Execution

*Base* ARObject, [ExecutionTime,](#page-160-0) [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Note* Provides a description of a rough estimate on the ExecutionTime.

• [ExecutableEntity](#page-72-1) model on specific hardware with time weighting to simulate

<span id="page-165-0"></span>1 aggr The maximum simulated execution time.

1 aggr The minimum simulated execution time.

1 aggr The nominal simulated execution time.

**9.5.5.7.3 SimulatedExecutionTime**

processor time behavior

*Class* **SimulatedExecutionTime**

Time

lTime

lTime

lTime

[cutionTime](#page-165-0) must fulfill:

based on some estimation.

Time

lTime

<span id="page-165-3"></span>maximumE xecutionTi me

<span id="page-165-1"></span>minimumE xecutionTi me

<span id="page-165-2"></span>nominalEx ecutionTim

[Time](#page-165-3) c*()*

additionalI nformation

estimatedE xecutionTi me

166 of 346

e

a simulation. Simulation could be based on:

*Attribute Type Mul. Kind Note*

Multidimensiona

Multidimensiona

Multidimensiona

**9.5.5.7.4 RoughEstimateOfExecutionTime**

*Class* **RoughEstimateOfExecutionTime**

*Attribute Type Mul. Kind Note*

Multidimensiona

• [ExecutableEntity](#page-72-1) model before generation code

*Attribute Type Mul. Kind Note*

167 of 346

**Table 9.25: RoughEstimateOfExecutionTime**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-167-0"></span>**10 Measurement and Calibration Support**

AUTOSAR allows to declare data for measurement and calibration (MC-data) in the description of software components as a well as for basic software. Software components can declare MC-data which are handled locally, as well as MC-data for which the location and access (during normal execution) is implemented by the RTE, for example data elements in ports, data shared between instances or data requiring software emulation support. BSW modules usually have only local data, but for software emulation support they also may declare calibration data that are handled by the RTE (see also

For the final configuration of the measurement and calibration tools another represen-

For a given RTE generator and ECU configuration, the data description part of the A2L-file could in principle be generated out of the "upstream" AUTOSAR descriptions of all involved components and modules (with additional address information from the linker). However, instead of this it has been decided for the AUTOSAR methodology to provide an additional intermediate ARXML work product, the so-called MC Support Data which is produced rather late in the ECU configuration process, out of which (with additional address information from the linker) the final A2L-file can be generated. The

• For the MC data coded by the RTE generator, the actual C-symbols - which are needed to find the memory addresses - depend on the RTE implementation and

• The names used for the data in the BSWM- and SWC-descriptions are not necessarily unique, due to the distributed development in AUTOSAR. In order to define unique names for display in the MC system (and also for other use cases) a so-called ECU Flat Map is provided (see [\[4\]](#page-9-3) [TR\_METH\_03008] and [TR\_METH\_02003] for the method and [\[7\]](#page-9-6) for the meta-model). These names

• The definition of data attributes - namely [SwDataDefProps](#page-313-0) - is subject to additions or redefinitions in several artifacts which could be produced in different process steps (for more on this see [\[6\]](#page-9-5)). In many cases this finally has to be evaluated by the RTE generator, therefore it is convenient, that the RTE generator also puts these final decisions on the [SwDataDefProps](#page-313-0) into a generated set of

• Information on the so-called calibration method has to be provided which is cur-

• By making use of a dedicated support format, an external tool is less dependent

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

rently only available in the ECU configuration of the RTE.

on the overall AUTOSAR meta-model.

shall be made available to the MC tools through the MC-support-data.

tation is needed (so-called "A2L"-file) which is not part of AUTOSAR (see [\[22\]](#page-10-4)).

<span id="page-167-1"></span>**10.1 Overview on McSupportData**

chapter [6.10](#page-105-0) for the various data roles).

reasons for this approach are:

MC support data.

168 of 346

are not available in the "upstream" descriptions.

• By making use of a dedicated support format, it is possible to restrict the information given to the operator of the final A2L generation to what is actually required

It has further been decided, that the MC support format (i.e. its part of the meta-model) reuses already existing concepts of the meta-model like categories and [SwDataDef-](#page-313-0)[Props](#page-313-0), because these concepts are close to the "upstream" descriptions and to "A2L"

The resulting model is shown in an overview in figure [10.1,](#page-169-0) which illustrates also the placement in the context of an ECU configuration. As the figure shows, the root element of the MC support [McSupportData](#page-170-1) is aggregated as splitable in an [Implemen](#page-126-0)[tation](#page-126-0). This means, that one such element describes the calibration support for all data located in this implementation which could be a BSW module/cluster/library or an SWC as well. The splitable-stereotype allows, that the data can be defined as a separate artifact and at another point in time, than the [Implementation](#page-126-0) itself. Especially, the support data for all calibration data located in the RTE shall be generated as

In addition to the support for external MCD-tools, the MC-support-data produced by the RTE generator also can contain information which is needed to support the software emulation of calibration data inside the ECU. This is explained in more detail in

Furthermore, the MC-support-data produced by the RTE generator or a proprietary tool can contain information which is needed to support rapid prototyping. This is explained

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

in this step.

part of the RTE's own [BswImplementation](#page-119-0).

concepts as well.

chapter [10.3.](#page-177-0)

in chapter [10.5.](#page-187-0)

169 of 346

ARElement

0..1

McSupportData

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

«atpVariation» SwDataDefProps + additionalNativeTypeQualifier :NativeDeclarationString [0..1]

+resultingProperties 0..1

«atpVariation»

+ displayFormat :DisplayFormatString [0..1]

+ swValueBlockSize :Numerical [0..1]

+ swCalibrationAccess :SwCalibrationAccessEnum [0..1] + swImplPolicy :SwImplPolicyEnum [0..1] + swIntendedResolution :Numerical [0..1] + swInterpolationMethod :Identifier [0..1] + swIsVirtual :Boolean [0..1] «atpVariation»

+ stepSize :Float [0..1] + swAlignment :AlignmentType [0..1]

two cases:

170 of 346

McSwEmulationMethodSupport + category :Identifier + shortLabel :Identifier

+emulationSupport 0..\*

«atpVariation»

Identifiable

+mcVariableInstance 0..\*

«atpVariation,atpSplitable»

«atpVariation» Tags: vh.latestBindingTime = postBuild

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

«atpVariation»

RptSwPrototypingAccess

+flatMapEntry 0..1

0..\*

+mcDataAssignment

+ rptWriteAccess :RptAccessEnum A

«enumeration» SwCalibrationAccessEnum

«enumeration» RptEnablerImplTypeEnum

 readOnly notAccessible readWrite

 none rptEnablerRam rptEnablerRom rptEnablerRamAndRom

+ rptHookAccess :RptAccessEnum + rptReadAccess :RptAccessEnum

+resultingRptSwPrototypingAccess

+mcDataInstance

«enumeration» RptAccessEnum

«enumeration» RptPreparationEnum

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

 none protected enabled

0..1

0..\*

 none rptLevel1 rptLevel2 rptLevel3

<span id="page-169-0"></span>**Figure 10.1: Calibration Support Data attached to Implementation**

In general, MC support data must be generated for all data with measurement or calibration access in modules or components. For the methodology, we have to distinguish

• MC support data is generated by the RTE generator for those data, which are allocated also by the RTE (resp. the BSW Scheduler). For BSW modules, this means that those data need to be declared as [BswInternalBehav](#page-67-0)[ior](#page-67-0).perInstanceMemory. This is mandatory if calibration data need emulation

— AUTOSAR CONFIDENTIAL —

ARElement

SwSystemconstantValueSet

«atpVariation» Tags: vh.latestBindingTime = systemDesignTime

+ecucValue 1..\*

McDataInstance + arraySize :PositiveInteger [0..1] + displayIdentifier :McdIdentifier [0..1]

+ role :Identifier [0..1] + symbol :SymbolString [0..1]

«atpVariation,atpSplitable» +mcParameterInstance 0..\*

+subElement 0..\* {ordered}

ARElement

EcucModuleConfigurationValues

+measurableSystemConstantValues 0..\*

Implementation

«atpSplitable» +mcSupport 0..1

BswImplementation

+moduleDescription

AUTOSAR CP Release 4.3.1

EcucValueCollection

+ecuExtract 1

Identifiable

ARElement AtpBlueprint AtpBlueprintable FlatMap

AtpPrototype Identifiable

ARElement

ARElement AtpStructureElement System

RootSwCompositionPrototype

«atpSplitable» +flatMap 0..1

«atpVariation,atpSplitable»

+rootSoftwareComposition 0..1

FlatInstanceDescriptor + role :Identifier [0..1]

«atpVariation,atpSplitable» +instance 1..\*

RoleBasedMcDataAssignment + role :Identifier [0..1]

support - note that for measurement data within basic software there is no use

• MC support data are generated by any other tool if the data are allocated by the module or component itself, i.e. for [InternalBehavior](#page-66-0).[staticMemory](#page-67-1) and

case requiring BSW data allocation by the RTE resp. the BSW Scheduler.

<span id="page-170-0"></span>**[TPS\_BSWMDT\_04056] Multiplicity of [McSupportData](#page-170-1)** dThus in an ECU there will be at most one (generated) instance of [McSupportData](#page-170-1) for each [Implementation](#page-126-0)

> <span id="page-170-1"></span>Implementation artifact on an ECU. There shall be one such element related to the RTE implementation (if it owns MC data) and a separate one for each module or

> > ECU.

[McDataInstance](#page-174-0) \* aggr A data instance to be used for calibration.

Point.shortLabel

Point.shortLabel

[RptSupportData](#page-192-2) 0..1 aggr The rapid prototyping support data belonging to

**Table 10.1: McSupportData**

— AUTOSAR CONFIDENTIAL —

[McDataInstance](#page-174-0) \* aggr A data instance to be used for measurement.

\* aggr Describes the calibration method used by the

**Stereotypes:** atpVariation

RTE. This information is not needed for A2L generation, but to setup software emulation in the

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

\* ref Sets of system constant values to be transferred to the MCD system, because the system constants have been specified with "swCalibrationAccess" = readonly.

> this implementation. The aggregtion is «atpSplitable» because in case of an already exisiting BSW Implementation model, this description will be added later in the process,

namely at code generation time.

**Tags:** atp.Splitkey=rptSupportData

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Stereotypes:** atpSplitable

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport *Note* Root element for all measurement and calibration support data related to one

[InternalBehavior](#page-66-0).[constantMemory](#page-66-1)

component, which owns private MC data.

*Attribute Type Mul. Kind Note*

[McSwEmulation](#page-178-0) [MethodSupport](#page-178-0)

SwSystemconst antValueSet

instance: c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

*Class* **McSupportData**

*Base* ARObject

<span id="page-170-6"></span>emulationS upport

<span id="page-170-3"></span>mcParame terInstance

<span id="page-170-4"></span>mcVariable Instance

<span id="page-170-2"></span>measurabl eSystemC onstantVal ues

<span id="page-170-5"></span>rptSupport Data

171 of 346

<span id="page-171-0"></span>**[TPS\_BSWMDT\_04057] Self-contained MC support artifact** dIt is important to understand, that the M1 model of an [McSupportData](#page-170-1) element shall be a self-contained tree of XML elements witch can be given to an external tool without needing all the "upstream" descriptions. This rule cannot be expressed by the meta-model, it is part of the methodology. This means that all XML elements which are taken over from SWC and BSWM descriptions without change (e.g. data types) still have to be copied into an own artifact. Especially, the links to input variables of axis definitions must be modified

• The association to [FlatMap](#page-290-0) shall be handled in a way that it points to the actual ECU Flat Map, in order to provide a backward link to the actual sources of the

• In order to support software emulation of calibration data, a special reference to the description of the actual data in memory is needed (see [10.3\)](#page-177-0). However, this

• As indicated in figure [10.1,](#page-169-0) the elements under [McSupportData](#page-170-1) can still contain compile-time variation points. These need to be resolved in sync with the variants selected before compilation of the software, so that the generated A2L content corresponds to the actual code. Therefore, as long as the variants are not resolved, the variation points in the MC support artifact will depend on the system

• In order to support the functional modeling of measurement and calibration data, additional artifacts (based on meta-class [McFunction](#page-183-0)) are (optionally) needed

• In order to support particular rapid prototyping solutions, references to the description of communication behavior of the involved software components are

<span id="page-171-1"></span>**[TPS\_BSWMDT\_04058] [McSupportData](#page-170-1).[measurableSystemConstantValues](#page-170-2)** dIn addition to variables and parameters, also names and values of system constants may need to be transferred to an MCD tool in order to be displayed. These are modeled by the role [McSupportData](#page-170-1).[measurableSystemConstantValues](#page-170-2). Note that the values of system constants are also possibly subject to compile-time variation (not

The final A2L-generation is not part of AUTOSAR, but in order to get the complete picture, it should be mentioned, that in addition to the MC support data some further

• Output from the linker to find the actual memory addresses, as the MC support data will only contain the C-symbols. In addition, the actual (physical) memory

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

as to point to the corresponding elements within the [McSupportData](#page-170-1).

There are several exceptions from this rule:

data for documentation purposes.

is not relevant for A2L generation.

constants needed to resolve these variants.

as input to the A2L generator, see [10.4.](#page-182-0)

required, see chapter [10.5.](#page-187-0)

visible in the figure). c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

For details on variant handling refer to [\[1\]](#page-9-0).

information is required (see also [\[4\]](#page-9-3)) :

c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

172 of 346

segments must be found from the linker output in cases where the address is not global. Note that the abstract sections defined by [MemorySection](#page-142-0) do not

• Driver specific access information (so called IF-DATA sections) needed by the MC system as part of the A2L-file. These are described in a special non-AUTOSAR data format and shall be generated by the driver modules, e.g. XCP.

• Via the AUTOSAR meta-class [AliasNameSet](#page-276-0) (see [\[7\]](#page-9-6)) one can provide alternative names as identifiers for the A2L data which could be used by the A2L generator to supersede names given by the MC support data. One possible use case is to resolve name conflicts of system constants which may happen if [SwSys](#page-318-2)[temconst](#page-318-2) names are to be copied to the A2L file out of different [ARPackage](#page-275-1)s

(this kind of name conflict cannot be resolved by a [FlatMap](#page-290-0)).

types are converted into A2L which are coded as C-enums.[1](#page-172-1)

<span id="page-172-0"></span>**10.2 Attributes for McSupportData**

[ties](#page-175-0).additionalNativeTypeQualifier.

tools.

173 of 346

• Administrative data for the A2L-File which are nor delivered by AUTOSAR.

• It is up to the A2L generator (and possibly project specific configuration) how data

Figure [10.2](#page-173-0) and the following class tables show the attributes which are to be attached to the [McSupportData](#page-170-1) in order to support measurement and calibration by external

<span id="page-172-1"></span><sup>1</sup>This is indicated by the string "enum" as part of the [McDataInstance](#page-174-0).[resultingProper-](#page-175-0)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

deliver this information.

+flatMapEntry 0..1

McSupportData

McDataInstance

«atpVariation» SwDataDefProps

+resultingProperties 0..1

+ arraySize :PositiveInteger [0..1] + displayIdentifier :McdIdentifier [0..1]

+ additionalNativeTypeQualifier :NativeDeclarationString [0..1] + displayFormat :DisplayFormatString [0..1]

+ swValueBlockSize :Numerical [0..1]

<span id="page-173-0"></span>SwBitRepresentation + bitPosition :Integer [0..1] + numberOfBits :Integer [0..1]

**Figure 10.2: Attributes of MC Support Data**

Note that [McSupportData](#page-170-1) is a list of calibration elements (parameters) and measurement elements (variables) in which the component hierarchy has been removed. All elements of the list are described by meta-class [McDataInstance](#page-174-0). This meta-class allows to define arrays and structures, but is does not need a type-prototype-pattern,

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+swBitRepresentation 0..1

SwCalprmAxisSet ARElement

+ stepSize :Float [0..1] + swAlignment :AlignmentType [0..1] + swCalibrationAccess :SwCalibrationAccessEnum [0..1] + swImplPolicy :SwImplPolicyEnum [0..1] + swIntendedResolution :Numerical [0..1] + swInterpolationMethod :Identifier [0..1] + swIsVirtual :Boolean [0..1] «atpVariation»

AtpBlueprint AtpBlueprintable BaseType SwBaseType

> +swRecordLayout 0..1

because it is not designed for reuse on M1:

+baseType 0..1

SwRecordLayout

174 of 346

SwVariableRefProxy

«atpVariation» Tags: vh.latestBindingTime = postBuild

> + role :Identifier [0..1] + symbol :SymbolString [0..1]

«atpVariation,atpSplitable»

+mcParameterInstance 0..\*

+subElement 0..\* {ordered}

«atpVariation»

+swHostVariable 0..1

Identifiable

0..\* +mcVariableInstance

«atpVariation,atpSplitable»

AUTOSAR CP Release 4.3.1

ARElement AtpBlueprint AtpBlueprintable CompuMethod

Identifiable

FlatInstanceDescriptor + role :Identifier [0..1]

ARElement

ARElement AtpBlueprint AtpBlueprintable DataConstr

Unit + factorSiToUnit :Float [0..1] + offsetSiToUnit :Float [0..1]

+unit 0..1

«enumeration» SwCalibrationAccessEnum

 readOnly notAccessible readWrite

+swCalprmAxisSet

+dataConstr 0..1

+unit 0..1

0..1

+compuMethod

0..1

instance into an array of data. The attribute determines the size of the array in terms of

ASAP2 DISPLAY\_IDENTIFIER attribute.

Flat Map. This allows to trace back to the original specification of the generated data instance. This link shall be added by the RTE generator mainly

• The McDataInstance may represent an array or struct in which only the subElements correspond to FlatMap

• The McDataInstance may represent a task local buffer for rapid prototyping access which is different from the "main instance"

used for measurement access.

the description of calibration data structures published by the RTE generator. This is used to support emulation methods inside the ECU, it is

0..1 ref Reference to the corresponding entry in the ECU

The reference is optional because

0..1 aggr Reference to the corresponding data instance in

not required for A2L generation.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

for documentation purposes.

entries.

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport *Note* Describes the specific properties of one data instance in order to support measurement and/or calibration of this data instance.

as identifier and for display by the MC system.

• Its shortName is copied from the ECU Flat map (if applicable) and will be used

• The category is copied from the corresponding data type (ApplicationDataType

number of elements.

McdIdentifier 0..1 attr An optional attribute to be used to set the ASAM

• The symbol is the one used in the programming language. It will be used to find out the actual memory address by the final generation tool with the help of

if defined, otherwise ImplementationDataType) as far as applicable.

It is assumed that in the M1 model this part and all the aggregated and referred

elements (with the exception of the Flat Map and the references from ImplementationElementInParameterInstanceRef and McAccessDetails) are completely generated from "upstream" information. This means, that even if an element like e.g. a CompuMethod is only used via reference here, it will be copied into the M1 artifact which holds the complete McSupportData for a given Implementation.

arraySize PositiveInteger 0..1 attr The existence of this attribute turns the data

<span id="page-174-0"></span>The most important attributes are:

linker generated information.

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

[FlatInstanceDes](#page-289-0)

[Implementation](#page-181-0) [ElementInPara](#page-181-0) [meterInstanceR](#page-181-0)

[ef](#page-181-0)

[criptor](#page-289-0)

displayIde ntifier

flatMapEnt

<span id="page-174-1"></span>instanceIn Memory

175 of 346

ry

*Class* **McDataInstance**

0..1 aggr Refers to "upstream" information on how the RTE

\* aggr An assignment between McDataInstances. This

0..1 aggr These are the generated properties resulting from

0..1 aggr Describes the implemented accessibility of data

Prototyping

<span id="page-175-3"></span>role Identifier 0..1 attr An optional attribute to be used for additional

[RptImplPolicy](#page-195-0) 0..1 aggr Describes the implemented code preparation for

[McDataInstance](#page-174-0) \* aggr This relation indicates, that the target element is

scheme.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

based bypassing.

**Stereotypes:** atpVariation

uses this data instance. Use Case: Rapid

supports the indication of related McDataElement implementing the of ?RP global buffer", ?RP global measurement buffer", ?RP enabler flag".

decisions taken by the RTE generator for the actually implemented data instance. Only those properties are relevant here, which are needed for

the measurement and calibration system.

and modes by the rapid prototyping tooling.

information on the role of this data instance, for example in the context of rapid prototyping.

rapid prototyping at data accesses for a hook

part of a "struct" which is given by the source element. This information will be used by the final

**Tags:** vh.latestBindingTime=preCompileTime

generator to set up the correct addressing

*Attribute Type Mul. Kind Note*

[McDataAccess](#page-189-1)

[RoleBasedMcD](#page-190-2) [ataAssignment](#page-190-2)

[SwDataDefProp](#page-313-0)

[RptSwPrototypi](#page-193-1) [ngAccess](#page-193-1)

[Details](#page-189-1)

[s](#page-313-0)

<span id="page-175-2"></span>mcDataAc cessDetail

mcDataAs signment

<span id="page-175-0"></span>resultingPr operties

resultingR ptSwProtot ypingAcce

rptImplPoli

<span id="page-175-1"></span>subElemen t (ordered)

176 of 346

ss

cy

s

address during final generation of the MC

configuration data (e.g. "A2L" file) . It shall be the name of the element in the programming language such that it can be identified in linker generated

In case the McDataInstance is part of composite data in the programming language, the symbol String may include parts denoting the element context, unless the context is given by the symbol attribute of an enclosing McDataInstance. This means in particular for the C language that the "." character shall be used as a separator between the name of a "struct" variable the name of one of

The symbol can differ from the shortName in case

It is an optional attribute since it may be missing in case the instance represents an element (e.g. a single array element) which has no name in the

of generated C data declarations.

*Attribute Type Mul. Kind Note*

c*()*

177 of 346

<span id="page-176-2"></span>symbol SymbolString 0..1 attr This String is used to determine the memory

information.

its elements.

linker map.

**Table 10.2: McDataInstance**

An [McDataInstance](#page-174-0) may represent the root of a nested composite of arrays and/or structs. This is modeled by adding appropriate [subElement](#page-175-1)s. In this case, the attribute [McDataInstance](#page-174-0).[symbol](#page-176-2) shall be set only for those elements which actually are visible in the linker map. This should be always the case for the the root element of

<span id="page-176-3"></span>**[constr\_4062] Mandatory symbol for [McDataInstance](#page-174-0) root** d [McDataInstance](#page-174-0)s directly aggregated in [McSupportData](#page-170-1) must have a valid [McDataInstance](#page-174-0).[symbol](#page-176-2).

<span id="page-176-0"></span>**[TPS\_BSWMDT\_04059] Granularity of [McDataInstance](#page-174-0).[subElement](#page-175-1)s** dNote that it is possible to e.g. define single array elements or struct elements as to be measured or calibrated (the referencing mechanism used in the [FlatInstanceDescriptor](#page-289-0) is capable of stating array indexes). In this case one needs to define one [McDataIn](#page-174-0)[stance](#page-174-0) representing the globally visible C-array or -struct (and stating its symbol) and appropriate [subElement](#page-175-1)s for the nested elements to be measured and link these el-

such a composite (otherwise its address cannot be assigned via the linker map):

ements to the individual [FlatInstanceDescriptor](#page-289-0)s. c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

<span id="page-176-1"></span>**[TPS\_BSWMDT\_04060] [McDataInstance](#page-174-0).[resultingProperties](#page-175-0)** dThe figure also shows the meta-classes of the typical elements which might be attached to an [McDataInstance](#page-174-0) via its [SwDataDefProps](#page-313-0). These elements (and their further detailing, which is not shown here) are used in the same way as in the SWCT (see [\[6\]](#page-9-5)) though, as already mentioned, it is expected that the support data will contain copies

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

of the elements found in the SWC- and BSWM-descriptions which refer to each other

<span id="page-177-1"></span>**[TPS\_BSWMDT\_04114] Using the hierarchical structuring of [McDataIn](#page-174-0)[stance](#page-174-0).[subElement](#page-175-1)s** dThe structure of the [subElement](#page-175-1)s shall follow the structure of the corresponding [ApplicationDataType](#page-277-1) respectively [Implementation-](#page-294-0)[DataType](#page-294-0). The value of the symbol attribute of the [subElement](#page-175-1)s shall exist and it shall reflect the symbol of the [subElement](#page-175-1) only (as opposed to reflecting the full

<span id="page-177-2"></span>**[TPS\_BSWMDT\_04115] Use of indexing for array element of [subElement](#page-175-1)s** d[Mc-](#page-174-0)[DataInstance](#page-174-0)s have to be created for those array elements that are accessed by MCD in separate and these have to be put as [subElement](#page-175-1)s under an [McDataIn](#page-174-0)[stance](#page-174-0) representing the whole array. The symbol of the [subElement](#page-175-1) shall contain

The RTE generator provides several methods to allocate calibration data in a way, that they can be emulated by software on the ECU during an online calibration procedure, see [\[13\]](#page-9-12) for a more detailed description. If such an emulation is configured, the calibration data changed during online calibration are "emulated" by e.g. a Complex Driver, but the access to these data by the functional software is still handled by the RTE. In order to generate or configure the emulation code of e.g. the Complex Driver, the RTE generator has to publish a detailed description of the data structure of the calibration data and supporting elements which directly correspond to its C-code. This information is created by the RTE generator as part the [BswInternalBehavior](#page-67-0) of its own

BSWMD, namely by defining local data descriptions as had been shown earlier.

the BSWMD of the using module, see figure [6.15.](#page-106-1))

tures (see [\[13\]](#page-9-12) for details).

class tables.

178 of 346

(Note: These local data descriptions should not be mixed up with the input defining the calibration data from the perspective of the module or component using the data. These are for example given as [BswInternalBehavior](#page-67-0).perInstanceMemory in

The generated data descriptions of the RTE are an M1 model of [DataPrototype](#page-284-1)s based on [ImplementationDataType](#page-294-0)s using the "normal" meta-model elements. But in addition the RTE generator has to provide an information on the so-called calibration method which it actually uses and how this relates to the generated data struc-

This is expressed by the meta-class [McSwEmulationMethodSupport](#page-178-0) which for convenience is attached to the [McSupportData](#page-170-1) as shown in figure [10.3](#page-178-1) and the next two

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

combined symbol starting from the root element). c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

<span id="page-177-0"></span>**10.3 Support for Software Emulation of Calibration Data**

the array index in the C-notation, e.g [4]. c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

in a self-contained manner. c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

ARElement

McSupportData

Implementation

«atpSplitable» +mcSupport 0..1

McSwEmulationMethodSupport + category :Identifier + shortLabel :Identifier

«atpVariation»

+emulationSupport 0..\*

AutosarDataPrototype VariableDataPrototype

+staticMemory 0..\*

+referenceTable 0..1

<span id="page-178-0"></span>+romLocation 1

+ramLocation 1

+baseReference 0..1

AtpStructureElement

«atpVariation,atpSplitable»

InternalBehavior

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

«atpVariation,atpSplitable»

+constantMemory 0..\*

*Base* ARObject

179 of 346

<span id="page-178-1"></span>AutosarDataPrototype ParameterDataPrototype

emulation method in a Complex Driver.

*Class* **McSwEmulationMethodSupport**

always needed:

*Attribute Type Mul. Kind Note*

McParameterElementGroup + shortLabel :Identifier

+elementGroup 0..\*

published by the RTE generator and can be used e.g. to generate the corresponding

According to the actual method given by the category attribute, not all attributes are

Note: For single/double pointered method the group locations are implicitly accessed via the reference table and their location can be found from the initial values in the M1 model of the respective pointers. Therefore, the description of elementGroups is not needed in these cases. Likewise, for double pointered method the reference table

> shall correspond to the symbols of the ECU configuration parameter for the calibration method of the RTE, and can include vendor specific

**Tags:** xml.sequenceOffset=-90

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Figure 10.3: Describing the Software Emulation Method for Calibration Data**

• double pointered method: only baseReference is mandatory • single pointered method: only referenceTable is mandatory

• initRam method: only elementGroup(s) are mandatory

description can be accessed via the M1 model under baseReference.

category Identifier 1 attr Identifies the actual method. The possible names

— AUTOSAR CONFIDENTIAL —

methods.

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport *Note* This denotes the method used by the RTE to handle the calibration data. It is

AUTOSAR CP Release 4.3.1

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

> Provides the possible names for the category. This could include vendor specific methods.

> > RteCalibrationSupport : EcucEnumerationParamDef defaultValue = NONE

the actual RTE code. Depending on the category, this information maybe required to set up the

0..1 ref Refers to the base pointer in case of the double-pointered method.

0..1 ref Refers to the pointer table in case of the single-pointered method.

<span id="page-179-2"></span>**Tags:** xml.sequenceOffset=-100

1 ref Refers to the RAM location of this parameter

1 ref Refers to the ROM location of this parameter

**Tags:** xml.sequenceOffset=-100

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

group. To be used for the init-RAM method.

group. To be used for the init-RAM method.

emulation code.

shortLabel Identifier 1 attr Assigns a name to this element.

shortLabel Identifier 1 attr Assigns a name to this element.

straints hold for the attributes of [McSwEmulationMethodSupport](#page-178-0):

**Table 10.3: McSwEmulationMethodSupport**

**Table 10.4: McParameterElementGroup**

<span id="page-179-0"></span>**[TPS\_BSWMDT\_04061] [McSwEmulationMethodSupport](#page-178-0).[category](#page-293-0)** dThe value of [McSwEmulationMethodSupport](#page-178-0).[category](#page-293-0) can either correspond to the enumeration value of the RTE configuration parameter RteCalibrationSupport (namely DOUBLE\_POINTERED, SINGLE\_POINTERED or INITIALIZED\_RAM, see [\[13\]](#page-9-12)), or it can be chosen differently in order to denote a vendor specific method. c

**[constr\_4044] Content of [McSwEmulationMethodSupport](#page-178-0)** d The following con-

• If [category](#page-293-0) is INITIALIZED\_RAM, one or more [elementGroup](#page-179-5)s must exist.

**[TPS\_BSWMDT\_04062] Upstream reference for emulation support** dFor a full support of software emulation, we also need a relation between the "upstream" parameter

— AUTOSAR CONFIDENTIAL —

• If [category](#page-293-0) is DOUBLE\_POINTERED, a [baseReference](#page-179-3) must exist.

• If [category](#page-293-0) is SINGLE\_POINTERED, a [referenceTable](#page-179-4) must exist.

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport *Note* Denotes a group of calibration parameters which are handled by the RTE as one data

\* aggr Denotes the grouping of calibration parameters in

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-107-0)

[McParameterEl](#page-179-2) [ementGroup](#page-179-2)

[VariableDataPr](#page-107-0)

*Class* **McParameterElementGroup**

[VariableDataPr](#page-107-0)

[ParameterData](#page-107-1) [Prototype](#page-107-1)

*Attribute Type Mul. Kind Note*

structure.

[ototype](#page-107-0)

*Base* ARObject

<span id="page-179-6"></span>*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

ramLocatio

romLocatio

n

n

<span id="page-179-1"></span>c*()*

180 of 346

[ototype](#page-107-0)

[ototype](#page-107-0)

<span id="page-179-3"></span>baseRefer ence

<span id="page-179-5"></span>elementGr oup

<span id="page-179-4"></span>referenceT able

ARElement

McSupportData

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

AtpStructureElement Identifiable

ImplementationElementInParameterInstanceRef

«atpVariation» +subElement

ImplementationDataTypeElement

+target 1

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Implementation

«atpSplitable» +mcSupport 0..1

McSwEmulationMethodSupport + category :Identifier + shortLabel :Identifier

«atpVariation»

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

> +subElement 0..\* {ordered}

<span id="page-180-0"></span>**Figure 10.4: Reference to the Implemented Data needed for Emulation**

— AUTOSAR CONFIDENTIAL —

«atpVariation»

+emulationSupport 0..\*

BswImplementation

description (represented by an entry in the ECU Flat Map) and the actually implemented code element. This is shown in figure [10.4.](#page-180-0) The required reference [Imple](#page-181-0)[mentationElementInParameterInstanceRef](#page-181-0) is attached to [McDataInstance](#page-174-0). This is mainly done for convenience, as [McDataInstance](#page-174-0) is generated in the same step and already refers to the Flat Map. This part of the meta-model assumes, that the RTE generator uses [ImplementationDataType](#page-294-0)s to describe the implemented data structures and that each implemented parameter element is part of a group, thus resulting in a [ImplementationDataTypeElement](#page-295-0) as the target of the reference. c

*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

AtpStructureElement InternalBehavior

«atpVariation,atpSplitable»

+constantMemory 0..\*

BswInternalBehavior

ParameterDataPrototype

+context 1

+perInstanceParameter 0..\*

«atpVariation,atpSplitable»

+behavior 1

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

DataPrototype AutosarDataPrototype

> ARElement AtpType

ImplementationDataType + dynamicArraySizeProfile :String [0..1] + typeEmitter :NameToken [0..1]

AtpBlueprint AtpBlueprintable

AutosarDataType

+type 1 {redefines atpType}

181 of 346

«isOfType»

AUTOSAR CP Release 4.3.1

Identifiable

«atpVariation»

McDataInstance + arraySize :PositiveInteger [0..1] + displayIdentifier :McdIdentifier [0..1]

+instanceInMemory 0..1

«atpVariation,atpSplitable»

+ role :Identifier [0..1] + symbol :SymbolString [0..1]

0..\* {ordered}

+subElement 0..\* {ordered}

+mcParameterInstance 0..\*

*Class* **ImplementationElementInParameterInstanceRef**

"instance ref" is needed.

*Attribute Type Mul. Kind Note*

*Base* ARObject

<span id="page-181-2"></span>context [ParameterData](#page-107-1)

<span id="page-181-1"></span>target [Implementation](#page-295-0)

[nt](#page-295-0)

[instanceInMemory](#page-174-1). c*()*

<span id="page-181-4"></span>constraint:

tified.

182 of 346

[Prototype](#page-107-1)

[DataTypeEleme](#page-295-0)

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport *Note* Describes a reference to a particular ImplementationDataTypeElement instance in

in the implementation description of a software data structure.

<span id="page-181-0"></span>the context of a given ParameterDataPrototype. Thus it refers to a particular element

Use Case: The RTE generator publishes its generated structure of calibration parameters in its BSW module description using the "constantMemory" role of ParameterDataPrototypes. Each ParameterDataPrototype describes a group of single calibration parameters. In order to point to these single parameters, this

Note that this class follows the pattern of an InstanceRef but is not implemented based on the abstract classes because the ImplementationDataType isn't either, especially because ImplementationDataTypeElement isn't derived from AtpPrototype.

1 ref The referred data element.

**Table 10.5: ImplementationElementInParameterInstanceRef**

<span id="page-181-3"></span>**[constr\_4034] Target and context of MC emulation reference** d Within one [Im](#page-181-0)[plementationElementInParameterInstanceRef](#page-181-0), the [target](#page-181-1) must refer to a sub-element of the [ParameterDataPrototype](#page-107-1) which is referred as [context](#page-181-2). c*()*

If the elements to be measured or calibrated are part of arrays or structs, it is important to define the references in a consistent and complete way for all sub-elements involved in order to avoid ambiguities. Since the [ImplementationElementInParam](#page-181-0)[eterInstanceRef](#page-181-0) allows to define only one context element, we need the following

**[constr\_4061] Completeness of MC emulation reference** d If an [McDataInstance](#page-174-0) in the role of a [subElement](#page-175-1) of another [McDataInstance](#page-174-0) specifies an [instanceIn-](#page-174-1)[Memory](#page-174-1), then the containing [McDataInstance](#page-174-0) must also specify an [instanceIn-](#page-174-1)[Memory](#page-174-1). The [target](#page-181-1) of the latter (i.e. upper level) [instanceInMemory](#page-174-1) must be identical (including array index, if defined) to the [context](#page-181-2) of the first (i.e. lower level)

Without this constraint, it would be possible to define a reference to an inner element of nested arrays/structs without that the corresponding global C variable could be iden-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

1 ref The context for the referred element.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

<span id="page-182-0"></span>**10.4 Support for Functional Modeling of Measurement and Cali-**

The "A2L" description format for measurement and calibration data allows to associate the data with so-called *functions* in order to guide the calibration engineer in handling

Such functions are mainly logical constructs and do not necessarily match to software objects like modules or components in the sense of AUTOSAR. However, since it is the goal of measurement and calibration support of AUTOSAR to be able to generate A2L descriptions from AUTOSAR XML descriptions, the AUTOSAR meta-model also

**[TPS\_BSWMDT\_04078] Semantics of [McFunction](#page-183-0)** d The meta-class [McFunction](#page-183-0) together with associated [McFunctionDataRefSet](#page-185-2)s can be used to define the association of measurement and/or calibration data in a software system to a logical function in various roles. In addition, it allows to structure such functions hierarchically.

Note that [McFunction](#page-183-0) is an [ARElement](#page-275-2) so it can be used to define standalone artifacts which strictly speaking do not belong to any particular BSWMD. Nonetheless this part of the meta-model is described in this document because it belongs to the overall

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

a large number of such data (see description of the keyword FUNCTION in [\[22\]](#page-10-4)).

<span id="page-182-1"></span>provides the means to define such functions in the sense of A2L.

**bration**

c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

183 of 346

support for measurement and calibration.

McFunction

«atpVariation» McFunctionDataRefSet

Identifiable

«atpSplitable» +refCalprmSet 0..1

+subFunction 0..\*

Tags:

+inMeasurementSet 0..1

«atpSplitable»

+flatMapEntry 0..1

> «atpVariation» Tags: vh.latestBindingTime = postBuild

<span id="page-183-0"></span>**Figure 10.5: Meta-model for [McFunction](#page-183-0)**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport *Note* Represents a functional element to be used as input to support measurement and

*Base* [ARElement,](#page-275-2) ARObject, CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

• assign calibration parameters to a logical function • assign measurement variables to a logical function

• structure functions hierarchically

PackageableElement, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

[McFunctionData](#page-185-2)

[RefSet](#page-185-2)

**Tags:** atp.recommendedPackage=McFunctions

vh.latestBindingTime = preCompileTime

«atpSplitable»

ARElement AtpBlueprint AtpBlueprintable

calibration. It is used to

FlatInstanceDescriptor

«atpSplitable»

0..\*

+instance 1..\*

FlatMap

*Class* **McFunction**

<span id="page-183-1"></span>defCalprm Set

184 of 346

«atpVariation,atpSplitable»

+ role :Identifier [0..1]

+flatMapEntry

«atpSplitable» +defCalprmSet 0..1

AUTOSAR CP Release 4.3.1

«atpSplitable»

+locMeasurementSet 0..1

ARElement

Identifiable

0..\* +mcVariableInstance

«atpVariation,atpSplitable»

McDataInstance

«atpSplitable»

0..\*

McSupportData

+ arraySize :PositiveInteger [0..1] + displayIdentifier :McdIdentifier [0..1]

+mcDataInstance

+ role :Identifier [0..1] + symbol :SymbolString [0..1]

+mcParameterInstance 0..\*

«atpVariation,atpSplitable»

0..1 aggr Refers to the set of adjustable data (= calibration parameters) defined in this function.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** atp.Splitkey=variationPoint.shortLabel

**Stereotypes:** atpSplitable

xml.sequenceOffset=10

«atpSplitable»

+outMeasurementSet 0..1

0..1 aggr Refers to the set of measurable input data for this

0..1 aggr Refers to the set of measurable local data in this

0..1 aggr Refers to the set of measurable output data from

0..1 aggr Refers to the set of adjustable data (= calibration parameters) referred by this function.

**Tags:** atp.Splitkey=variationPoint.shortLabel

**Tags:** atp.Splitkey=variationPoint.shortLabel

**Tags:** atp.Splitkey=variationPoint.shortLabel

**Tags:** atp.Splitkey=variationPoint.shortLabel

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=subFunction

xml.sequenceOffset=60

xml.sequenceOffset=20

enclosing function.

xml.sequenceOffset=60

xml.sequenceOffset=50

xml.sequenceOffset=30

function.

function.

this function.

[McFunction](#page-183-0) \* ref A sub-function that is seen as part of the

**Table 10.6: McFunction**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Attribute Type Mul. Kind Note*

[McFunctionData](#page-185-2)

[McFunctionData](#page-185-2)

[McFunctionData](#page-185-2)

[McFunctionData](#page-185-2)

[RefSet](#page-185-2)

[RefSet](#page-185-2)

[RefSet](#page-185-2)

[RefSet](#page-185-2)

<span id="page-184-1"></span>inMeasure mentSet

<span id="page-184-3"></span>locMeasur ementSet

<span id="page-184-2"></span>outMeasur ementSet

<span id="page-184-0"></span>refCalprm Set

<span id="page-184-4"></span>subFunctio

185 of 346

n

*Class* **atpVariation McFunctionDataRefSet**

<span id="page-185-2"></span>• either by entries in a FlatMap

various representation of the data.

*Attribute Type Mul. Kind Note*

[stanceDescriptor](#page-289-0) or [McDataInstance](#page-174-0):

McSupport has been generated.

McSupport data for A2L generation.

c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

186 of 346

[FlatInstanceDes](#page-289-0)

[criptor](#page-289-0)

**Tags:** vh.latestBindingTime=preCompileTime

Support

given

*Base* ARObject

<span id="page-185-3"></span>flatMapEnt

<span id="page-185-4"></span>mcDataIns tance

ry

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::Rpt

*Note* Refers to a set of data assigned to an McFunction in a particular role. The data are

• or by data instances that are part of MC support data.

one to use depends on the process and tool environment.

These two possibilities are exclusive within a given McFunctionDataRefSet. Which

The set is subject to variability because the same functional model may be used with

measured variable.

[McDataInstance](#page-174-0) \* ref Refers to a data instance within MC support data

**Table 10.7: McFunctionDataRefSet**

<span id="page-185-0"></span>**[TPS\_BSWMDT\_04087] Scope of [McFunctionDataRefSet](#page-185-2)s** dIt should be noted that [McFunctionDataRefSet](#page-185-2)s can refer to the data either via instances of [FlatIn-](#page-289-0)

• The first possibility, i.e. the association via a [FlatMap](#page-290-0) allows to define [McFunc](#page-183-0)[tion](#page-183-0)s rather early in the project on ECU or even System level before the actual

• The second possibility, the association to [McDataInstance](#page-174-0)s allows to define (or transform) [McFunction](#page-183-0)s for usage in a self-contained manner together with the

<span id="page-185-1"></span>**[TPS\_BSWMDT\_04088] Usage of [McFunction](#page-183-0)** d Since the use cases for [McFunc](#page-183-0)[tion](#page-183-0) are considered as rather project specific and the specification how to generate

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=flatMapEntry

xml.sequenceOffset=10

or measured variable.

**Stereotypes:** atpSplitable

xml.sequenceOffset=20

**Tags:** atp.Splitkey=mcDataInstance

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

\* ref Refers to an entry in a FlatMap that is part of the

set, for example a calibration parameter or

that is part of the set, i.e. a calibration parameter

A2L does not belong to AUTOSAR, not all possible constraints on the attributes and association owned by [McFunction](#page-183-0) are specified in this document. Especially it is not standardized, how instances of [McFunction](#page-183-0)s have to be derived from an M1 model

**[constr\_4067] Exclusive usage of data references in [McFunctionDataRefSet](#page-185-2)** d The roles [McFunctionDataRefSet](#page-185-2).[flatMapEntry](#page-185-3) and [McFunctionDataRef-](#page-185-2)[Set](#page-185-2).[mcDataInstance](#page-185-4) shall be used exclusively within one [McFunctionDataRef-](#page-185-2)[Set](#page-185-2) and one [McFunction](#page-183-0). This means, all instance of [McFunctionDataRefSet](#page-185-2) aggregated by one [McFunction](#page-183-0) shall use the same and only one of the two kinds of

<span id="page-186-1"></span>**[constr\_4068] Semantics of [McFunctionDataRef-](#page-185-2)**

• An [McFunctionDataRefSet](#page-185-2) aggregated in the role of [McFunction](#page-183-0).[de](#page-183-1)[fCalprmSet](#page-183-1) or [McFunction](#page-183-0).[refCalprmSet](#page-184-0) shall only refer to [FlatIn](#page-289-0)[stanceDescriptor](#page-289-0)s that can be traced down to a [ParameterDataProto](#page-107-1)[type](#page-107-1) and are declared for calibration access i.e. have an associated [Sw-](#page-313-0)[DataDefProps](#page-313-0).[swCalibrationAccess](#page-315-1) set to [readWrite](#page-311-3) or [readOnly](#page-311-4).

• An [McFunctionDataRefSet](#page-185-2) aggregated in the role of [McFunction](#page-183-0).[inMea](#page-184-1)[surementSet](#page-184-1), [McFunction](#page-183-0).[outMeasurementSet](#page-184-2) or [McFunction](#page-183-0).[locMea](#page-184-3)[surementSet](#page-184-3) shall only refer to [FlatInstanceDescriptor](#page-289-0)s that can be traced down to either a [VariableDataPrototype](#page-107-0), an [ArgumentDataPro](#page-277-2)[totype](#page-277-2) or a [ModeDeclarationGroupPrototype](#page-43-0) and are declared as measurable i.e. have an associated [SwDataDefProps](#page-313-0).[swCalibrationAccess](#page-315-1) set

• An [McFunctionDataRefSet](#page-185-2) aggregated in the role of [McFunction](#page-183-0).[defCal](#page-183-1)[prmSet](#page-183-1) or [McFunction](#page-183-0).[refCalprmSet](#page-184-0) shall only refer to [McDataInstance](#page-174-0)s that are declared for calibration access i.e. are aggregated in the role [McSup-](#page-170-1)

• An [McFunctionDataRefSet](#page-185-2) aggregated in the role of [McFunction](#page-183-0).[inMea](#page-184-1)[surementSet](#page-184-1), [McFunction](#page-183-0).[outMeasurementSet](#page-184-2) or [McFunction](#page-183-0).[locMea](#page-184-3)[surementSet](#page-184-3) shall only refer to [McDataInstance](#page-174-0)s that are declared as measurable i.e. are aggregated in the role [McSupportData](#page-170-1).[mcVariableIn-](#page-170-4)

Older versions of the meta-model didn't contain the meta-class [McFunction](#page-183-0) but there was already the possibility to specify the name of a function associated with a data object by the attribute [SwDataDefProps](#page-313-0).mcFunction. This had serious limitations

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-186-2"></span>**[constr\_4069] Semantics of [McFunctionDataRefSet](#page-185-2).[mcDataInstance](#page-185-4)** d

of AUTOSAR software components or modules. c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

<span id="page-186-0"></span>Still some constraints are considered as mandatory:

referencing their data. c*()*

to [readOnly](#page-311-4).

[stance](#page-170-4).

[portData](#page-170-1).[mcParameterInstance](#page-170-3).

c*()*

c*()*

187 of 346

**[Set](#page-185-2).flatInstanceDescriptor** d

as is was neither possible to define input data to a function, nor to define more than one function associated with some data, nor to define sub-functions. For backward compatibility reasons this possibility still exists but the attribute has been tagged as

The AUTOSAR meta-model supports the description of a software system that include rapid prototyping scenarios of Application Software Components. The high level part of such a description is done with the help of the meta-class [RapidPrototypingSce-](#page-302-1)

So far this "high level" description of rapid prototyping is not a topic for the BSWMDT. However some special solutions for rapid prototyping require a direct access to RTE internal data buffers that are used to hold the data for communication between software

• The rapid prototyping implementation (which could run on an external ECU or as a Complex Driver on the same ECU) may directly[2](#page-187-1) access the RTE data buffers

• The rapid prototyping functionality may be embedded in the RTE itself. In this case, external data access is needed to monitor the data as well as to switch between the "prototyping" and the "original" behavior of the RTE for a particular

in a similar way as it is done from an MCD system (e.g. via an XCP driver)

In order to configure a rapid prototyping system that works according to the solutions outlined above, some knowledge on the RTE internal data buffers has to be provided to external tools in a similar way as for MCD access. Therefore the meta-classes below [McSupportData](#page-170-1) are used for this purpose too. Several extensions to these

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-187-0"></span>**10.5 McSupportData for Rapid Prototyping**

[nario](#page-302-1), see [\[6\]](#page-9-5) for documentation.

data access point.

meta-classes are needed for these use cases.

"directly" means not via an RTE API or an RTE hook function

obsolete.

components:

<span id="page-187-1"></span>2

188 of 346

McSupportData

Identifiable

+ symbol :CIdentifier

«atpVariation»

«atpVariation»

+rptExecutableEntity 1..\*

+rptExecutableEntityEvent 1..\*

RptComponent

«atpVariation» +rptComponent 1..\*

AUTOSAR CP Release 4.3.1

Identifiable

+mcVariableInstance

0..\*

+mcDataAssignment

 0..\* «atpVariation,atpSplitable»

+subElement

McDataInstance + arraySize :PositiveInteger [0..1] + displayIdentifier :McdIdentifier [0..1]

+mcDataInstance

0..\*

«atpVariation»

RoleBasedMcDataAssignment + role :Identifier [0..1]

+ role :Identifier [0..1] + symbol :SymbolString [0..1]

Identifiable

«atpVariation» +rptWrite \*

«atpVariation» +rptRead \*

0..\*

0..\*

RptSwPrototypingAccess

+ rptWriteAccess :RptAccessEnum A

«enumeration» RptExecutionControlEnum

+ rptHookAccess :RptAccessEnum + rptReadAccess :RptAccessEnum

A

+resultingRptSwPrototypingAccess 0..1

0..\* {ordered} +rptImplPolicy 0..1 +rptImplPolicy 0..1

Identifiable

RptExecutableEntity

+mcDataAssignment

+mcDataAssignment

 none conditional

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«enumeration» RptEnablerImplTypeEnum

RptImplPolicy + rptEnablerImplType :RptEnablerImplTypeEnum + rptPreparationLevel :RptPreparationEnum

> none rptEnablerRam rptEnablerRom rptEnablerRamAndRom

**Figure 10.6: Extension of [McSupportData](#page-170-1) for Rapid Prototyping**

<span id="page-188-0"></span>**[TPS\_BSWMDT\_04094] Details of [McDataInstance](#page-174-0) for rapid prototyping** d Especially for the prototyping of a [RunnableEntity](#page-304-0) with implicit communication, typically more than one RTE internal buffer needs to be accessed and it needs to be described

This information can be provided (for example generated) by setting the references in [McDataInstance](#page-174-0).[mcDataAccessDetails](#page-175-2). The base of these references shall be the ECU Extract to which also the RTE implementation belongs for which the [McSup-](#page-170-1)

— AUTOSAR CONFIDENTIAL —

what kind of data access and what RTE event is associated with each buffer.

«enumeration» RptAccessEnum

«enumeration» RptServicePointEnum none enabled

RptExecutableEntityProperties

+ rptExecutionControl :RptExecutionControlEnum + rptServicePoint :RptServicePointEnum A

+ maxRptEventId :PositiveInteger + minRptEventId :PositiveInteger

+rptExecutableEntityProperties 1

+ rptEventId :PositiveInteger

Identifiable

1..\*

+rptServicePointPost

RptSupportData

«atpSplitable» +rptSupportData 0..1

RptServicePoint + serviceId :PositiveInteger + symbol :CIdentifier

«atpVariation» +rptServicePoint 1..\*

1..\*

+rptServicePointPre

«enumeration» RptPreparationEnum

RptExecutableEntityEvent

 none rptLevel1 rptLevel2 rptLevel3

[portData](#page-170-1) is meant (see also constraint below).

 none protected enabled

189 of 346

In addition to this, the attribute [McDataInstance](#page-174-0).[role](#page-175-3) may be used to add more information on the particular role of this data instance. Note the the content of this

<span id="page-189-2"></span>**[constr\_4073] [McDataAccessDetails](#page-189-1) shall refer to one ECU Extract** d Within one given [McDataAccessDetails](#page-189-1), all instances of [System](#page-323-0) referenced as the base of any [McDataAccessDetails](#page-189-1).rol[eMcDataAccessDetails](#page-189-1) or as the base of any [Mc-](#page-189-1)[DataAccessDetails](#page-189-1).rol[eMcDataAccessDetails](#page-189-1) shall be identical and of [cat-](#page-293-0)

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport *Note* This meta-class allows to attach detailed information about the usage of a data buffer

Note that the SwComponentPrototype, the RunnableEntity and the

rteEvent [RTEEvent](#page-302-0) 1..\* iref The RTE event used to receive the data via this

**Table 10.8: McDataAccessDetails**

<span id="page-189-0"></span>**[TPS\_BSWMDT\_04095] Relationships between [McDataInstance](#page-174-0)s** d In the case that rapid prototyping is embedded in the RTE, several [McDataInstance](#page-174-0)s are needed which have relationships to each other. For example, there could be a buffer holding the "original" data, a buffer holding the "replacement" data coming from a prototype implementation and a data instance holding the "switch" for switching between normal

The meta-class [RoleBasedMcDataAssignment](#page-190-2) offers the possibility to express the relationships between such associated RTE data formally and use them as input to configure external software. Note that the meta-model is rather generic at this point in order to allow project specific use cases. Therefore the values of the attribute [Role-](#page-190-2)

• The value mainInstance of this attribute shall be used to characterize the relation to that particular [McDataInstance](#page-174-0) that represent the main instance of this data buffer - i.e. the one that would be normally displayed in an MCD system.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[BasedMcDataAssignment](#page-190-2).[role](#page-190-3) are not standardized except one:

buffer.

[VariableAccess](#page-325-0) 1..\* iref The VariableAccess for which the data buffer is used.

Use Case: Direct memory access to RTE internal buffers for rapid prototyping. In case of implicit communication, the various task local buffers need to be identified in

VariableDataPrototype are implicitly given be the referred instances of RTEEvent and

<span id="page-189-1"></span>by the RTE to a corresponding McDataInstance.

relation to RTE events and variable access points.

attribute is not standardized. c*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

[egory](#page-293-0) ECU\_EXTRACT. c*()*

*Base* ARObject

and replacement functionality.

c*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

190 of 346

variableAc cess

*Class* **McDataAccessDetails**

VariableAccess.

*Attribute Type Mul. Kind Note*

*Class* **RoleBasedMcDataAssignment**

have relationships to each other.

*Attribute Type Mul. Kind Note*

[RptExecutionCo](#page-198-2)

points in time. c*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

<span id="page-190-1"></span>according semantic are standardized.

191 of 346

[ntext](#page-198-2)

standardized.

*Base* ARObject

executionC ontext

mcDataIns tance

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport *Note* This meta-class allows to define links that specify logical relationships between single

[McDataInstance](#page-174-0) \* ref The target of the assignment.

<span id="page-190-3"></span>role Identifier 0..1 attr Shall be used to specify the role of the assigned

**Table 10.9: RoleBasedMcDataAssignment**

<span id="page-190-0"></span>**[TPS\_BSWMDT\_04096] Split between different use cases of [McSupportData](#page-170-1)** d It should be noted that the aggregation of [McDataInstance](#page-174-0) by [McSupportData](#page-170-1) is splitable. This allows to keep the data description for MCD use cases and rapid prototyping use cases in separate artifacts and also to generate them at a different

In the case that rapid prototyping is embedded in the RTE, different kinds of [Mc-](#page-174-0)[DataInstance](#page-174-0)s are needed. To describe the kind of the memory to which the [Mc-](#page-174-0)[DataInstance](#page-174-0) relates, the attribute [role](#page-175-3) is used. To describe the relationships between different kinds of [McDataInstance](#page-174-0)s or other elements the [RoleBasedMc-](#page-190-2)[DataAssignment](#page-190-2).[role](#page-190-3) attribute is used. Basically the role values can be defined project specific but for the use case of rapid prototyping several role values and the

**[TPS\_BSWMDT\_04159] Standardized values of attribute [RoleBasedMcDataAs](#page-190-2)[signment](#page-190-2).[role](#page-190-3)** d For the use case of rapid prototyping several role values and the

— AUTOSAR CONFIDENTIAL —

the assignment.

<span id="page-190-2"></span>McDataInstances. The details on the existence and semantics of such links are not

Possible Use Case: Rapid Prototyping solutions in which additional communication buffers and switches are implemented in the RTE that allow to switch between the usage of the original and the bypass buffers. The different buffers and the switch can be represented by McDataInstances (in order to be accessed by MC tools) which

> \* ref Determines the executionContext in which the McDataInstance describing a local (e.g Task-Local) buffer of a gobal buffer is valid.

> > The standardized roles of the

• RpEnablerFlag

• BufferOf

• GlobalMeasurementBuffer

• RpRunnableDisablerFlag

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

data instance in relation to the instance that owns

RoleBasedMcDataAssignment.role attribute are:

Specifies the relationship between a global buffer holding the data value used by ECU SW and the memory location which used by the MCD System to access the value for subsequent measurement pur-

Specifies the relationship between a global buffer holding a [inout](#page-41-3) [argument](#page-283-3) of a [ClientServerOperation](#page-283-2) and the data value used by ECU SW and the memory location which used by the RP tool or

Specifies the relationship between a global buffer holding a [inout](#page-41-3) [argument](#page-283-3) of a [ClientServerOperation](#page-283-2) and the data value used by ECU SW and the memory location which used by the RP tool or

Specifies the relationship between a rapid prototyping global buffer holding the data value written / read by the RP tool and the memory location which used by the RTE holding the value used for communi-

Specifies the relationship between a rapid prototyping global buffer holding the data value for a [inout](#page-41-3) [argument](#page-283-3) of a [ClientServer-](#page-283-2)[Operation](#page-283-2) written / read by the RP tool for the IN direction and the memory location which used by the RTE holding the value used for

Specifies the relationship between a rapid prototyping global buffer holding the data value for a [inout](#page-41-3) [argument](#page-283-3) of a [ClientServer-](#page-283-2)[Operation](#page-283-2) written / read by the RP tool for the OUT direction and the memory location which used by the RTE holding the value used for

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in ROM. This is used for run-time enabling/dis-

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in ROM for the IN direction of an [inout](#page-41-3) [ar](#page-283-3)[gument](#page-283-3) of a [ClientServerOperation](#page-283-2). This is used for runtime

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in ROM for the OUT direction of an [inout](#page-41-3) [argument](#page-283-3) of a [ClientServerOperation](#page-283-2). This is used for runtime

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in RAM. This is used for run-time enabling/dis-

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in RAM for the IN direction of an [inout](#page-41-3) [ar](#page-283-3)[gument](#page-283-3) of a [ClientServerOperation](#page-283-2). This is used for runtime

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in RAM for the OUT direction of an [inout](#page-41-3) [argument](#page-283-3) of a [ClientServerOperation](#page-283-2). This is used for runtime

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag controlling the execution of [ExecutableEn-](#page-72-1)

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

communication from/to other software component instances.

communication from/to other software component instances.

abling the bypass.

abling the bypass.

[tity](#page-72-1)s

enabling/disabling the bypass.

enabling/disabling the bypass.

enabling/disabling the bypass.

enabling/disabling the bypass.

— AUTOSAR CONFIDENTIAL —

poses before replacement by the RP generated value.

MCD System to access the originally IN value.

MCD System to access the originally OUT value.

cation from/to other software component instances.

according semantic are standardized and described in the following table[:10.10.](#page-191-0) c

*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

[Buffer](#page-191-1)

[BufferIn](#page-191-2)

[BufferOut](#page-191-3)

<span id="page-191-4"></span>[RptGlobalBuffer](#page-191-4)

<span id="page-191-5"></span>[RptGlobalBufferIn](#page-191-5)

<span id="page-191-6"></span>[RptGlobalBufferOut](#page-191-6)

<span id="page-191-7"></span>[RptRomEnablerFlag](#page-191-7)

<span id="page-191-8"></span>[RptRomEnablerFlagIn](#page-191-8)

<span id="page-191-9"></span>[RptRomEnablerFlagOut](#page-191-9)

<span id="page-191-10"></span>[RptRamEnablerFlag](#page-191-10)

<span id="page-191-11"></span>[RptRamEnablerFlagIn](#page-191-11)

<span id="page-191-12"></span>[RptRamEnablerFlagOut](#page-191-12)

[Flag](#page-191-13)

192 of 346

<span id="page-191-13"></span>[RptRunnableDisabler-](#page-191-13)

<span id="page-191-1"></span>[RptGlobalMeasurement-](#page-191-1)

<span id="page-191-2"></span>[RptGlobalMeasurement-](#page-191-2)

<span id="page-191-3"></span>[RptGlobalMeasurement-](#page-191-3)

<span id="page-191-0"></span>*role Explanation*

Specifies the relationship to the memory location implementing the service point stimulation enabler flag. This is used for run-time en-

Specifies the relationship from a [McDataInstance](#page-174-0) describing a implicit communication buffer to the [McDataInstance](#page-174-0) describing a

abling/disabling the stimulation by the service point.

**Table 10.10: [RoleBasedMcDataAssignment](#page-190-2).[role](#page-190-3) values**

<span id="page-192-1"></span>**10.6.1 Rapid Prototyping support for software components or basic software**

The meta class [RptSupportData](#page-192-2) provides the infrastructure to describe the implemented Rapid Prototyping support in a software component or basic software module(s). Thereby it is possible, that the Rapid Prototyping is locally implemented in a software component or basic software module for the software entity itself or in case of RTE that the Rapid Prototyping support is implemented on the demand of the [Rapid-](#page-302-1)[PrototypingScenario](#page-302-1) for the integration of the respective software components or

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::Rpt

*Note* Root element for rapid prototyping support data related to one Implementation artifact

to elements provided for McSupportData.

*Attribute Type Mul. Kind Note*

[RptExecutionCo](#page-198-2)

on an ECU, in particular the RTE. The rapid prototyping support data may reference

[RptComponent](#page-193-2) 1..\* aggr Description of components for which rapid

[RptServicePoint](#page-200-0) 1..\* aggr This aggregation represents the collection of

**Table 10.11: RptSupportData**

— AUTOSAR CONFIDENTIAL —

RptSuportData

1..\* aggr Defines a environment for the execution of ExecutableEntites. Blah

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

prototyping support is implemented.

**Tags:** vh.latestBindingTime=preCompileTime

service points associated with the enclosing

**Tags:** vh.latestBindingTime=preCompileTime

global buffer.

<span id="page-192-0"></span>**10.6 Rapid Prototyping support data**

<span id="page-192-3"></span>[RptStimEnabler](#page-192-3)

<span id="page-192-4"></span>[ImplicitBuffer](#page-192-4)

**modules**

basic software modules.

*Base* ARObject

executionC ontext

<span id="page-192-5"></span>rptCompon

<span id="page-192-6"></span>rptService Point

193 of 346

ent

*Class* **RptSupportData**

<span id="page-192-2"></span>Support

[ntext](#page-198-2)

<span id="page-193-1"></span>1 attr The related data element can be modified using a post-build hooking tool. An ENABLED VariableDataPrototype is implicitly

1 attr The related data element can be used as input for

1 attr The related data element can be used as output

\* aggr Reference to related McDataElement describing

the "RP runnable disabler flag".

**Stereotypes:** atpVariation

rapid prototyping at data accesses.

1..\* aggr ExecutableEntity instance which can be bypassed.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[RptImplPolicy](#page-195-0) 0..1 aggr Describes the implemented code preparation for

**Table 10.13: RptComponent**

<span id="page-193-0"></span>**[TPS\_BSWMDT\_04160] [RptComponent](#page-193-2) represents a software component or basic software module** d [RptComponent](#page-193-2) describes a software component or basic software module (e.g. a CDD) for which rapid prototyping support is implemented. c

— AUTOSAR CONFIDENTIAL —

the implementation of "RP global buffer", "RP global measurement buffer", "RP enabler flag" and

**Tags:** vh.latestBindingTime=preCompileTime

least suitable MC read points are created.

for bypass functionality by RP tool. The data element must be prepared to rptLevel2 and related write service points are present.

bypass functionality by RP tool. If rptImplPolicy is not specified then RTE generation must ensure at

READABLE/WRITABLE.

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::Rpt

<span id="page-193-2"></span>**Table 10.12: RptSwPrototypingAccess**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::Rpt

*Note* Description of component instance for which rapid prototyping support is

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Note* Describes the accessibility of data and modes by the rapid prototyping tooling.

*Class* **RptSwPrototypingAccess**

[RptAccessEnu](#page-199-1)

[RptAccessEnu](#page-199-1)

[RptAccessEnu](#page-199-1)

*Attribute Type Mul. Kind Note*

Support

*Base* ARObject

[m](#page-199-1)

[m](#page-199-1)

[m](#page-199-1)

*Class* **RptComponent**

Support

implemented.

[RoleBasedMcD](#page-190-2) [ataAssignment](#page-190-2)

[RptExecutableE](#page-194-2)

[ntity](#page-194-2)

*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

*Attribute Type Mul. Kind Note*

rptHookAc cess

rptReadAc cess

rptWriteAc cess

mcDataAs signment

rpImplPolic

<span id="page-193-3"></span>rptExecuta bleEntity

194 of 346

y

MeasurementCalibrationSupport:: RoleBasedMcDataAssignment

MeasurementCalibrationSupport:: McDataInstance + arraySize :PositiveInteger [0..1] + displayIdentifier :McdIdentifier [0..1]

+mcDataInstance 0..\*

+ role :Identifier [0..1]

+ role :Identifier [0..1] + symbol :SymbolString [0..1]

Identifiable

Identifiable

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

**Figure 10.7: Meta-model for the usage of [RptServicePoint](#page-200-0)**

<span id="page-194-0"></span>**[TPS\_BSWMDT\_04161] [RptExecutableEntity](#page-194-2) represents a [ExecutableEn](#page-72-1)[tity](#page-72-1) with rapid prototyping support** d The [RptExecutableEntity](#page-194-2) describes a [ExecutableEntity](#page-72-1) for which rapid prototyping support is implemented. c

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::Rpt

*Note* This describes a ExecutableEntity instance which can be bypassed.

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

[RptExecutableE](#page-195-1) [ntityEvent](#page-195-1)

[ataAssignment](#page-190-2)

[ataAssignment](#page-190-2)

+mcDataAssignment

0..\*

<span id="page-194-2"></span>1..\* aggr ExecutableEntity event instance activation the owning RptExecutableEntity.

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

\* aggr read access to a variable

\* aggr write access to a variable

entry point.

symbol CIdentifier 1 attr The symbol describing this ExecutableEntity's

**Table 10.14: RptExecutableEntity**

<span id="page-194-1"></span>**[TPS\_BSWMDT\_04162] [RptExecutableEntityEvent](#page-195-1) represents a [RTEEvent](#page-302-0) or [BswEvent](#page-90-0) for with rapid prototyping support** d The [RptExecutableEnti](#page-195-1)[tyEvent](#page-195-1) describes a instance of a [RTEEvent](#page-302-0) or [BswEvent](#page-90-0) for which rapid prototyping support is implemented. This means typically that Service Function calls be-

— AUTOSAR CONFIDENTIAL —

RptServicePoint

RptExecutableEntityEvent

«atpVariation»

Identifiable RptExecutableEntity + symbol :CIdentifier

+ serviceId :PositiveInteger + symbol :CIdentifier

*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

<span id="page-194-5"></span>rptExecuta bleEntityEv

ent

195 of 346

*Class* **RptExecutableEntity**

Support

<span id="page-194-3"></span>rptRead [RoleBasedMcD](#page-190-2)

<span id="page-194-4"></span>rptWrite [RoleBasedMcD](#page-190-2)

+rptServicePointPre 1..\* +rptServicePointPost 1..\*

+ rptEventId :PositiveInteger

+rptExecutableEntityEvent 1..\*

AUTOSAR CP Release 4.3.1

Identifiable

<span id="page-195-1"></span>1..\* ref This describes the context in which the event of the executable entity is executed.

and "stimulation enabler flag"

The possible roles of the

\* aggr Reference to related McDataElements describing

• RpRunnableDisablerFlag"

1 aggr Describes the implemented code preparation for

the implementation of ?RP runnable disabler flag"

RoleBasedMcDataAssignment.role attribute are:

rapid prototyping at ExecutableEntity invocation.

RptExecutableEvent for service based bypassing.

for a RTEEvent / BswEvent of a bypassed

for a RTEEvent / BswEvent of a bypassed

1 attr For Level 2 or Level3 this property determines

1 attr Mandates RP preparation level for access to

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

how the RTE implements the additional ?RP

VariableDataPrototype within generated RTE

fore and after the call of the [ExecutableEntity](#page-72-1) implementing the activation by the

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::Rpt

*Note* This describes a ExecutableEntity event instance which can be bypassed.

rptEventId PositiveInteger 1 attr RPT event id used for service points call.

[RptImplPolicy](#page-195-0) 0..1 aggr Describes the RptImplPolicy of a

<span id="page-195-0"></span>**Table 10.15: RptExecutableEntityEvent**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::RPTScenario *Note* Describes the code preparation for rapid prototyping at data accesses.

*Attribute Type Mul. Kind Note*

[RptEnablerImpl](#page-195-2) [TypeEnum](#page-195-2)

[RptPreparation](#page-196-1)

*Enumeration* **RptEnablerImplTypeEnum**

[Enum](#page-196-1)

[RptServicePoint](#page-200-0) 1..\* ref This describes the applicable Post Service Points

[RptServicePoint](#page-200-0) 1..\* ref This describes the applicable Pre Service Points

enabler" flag.

implementation.

<span id="page-195-2"></span>**Table 10.16: RptImplPolicy**

— AUTOSAR CONFIDENTIAL —

ExecutableEntity.

ExecutableEntity.

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

[RTEEvent](#page-302-0) or [BswEvent](#page-90-0). c*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

*Attribute Type Mul. Kind Note*

*Class* **RptExecutableEntityEvent**

[RptExecutionCo](#page-198-2)

[RoleBasedMcD](#page-190-2) [ataAssignment](#page-190-2)

[RptExecutableE](#page-196-0) [ntityProperties](#page-196-0)

Support

[ntext](#page-198-2)

executionC ontext

mcDataAs signment

rptExecuta bleEntityPr operties

rptImplPoli

rptService PointPost

rptService PointPre

rptEnablerI mplType

rptPreparat ionLevel

196 of 346

*Class* **RptImplPolicy**

*Base* ARObject

cy

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::

*Note* Describes the required / implemented usage of enabler flags for data access in the

The RTE generator implements both the RAM and ROM "RP enabler".

"RP enabler" is implemented as a calibrateable ROM variable.

<span id="page-196-1"></span>**Table 10.17: RptEnablerImplTypeEnum**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::

*Note* Determines the RP preparation level for access to VariableDataPrototypes within

rptLevel1 The RTE implementation uses an ?RP global buffer" for measurement and

rptLevel2 As rpLevel1 but the RTE implementation also uses both ?RP enabler flag" to

<span id="page-196-2"></span>rptLevel3 As rpLevel2 but the RTE implementation also uses "RP global measurement

<span id="page-196-0"></span>**Table 10.18: RptPreparationEnum**

*Note* Describes the code preparation for rapid prototyping at ExecutableEntity invocation.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

buffer" to record the original ECU-generated value in addition to the RP value.

RptSupport

none No "RP enabler" is implemented.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=2

the generated RTE implementation.

none No RP preparation for VariableDataPrototype.

post-build hooking purposes.

**Tags:** atp.EnumerationValue=1

permit RP overwrite at run-time.

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

*Package* M2::AUTOSARTemplates::SWComponentTemplate::RPTScenario

*Class* **RptExecutableEntityProperties**

*Attribute Type Mul. Kind Note*

*Base* ARObject

197 of 346

**Tags:** atp.EnumerationValue=0

"RP enabler" is implemented as a RAM variable

code.

*Enumeration* **RptPreparationEnum**

*Literal Description*

RptSupport

*Literal Description*

rptEnabler Ram

rptEnabler RamAndRom

rptEnabler Rom

service points. This attribute is relevant, if dedicated id range shall be applied to the ExecutableEntitys of a software component or

service points. This attribute is relevant, if dedicated id range shall be applied to the ExecutableEntitys of a software component or

PositiveInteger 1 attr Highest RPT event id useable for RTE generated

PositiveInteger 1 attr Lowest RPT event id useable for RTE generated

<span id="page-197-0"></span>generator.

**Table 10.19: RptExecutableEntityProperties**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::

conditional The ExecutableEntity is only executed when the rapid prototyping disable flag is

none The ExecutableEntity is executed without specific rapid prototyping condition.

<span id="page-197-1"></span>**Table 10.20: RptExecutionControlEnum**

*Note* Specifies whether the invocation of ExecutableEntitys due to activation of specific RteEvents/BswEvents requires the insertion of Service Points.

**Table 10.21: RptServicePointEnum**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Note* Determines rapid prototyping preparation of a ExecutableEntity.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::RPTScenario

enabled Enables generation of service points by the RTE generator.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

none No Service Points are requested.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

specific ExecutableEntitys.

specific ExecutableEntitys.

1 attr This attribute specifies the rapid prototyping control of the executable

1 attr Enables generation of service points by the RTE

*Attribute Type Mul. Kind Note*

[RptExecutionCo](#page-197-0) [ntrolEnum](#page-197-0)

[RptServicePoint](#page-197-1)

*Enumeration* **RptExecutionControlEnum**

RptSupport

NOT set.

*Enumeration* **RptServicePointEnum**

*Literal Description*

198 of 346

[Enum](#page-197-1)

*Literal Description*

maxRptEv entId

minRptEve

rptExecutio nControl

rptService Point

ntId

<span id="page-198-0"></span>**10.6.2 Differentiation of execution contexts**

«atpVariation» Tags: vh.latestBindingTime = postBuild

> +subElement 0..\* {ordered}

«atpVariation»

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

199 of 346

*Class* **RptExecutionContext**

Support

<span id="page-198-2"></span>• OSTask

*Attribute Type Mul. Kind Note* – – – – –

• communication buffer usage

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

Identifiable

**Figure 10.8: Meta-model for [RptExecutionContext](#page-198-2)**

<span id="page-198-1"></span>**[TPS\_BSWMDT\_04163] [RptExecutionContext](#page-198-2) represents a common environment for a set of [RptExecutableEntity](#page-194-2)s or McDatainstances** d The [Rp](#page-198-2)[tExecutionContext](#page-198-2) represents a common environment for a set of [RptExe](#page-194-2)[cutableEntity](#page-194-2)s or McDatainstances. This common environment is qualified by the identical OSTask context and a identical set of implicit communication buffers. c

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::Rpt

*Note* Defines a environment for the execution of ExecutableEntites which is qualified by

**Table 10.22: RptExecutionContext**

With the means of [RptExecutionContext](#page-198-2)s its possible to denote the temporary validity of [McDataInstance](#page-174-0)s describing implicit communication buffers. This is im-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+mcDataInstance 0..\*

RptExecutableEntityEvent

McSupportData

McDataInstance + arraySize :PositiveInteger [0..1] + displayIdentifier :McdIdentifier [0..1]

«atpVariation,atpSplitable»

RoleBasedMcDataAssignment

+ role :Identifier [0..1] + symbol :SymbolString [0..1]

+mcVariableInstance 0..\*

+ role :Identifier [0..1]

+mcDataAssignment 0..\*

+mcDataAssignment 0..\*

+ rptEventId :PositiveInteger

AUTOSAR CP Release 4.3.1

Identifiable

Identifiable

RptExecutionContext

+executionContext 1..\*

+executionContext

0..\*

+executionContext 1..\*

RptSupportData

«atpSplitable» +rptSupportData 0..1

portant if the identical implicit communication buffer is reused during a sequence of [RunnableEntity](#page-304-0)s. In this case the [McDataInstance](#page-174-0)s describing implicit communication buffers holds the value of different global buffers at different point of times. For example the same OSTask can be split into several sub-sequences where the usage of the implicit communication buffers changes between the sub-sequences. This is the case when the content of the implicit buffer (previously used by a [RunnableEntity](#page-304-0) is written back to the global buffer and after wards fill by the value of an other global buffer in order to be used by a successor [RunnableEntity](#page-304-0). Please note that the validity of [RptExecutionContext](#page-198-2)s can even overlap (with respect to execution time) since not necessarily the whole implicit communication buffers set used for sub-sequence in a

<span id="page-199-0"></span>**[TPS\_BSWMDT\_04164] Description of implicit communication buffers** d The [Mc-](#page-174-0)[DataInstance](#page-174-0) describing a implicit communication buffers shall reference the [Mc-](#page-174-0)[DataInstance](#page-174-0) describing the global buffer with a [RoleBasedMcDataAssignment](#page-190-2)

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::Rpt

<span id="page-199-1"></span>**Table 10.23: RptSwPrototypingAccess**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::

*Note* Determines the access rights to a data object with respect to rapid prototyping.

— AUTOSAR CONFIDENTIAL —

1 attr The related data element can be modified using a post-build hooking tool. An ENABLED VariableDataPrototype is implicitly

1 attr The related data element can be used as input for

1 attr The related data element can be used as output

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

least suitable MC read points are created.

for bypass functionality by RP tool. The data element must be prepared to rptLevel2 and related write service points are present.

bypass functionality by RP tool. If rptImplPolicy is not specified then RTE generation must ensure at

READABLE/WRITABLE.

*Note* Describes the accessibility of data and modes by the rapid prototyping tooling.

where the [role](#page-190-3) attribute is set to [ImplicitBuffer](#page-192-4). c*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

OSTask changes at such a point.

*Class* **RptSwPrototypingAccess**

[RptAccessEnu](#page-199-1)

[RptAccessEnu](#page-199-1)

[RptAccessEnu](#page-199-1)

*Attribute Type Mul. Kind Note*

Support

*Base* ARObject

[m](#page-199-1)

[m](#page-199-1)

[m](#page-199-1)

*Enumeration* **RptAccessEnum**

*Literal Description*

RptSupport

enabled The related data element is accessible by RP tool.

**Tags:** atp.EnumerationValue=0 none The related data element is not accessible by RP tool.

**Tags:** atp.EnumerationValue=1

rptHookAc cess

rptReadAc cess

rptWriteAc cess

200 of 346

service point. This symbol is used for post-build

this case VDP specific.

+mcDataInstance

+mcDataAssignment

pA\_dA\_Original : McDataInstance

buffer for original value

:RoleBasedMcDataAssignment role = RpGlobalMeasurementBuffer

global master data of the RTE, usually also used as measurement buffer

protected The data element is known to the RP tool however its usage for RP can be restricted. Use case: limitation based on access rights

<span id="page-200-0"></span>**Table 10.24: RptAccessEnum**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::Rpt

serviceId PositiveInteger 1 attr Unique ID (Range: 0 ... 65535) representing the

symbol CIdentifier 1 attr Complete symbol of the function implementing the

**Table 10.25: RptServicePoint**

The following examples illustrate the usage of the [McDataInstance](#page-174-0)s and the [RoleBasedMcDataAssignment](#page-190-2)s with the [role](#page-190-3) attribute values according [\[TPS\\_BSWMDT\\_04159\]](#page-190-1) to describe the different locations in memory with their re-

+mcDataInstance

service point.

globalDataA : McDataInstance

:RoleBasedMcDataAssignment role = ImplicitBuffer

Comp2\_Bypass\_pA\_dA : McDataInstance

RptExecutableEntityEvent RP global buffer, in

+mcDataInstance

+mcDataAssignment

**Figure 10.9: Example about Level3 RPT support implementation**

— AUTOSAR CONFIDENTIAL —

+mcDataAssignment

:RoleBasedMcDataAssignment role = RpGlobalBuffer

> Rte\_Buf\_TaskA\_DataA : McDataInstance

implicit communication buffer Global measurement

<span id="page-200-1"></span>Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

hooking purposes.

*Note* Description of a Service Point implemented for rapid prototyping. *Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

lationships and specific meaning for an rapid prototyping tooling.

+executionContext

**Tags:** atp.EnumerationValue=2

*Class* **RptServicePoint**

Support

*Attribute Type Mul. Kind Note*

Comp2\_Run1 : RptExecutableEntity

ContextTaskA : RptExecutionContext

+executionContext

201 of 346

+rptExecutableEntityEvent

possible data instances in case of an level3 rapid prototyping preparation and usage of implict communication.

Comp2\_Run1\_Ev1 :

Figure [10.9](#page-200-1) shows the description of the rapid prototyping support created for the [RunnableEntity](#page-304-0) "'Comp2\_Run1"' which had original a [dataReadAccess](#page-305-2) and a [dataWriteAccess](#page-306-1) to [dataElement](#page-309-2) "'dA"' in [PRPortPrototype](#page-300-1) "'pA"'. The requested rapid prototype support was [rptLevel3](#page-196-2). For the communication of the data value to other components the RTE implements the variable "'globalDataA"' and describes it as [McDataInstance](#page-174-0). Typically this is also the normal buffer used for measurement. The [RunnableEntity](#page-304-0) is described by [RptExecutableEntity](#page-194-2) Comp2\_Run1 and this references the [McDataInstance](#page-174-0) "'globalDataA"' in the roles [rptRead](#page-194-3) and [rptWrite](#page-194-4) to document the [dataReadAccess](#page-305-2) and [dataWriteAc-](#page-306-1)

The access for the rapid prototype tooling is provided by the RP global buffer "'Comp2\_Bypass\_pA\_dA"' which his as well described as [McDataInstance](#page-174-0) referencing the [McDataInstance](#page-174-0) "'globalDataA"' with the [RoleBasedMcDataAs-](#page-190-2)

In this example the RTE uses distinct implicit communication buffers and the according buffer is described as well by an [McDataInstance](#page-174-0) "'Rte\_Buf\_TaskA\_DataA"' with the [RoleBasedMcDataAssignment](#page-190-2).[role](#page-190-3) = [ImplicitBuffer](#page-192-4) to indicate that this buffer the RP global buffer. For the [rptLevel3](#page-196-2) support it's required that the RTE provides an additional location in memory, where the original value produced by the [RunnableEntity](#page-304-0) can be accessed. This RP global measurement buffer is described by a [McDataInstance](#page-174-0) pA\_dA\_Original and linked by [RoleBasedMcDataAssignment](#page-190-2).[role](#page-190-3) = RpGlobalMeasurementBuffer to the RP

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[cess](#page-306-1) of the original [RunnableEntity](#page-304-0).

[signment](#page-190-2).[role](#page-190-3) = [RptGlobalBuffer](#page-191-4).

global buffer.

202 of 346

Comp2\_Bypass\_pA\_dA :McDataInstance

+mcVariableInstance

Comp2\_Bypass\_pA\_dA\_EnableRam : McDataInstance

+mcVariableInstance

+mcDataInstance

:McSupportData

:RoleBasedMcDataAssignment role = RpRamEnablerFlag

+mcDataAssignment

<span id="page-202-0"></span>**Figure 10.10: Example about Level3 enabler**

Figure [10.10](#page-202-0) shows the according enabler flags required for the [rptLevel3](#page-196-2) rapid prototyping support. Thereby the the [McDataInstance](#page-174-0) describing the RP global

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

RAM enabler for data access

Comp2\_Run1 :RptExecutableEntity

Comp2\_Run1\_Ev1 : RptExecutableEntityEvent

Comp2\_Run1\_Ev1\_Disabler : McDataInstance

+mcVariableInstance

+mcDataInstance

:RoleBasedMcDataAssignment role = RpRunnableDisablerFlag

runnable disabler flag

+mcDataAssignment

+rptExecutableEntityEvent

buffer is referencing the

203 of 346

RP global buffer, in this case VDP specific.

AUTOSAR CP Release 4.3.1

Comp2\_Bypass\_pA\_dA\_EnableRom : McDataInstance

+mcParameterInstance

+mcDataInstance

:RoleBasedMcDataAssignment role = RpRomEnablerFlag

+mcDataAssignment

ROM enabler for data access

globalDataA : McDataInstance

global master data of the RTE, usually also used as measurement buffer

+rptRead +rptWrite

+mcDataInstance

+mcDataAssignment

+mcDataInstance

+mcDataAssignment

Comp2\_Run1 : RptExecutableEntity

Comp2\_Run1\_Ev1 : RptExecutableEntityEvent

> ContextTaskA : RptExecutionContext

+executionContext

+executionContext

204 of 346

+rptExecutableEntityEvent

:RoleBasedMcDataAssignment role = RpGlobalMeasurementBuffer

> pA\_dA\_Original : McDataInstance

Global measurement buffer for original value

**Figure 10.11: Example about optimized RPT support implementation**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Joint implicit communication buffer and RP global buffer.

Comp2\_Bypass\_pA\_dA\_TaskA : McDataInstance

:RoleBasedMcDataAssignment role = RpGlobalBuffer

+rptSupportData

:McDataInstance role = RptRamEnablerFlag

:RoleBasedMcDataAssignment role = RptRunnableDisablerFlag

:RoleBasedMcDataAssignment role = RptGlobalBuffer

:RoleBasedMcDataAssignment role = RptGlobalMeasurementBuffer

:RoleBasedMcDataAssignment role = ImplicitBuffer

:RoleBasedMcDataAssignment

+mcVariableInstance +mcDataAssignment

**Figure 10.12: Example about RptComponent usage**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+mcDataInstance +mcDataInstance

+mcDataAssignment

+mcDataInstance

:RoleBasedMcDataAssignment

:RoleBasedMcDataAssignment role = RptRomEnablerFlag

:McSupportData :RptSupportData

+mcDataInstance

+mcDataInstance

Comp2\_Bypass\_pA\_dA : McDataInstance

+mcVariableInstance

+mcVariableInstance

+mcVariableInstance

+mcVariableInstance

+mcParameterInstance

+mcVariableInstance

205 of 346

Rte\_Buf\_TaskA\_DataA : McDataInstance

globalDataA : McDataInstance

+mcDataInstance

+mcDataInstance

+mcDataInstance

pA\_dA\_Original : McDataInstance

Comp2\_Run1\_Ev1\_Disabler : McDataInstance

Comp2\_Bypass\_pA\_dA\_EnableRam : McDataInstance

Comp2\_Bypass\_pA\_dA\_EnableRom : McDataInstance

AUTOSAR CP Release 4.3.1

+mcDataAssignment

+mcDataAssignment

+mcDataAssignment

+mcDataAssignment

Comp2 : RptComponent

Comp2\_Run1 : RptExecutableEntity

+rptExecutableEntity

+rptRead

+rptWrite

Comp2\_Run1\_Ev1 : RptExecutableEntityEvent

+rptExecutableEntityEvent

<span id="page-205-0"></span>**11 BSW Variant Handling**

<span id="page-205-1"></span>**11.1 BSW Interface Variation Points**

models maintainable. c*[\(RS\\_BSWMD\\_00049\)](#page-18-12)*

<span id="page-205-3"></span>or alternative function arguments:

*[\(RS\\_BSWMD\\_00049\)](#page-18-12)*

206 of 346

two compile-time variants just for a single argument.

handling in AUTOSAR see [\[1\]](#page-9-0)).

The BSWMDT includes variation points which allow to describe a set of variants of a BSW module or cluster by a single XML artifact (for general information on variant

<span id="page-205-2"></span>**[TPS\_BSWMDT\_04063] BSW Interface Variation Points** dThe variation points in the scope of [BswModuleDescription](#page-29-2) with latestBindingTime = [preCompileTime](#page-281-0) allow to declare variable sets of optional documentation, communication interfaces, dependencies, triggers and mode groups as part of one BSW module description, see figures [11.1](#page-206-0) and [11.2.](#page-206-1) Further variation points in this hierarchy with can be bound at compile-time are not allowed in order to keep the meta-model and the resulting M1

If for example one wants to specify two variants of a module which handles a certain C-function argument either as a 16 bit or as a 32 bit type respectively and this needs to be bound at compile-time, this is possible by variation of the associations to [BswModuleEntry](#page-34-1), but is is not possible to declare a single [BswModuleEntry](#page-34-1) with

However, at an earlier stage of development it is possible to include this kind of additional variability into Blueprints of [BswModuleEntry](#page-34-1)-s (see [\[9\]](#page-9-8)). This is especially useful if a BSWMD is used to represent an SWS of the AUTOSAR standard, since interfaces are specified here on the level of Blueprints, i.e. they still contain optional

**[TPS\_BSWMDT\_04090] Variation Points for [BswModuleEntry](#page-34-1) arguments** dIt is possible to declare a [BswModuleEntry](#page-34-1).[argument](#page-34-2) as a variation point but its binding time must not be later than [blueprintDerivationTime](#page-276-1), see figure [11.1](#page-206-0) c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Variation points are provided at all three levels of the template.

+ direction

+argument

«atpVariation»

vh.latestBindingTime = preCompileTime +returnType

+expectedEntry 0..\*

+bswModuleDependency

0..\*

0..\*

+implementedEntry

AUTOSAR CP Release 4.3.1

Identifiable

0..1

ARElement AtpBlueprint AtpBlueprintable

Identifiable

AtpPrototype

AtpStructureElement Identifiable

AutosarDataPrototype

Referrable

VariableDataPrototype

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswModuleClientServerEntry + isReentrant :Boolean [0..1] + isSynchronous :Boolean [0..1]

BswModuleEntry

SwServiceArg

:ArgumentDirectionEnum [0..1]

0..\* {ordered}

BswModuleDependency + targetModuleId :PositiveInteger [0..1]

ModeDeclarationGroupPrototype + swCalibrationAccess :SwCalibrationAccessEnum [0..1]

Trigger

+ swImplPolicy :SwImplPolicyEnum [0..1]

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

A

«atpVariation» Tags:

«atpUriDef» Tags:

vh.latestBindingTime = blueprintDerivationTime

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpUriDef,atpVariation»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+targetModuleRef

0..1

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

<span id="page-206-0"></span>«atpVariation» Tags: vh.latestBindingTime = preCompileTime

BswModuleDescription + moduleId :PositiveInteger [0..1]

207 of 346

+requiredTrigger 0..\*

**Figure 11.1: Variation points under [BswModuleDescription](#page-29-2), Part 1**

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+providedClientServerEntry

+requiredClientServerEntry

«atpVariation,atpSplitable»

<span id="page-206-1"></span>**Figure 11.2: Variation points under [BswModuleDescription](#page-29-2), Part 2**

— AUTOSAR CONFIDENTIAL —

+providedData 0..\*

0..\*

0..\*

+requiredData 0..\*

+releasedTrigger 0..\*

0..\*

0..\*

+requiredModeGroup

+providedModeGroup

«atpVariation,atpSplitable»

BswModuleDescription + moduleId :PositiveInteger [0..1]

«atpVariation,atpSplitable» +bswModuleDocumentation

0..1

SwComponentDocumentation

One use case is to maintain a specification which includes optional or alternative interfaces/dependencies for a module at design time. For example, as already mentioned above, it is possible to provide one BSWMD (as an XML artifact) which describes the AUTOSAR standard for the C-interfaces of a standardized AUTOSAR module including specification of the optional parts as variants. These variants will be selected in the BSWMD of a module which is actually implemented against such a specification.

Another use case is to deliver a BSWMD still including some variation points to the integrator, which means in this case the variants will be selected by the integrator. Since most of the variation points described in this section influence the executable code, this use case requires that the relevant parts of the code are regenerated and/or recompiled at integration time. Due to this reason, the latest possible binding time of

The second use case may require that the actual selection of a variation points will constraint the ECU configuration parameter values of the module (for example, if a configuration parameter configures the existence/non-existence of a callback function this will be constrained by deselecting a variant of the attributes [expectedEntry](#page-30-2) or implementedEntry. This could simply be done by delivering sets of preconfigured parameter values which obey to the same variant conditions as the corresponding elements referred/aggregated by [BswModuleDescription](#page-29-2). However, a more elegant solution will be to derive the parameter definition in question "automatically" (.e. via its definition) from the condition which is implicitly defined in the M1 model with each

<span id="page-207-1"></span>**[TPS\_BSWMDT\_04064] BSW Behavior Variation Points** dIn a similar way, variation points underneath [BswInternalBehavior](#page-67-0) allow to declare variants in the aggrega-

Likewise, several references and aggregations owned by [BswModuleEntity](#page-73-0) are vari-

The figure [11.3](#page-208-0) also shows the variation point in the aggregation of local data for calibration and measurement and of [ExclusiveArea](#page-85-0) by the base class [InternalBe-](#page-66-0)

The use cases are similar to the ones described above (chapter [11.1\)](#page-205-1). For the same reasons, the latest possible binding time for these variation points is defined as Pre-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

tion of [BswModuleEntity](#page-73-0)-s, [BswEvent](#page-90-0)s and further elements, see figure [11.3.](#page-208-0)

most variation points described here is set to to [preCompileTime](#page-281-0).

variant selection (see [\[1\]](#page-9-0)).

ation points, see figure [11.4.](#page-209-2)

CompileTime.

208 of 346

[havior](#page-66-0). c*[\(RS\\_BSWMD\\_00049\)](#page-18-12)*

<span id="page-207-0"></span>**11.2 BSW Behavior Variation Points**

Identifiable

InternalBehavior::ExclusiveAreaNestingOrder

+perInstanceParameter 0..\*

0..\*

+constantMemory

AutosarDataPrototype

Referrable

AutosarDataPrototype DataPrototypes:: ParameterDataPrototype

0..\*

DataPrototypes::VariableDataPrototype

InternalBehavior::ExclusiveArea

+staticMemory 0..\*

0..\*

BswInternalBehavior

AtpStructureElement InternalBehavior:: InternalBehavior

> «atpVariation» Tags: vh.latestBindingTime = preCompileTime

«atpVariation,atpSplitable»

+exclusiveArea 0..\*

«atpVariation,atpSplitable» +exclusiveAreaNestingOrder

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

AUTOSAR CP Release 4.3.1

+arTypedPerInstanceMemory

ExecutableEntity

+startsOnEvent 1

«atpVariation,atpSplitable»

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

0..\*

+entity 0..\*

+event 0..\*

BswDataReceptionPolicy

BswDistinguishedPartition

BswApiOptions

Referrable

ServiceDependency BswServiceDependency

**Figure 11.3: Variation points under [BswInternalBehavior](#page-67-0)**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+triggerDirectImplementation

0..\*

ImplementationProps BswSchedulerNamePrefix

0..\*

+distinguishedPartition

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-208-0"></span>0..\*

«atpVariation,atpSplitable» +schedulerNamePrefix

209 of 346

+serviceDependency

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+modeReceiverPolicy

+receptionPolicy 0..\*

0..\*

0..\*

+modeSenderPolicy

BswInterfaces::BswModuleEntry

BswModuleCallPoint

TriggerDeclaration::Trigger

BswInternalTriggeringPoint

ModeDeclaration::ModeDeclarationGroupPrototype

BswVariableAccess

ExecutableEntity

BswModuleEntity

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

[preCompileTime](#page-281-0).

210 of 346

several implementation variants.

<span id="page-209-0"></span>**11.3 BSW Implementation Variation Points**

«atpVariation» +dataReceivePoint

«atpVariation» +dataSendPoint 0..\*

«atpVariation» +managedModeGroup

«atpVariation» +accessedModeGroup

«atpVariation» +activationPoint 0..\*

«atpVariation»

«atpVariation» +issuedTrigger 0..\*

«atpVariation» +calledEntry

> +callPoint 0..\*

0..\*

0..\*

<span id="page-209-2"></span>**Figure 11.4: Variation points under [BswModuleEntity](#page-73-0)**

<span id="page-209-1"></span>**[TPS\_BSWMDT\_04065] BSW Implementation Variation Points** dFigure [11.5](#page-210-0) shows the only variation point below meta-class [BswImplementation](#page-119-0) which is the aggregation debugInfo. Also for this variation point the latest possible binding time is

In addition, there are several variation points in the base class [Implementation](#page-126-0) and the elements aggregated from there. These are visible in the respective figures of chapter [8.](#page-124-0) They are usable for BSW and SWC descriptions as well. They all support the use case, that a module or component is delivered as source code leading to

Furthermore, if an Implementation contains [McSupportData](#page-170-1), these can also have

The associations to [vendorSpecificModuleDef](#page-120-3) and [preconfiguredConfigu](#page-119-3)[ration](#page-119-3) are not considered as variation points, since they correspond to artifacts which

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

variation points, as explained in chapter [10.1.](#page-167-1) c*[\(RS\\_BSWMD\\_00049\)](#page-18-12)*

0..\*

0..\*

AUTOSAR CP Release 4.3.1

ARElement AtpBlueprint AtpBlueprintable

Referrable

AtpPrototype

Referrable

Identifiable

AtpStructureElement Identifiable

EcucModuleConfigurationValues

+definition 1

«atpUriDef»

ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

+ implementationConfigVariant :EcucConfigurationVariantEnum

+ ecucDefEdition :RevisionLabelString

EcucModuleDef

+refinedModuleDef 0..1

are supposed to be fixed at the time a module is delivered. Also [recommendedCon-](#page-119-4)

+vendorSpecificModuleDef

+preconfiguredConfiguration

+moduleDescription

0..1

<span id="page-210-0"></span>+recommendedConfiguration

0..\*

0..\*

0..\*

**Figure 11.5: Variation points under [BswImplementation](#page-119-0)**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[figuration](#page-119-4) corresponds to a fixed set of artifacts at delivery time.

Implementation

BswImplementation + arReleaseVersion :RevisionLabelString + vendorApiInfix :Identifier [0..1]

211 of 346

AUTOSAR CP Release 4.3.1

ARElement

<span id="page-211-0"></span>**12 Implementation Conformance Statement**

corresponding sets of object code files must be delivered.

as far as needed to declare the conformity and to set up the test.

AUTOSAR specification. See also [\[5\]](#page-9-4) for the overall definition of the ICS.

the background on conformance tests refer to [\[23\]](#page-10-5).

The use case assumed in this chapter is as follows:

• The test is done for an ICC3 module.

This chapter describes, which elements of the BSWMDT have to be used to specify the delivery of a BSW module for the purpose of an AUTOSAR conformance test. For

• The code to be tested is delivered as fully configured object code. Note that this could be more than one file, e.g. core code + separately compiled configuration

• The tester has no means to change the configuration. This implies that, if AUTOSAR has specified tests for several different sets of configuration values,

• In addition to the object code, header files and ARXML-descriptions are delivered

Especially, the BSWMD (and the attached configuration parameter definitions and configuration values) shall contain the Implementation Conformance Statement (ICS). The purpose of the ICS is to declare the extent to which the module covers the relevant

The ARXML model elements that form an Implementation Conformance Statement shall be aggregated under a [ARPackage](#page-275-1) with the category **ICS**. It is not required (but possible) that sub-packages below this package also have the category **ICS**, but they may not have the category **BLUEPRINT**. See [\[1\]](#page-9-0) for formal constraints on the package

Note that in the current AUTOSAR release, the standardized specification elements (i.e. the content of an SWS) for an ICC3 module are published by AUTOASAR not in the format of ARXML, but as pdf-Document. Therefore, the mechanism how to trace between a given BSWMD and the corresponding SWS is currently not standardized.

<span id="page-211-3"></span>**[TPS\_BSWMDT\_04066] Relevant elements for ICS on Interface level** dOn the Interface level of the BSWMDT, the following elements are relevant for the Conformance

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-211-1"></span>**12.1 Background**

data.

categories.

Test:

212 of 346

<span id="page-211-2"></span>**12.2 Interface Level**

• [BswModuleDescription](#page-29-2).[moduleId](#page-30-0)

This identifies the ICC3 module and its specification.

• [BswModuleDescription](#page-29-2).[implementedEntry](#page-30-1) [BswModuleDescription](#page-29-2).[expectedEntry](#page-30-2)

backs shall not be included.

values must also be delivered.

other standardized elements.

• [BswModuleEntry](#page-34-1).[shortName](#page-303-0)

describe C data types in this way.

conformance test. They are listed here for completeness:

• [BswModuleDescription](#page-29-2).[providedModeGroup](#page-31-0) [BswModuleDescription](#page-29-2).[requiredModeGroup](#page-32-0) [BswModuleDescription](#page-29-2).[releasedTrigger](#page-31-1) [BswModuleDescription](#page-29-2).[requiredTrigger](#page-32-1)

*[RS\\_BSWMD\\_00042\)](#page-18-4)*

within the ICS.

213 of 346

[BswModuleEntry](#page-34-1). - all attributes of this meta-class [BswModuleEntry](#page-34-1).[argument](#page-34-2).[swDataDefProps](#page-39-4) [BswModuleEntry](#page-34-1).[returnType](#page-35-0).[swDataDefProps](#page-39-4)

[getModuleId](#page-50-3)).

These elements are required to describe the name and signature of standardized provided functions resp. outgoing callbacks which are actually present in the tested code (mandatory as well as optional ones). Vendor specific functions/call-

Note: If the names of callbacks are configurable, the respective configuration

These elements are required as far as they describe the dependency on standardized elements of other standardized ICC3 modules (identified by the [tar-](#page-50-3)

Note: Conformance test cases on standardized functions must be executable without any dependency on non-standardized functions/modules. Therefore the test setup must be possible by knowing only the dependencies of the module on

Here, [BswModuleEntry](#page-34-1) stands for the root element for a function signature referred by the function declarations - e.g. [implementedEntry](#page-30-1) - listed above. The major amount of the aggregated or referred elements below [SwDataDefProps](#page-313-0) are not required for the ICS. Only those parts of [SwDataDefProps](#page-313-0) are needed, which uniquely specify the C data type of the [argument](#page-34-2)s and the [returnType](#page-35-0). Please refer to chapter "Implementation Data Type" of [\[6\]](#page-9-5) for example how to

c*[\(RS\\_BSWMD\\_00039,](#page-17-2) [RS\\_BSWMD\\_00040,](#page-18-5) [RS\\_BSWMD\\_00041,](#page-18-2)*

The rest of the elements on the Interface level of the BSWMDT are not relevant for the

These elements are used to support the delegation of mode switching or triggering to the BSW Scheduler. These mechanisms are currently not referred by any standardized ICC3 specification; they are mainly targeted at Complex Drivers or IO HW Abstraction. Therefore is its currently not required to use these elements

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• [BswModuleDescription](#page-29-2).[bswModuleDependency](#page-29-3).[targetModuleId](#page-50-3)

<span id="page-213-3"></span>**[TPS\_BSWMDT\_04067] No relevant elements for ICS on Internal Behavior level** dOn the Internal Behavior level of the BSWMDT, there are no elements relevant for the

The main use case of these elements is to provide input for configuring the Basic Software Scheduler (part of the RTE). In addition, they provide information for timing or call-chain analysis. These elements are neither relevant for the ICS nor otherwise needed for the conformance test, since the conformance test does not

These elements are used to declare data that are local to the module, main use case is for measurement and calibration and for data needed to set up the configuration of the NVRAM Manager. They need not to be declared for the confor-

This element (and further elements aggregated by it) are used to declare requirements on the configuration of other standardized service modules like NVRAM Manager or DEM. It is not considered as relevant for the conformance test, since the conformance test environment does not have to simulate the behavior of these service modules in such detail, that is needs to be configured in response

<span id="page-213-2"></span>**[TPS\_BSWMDT\_04068] Relevant elements for ICS on Implementation level** dOn the Implementation level of the BSWMDT, a couple of elements are relevant for the Conformance Test. Though not part of the ICS in a strict sense, they are required for administrative reasons and to set up the test environment. The following Elements are

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

conformance test c*[\(RS\\_BSWMD\\_00030\)](#page-17-4)* as the following overview shows:

[BswInternalBehavior](#page-67-0).bswTriggerDirectImplementation

<span id="page-213-0"></span>**12.3 Internal Behavior Level**

• [BswInternalBehavior](#page-67-0).[entity](#page-68-0) [BswInternalBehavior](#page-67-0).[event](#page-68-1)

[BswInternalBehavior](#page-67-0).triggeringPoint

[BswInternalBehavior](#page-67-0).[modeSenderPolicy](#page-69-0)

need this information to call single C-functions.

• [BswInternalBehavior](#page-67-0).[serviceDependency](#page-71-2)

to [ServiceNeeds](#page-221-0) (see chapter [13\)](#page-216-0).

relevant on the implementation level of the BSWMDT:

[BswImplementation](#page-119-0).[swVersion](#page-127-6)

[BswImplementation](#page-119-0).[vendorId](#page-127-3)

214 of 346

• [BswImplementation](#page-119-0).[programmingLanguage](#page-126-6)

[BswImplementation](#page-119-0).arRelaseVersion

[BswImplementation](#page-119-0).[vendorApiInfix](#page-120-2)

<span id="page-213-1"></span>**12.4 Implementation Level**

• [BswInternalBehavior](#page-67-0).[constantMemory](#page-66-1) [BswInternalBehavior](#page-67-0).[staticMemory](#page-67-1)

mance test.

[BswImplementation](#page-119-0).[codeDescriptor](#page-126-3)

Defining the programming language, version information, identifiers to expand the API names (in case of multiple instantiation), code files attached to the delivery,

This may be added in case there is a formal description of hardware dependency, especially for MCAL modules. However, the details and the amount of

The rest of the elements on the Implementation level of the BSWMDT are not relevant

Since only object code is delivered, information on code generation is not needed. Also as far as the test cases is concerned, there should be no dependencies on other artifacts except on other ICC3 modules, but the latter are already defined

Information about resource consumption, measurement, calibration and data for

This is not relevant to test the conformity of the "naked" ICC3 module. The additional specification of Ports on top of a BSW module does not change its code. They are relevant to generate the RTE but not to set up the test environment

<span id="page-214-1"></span>**[TPS\_BSWMDT\_04069] Configuration in ICS** dConfiguration parameters and configuration values also form part of the ICS. They shall be attached to the BSWMD as

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

compiler and linker settings. For details see chapters [7](#page-118-0) and [8.](#page-124-0)

c*[\(RS\\_BSWMD\\_00010,](#page-16-11) [RS\\_BSWMD\\_00025,](#page-17-3) [RS\\_BSWMD\\_00026\)](#page-17-6)*

for the conformance test. They are listed here for completeness:

[BswImplementation](#page-119-0).[requiredGeneratorTool](#page-127-8)

via bswModuleDependency on the interface level.

debugging is not relevant for the conformance test.

• [BswImplementation](#page-119-0).[vendorSpecificModuleDef](#page-120-3)

• [BswImplementation](#page-119-0).[resourceConsumption](#page-127-5)

[BswImplementation](#page-119-0).[mcSupport](#page-126-8) [BswImplementation](#page-119-0).debugInfo

• [BswImplementation](#page-119-0).[swcBswMapping](#page-127-4)

<span id="page-214-0"></span>**12.5 Configuration and Variants**

follows:

215 of 346

• [BswImplementation](#page-119-0).[usedCodeGenerator](#page-127-7) [BswImplementation](#page-119-0).[requiredArtifact](#page-126-4)

[BswImplementation](#page-119-0).[generatedArtifact](#page-126-5)

[BswImplementation](#page-119-0).[compiler](#page-126-2) [BswImplementation](#page-119-0).[linker](#page-126-7)

• [BswImplementation](#page-119-0).[hwElement](#page-126-1)

this information are not standardized.

1. It must be possible to run the ICC3 test cases without knowledge of nonstandardized vendor specific configuration parameters. However, copies of the supported standardized parameter definitions is also part of the [ven](#page-120-3)[dorSpecificModuleDef](#page-120-3) (as usual) and is needed here, because the

2. Vendor specific parameter definitions which are "derived" from standardized ones have to be included for static test (i.e. whether they are derived according to the standard). Parameters should also declare the value range that is supported by the given release of the module - even if only some of

However, it is not required to include completely new vendor specific parameter definitions (no "origin" in the standardized configuration parameters), because in

Since each delivered implementation is a fully configured object code, for each such implementation a complete set of pre-configured values (i.e. values for all of the parameters given in the above [vendorSpecificModuleDef](#page-120-3)) must be attached. Of course, if more than one configuration set shall be tested, there will be several such [preconfiguredConfiguration](#page-119-3)s (and likewise several [BswImplementation](#page-119-0)s and object files) but only one [vendorSpecificMod-](#page-120-3)

The following is obviously not relevant for the conformance test, because the tester

<span id="page-215-0"></span>**[TPS\_BSWMDT\_04070] No variants in ICS** dA BSWMD that describes an actual product can contain variation points (see chapter [11\)](#page-205-0). But since the conformance tester gets fully configured object code, this means also, that the ICS-version of a BSWMD must be free of any variation points, because the tester has no means to resolve the

If several variants of such a module shall be tested for conformance, for each variant a separate extract of the BSWMD (representing the ICS) plus object code must be

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[preconfiguredConfiguration](#page-119-3) references them.

this case there is nothing to be tested for conformity.

• [BswImplementation](#page-119-0).[preconfiguredConfiguration](#page-119-3)

[uleDef](#page-120-3) (the one belonging to the release of this module).

c*[\(RS\\_BSWMD\\_00024,](#page-16-10) [RS\\_BSWMD\\_00027,](#page-17-7) [RS\\_BSWMD\\_00035\)](#page-17-8)*

• [BswImplementation](#page-119-0).[recommendedConfiguration](#page-119-4)

cannot change the configuration:

delivered to the testerc*[\(RS\\_BSWMD\\_00049\)](#page-18-12)*.

variants.

216 of 346

the values are actually pre-configured and tested (see below).

This is needed for two reasons:

BswServiceDependency

+ role :Identifier

+callbackHeader 0..\*

Identifiable

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+serviceNeeds 1

«atpVariation» +assignedData 0..\*

RoleBasedBswModuleEntryAssignment

+assignedEntryRole 0..\*

Identifiable Code

«atpVariation,atpSplitable»

The mechanism of so-called Service Dependencies and Service Needs is used by Software Components above the RTE to express their needs on the configuration of AUTOSAR Services. The same mechanism can be used also in the basic software in order to have a uniform approach, if an AUTOSAR Service has to be configured per

Figure [13.1](#page-216-4) shows the various meta-classes which can be used on the behavior level

ServiceDependency

RoleBasedDataAssignment

ServiceNeeds

**Figure 13.1: Concept of [ServiceDependency](#page-218-1) for BSW and SWC**

<span id="page-216-2"></span>**[TPS\_BSWMDT\_04029] Usage of [BswServiceDependency](#page-218-0)** dIn figure [13.2](#page-217-0) the set of [BswServiceDependency](#page-218-0)-s represents the requirements of the module or cluster on the configuration of AUTOSAR Services like NVRAM Manager or Watchdog Manager. These requirements include not only the specific [ServiceNeeds](#page-221-0) attributes, but can optionally include references to local data (for example to declare RAM mirror or ROM default data for the NVRAM Manager) or to [BswModuleEntry](#page-34-1)-s (for example to declare which expected callbacks belong to a specific NvM block).c

**[TPS\_BSWMDT\_04127] Callback header declarations** dWhen a service configures callback functions the header files providing the callback function declarations needs to be identified. The reference [callbackHeader](#page-129-4) describes in which header files the

— AUTOSAR CONFIDENTIAL —

+ role :Identifier

1 +serviceNeeds

<span id="page-216-3"></span>Further explanation could be found in the class tables below.

of BSW modules and SWCs in order to express these dependencies.

AtpStructureElement Identifiable

> «atpVariation» 0..\* +assignedData

<span id="page-216-0"></span>**13 BSW Service Needs**

ECU for the needs of both BSW and SWCs.

SwcServiceDependency

+symbolicNameProps

0..1

<span id="page-216-4"></span>AtpStructureElement Identifiable

PortGroup

+representedPortGroup 0..1

RoleBasedPortAssignment + role :Identifier

«atpVariation,atpSplitable» +assignedPort 0..\*

*[\(RS\\_BSWMD\\_00045\)](#page-18-7)*

217 of 346

ImplementationProps SymbolicNameProps

<span id="page-216-1"></span>**13.1 Overview**

RoleBasedBswModuleEntryAssignment

«atpVariation,atpSplitable» +assignedEntryRole

BswModuleEntry

ARElement AtpBlueprint AtpBlueprintable

RoleBasedDataTypeAssignment + role :Identifier

0..1

«atpVariation» +assignedDataType

+ role :Identifier

0..\*

+assignedEntry 1

function declarations of callback functions are provided for the AUTOSAR service im-

<span id="page-217-1"></span>**[constr\_4089] Association [callbackHeader](#page-129-4) is only applicable for BSW modules** d The association [callbackHeader](#page-129-4) is only supported for [codeDescriptor](#page-126-3)s of [BswImplementation](#page-119-0) and only permitted to reference [ServiceNeeds](#page-221-0) owned by

<span id="page-217-2"></span>**[constr\_4090] The [callbackHeader](#page-129-4) reference has to be consistent with behavior reference** d The reference [callbackHeader](#page-129-4) is only allowed to reference [Ser](#page-221-0)[viceNeeds](#page-221-0) in the context of the [BswServiceDependency](#page-218-0) which in turn is referenced by the [BswImplementation](#page-119-0) behavior of the [BswImplementation](#page-119-0) owning

BswServiceDependency

ServiceDependency

RoleBasedDataAssignment + role :Identifier

> +usedDataElement 0..1

+usedParameterElement 0..1

«atpVariation» +assignedData 0..\*

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

AutosarVariableRef VariableDataPrototype

+localVariable 0..1

<span id="page-217-0"></span>AutosarDataPrototype AtpPrototype

+localParameter 0..1

**Figure 13.2: [BswServiceDependency](#page-218-0) attached to a [BswInternalBehavior](#page-67-0)**

— AUTOSAR CONFIDENTIAL —

Identifiable

«atpVariation,atpSplitable»

+serviceDependency 0..\*

ServiceNeeds

+serviceNeeds 1

+arTypedPerInstanceMemory

AutosarParameterRef

«instanceRef»

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

DataPrototype

+autosarParameter 0..1

plementing the [ServiceNeeds](#page-221-0).c*[\(RS\\_BSWMD\\_00045\)](#page-18-7)*

[BswServiceDependency](#page-218-0). c*()*

the [codeDescriptor](#page-126-3). c*()*

BswInternalBehavior

AtpStructureElement InternalBehavior

«atpVariation,atpSplitable»

+staticMemory 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+perInstanceParameter 0..\*

218 of 346

ParameterDataPrototype

+constantMemory 0..\*

0..\*

«atpVariation,atpSplitable»

*Class* **ServiceDependency (abstract)**

*Base* ARObject

[t](#page-221-1)

Props

<span id="page-218-5"></span>assignedD ataType

symbolicN ameProps

<span id="page-218-4"></span>assignedD

<span id="page-218-3"></span>assignedE ntryRole

<span id="page-218-2"></span>serviceNee

219 of 346

ds

ata

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

configuration and ServiceSwComponentTypes.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

to a given ServiceNeeds element.

references to additional elements.

*Attribute Type Mul. Kind Note*

[RoleBasedData](#page-221-1) [TypeAssignmen](#page-221-1)

SymbolicName

*Class* **BswServiceDependency**

*Base* ARObject, [ServiceDependency](#page-218-1)

[RoleBasedData](#page-219-0) [Assignment](#page-219-0)

[RoleBasedBsw](#page-219-1) [ModuleEntryAss](#page-219-1)

endencyIdent

[ignment](#page-219-1)

ident BswServiceDep

*Attribute Type Mul. Kind Note*

*Note* Collects all dependencies of a software module or component on an AUTOSAR

<span id="page-218-1"></span>Service related to a specific item (e.g. an NVRAM Block, a diagnostic event etc.). It defines the quality of service (ServiceNeeds) of this item as well as (optionally)

This information is required for tools in order to generate the related basic software

given context.

allows to associate BswModuleEntries and data defined for a BSW module or cluster

<span id="page-218-0"></span>**Table 13.1: ServiceDependency**

*Note* Specialization of ServiceDependency in the context of an BswInternalBehavior. It

[ServiceNeeds](#page-221-0) 1 aggr The associated ServiceNeeds.

**Table 13.2: BswServiceDependency**

— AUTOSAR CONFIDENTIAL —

0..1 aggr This is the role of the assignment data type in the

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

0..1 aggr This attribute can be taken to contribute to the creation of symbolic name values.

\* aggr Defines the role of an associated data object

the ServiceNeeds element.

**Stereotypes:** atpVariation

Point.shortLabel

(owned by this module or cluster) in the context of

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=assignedEntryRole, variation

\* aggr Defines the role of an associated BswModuleEntry in the context of the ServiceNeeds element.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Status=shallBecomeMandatory

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1 aggr This adds the ability to become referrable to BswServiceDependency.

xml.sequenceOffset=-100

<span id="page-219-1"></span>implementedEntry or expectedEntry of the module

The value must be the role name of a configurable function call (usually a callback) as standardized in the Software Specification of the related

or cluster that requires the ServiceNeeds.

end-notification vs. error-notification).

the given context. The attribute is required (for example) because different kind of callbacks may be associated with the same ServiceNeeds (e.g.

*Class* **RoleBasedBswModuleEntryAssignment**

a configurable callback).

*Attribute Type Mul. Kind Note*

[BswModuleEntr](#page-34-1)

*Class* **RoleBasedDataAssignment**

*Attribute Type Mul. Kind Note*

*Base* ARObject

220 of 346

*Base* ARObject

[y](#page-34-1)

assignedE ntry

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

module that implements the AUTOSAR Service.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Note* This class specifies an assignment of a role to a particular BswModuleEntry (usually

<span id="page-219-2"></span>role Identifier 1 attr This is the role of the assigned BswModuleEntry in

**Table 13.3: RoleBasedBswModuleEntryAssignment**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

SwcInternalBehavior of a software component (or in the BswModuleBehavior of a

With this assignment, the role of the data can be mapped to a specific ServiceNeeds

*Note* This class specifies an assignment of a role to a particular data object in the

module or cluster) in the context of an AUTOSAR Service.

element, so that a tool is able to create the correct access.

With this assignment, the role of the callback is mapped to a specific ServiceNeeds element, so that a tool is able to create appropriate configuration values for the

1 ref The assigned entry. It should be an

<span id="page-219-0"></span>AUTOSAR Service.

context, for example for an NVRAM Block it is used to distinguish between an mirror block and a ROM default block. Possible values need to be

This also is intended to support the so called "Signal based Approach" of the DCM. In this use case the name of the involved data element is required. This name shall be taken from the DataElement referenced by the property

The following values are standardized:

mirror for an NVRAM Block.

for signal based diagnostics.

which shall belong to the same

0..1 aggr The VariableDataPrototype used in this role, e.g.

SwcInternalBehavior or BswInternalBehavior.

NvDataInterface.

0..1 aggr The ParameterDataPrototype used in this role,

BswInternalbehavior.

ParameterInterface.

0..1 ref The (untyped) PerInstanceMemory used in this

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

NVRAM Block).

**Table 13.4: RoleBasedDataAssignment**

— AUTOSAR CONFIDENTIAL —

role (e.g. as a Permanent RAM Block for an

e.g.

• **ramBlock** indicates data to be used as a

• **defaultValue** indicates constant data to be used as default in the context of this ServiceNeeds, e.g. for an NVRAM Block.

• **signalBasedDiagnostics** indicates the RoleBasedDataAssignment shall be used

• Permanent RAM Block of an NVRAM Block

• In the role signalBasedDiagnostics it has to refer to a VariableDataPrototype in a SenderReceiverInterface or a

• ROM Block of an NVRAM Block. It shall belong to the same SwcInternalBehavior or

• In the role signalBasedDiagnostics it has to refer to a ParameterDataPrototype in a

specified on M1 level.

usedDataElement.

*Attribute Type Mul. Kind Note*

<span id="page-220-0"></span>usedDataE lement

<span id="page-220-1"></span>usedPara meterElem

ent

221 of 346

[AutosarVariable](#page-280-0)

[AutosarParamet](#page-279-0)

[erRef](#page-279-0)

<span id="page-220-2"></span>usedPim PerInstanceMe mory

[Ref](#page-280-0)

<span id="page-220-3"></span>role Identifier 1 attr This is the role of the assigned data in the given

*Class* **RoleBasedDataTypeAssignment**

AUTOSAR Service.

[Implementation](#page-294-0) [DataType](#page-294-0)

*Class* **ServiceNeeds (abstract)**

because they need RTE support:

**RoleBasedDataTypeAssignment**

by [RoleBasedDataAssignment](#page-219-0):

222 of 346

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note* – – – – –

• temporaryRamBlock [0..1]

<span id="page-221-1"></span>Mapping

*Base* ARObject

usedImple mentation DataType

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Service

*Note* This class specifies an assignment of a role to a particular data type of a software

With this assignment, the role of the data type can be mapped to a specific ServiceNeeds element, so that a tool is able to create the correct access.

<span id="page-221-2"></span>role Identifier 1 attr This is the role of the associated data type in the

<span id="page-221-0"></span>**Table 13.5: RoleBasedDataTypeAssignment**

*Note* This expresses the abstract needs that a Software Component or Basic Software

Module has on the configuration of an AUTOSAR Service to which it will be

**Table 13.6: ServiceNeeds**

Note that several kinds of data assignments are restricted to be used within an SWC

<span id="page-221-3"></span>**[constr\_4051] [RoleBasedDataAssignment](#page-219-0) in BSW** d When used in the context of [BswServiceDependency](#page-218-0), the following restriction hold for date references described

• Within [RoleBasedDataAssignment](#page-219-0).[usedDataElement](#page-220-0), only the reference

• Within [RoleBasedDataAssignment](#page-219-0).[usedParameterElement](#page-220-1), only the ref-

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

used to calculate the NvBlock size and minimum Ram Mirror size.

erence [AutosarParameterRef](#page-279-0).localParameter is applicable.

[AutosarVariableRef](#page-280-0).[localVariable](#page-281-1) is applicable.

This denotes the type of a temporary Ram Block and used internal data structure in case of explicit synchronization with NvMReadRamBlockFromNvM and NvMWriteRamBlockToNvM interface respectively. The type information can be

connected. "Abstract needs" means that the model abstracts from the Configuration

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

Parameters of the underlying Basic Software. *Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

component (or in the BswModuleBehavior of a module or cluster) in the context of an

given context.

1 ref This represents the associated

ImplementationDataType.

• The reference [RoleBasedDataAssignment](#page-219-0).[usedPim](#page-220-2) shall not be set.

<span id="page-222-1"></span>**[TPS\_BSWMDT\_04113] Rule for setting [RoleBasedBswModuleEntryAssign](#page-219-1)[ment](#page-219-1).[role](#page-219-2)** d The value of [RoleBasedBswModuleEntryAssignment](#page-219-1).[role](#page-219-2) cannot arbitrarily set but shall to equal to the [shortName](#page-303-0) of the applicable [BswModuleEntry](#page-34-1) taken from the standardized AUTOSAR [BswModuleEntry](#page-34-1) model (this implies that the [category](#page-293-0) of the [ARPackage](#page-275-1) that owns the [BswModuleEntry](#page-34-1) is set to BLUEPRINT[1](#page-222-2) and the top-most [ARPackage](#page-275-1).[shortName](#page-303-0) is set to AUTOSAR, see also [\[24\]](#page-10-6)). c

The abstract meta-class [ServiceNeeds](#page-221-0) and its more specific child classes are defined in the CommonStructure package of the meta-model. This class hierarchy is

The subsequent tables show those specialized [ServiceNeeds](#page-221-0) which are of interest

Note that several detailed meta-classes for diagnostic capabilities (derived from [Di](#page-231-0)[agnosticCapabilityElement](#page-231-0)) and for diagnostic over IP (derived from [DoIpSer](#page-232-2)[viceNeeds](#page-232-2)) are not shown here, because they are mainly of interest for application

Note that the [ServiceNeeds](#page-221-0) describes only the source data of an abstract dependency. How this is actually traced down to the configuration parameters is specified by the configuration parameters of the dependent modules itself. For a description of this mechanism see [TPS\_ECUC\_02047] under topic "Derived Parameter Definition" in [\[11\]](#page-9-10). To get the complete picture, it should be noted that also other templates can define source data for dependencies, for example the configuration of the COM stack

This information as defined by AUTOSAR for standardized configuration parameters is also called "Upstream Mapping". The Upstream Mapping relevant for BSWMDT is

If a BSW module implements an AUTOSAR Service, it is possible that parts of its own [ServiceNeeds](#page-221-0) are in turn influenced by the [ServiceNeeds](#page-221-0) of the SWCs and BSW modules integrated on an ECU. In this case, the [ServiceNeeds](#page-221-0) of that module must be adjusted at ECU integration time before the initial ECU configuration is set up. For example, the [NvBlockNeeds](#page-226-0) of the Diagnostic Event Manager will be determined in response to the number of diagnostic events on an ECU which are given by the [DiagnosticEventNeeds](#page-255-1) of all integrated SWCs and BSW modules. Since parts of the XML-description of AUTOSAR Services (namely the SWC-part) are generated at

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

c*()*

*[\(RS\\_BSWMD\\_00045\)](#page-18-7)*

for the basic software.

<span id="page-222-0"></span>**13.2 Specific Service Needs**

listed in this document in appendix [C.](#page-327-0)

<span id="page-222-2"></span><sup>1</sup>see [TPS\_STDT\_00033]

223 of 346

shown in the three figures [\(13.3,](#page-223-0) [13.4](#page-224-0) and [13.5\)](#page-225-0).

software. For a detailed description of those refer to [\[6\]](#page-9-5).

depends on information defined via the AUTOSAR System Template.

integration time anyway, the adjustment of [ServiceNeeds](#page-221-0) can be done in the same

SupervisedEntityNeeds

GlobalSupervisionNeeds

ComMgrUserNeeds

EcuStateMgrUserNeeds

CryptoServiceNeeds

DltUserNeeds

SyncTimeBaseMgrUserNeeds

BswMgrNeeds

DoIpServiceNeeds

SecureOnBoardCommunicationNeeds

VendorSpecificServiceNeeds

<span id="page-223-0"></span>**Figure 13.3: Class [ServiceNeeds](#page-221-0) from CommonStructure and some derived classes**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+ maxCommMode :MaxCommModeEnum

+ maximumKeyLength :PositiveInteger [0..1]

+ activateAtStart :Boolean + enableDeactivation :Boolean + expectedAliveCycle :TimeValue + maxAliveCycle :TimeValue + minAliveCycle :TimeValue + toleratedFailedCycles :PositiveInteger

step.

224 of 346

Identifiable ServiceNeeds

AUTOSAR CP Release 4.3.1

«enumeration» MaxCommModeEnum

 none silent full

DiagnosticValueNeeds

DiagnosticCommunicationManagerNeeds + serviceRequestCallbackType :DiagnosticServiceRequestCallbackTypeEnum [0..1]

DiagnosticIoControlNeeds

+ diagnosticValueAccess :DiagnosticValueAccessEnum [0..1]

+ processingStyle :DiagnosticProcessingStyleEnum [0..1]

DiagnosticRoutineNeeds + diagRoutineType :DiagnosticRoutineTypeEnum + ridNumber :PositiveInteger [0..1]

DiagnosticsCommunicationSecurityNeeds

DiagnosticComponentNeeds

DiagnosticResponseOnEventNeeds

DiagnosticControlNeeds

+ dataLength :PositiveInteger [0..1]

+ didNumber :PositiveInteger [0..1] + fixedLength :Boolean [0..1]

+ didNumber :PositiveInteger [0..1] + freezeCurrentStateSupported :Boolean [0..1] + resetToDefaultSupported :Boolean [0..1] + shortTermAdjustmentSupported :Boolean [0..1]

> «enumeration» DiagnosticRoutineTypeEnum

> > «enumeration» DiagnosticServiceRequestCallbackTypeEnum requestCallbackTypeManufacturer requestCallbackTypeSupplier

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

 synchronous asynchronous

«enumeration» DiagnosticValueAccessEnum

«enumeration» DiagnosticProcessingStyleEnum processingStyleSynchronous processingStyleAsynchronous processingStyleAsynchronousWithError

**Figure 13.4: Class [ServiceNeeds](#page-221-0) from CommonStructure and derived classes for di-**

— AUTOSAR CONFIDENTIAL —

 readOnly readWrite writeOnly

«enumeration» DiagnosticAudienceEnum

«enumeration» ObdRatioConnectionKindEnum

DiagnosticCapabilityElement + audience :DiagnosticAudienceEnum [0..\*] + diagRequirement :DiagRequirementIdString [0..1] + securityAccessLevel :PositiveInteger [0..1]

SwcServiceDependency

ServiceNeeds

+serviceNeeds 1

AtpStructureElement Identifiable ServiceDependency

Identifiable

 development manufacturing afterSales supplier aftermarket

<span id="page-224-0"></span> apiUse observer

**agnosis use cases**

225 of 346

AUTOSAR CP Release 4.3.1

+currentValue 0..1

FunctionInhibitionNeeds

DiagnosticEventNeeds

+inhibitingFid 0..1 +deferringFid 0..\* +inhibitingSecondaryFid 0..\*

DiagnosticEventManagerNeeds

DiagnosticEnableConditionNeeds + initialStatus :EventAcceptanceStatusEnum [0..1]

DiagnosticStorageConditionNeeds + initialStatus :StorageConditionStatusEnum [0..1]

DtcStatusChangeNotificationNeeds + dtcFormatType :DtcFormatTypeEnum [0..1]

WarningIndicatorRequestedBitNeeds

DiagnosticOperationCycleNeeds + operationCycle :OperationCycleTypeEnum [0..1] + operationCycleAutomaticEnd :Boolean [0..1] + operationCycleAutostart :Boolean [0..1]

> «enumeration» EventAcceptanceStatusEnum eventAcceptanceEnabled eventAcceptanceDisabled

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«enumeration» OperationCycleTypeEnum

 ignition obdDcy warmup power time other

DiagnosticEventInfoNeeds

+ considerPtoStatus :Boolean [0..1] + dtcKind :DtcKindEnum [0..1] + obdDtcNumber :PositiveInteger [0..1] + reportBehavior :ReportBehaviorEnum [0..1] + udsDtcNumber :PositiveInteger [0..1]

+ dtcKind :DtcKindEnum [0..1] + obdDtcNumber :PositiveInteger [0..1] + udsDtcNumber :PositiveInteger [0..1]

DiagnosticCapabilityElement + audience :DiagnosticAudienceEnum [0..\*] + diagRequirement :DiagRequirementIdString [0..1] + securityAccessLevel :PositiveInteger [0..1]

> «enumeration» DtcFormatTypeEnum

«enumeration» ReportBehaviorEnum

 obd uds j1939

**agnosis use cases**

226 of 346

<span id="page-225-0"></span> reportAfterInit reportBeforeInit

SwcServiceDependency

ServiceNeeds

+serviceNeeds 1

AtpStructureElement Identifiable ServiceDependency

Identifiable

«enumeration» DtcKindEnum emissionRelatedDtc nonEmmissionRelatedDtc

**Figure 13.5: Class [ServiceNeeds](#page-221-0) from CommonStructure and derived classes for di-**

— AUTOSAR CONFIDENTIAL —

«enumeration» StorageConditionStatusEnum eventStorageEnabled eventStorageDisabled

NvData to store the associated RAM Block.

NVRAM manager for this block. This is the total number of ROM Blocks and RAM Blocks.

NVRAM manager for this block. Please note that

protected for normal operation (but protection can

resistant to configuration changes (true) or not (false). For details how to handle initialization in the latter case, please refer to the NVRAM

be implicitly restored during startup by the basic

shall be implicitly stored during shutdown by the

shall be implicitly stored periodically by the basic

shall be implicitly stored in case of ECU failure (e.g. loss of power) by the basic software. If the attribute storeEmergency is set to true the

associated RAM Block shall be configured to have

this block in the NvM\_FirstInitAll() function.

these multiple ROM Blocks are given in a

0..1 attr This attribute defines how the management of the RAM Block status is controlled.

be disabled) false: no restriction

0..1 attr Reliability against data loss on the non-volatile

*Class* **NvBlockNeeds**

calcRamBl ockCrc

checkStati cBlockId

cyclicWritin gPeriod

nRomBloc

ramBlockS tatusContr

resistantTo ChangedS

restoreAtSt

selectBloc kForFirstIni

storeAtShu tdown

storeEmer gency

227 of 346

ks

ol

w

art

tAll

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

[RamBlockStatu](#page-228-0) [sControlEnum](#page-228-0)

[eliabilityEnum](#page-227-0)

reliability [NvBlockNeedsR](#page-227-0)

*Note* Specifies the abstract needs on the configuration of a single NVRAM Block. *Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

nDataSets PositiveInteger 0..1 attr Number of data sets to be provided by the

readonly [Boolean](#page-282-0) 0..1 attr True: data of this NVRAM Block are write

<span id="page-226-0"></span>[Boolean](#page-282-0) 0..1 attr Defines if CRC (re)calculation for the permanent

[Boolean](#page-282-0) 0..1 attr Defines if the Static Block Id check shall be enabled.

[TimeValue](#page-325-1) 0..1 attr This represents the period for cyclic writing of

PositiveInteger 0..1 attr Number of ROM Blocks to be provided by the

medium.

[Boolean](#page-282-0) 0..1 attr Defines whether an NVRAM Block shall be treated

specification.

[Boolean](#page-282-0) 0..1 attr Defines whether the associated RAM Block shall

[Boolean](#page-282-0) 0..1 attr If this attribute is set to true the NvM shall process

[Boolean](#page-282-0) 0..1 attr Defines whether or not the associated RAM Block

basic software.

[Boolean](#page-282-0) 0..1 attr Defines whether or not the associated RAM Block

immediate priority.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

software.

storeCyclic [Boolean](#page-282-0) 0..1 attr Defines whether or not the associated RAM Block

— AUTOSAR CONFIDENTIAL —

software.

contiguous area.

RAM Block is required.

shall be implicitly stored immediately during or

compared during a write job with the CRC which was calculated during the last successful read or write job in order to skip unnecessary NVRAM

block is prevented from being changed/erased or being replaced with the default ROM data after first initialization by the software-component.

the application point of view. It has to be provided

in "number of write access per year".

0..1 attr Requires the priority of writing this block in case of concurrent requests to write other blocks.

after execution of the according SW-C RunnableEntity by the basic software.

[Boolean](#page-282-0) 0..1 attr Defines whether or not the associated RAM Block

[Boolean](#page-282-0) 0..1 attr If set to true the RAM Block shall be auto validated

[Boolean](#page-282-0) 0..1 attr If set to true the CRC of the RAM Block shall be

writings.

[Boolean](#page-282-0) 0..1 attr Defines write protection after first write: true: This

[Boolean](#page-282-0) 0..1 attr Defines if Write Verification shall be enabled for this NVRAM Block.

PositiveInteger 0..1 attr Provides the amount of updates to this block from

<span id="page-227-0"></span>**Table 13.7: NvBlockNeeds**

*Note* Reliability against data loss on the non-volatile medium. These requirements give

**Table 13.8: NvBlockNeedsReliabilityEnum**

— AUTOSAR CONFIDENTIAL —

<span id="page-227-1"></span>Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

only a relative indication, for example on the required degree of redundancy for

They do, however, not specify by which means (e.g. software or hardware) the

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

reliability is actually achieved.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1 noProtection Data need not to be handled with protection

**Tags:** atp.EnumerationValue=2

Errors shall be corrected

Errors shall be detected

*Enumeration* **NvBlockNeedsWritingPriorityEnum**

during shutdown phase.

false: No such restriction.

*Attribute Type Mul. Kind Note*

storeImme diate

useAutoVa lidationAtS hutDown

useCRCC ompMecha nism

writeOnlyO

writeVerific ation

writingFreq uency

writingPrior

[NvBlockNeeds](#page-227-1) [WritingPriorityE](#page-227-1)

*Enumeration* **NvBlockNeedsReliabilityEnum**

storage.

*Literal Description*

errorCorrec-

errorDetec-

tion

tion

228 of 346

[num](#page-227-1)

ity

nce

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

SetRamBlockStatus operation.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

silent Silent communication is requested: Only listening but not "talking".

other blocks.

high Writing priority is high.

low Writing priority is low.

medium Writing priority is medium.

*Enumeration* **RamBlockStatusControlEnum**

status is controlled.

*Literal Description*

*Literal Description*

*Enumeration* **MaxCommModeEnum**

*Literal Description*

Manager Service.

full Full communication is requested.

none No communication is requested.

nvRamMan-

ager

229 of 346

*Note* Specifies the priority of writing this block in case of concurrent requests to write

<span id="page-228-0"></span>**Table 13.9: NvBlockNeedsWritingPriorityEnum**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::NvBlockComponent

api The ramBlock status is controlled via service interface by usage of the

*Note* This enumeration type defines options for how the management of the ramBlock

The ramBlock status is controlled exclusively by the Nv Ram Manager.

<span id="page-228-1"></span>**Table 13.10: RamBlockStatusControlEnum**

*Note* Maximum bus communication mode required by a user of the Communication

**Table 13.11: MaxCommModeEnum**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-229-0"></span>SupervisedEntity shall be enabled/disabled at

**Tags:** vh.latestBindingTime=preCompileTime

deactivate supervision of this SupervisedEntity false: software-component shall be not allowed to deactivate supervision of this SupervisedEntity

SupervisedEntity which shall be tolerated until the supervision status of the SupervisedEntity is set to WDGM\_ALIVE\_EXPIRED (see SWS WdgM for

Note that this value has to be recalculated with respect to the WdgM's own cycle time for ECU

1 attr Maximum communication mode requested by this

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

\* ref This reference indicates the checkpoints

**Stereotypes:** atpVariation

SupervisedEntity (in seconds).

SupervisedEntity (in seconds).

SupervisedEntity (in seconds).

belonging to the Supervised Entity.

*Class* **SupervisedEntityNeeds**

activateAt Start

<span id="page-229-1"></span>checkpoint

enableDea ctivation

expectedAl iveCycle

maxAliveC ycle

minAliveCy

toleratedF ailedCycle

maxComm Mode

230 of 346

cle

s

s

specific Supervised Entity.

*Attribute Type Mul. Kind Note*

[SupervisedEntit](#page-249-0) [yCheckpointNe](#page-249-0)

[eds](#page-249-0)

*Class* **ComMgrUserNeeds**

one "user".

[eEnum](#page-228-1)

[MaxCommMod](#page-228-1)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Note* Specifies the abstract needs on the configuration of the Watchdog Manager for one

[Boolean](#page-282-0) 1 attr True/false: supervision activation status of

start.

[Boolean](#page-282-0) 1 attr True: software-component shall be allowed to

[TimeValue](#page-325-1) 1 attr Expected cycle time of alive trigger of this

[TimeValue](#page-325-1) 1 attr Maximum cycle time of alive trigger of this

[TimeValue](#page-325-1) 1 attr Minimum cycle time of alive trigger of this

PositiveInteger 1 attr Number of consecutive failed alive cycles for this

more details).

configuration.

ComM user.

**Table 13.12: SupervisedEntityNeeds**

*Note* Specifies the abstract needs on the configuration of the Communication Manager for

**Table 13.13: ComMgrUserNeeds**

— AUTOSAR CONFIDENTIAL —

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

is used by the software-component or module for

*Class* **EcuStateMgrUserNeeds**

owns this class.

*Class* **CryptoServiceNeeds**

*Class* **DltUserNeeds**

maximumK eyLength

231 of 346

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

This class currently contains no attributes.

respective PortPrototype specification.

*Attribute Type Mul. Kind Note* – – – – –

response PortPrototypes of the same SessionId.

Trace module for one SessionId.

*Note* Specifies the abstract needs on the configuration of the ECU State Manager for one

**Table 13.14: EcuStateMgrUserNeeds**

**Table 13.15: CryptoServiceNeeds**

*Note* This meta-class specifies the needs on the configuration of the Diagnostic Log and

An instance of this class is used to find out which PortPrototypes of an

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

The actual SessionId value is stored in the PortDefinedArgumentValue of the

**Table 13.16: DltUserNeeds**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AtomicSwComponentType belong to this SessionId in order to group the request and

*Note* Specifies the needs on the configuration of the CryptoServiceManager for one

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

<span id="page-230-0"></span>"user". This class currently contains no attributes. Its name can be regarded as a symbol identifying the user from the viewpoint of the component or module which

ConfigID (see Specification AUTOSAR\_SWS\_CSM.doc). An instance of this class is used to find out which ports of a software-component belong to this ConfigID.

PositiveInteger 0..1 attr The maximum length of a cryptographic key, that

this configuration. Unit: bit.

*Class* **SyncTimeBaseMgrUserNeeds**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticCapabilityElement (abstract)**

*Attribute Type Mul. Kind Note*

capabilities

nceEnum

DiagRequireme ntIdString

*Class* **FunctionInhibitionNeeds**

audience DiagnosticAudie

diagRequir ement

securityAc cessLevel

232 of 346

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Note* Specifies the needs on the configuration of the Synchronized Time-base Manager for

<span id="page-231-0"></span>**Table 13.17: SyncTimeBaseMgrUserNeeds**

*Note* This class identifies the capability to provide generic information about diagnostic

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

one time-base. This class currently contains no attributes. An instance of this class is used to find out which ports of a software-component belong to this time-base in order to group the request and response ports of the same time-base. The actual time-base value is stored in the PortDefinedArgumentValue of the respective port specification.

\* attr This specifies the intended audience for the

0..1 attr This denotes the requirement identifier to which the object can be linked to.

specific implementation.

become obsolete.

PositiveInteger 0..1 attr This attribute denotes the level of security which is

<span id="page-231-1"></span>the ECU.

for one Function Identifier (FID). This class currently contains no attributes. Its name can be regarded as a symbol identifying the FID from the viewpoint of the component

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Table 13.18: DiagnosticCapabilityElement**

*Note* Specifies the abstract needs on the configuration of the Function Inhibition Manager

**Table 13.19: FunctionInhibitionNeeds**

— AUTOSAR CONFIDENTIAL —

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

or module which owns this class.

*Attribute Type Mul. Kind Note* – – – – –

diagnostic object. Note that this is not only for the documentation but also subsequent audience

Note that with the implementation of a generic tracing concept in AUTOSAR this attribute might

touched by the diagnostic object. The higher the level the more relevance for the security exists.

This level shall be mapped to the security level in

*Class* **DoIpServiceNeeds (abstract)**

<span id="page-232-0"></span>**13.2.1 NvM Service Dependencies**

**ServiceNeeds kind [NvBlockNeeds](#page-226-0)**

**RoleBasedBswModuleEntryAssignment**

• NvM\_ReadBlock [0..1]

• NvM\_WriteBlock [0..1]

• NvM\_EraseNvBlock [0..1]

• NvM\_ReadPRAMBlock [0..1]

• NvM\_WritePRAMBlock [0..1]

• NvM\_SetDataIndex [0..1]

• NvM\_InvalidateNvBlock [0..1]

• NvM\_RestoreBlockDefaults [0..1]

• NvM\_RestorePRAMBlockDefaults [0..1]

<span id="page-232-3"></span>RAM Block.

233 of 346

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

service. Each use case is discussed in a separate sub-chapter.

<span id="page-232-1"></span>**13.2.1.1 Nvm Use Case: Permanent RAM Block**

*Note* This represents an abstract base class for ServiceNeeds related to DoIP. *Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

<span id="page-232-2"></span>**Table 13.20: DoIpServiceNeeds**

This chapter describes the usage of the specific meta-classes derived from [Service-](#page-221-0)[Needs](#page-221-0) within a Basic Software Module. The meta-class [NvBlockNeeds](#page-226-0) is used to define requirements to configure the NVRAM Manager Service. There are several use cases how a Basic Software Module can interact with the NVRAM Manager

Scenario: a Basic Software Module is using an an NvBlock with a Permanent

For every used [BswModuleEntry](#page-34-1) provided by the NvM it is necessary to create a [RoleBasedBswModuleEntryAssignment](#page-219-1) and set the value of the attribute [role](#page-219-2) of the [RoleBasedBswModuleEntryAssignment](#page-219-1) to the name of the used standardized [BswModuleEntry](#page-34-1). The following [BswModuleEntry](#page-34-1)s shall (i.e.

lower multiplicity > 0) or can (lower multiplicity = 0) be used in this context:

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[TPS\_BSWMDT\_04116] Setup for Nvm Use Case: Permanent RAM Block** d

• NvM\_GetDataIndex [0..1]

• NvM\_GetErrorStatus [0..1]

• NvM\_CancelJobs [0..1]

**RoleBasedDataAssignment**

• ramBlock [1]

**RoleBasedDataTypeAssignment**

**ServiceNeeds kind [NvBlockNeeds](#page-226-0)**

N/A

<span id="page-233-1"></span>rary RAM Block.

234 of 346

c*()*

• defaultValue [0 .. 1]

[SWS\_NvM\_00736], and [SWS\_NvM\_00737].

<span id="page-233-0"></span>**13.2.1.2 Nvm Use Case: Temporary RAM Block**

• NvM\_SetBlockProtection [0..1]

• NvM\_SetRamBlockStatus [0..1]

• NvM\_SetBlockLockStatus [0..1]

• InitBlockCallbackFunction [0..1]

• NvM\_SingleBlockCallbackFunction [0..1]

of the [RoleBasedDataAssignment](#page-219-0) shall be set to ramBlock.

[BasedDataAssignment](#page-219-0) shall be set to defaultValue.

Therefore, the following roles are applicable:

[RoleBasedDataAssignment](#page-219-0) shall be created that refers to the [Variable-](#page-107-0)[DataPrototype](#page-107-0) in the role [usedDataElement](#page-220-0). The value of the attribute [role](#page-220-3)

Optionally, it is possible to create an additional [RoleBasedDataAssignment](#page-219-0) to a [ParameterDataPrototype](#page-107-1) in the role [usedParameterElement](#page-220-1). The value of the [ParameterDataPrototype](#page-107-1) is then taken as the initial or default value for the NvBlock. In this case the value of the attribute [role](#page-220-3) of the [Role-](#page-219-0)

For more information please refer to [SWS\_NvM\_00734], [SWS\_NvM\_00735],

Scenario: a Basic Software Module is using some NV blocks with a Tempo-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[TPS\_BSWMDT\_04117] Setup for Nvm Use Case: Temporary RAM Block** d

**RoleBasedBswModuleEntryAssignment** valid roles:

• NvM\_RestoreBlockDefaults [0..1]

• NvM\_ReadBlock [0..1]

• NvM\_WriteBlock [0..1]

• NvM\_EraseNvBlock [0..1]

• NvM\_SetDataIndex [0..1]

• NvM\_GetDataIndex [0..1]

• NvM\_GetErrorStatus [0..1]

• NvM\_CancelJobs [0..1]

shall be set to defaultValue.

• defaultValue [0 .. 1]

• temporaryRamBlock [0 .. 1]

**RoleBasedDataTypeAssignment**

<span id="page-234-0"></span>c*()*

235 of 346

**RoleBasedDataAssignment**

• NvM\_InvalidateNvBlock [0..1]

• NvM\_SetBlockProtection [0..1]

• NvM\_SetRamBlockStatus [0..1]

• NvM\_SetBlockLockStatus [0..1]

• InitBlockCallbackFunction [0..1]

Therefore, the following roles are applicable:

used to calculate the NVRAM block. [\[constr\\_4088\]](#page-234-0) applies.

• NvM\_SingleBlockCallbackFunction [0..1]

[RoleBasedDataAssignment](#page-219-0) may be created that refers to a [ParameterDat](#page-107-1)[aPrototype](#page-107-1) in the role [usedParameterElement](#page-220-1). The value of the [Parame](#page-107-1)[terDataPrototype](#page-107-1) is then taken as the initial or default value for the NvBlock. In this case the value of the attribute [role](#page-220-3) of the [RoleBasedDataAssignment](#page-219-0)

This denotes the type of the temporary Ram Block. The type information can be

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

For every used [BswModuleEntry](#page-34-1) provided by the NvM it is necessary to create a [RoleBasedBswModuleEntryAssignment](#page-219-1) and set the value of the attribute [role](#page-219-2) of the [RoleBasedBswModuleEntryAssignment](#page-219-1) to the name of the used standardized [BswModuleEntry](#page-34-1). The following [BswModuleEntry](#page-34-1)s shall (i.e.

lower multiplicity > 0) or can (lower multiplicity = 0) be used in this context:

**[constr\_4088] Existence of [RoleBasedDataTypeAssignment](#page-221-1).[role](#page-221-2) vs. [Role-](#page-219-0)[BasedDataAssignment](#page-219-0).[role](#page-220-3)** d The usage of a [RoleBasedDataTypeAssignment](#page-221-1) with attribute [role](#page-221-2) set to the value temporaryRamBlock is only allowed if **no** [Role-](#page-219-0)[BasedDataAssignment](#page-219-0) defined with attribute [role](#page-220-3) set to value defaultValue ex-

The rationale for [\[constr\\_4088\]](#page-234-0) is that the existence of a [RoleBasedDataAssign](#page-219-0)[ment](#page-219-0) would already provide sufficient information for the intended purpose. The parallel existence of a [RoleBasedDataTypeAssignment](#page-221-1) is therefore fully redundant and

Scenario: a Basic Software Module is using some NV blocks where the RAM Block is synchronized by means of explicit synchronizatin using the mirror interfaces.

<span id="page-235-1"></span>**[TPS\_BSWMDT\_04118] Setup for Nvm Use Case: RAM Block synchronised with**

lower multiplicity > 0) or can (lower multiplicity = 0) be used in this context:

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

For every used [BswModuleEntry](#page-34-1) provided by the NvM it is necessary to create a [RoleBasedBswModuleEntryAssignment](#page-219-1) and set the value of the attribute [role](#page-219-2) of the [RoleBasedBswModuleEntryAssignment](#page-219-1) to the name of the used standardized [BswModuleEntry](#page-34-1). The following [BswModuleEntry](#page-34-1)s shall (i.e.

<span id="page-235-0"></span>**13.2.1.3 Nvm Use Case: RAM Block with explicit synchronization**

ists in the owning [BswServiceDependency](#page-218-0). c*()*

**RoleBasedBswModuleEntryAssignment** valid roles:

• NvM\_RestoreBlockDefaults [0..1]

• NvM\_RestorePRAMBlockDefaults [0..1]

could only lead to potential inconsistencies.

• NvM\_ReadBlock [0..1]

• NvM\_WriteBlock [0..1]

• NvM\_EraseNvBlock [0..1]

• NvM\_ReadPRAMBlock [0..1]

• NvM\_WritePRAMBlock [0..1]

• NvM\_SetDataIndex [0..1]

• NvM\_GetDataIndex [0..1]

• NvM\_GetErrorStatus [0..1]

236 of 346

• NvM\_SetBlockProtection [0..1]

• NvM\_SetRamBlockStatus [0..1]

• NvM\_SetBlockLockStatus [0..1]

• NvM\_InvalidateNvBlock [0..1]

**explicit synchronization** d

• NvM\_CancelJobs [0..1]

shall be set to defaultValue.

• defaultValue [0 .. 1]

ror size. [\[constr\\_4088\]](#page-234-0) applies.

<span id="page-236-0"></span>**13.2.2 Diagnostic Service Dependency**

<span id="page-236-1"></span>**13.2.2.1 Function Inhibition Needs**

• temporaryRamBlock [0 .. 1]

[ServiceNeeds](#page-221-0) within a Basic Software Module.

to configure the Function Inhibition Manager.

related to the AUTOSAR Function Inhibition Manager, see [\[25\]](#page-10-7)).

**RoleBasedDataTypeAssignment**

c*()*

237 of 346

Therefore, the following roles are applicable:

**RoleBasedDataAssignment**

• NvM\_SingleBlockCallbackFunction [0..1]

[RoleBasedDataAssignment](#page-219-0) may be created that refers to a [ParameterDat](#page-107-1)[aPrototype](#page-107-1) in the role [usedParameterElement](#page-220-1). The value of the [Parame](#page-107-1)[terDataPrototype](#page-107-1) is then taken as the initial or default value for the NvBlock. In this case the value of the attribute [role](#page-220-3) of the [RoleBasedDataAssignment](#page-219-0)

This denotes the type of the internal data structure synchronized with NvMRead-RamBlockFromNvM and NvMWriteRamBlockToNvM interface. The type information can be used to calculate the NVRAM block size and minimum RAM Mir-

This chapter describes the usage of the specific diagnostic meta-classes derived from

The meta-class [FunctionInhibitionNeeds](#page-231-1) is used to define requirements in order

A [BswInternalBehavior](#page-67-0) may provide several [FunctionInhibitionNeeds](#page-231-1) elements, each defines the requirements related to one function inhibition ID (for the terms

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• InitBlockCallbackFunction [0..1]

• NvM\_ReadRamBlockFromNvm [1]

• NvM\_WriteRamBlockToNvm [1]

**13.2.2.1.1 Function Inhibition Manager Service use Case: read function permis-**

<span id="page-237-0"></span>**[TPS\_BSWMDT\_04119] Setup for Function Inhibition Manager Service use Case:**

Scenario: a Basic Software Module reads the function permission from FiM in

**13.2.2.1.2 Function Inhibition Manager Service use Case: react on suppressed**

<span id="page-237-1"></span>**[TPS\_BSWMDT\_04167] Setup for Function Inhibition Manager Service use Case:**

Scenario: a Basic Software Module wants to react on suppressed or unavailable events and disable the permission to run for a FID. In this case, the following setup

Note: for variant coding [ClientServerInterface](#page-282-1), ControlFunctionAvailable is used to deactivate a certain functionality (e.g. to set the FID to not available).

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**ServiceNeeds kind** [FunctionInhibitionAvailabilityNeeds](#page-291-0)

**RoleBasedBswModuleEntryAssignment** valid roles:

• FiM\_SetFunctionAvailable [1]

For more information please refer to [SWS\_Fim\_00106].

order to enable or disable a functionality. In this case the following setup apply:

**ServiceNeeds kind** [FunctionInhibitionNeeds](#page-231-1)

**RoleBasedBswModuleEntryAssignment** valid roles:

• FiM\_GetFunctionPermission [1]

**or unavailable events**

**sion**

**read function permission** d

**RoleBasedDataAssignment**

**read function permission** d

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

applies:

N/A

N/A

c*()*

238 of 346

The meta-classes [DiagnosticEventNeeds](#page-255-1) is used to define requirements in order

An [BswInternalBehavior](#page-67-0) may provide several [DiagnosticEventNeeds](#page-255-1) elements that each defines the requirements related to one diagnostic monitor. (For the

**13.2.2.2.1 Dem Service Use Case: diagnostic monitor, debouncing by Dem**

Scenario: a Basic Software Module implements a Diagnostic Monitor. The debouncing of the failure condition shall be configured and processed by the Dem. In this

**[TPS\_BSWMDT\_04120] Basic Software Module implements a Diagnostic**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

terms related to the AUTOSAR Diagnostic Event Manager see [\[26\]](#page-10-8)).

<span id="page-238-0"></span>**13.2.2.2 Diagnostic Event Needs**

<span id="page-238-1"></span>case the following setup apply:

**Monitor** d

to configure the Diagnostic Event Manager Service.

**ServiceNeeds kind** [DiagnosticEventNeeds](#page-255-1)

• Dem\_SetEventStatus [1]

• Dem\_GetEventStatus [0..1]

• Dem\_GetEventFailed [0..1]

• Dem\_GetEventTested [0..1]

• Dem\_GetDTCOfEvent [0..1]

• Dem\_SetEventDisabled [0..1]

• InitMonitorForEvent [0..1]

• DemClearEventAllowed [0..1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

239 of 346

• DemTriggerOnEventStatus [0..1]

**RoleBasedBswModuleEntryAssignment** valid roles:

• Dem\_ResetEventDebounceStatus [0..1]

**13.2.2.2.2 Service Use Case: Basic Software Module implements a Hard-**

Scenario: when a hardware component is detected as being defective, the Dem shall

**[TPS\_BSWMDT\_04139] Dem Use Case: Bsw Module implements a hardware**

The meta-class [DiagnosticValueNeeds](#page-240-0) is used to define requirements in order to configure the Diagnostic Communication Manager Service as well as the Diagnostic Event Manager Service. The DcM and Dem can access local values via callback func-

The attribute [DiagnosticValueNeeds](#page-240-0).[diagnosticValueAccess](#page-240-1) of type [Diag](#page-240-2)[nosticValueAccessEnum](#page-240-2) allows for distinguishing between current values to read diagnostic information (readOnly) and data elements which are additionally classified

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-239-1"></span>inform the Bsw Module which is responsible for executing a hardware-shutdown.

**ware Shutdown**

**RoleBasedPortAssignment** valid roles:

<span id="page-239-0"></span>**13.2.2.3 Diagnostic Communication Needs**

**RoleBasedDataAssignment**

**RepresentedPortGroups**

as configurable (readWrite).

**ServiceNeeds kind** [DiagnosticComponentNeeds](#page-285-1)

• DemTriggerOnComponentStatus [1]

**shutdown** d

N/A

N/A

c*()*

tions.

240 of 346

is aggregated within BswModuleDependency.

This attribute represents the length of data (in bytes) provided for this particular PID signal.

read and written or whether it is to be handled

value. This allows to predefine the DID number if the responsible function developer has received a particular requirement from the OEM or from a

the software-component to react synchronously on a request or whether it processes the request in background but still the DCM has to issue the call again to eventually obtain the result of the request.

0..1 attr This attribute controls whether the data can be

0..1 attr This attribute controls whether interaction requires

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **DiagnosticValueNeeds**

item.

<span id="page-240-1"></span>diagnostic ValueAcce

fixedLengt

processing Style

241 of 346

ss

h

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

software specifications (SWS).

[Referrable,](#page-303-1) [ServiceNeeds](#page-221-0) *Attribute Type Mul. Kind Note*

> [DiagnosticValue](#page-240-2) [AccessEnum](#page-240-2)

> [DiagnosticProce](#page-241-0) [ssingStyleEnum](#page-241-0)

*Enumeration* **DiagnosticValueAccessEnum**

*Literal Description*

by the Dem or Dcm module.

**Tags:** atp.EnumerationValue=0

*Note* Specifies the general needs on the configuration of the Diagnostic Communication

taken via assignedData in the role "signalBasedDiagnostics".

*Base* ARObject, [DiagnosticCapabilityElement,](#page-231-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

dataLength PositiveInteger 0..1 attr This attribute is applicable only if the ServiceNeed

didNumber PositiveInteger 0..1 attr This represents a Data identifier for the diagnostic

<span id="page-240-2"></span>**Table 13.21: DiagnosticValueNeeds**

*Note* Defines the access of the configured diagnostic current values which will be used

readOnly The access to the data element is limited to read-only. This is typically used to

— AUTOSAR CONFIDENTIAL —

read-out diagnostic information (e.g. current values).

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

read-only.

standardization body.

[Boolean](#page-282-0) 0..1 attr This attribute controls whether the data length of the data is fixed.

<span id="page-240-0"></span>Manager (DCM) which are not related to a particular item (e.g. a PID). The main use case is the mapping of service ports to the DCM which are not related to a particular

In the case of using a sender receiver communicated value, the related value shall be

In case of using a client/server communicated value, the related value shall be communicated via the port referenced by asssignedPort. The details of this communication (e.g. appropriate naming conventions) are specified in the related

readWrite The value of the diagnostic data element is classified as configurable (read and

writeOnly The access to the data element is limited to write-only. This supports the use case

<span id="page-241-0"></span>**Table 13.22: DiagnosticValueAccessEnum**

*Note* This meta-class represents the ability to define the processing style of diagnostic

where the Dcm just writes data to the application software without the intention to

The software-component processes the request in background but still the Dcm

The software-component processes the request in background but still the Dcm has to issue the call again to eventually obtain the result of the request or handle

The software-component is supposed to react synchronously on the request.

**Table 13.23: DiagnosticProcessingStyleEnum**

The meta-class [DiagnosticRoutineNeeds](#page-241-1) is used to define requirements to configure the Diagnostic Communication Manager Service. A Basic Software Module may provide [BswModuleEntry](#page-34-1)s (for example, "start", "stop", and "RequestResults"). The [BswModuleEntry](#page-34-1)s correspond to the diagnostic service RoutineControl for one routine identifier. The enumeration parameter [DiagnosticRoutineType-](#page-242-0)[Enum](#page-242-0) is used to define whether the diagnostic server or client is responsible for stop-

*Note* Specifies the general needs on the configuration of the Diagnostic Communication

*Base* ARObject, [DiagnosticCapabilityElement,](#page-231-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

<span id="page-241-1"></span>Manager (Dcm) which are not related to a particular item (e.g. a PID). The main use case is the mapping of service ports to the Dcm which are not related to a particular

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

has to issue the call again to eventually obtain the result of the request.

write access is possible).

read it back,

*Enumeration* **DiagnosticProcessingStyleEnum**

requests.

error code.

*Class* **DiagnosticRoutineNeeds**

[Referrable,](#page-303-1) [ServiceNeeds](#page-221-0) *Attribute Type Mul. Kind Note*

item.

*Literal Description*

processing StyleAsynchronous

processing StyleAsynchronousWith

processing StyleSynchronous

ping the routine.

242 of 346

Error

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

1 attr This denotes the type of diagnostic routine which

<span id="page-242-0"></span>from a standardization body.

is implemented by the referenced server port.

diagnostic routine. This allows to predefine the RID number if the a function developer has

received a particular requirement from the OEM or

*Attribute Type Mul. Kind Note*

ridNumber PositiveInteger 0..1 attr This represents a routine identifier for the

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

figure the Diagnostic Communication Manager Service.

[Referrable,](#page-303-1) [ServiceNeeds](#page-221-0) *Attribute Type Mul. Kind Note*

[DiagnosticValue](#page-240-0)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

while the routine is running.

*Note* This enumerator specifies the different types of diagnostic routines.

**Table 13.24: DiagnosticRoutineNeeds**

asynchronous This indicates that the diagnostic server is not blocked while the diagnostic routine

synchronous This indicates that the diagnostic routine blocks the diagnostic server in the ECU

<span id="page-242-1"></span>**Table 13.25: DiagnosticRoutineTypeEnum**

The meta-class [DiagnosticIoControlNeeds](#page-242-1) is used to define requirements to con-

*Note* Specifies the general needs on the configuration of the Diagnostic Communication

*Base* ARObject, [DiagnosticCapabilityElement,](#page-231-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

didNumber PositiveInteger 0..1 attr This represents a Data identifier for the diagnostic

— AUTOSAR CONFIDENTIAL —

Manager (DCM) which are not related to a particular item (e.g. a PID). The main use case is the mapping of service ports to the Dcm which are not related to a particular

> 0..1 ref Reference to the DiagnosticValueNeeds indicating the access to the current value via

> > requirement from the OEM or from a

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

supports temporary freezing of I/O value.

value. This allows to predefine the DID number if the a function developer has received a particular

signalBasedDiagnostics.

standardization body.

[Boolean](#page-282-0) 0..1 attr This attribute determines, if the referenced port

[DiagnosticRouti](#page-242-0) [neTypeEnum](#page-242-0)

*Enumeration* **DiagnosticRoutineTypeEnum**

is running.

*Class* **DiagnosticIoControlNeeds**

item.

[Needs](#page-240-0)

currentVal

freezeCurr entStateSu pported

243 of 346

ue

*Literal Description*

diagRoutin eType

ResetToDefault operation in the service interface.

<span id="page-243-1"></span>supports temporarily setting of I/O value to a specific value provided by the diagnostic tester.

[Boolean](#page-282-0) 0..1 attr This represents a flag for the existence of the

[Boolean](#page-282-0) 0..1 attr This attribute determines, if the referenced port

**Table 13.26: DiagnosticIoControlNeeds**

*Note* This meta-class represents the needs of a software-component to verify the access to

**Table 13.27: DiagnosticsCommunicationSecurityNeeds**

*Note* Specifies the general needs on the configuration of the Diagnostic Communication Manager (Dcm) which are not related to a particular item (e.g. a PID or

*Base* ARObject, [DiagnosticCapabilityElement,](#page-231-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

**Table 13.28: DiagnosticCommunicationManagerNeeds**

**13.2.2.3.1 Dcm Service Use Case: read/write current values by [BswModuleEn-](#page-34-1)**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-1)s to read/write

**[TPS\_BSWMDT\_04121] Basic Software Module offers [BswModuleEntry](#page-34-1)s to**

— AUTOSAR CONFIDENTIAL —

DiagnosticRoutineNeeds). The main use case is the mapping of service ports to the

0..1 attr This represents the ability to define whether the

manufacturer or by a supplier.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-243-0"></span>usage of PortInterface ServiceRequestNotification has the characteristics of being initiated by a

*Base* ARObject, [DiagnosticCapabilityElement,](#page-231-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticsCommunicationSecurityNeeds**

[Referrable,](#page-303-1) [ServiceNeeds](#page-221-0) *Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagnosticCommunicationManagerNeeds**

[Referrable,](#page-303-1) [ServiceNeeds](#page-221-0) *Attribute Type Mul. Kind Note*

> DiagnosticServi ceRequestCallb ackTypeEnum

**[try](#page-34-1)s**

<span id="page-243-2"></span>current value via diagnostic services.

**read/write current value via diagnostic services** d

**ServiceNeeds kind** [DiagnosticValueNeeds](#page-240-0)

security level via diagnostic services.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

Dcm which are not related to a particular item.

resetToDef aultSuppor

shortTerm Adjustment Supported

serviceReq uestCallba ckType

244 of 346

ted

**RoleBasedBswModuleEntryAssignment** valid roles:

by the BSW module)

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

request routines via diagnostic services.

• Xxx\_Start [1]

• Xxx\_Stop [0..1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

245 of 346

**start/stop or request routines via diagnostic services** d

**ServiceNeeds kind** [DiagnosticRoutineNeeds](#page-241-1)

• Xxx\_RequestResults [0..1]

• Xxx\_StartConfirmation [0..1]

• Xxx\_StopConfirmation [0..1]

• Xxx\_RequestResultsConfirmation [0..1]

**RoleBasedBswModuleEntryAssignment** valid roles:

N/A

N/A

c*()*

• Xxx\_ReadData [0..1] (1 in case read is supported)

• Xxx\_WriteData [0..1] (1 in case write is supported)

• Xxx\_ReadDataLength [0..1] (1 in case of variable length)

**13.2.2.3.2 Dcm Service Use Case: start/stop or request routine results**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-1)s to start/stop or

<span id="page-244-0"></span>**[TPS\_BSWMDT\_04122] Basic Software Module offers [BswModuleEntry](#page-34-1)s to**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• Xxx\_ConditionCheckRead [0..1] ](1 in case the read condition is provided

**13.2.2.3.3 Dcm Service Use Case: IO control**

<span id="page-245-0"></span>trys to adjust the IO signal via diagnostic services.

**adjust the IO signal via diagnostic services** d

• Xxx\_ReadData [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

**Information**

tocol, session and security information.

N/A

N/A

c*()*

**ServiceNeeds kind** [DiagnosticIoControlNeeds](#page-242-1)

**RoleBasedBswModuleEntryAssignment** valid roles:

• Xxx\_ReturnControlToECU [0..1]

• Xxx\_FreezeCurrentState [0..1]

• Xxx\_ShortTermAdjustment [0..1]

**access protocol, session and security information** d

**RoleBasedBswModuleEntryAssignment** valid roles:

• Dcm\_GetSecurityLevel [0..1]

• Dcm\_GetSesCtrlTypel [0..1]

**RoleBasedDataAssignment**

N/A

246 of 346

• Dcm\_GetActiveProtocol [0..1]

• Dcm\_ResetToDefaultSession [0..1]

**ServiceNeeds kind** [DiagnosticCommunicationManagerNeeds](#page-243-0)

• Xxx\_ResetToDefault [0..1]

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-1)s BswModuleEn-

**[TPS\_BSWMDT\_04123] Basic Software Module offers [BswModuleEntry](#page-34-1)s to**

**13.2.2.3.4 Dcm Service Use Case: Access to protocol, session and security**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-1)s to access pro-

<span id="page-245-1"></span>**[TPS\_BSWMDT\_04124] Basic Software Module offers [BswModuleEntry](#page-34-1)s to**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**13.2.2.3.5 Dcm Service Use Case: Seed / Key handling for security level access**

Scenario: a Basic Software Module offers [BswModuleEntry](#page-34-1)s for the Seed and Key handling for security level access and the optional security attempt counter han-

**[TPS\_BSWMDT\_04125] Basic Software Module offers [BswModuleEntry](#page-34-1)s for the Seed adn Key handling for security level access and the optional security**

The meta-class [ObdPidServiceNeeds](#page-299-1) is used to define requirements to configure

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-1)s BswModuleEn-

<span id="page-246-2"></span>**[TPS\_BSWMDT\_04165] Basic Software Module offers [BswModuleEntry](#page-34-1)s to**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**and the optional security attempt counter handling**

**ServiceNeeds kind** [DiagnosticsCommunicationSecurityNeeds](#page-243-1)

**RoleBasedBswModuleEntryAssignment** valid roles:

• Xxx\_GetSecurityAttemptCounter [0..1]

• Xxx\_SetSecurityAttemptCounter [0..1]

OBD Services in relation to a particular PID (parameter identifier).

**13.2.2.4.1 OBD Service Use Case: Read value via OBD services**

• Xxx\_CompareKey [1]

• Xxx\_GetSeed [1]

**RoleBasedDataTypeAssignment**

**attempt counter handling** d

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

<span id="page-246-0"></span>**13.2.2.4 OBD Service Needs**

trys to read value via OBD services.

**read value via OBD services** d

N/A

N/A

c*()*

247 of 346

N/A

c*()*

<span id="page-246-1"></span>dling.

**ServiceNeeds kind** [ObdPidServiceNeeds](#page-299-1)

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

**RoleBasedBswModuleEntryAssignment** valid roles:

• Xxx\_ReadData [1] (1 in case read is supported)

OBD Services in relation to a given InfoType (OBD Service 09).

<span id="page-247-2"></span>trys to read vehicle information via OBD services.

**read vehicle information via OBD services** d

**ServiceNeeds kind** [ObdInfoServiceNeeds](#page-299-2)

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

<span id="page-247-0"></span>**13.2.3 Watchdog Service Dependencies**

<span id="page-247-1"></span>**13.2.4 Watchdog Service use Case: Local Supervision**

N/A

N/A

c*()*

see [\[27\]](#page-10-9).

248 of 346

**RoleBasedBswModuleEntryAssignment** valid roles:

The meta-class [ObdInfoServiceNeeds](#page-299-2) is used to define requirements to configure

**13.2.2.4.2 OBD Service Use Case: Read vehicle information via OBD services**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-34-1)s BswModuleEn-

**[TPS\_BSWMDT\_04166] Basic Software Module offers [BswModuleEntry](#page-34-1)s to**

• Xxx\_GetInfoTypeValueData [1] (1 in case read is supported)

The meta-class [SupervisedEntityNeeds](#page-229-0) is used to define requirements to configure the Watchdog Service. For the terms related to the AUTOSAR Watchdog Manager

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The service interaction with the *Watchdog Manager* consists of two aspects:

For each of the two aspects a separated [ServiceNeeds](#page-221-0) is defined. However, the [BswServiceDependency](#page-218-0)s that own these [ServiceNeeds](#page-221-0) are semantically bound

In other words, the usage of two kinds of [BswServiceDependency](#page-218-0) in concert creates a higher-level semantics. Of course, in order to express this higher-level semantics a

However, since the [BswServiceDependency](#page-218-0) represents a generic concept the actual reference needs to be implemented on the level of specific subclass of [Service-](#page-221-0)[Needs](#page-221-0), in this case the [SupervisedEntityNeeds](#page-229-0) and the [SupervisedEntity-](#page-249-0)

The former refers to the latter in order to express the relation of a supervised entity to

*Note* Specifies the abstract needs on the configuration of the Watchdog Manager for one

[Boolean](#page-282-0) 1 attr True/false: supervision activation status of

start.

[Boolean](#page-282-0) 1 attr True: software-component shall be allowed to

[TimeValue](#page-325-1) 1 attr Expected cycle time of alive trigger of this

[TimeValue](#page-325-1) 1 attr Maximum cycle time of alive trigger of this

[TimeValue](#page-325-1) 1 attr Minimum cycle time of alive trigger of this

— AUTOSAR CONFIDENTIAL —

SupervisedEntity shall be enabled/disabled at

**Tags:** vh.latestBindingTime=preCompileTime

deactivate supervision of this SupervisedEntity false: software-component shall be not allowed to deactivate supervision of this SupervisedEntity

\* ref This reference indicates the checkpoints

**Stereotypes:** atpVariation

SupervisedEntity (in seconds).

SupervisedEntity (in seconds).

SupervisedEntity (in seconds).

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

belonging to the Supervised Entity.

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

reference between the [BswServiceDependency](#page-218-0)s has to be available.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

• supervised entity

and cannot be used independently of each other.

• checkpoint

[CheckpointNeeds](#page-249-0).

*Class* **SupervisedEntityNeeds**

specific Supervised Entity.

*Attribute Type Mul. Kind Note*

[SupervisedEntit](#page-249-0) [yCheckpointNe](#page-249-0)

[eds](#page-249-0)

its checkpoints.

activateAt Start

checkpoint

enableDea ctivation

expectedAl iveCycle

maxAliveC ycle

minAliveCy

cle

249 of 346

s

SupervisedEntity which shall be tolerated until the supervision status of the SupervisedEntity is set to WDGM\_ALIVE\_EXPIRED (see SWS WdgM for

Note that this value has to be recalculated with respect to the WdgM's own cycle time for ECU

PositiveInteger 1 attr Number of consecutive failed alive cycles for this

more details).

<span id="page-249-0"></span>configuration.

**Table 13.29: SupervisedEntityNeeds**

**Table 13.30: SupervisedEntityCheckpointNeeds**

<span id="page-249-1"></span>**[TPS\_BSWMDT\_04129] Definition a Supervised Entity in a Basic Software**

For more information please refer to [SWS\_WdgM\_00333], and [SWS\_WdgM\_00335].

Please note that an [BswInternalBehavior](#page-67-0) may provide several [SupervisedEn](#page-229-0)[tityNeeds](#page-229-0) elements where each defines the requirements in relation to one super-

**[TPS\_BSWMDT\_04157] Definition of Checkpoints for a Supervised Entity in a**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**ServiceNeeds kind** : [SupervisedEntityCheckpointNeeds](#page-249-0)

*Note* Specifies the abstract needs on the configuration of the Watchdog Manager to

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

*Attribute Type Mul. Kind Note*

*Class* **SupervisedEntityCheckpointNeeds**

*Attribute Type Mul. Kind Note* – – – – –

**ServiceNeeds kind** : [SupervisedEntityNeeds](#page-229-0)

• WdgM\_GetLocalStatus [0..1]

• WdgM\_LocalMode [0..1]

**RoleBasedDataAssignment**

**Basic Software Module** d

**RoleBasedDataTypeAssignment**

**RoleBasedBswModuleEntryAssignment** valid roles:

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

support a Checkpoint for a Supervised Entity.

toleratedF ailedCycle

**Module** d

N/A

N/A

<span id="page-249-2"></span>vised entity.

250 of 346

c*()*

s

**RoleBasedBswModuleEntryAssignment** valid roles:

For more information please refer to [SWS\_WdgM\_00333], and [SWS\_WdgM\_00335].

Please note that an [BswInternalBehavior](#page-67-0) may provide several [SupervisedEn](#page-249-0)[tityCheckpointNeeds](#page-249-0) elements where each defines the relation to one [Super-](#page-229-0)

<span id="page-250-0"></span>**13.2.5 Watchdog Service use Case: Control global supervision or get global**

Scenario: a Basic Software Module either controls the global operation of the watchdog manager or gets information about the current operations status requiring at

For instance the Basic Software Module sets the current mode of the Watchdog Manager according the operational state of the ECU or polls the global supervision

**[TPS\_BSWMDT\_04158] Setup for a Basic Software Module which sets or gets**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• WdgM\_CheckpointReached [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

**supervision status**

least one of the following use cases:

<span id="page-250-1"></span>In this case the following setup applies:

**RoleBasedPortAssignment** valid roles:

**ServiceNeeds kind** : [GlobalSupervisionNeeds](#page-291-1)

• WdgM\_GetGlobalStatus [0..1]

• WdgM\_GetFirstExpiredSEID [0..1]

**Global Supervision Status** d

• Sets the current mode of Watchdog Manager

• Gets the current mode of the Watchdog Manager

• Gets the global supervision status of the Watchdog Manager

• Instructs the Watchdog Manager to cause a watchdog reset

• Identifier of the supervised entity that first reached the expired state

N/A

N/A

[visedEntityNeeds](#page-229-0) .

c*()*

status.

251 of 346

• WdgM\_GetLocalStatus [0..1]

• WdgM\_PerformReset [0..1]

<span id="page-251-0"></span>**13.2.6 ECU State Manager Service Needs**

The meta-class [EcuStateMgrUserNeeds](#page-230-0) is used to define the requirements to configure the ECU State Manager Service. There are actually two variants of AUTOSAR ECU management: flexible and fixed. An [BswInternalBehavior](#page-67-0) may provide several [EcuStateMgrUserNeeds](#page-230-0) elements where each defines the requirements from one "user" of the EcuM Service (for the terms related to the AUTOSAR ECU State

*Note* Specifies the abstract needs on the configuration of the ECU State Manager for one

**Table 13.31: EcuStateMgrUserNeeds**

**[TPS\_BSWMDT\_04131] Basic Software Module reads the current ECU mode**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

"user". This class currently contains no attributes. Its name can be regarded as a symbol identifying the user from the viewpoint of the component or module which

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

<span id="page-251-1"></span>**13.2.6.1 EcuM Fixed Use Case: read current ECU Mode**

**RoleBasedBswModuleEntryAssignment** valid roles:

Scenario: a Basic Software Module reads the current ECU mode.

• WdgM\_GetMode [0..1]

• WdgM\_SetMode [0..1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

*Class* **EcuStateMgrUserNeeds**

owns this class.

<span id="page-251-2"></span>In this case the following rules apply:

• EcuM\_CurrentMode [1]

**(fixed variant)** d

252 of 346

*Attribute Type Mul. Kind Note* – – – – –

N/A

N/A

Manager see [\[28\]](#page-10-10)).

c*()*

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

<span id="page-252-2"></span>In this case the following rules apply:

tions before the ECU is shut down.

<span id="page-252-0"></span>**13.2.6.2 EcuM Fixed Use Case: request a certain ECU state**

Module may request either the state RUN or POST\_RUN.

**RoleBasedBswModuleEntryAssignment** valid roles:

<span id="page-252-1"></span>**13.2.6.3 EcuM Fixed Use Case: select Shutdown Target**

**RoleBasedBswModuleEntryAssignment** valid roles:

responds to the "select shutdown target" use case of the flex EcuM.

• EcuM\_RequestPOSTRUN [1]

• EcuM\_ReleasePOSTRUN [1]

• EcuM\_RequestRUN [1]

• EcuM\_ReleaseRUN [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

In this case the following rules apply:

**target (fixed variant)** d

253 of 346

Scenario: a Basic Software Module needs to keep the ECU alive or needs to execute operations before the ECU is shut down. For this purpose the Basic Software

**[TPS\_BSWMDT\_04132] Basic Software Module shall keep the ECU alive**

Basic Software Module needs to keep the ECU alive or needs to execute opera-

Scenario: a Basic Software Module wants to select a shutdown target. This cor-

<span id="page-252-3"></span>**[TPS\_BSWMDT\_04133] Basic Software Module wants to select a shutdown**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

N/A

N/A

**(fixed variant)** d

N/A

N/A

c*()*

c*()*

• EcuM\_GetShutdownTarget [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

In this case the following rules apply:

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

<span id="page-253-3"></span>In this case the following rules apply:

**target (flexible variant)** d

254 of 346

N/A

N/A

**(fixed variant)** d

N/A

N/A

c*()*

c*()*

• EcuM\_SelectShutdownTarget [1]

• EcuM\_GetLastShutdownTarget [1]

<span id="page-253-0"></span>**13.2.6.4 EcuM Fixed Use Case: select Boot Target**

**RoleBasedBswModuleEntryAssignment** valid roles:

<span id="page-253-1"></span>**13.2.6.5 EcuM Flex Use Case: select Shutdown Target**

**RoleBasedBswModuleEntryAssignment** valid roles:

• EcuM\_SelectShutdownTarget [1]

• EcuM\_GetShutdownTarget [1]

responds to the "select shutdown target" use case of the fix EcuM.

• EcuM\_GetBootTarget [1]

• EcuM\_SelectBootTarget [1]

Scenario: a Basic Software Module wants to select a boot target.

<span id="page-253-2"></span>**[TPS\_BSWMDT\_04134] Basic Software Module wants to select a boot target**

Scenario: a Basic Software Module wants to select a shutdown target. This cor-

**[TPS\_BSWMDT\_04135] Basic Software Module wants to select a shutdown**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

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

255 of 346

c*()*

c*()*

• EcuM\_SelectShutdownCause [1]

<span id="page-254-0"></span>**13.2.6.6 EcuM Flex Use Case: select Boot Target**

**RoleBasedBswModuleEntryAssignment** valid roles:

• EcuM\_GetBootTarget [1]

• EcuM\_SelectBootTarget [1]

<span id="page-254-1"></span>**13.2.6.7 EcuM Flex Use Case: use Alarm Clock**

**RoleBasedBswModuleEntryAssignment** valid roles:

• EcuM\_SetRelWakeupAlarm [1]

• EcuM\_SetAbsWakeupAlarm [1]

Scenario: a Basic Software Module wants to use an alarm clock.

<span id="page-254-3"></span>**[TPS\_BSWMDT\_04137] Basic Software Module wants to use an alarm clock**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Scenario: a Basic Software Module wants to select a boot target.

<span id="page-254-2"></span>**[TPS\_BSWMDT\_04136] Basic Software Module wants to select a boot target**

• EcuM\_AbortWakeupAlarm [1]

<span id="page-255-0"></span>**13.3 Basic Software Production Errors**

name of the production error.

[Referrable,](#page-303-1) [ServiceNeeds](#page-221-0) *Attribute Type Mul. Kind Note*

[FunctionInhibitio](#page-231-1)

[DiagEventDebo](#page-256-0) [unceAlgorithm](#page-256-0)

[nNeeds](#page-231-1)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

The meta-class [DiagnosticEventNeeds](#page-255-1) is used to specify production errors in a

*Note* Specifies the abstract needs on the configuration of the Diagnostic Event Manager for

*Base* ARObject, [DiagnosticCapabilityElement,](#page-231-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

<span id="page-255-1"></span>one diagnostic event. Its shortName can be regarded as a symbol identifying the diagnostic event from the viewpoint of the component or module which owns this

In case the diagnostic event specifies a production error, the shortName shall be the

[Boolean](#page-282-0) 0..1 attr PTO (Power Take Off) has an impact on the

Manager.

Manger.

case.

— AUTOSAR CONFIDENTIAL —

dtcKind [DtcKindEnum](#page-258-0) 0..1 attr This attribute indicates the kind of the diagnostic

attribute is typically false.

\* ref This reference contains the link to a function

0..1 aggr Specifies the abstract need on the Debounce

monitor before delivering a result.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

respective emission-related event (OBD). This information shall be provided by SW-C description in order to consider the PTO relevance e.g. for readiness (PID \$01) computation. For events with dtcKind set to 'nonEmmissionRelatedDtc' this

identifier within the FiM which is used by the

Algorithm applied by the Diagnostic Event

monitor according to the SWS Diagnostic Event

This attribute applies for the UDS diagnostics use

• EcuM\_SetClock [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

*Class* **DiagnosticEventNeeds**

element.

N/A

N/A

c*()*

BSWMD.

considerPt oStatus

deferringFi

diagEvent Debounce Algorithm

256 of 346

d

Identifier used for inhibition of the diagnostic monitor. The FID might either inhibit the monitoring of a symptom or the reporting of

Identifier used for inhibition of the diagnostic monitor. Any of the FID inhibitions leads to an inhibition of the monitoring of a symptom or the

Code. This allows to predefine the Diagnostic Trouble Code, e.g. if the a function developer has received a particular requirement from the OEM or

This attribute applies for the OBD diagnostics use

module is allowed to report the related Events

Code. This allows to predefine the Diagnostic Trouble Code, e.g. if the a function developer has received a particular requirement from the OEM or

This attribute applies for the UDS diagnostics use

0..1 ref This represents the primary Function Inhibition

\* ref This represents the secondary Function Inhibition

reporting of detected faults.

from a standardization body.

0..1 attr This switch indicates whether or not the BSW

from a standardization body.

before Dem\_Init().

PositiveInteger 0..1 attr This represents a reasonable Diagnostic Trouble

detected faults.

PositiveInteger 0..1 attr This represents a reasonable Diagnostic Trouble

case.

<span id="page-256-0"></span>case.

This class inherits from Identifiable in order to allow further documentation of the expected or implemented debouncing and to use the category for the identification of

**Table 13.33: DiagEventDebounceAlgorithm**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Table 13.32: DiagnosticEventNeeds**

*Note* This class represents the ability to specify the pre-debounce algorithm which is

*Attribute Type Mul. Kind Note*

[FunctionInhibitio](#page-231-1)

[FunctionInhibitio](#page-231-1)

[ReportBehavior](#page-258-1)

*Class* **DiagEventDebounceAlgorithm (abstract)**

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

the expected / implemented debouncing. *Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

selected and/or required by the particular monitor.

[Enum](#page-258-1)

[nNeeds](#page-231-1)

[nNeeds](#page-231-1)

inhibitingFi

inhibitingS econdaryFi

obdDtcNu mber

reportBeha

udsDtcNu mber

257 of 346

vior

d

d

*Class* **DiagEventDebounceCounterBased**

DemDebounceCounterBased.

*Attribute Type Mul. Kind Note*

*Class* **DiagEventDebounceTimeBased**

DemDebounceTimeBase.

*Attribute Type Mul. Kind Note*

[Referrable](#page-303-1)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

[Referrable](#page-303-1)

counterBa sedFdcThr esholdStor ageValue

counterDe crementSt epSize

counterFail edThreshol

counterIncr ementStep Size

counterJu mpDown

counterJu mpDownV alue

counterJu mpUp

counterJu mpUpValu

counterPa ssedThres hold

258 of 346

e

d

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Note* This meta-class represents the ability to indicate that the counter-based debounce algorithm shall be used by the DEM for this diagnostic monitor.

*Base* ARObject, [DiagEventDebounceAlgorithm,](#page-256-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

This is related to set the ECUC choice container DemDebounceAlgorithmClass to

Integer 0..1 attr Threshold to allocate an event memory entry and

Integer 1 attr This value shall be taken to decrement the internal debounce counter.

Integer 1 attr This value shall be taken to increment the internal debounce counter.

[Boolean](#page-282-0) 1 attr This value activates or deactivates the counter

[Boolean](#page-282-0) 1 attr This value activates or deactivates the counter jump-up behavior.

Integer 1 attr This value represents the initial value of the

Integer 1 attr This value defines the event-specific limit that

This is related to set the EcuC choice container DemDebounceAlgorithmClass to

**Table 13.34: DiagEventDebounceCounterBased**

*Note* This meta-class represents the ability to indicate that the time-based pre-debounce algorithm shall be used by the Dem for this diagnostic monitor.

*Base* ARObject, [DiagEventDebounceAlgorithm,](#page-256-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

Integer 1 attr This value represents the initial value of the

jump-down behavior.

Integer 1 attr This value defines the event-specific limit that

to capture the Freeze Frame.

indicates the "failed" counter status.

internal debounce counter if the counting direction changes from incrementing to decrementing.

internal debounce counter if the counting direction changes from decrementing to incrementing.

indicates the "passed" counter status.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[TimeValue](#page-325-1) 0..1 attr Threshold to allocate an event memory entry and

[TimeValue](#page-325-1) 1 attr This value represents the event-specific delay

[TimeValue](#page-325-1) 1 attr This value represents the event-specific delay

This is related to setting the EcuC choice container DemDebounceAlgorithmClass to

If the FaultDetectionCounter value is accessible at a PortPrototype this PortPrototype

If the FaultDetectionAlogrithm is already known to be implemented by a specific BswModuleEntry the reference bswModuleEntry points to the function specification.

**Table 13.35: DiagEventDebounceTimeBased**

*Note* This meta-class represents the ability to indicate that the pre-debounce algorithm

*Base* ARObject, [DiagEventDebounceAlgorithm,](#page-256-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

<span id="page-258-0"></span>**Table 13.36: DiagEventDebounceMonitorInternal**

*Note* This enumeration defines the possible kinds of diagnostic monitors regarding the

This indicates that the monitor reports a OBD-relevant malfunction.

<span id="page-258-1"></span>**Table 13.37: DtcKindEnum**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

This indicates that the monitor reports a non-OBD-relevant malfunction.

to capture the Freeze Frame.

indicating the "failed" status.

indicating the "passed" status.

*Attribute Type Mul. Kind Note*

*Class* **DiagEventDebounceMonitorInternal**

DemDebounceMonitorInternal.

*Attribute Type Mul. Kind Note* – – – – –

OBD relevance.

*Enumeration* **ReportBehaviorEnum**

[Referrable](#page-303-1)

*Enumeration* **DtcKindEnum**

*Literal Description*

emission RelatedDtc

nonEmmissionRelated

Dtc

259 of 346

shall be referenced by an assignedPort.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

shall be used by the Dem for this diagnostic monitor.

timeBased FdcThresh oldStorage Value

timeFailed Threshold

timePasse dThreshold

*Note* This enumeration specifies the report status of related events before or after

This allows reporting related events before initialization

**Table 13.38: ReportBehaviorEnum**

<span id="page-259-0"></span>**[TPS\_BSWMDT\_04110] Declaration of production errors** d If a BSW module reports diagnostic events to the module DEM (= Diagnostic Event Manager ,see [\[26\]](#page-10-8)), its [BswInternalBehavior](#page-67-0) shall contain for each kind of diagnostic event one [Ser-](#page-218-1)

This diagnostic event is further characterized by the element [ServiceDepen](#page-218-1)[dency](#page-218-1).[serviceNeeds](#page-218-2) which shall be an instance of meta-class [Diagnos](#page-255-1)[ticEventNeeds](#page-255-1). If the diagnostic event describes a production error, its [Diagnos-](#page-255-1)

• **EXTENDED\_PRODUCTION\_ERROR** if it represents an extended production er-

Its [DiagnosticEventNeeds](#page-255-1).shortName shall be equal to the error symbol defined in the AUTOSAR SWS of the respective module if the production error is standardized.

Production errors and extended production errors are reported to the DEM via the Cfunction Dem\_SetEventStatus(). This scenario shall be specified in the following

**[TPS\_BSWMDT\_04111] BswServiceDependency refers to Dem\_SetEventStatus()** d A [BswModuleEntry](#page-34-1) representing the signature of the C-function Dem\_SetEventStatus() shall be specified. According to the rules [\[TPS\\_BSWMDT\\_04008\]](#page-38-0) and [\[TPS\\_BSWMDT\\_04016\]](#page-50-1) defined earlier in this document, its shortName shall have the value Dem\_SetEventStatus and the package

Each [BswServiceDependency](#page-218-0) representing a production error in a BSDWMD shall refer to this [BswModuleEntry](#page-34-1) via an aggregated [assignedEntryRole](#page-218-3) which has its [role](#page-219-2) attribute set to the value ReportErrorStatus. c*[\(RS\\_BSWMD\\_00045,](#page-18-7)*

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[ticEventNeeds](#page-255-1).[category](#page-293-0) attribute shall have one of the following values:

• **PRODUCTION\_ERROR** if it represents a production error.

For further information on production error reporting refer to [\[29\]](#page-10-11).

c*[\(RS\\_BSWMD\\_00045,](#page-18-7) [RS\\_BSWMD\\_00069\)](#page-20-7)*

diagnostic event initialization.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

[viceDependency](#page-218-1) element in the role [serviceDependency](#page-71-2).

reportAfterInit This allows reporting related events after initialization

*Literal Description*

reportBefore

ror.

<span id="page-259-1"></span>way:

location in XML shall be:

*[RS\\_BSWMD\\_00069\)](#page-20-7)*

260 of 346

AUTOSAR\_Dem/BswModuleEntrys/

Init

Note that in order to model the complete picture, the module in question should also

and one more [BswModuleCallPoint](#page-80-2)s representing the calls into Dem\_SetEventStatus(). This additional information is not mandatory to configure the DEM, but it can be used for documentation and call tree or timing analysis.

If the diagnostic event is associated with a callback routine to be called by the DEM and implemented by the module in question, this shall also be modeled by a [BswMod](#page-34-1)[uleEntry](#page-34-1) which is referred as [BswServiceDependency](#page-218-0).[assignedEntryRole](#page-218-3). This holds namely for the standardized callback InitMonitorForEvent specified

**[TPS\_BSWMDT\_04112] BswServiceDependency refers to InitMonitor-ForEvent** d If a module implements the callback InitMonitorForEvent, a

The [BswServiceDependency](#page-218-0) representing this diagnostic event shall refer to this [BswModuleEntry](#page-34-1) via its assignedEntry and its [assignedEntryRole](#page-218-3) shall have the value InitMonitorForEvent. c*[\(RS\\_BSWMD\\_00045,](#page-18-7) [RS\\_BSWMD\\_00069\)](#page-20-7)*

Note that in order to model the complete picture for such a callback, the module in question should also have a [BswModuleDescription](#page-29-2).[bswModuleDepen-](#page-29-3)

callback signature and a [BswModuleEntity](#page-73-0) representing the implementation of the callback. This additional information is not mandatory to configure the DEM, but it can

The meta-class [ErrorTracerNeeds](#page-261-0) is used to define requirements in order to configure the Default Error Tracer and to implement the according transient fault handler.

— AUTOSAR CONFIDENTIAL —

<span id="page-260-3"></span><span id="page-260-2"></span><sup>2</sup>This must be modeled differently, if the call crosses partition boundaries, see [5.6.2](#page-55-0) <sup>3</sup>This must be modeled differently, if the call crosses partition boundaries, see [5.6.2](#page-55-0)

referring to the [BswModuleEntry](#page-34-1) that describes the

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• shortName = Service name as defined in [SWS\_Dem\_00256]

be used for documentation and call tree or timing analysis.

have a [BswModuleDescription](#page-29-2).[bswModuleDependency](#page-29-3).expectedEntry[2](#page-260-2)

AUTOSAR\_Dem/BswModuleEntrys/Dem\_SetEventStatus

ring to

<span id="page-260-1"></span>in [SWS\_Dem\_00256]:

[BswModuleEntry](#page-34-1) shall be defined with

[dency](#page-29-3).implementedEntry[3](#page-260-3)

<span id="page-260-0"></span>**13.4 Error Tracer Needs**

261 of 346

AUTOSAR CP Release 4.3.1

refer-

Identifiable

Identifiable

TracedFailure

«atpVariation» +tracedFailure 1..\*

ServiceNeeds

ErrorTracerNeeds

DevelopmentError RuntimeError

**Figure 13.6: Modeling of [ErrorTracerNeeds](#page-261-0)**

<span id="page-261-3"></span>**[constr\_4092] Number of [ErrorTracerNeeds](#page-261-0) in [BswInternalBehavior](#page-67-0)** d A BswInternalBehavior shall provide at most one [ErrorTracerNeeds](#page-261-0) element. c*()*

This [ErrorTracerNeeds](#page-261-0) element provides the exhaustive list of all [tracedFail](#page-261-1)[ure](#page-261-1)s implemented in the BSW module. Each [tracedFailure](#page-261-1) relates to one ID. For

<span id="page-261-2"></span>**Table 13.39: ErrorTracerNeeds**

*Note* Specifies the ability to report a specific failure to the error tracer. The short name

id PositiveInteger 1 attr ID of detected failure used in reporting API as

— AUTOSAR CONFIDENTIAL —

error or fault id.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

specifies the literal applicable for the Default Error Tracer.

**Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=preCompileTime

more suggestion see Specification of Default Error Tracer [\[30\]](#page-10-12).

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

<span id="page-261-0"></span>[TracedFailure](#page-261-2) 1..\* aggr list of traced failures

*Note* Specifies the need to report failures to the error tracer.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Class* **ErrorTracerNeeds**

*Class* **TracedFailure (abstract)**

<span id="page-261-1"></span>tracedFailu

262 of 346

re

+ id :PositiveInteger

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds *Note* The reported failure is classified as development error.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

<span id="page-262-0"></span>**13.4.1 Default Error Tracer Service use Case: report failure**

*Note* The reported failure is classified as runtime error.

*Attribute Type Mul. Kind Note* – – – – –

Tracer. In this case the following setup apply:

**RoleBasedBswModuleEntryAssignment** valid roles:

• Det\_ReportRuntimeError [0..1]

• Det\_ReportTransientFault [0..1]

**ServiceNeeds kind** [ErrorTracerNeeds](#page-261-0)

• Det\_ReportError [0..1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

263 of 346

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [TracedFailure](#page-261-2)

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [TracedFailure](#page-261-2)

*Class* **DevelopmentError**

*Class* **RuntimeError**

**Table 13.40: TracedFailure**

**Table 13.41: DevelopmentError**

**Table 13.42: RuntimeError**

<span id="page-262-1"></span>**[TPS\_BSWMDT\_04152] Setup for Default Error Tracer Service use Case: report failure:** d Scenario: a Basic Software Module reports a failure to the Default Error

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-263-0"></span>**A Constraint and Specification History**

**R4.0.1**

**Number Heading**

N/A

<span id="page-263-2"></span>**A.1.1 Changed Constraints in R4.0.1**

<span id="page-263-3"></span>**A.1.2 Added Constraints in R4.0.1**

[\[constr\\_4013\]](#page-34-6) BSW service identifier

[\[constr\\_4019\]](#page-26-3) BSW module identifier

[\[constr\\_4029\]](#page-151-4) Measured stack usage [\[constr\\_4030\]](#page-153-5) Measured heap usage [\[constr\\_4031\]](#page-164-6) Analyzed execution time [\[constr\\_4032\]](#page-164-7) Measured execution time [\[constr\\_4033\]](#page-165-5) Simulated execution time

[\[constr\\_4014\]](#page-38-1) Call type and execution context [\[constr\\_4015\]](#page-81-4) [calledEntry](#page-81-2) constraints [\[constr\\_4016\]](#page-77-2) [BswCalledEntity](#page-77-1) constraints [\[constr\\_4017\]](#page-78-6) [BswSchedulableEntity](#page-78-2) constraints [\[constr\\_4018\]](#page-79-2) [BswInterruptEntity](#page-78-4) constraints

[\[constr\\_4020\]](#page-27-7) Categories of [BswModuleDescription](#page-29-2) [\[constr\\_4021\]](#page-40-3) Implementation policy of function pointer target[1](#page-263-4) [\[constr\\_4022\]](#page-76-3) [BswModuleEntry](#page-34-1) only uses the module's interface

[\[constr\\_4023\]](#page-92-4) External trigger must belong to the interface [\[constr\\_4024\]](#page-95-0) Semantics of BSW mode switch event [\[constr\\_4025\]](#page-95-1) Modes used by BSW mode switch event

[\[constr\\_4034\]](#page-181-3) Target and context of MC emulation reference [constr\_4036] Entries linked to [BswModuleDescription](#page-29-2) [constr\_4037] Entries linked to [BswModuleDependency](#page-49-0)

[\[constr\\_4040\]](#page-114-2) Synchronized mode groups must have same type [\[constr\\_4041\]](#page-114-3) Synchronized mode groups must have same context [\[constr\\_4042\]](#page-114-4) Synchronized triggers must have same context

[\[constr\\_4044\]](#page-179-6) Content of [McSwEmulationMethodSupport](#page-178-0)

[\[constr\\_4028\]](#page-147-2) Semantics of memory section type

[\[constr\\_4039\]](#page-113-0) Semantics of [SwcBswMapping](#page-110-1)

[\[constr\\_4043\]](#page-92-5) Period of [BswTimingEvent](#page-91-4)

<span id="page-263-4"></span>1

264 of 346

[\[constr\\_4026\]](#page-95-2) Mode group used by BSW mode switch acknowledge event

[\[constr\\_4038\]](#page-48-2) [bswModuleDependency](#page-29-3) must refer to a different module

[\[constr\\_4045\]](#page-122-3) [implementationConfigVariant](#page-286-1) of preconfigured configuration [\[constr\\_4046\]](#page-123-2) [implementationConfigVariant](#page-286-1) of recommended configuration

this constraint was by mistake named **Bsw service identifier** in R4.0.1 and R4.0.2

**Table A.1: Added Constraints in R4.0.1**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-263-1"></span>**A.1 Constraint History of this Document according to AUTOSAR**

<span id="page-264-1"></span>**A.2 Constraint History of this Document according to AUTOSAR**

**Table A.2: Added Constraints in R4.0.2**

<span id="page-264-5"></span>**A.3 Constraint and Specification History of this Document ac-**

<span id="page-264-0"></span>**A.1.3 Deleted Constraints**

**R4.0.2**

**Number Heading**

<span id="page-264-2"></span>**A.2.1 Changed Constraints in R4.0.2**

<span id="page-264-3"></span>**A.2.2 Added Constraints in R4.0.2**

<span id="page-264-4"></span>**A.2.3 Deleted Constraints in R4.0.2**

<span id="page-264-6"></span>**A.3.1 Changed Constraints in R4.0.3**

<span id="page-264-7"></span>**A.3.2 Added Specification Items in R4.0.3**

[\[TPS\\_BSWMDT\\_04007\]](#page-33-2) [BswModuleEntry](#page-34-1)

[\[TPS\\_BSWMDT\\_04000\]](#page-24-2) BSW modules with AUTOSAR Interfaces

[\[TPS\\_BSWMDT\\_04002\]](#page-27-2) Usage of [BswModuleEntry](#page-34-1) [TPS\_BSWMDT\_04003] [BswModuleDependency](#page-49-0)

[\[TPS\\_BSWMDT\\_04001\]](#page-27-0) Attaching [SwComponentDocumentation](#page-311-0) to a BSWMD

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04004\]](#page-28-0) [BswModuleDescription](#page-29-2).[providedModeGroup](#page-31-0) [\[TPS\\_BSWMDT\\_04005\]](#page-29-1) [BswModuleDescription](#page-29-2).[releasedTrigger](#page-31-1) [\[TPS\\_BSWMDT\\_04006\]](#page-29-0) [BswModuleDescription](#page-29-2).[internalBehavior](#page-30-3)

**Number Heading**

[\[constr\\_4048\]](#page-122-5) Multiplicity of preconfigured values

**cording to AUTOSAR R4.0.3**

[\[constr\\_4047\]](#page-122-4) Multiplicity of vendor specific configuration parameters

N/A

N/A

N/A

N/A

265 of 346

[SwServiceArg](#page-39-2).[swDataDefProps](#page-39-4).[implementationDataType](#page-314-0)

[SwServiceArg](#page-39-2).[swDataDefProps](#page-39-4).[swPointerTargetProps](#page-316-0)

[\[TPS\\_BSWMDT\\_04008\]](#page-38-0) C-symbol of [BswModuleEntry](#page-34-1) [\[TPS\\_BSWMDT\\_04009\]](#page-39-0) Usage of [SwServiceArg](#page-39-2)

[\[TPS\\_BSWMDT\\_04012\]](#page-41-0) [SwServiceArg](#page-39-2).[direction](#page-39-5) [\[TPS\\_BSWMDT\\_04014\]](#page-46-0) [ModeRequestTypeMap](#page-46-1) in BSW [\[TPS\\_BSWMDT\\_04015\]](#page-47-1) Usage of [Trigger](#page-47-2) in BSW

[\[TPS\\_BSWMDT\\_04019\]](#page-75-1) [BswModuleEntity](#page-73-0) attributes

[\[TPS\\_BSWMDT\\_04024\]](#page-92-2) External trigger event for BSW [\[TPS\\_BSWMDT\\_04025\]](#page-94-1) Mode switches and events in BSW

[\[TPS\\_BSWMDT\\_04021\]](#page-89-2) Usage of [BswEvent](#page-90-0)

[\[TPS\\_BSWMDT\\_04016\]](#page-50-1) Location of standardized [BswModuleEntry](#page-34-1)s [\[TPS\\_BSWMDT\\_04017\]](#page-50-2) Reference to standardized [BswModuleEntry](#page-34-1)-s

[\[TPS\\_BSWMDT\\_04018\]](#page-80-1) [BswDirectCallPoint](#page-80-3).[calledEntry](#page-81-2)

[\[TPS\\_BSWMDT\\_04020\]](#page-88-1) Usage of [BswSchedulerNamePrefix](#page-89-3)

[\[TPS\\_BSWMDT\\_04022\]](#page-91-1) Timing and background events for BSW [\[TPS\\_BSWMDT\\_04023\]](#page-92-1) Internal trigger and timing events for BSW

[\[TPS\\_BSWMDT\\_04029\]](#page-216-2) Usage of [BswServiceDependency](#page-218-0)

[\[TPS\\_BSWMDT\\_04031\]](#page-120-1) Instances of [BswImplementation](#page-119-0) [\[TPS\\_BSWMDT\\_04032\]](#page-121-0) [Implementation](#page-126-0).[hwElement](#page-126-1)

[\[TPS\\_BSWMDT\\_04040\]](#page-128-1) [Implementation](#page-126-0).[codeDescriptor](#page-126-3)

[\[TPS\\_BSWMDT\\_04042\]](#page-130-0) Usage of [DependencyOnArtifact](#page-130-1)

[\[TPS\\_BSWMDT\\_04048\]](#page-140-0) Scope of declared memory sections

[\[TPS\\_BSWMDT\\_04051\]](#page-161-2) [ExecutionTime](#page-160-0) references an ECU

[\[TPS\\_BSWMDT\\_04054\]](#page-162-3) [ExecutionTime](#page-160-0).[softwareContext](#page-160-5) [\[TPS\\_BSWMDT\\_04055\]](#page-163-2) [ExecutionTime](#page-160-0).[includedLibrary](#page-160-6)

[\[TPS\\_BSWMDT\\_04056\]](#page-170-0) Multiplicity of [McSupportData](#page-170-1) [\[TPS\\_BSWMDT\\_04057\]](#page-171-0) Self-contained MC support artifact

[\[TPS\\_BSWMDT\\_04045\]](#page-135-3) [Implementation](#page-126-0).[resourceConsumption](#page-127-5)

[\[TPS\\_BSWMDT\\_04049\]](#page-148-0) Usage of [MemorySection](#page-142-0).[executableEntity](#page-142-2)

[\[TPS\\_BSWMDT\\_04052\]](#page-161-3) [ExecutionTime](#page-160-0).[hardwareConfiguration](#page-160-3) [\[TPS\\_BSWMDT\\_04053\]](#page-162-2) [ExecutionTime](#page-160-0).[memorySectionLocation](#page-160-4)

[\[TPS\\_BSWMDT\\_04059\]](#page-176-0) Granularity of [McDataInstance](#page-174-0).[subElement](#page-175-1)s [\[TPS\\_BSWMDT\\_04060\]](#page-176-1) [McDataInstance](#page-174-0).[resultingProperties](#page-175-0) [\[TPS\\_BSWMDT\\_04061\]](#page-179-0) [McSwEmulationMethodSupport](#page-178-0).[category](#page-293-0)

[\[TPS\\_BSWMDT\\_04058\]](#page-171-1) [McSupportData](#page-170-1).[measurableSystemConstantValues](#page-170-2)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04035\]](#page-123-1) Published parameter values

[\[TPS\\_BSWMDT\\_04041\]](#page-129-1) [DependencyOnArtifact](#page-130-1)

[\[TPS\\_BSWMDT\\_04046\]](#page-139-0) Memory section name [\[TPS\\_BSWMDT\\_04047\]](#page-139-1) Memory section prefix

[\[TPS\\_BSWMDT\\_04050\]](#page-158-2) [ExecutionTime](#page-160-0)

266 of 346

[\[TPS\\_BSWMDT\\_04043\]](#page-132-1) [Compiler](#page-132-2) [\[TPS\\_BSWMDT\\_04044\]](#page-133-5) [Linker](#page-133-4)

[\[TPS\\_BSWMDT\\_04030\]](#page-120-0) [BswImplementation](#page-119-0).[arReleaseVersion](#page-119-2)

[\[TPS\\_BSWMDT\\_04026\]](#page-105-2) Local BSW data without RTE or BSW Scheduler support [\[TPS\\_BSWMDT\\_04027\]](#page-105-1) Local BSW data accessed via BSW Scheduler API

[\[TPS\\_BSWMDT\\_04033\]](#page-122-1) Reference to vendor specific configuration parameters

[\[TPS\\_BSWMDT\\_04034\]](#page-122-2) Reference to predefined or recommended configuration values

[\[TPS\\_BSWMDT\\_04036\]](#page-123-0) Back-reference from [EcucModuleConfigurationValues](#page-286-0) [\[TPS\\_BSWMDT\\_04039\]](#page-127-2) Association of an [Implementation](#page-126-0) with a component or module

[\[TPS\\_BSWMDT\\_04028\]](#page-111-0) Determination of argument names for BSW functions called via ports

[\[TPS\\_BSWMDT\\_04010\]](#page-39-1)

[\[TPS\\_BSWMDT\\_04011\]](#page-40-0)

[\[TPS\\_BSWMDT\\_04062\]](#page-179-1) Upstream reference for emulation support

[\[TPS\\_BSWMDT\\_04067\]](#page-213-3) No relevant elements for ICS on Internal Behavior level [\[TPS\\_BSWMDT\\_04068\]](#page-213-2) Relevant elements for ICS on Implementation level

**Table A.3: Added Specification Items in 4.0.3**

[\[constr\\_4058\]](#page-114-5) Different mode groups in mapped BSWM and SWC must have different names

[\[constr\\_4059\]](#page-46-2) Different mode groups referred by a BSWM must have different names

[\[constr\\_4065\]](#page-93-3) Allowed values of [BswInternalTriggeringPoint](#page-93-0).[swImplPolicy](#page-93-2)

**Table A.4: Added Constraints in R4.0.3**

<span id="page-266-2"></span>**A.4 Constraint and Specification History of this Document ac-**

**Table A.5: Changed Specification Items in 4.1.1**

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

[\[constr\\_4060\]](#page-47-4) Allowed values of [Trigger](#page-47-2).[swImplPolicy](#page-47-3) for BSW

[\[TPS\\_BSWMDT\\_04063\]](#page-205-2) BSW Interface Variation Points [\[TPS\\_BSWMDT\\_04064\]](#page-207-1) BSW Behavior Variation Points [\[TPS\\_BSWMDT\\_04065\]](#page-209-1) BSW Implementation Variation Points [\[TPS\\_BSWMDT\\_04066\]](#page-211-3) Relevant elements for ICS on Interface level

[\[TPS\\_BSWMDT\\_04069\]](#page-214-1) Configuration in ICS [\[TPS\\_BSWMDT\\_04070\]](#page-215-0) No variants in ICS

[\[constr\\_4051\]](#page-221-3) [RoleBasedDataAssignment](#page-219-0) in BSW [\[constr\\_4052\]](#page-42-4) [BswModuleEntry](#page-34-1) returnType direction [\[constr\\_4053\]](#page-42-5) [BswModuleEntry](#page-34-1) argument direction [\[constr\\_4054\]](#page-148-2) Unambiguous links to addressing method [\[constr\\_4056\]](#page-41-4) [BswModuleEntry](#page-34-1) with no [returnType](#page-35-0) [\[constr\\_4057\]](#page-41-5) [BswModuleEntry](#page-34-1) with no argument

[\[constr\\_4061\]](#page-181-4) Completeness of MC emulation reference [\[constr\\_4062\]](#page-176-3) Mandatory symbol for [McDataInstance](#page-174-0) root [\[constr\\_4063\]](#page-46-3) Restrictions of [ModeRequestTypeMap](#page-46-1) in BSW [\[constr\\_4064\]](#page-114-6) Synchronized triggers must implement same policy

**cording to AUTOSAR R4.1.1**

<span id="page-266-3"></span>**A.4.1 Changed Specification Items in R4.1.1**

[\[TPS\\_BSWMDT\\_04021\]](#page-89-2) Usage of [BswEvent](#page-90-0)

[\[TPS\\_BSWMDT\\_04025\]](#page-94-1) Mode switches and events in BSW [\[TPS\\_BSWMDT\\_04057\]](#page-171-0) Self-contained MC support artifact [\[TPS\\_BSWMDT\\_04063\]](#page-205-2) BSW Interface Variation Points [\[TPS\\_BSWMDT\\_04064\]](#page-207-1) BSW Behavior Variation Points

**Number Heading**

<span id="page-266-1"></span>**A.3.4 Deleted Constraints in R4.0.3**

N/A

267 of 346

<span id="page-266-0"></span>**A.3.3 Added Constraints in R4.0.3**

**Number Heading**

<span id="page-267-0"></span>**A.4.2 Changed Constraints in R4.1.1**

[\[constr\\_4015\]](#page-81-4) [calledEntry](#page-81-2) constraints for direct calls

<span id="page-267-1"></span>**A.4.3 Added Specification Items in R4.1.1**

[\[TPS\\_BSWMDT\\_04072\]](#page-72-0) Executable entity in BSW [\[TPS\\_BSWMDT\\_04073\]](#page-84-1) Exclusive area in BSW

[\[TPS\\_BSWMDT\\_04078\]](#page-182-1) Semantics of [McFunction](#page-183-0) [\[TPS\\_BSWMDT\\_04079\]](#page-26-1) Usage of module [shortName](#page-303-0) [\[TPS\\_BSWMDT\\_04080\]](#page-148-1) Options for inline code sections [\[TPS\\_BSWMDT\\_04081\]](#page-87-0) [ExclusiveAreaNestingOrder](#page-87-4)

**Number Heading**

[\[TPS\\_BSWMDT\\_04076\]](#page-20-1) ECUC features

[\[constr\\_4022\]](#page-76-3) [BswModuleEntry](#page-34-1) only uses the module's interface

[\[TPS\\_BSWMDT\\_04071\]](#page-27-1) Usage of module identifier and category

[\[TPS\\_BSWMDT\\_04126\]](#page-20-0) General meta-model methodology

[\[TPS\\_BSWMDT\\_04077\]](#page-20-2) Timing requirements and guarantees

[tity](#page-73-0)

[gOrder](#page-87-4)

[fest](#page-133-3) [\[TPS\\_BSWMDT\\_04087\]](#page-185-0) Scope of [McFunctionDataRefSet](#page-185-2)s

[\[TPS\\_BSWMDT\\_04088\]](#page-185-1) Usage of [McFunction](#page-183-0) [\[TPS\\_BSWMDT\\_04089\]](#page-101-0) Access to activation reason

[\[TPS\\_BSWMDT\\_04074\]](#page-108-1) Synchronization of mode switches or triggers [\[TPS\\_BSWMDT\\_04075\]](#page-108-3) [RunnableEntity](#page-304-0) in BSW for RTE access

**Table A.6: Changed Constraints in R4.1.1**

[\[TPS\\_BSWMDT\\_04082\]](#page-87-1) Indicate that the locking behavior is fully described for [BswModuleEn-](#page-73-0)

[\[TPS\\_BSWMDT\\_04084\]](#page-87-3) Relation of [BswModuleCallPoint](#page-80-2) to [ExclusiveAreaNestin-](#page-87-4)

[\[TPS\\_BSWMDT\\_04086\]](#page-134-0) Artifacts referred in [Implementation](#page-126-0) and/or [BuildActionMani-](#page-133-3)

[\[TPS\\_BSWMDT\\_04083\]](#page-87-2) Locking behavior is not described for [BswModuleEntity](#page-73-0)-s

[\[TPS\\_BSWMDT\\_04085\]](#page-133-2) [Implementation](#page-126-0) refers to a [BuildActionManifest](#page-133-3)

[\[TPS\\_BSWMDT\\_04090\]](#page-205-3) Variation Points for [BswModuleEntry](#page-34-1) arguments [\[TPS\\_BSWMDT\\_04091\]](#page-42-1) Function signature containing the keyword **enum** in C

[\[TPS\\_BSWMDT\\_04094\]](#page-188-0) Details of [McDataInstance](#page-174-0) for rapid prototyping [\[TPS\\_BSWMDT\\_04095\]](#page-189-0) Relationships between [McDataInstance](#page-174-0)s

[\[TPS\\_BSWMDT\\_04096\]](#page-190-0) Split between different use cases of [McSupportData](#page-170-1) [\[TPS\\_BSWMDT\\_04097\]](#page-140-2) Assigning different header files per section prefix [\[TPS\\_BSWMDT\\_04098\]](#page-55-1) Declaration of [BswModuleClientServerEntry](#page-55-2)

[\[TPS\\_BSWMDT\\_04099\]](#page-56-0) Semantics of [BswModuleClientServerEntry](#page-55-2) attributes

[\[TPS\\_BSWMDT\\_04105\]](#page-82-1) Usage of [BswAsynchronousServerCallResultPoint](#page-83-1) [\[TPS\\_BSWMDT\\_04106\]](#page-84-2) [BswModuleEntity](#page-73-0) attributes for sender-receiver data exchange

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04092\]](#page-140-1) Provide memory mapping header file names [\[TPS\\_BSWMDT\\_04093\]](#page-149-3) Memory classes for compiler abstraction

[\[TPS\\_BSWMDT\\_04100\]](#page-56-1) Different ways of referring [BswModuleEntry](#page-34-1) [\[TPS\\_BSWMDT\\_04101\]](#page-57-1) Declaration of [providedData](#page-31-3) and [requiredData](#page-32-2) [\[TPS\\_BSWMDT\\_04102\]](#page-81-1) Usage of [BswSynchronousServerCallPoint](#page-82-2)

[\[TPS\\_BSWMDT\\_04104\]](#page-82-0) Usage of [BswAsynchronousServerCallPoint](#page-82-3)

[\[TPS\\_BSWMDT\\_04103\]](#page-75-2) [BswModuleEntity](#page-73-0) reentrancy level

[\[TPS\\_BSWMDT\\_04107\]](#page-104-0) Data reception policy

268 of 346

**Number Heading**

[\[TPS\\_BSWMDT\\_04108\]](#page-115-0) [BswInternalBehavior](#page-67-0) containing [BswModuleEntity](#page-73-0)-s executed

[\[TPS\\_BSWMDT\\_04109\]](#page-116-0) [BswInternalBehavior](#page-67-0) for the same AUTOSAR Service provided

[\[TPS\\_BSWMDT\\_04114\]](#page-177-1) Use the hierarchical structuring of [McDataInstance](#page-174-0).[subElement](#page-175-1)s

**Table A.7: Added Specification Items in 4.1.1**

on different partitions

on different partitions

[\[TPS\\_BSWMDT\\_04115\]](#page-177-2) Use of indexing for array element of [subElement](#page-175-1)s

[\[constr\\_1275\]](#page-91-8) Applicability of reference [startsOnEvent](#page-91-2) for [BswScheduleEvent](#page-91-3)

[\[constr\\_4071\]](#page-113-1) Synchronized runnables and schedulable entities must be consistent

[\[constr\\_4066\]](#page-95-3) [BswModeSwitchEvent](#page-96-1) and the definition of [ModeTransition](#page-45-2) [\[constr\\_4067\]](#page-186-0) Exclusive usage of data references in [McFunctionDataRefSet](#page-185-2) [\[constr\\_4068\]](#page-186-1) Semantics of [McFunctionDataRefSet](#page-185-2).flatInstanceDescriptor

[\[constr\\_4069\]](#page-186-2) Semantics of [McFunctionDataRefSet](#page-185-2).[mcDataInstance](#page-185-4) [\[constr\\_4070\]](#page-101-2) Applicability of [BswModuleEntity](#page-73-0).[activationReason](#page-72-3)

[\[constr\\_4072\]](#page-140-4) Constraints of [SectionNamePrefix](#page-147-0).[implementedIn](#page-147-1) [\[constr\\_4073\]](#page-189-2) [McDataAccessDetails](#page-189-1) shall refer to one ECU Extract [\[constr\\_4074\]](#page-55-7) Compatibility of [BswModuleClientServerEntry](#page-55-2)-s [\[constr\\_4075\]](#page-57-4) Constraints for [providedData](#page-31-3) and [requiredData](#page-32-2) [\[constr\\_4076\]](#page-57-3) Constraints on [BswModuleEntry](#page-34-1) used for Client-Server [\[constr\\_4077\]](#page-76-1) Constraints for [BswModuleEntity](#page-73-0).reentrancyLevel [\[constr\\_4078\]](#page-98-5) Consistent usage of [BswOperationInvokedEvent](#page-98-1) [\[constr\\_4079\]](#page-83-2) [calledEntry](#page-82-4) constraints for client-server calls

[\[constr\\_4081\]](#page-95-4) Mode group used by BSW mode manager error event

[\[constr\\_4084\]](#page-113-2) Consistency of references of [InternalBehavior](#page-66-0) [\[constr\\_4085\]](#page-113-3) Consistency of references of [InternalBehavior](#page-66-0)

[BswInternalBehavior](#page-67-0)

<span id="page-268-1"></span>**A.4.5 Deleted Specification Items in R4.1.1**

<span id="page-268-2"></span>**A.4.6 Deleted Constraints in R4.1.1**

N/A

N/A

269 of 346

[\[constr\\_1276\]](#page-91-9) Applicability of reference [startsOnEvent](#page-91-2) for [BswOperationInvokedEvent](#page-98-1)

[\[constr\\_4083\]](#page-117-1) [BswDistinguishedPartition](#page-117-0) shall be used only in the context of a particular

**Table A.8: Added Constraints in R4.1.1**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04111\]](#page-259-1) BswServiceDependency refers to Dem\_SetEventStatus() [\[TPS\\_BSWMDT\\_04112\]](#page-260-1) BswServiceDependency refers to InitMonitorForEvent [\[TPS\\_BSWMDT\\_04113\]](#page-222-1) Rule for setting [RoleBasedPortAssignment](#page-304-1).[role](#page-304-2)

[\[TPS\\_BSWMDT\\_04110\]](#page-259-0) Declaration of production errors

<span id="page-268-0"></span>**A.4.4 Added Constraints in R4.1.1**

[\[constr\\_4080\]](#page-105-4) Existence of reception policy

**Number Heading**

<span id="page-269-0"></span>**A.5 Constraint History of this Document according to AUTOSAR**

[\[constr\\_4086\]](#page-37-4) invocation of [ExecutableEntity](#page-72-1)s by direct function call dependent from [BswExe-](#page-36-1)

[\[constr\\_4088\]](#page-234-0) Existence of [RoleBasedDataTypeAssignment](#page-221-1).[role](#page-221-2) vs. [RoleBasedDataAs-](#page-219-0)

**Table A.9: Added Constraints in R4.2.1**

[\[TPS\\_BSWMDT\\_04113\]](#page-222-1) Rule for setting [RoleBasedBswModuleEntryAssignment](#page-219-1).[role](#page-304-2)

**Table A.10: Changed Specification Items in 4.2.1**

[TPS\_ BSWMDT\_04118] Setup for Nvm Use Case: RAM Block synchronised with explicit syn-

[\[TPS\\_BSWMDT\\_04119\]](#page-237-0) Setup for Function Inhibition Manager Service use Case: read function

[\[TPS\\_BSWMDT\\_04121\]](#page-243-2) Basic Software Module offers [BswModuleEntry](#page-34-1)s to read/write current value via diagnostic services [\[TPS\\_BSWMDT\\_04122\]](#page-244-0) Basic Software Module offers [BswModuleEntry](#page-34-1)s to start/stop or request routines via diagnostic services [\[TPS\\_BSWMDT\\_04123\]](#page-245-0) Basic Software Module offers [BswModuleEntry](#page-34-1)s BswMod-

— AUTOSAR CONFIDENTIAL —

uleEntrys to adjust the IO signal via diagnostic services

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04120\]](#page-238-1) Basic Software Module implements a Diagnostic Monitor

[TPS\_ BSWMDT\_04116] Setup for Nvm Use Case: Permanent RAM Block [TPS\_ BSWMDT\_04117] Setup for Nvm Use Case: Temporary RAM Block

chronisation

permission

**R4.2.1**

**Number Heading**

N/A

N/A

270 of 346

<span id="page-269-1"></span>**A.5.1 Changed Constraints in R4.2.1**

<span id="page-269-2"></span>**A.5.2 Added Constraints in R4.2.1**

[cutionContext](#page-36-1) [\[constr\\_4087\]](#page-41-2) Usage of category "MACRO"

[signment](#page-219-0).[role](#page-220-3)

<span id="page-269-4"></span>**A.5.4 Changed Specification Items in R4.2.1**

<span id="page-269-5"></span>**A.5.5 Added Specification Items in R4.2.1**

<span id="page-269-3"></span>**A.5.3 Deleted Constraints in R4.2.1**

**Number Heading**

**Number Heading**

[\[TPS\\_BSWMDT\\_04124\]](#page-245-1) Basic Software Module offers [BswModuleEntry](#page-34-1)s to access protocol, session and security information [\[TPS\\_BSWMDT\\_04125\]](#page-246-1) Basic Software Module offers [BswModuleEntry](#page-34-1)s for the Seed adn Key handling for security level access

**Table A.11: Added Specification Items in 4.2.1**

<span id="page-270-1"></span>**A.6 Constraint History of this Document according to AUTOSAR**

[\[TPS\\_BSWMDT\\_04118\]](#page-235-1) Setup for Nvm Use Case: RAM Block synchronised with explicit syn-

**Table A.12: Added Traceables in 4.2.2**

**Table A.13: Changed Traceables in 4.2.2**

[TPS\_ BSWMDT\_04118] Setup for Nvm Use Case: RAM Block synchronised with explicit syn-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-270-0"></span>**A.5.6 Deleted Specification Items in R4.2.1**

N/A

**R4.2.2**

<span id="page-270-2"></span>**A.6.1 Added Traceables in 4.2.2**

**Id Heading** [\[TPS\\_BSWMDT\\_04076\]](#page-20-1) ECUC features

<span id="page-270-3"></span>**A.6.2 Changed Traceables in 4.2.2**

**Id Heading**

<span id="page-270-4"></span>**A.6.3 Deleted Traceables in 4.2.2**

**Id Heading**

[TPS\_BSWMDT\_GEN\_04076] ECUC features

271 of 346

[\[TPS\\_BSWMDT\\_04077\]](#page-20-2) Timing requirements and guarantees

[\[TPS\\_BSWMDT\\_04126\]](#page-20-0) General meta-model methodology [\[TPS\\_BSWMDT\\_04127\]](#page-216-3) Callback header declarations

[\[TPS\\_BSWMDT\\_04116\]](#page-232-3) Setup for Nvm Use Case: Permanent RAM Block [\[TPS\\_BSWMDT\\_04117\]](#page-233-1) Setup for Nvm Use Case: Temporary RAM Block

[\[TPS\\_BSWMDT\\_04027\]](#page-105-1) Local BSW data accessed via BSW Scheduler API

[TPS\_ BSWMDT\_04116] Setup for Nvm Use Case: Permanent RAM Block [TPS\_ BSWMDT\_04117] Setup for Nvm Use Case: Temporary RAM Block

chronization

[TPS\_BSWMDT\_GEN] General meta-model methodology

[TPS\_BSWMDT\_GEN\_04077] Timing requirements and guarantees

[\[TPS\\_BSWMDT\\_04128\]](#page-106-0) BSW measurement data accessed via BSW Scheduler API

chronization

**Table A.14: Deleted Traceables in 4.2.2**

[\[constr\\_4089\]](#page-217-1) Association [callbackHeader](#page-129-4) is only applicable for BSW modules

[\[constr\\_4090\]](#page-217-2) The [callbackHeader](#page-129-4) reference has to be consistent with behavior reference

**Table A.15: Added Constraints in 4.2.2**

<span id="page-271-3"></span>**A.7 Constraint History of this Document according to AUTOSAR**

[\[TPS\\_BSWMDT\\_04129\]](#page-249-1) Definition a Supervised Entity in a Basic Software Module

[\[TPS\\_BSWMDT\\_04131\]](#page-251-2) Basic Software Module reads the current ECU mode (fixed vari-

[\[TPS\\_BSWMDT\\_04132\]](#page-252-2) Basic Software Module shall keep the ECU alive (fixed variant) [\[TPS\\_BSWMDT\\_04133\]](#page-252-3) Basic Software Module wants to select a shutdown target (fixed

[\[TPS\\_BSWMDT\\_04134\]](#page-253-2) Basic Software Module wants to select a boot target (fixed vari-

[\[TPS\\_BSWMDT\\_04135\]](#page-253-3) Basic Software Module wants to select a shutdown target (flexi-

[\[TPS\\_BSWMDT\\_04136\]](#page-254-2) Basic Software Module wants to select a boot target (flexible vari-

[\[TPS\\_BSWMDT\\_04137\]](#page-254-3) Basic Software Module wants to use an alarm clock (flexible vari-

[\[TPS\\_BSWMDT\\_04139\]](#page-239-1) Dem Use Case: Bsw Module implements a hardware shutdown

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-271-0"></span>**A.6.4 Added Constraints in 4.2.2**

<span id="page-271-1"></span>**A.6.5 Changed Constraints in 4.2.2**

<span id="page-271-2"></span>**A.6.6 Deleted Constraints in 4.2.2**

<span id="page-271-4"></span>**A.7.1 Added Traceables in 4.3.0**

**Id Heading**

[\[TPS\\_BSWMDT\\_04130\]](#page-27-3) Linkage of [BswModuleEntry](#page-34-1)

ant)

ant)

ant)

ant)

variant)

ble variant)

[\[TPS\\_BSWMDT\\_04138\]](#page-112-0) Determination of the [BswModuleEntry](#page-34-1) symbol

[\[TPS\\_BSWMDT\\_04142\]](#page-60-1) Standardized values of attribute [countProfile](#page-58-6)

[\[TPS\\_BSWMDT\\_04140\]](#page-59-1) [AccessCount](#page-58-4).[value](#page-58-5) describes an intrinsic property [\[TPS\\_BSWMDT\\_04141\]](#page-60-0) The attribute [countProfile](#page-58-6) denotes the counting rules

**Id Heading**

none

none

272 of 346

**R4.3.0**

[\[TPS\\_BSWMDT\\_04143\]](#page-61-1) [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES, Explicit Communication, single access [\[TPS\\_BSWMDT\\_04144\]](#page-61-2) [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES, Explicit Communication, multiple accesses [\[TPS\\_BSWMDT\\_04145\]](#page-61-3) [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES, Implicit

[\[TPS\\_BSWMDT\\_04146\]](#page-61-4) [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES, Implicit

[\[TPS\\_BSWMDT\\_04147\]](#page-62-1) [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES, Server

[\[TPS\\_BSWMDT\\_04148\]](#page-62-2) [countProfile](#page-58-6) DISTINGUISH\_SINGULAR\_ACCESSES, Server

[\[TPS\\_BSWMDT\\_04157\]](#page-249-2) Definition of Checkpoints for a Supervised Entity in a Basic Soft-

[\[TPS\\_BSWMDT\\_04158\]](#page-250-1) Setup for a Basic Software Module which sets or gets Global Su-

[\[TPS\\_BSWMDT\\_04159\]](#page-190-1) Standardized values of attribute [RoleBasedMcDataAssign-](#page-190-2)

[\[TPS\\_BSWMDT\\_04160\]](#page-193-0) [RptComponent](#page-193-2) represents a software component or basic software

[\[TPS\\_BSWMDT\\_04161\]](#page-194-0) [RptExecutableEntity](#page-194-2) represents a [ExecutableEntity](#page-72-1) with

[\[TPS\\_BSWMDT\\_04162\]](#page-194-1) [RptExecutableEntityEvent](#page-195-1) represents a [RTEEvent](#page-302-0) or [Bsw-](#page-90-0)[Event](#page-90-0) for with rapid prototyping support [\[TPS\\_BSWMDT\\_04163\]](#page-198-1) [RptExecutionContext](#page-198-2) represents a common environment for a set

**Table A.16: Added Traceables in 4.3.0**

[\[TPS\\_BSWMDT\\_04010\]](#page-39-1) [SwServiceArg](#page-39-2).[swDataDefProps](#page-39-4).[implementationDataType](#page-314-0) [\[TPS\\_BSWMDT\\_04011\]](#page-40-0) [SwServiceArg](#page-39-2).[swDataDefProps](#page-39-4).[swPointerTargetProps](#page-316-0)

of [RptExecutableEntity](#page-194-2)s or McDatainstances

rapid prototyping support

[\[TPS\\_BSWMDT\\_04149\]](#page-63-0) Structuring according [ExecutableEntity](#page-72-1)s

[\[TPS\\_BSWMDT\\_04156\]](#page-34-0) Usage of [functionPrototypeEmitter](#page-35-5)

ware Module

pervision Status

[ment](#page-190-2).[role](#page-190-3)

[\[TPS\\_BSWMDT\\_04164\]](#page-199-0) Description of implicit communication buffers

[\[TPS\\_BSWMDT\\_04016\]](#page-50-1) Location of standardized [BswModuleEntry](#page-34-1)-s [\[TPS\\_BSWMDT\\_04017\]](#page-50-2) Reference to standardized [BswModuleEntry](#page-34-1)-s

[\[TPS\\_BSWMDT\\_04066\]](#page-211-3) Relevant elements for ICS on Interface level [\[TPS\\_BSWMDT\\_04087\]](#page-185-0) Scope of [McFunctionDataRefSet](#page-185-2)s

[\[TPS\\_BSWMDT\\_04100\]](#page-56-1) Different ways of referring [BswModuleEntry](#page-34-1)

[\[TPS\\_BSWMDT\\_04026\]](#page-105-2) Local BSW data without RTE or BSW Scheduler support

[\[TPS\\_BSWMDT\\_04111\]](#page-259-1) BswServiceDependency refers to Dem\_SetEventStatus() [\[TPS\\_BSWMDT\\_04120\]](#page-238-1) Basic Software Module implements a Diagnostic Monitor

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04002\]](#page-27-2) Provision of [BswModuleEntry](#page-34-1)

[\[TPS\\_BSWMDT\\_04025\]](#page-94-1) Mode switches and events in BSW

<span id="page-272-0"></span>**A.7.2 Changed Traceables in 4.3.0**

**Id Heading**

273 of 346

module

[\[TPS\\_BSWMDT\\_04151\]](#page-63-2) Structuring according different [countProfile](#page-58-6) definitions [\[TPS\\_BSWMDT\\_04152\]](#page-262-1) Setup for Default Error Tracer Service use Case: report failure:

[\[TPS\\_BSWMDT\\_04154\]](#page-86-0) [ExclusiveArea](#page-85-0) is entered and exit by common set of API [\[TPS\\_BSWMDT\\_04155\]](#page-86-1) [ExclusiveArea](#page-85-0) is entered and exit by individual set of API

[\[TPS\\_BSWMDT\\_04150\]](#page-63-1) Structuring according Variants

[\[TPS\\_BSWMDT\\_04153\]](#page-27-4) Usage of [BswModuleEntry](#page-34-1)

Communication and parameter accesses, single access

Communication and parameter accesses, multiple accesses

calls, issued Triggers, Mode Switch Notifications, single access

calls, issued Triggers, Mode Switch Notifications, multiple accesses

[\[TPS\\_BSWMDT\\_04122\]](#page-244-0) Basic Software Module offers [BswModuleEntry](#page-34-1)s to start/stop or request routines via diagnostic services

**Table A.17: Changed Traceables in 4.3.0**

**Table A.18: Deleted Traceables in 4.3.0**

**Table A.19: Added Constraints in 4.3.0**

[\[constr\\_4086\]](#page-37-4) invocation of [ExecutableEntity](#page-72-1)s by direct function call dependent from [BswEx-](#page-36-1)

**Table A.20: Changed Constraints in 4.3.0**

**Table A.21: Deleted Constraints in 4.3.0**

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_BSWMDT\\_04128\]](#page-106-0) BSW measurement data accessed via BSW Scheduler API

<span id="page-273-0"></span>**A.7.3 Deleted Traceables in 4.3.0**

**Id Heading**

<span id="page-273-1"></span>**A.7.4 Added Constraints in 4.3.0**

<span id="page-273-2"></span>**A.7.5 Changed Constraints in 4.3.0**

[\[constr\\_4015\]](#page-81-4) [calledEntry](#page-81-2) constraints for direct calls [\[constr\\_4020\]](#page-27-7) Categories of [BswModuleDescription](#page-29-2) [\[constr\\_4021\]](#page-40-3) Implementation policy of function pointer target [\[constr\\_4022\]](#page-76-3) [BswModuleEntity](#page-73-0) only uses the module's interface

[ecutionContext](#page-36-1)

<span id="page-273-3"></span>**A.7.6 Deleted Constraints in 4.3.0**

**Id Heading**

274 of 346

**Id Heading**

**Id Heading**

[TPS\_BSWMDT\_04037] BswDebugInfo

[TPS\_BSWMDT\_04003] [BswModuleDependency](#page-49-0)

[TPS\_BSWMDT\_04038] Data types for debug data

[\[constr\\_4091\]](#page-62-3) [AccessCount](#page-58-4).[value](#page-58-5) needs to be unambiguous

[\[constr\\_4094\]](#page-28-2) compatibility of [SwServiceArg](#page-39-2) in role [returnType](#page-35-0) [\[constr\\_4095\]](#page-28-3) Compatibility of [SwServiceArg](#page-39-2) in role [argument](#page-34-2)

[\[constr\\_4092\]](#page-261-3) Number of [ErrorTracerNeeds](#page-261-0) in [BswInternalBehavior](#page-67-0)

[\[constr\\_4096\]](#page-28-4) Matching [BswModuleEntry](#page-34-1)s should have compatible attributes [\[constr\\_4097\]](#page-86-2) Limitation on the number of [BswExclusiveAreaPolicy](#page-85-1)s

[\[constr\\_4093\]](#page-28-1) Entries linked to [BswModuleEntry](#page-34-1)s shall have compatible signature

[\[constr\\_4071\]](#page-113-1) Synchronized runnables and schedulable entities must be consistent

[\[constr\\_4077\]](#page-76-1) Constraints for [BswModuleEntity](#page-73-0).reentrancyLevel

[\[constr\\_4079\]](#page-83-2) [calledEntry](#page-82-4) constraints for client-server calls

[constr\_4036] Entries linked to [BswModuleDescription](#page-29-2)

[constr\_4037] Entries linked to ARMetaClassBswModuleDependency

Basic Software Module offers [BswModuleEntry](#page-34-1)s to read value

Basic Software Module offers [BswModuleEntry](#page-34-1)s to read vehi-

Setup for Function Inhibition Manager Service use Case: read function

Basic Software Module offers [BswModuleEntry](#page-34-1)s for the Seed adn Key handling for security level access and the optional security

<span id="page-274-0"></span>**A.8 Constraint History of this Document according to AUTOSAR**

cle information via OBD services

attempt counter handling

**Table A.22: Added Traceables in 4.3.1**

**Table A.23: Changed Traceables in 4.3.1**

**Table A.24: Added Constraints in 4.3.1**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

via OBD services

permission

[\[constr\\_4098\]](#page-99-3) No mode disabling for [BswOperationInvokedEvent](#page-98-1)

**R4.3.1**

[\[TPS\\_BSWMDT\\_04165\]](#page-246-2)

[\[TPS\\_BSWMDT\\_04166\]](#page-247-2)

[\[TPS\\_BSWMDT\\_04167\]](#page-237-1)

[\[TPS\\_BSWMDT\\_04125\]](#page-246-1)

none

none

none

275 of 346

<span id="page-274-1"></span>**A.8.1 Added Traceables in 4.3.1**

**Number Heading**

<span id="page-274-2"></span>**A.8.2 Changed Traceables in 4.3.1**

**Number Heading**

<span id="page-274-3"></span>**A.8.3 Deleted Traceables in 4.3.1**

<span id="page-274-4"></span>**A.8.4 Added Constraints in 4.3.1**

<span id="page-274-5"></span>**A.8.5 Changed Constraints in 4.3.1**

<span id="page-274-6"></span>**A.8.6 Deleted Constraints in 4.3.1**

**Number Heading**

<span id="page-275-0"></span>**B Mentioned Class Tables**

Element, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note* – – – – –

*Class* **ARElement (abstract)**

*Class* **ARPackage**

<span id="page-275-4"></span>element PackageableEle ment

276 of 346

ARElements.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* An element that can be defined stand-alone, i.e. without being part of another

*Base* ARObject, CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable, Packageable

<span id="page-275-1"></span>**Table B.1: ARElement**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* AUTOSAR package, allowing to create top level packages to structure the contained

This is an extended version of MSR's SW-SYSTEM.

MultilanguageReferrable, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

*Base* ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, CollectableElement, [Identifiable,](#page-292-0)

<span id="page-275-3"></span>arPackage [ARPackage](#page-275-1) \* aggr This represents a sub package within an

ARPackages are open sets. This means that in a file based description system multiple files can be used to partially describe the contents of a package.

package hierarchy.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=30

\* aggr Elements that are part of this package

xml.sequenceOffset=20

ARPackage, thus allowing for an unlimited

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

vh.latestBindingTime=blueprintDerivationTime

directly in the scope of describing specific meta-model semantics.

<span id="page-275-2"></span>element (except for packages of course).

This is the basis for all relative references within the package. The base needs to be selected according to the base attribute within the

ReferenceBase \* aggr This denotes the reference bases for the package.

references.

**Table B.2: ARPackage**

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

vh.latestBindingTime of variation points.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

**Tags:** atp.recommendedPackage=AliasNameSets

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, CollectableElement,

be an input to the A2L-Generator.

*Attribute Type Mul. Kind Note*

*Note* This enumeration specifies the additional binding times applicable for

The point in time when an object is created from a blueprint.

<span id="page-276-0"></span>**Table B.3: AdditionalBindingTimeEnum**

*Note* This meta-class represents a set of AliasNames. The AliasNameSet can for example

[Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

**Table B.4: AliasNameSet**

— AUTOSAR CONFIDENTIAL —

1..\* aggr AliasNames contained in the AliasNameSet.

**Tags:** atp.Splitkey=shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortLabel xml.sequenceOffset=10

<span id="page-276-2"></span>referenceB

*Enumeration* **AdditionalBindingTimeEnum**

postBuild After the executable has been built.

*Literal Description*

*Class* **AliasNameSet**

aliasName AliasNameAssig nment

277 of 346

<span id="page-276-1"></span>blueprint Derivation Time

ase

*Class* **ApplicationDataType (abstract)**

bit-size, endianess, etc.

ApplicationDataTypes only.

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

*Class* **AsynchronousServerCallResultPoint**

*Attribute Type Mul. Kind Note*

ServerArgument ImplPolicyEnum

*Class* **ArgumentDataPrototype**

direction [ArgumentDirecti](#page-41-1) [onEnum](#page-41-1)

serverArgu mentImplP olicy

278 of 346

PackageableElement, [Referrable](#page-303-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

<span id="page-277-1"></span>it should be used whenever something "physical" is at stake.

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, AtpClassifier, AtpType,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Note* ApplicationDataType defines a data type from the application point of view. Especially

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as

It should be possible to model the application level aspects of a VFB system by using

1 attr This attribute specifies the direction of the

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for primitive arguments and structures and to the value useArrayBaseType for

argument prototype.

<span id="page-277-0"></span>arrays.

**Table B.6: ArgumentDataPrototype**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ServerCall *Note* If a RunnableEntity owns a AsynchronousServerCallResultPoint it is entitled to get

unblock a WaitPoint or can lead to the invocation of a RunnableEntity. *Base* ARObject, [AbstractAccessPoint,](#page-59-0) AtpClassifier, AtpFeature, AtpStructureElement,

— AUTOSAR CONFIDENTIAL —

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

the result of the referenced AsynchronousServerCallPoint. If it is associated with AsynchronousServerCallReturnsEvent, this RTEEvent notifies the completion of the required ClientServerOperation or a timeout. The occurrence of this event can either

AutosarDataType, CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable,

<span id="page-277-2"></span>**Table B.5: ApplicationDataType**

*Note* An argument of an operation, much like a data element, but also carries direction information and is owned by a particular ClientServerOperation. *Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-278-2) [DataPrototype,](#page-284-1)

defines the asynchronous server call from which

AtomicSwComponentType can be located in a different physical file. Therefore the aggregation is

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=internalBehavior, variation

vh.latestBindingTime=preCompileTime

element will be modifiable or not motifiable.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

1 ref The referenced Asynchronous Server Call Point

<span id="page-278-0"></span>the results are returned.

0..1 aggr The SwcInternalBehaviors owned by an

AtomicSwComponentType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Table B.7: AsynchronousServerCallResultPoint**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

decomposed and distributed across multiple ECUs.

*Note* An atomic software component is atomic in the sense that it cannot be further

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, AtpClassifier, AtpType,

CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement,

«atpSplitable».

Point.shortLabel

SymbolProps 0..1 aggr This represents the SymbolProps for the

<span id="page-278-1"></span>**Table B.8: AtomicSwComponentType**

BlueprintPolicy \* aggr This role indicates whether the blueprintable

<span id="page-278-2"></span>**Table B.9: AtpBlueprint**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [DataPrototype,](#page-284-1) [Identifiable,](#page-292-0) Multilanguage

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to act as a Blueprint. As this class is an abstract one, particular blueprint meta-classes inherit from this one.

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Note* Base class for prototypical roles of an AutosarDataType.

*Attribute Type Mul. Kind Note*

*Class* **AutosarDataPrototype (abstract)**

Referrable, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

asynchron ousServer CallPoint

internalBe havior

symbolPro

blueprintP olicy

279 of 346

ps

AsynchronousS erverCallPoint

[SwcInternalBeh](#page-319-0)

[avior](#page-319-0)

*Class* **AtpBlueprint (abstract)**

*Class* **AtomicSwComponentType (abstract)**

[Referrable,](#page-303-1) SwComponentType *Attribute Type Mul. Kind Note*

1 tref This represents the corresponding data type.

**Stereotypes:** isOfType

<span id="page-279-0"></span>**Table B.10: AutosarDataPrototype**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Data

*Note* This class represents a reference to a parameter within AUTOSAR which can be one

• localParameter which is used as whole (e.g. sharedAxis for curve)

• a parameter provided via PortPrototype which is used as whole (e.g.

• an element inside of a composite parameter provided via Port and typed by

• an element inside of a composite parameter provided via PortPrototype and

[DataPrototype](#page-284-1) 0..1 iref This instance reference is used if the callibration

a composite data structure.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

parameter is either imported via a port or is part of

• an element inside of a composite local parameter typed by ApplicationDatatype (e.g. sharedAxis for a curve)

• an element inside of a composite local parameter typed by

— AUTOSAR CONFIDENTIAL —

ApplicationDatatype (e.g. sharedAxis for a curve)

type AutosarDataTyp e

*Class* **AutosarParameterRef**

Elements

localParameter:

autosarVariable:

*Base* ARObject

autosarPar ameter

280 of 346

of the following use cases:

parameterAccess)

autosarParameterInImplDatatype:

*Attribute Type Mul. Kind Note*

ImplementationDatatype

typed by ImplementationDatatype

VariableDataPrototypes. Pointing the reference to a VariableDataPrototype is limited to special use cases, e.g. if the AutosarParameterRef is used in

This reference is used if the arParameter is local

Of course, it would technically also be feasible to use an InstanceRef for this case. However, the InstanceRef would not have a contextElement (because the cureent instance is the context).

Hence, the local instance is a special case which may provide further optimization. Therefore an explicit reference is provided for this case.

ParameterDataPrototyoes rather than

the context of an SwAxisGrouped.

to the current component.

[DataPrototype](#page-284-1) 0..1 ref In the majority of cases this reference goes to

<span id="page-280-0"></span>**Table B.11: AutosarParameterRef**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Data

*Note* This class represents a reference to a variable within AUTOSAR which can be one of

• localVariable which is used as whole (e.g. InterRunnableVariable, inputValue

• a variable provided via Port which is used as whole (e.g. dataAccesspoints) • an element inside of a composite local variable typed by ApplicationDatatype

• an element inside of a composite variable provided via Port and typed by

• an element inside of a composite variable provided via Port and typed by

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ApplicationDatatype (e.g. inputValue for a curve)

• an element inside of a composite local variable typed by ImplementationDatatype (e.g. nvramData mapping)

ImplementationDatatype (e.g. inputValue for a curve)

— AUTOSAR CONFIDENTIAL —

localParam

*Class* **AutosarVariableRef**

Elements

localVariable:

autosarVariable:

*Base* ARObject

281 of 346

the following use cases:

for curve)

(e.g. inputValue for a curve)

autosarVariableInImplDatatype:

*Attribute Type Mul. Kind Note*

eter

port and/or which is part of a CompositeDataType.

current component. It would also be possible to use the instance refence here. Such an instance ref would not have a contextElement, since the current instance is the context. But the local instance is a special case which may provide further optimization. Therefore an expclicit

[DataPrototype](#page-284-1) 0..1 iref This references a variable which is provided by a

**Table B.12: AutosarVariableRef**

*Note* This enumerator specifies the applicable binding times for the pre build variation

• Coding by hand, based on requirements document.

linkTime Configure what is included in object code, and what is omitted Based on which

opposed to those that are delivered as source code)

• Only code for the selected variant(s) is actually generated.

variant(s) are selected E.g. for modules that are delivered as object code (as

compilation process, e.g., because they are not required for the selected variant, because they are incompatible with the selected variant, because they require resources that are not present in the selected variant. Object code is only

generated for the selected variant(s). The code that is excluded at this stage code

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

This is typically the C-Preprocessor. Exclude parts of the code from the

— AUTOSAR CONFIDENTIAL —

• Tool based code generation, e.g. from a model.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

• The model may contain variants.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

will not be available at later stages.

**Tags:** atp.EnumerationValue=2

0..1 aggr This is used if the target variable is inside of variableDataPrototype typed by an

0..1 ref This reference is used if the variable is local to the

reference is provided for this case.

ImplementationDataType.

autosarVar iable

autosarVar iableInImpl Datatype

<span id="page-281-1"></span>localVariab

le

ArVariableInImp lementationData InstanceRef

[VariableDataPr](#page-107-0)

[ototype](#page-107-0)

*Enumeration* **BindingTimeEnum**

points.

*Literal Description*

codeGenerationTime

<span id="page-281-0"></span>preCompile Time

282 of 346

systemDesignTime

*Primitive* **Boolean**

<span id="page-282-0"></span>Types

*Class* **ClientServerInterface**

operation [ClientServerOp](#page-283-2) [eration](#page-283-2)

possibleErr

283 of 346

or

of "0", "1", "true", "false"

xml.xsd.type=string

server by a client.

Interface, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

• Designing the VFB.

• Designing the Topology

**Tags:** atp.EnumerationValue=3

• Software Component types (PortInterfaces).

• ECUs and interconnecting Networks

• SWC Prototypes and the Connections between SWCprototypes.

• Designing the Communication Matrix and Data Mapping

**Table B.13: BindingTimeEnum**

*Note* A Boolean value denotes a logical condition that is either 'true' or 'false'. It can be one

**Tags:** xml.xsd.customType=BOOLEAN; xml.xsd.pattern=0|1|true|false;

<span id="page-282-1"></span>**Table B.14: Boolean**

*Note* A client/server interface declares a number of operations that can be invoked on a

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, AtpClassifier, AtpType,

CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, Port

1..\* aggr ClientServerOperation(s) of this ClientServerInterface.

Time

**Table B.15: ClientServerInterface**

— AUTOSAR CONFIDENTIAL —

ApplicationError \* aggr Application errors that are defined as part of this interface.

**Stereotypes:** atpVariation

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** vh.latestBindingTime=blueprintDerivation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

**Tags:** vh.latestBindingTime=blueprintDerivation

ComplexDeviceDriverSwComponentType to the

description of the used HwElements.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-283-2"></span>\* aggr An argument of this ClientServerOperation

**Stereotypes:** atpVariation

<span id="page-283-0"></span>Time

**Table B.16: ClientServerOperation**

*Note* The ComplexDeviceDriverSwComponentType is a special AtomicSwComponentType

*Base* [ARElement,](#page-275-2) ARObject, [AtomicSwComponentType,](#page-278-0) [AtpBlueprint,](#page-278-1) AtpBlueprintable,

that has direct access to hardware on an ECU and which is therefore linked to a specific ECU or specific hardware. The ComplexDeviceDriverSwComponentType introduces the possibility to link from the software representation to its hardware

AtpClassifier, AtpType, CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable,

\* ref Reference from the

<span id="page-283-1"></span>**Table B.17: ComplexDeviceDriverSwComponentType**

*Note* This meta-class represents the ability to express the relationship between a physical

[Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

— AUTOSAR CONFIDENTIAL —

Note that this is still independent of the technical implementation in data types. It only specifies the formula how the internal value corresponds to its physical pendant.

ApplicationError \* ref Possible errors that may by raised by the referring operation.

*Class* **ClientServerOperation**

<span id="page-283-3"></span>argument (ordered)

possibleErr

hardwareE lement

284 of 346

or

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-292-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

description provided by the ECU Resource Template.

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, [Referrable,](#page-303-1) SwComponentType

MultilanguageReferrable, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

*Class* **ComplexDeviceDriverSwComponentType**

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

value and the mathematical representation.

**Tags:** atp.recommendedPackage=CompuMethods

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, CollectableElement,

HwDescriptionE

ntity

*Class* **CompuMethod**

[ArgumentDataP](#page-277-2)

[rototype](#page-277-2)

Compu 0..1 aggr This specifies the computation from internal

Compu 0..1 aggr This represents the computation from physical

unit Unit 0..1 ref This is the physical unit of the Physical values for

<span id="page-284-1"></span>**Table B.18: CompuMethod**

<span id="page-284-0"></span>**Table B.19: DataPrototype**

ImplementationDataTypes. In addition, it can contain mappings between

[Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

**Table B.20: DataTypeMappingSet**

— AUTOSAR CONFIDENTIAL —

DataTypeMap \* aggr This is one particular association between an

ApplicationDataType and its ImplementationDataType.

\* aggr This is one particular association between an ModeDeclarationGroup and its ImplementationDataType.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-292-0) MultilanguageReferrable,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* This class represents a list of mappings between ApplicationDataTypes and

ImplementationDataTypes and ModeDeclarationGroups.

**Tags:** atp.recommendedPackage=DataTypeMappingSets *Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, CollectableElement,

values to physical values.

**Tags:** xml.sequenceOffset=80

values to the internal values.

**Tags:** xml.sequenceOffset=90

0..1 attr This property specifies, how the physical value

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

0..1 aggr This property allows to specify data definition

properties which apply on data prototype level.

which the CompuMethod applies.

shall be displayed e.g. in documents or measurement and calibration tools.

compuInter nalToPhys

compuPhy sToInternal

displayFor mat

swDataDef Props

dataTypeM

modeRequ estTypeMa

285 of 346

ap

p

DisplayFormatS

*Class* **DataPrototype (abstract)**

[Referrable](#page-303-1)

*Class* **DataTypeMappingSet**

[s](#page-313-0)

[SwDataDefProp](#page-313-0)

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[ModeRequestT](#page-46-1)

[ypeMap](#page-46-1)

tring

EcuAbstractionComponentType to the description

*Class* **DiagnosticComponentNeeds**

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, [Referrable,](#page-303-1) SwComponentType

<span id="page-285-1"></span>configuration of component events.

[Referrable,](#page-303-1) [ServiceNeeds](#page-221-0) *Attribute Type Mul. Kind Note* – – – – –

*Class* **EcuAbstractionSwComponentType**

Resource Template.

*Attribute Type Mul. Kind Note*

HwDescriptionE

ntity

hardwareE lement

286 of 346

*Note* This meta-class represents the ability to specify the service needs for the

*Base* ARObject, [DiagnosticCapabilityElement,](#page-231-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

<span id="page-285-0"></span>**Table B.21: DiagnosticComponentNeeds**

*Note* The ECUAbstraction is a special AtomicSwComponentType that resides between a

*Base* [ARElement,](#page-275-2) ARObject, [AtomicSwComponentType,](#page-278-0) [AtpBlueprint,](#page-278-1) AtpBlueprintable,

software-component that wants to access ECU periphery and the Microcontroller Abstraction. The EcuAbstractionSwComponentType introduces the possibility to link from the software representation to its hardware description provided by the ECU

AtpClassifier, AtpType, CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable,

of the used HwElements.

\* ref Reference from the

**Table B.22: EcuAbstractionSwComponentType**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **EcucModuleConfigurationValues**

has two different roles:

BSW module vendor.

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

by the implementation and cannot be changed.

definition [EcucModuleDef](#page-287-0) 1 ref Reference to the definition of this

<span id="page-286-0"></span>the RTE and ECU Infrastructure.

fill parameters with initial values.

PackageableElement, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

RevisionLabelSt

EcucConfigurati onVariantEnum

ring

container EcucContainerV alue

ecucDefEd ition

<span id="page-286-1"></span>implement ationConfi gVariant

287 of 346

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as

These two EcucModuleConfigurationValues are used when the base

**Tags:** atp.recommendedPackage=EcucModuleConfigurationValuess *Base* [ARElement,](#page-275-2) ARObject, CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable,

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

EcucModuleConfigurationValues element

role (e.g. preconfiguredConfiguration or

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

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

this EcucModuleConfigurationValues element is configuring. This is optional because the

EcucModuleConfigurationValues element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common"

0..1 ref Referencing the BSW module description, which

published information.

<span id="page-287-0"></span>**Table B.23: EcucModuleConfigurationValues**

*Note* Used as the top-level element for configuration definition for Software Modules,

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, AtpDefinition, Collectable

Element, EcucDefinitionElement, [Identifiable,](#page-292-0) MultilanguageReferrable, Packageable

apiServicePrefix.

described with this attribute.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=11

[Boolean](#page-282-0) 0..1 attr Indicates if a module supports different post-build

[EcucModuleDef](#page-287-0) 0..1 ref Optional reference from the Vendor Specific

— AUTOSAR CONFIDENTIAL —

FALSE means no.

has the category

1..\* aggr Aggregates the top-level container definitions of this specific module definition.

variants (previously known as post-build

selectable configuration sets). TRUE means yes,

Module Definition to the Standardized Module Definition it refines. In case this EcucModuleDef

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this

VENDOR\_SPECIFIC\_MODULE\_DEFINITION

EcucModuleDef has the category

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

this reference is mandatory.

**Stereotypes:** atpUriDef

The shortName of the module definition of a Complex Driver is always "Cdd". Therefore for CDD modules the module apiServicePrefix is

CIdentifier 0..1 attr For CDD modules this attribute holds the

including BSW and RTE as well as ECU Infrastructure.

**Tags:** atp.recommendedPackage=EcucModuleDefs

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

moduleDe scription

apiService Prefix

postBuildV ariantSupp

refinedMod uleDef

288 of 346

ort

[BswImplementa](#page-119-0)

[tion](#page-119-0)

*Class* **EcucModuleDef**

container EcucContainerD ef

Element, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

supported by this software module. This attribute is optional if the EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION

enclosing ExecutableEntityActivationReason in

\* attr Specifies which ConfigurationVariants are

<span id="page-288-1"></span>then this attribute is mandatory.

**Table B.24: EcucModuleDef**

*Note* This meta-class represents the ability to define the reason for the activation of the

<span id="page-288-2"></span>bitPosition PositiveInteger 1 attr This attribute allows for defining the position of the

**Table B.25: ExecutableEntityActivationReason**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Trigger

*Note* If a RunnableEntity owns an ExternalTriggeringPoint it is entitled to raise an

<span id="page-288-0"></span>the activation vector.

0..1 aggr The aggregation in the role ident provides the

identifiable.

from Identifiable).

Element=false

trigger [Trigger](#page-47-2) 0..1 iref The trigger taken for the ExternalTriggeringPoint.

**Table B.26: ExternalTriggeringPoint**

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=-100

ability to make the ExternalTriggeringPoint

**Tags:** atp.Status=shallBecomeMandatory

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ExternalTriggeringPoint is considered a first-class Identifiable and therefore the aggregation in the role ident shall always exist (until it may be possible to let ModeAccessPoint directly inherit

**Tags:** xml.namePlural=TRIGGER-IREF; xml.role Element=false; xml.roleWrapperElement=true; xml.typeElement=true; xml.typeWrapper

From the semantical point of view, the

supported ConfigVari EcucConfigurati onVariantEnum

*Class* **ExecutableEntityActivationReason**

*Class* **ExternalTriggeringPoint**

ngPointIdent

*Base* ARObject

289 of 346

ident ExternalTriggeri

enclosing ExecutableEntity. *Base* ARObject, [ImplementationProps,](#page-89-4) [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

ExternalTriggerOccurredEvent.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

ant

valid only, if the FlatMap is used in the context of

SwcInternalBehavior, it is not enough to state the

aggregated data prototype as target. In addition, the reference shall also include the complete path identifying instance of the component prototype and the AtomicSoftwareComponentType, which is refered by the particular SwcInternalBehavior.

downstream memory location described by this

It applies to use case where one upstream object results in multiple downstream objects, e.g. ModeDeclarationGroupPrototypes which are measurable. In this case the RTE will provide locations for current mode, previous mode and

The reference shall be such that it uniquely defines the object instance. For example, if a data

prototype is declared as a role within an

SwcInternalBehavior as context and the

**Tags:** xml.sequenceOffset=40

0..1 aggr The properties of this FlatInstanceDescriptor.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

FlatInstanceDescriptor.

next mode.

— AUTOSAR CONFIDENTIAL —

*Class* **FlatInstanceDescriptor**

Use cases:

ecuExtract Reference

swDataDef Props

290 of 346

[SwDataDefProp](#page-313-0)

[s](#page-313-0)

name (shortName) to it.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

extract of the system description

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

role Identifier 0..1 attr The role denotes the particular role of the

*Note* Represents exactly one node (e.g. a component instance or data element) of the

<span id="page-289-0"></span>instance tree of a software system. The purpose of this element is to map the various nested representations of this instance to a flat representation and assign a unique

• Specify a unique name for an instance of a component prototype in the ECU

Note that in addition it is possible to assign alias names via AliasNameAssignment.

AtpFeature 0..1 iref Refers to the instance in the ECU extract. This is

an ECU extract.

• Specify unique names of measurable data to be used by MCD tools • Specify unique names of calibration data to be used by MCD tool

"upstream" descriptions, wich could be the system or system extract description, the basic software module description or (if a flat map is used in preliminary context) a description of an atomic component or composition. This reference is optional in case the flat map is used in ECU

The reference shall be such that it uniquely defines the object instance in the given context. For example, if a data prototype is declared as a role within an SwcInternalBehavior, it is not enough to state the SwcInternalBehavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying the instance of the component prototype that contains the particular

instance of SwcInternalBehavior.

**Tags:** xml.sequenceOffset=20

AtpFeature 0..1 iref Refers to the instance in the context of an

context.

<span id="page-290-0"></span>**Table B.27: FlatInstanceDescriptor**

RootSwCompositionPrototype for which it is used, i.e. it can be applied to a system,

An instance of FlatMap may also be used in a preliminary context, e.g. in the scope of a software component before integration into a system. In this case it is not referred

*Note* Contains a flat list of references to software objects. This list is used to identify instances and to resolve name conflicts. The scope is given by the

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, CollectableElement,

[Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

system extract or ECU-extract.

*Attribute Type Mul. Kind Note*

by a RootSwCompositionPrototype.

**Tags:** atp.recommendedPackage=FlatMaps

upstreamR eference

*Class* **FlatMap**

291 of 346

The variation point accounts for the fact, that the system in scope can be subject to variability, and thus the existence of some instances is variable.

The aggregation has been made splitable because the content might be contributed by different stakeholders at different times in the workflow. Plus, the overall size might be so big that eventually it becomes more manageable if it is

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

1..\* aggr A descriptor instance aggregated in the flat map.

distributed over several files.

<span id="page-291-0"></span>vh.latestBindingTime=postBuild

<span id="page-291-1"></span>0..1 ref This reference represents the controlled FID

Point.shortLabel

**Table B.28: FlatMap**

*Note* Specifies the abstract needs on the configuration of the Function Inhibition Manager to provide the control function for one Function Identifier (FID). *Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

**Table B.29: FunctionInhibitionAvailabilityNeeds**

*Note* Specifies the abstract needs on the configuration of the Watchdog Manager to get access on the Global Supervision control and status interface. *Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable,](#page-303-1) [ServiceNeeds](#page-221-0)

**Table B.30: GlobalSupervisionNeeds**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

instance [FlatInstanceDes](#page-289-0) [criptor](#page-289-0)

*Class* **FunctionInhibitionAvailabilityNeeds**

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note* – – – – –

[FunctionInhibitio](#page-231-1)

[nNeeds](#page-231-1)

*Class* **GlobalSupervisionNeeds**

controlledF

292 of 346

id

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Class* **HwElement**

hwElement Connectio

hwPinGrou

nestedEle ment

293 of 346

n

p

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

**Tags:** atp.recommendedPackage=HwElements

<span id="page-292-1"></span>defined in HwCategory.

*Attribute Type Mul. Kind Note*

HwElementCon

nector

*Class* **Identifiable (abstract)**

contain Identifiables.

*Attribute Type Mul. Kind Note*

*Base* ARObject, MultilanguageReferrable, [Referrable](#page-303-1)

*Note* This represents the ability to describe Hardware Elements on an instance level. The particular types of hardware are distinguished by the category. This category determines the applicable attributes. The possible categories and attributes are

*Base* [ARElement,](#page-275-2) ARObject, CollectableElement, HwDescriptionEntity, [Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

> \* aggr This represents one particular connection between two hardware elements.

> > **Stereotypes:** atpVariation

xml.sequenceOffset=110

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

xml.sequenceOffset=70

xml.sequenceOffset=90

[HwElement](#page-292-1) \* ref This association is used to establish hierarchies of

HwPinGroup \* aggr This aggregation is used to describe the

<span id="page-292-0"></span>**Table B.31: HwElement**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

— AUTOSAR CONFIDENTIAL —

borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

pingroups.

**Tags:** vh.latestBindingTime=systemDesignTime

connection facilities of a hardware element. Note that hardware element has no pins but only

**Tags:** vh.latestBindingTime=systemDesignTime

hw elements. Note that one particular HwElement can be target of this association only once. I.e. multiple instantiation of the same HwElement is

**Tags:** vh.latestBindingTime=systemDesignTime

not supported (at any hierarchy level).

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

paragraph) description what the object in question

intended to be collected into overview tables. This property helps a human reader to identify the

More elaborate documentation, (in particular how

is about. It is only one paragraph! Desc is

the object is built or used) should go to

semantics of the Identifiable. It affects the expected existence of attributes and the

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

a DocumentationBlock.

0..1 aggr This represents more information about how the

defining a model element (e.g. the ECU

Configuration Parameter Values). These are not intended as documentation but are mere design

object in question is built or is used. Therefore it is

applicability of constraints.

identifiable object.

0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-293-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData AdminData 0..1 aggr This represents the administrative data for the

annotation Annotation \* aggr Possibility to provide additional notes while

notes.

— AUTOSAR CONFIDENTIAL —

desc MultiLanguage

introductio

294 of 346

n

aph

OverviewParagr

Documentation

Block

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

**Tags:** xml.attribute=true

<span id="page-294-0"></span>**Table B.32: Identifiable**

AutosarDataType, CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable,

[String](#page-310-0) 0..1 attr Specifies the profile which the array will follow in

data type.

— AUTOSAR CONFIDENTIAL —

The aggregation of

**Stereotypes:** atpVariation

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

case this data type is a variable size array.

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

\* aggr Specifies an element of an array, struct, or union

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* Describes a reusable data type on the implementation level. This will typically

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, AtpClassifier, AtpType,

*Class* **ImplementationDataType**

dynamicAr raySizePro

<span id="page-294-1"></span>subElemen t (ordered)

295 of 346

file

correspond to a typedef in C-code.

PackageableElement, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

[Implementation](#page-295-0) [DataTypeEleme](#page-295-0)

[nt](#page-295-0)

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

uuid [String](#page-310-0) 0..1 attr The purpose of this attribute is to provide a

AUTOSAR toolchain is supposed to trigger data

defines the size of an array and declares that this ImplementationDataTypeElement represents the

**Tags:** vh.latestBindingTime=preCompileTime

nested declaration (i.e. without using "typedefs").

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

type of each single array element.

0..1 attr The way how the size of the array is handled in case of a variable size array.

0..1 attr This attribute controls the meaning of the value of

\* aggr Element of an array, struct, or union in case of a

**Stereotypes:** atpVariation

the array size.

— AUTOSAR CONFIDENTIAL —

The aggregation of

**Stereotypes:** atpVariation

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

SymbolProps 0..1 aggr This represents the SymbolProps for the

**Table B.33: ImplementationDataType**

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

used within the scope where it is aggregated.

*Note* Declares a data object which is locally aggregated. Such an element can only be

• It can represent an element of a struct, defining its type

<span id="page-295-2"></span>arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0)

• It can be the local declaration of a debug element.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-292-0)

MultilanguageReferrable, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

This element either consists of further subElements or it is further defined via its

There are several use cases within the system of ImplementationDataTypes fur such

• It can represent the elements of an array, defining the element type and array

NameToken 0..1 attr This attribute is used to control which part of the

<span id="page-295-0"></span>type definitions.

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

<span id="page-295-1"></span>symbolPro

typeEmitte

arraySizeH andling

arraySizeS emantics

<span id="page-295-3"></span>subElemen t (ordered)

296 of 346

*Class* **ImplementationDataTypeElement**

swDataDefProps.

a local declaration:

size

ArraySizeHandli

ArraySizeSema nticsEnum

[Implementation](#page-295-0) [DataTypeEleme](#page-295-0)

ngEnum

[nt](#page-295-0)

ps

r

ImplementationDataTypeElementt.

0..1 attr This attribute, when set to value queued, allows for a queued processing of Triggers.

• Its shortName is copied from the ECU Flat map (if applicable) and will be used

• The category is copied from the corresponding data type (ApplicationDataType

number of elements.

McdIdentifier 0..1 attr An optional attribute to be used to set the ASAM

instance into an array of data. The attribute determines the size of the array in terms of

ASAP2 DISPLAY\_IDENTIFIER attribute.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• The symbol is the one used in the programming language. It will be used to find out the actual memory address by the final generation tool with the help of

if defined, otherwise ImplementationDataType) as far as applicable.

It is assumed that in the M1 model this part and all the aggregated and referred

elements (with the exception of the Flat Map and the references from ImplementationElementInParameterInstanceRef and McAccessDetails) are completely generated from "upstream" information. This means, that even if an element like e.g. a CompuMethod is only used via reference here, it will be copied into the M1 artifact which holds the complete McSupportData for a given Implementation.

arraySize PositiveInteger 0..1 attr The existence of this attribute turns the data

— AUTOSAR CONFIDENTIAL —

<span id="page-296-0"></span>0..1 aggr The properties of this

**Table B.34: ImplementationDataTypeElement**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Trigger *Note* If a RunnableEntity owns a InternalTriggeringPoint it is entitled to trigger the execution

**Table B.35: InternalTriggeringPoint**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport *Note* Describes the specific properties of one data instance in order to support measurement and/or calibration of this data instance.

as identifier and for display by the MC system.

of RunnableEntities of the corresponding software-component. *Base* ARObject, [AbstractAccessPoint,](#page-59-0) AtpClassifier, AtpFeature, AtpStructureElement,

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

swDataDef Props

swImplPoli

displayIde ntifier

297 of 346

cy

[SwDataDefProp](#page-313-0)

*Class* **InternalTriggeringPoint**

*Attribute Type Mul. Kind Note*

The most important attributes are:

linker generated information.

*Base* ARObject, [Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

[SwImplPolicyEn](#page-317-0)

[um](#page-317-0)

*Class* **McDataInstance**

[s](#page-313-0)

Flat Map. This allows to trace back to the original specification of the generated data instance. This link shall be added by the RTE generator mainly

• The McDataInstance may represent an array or struct in which only the subElements correspond to FlatMap

• The McDataInstance may represent a task local buffer for rapid prototyping access which is different from the "main instance"

used for measurement access.

the description of calibration data structures published by the RTE generator. This is used to support emulation methods inside the ECU, it is

uses this data instance. Use Case: Rapid

supports the indication of related McDataElement implementing the of ?RP global buffer", ?RP global measurement buffer", ?RP enabler flag".

decisions taken by the RTE generator for the actually implemented data instance. Only those properties are relevant here, which are needed for

the measurement and calibration system.

and modes by the rapid prototyping tooling.

information on the role of this data instance, for example in the context of rapid prototyping.

rapid prototyping at data accesses for a hook

part of a "struct" which is given by the source element. This information will be used by the final

**Tags:** vh.latestBindingTime=preCompileTime

generator to set up the correct addressing

0..1 ref Reference to the corresponding entry in the ECU

The reference is optional because

0..1 aggr Reference to the corresponding data instance in

not required for A2L generation.

Prototyping

role Identifier 0..1 attr An optional attribute to be used for additional

[RptImplPolicy](#page-195-0) 0..1 aggr Describes the implemented code preparation for

[McDataInstance](#page-174-0) \* aggr This relation indicates, that the target element is

scheme.

— AUTOSAR CONFIDENTIAL —

based bypassing.

**Stereotypes:** atpVariation

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1 aggr Refers to "upstream" information on how the RTE

\* aggr An assignment between McDataInstances. This

0..1 aggr These are the generated properties resulting from

0..1 aggr Describes the implemented accessibility of data

for documentation purposes.

entries.

flatMapEnt

instanceIn Memory

mcDataAc cessDetail

mcDataAs signment

resultingPr operties

resultingR ptSwProtot ypingAcce

rptImplPoli

subElemen t (ordered)

298 of 346

ss

cy

s

[FlatInstanceDes](#page-289-0)

[Implementation](#page-181-0) [ElementInPara](#page-181-0) [meterInstanceR](#page-181-0)

[McDataAccess](#page-189-1)

[RoleBasedMcD](#page-190-2) [ataAssignment](#page-190-2)

[SwDataDefProp](#page-313-0)

[RptSwPrototypi](#page-193-1) [ngAccess](#page-193-1)

[ef](#page-181-0)

[s](#page-313-0)

[Details](#page-189-1)

[criptor](#page-289-0)

ry

address during final generation of the MC

configuration data (e.g. "A2L" file) . It shall be the name of the element in the programming language such that it can be identified in linker generated

In case the McDataInstance is part of composite data in the programming language, the symbol String may include parts denoting the element context, unless the context is given by the symbol attribute of an enclosing McDataInstance. This means in particular for the C language that the "." character shall be used as a separator between the name of a "struct" variable the name of one of

The symbol can differ from the shortName in case

It is an optional attribute since it may be missing in case the instance represents an element (e.g. a single array element) which has no name in the

of generated C data declarations.

symbol SymbolString 0..1 attr This String is used to determine the memory

information.

its elements.

linker map.

Mode User. Its semantics implies the ability to access the current mode (provided by

from Identifiable).

this runnable.

**Table B.37: ModeAccessPoint**

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=-100

**Tags:** xml.typeElement=true

0..1 iref The mode declaration group that is accessed by

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1 aggr The aggregation in the role ident provides the

From the semantical point of view, the ModeAccessPoint is considered a first-class Identifiable and therefore the aggregation in the role ident shall always exist (until it may be possible to let ModeAccessPoint directly inherit

**Tags:** atp.Status=shallBecomeMandatory

ability to make the ModeAccessPoint identifiable.

<span id="page-298-0"></span>**Table B.36: McDataInstance**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Mode

*Note* A ModeAccessPoint is required by a RunnableEntity owned by a Mode Manager or

the RTE) of a ModeDeclarationGroupPrototype's ModeDeclarationGroup.

*Class* **ModeAccessPoint**

*Base* ARObject

modeGrou

299 of 346

p

ident ModeAccessPoi ntIdent

[e](#page-43-0)

DeclarationGroup

[ModeDeclaratio](#page-43-0) [nGroupPrototyp](#page-43-0)

*Attribute Type Mul. Kind Note*

0..1 iref The mode declaration group that is switched by

ServiceNeeds is aggregated within

bytes) provided for this InfoType.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

This attribute represents the length of data (in

BswModuleDependency.

this runnable.

Services in relation to a given InfoType (OBD Service 09) which is supported by this

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Mode

*Note* A ModeSwitchPoint is required by a RunnableEntity owned a Mode Manager. Its

*Base* ARObject, [AbstractAccessPoint,](#page-59-0) AtpClassifier, AtpFeature, AtpStructureElement,

<span id="page-299-2"></span>**Table B.38: ModeSwitchPoint**

*Note* Specifies the abstract needs of a component or module on the configuration of OBD

*Base* ARObject, [DiagnosticCapabilityElement,](#page-231-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

dataLength PositiveInteger 0..1 attr This attribute is applicable only if the

infoType PositiveInteger 0..1 attr The InfoType according to ISO 15031-5

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

<span id="page-299-1"></span>**Table B.39: ObdInfoServiceNeeds**

*Note* Specifies the abstract needs of a component or module on the configuration of OBD

*Base* ARObject, [DiagnosticCapabilityElement,](#page-231-0) [Identifiable,](#page-292-0) MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

Services in relation to a particular PID (parameter identifier) which is supported by

In case of using a client/server communicated value, the related value shall be communicated via the port referenced by asssignedPort. The details of this communication (e.g. appropriate naming conventions) are specified in the related

semantics implies the ability to initiate a mode switch.

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Class* **ModeSwitchPoint**

[e](#page-43-0)

*Class* **ObdInfoServiceNeeds**

*Class* **ObdPidServiceNeeds**

300 of 346

modeGrou

p

<span id="page-299-0"></span>DeclarationGroup

[ModeDeclaratio](#page-43-0) [nGroupPrototyp](#page-43-0)

*Attribute Type Mul. Kind Note*

component or module.

[Referrable,](#page-303-1) [ServiceNeeds](#page-221-0) *Attribute Type Mul. Kind Note*

this component or module.

software specifications (SWS).

[Referrable,](#page-303-1) [ServiceNeeds](#page-221-0) *Attribute Type Mul. Kind Note*

ServiceNeeds is aggregated within

This attribute represents the length of data (in bytes) provided for this particular PID signal.

PID is given, e.g. "ISO15031-5" or "SAE J1979

to the OBD standard specified in attribute

0..1 iref The operation to be executed as the consequence

BswModuleDependency.

PositiveInteger 0..1 attr Standardized parameter identifier (PID) according

Rev May 2007".

of the event.

Blueprintable, AtpFeature, AtpPrototype, [Identifiable,](#page-292-0) MultilanguageReferrable, [Port](#page-301-0)

PortInterface 1 tref This represents the PortInterface used to type the PRPortPrototype

**Stereotypes:** isOfType

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-300-1"></span>**Table B.41: OperationInvokedEvent**

"standard".

standard [String](#page-310-0) 0..1 attr Annotates the standard according to which the

<span id="page-300-0"></span>**Table B.40: ObdPidServiceNeeds**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTE

*Note* The OperationInvokedEvent references the ClientServerOperation invoked by the

*Base* ARObject, AbstractEvent, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-292-0) MultilanguageReferrable, [RTEEvent,](#page-302-0) [Referrable](#page-303-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* This kind of PortPrototype can take the role of both a required and a provided

*Base* ARObject, AbstractProvidedPortPrototype, AbstractRequiredPortPrototype, Atp

**Table B.42: PRPortPrototype**

— AUTOSAR CONFIDENTIAL —

dataLength PositiveInteger 0..1 attr This attribute is applicable only if the

parameterI

*Class* **OperationInvokedEvent**

*Attribute Type Mul. Kind Note*

Events

client.

operation [ClientServerOp](#page-283-2) [eration](#page-283-2)

*Class* **PRPortPrototype**

providedR equiredInte rface

301 of 346

PortPrototype.

[Prototype,](#page-301-0) [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

d

1 aggr Refernce to the accessed calibration parameter.

0..1 aggr This allows denote instance and access specific

1 tref The implementation type of this argument value. It should not be composite type or a pointer.

\* aggr Annotation of this PortPrototype with respect to client/server communication.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Stereotypes:** isOfType

properties, mainly input values and common axis.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Data

*Base* ARObject, [AbstractAccessPoint,](#page-59-0) AtpClassifier, AtpFeature, AtpStructureElement,

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Note* The presence of a ParameterAccess implies that a RunnableEntity needs access to a

<span id="page-301-2"></span>**Table B.43: ParameterAccess**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPI

ClientServerOperations provided by a given PortPrototype. Note that this is restricted

1 aggr Specifies the actual value.

The aggregation of PortPrototypes is subject to variability with the purpose to support

0..1 aggr Annotations on this delegated port.

<span id="page-301-0"></span>**Table B.44: PortDefinedArgumentValue**

*Base* ARObject, AtpBlueprintable, AtpFeature, AtpPrototype, [Identifiable,](#page-292-0) Multilanguage

— AUTOSAR CONFIDENTIAL —

*Note* A PortDefinedArgumentValue is passed to a RunnableEntity dealing with the

to PPortPrototypes of a ClientServerInterface.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

the conditional existence of ports.

Referrable, [Referrable](#page-303-1) *Attribute Type Mul. Kind Note*

ClientServerAnn

DelegatedPortA nnotation

otation

*Class* **ParameterAccess**

[erRef](#page-279-0)

[s](#page-313-0)

accessedP arameter

swDataDef Props

<span id="page-301-1"></span>Elements

ParameterDataPrototype.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[AutosarParamet](#page-279-0)

[SwDataDefProp](#page-313-0)

*Class* **PortDefinedArgumentValue**

Options

*Base* ARObject

clientServe rAnnotatio

delegated PortAnnota

n

tion

302 of 346

value ValueSpecificati on

valueType [Implementation](#page-294-0)

[DataType](#page-294-0)

*Class* **PortPrototype (abstract)**

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Annotations on this mode port.

\* aggr Annotations on this non voilatile data port.

\* aggr Annotations on this parameter port.

\* aggr Collection of annotations of this ports

\* aggr Annotations on this trigger port.

**Table B.45: PortPrototype**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTE

*Base* ARObject, AbstractEvent, AtpClassifier, AtpFeature, AtpStructureElement,

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::RPTScenario

byPassPoints and the relation to an rptHook.

PackageableElement, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

sender/receiver communication.

\* iref Reference to the Modes that disable the Event.

**Tags:** atp.Splitkey=contextPort, contextMode DeclarationGroupPrototype, targetMode

**Stereotypes:** atpSplitable

Declaration

[RunnableEntity](#page-304-0) 0..1 ref RunnableEntity starts when the corresponding RTEEvent occurs.

Rapid Prototyping Scenario consist out of two main aspects, the description of the

[System](#page-323-0) 1 ref System which describes the software components of the host ECU.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-302-1"></span>**Table B.46: RTEEvent**

*Note* This meta class provides the ability to describe a Rapid Prototyping Scenario. Such a

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=RapidPrototypingScenarios *Base* [ARElement,](#page-275-2) ARObject, CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable,

ioHwAbstr actionServ erAnnotati

modePortA nnotation

nvDataPort Annotation

parameter PortAnnota

senderRec eiverAnnot ation

triggerPort Annotation

disabledM ode

startOnEve

hostSyste

303 of 346

m

nt

tion

IoHwAbstraction ServerAnnotatio

ModePortAnnot

NvDataPortAnn

ParameterPortA nnotation

SenderReceiver Annotation

TriggerPortAnn

n

ation

otation

otation

*Class* **RTEEvent (abstract)**

<span id="page-302-0"></span>Events

[n](#page-45-1)

*Note* Abstract base class for all RTE-related events

*Attribute Type Mul. Kind Note*

[ModeDeclaratio](#page-45-1)

*Class* **RapidPrototypingScenario**

on

RptContainer 1..\* aggr Top-level rptContainer definitions of this specific

Point.shortLabel

Components.

rptProfile RptProfile \* aggr Defiens the applicable Rapid Prototyping profils

rptSystem [System](#page-323-0) 0..1 ref System which describes the rapid prototyping

<span id="page-303-1"></span>**Table B.47: RapidPrototypingScenario**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-303-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

**Table B.48: Referrable**

— AUTOSAR CONFIDENTIAL —

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

rapid prototyping scenario.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

service function invocation by RTE.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=rptSystem

which are especially defining the smbol of the service functions and the valid id range. The order of the RptProfiles determines the order of the

algorithm in the format of AUTOSAR Software

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

composed of several shortNameFragments.

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

xml.sequenceOffset=-100

rptContain

*Class* **Referrable (abstract)**

*Base* ARObject

shortName Fragment

304 of 346

namespace borders).

ShortNameFrag

ment

*Attribute Type Mul. Kind Note*

er

This PortPrototype shall either belong to the same

The value shall be a shortName of the Blueprint of a PortInterface as standardized in the Software Specification of the related AUTOSAR Service.

AtomicSwComponentType as the SwcInternalBehavior which owns the ServiceDependency or to the same NvBlockSwComponentType as the

*Class* **RoleBasedPortAssignment**

*Attribute Type Mul. Kind Note*

<span id="page-304-1"></span>Mapping

*Base* ARObject

*Class* **RunnableEntity**

invocation on a server.

*Attribute Type Mul. Kind Note*

RunnableEntity Argument

[AsynchronousS](#page-277-0) [erverCallResult](#page-277-0)

[Point](#page-277-0)

portPrototy

argument (ordered)

asynchron ousServer CallResult Point

305 of 346

pe

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Service

<span id="page-304-2"></span>role Identifier 1 attr This is the role of the assigned Port in the given

<span id="page-304-0"></span>**Table B.49: RoleBasedPortAssignment**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior *Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponentType and are executed under control of the RTE.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [ExecutableEntity,](#page-72-1)

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

context.

RunnableEntities are for instance set up to respond to data reception or operation

\* aggr This represents the formal definition of a an argument to a RunnableEntity.

The aggregation of

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

\* aggr The server call result point admits a runnable to

fetch the result of an asynchronous server call.

AsynchronousServerCallResultPoint is subject to

PortPrototypes and the variant existence of server

variability with the purpose to support the conditional existence of client server

call result points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

(RPortPrototype or PPortPrototype) of an AtomicSwComponentType. With this assignment, the role of the service port can be mapped to a specific ServiceNeeds

[PortPrototype](#page-301-0) 1 ref Service PortPrototype used in the assigned role.

NvBlockDescriptor.

*Note* This class specifies an assignment of a role to a particular service port

element, so that a tool is able to create the correct connector.

implementation of the RunnableEntity to take care of this form of concurrency. Note that the default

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

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

enclosing RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponentType). This

implies that it is the responsibility of the

value of this attribute is set to "false".

nv data of a nv data PortPrototype.

[Boolean](#page-282-0) 1 attr If the value of this attribute is set to "true" the

[VariableAccess](#page-325-0) \* aggr RunnableEntity has implicit read access to

implementation.

Point.shortLabel

Point.shortLabel

implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

[VariableAccess](#page-325-0) \* aggr RunnableEntity has explicit read access to

[VariableAccess](#page-325-0) \* aggr RunnableEntity has explicit read access to

<span id="page-305-3"></span>canBeInvo kedConcur rently

<span id="page-305-2"></span>dataReadA ccess

<span id="page-305-0"></span>dataReceiv ePointByAr gument

<span id="page-305-1"></span>dataReceiv ePointByV alue

306 of 346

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

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

subject to variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in

subject to variability with the purpose to support the variant existence of internal triggering points in

\* aggr The aggregation of ExternalTriggeringPoint is

[VariableAccess](#page-325-0) \* aggr RunnableEntity has explicit write access to

Point.shortLabel

implementation.

Point.shortLabel

the implementation.

the implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

variationPoint.shortLabel

\* aggr The aggregation of InternalTriggeringPoint is

[VariableAccess](#page-325-0) \* aggr RunnableEntity has implicit write access to

<span id="page-306-0"></span>dataSendP

<span id="page-306-1"></span>dataWriteA ccess

externalTri ggeringPoi

internalTrig geringPoin

307 of 346

[ExternalTriggeri](#page-288-0)

[InternalTriggerin](#page-296-0)

[gPoint](#page-296-0)

[ngPoint](#page-288-0)

nt

t

oint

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

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The aggregation of ParameterAccess is subject to

\* aggr The presence of a ParameterAccess implies that a

local or within a PortPrototype.

\* aggr The runnable has a mode switch point. The

conditional existence of mode ports or the variant

**Tags:** atp.Splitkey=modeAccessPoint, variation

aggregation of ModeSwitchPoint is subject to variability with the purpose to support the

conditional existence of mode ports or the variant

\* aggr The runnable has a mode access point. The

implementation.

Point.shortLabel

implementation.

Point.shortLabel

implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

modeAcce ssPoint

modeSwitc hPoint

parameter Access

308 of 346

[ModeAccessPoi](#page-298-0)

[ModeSwitchPoi](#page-299-0)

[ParameterAcce](#page-301-1)

[nt](#page-298-0)

[nt](#page-299-0)

[ss](#page-301-1)

The aggregation of readLocalVariable is subject to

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

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

conditional existence of

implementation.

Point.shortLabel

**Table B.50: RunnableEntity**

— AUTOSAR CONFIDENTIAL —

RunnableEntity and is required during the RTE

that a RunnableEntity needs write access to a

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server

PortPrototypes or the variant existence of server

implicitInterRunnableVariable and

[VariableAccess](#page-325-0) \* aggr The presence of a readLocalVariable implies that

conditional existence of

implementation.

Point.shortLabel

Point.shortLabel

contract phase.

[VariableAccess](#page-325-0) \* aggr The presence of a writtenLocalVariable implies

<span id="page-308-2"></span>symbol CIdentifier 1 attr The symbol describing this RunnableEntity's entry

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

[ServerCallPoint](#page-309-1) \* aggr The RunnableEntity has a ServerCallPoint. The

<span id="page-308-1"></span>readLocal Variable

serverCall Point

<span id="page-308-0"></span>writtenLoc alVariable

309 of 346

*Class* **SenderReceiverInterface**

received.

<span id="page-309-2"></span>dataEleme

invalidation Policy

310 of 346

nt

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

PackageableElement, PortInterface, [Referrable](#page-303-1)

*Attribute Type Mul. Kind Note*

AtomicSwComponentType

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-107-0)

InvalidationPolic

*Class* **ServerCallPoint (abstract)**

*Class* **ServiceSwComponentType**

*Attribute Type Mul. Kind Note* – – – – –

[ototype](#page-107-0)

y

operation [ClientServerOp](#page-283-2) [eration](#page-283-2)

*Note* A sender/receiver interface declares a number of data elements to be sent and

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, AtpClassifier, AtpType,

CollectableElement, DataInterface, [Identifiable,](#page-292-0) MultilanguageReferrable,

<span id="page-309-1"></span>**Table B.51: SenderReceiverInterface**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ServerCall

ClientServerOperation of a specific RPortPrototype of the corresponding

*Note* If a RunnableEntity owns a ServerCallPoint it is entitled to invoke a particular

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, [Referrable,](#page-303-1) SwComponentType

specific purpose of the service configuration.

*Note* ServiceSwComponentType is used for configuring services for a given ECU.

*Base* [ARElement,](#page-275-2) ARObject, [AtomicSwComponentType,](#page-278-0) [AtpBlueprint,](#page-278-1) AtpBlueprintable,

**Table B.53: ServiceSwComponentType**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Base* ARObject, [AbstractAccessPoint,](#page-59-0) AtpClassifier, AtpFeature, AtpStructureElement,

timeout [TimeValue](#page-325-1) 1 attr Time in seconds before the server call times out

<span id="page-309-0"></span>**Table B.52: ServerCallPoint**

1..\* aggr The data elements of this

SenderReceiverInterface.

\* aggr InvalidationPolicy for a particular dataElement

0..1 iref The operation that is called by this runnable.

this is reported.

Instances of this class are only to be created in ECU Configuration phase for the

AtpClassifier, AtpType, CollectableElement, [Identifiable,](#page-292-0) MultilanguageReferrable,

and returns with an error message. It depends on the call type (synchronous or asynchronous) how

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

• leading and trailing white-space needs to be removed

**Tags:** xml.xsd.customType=STRING; xml.xsd.type=string

**Tags:** atp.recommendedPackage=SwAddrMethods

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, CollectableElement,

For example: in order to compare two Strings:

*Note* This represents a String in which white-space must be normalized before processing.

**Table B.54: String**

*Note* Used to assign a common addressing method, e.g. common memory section, to data

[Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

option Identifier \* attr This attribute introduces the ability to specify

or code objects. These objects could actually live in different modules or components.

0..1 attr Enumeration to specify the name pattern of the Memory Allocation Keyword.

further intended properties of the MemorySection

These properties are handled as to be selected. The intended options are mentioned in the list.

In the Memory Mapping configuration, this option

variables (inclusive those which are implementing VariableDataPrototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarDataPrototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical

semantic as the attribute value "INIT"

0..1 attr Defines the type of memory sections which can be associated with this addresssing method.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

in with the related objects shall be placed.

list is used to determine an appropriate

MemMapAddressingModeSet.

0..1 attr Specifies the expected initialization of the

mapped.

**Table B.55: SwAddrMethod**

— AUTOSAR CONFIDENTIAL —

• consecutive white-space (blank, cr, lf, tab) needs to be replaced by one blank.

*Primitive* **String**

<span id="page-310-0"></span>Types

*Class* **SwAddrMethod**

memoryAll ocationKey wordPolicy

sectionIniti alizationPo

sectionTyp

311 of 346

e

licy

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Attribute Type Mul. Kind Note*

[MemoryAllocati](#page-145-4) [onKeywordPolic](#page-145-4)

[SectionInitializat](#page-145-5) [ionPolicyType](#page-145-5)

[MemorySection](#page-146-0)

[Type](#page-146-0)

[yType](#page-145-4)

about the software component that do not fit in the

Element=false; xml.sequenceOffset=100; xml.type

Note that this is subject to variation because Chapter aggregations in the role chapter are variant within the documentation in general.

**Tags:** vh.latestBindingTime=postBuild xml.roleElement=true; xml.roleWrapper

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **SwBaseType**

*Literal Description*

file.

notAccessi-

ble

*Package* M2::MSR::AsamHdo::BaseTypes

*Enumeration* **SwCalibrationAccessEnum**

*Class* **SwComponentDocumentation**

according to ASAM FSX.

*Attribute Type Mul. Kind Note*

Documentation

*Base* ARObject

312 of 346

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::MSR::DataDictionary::DataDefProperties

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

<span id="page-311-4"></span>readOnly The element will only appear as read-only in an ASAP file.

*Note* This meta-class represents a base type used within ECU software.

*Base* [ARElement,](#page-275-2) ARObject, [AtpBlueprint,](#page-278-1) AtpBlueprintable, BaseType, Collectable

Element, [Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

<span id="page-311-2"></span>**Table B.56: SwBaseType**

*Note* Determines the access rights to a data object w.r.t. measurement and calibration.

<span id="page-311-3"></span>readWrite The element will appear in the ASAP file with both read and write access.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SoftwareComponent

<span id="page-311-0"></span>**Table B.57: SwCalibrationAccessEnum**

*Note* This class specifies the ability to write dedicated documentation to a component type

chapter Chapter \* aggr These chapters provide additional information

other chapters.

Element=false

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** atpVariation

The element will not be accessible via MCD tools, i.e. will not appear in the ASAP

<span id="page-311-1"></span>**Tags:** atp.recommendedPackage=BaseTypes

Chapter 0..1 aggr This element contains calibration instructions and

requested by CARB.

Chapter 0..1 aggr This element contains general information about

Chapter 0..1 aggr This element contains the definition of the physical

Chapter 0..1 aggr This element contains the textual description of

Chapter 0..1 aggr This element contains information regarding the

Chapter 0..1 aggr This element contains suggestions and hints for

**Table B.58: SwComponentDocumentation**

— AUTOSAR CONFIDENTIAL —

software component.

Chapter 0..1 aggr This element records the documentation

hints for a calibration engineer.

Offset=60; xml.typeElement=false

Offset=80; xml.typeElement=false

Offset=75; xml.typeElement=false

be delivered from modeling tools.

Offset=20; xml.typeElement=false

Offset=30; xml.typeElement=false

Offset=70; xml.typeElement=false

Offset=50; xml.typeElement=false

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** xml.roleElement=true; xml.sequence

**Tags:** xml.roleElement=true; xml.sequence

diagnostics issues within the component.

**Tags:** xml.roleElement=true; xml.sequence

functionality of this software component. This definition is more or less formal and is intended to

**Tags:** xml.roleElement=true; xml.sequence

the software functionality of this software

**Tags:** xml.roleElement=true; xml.sequence

software maintenance of the component.

**Tags:** xml.roleElement=true; xml.sequence

the test of the software functionality of this

**Tags:** xml.roleElement=true; xml.sequence

component. Expert should write this description.

swCalibrati onNotes

swCarbDo

swDiagnos ticsNotes

swFeature Def

swFeature Desc

swMainten anceNotes

swTestDes

313 of 346

c

c

*Class* **atpVariation SwDataDefProps** *Package* M2::MSR::DataDictionary::DataDefProperties

aggregated.

*Base* ARObject

additionalN ativeType Qualifier

314 of 346

*Note* This class is a collection of properties relevant for data objects under various aspects.

• Implementation aspects, mainly expressed by swImplPolicy,

implementationDataType and additionalNativeTypeQualifier

string.

annotation Annotation \* aggr This aggregation allows to add annotations (yellow

<span id="page-313-1"></span>baseType [SwBaseType](#page-311-1) 0..1 ref Base type associated with the containing data

object.

— AUTOSAR CONFIDENTIAL —

• Code generation policy provided by swRecordLayout

Instance MSR-DCI) has the task of implementing limitations.

SwDataDefProps covers various aspects:

unit, dataConstr, invalidValue

**Tags:** vh.latestBindingTime=codeGenerationTime

swCalprmAxisSet

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

<span id="page-313-0"></span>One could consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all objects of all classes in which SwDataDefProps is

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout and

swVariableAccessImplPolicy, swAddrMethod, swPointerTagetProps, baseType,

0..1 attr This attribute is used to declare native qualifiers of

**Tags:** xml.sequenceOffset=235

**Tags:** xml.sequenceOffset=50

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

pads ...) related to the current data object.

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

the programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to be put into one

• Access policy for the MCD system, mainly expressed by swCalibrationAccess • Semantics of the data element, mainly expressed by compuMethod and/or

rendered e.g. in documents or in a measurement

ImplementationDataType of a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly referring to a base type. Especially

• redefinition of an ImplementationDataType

SwPointerTargetProps), if it does not refer

• the data type of an array or record element within an ImplementationDataType, if it does not refer to a base type directly

• the data type of an SwServiceArg, if it does

[CompuMethod](#page-283-1) 0..1 ref Computation method associated with the

dataConstr DataConstr 0..1 ref Data constraint for this data object.

semantics of this data object.

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

0..1 attr This property describes how a number is to be

**Tags:** xml.sequenceOffset=210

via a "typedef" to another ImplementationDatatype

to a base type directly

**Tags:** xml.sequenceOffset=215

0..1 aggr Optional value to express invalidity of the actual

**Tags:** xml.sequenceOffset=255

specifying the memory section itself.

**Tags:** xml.sequenceOffset=30

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

data element.

calibrating.

[SwAddrMethod](#page-144-0) 0..1 ref Addressing method related to this data object. Via

stepSize Float 0..1 attr This attribute can be used to define a value which

— AUTOSAR CONFIDENTIAL —

• the target type of a pointer (see

not refer to a base type directly

is added to or subtracted from the value of a DataPrototype when using up/down keys while

an association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already

and calibration system.

0..1 ref This association denotes the

compuMet hod

displayFor mat

<span id="page-314-0"></span>implement ationDataT

invalidValu

swAddrMet

hod

315 of 346

e

ype

DisplayFormatS

[Implementation](#page-294-0) [DataType](#page-294-0)

ValueSpecificati

on

tring

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of

the referenced SwAddrMethod.

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

\* aggr Variables used for comparison in an MCD

0..1 aggr This specifies the properties of the axes in case of

a curve or map etc. This is mainly applicable to

**Tags:** xml.sequenceOffset=170; xml.type

be calculated from the value of another data

a host-variable for a bit variable. Only applicable

**Tags:** xml.sequenceOffset=220; xml.type

0..1 aggr Describes how the value of the data object has to

object (by the MCD system).

0..1 attr Implementation policy for this data object.

**Tags:** xml.sequenceOffset=230

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** xml.sequenceOffset=200

0..1 aggr Contains a reference to a variable which serves as

0..1 attr Specifies the read or write access by MCD tools

0..1 aggr Description of the binary representation in case of

[AlignmentType](#page-144-2) 0..1 attr The attribute describes the intended alignment of

a bit variable.

for this data object.

calibration parameters.

process.

Element=false

to bit objects.

Element=false

— AUTOSAR CONFIDENTIAL —

swAlignme

swBitRepr esentation

<span id="page-315-1"></span>swCalibrati onAccess

swCalprm AxisSet

swCompari sonVariabl

swDataDe pendency

swHostVar iable

<span id="page-315-0"></span>swImplPoli

316 of 346

cy

e

SwBitRepresent

[SwCalibrationA](#page-311-2) [ccessEnum](#page-311-2)

SwCalprmAxisS

SwVariableRefP

SwDataDepend

SwVariableRefP

[SwImplPolicyEn](#page-317-0)

ation

et

roxy

ency

roxy

[um](#page-317-0)

nt

requested quantization of data objects early on in

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present implicitly in the conversion

In the case of a development phase without a fixed conversion formula, a pre-specification can

The resolution is specified in the physical domain

method to be applied for interpolation. The keyword needs to be related to the interpolation

objects do not appear in the memory, their derivation is much more dependent on other

occur through swIntendedResolution.

according to the property "unit".

**Tags:** xml.sequenceOffset=240

routine which needs to be invoked.

objects and hence they shall have a

**Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

specify the real refresh timing.

**Tags:** xml.sequenceOffset=300

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1 aggr This element specifies the frequency in which the

object involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by the MCD system.

So this attribute can be used in an early phase to express the desired refresh timing and later on to

0..1 aggr Specifies that the containing data object is a pointer to another data object.

swDataDependency .

0..1 ref Record layout for this data object.

**Tags:** xml.sequenceOffset=250

Numerical 0..1 attr The purpose of this element is to describe the

formula).

Identifier 0..1 attr This is a keyword identifying the mathematical

swIsVirtual [Boolean](#page-282-0) 0..1 attr This element distinguishes virtual objects. Virtual

— AUTOSAR CONFIDENTIAL —

the design process.

swIntende dResolutio

swInterpol ationMetho

<span id="page-316-0"></span>swPointerT argetProps

swRecordL ayout

swRefresh Timing

317 of 346

[SwPointerTarge](#page-40-1)

SwRecordLayo

Multidimensiona

[tProps](#page-40-1)

ut

lTime

d

n

SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

unit Unit 0..1 ref Physical unit associated with the semantics of this

<span id="page-317-0"></span>**Table B.59: SwDataDefProps**

*Note* Specifies the implementation strategy with respect to consistency mechanisms of

const forced implementation such that the running software within the ECU shall not

fixed This data element is fixed. In particular this indicates, that it might also be

<span id="page-317-1"></span>queued The content of the data element is queued and the data element has 'event'

RTE Generator. This value is not applicable for parameters.

— AUTOSAR CONFIDENTIAL —

implemented e.g. as in place data, (#DEFINE).

modify it. For example implemented with the "const" modifier in C. This can be applied for parameters (not for those in NVRAM) as well as argument data

The data element is created for measurement purposes only. The data element is never read directly within the ECU software. In contrast to a "standard" data element in an unconnected provide port is, this unconnection is guaranteed for

semantics, i.e. data elements are stored in a queue and all data elements are processed in 'first in first out' order. The queuing is intended to be implemented by

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** xml.sequenceOffset=120

**Tags:** vh.latestBindingTime=preCompileTime

compuMethod is specified. If both units (this as well as via compuMethod) are specified the units

represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes CompuMethod, Unit, and BaseType.

data object. This attribute applies if no

**Tags:** xml.sequenceOffset=350

**Tags:** xml.sequenceOffset=355

0..1 ref The referenced ApplicationPrimitiveDataType

**Stereotypes:** atpVariation

xml.sequenceOffset=80

shall be compatible.

swTextPro

<span id="page-317-2"></span>swValueBl ockSize

valueAxisD ataType

ApplicationPrimi tiveDataType

*Enumeration* **SwImplPolicyEnum**

*Literal Description*

measurement

Point

318 of 346

variables.

prototypes.

*Package* M2::MSR::DataDictionary::DataDefProperties

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

measurementPoint data elements.

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

ps

standard This is applicable for all kinds of data elements. For variable data prototypes the

<span id="page-318-2"></span>**Table B.60: SwImplPolicyEnum**

*Note* This element defines a system constant which serves an input to select a particular

*Base* [ARElement,](#page-275-2) ARObject, AtpDefinition, CollectableElement, [Identifiable,](#page-292-0) Multilanguage

<span id="page-318-0"></span>**Table B.61: SwSystemconst**

*Note* This meta-class represents a specialization of the general Implementation meta-class

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcImplementation

**Tags:** atp.recommendedPackage=SwcImplementations *Base* [ARElement,](#page-275-2) ARObject, CollectableElement, [Identifiable,](#page-292-0) [Implementation,](#page-126-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

with respect to the usage in application software.

variation point. In particular a system constant serves as an operand of the binding

0..1 aggr This denotes the data defintion properties of the

**Tags:** xml.sequenceOffset=40

1 ref The internal behavior implemented by this

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Implementation.

system constant. This supports to express the limits and optionally a conversion within the internal to physical values by a compu method.

Note that the binding process can only happen if a value was assigned to to the

directive.

*Class* **SwSystemconst**

swDataDef Props

**Tags:** atp.EnumerationValue=4

function (swSyscond) in a Variation point.

**Tags:** atp.recommendedPackage=SwSystemconsts

Referrable, PackageableElement, [Referrable](#page-303-1)

*Package* M2::MSR::DataDictionary::SystemConstant

referenced system constants.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[SwDataDefProp](#page-313-0)

[s](#page-313-0)

*Class* **SwcImplementation**

<span id="page-318-1"></span>behavior [SwcInternalBeh](#page-319-0) [avior](#page-319-0)

319 of 346

'last is best' semantics applies. For parameter there is no specific implementation

memory for this implementation. The aggregation of PerInstanceMemorySize is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory objects, in

**Tags:** vh.latestBindingTime=preCompileTime

potentially important at the time of integrating (in particular: linking) the application code with the RTE. The semantics is that (if the association exists) the corresponding code has been created to fit to the vendor-mode RTE provided by this specific vendor. Attempting to integrate the code with another RTE generated in vendor mode is in

\* aggr Allows a definition of the size of the per-instance

this case PerInstanceMemory.

**Stereotypes:** atpVariation

[String](#page-310-0) 0..1 attr Identify a specific RTE vendor. This information is

general not possible.

aspects of the software-component with respect to the RTE, i.e. the RunnableEntities

SW-component.

permanent blocks.

of memory objects.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

\* aggr Defines an AUTOSAR typed memory-block that

This is typically only useful if

needs to be available for each instance of the

supportsMultipleInstantiation is set to "true" or if the component defines NVRAM access via

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support

implementations. Typically different algorithms in the implementation are requiring different number

variability in the software component's

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-319-0"></span>**Table B.62: SwcImplementation**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

and the RTEEvents they respond to.

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-107-0)

[ototype](#page-107-0)

[Behavior,](#page-66-0) MultilanguageReferrable, [Referrable](#page-303-1)

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-292-0) [Internal](#page-66-0)

perInstanc eMemoryS

requiredRT EVendor

arTypedPe rInstanceM emory

320 of 346

PerInstanceMe morySize

*Class* **SwcInternalBehavior**

ize

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using DataReceivedEvents or due to different

scheduling needs of algorithms.

\* aggr Options how to generate the ExclusiveArea

\* aggr Implement state message semantics for

Point.shortLabel

both stop and restart.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

\* aggr Implement state message semantics for

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=exclusiveAreaPolicy vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

stopping and restarting. The corresponding AtomicSwComponentType may either not support stop and restart, or support only stop, or support

establishing communication among runnables of the same component. The aggregation of implicitInterRunnableVariable is subject to

variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

1 attr This attribute controls the behavior with respect to

related APIs. When no SwcExclusiveAreaPolicy is specified for an ExclusiveArea the default values

establishing communication among runnables of the same component. The aggregation of explicitInterRunnableVariable is subject to

variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

event [RTEEvent](#page-302-0) \* aggr This is a RTEEvent specified for the particular

exclusiveA reaPolicy

<span id="page-320-0"></span>explicitInte rRunnable Variable

handleTer minationAn dRestart

<span id="page-320-1"></span>implicitInte rRunnable Variable

321 of 346

SwcExclusiveAr

[VariableDataPr](#page-107-0)

HandleTerminat ionAndRestartE

[VariableDataPr](#page-107-0)

num

[ototype](#page-107-0)

[ototype](#page-107-0)

eaPolicy

SwcInternalBehavior.

Point.shortLabel

apply.

\* aggr The includedDataTypeSet is used by a software component for its implementation.

**Tags:** atp.Splitkey=includedDataTypeSet

**Tags:** atp.Splitkey=includedModeDeclaration

InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of PortPrototypes and component local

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

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

that needs to be available for each instance of the software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

\* aggr Defines parameter(s) or characteristic value(s)

**Stereotypes:** atpSplitable

\* aggr This aggregation represents the included ModeDeclarationGroups

**Stereotypes:** atpSplitable

\* aggr The purpose of this is that within the context of a given SwComponentType some data def properties of individual instantiations can be

modified. The aggregation of

"arTypedPerInstanceMemory".

variationPoint.shortLabel

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

GroupSet

includedDa taTypeSet

includedM odeDeclar ationGroup

instantiatio nDataDefP rops

perInstanc eMemory

perInstanc eParamete

322 of 346

r

Set

IncludedDataTy

IncludedModeD eclarationGroup

InstantiationDat aDefProps

PerInstanceMe

[ParameterData](#page-107-1) [Prototype](#page-107-1)

mory

peSet

Set

port-related calls from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support

the conditional existence of ports.

Point.shortLabel

Point.shortLabel

«atpSplitable».

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

for a particular item.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=portAPIOption, variation

vh.latestBindingTime=preCompileTime

DataReceivedEvents or due to different

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

conditional existence of ServiceNeeds.

physical file in order to support that

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The SwcServiceDependency owned by an SwcInternalBehavior can be located in a different

SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the

\* aggr Defines the requirements on AUTOSAR Services

scheduling needs of algorithms.

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of PortPrototypes using

particular SwcInternalBehavior.

PortAPIOption \* aggr Options for generating the signature of

runnable [RunnableEntity](#page-304-0) \* aggr This is a RunnableEntity specified for the

portAPIOpt

serviceDep endency

323 of 346

SwcServiceDep

endency

ion

shared between SwComponentPrototypes of the same SwComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

\* aggr Defines parameter(s) or characteristic value(s)

different number of memory objects.

Point.shortLabel

implementation.

\* aggr Proxy of a variation points in the C/C++

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

[Boolean](#page-282-0) 1 attr Indicate whether the corresponding

<span id="page-323-0"></span>**Table B.63: SwcInternalBehavior**

*Note* The top level element of the System Description. The System description defines five major elements: Topology, Software, Communication, Mapping and Mapping

*Base* [ARElement,](#page-275-2) ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Collectable

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in

— AUTOSAR CONFIDENTIAL —

description specifying Communication and Topology.

**Tags:** atp.recommendedPackage=Systems

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX

Element, [Identifiable,](#page-292-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-303-1)

ContainerIPdus.

0..1 attr Version number of the Ecu Extract.

\* ref Set of Client Identifiers that are used for inter-ECU client-server communication in the System.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

software-component can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance handle).

sharedPar ameter

supportsM ultipleInsta ntiation

variationPo intProxy

clientIdDefi nitionSet

containerI PduHeade rByteOrder

ecuExtract Version

324 of 346

[ParameterData](#page-107-1) [Prototype](#page-107-1)

VariationPointPr

Constraints.

*Package* M2::AUTOSARTemplates::SystemTemplate

*Attribute Type Mul. Kind Note*

ClientIdDefinitio

RevisionLabelSt

nSet

ring

oxy

*Class* **System**

FibexElement \* ref Reference to ASAM FIBEX elements specifying

Element.

Communication and Topology.

All Fibex Elements used within a System

all FibexElements can be optional.

**Tags:** vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

address space for the routing of messages.

SW components to ECUs, mapping of data elements to signals, and mapping constraints).

In order to support OEM / Tier 1 interaction and shared development for one common System this aggregation is atpSplitable and atpVariation. The content of SystemMapping can be provided by several parties using different names for the

This element is not required when the System description is used for a network-only use-case.

the partial networking request release information vector that is defined in bytes as an index starting

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=postBuild

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

information vector (in bytes).

\* aggr Collection of J1939Clusters that share a common

vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

Point.shortLabel

SystemMapping.

Point.shortLabel

PositiveInteger 0..1 attr Length of the partial networking request release

PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of

with 0.

— AUTOSAR CONFIDENTIAL —

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of

Description shall be referenced from the System

atpVariation: In order to describe a product-line,

fibexEleme

j1939Shar edAddress Cluster

pncVector Length

pncVector Offset

325 of 346

J1939SharedAd dressCluster

nt

containing all software components in the System in a hierarchical structure. This element is not required when the System description is used for

atpVariation: The RootSwCompositionPrototype

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

while defining the System. The System documentation can be composed of several

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

0..1 aggr Aggregation of the root software composition,

a network-only use-case.

can vary.

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=-10

1 attr Version number of the System Description.

Chapter \* aggr Possibility to provide additional documentation

chapters.

**Table B.64: System**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

*Note* This primitive type is taken for expressing time values. The numerical value is

**Tags:** xml.xsd.customType=TIME-VALUE; xml.xsd.type=double

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Data

*Note* The presence of a VariableAccess implies that a RunnableEntity needs access to a

The kind of access is specified by the role in which the class is used. *Base* ARObject, [AbstractAccessPoint,](#page-59-0) AtpClassifier, AtpFeature, AtpStructureElement,

— AUTOSAR CONFIDENTIAL —

1 aggr This denotes the accessed variable.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

<span id="page-325-0"></span>**Table B.65: TimeValue**

supposed to be interpreted in the physical unit second.

rootSoftwa reComposi

systemDoc umentation

systemVer sion

RootSwCompos itionPrototype

RevisionLabelSt

ring

<span id="page-325-1"></span>Types

*Class* **VariableAccess**

accessedV ariable

326 of 346

Elements

VariableDataPrototype.

*Attribute Type Mul. Kind Note*

[AutosarVariable](#page-280-0)

[Ref](#page-280-0)

*Primitive* **TimeValue**

tion

the corresponding communication. For example, it possible to express whether the communication is intended to cross the boundary of an ECU or whether it is intended not to cross the boundary of

0..1 attr This attribute allows for constraining the scope of

\* iref Reference to the Modes that disable the Event.

**Tags:** atp.Splitkey=contextPort, contextMode DeclarationGroupPrototype, targetMode

**Stereotypes:** atpSplitable

1 aggr This denotes the accessed variable.

a single partition.

0..1 attr This attribute allows for constraining the scope of

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the corresponding communication. For example, it possible to express whether the communication is intended to cross the boundary of an ECU or whether it is intended not to cross the boundary of

Declaration

[RunnableEntity](#page-304-0) 0..1 ref RunnableEntity starts when the corresponding RTEEvent occurs.

**Table B.67: RTEEvent**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Data

*Note* The presence of a VariableAccess implies that a RunnableEntity needs access to a

The kind of access is specified by the role in which the class is used. *Base* ARObject, [AbstractAccessPoint,](#page-59-0) AtpClassifier, AtpFeature, AtpStructureElement,

**Table B.68: VariableAccess**

— AUTOSAR CONFIDENTIAL —

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

a single partition.

**Table B.66: VariableAccess**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTE

*Base* ARObject, AbstractEvent, AtpClassifier, AtpFeature, AtpStructureElement,

[Identifiable,](#page-292-0) MultilanguageReferrable, [Referrable](#page-303-1)

scope VariableAccess

ScopeEnum

*Class* **RTEEvent (abstract)**

Events

[n](#page-45-1)

*Class* **VariableAccess**

Elements

VariableDataPrototype.

*Attribute Type Mul. Kind Note*

[AutosarVariable](#page-280-0)

ScopeEnum

[Ref](#page-280-0)

scope VariableAccess

disabledM ode

startOnEve

accessedV ariable

327 of 346

nt

*Note* Abstract base class for all RTE-related events

*Attribute Type Mul. Kind Note*

[ModeDeclaratio](#page-45-1)

This chapter describes the mapping of the ECU Configuration parameters (M1 model)

The relationships between BSWMDT and ECU Configuration are described in order to

• How shall a supplier use the information in a System Description in order to fulfill

• How is a tool vendor supposed to generate an ECU Configuration Description out of an ECU Extract of System Description and BSWMDs delivered for an ECU?

**Mapping Rule:** Textual description on how to transform between M2 and BSW do-

• local: no mapping needed since parameter local to BSW

• partial: some data can be automatically mapped but not all

NvMBlockDescriptor EcucParamConfContainerDef

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-327-0"></span>**C Upstream Mapping**

onto the meta-classes and attributes of the BSWMDT.

the needs defined by the systems engineer?

Please note that the tables contain the following columns:

**BSW Description:** Description from the configuration document

**M2 Description:** Description from the upstream template definition

**M2 Parameter:** Name of the upstream template parameter

• full: all data can be automatically mapped

**BSW Parameter BSW Type**

**BSW Context:** Reference to parameter container

**BSW Parameter:** Name of the BSW parameter

<span id="page-327-1"></span>**C.1 Introduction**

answer typical questions like:

**BSW Module:** Name of BSW module

**M2 Template:** The upstream templates

**BSW Type:** Type of parameter

mains

**Mapping Type:**

<span id="page-327-2"></span>**C.2 NvM**

**BSW Module BSW Context**

NvM NvM

**BSW Description**

328 of 346

Container for a management structure to configure the composition of a given NVRAM Block Management Type. Its multiplicity describes the number of configured NVRAM blocks, one block is required to be configured. The NVRAM block descriptors are condensed in the NVRAM block de-

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_NvM\_00002

Requires the priority of writing this block in case of concurrent requests to write other blocks.

Defines whether or not the associated RAM Block shall be implicitly stored in case of ECU failure (e.g. loss of power) by the basic software. If the attribute storeEmergency is set to true the

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_NvM\_00016

NvMBlockManagementType EcucEnumerationParamDef

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Specifies the abstract needs on the configuration of a single NVRAM Block.

In case the owner of the NvBlockNeeds is a BSW module then the NvMBlock Descriptor.shortName = {capitalizedMip}\_{ServiceDependency.symbolicName

**BSW Parameter BSW Type**

Defines the job priority for a NVRAM block (0 = Immediate priority).

associated RAM Block shall be configured to have immediate priority.

It is the integrators job to secure the value-monotonic assignment of writing Priority to NvMBlockJobPriority. This means that the lowest assigned value of writingPriority=MEDIUM shall be greater than highest assigned value of writingPriority=HIGH etc.If NvBlockNeeds.storeEmergency is set to True then NvM

If NvBlockNeeds.storeEmergency is set to False then the value of NvMBlockJob

CommonStructure::ServiceNeeds::NvBlockNeeds.writingPriority, CommonStructure::ServiceNeeds::NvBlockNeeds.storeEmergency

Priority depends on the value of NvBlockNeeds.writingPriority.

**BSW Parameter BSW Type**

Defines the block management type for the NVRAM block.[NVM137]

Reliability against data loss on the non-volatile medium.

NvMBlockJobPriority EcucIntegerParamDef

CommonStructure::ServiceNeeds::NvBlockNeeds

**BSW Module BSW Context**

**NvBlockNeeds.writingPriority**:

**NvBlockNeeds.storeEmergency**:

NvM NvM/NvMBlockDescriptor

BlockJobPriority shall be 0 (Immediate priority).

NvM NvM/NvMBlockDescriptor

**BSW Module BSW Context**

**BSW Description**

**M2 Parameter**

329 of 346

**Template Description**

scriptor table.

**M2 Parameter**

Props.symbol}.

**BSW Description**

**M2 Parameter**

**Template Description**

**Template Description**

AUTOSAR CP Release 4.3.1

full

CommonStructure::ServiceNeeds::NvBlockNeeds.reliability

ManagementType = NVM\_BLOCK\_NATIVE.

NvM NvM/NvMBlockDescriptor

true: if auto validation mechanism is used,

**BSW Module BSW Context**

true: if compare mechanism is used,

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

NvM NvM/NvMBlockDescriptor

**BSW Module BSW Context**

K\_REDUNDANT. [constr\_1095] applies.

**BSW Description**

false: otherwise **Template Description**

**M2 Parameter**

**BSW Description**

false: otherwise **Template Description**

**M2 Parameter**

330 of 346

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_NvM\_00009

if (reliability == errorDetection | noProtection) && nDataSets==0 then NvmBlock

if reliability == errorCorrection then NvmBlockManagementType = NVM\_BLOC

**BSW Parameter BSW Type**

NvMBlockUseAutoValidation EcucBooleanParamDef

Defines whether the RAM Block shall be auto validated during shutdown phase.

If set to true the RAM Block shall be auto validated during shutdown phase.

**BSW Parameter BSW Type**

which was calculated during the last successful read or write job.

CommonStructure::ServiceNeeds::NvBlockNeeds.useAutoValidationAtShutDown

1:1 mapping full

NvMBlockUseCRCCompMechanism EcucBooleanParamDef

CommonStructure::ServiceNeeds::NvBlockNeeds.useCRCCompMechanism

**BSW Parameter BSW Type**

1:1 mapping full

**Mapping Rule Mapping Type**

Defines whether the CRC of the RAM Block shall be compared during a write job with the CRC

If set to true the CRC of the RAM Block shall be compared during a write job with the CRC which was calculated during the last successful read or write job in order to skip unnecessary NVRAM writings.

**Mapping Rule Mapping Type**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Mapping Status Mapping ID** valid up\_NvM\_00019

**Mapping Status Mapping ID** valid up\_NvM\_00018

AUTOSAR CP Release 4.3.1

NvMBlockUseCrc EcucBooleanParamDef

reliability == errorCorrection | errorDetection means that NvmBlockUseCrc shall bet set to true, else NvmBlockUseCrc = false full

**BSW Parameter BSW Type**

Defines if NvMSetRamBlockStatusApi shall be used for this block or not.

false: calling of NvMSetRamBlockStatus for this RAM block shall be ignored.

CommonStructure::ServiceNeeds::NvBlockNeeds.ramBlockStatusControl

**BSW Parameter BSW Type**

NvMBlockWriteProt EcucBooleanParamDef

This attribute defines how the management of the RAM Block status is controlled.

If the value of NvBlockNeeds.ramBlockStatusControl is set to RamBlockStatus

If the value of NvBlockNeeds.ramBlockStatusControl is set to RamBlockStatus

NvMBlockUseSetRamBlockStatus EcucBooleanParamDef

Defines CRC usage for the NVRAM block, i.e. memory space for CRC is reserved in RAM and NV

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_NvM\_00003

Note: If NvMSetRamBlockStatusApi is disabled this configuration parameter shall be ignored.

true: calling of NvMSetRamBlockStatus for this RAM block shall set the status of the RAM

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_NvM\_00017

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**BSW Description**

**Template Description**

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

ControlEnum.api the parameter shall be set to true.

ControlEnum.nvRamManager it shall be set to false.

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

Defines an initial write protection of the NV block

true: Initial block write protection is enabled. false: Initial block write protection is disabled.

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

331 of 346

block.

true: CRC will be used for this NVRAM block. false: CRC will not be used for this NVRAM block.

Reliability against data loss on the non-volatile medium.

CommonStructure::ServiceNeeds::NvBlockNeeds.reliability

memory.

AUTOSAR CP Release 4.3.1

True: data of this NVRAM Block are write protected for normal operation (but protection can be

**Mapping Rule Mapping Type**

Defines CRC (re)calculation for the permanent RAM block or NVRAM blocks which are configured

**Mapping Rule Mapping Type**

Defines the number of multiple NV blocks in a contiguous area according to the given block

1-255 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_DATASET. The

1 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_NATIVE

2 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_REDUNDANT

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Mapping Status Mapping ID** valid up\_NvM\_00007

1:1 mapping full

**Mapping Status Mapping ID** valid up\_NvM\_00005

1:1 mapping full

NvMCalcRamBlockCrc EcucBooleanParamDef

disabled)

false: no restriction **M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

management type.

**Template Description NvBlockNeeds.nDataSets**:

**NvBlockNeeds.reliability**:

**M2 Parameter**

332 of 346

**BSW Module BSW Context**

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

actual range is limited according to SWS\_NvM\_00444.

This is the total number of ROM Blocks and RAM Blocks.

Reliability against data loss on the non-volatile medium.

NvM NvM/NvMBlockDescriptor

to use explicit synchronization mechanism.

CommonStructure::ServiceNeeds::NvBlockNeeds.readonly

**BSW Parameter BSW Type**

Defines if CRC (re)calculation for the permanent RAM Block is required.

CommonStructure::ServiceNeeds::NvBlockNeeds.calcRamBlockCrc

**BSW Parameter BSW Type**

Number of data sets to be provided by the NVRAM manager for this block.

NvMNvBlockNum EcucIntegerParamDef

true: CRC will be (re)calculated for this permanent RAM block. false: CRC will not be (re)calculated for this permanent RAM block.

CommonStructure::ServiceNeeds::NvBlockNeeds.nDataSets,CommonStructure::ServiceNeeds::

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_NvM\_00011

Defines whether a NVRAM block shall be treated resistant to configuration changes or not. If there is no default data available at configuration time then the application shall be responsible for providing the default initialization data. In this case the application has to use NvM\_GetErrorStatus()to be able

Defines whether an NVRAM Block shall be treated resistant to configuration changes (true) or not (false). For details how to handle initialization in the latter case, please refer to the NVRAM specifi-

**Mapping Rule Mapping Type**

Defines the number of multiple ROM blocks in a contiguous area according to the given block

0-254 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_DATASET. The

0-1 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_REDUNDANT

Number of ROM Blocks to be provided by the NVRAM manager for this block. Please note that these

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0-1 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_NATIVE

**Mapping Status Mapping ID** valid up\_NvM\_00006

1:1 Mapping full

if (nDataSets == 0 && reliability ==noProtection | errorDetection) then NvMNv

if (nDataSets >0 && reliability ==noProtection | errorDetection) then NvMNv

**BSW Parameter BSW Type**

CommonStructure::ServiceNeeds::NvBlockNeeds.resistantToChangedSw

**BSW Parameter BSW Type**

NvMRomBlockNum EcucIntegerParamDef

to distinguish between first initialization and corrupted data.

true: NVRAM block is resistant to changed software. false: NVRAM block is not resistant to changed software.

NvMResistantToChangedSw EcucBooleanParamDef

NvBlockNeeds.reliability

BlockNum = nDataSets.

**BSW Description**

**Template Description**

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

actual range is limited according to SWS\_NvM\_00444.

multiple ROM Blocks are given in a contiguous area.

CommonStructure::ServiceNeeds::NvBlockNeeds.nRomBlocks

cation.

**M2 Parameter**

**BSW Description**

management type.

**Template Description**

**M2 Parameter**

333 of 346

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

BlockNum = 1.

AUTOSAR CP Release 4.3.1

**Mapping Rule Mapping Type**

Defines whether a NVRAM block shall be processed during NvM\_ReadAll or not. This configuration parameter has only influence on those NVRAM blocks which are configured to have a permanent

Defines whether the associated RAM Block shall be implicitly restored during startup by the basic

**Mapping Rule Mapping Type**

Defines whether a NVRAM block shall be processed during NvM\_WriteAll or not. This configuration parameter has only influence on those NVRAM blocks which are configured to have a permanent

Defines whether or not the associated RAM Block shall be implicitly stored during shutdown by the

**Mapping Rule Mapping Type**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Mapping Status Mapping ID** valid up\_NvM\_00014

1:1 Mapping full

NvMStaticBlockIDCheck EcucBooleanParamDef

**Mapping Status Mapping ID** valid up\_NvM\_00013

1:1 Mapping full

NvMSelectBlockForWriteAll EcucBooleanParamDef

RAM block or which are configured to use explicit synchronization mechanism.

**Mapping Status Mapping ID** valid up\_NvM\_00008

1:1 mapping full

NvMSelectBlockForReadAll EcucBooleanParamDef

RAM block or which are configured to use explicit synchronization mechanism.

**BSW Parameter BSW Type**

**BSW Module BSW Context**

**BSW Description**

**Template Description**

**BSW Module BSW Context**

**BSW Description**

**Template Description**

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

basic software. **M2 Parameter**

334 of 346

NvM NvM/NvMBlockDescriptor

true: NVRAM block shall be processed by NvM\_WriteAll false: NVRAM block shall not be processed by NvM\_WriteAll

software. **M2 Parameter**

NvM NvM/NvMBlockDescriptor

true: NVRAM block shall be processed by NvM\_ReadAll false: NVRAM block shall not be processed by NvM\_ReadAll

CommonStructure::ServiceNeeds::NvBlockNeeds.restoreAtStart

**BSW Parameter BSW Type**

CommonStructure::ServiceNeeds::NvBlockNeeds.storeAtShutdown

**BSW Parameter BSW Type**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

**Template Description**

false: No such restriction.

**M2 Parameter**

**BSW Description**

**Template Description**

**M2 Parameter**

335 of 346

Defines write protection after first write:

**BSW Module BSW Context**

Defines if Write Verification is enabled.

false: Write verification is disabled. true: Write Verification is enabled.

NvM NvM/NvMBlockDescriptor

Defines if the Static Block ID check is enabled.

Defines if the Static Block Id check shall be enabled.

CommonStructure::ServiceNeeds::NvBlockNeeds.checkStaticBlockId

**BSW Parameter BSW Type**

**Mapping Rule Mapping Type**

Defines write protection after first write. The NVRAM manager sets the write protection bit either after the NV block was written the first time or if the block was already written and it is detected as

true: This block is prevented from being changed/erased or being replaced with the default ROM

**Mapping Rule Mapping Type**

**Mapping Rule Mapping Type**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Mapping Status Mapping ID** valid up\_NvM\_00015

1:1 mapping full

NvMWriteVerification EcucBooleanParamDef

**Mapping Status Mapping ID** valid up\_NvM\_00012

1:1 mapping full

NvMWriteBlockOnce EcucBooleanParamDef

false: Static Block ID check is disabled. true: Static Block ID check is enabled.

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

valid and consistent during a read for it. [NVM276].

true: Defines write protection after first write is enabled.

false: Defines write protection after first write is disabled.

data after first initialization by the software-component.

CommonStructure::ServiceNeeds::NvBlockNeeds.writeOnlyOnce

**BSW Parameter BSW Type**

Defines if Write Verification shall be enabled for this NVRAM Block.

CommonStructure::ServiceNeeds::NvBlockNeeds.writeVerification

1:1 mapping full

WdgM WdgM/WdgMConfigSet/WdgMMode/WdgMLocalStatusParams

WdgMFailedAliveSupervisionRefCycleTol EcucIntegerParamDef

CommonStructure::ServiceNeeds::SupervisedEntityNeeds.toleratedFailedCycles

**BSW Parameter BSW Type**

CommonStructure::ServiceNeeds::SupervisedEntityNeeds

WdgM WdgM/WdgMGeneral/WdgMSupervisedEntity **BSW Parameter BSW Type**

1:1 full

**BSW Parameter BSW Type**

<span id="page-335-0"></span>**C.3 WdgM**

**BSW Description**

more details).

ECU configuration. **M2 Parameter**

**BSW Description**

vised Entity. **M2 Parameter**

336 of 346

**Template Description**

**Template Description**

**BSW Module BSW Context**

supervisions for this Supervised Entity.

**BSW Module BSW Context**

WdgM WdgM/WdgMGeneral

supervised by the Watchdog Manager.

dency.symbolicNameProps.symbol}.

**BSW Module BSW Context**

**Mapping Status Mapping ID** valid up\_NvM\_00010

This parameter shall contain the acceptable amount of reference cycles with incorrect/failed alive

Number of consecutive failed alive cycles for this SupervisedEntity which shall be tolerated until the supervision status of the SupervisedEntity is set to WDGM\_ALIVE\_EXPIRED (see SWS WdgM for

Note that this value has to be recalculated with respect to the WdgM's own cycle time for

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_WdgM\_00001

WdgMSupervisedEntity EcucParamConfContainerDef

This container collects all common (mode-independent) parameters of a Supervised Entity to be

Specifies the abstract needs on the configuration of the Watchdog Manager for one specific Super-

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_WdgM\_00002

WdgMCheckpoint EcucParamConfContainerDef

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

In case the owner of the SupervisedEntityNeeds is a BSW module then the WdgMSupervisedEntity.shortName = {capitalizedMip}\_{ServiceDepen-

AUTOSAR CP Release 4.3.1

This container collects all Checkpoints of this Supervised Entity. Each Supervised Entity has at least

Specifies the abstract needs on the configuration of the Watchdog Manager to support a Checkpoint

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_WdgM\_00003

Function name to request to application to freeze the current state of an IOControl.

This is supposed to represent a reference to a BswServiceDependency. the latter is not derived from Referrable and therefore this detour needs to be implemented to still let BswServiceDependency

This attribute determines, if the referenced port supports temporary freezing of I/O value.

DiagnosticExtract::ServiceMapping::DiagnosticServiceSwMapping.mappedBswServiceDepen-

**Mapping Status Mapping ID** valid up\_Dcm\_00004

CommonStructure::ServiceNeeds::DiagnosticIoControlNeeds.freezeCurrentStateSupported **Mapping Rule Mapping Type**

It could be possible to get the FNC name via BswServiceDependency full

Dcm Dcm/DcmConfigSet/DcmDsp/DcmDspData/DcmDspDataUsePort

USE\_DATA\_ASYNCH\_FNC EcucEnumerationLiteralDef

The DCM will access the Data using the functions that are defined in parameters of type Ecuc-FunctionNameDef (but without DcmDspDataReadDataLengthFnc) in the DcmDspData container.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**BSW Parameter BSW Type**

DCM\_E\_PENDING return is allowed. OpStatus is existing as IN parameter.

CommonStructure::ServiceNeeds::SupervisedEntityCheckpointNeeds

Dcm Dcm/DcmConfigSet/DcmDsp/DcmDspData **BSW Parameter BSW Type**

This parameter is related to the interface Xxx\_FreezeCurrentState.

**DiagnosticServiceSwMapping.mappedBswServiceDependency**:

**DiagnosticIoControlNeeds.freezeCurrentStateSupported**:

In case the owner of the SupervisedEntityCheckpointNeeds is a BSW module then the WdgMCheckpoint.shortName = {capitalizedMip}\_{ServiceDepen-

DcmDspDataFreezeCurrentStateFnc EcucFunctionNameDef

**BSW Description**

one Checkpoint. **Template Description**

**M2 Parameter**

<span id="page-336-0"></span>**C.4 Dcm**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

337 of 346

dency,

for a Supervised Entity.

dency.symbolicNameProps.symbol}.

**BSW Module BSW Context**

(FreezeCurrentState-function).

become the target of a reference.

**BSW Module BSW Context**

AUTOSAR CP Release 4.3.1

The software-component processes the request in background but still the Dcm has to issue the call

CommonStructure::ServiceNeeds::DiagnosticProcessingStyleEnum.processingStyleAsynchronous **Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_Dcm\_00250

Dcm Dcm/DcmConfigSet/DcmDsp/DcmDspData/DcmDspDataUsePort

USE\_DATA\_ASYNCH\_FNC\_ERROR EcucEnumerationLiteralDef

The DCM will access the Data using the functions that are defined in parameters of type Ecuc-FunctionNameDef (but without DcmDspDataReadDataLengthFnc) in the DcmDspData container. DCM\_E\_PENDING return is allowed. OpStatus is existing as IN parameter. The parameter Error-Code can be returned to allow the application to trigger a negative response during the operation.

The software-component processes the request in background but still the Dcm has to issue the call

CommonStructure::ServiceNeeds::DiagnosticProcessingStyleEnum.processingStyleAsynchronous

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_Dcm\_00086

Dcm Dcm/DcmConfigSet/DcmDsp/DcmDspData/DcmDspDataUsePort

USE\_DATA\_SYNCH\_FNC EcucEnumerationLiteralDef

The DCM will access the Data using the functions that are defined in parameters of type Ecuc-FunctionNameDef (but without DcmDspDataReadDataLengthFnc) in the DcmDspData container. DCM\_E\_PENDING return value is not allowed and OpStatus parameter is not existing in the proto-

CommonStructure::ServiceNeeds::DiagnosticProcessingStyleEnum.processingStyleSynchronous **Mapping Rule Mapping Type**

**Mapping Status Mapping ID**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**BSW Parameter BSW Type**

The software-component is supposed to react synchronously on the request.

DiagnosticServiceSwMapping is having a BswServiceDependency and ServiceNeeds::DiagnosticProcessingStyleEnum is equal to processingStyleSyn-

**BSW Parameter BSW Type**

again to eventually obtain the result of the request or handle error code.

DiagnosticServiceSwMapping is having a BswServiceDependency and ServiceNeeds::DiagnosticProcessingStyleEnum is equal to processingStyleAsyn-

DiagnosticServiceSwMapping is having a BswServiceDependency and ServiceNeeds::DiagnosticProcessingStyleEnum is equal to processingStyleAsyn-

**Template Description**

**BSW Module BSW Context**

**M2 Parameter**

chronous

**BSW Description**

**Template Description**

**M2 Parameter**

chronousWithError

**BSW Description**

**Template Description**

**M2 Parameter**

chronous

338 of 346

type.

**BSW Module BSW Context**

WithError

again to eventually obtain the result of the request.

AUTOSAR CP Release 4.3.1

full

full

valid up\_Dcm\_00089

DemEventParameter EcucParamConfContainerDef

Specifies the abstract needs on the configuration of the Diagnostic Event Manager for one diagnostic event. Its shortName can be regarded as a symbol identifying the diagnostic event from the

In case the diagnostic event specifies a production error, the shortName shall be the name of

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_Dem\_00002

DemReportBehavior EcucEnumerationParamDef

Indicates the reporting behavior of the BSW Module (DemEventKind == DEM\_EVENT\_KIND\_BSW)

This switch indicates whether or not the BSW module is allowed to report the related Events before

**Mapping Rule Mapping Type**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Mapping Status Mapping ID** valid up\_Dem\_00003

1:1 mapping full

Dem Dem/DemConfigSet/DemEventParameter/DemReportBehavior

REPORT\_AFTER\_INIT EcucEnumerationLiteralDef

In case the owner of the DiagnosticEventNeeds is a BSW module then the Dem EventParameter.shortName = {capitalizedMip}\_{ServiceDependency.symbolic

**BSW Parameter BSW Type**

This container contains the configuration (parameters) for events.

viewpoint of the component or module which owns this element.

CommonStructure::ServiceNeeds::DiagnosticEventNeeds

Dem Dem/DemConfigSet/DemEventParameter

in order to determine the size of the reporting queue.

**BSW Parameter BSW Type**

If the parameter is not defined it means REPORT\_BEFORE\_INIT.

CommonStructure::ServiceNeeds::DiagnosticEventNeeds.reportBehavior

**BSW Parameter BSW Type**

<span id="page-338-0"></span>**C.5 Dem**

**BSW Description**

**Template Description**

the production error. **M2 Parameter**

NameProps.symbol}.

**BSW Description**

**Template Description**

Dem\_Init(). **M2 Parameter**

**BSW Module BSW Context**

**BSW Module BSW Context**

**BSW Description**

339 of 346

**BSW Module BSW Context** Dem Dem/DemConfigSet AUTOSAR CP Release 4.3.1

Indicates that the Event will not be reported before Dem\_Init().

CommonStructure::ServiceNeeds::ReportBehaviorEnum.reportAfterInit

**BSW Parameter BSW Type**

CommonStructure::ServiceNeeds::ReportBehaviorEnum.reportBeforeInit

**BSW Parameter BSW Type**

It is related to a specific event, a FID, and an IUMPR group.

This meta-class represents the ability to model a IUMPR groups.

CommonStructure::ServiceNeeds::ObdRatioServiceNeeds, DiagnosticExtract::Dem::DiagnosticEvent::DiagnosticIumprGroup

For the DiagnosticIumprGroup the mapping rule is 1:1

Indicates that the Event may be reported before Dem\_Init().

This allows reporting related events before initialization

**Mapping Rule Mapping Type**

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_Dem\_00004

DemRatio EcucParamConfContainerDef

This container contains the OBD-specific in-use-monitor performance ratio configuration.

relation to a particular "ratio monitoring" which is supported by this component or module.

Specifies the abstract needs of a component or module on the configuration of OBD Services in

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_Dem\_00001

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

In case the owner of the ObdRatioServiceNeeds is a BSW module then the DemRatio.shortName = {capitalizedMip}\_{ServiceDependency.symbolicName

**Mapping Status Mapping ID** valid up\_Dem\_00005

Dem Dem/DemConfigSet/DemEventParameter/DemReportBehavior

REPORT\_BEFORE\_INIT EcucEnumerationLiteralDef

This allows reporting related events after initialization

**Template Description**

**BSW Module BSW Context**

**BSW Module BSW Context** Dem Dem/DemGeneral

**M2 Parameter**

**BSW Description**

**M2 Parameter**

**BSW Description**

**Template Description ObdRatioServiceNeeds**:

**DiagnosticIumprGroup**:

**M2 Parameter**

Props.symbol}.

340 of 346

**Template Description**

AUTOSAR CP Release 4.3.1

full

full

<span id="page-340-0"></span>**C.6 FiM**

**BSW Description**

**M2 Parameter**

Props.symbol}.

<span id="page-340-1"></span>**C.7 ComM**

**BSW Description**

**M2 Parameter**

Props.symbol}.

<span id="page-340-2"></span>**C.8 StbM**

341 of 346

**Template Description**

**Template Description FunctionInhibitionNeeds**:

**DiagnosticFunctionIdentifier**:

**BSW Module BSW Context**

**BSW Module BSW Context**

StbM StbM

ComM ComM/ComMConfigSet

designated to request Communication modes.

CommonStructure::ServiceNeeds::ComMgrUserNeeds

**BSW Module BSW Context** FiM FiM/FiMConfigSet

**BSW Parameter BSW Type**

This meta-class represents a diagnostic function identifier (a.k.a. FID).

**BSW Parameter BSW Type**

In case the owner of the FunctionInhibitionNeeds is a BSW module then the FiMFID.shortName= {capitalizedMip}\_{ServiceDependency.symbolicName

CommonStructure::ServiceNeeds::FunctionInhibitionNeeds

DiagnosticExtract::Fim::DiagnosticFunctionIdentifier

This container includes symbolic names of all FIDs.

FiMFID EcucParamConfContainerDef

Specifies the abstract needs on the configuration of the Function Inhibition Manager for one Function Identifier (FID). This class currently contains no attributes. Its name can be regarded as a symbol identifying the FID from the viewpoint of the component or module which owns this class.

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_FiM\_00001

ComMUser EcucParamConfContainerDef

This container contains a list of identifiers that are needed to refer to a user in the system which is

Specifies the abstract needs on the configuration of the Communication Manager for one "user".

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_ComM\_00003

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

In case the owner of the ComMgrUserNeeds is a BSW module then the ComMUser.shortName = {capitalizedMip}\_{ServiceDependency.symbolicName

**BSW Parameter BSW Type**

AUTOSAR CP Release 4.3.1

full

StbMSynchronizedTimeBase EcucParamConfContainerDef

Synchronized time.base collects the information about a specific time-base provider within the sys-

**Mapping Rule Mapping Type**

**Mapping Status Mapping ID** valid up\_StbM\_00001

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

- the configured Ecu is connected to as master if the Ecu is not in the role of a

**BSW Description**

**M2 Parameter**

**Template Description**

This represents the ability to define a global time domain.

an instance of StbMSynchronizedTimeBase shall be created.

SystemTemplate::GlobalTime::GlobalTimeDomain

- the configured Ecu is connected to as slave or

GlobalTimeGateway for this GlobalTimeDomain

For each GlobalTimeDomain where

tem.

342 of 346

AUTOSAR CP Release 4.3.1

<span id="page-342-0"></span>**D Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[1\]](#page-9-0).

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in Table [D.1](#page-342-1) consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

[ARPackage](#page-275-1).[arPackage](#page-275-3) shortName, variationPoint.shortLabel [ARPackage](#page-275-1).[element](#page-275-4) shortName, variationPoint.shortLabel

[BswInternalBehavior](#page-67-0).[arTypedPerInstanceMemory](#page-68-2) shortName, variationPoint.shortLabel [BswInternalBehavior](#page-67-0).[bswPerInstanceMemoryPolicy](#page-68-3) shortName, variationPoint.shortLabel [BswInternalBehavior](#page-67-0).[clientPolicy](#page-68-4) clientPolicy, variationPoint.shortLa-

[BswInternalBehavior](#page-67-0).[distinguishedPartition](#page-68-5) shortName, variationPoint.ShortLabel [BswInternalBehavior](#page-67-0).[entity](#page-68-0) shortName, variationPoint.shortLabel [BswInternalBehavior](#page-67-0).[event](#page-68-1) shortName, variationPoint.shortLabel [BswInternalBehavior](#page-67-0).[exclusiveAreaPolicy](#page-69-1) exclusiveAreaPolicy, variationPoint.

[BswInternalBehavior](#page-67-0).[internalTriggeringPoint](#page-69-3) shortName, variationPoint.shortLabel [BswInternalBehavior](#page-67-0).[internalTriggeringPointPolicy](#page-69-4) internalTriggeringPointPolicy, varia-

[BswInternalBehavior](#page-67-0).[modeReceiverPolicy](#page-69-5) modeReceiverPolicy, variationPoint.

[BswInternalBehavior](#page-67-0).[parameterPolicy](#page-69-6) parameterPolicy, variatioPoint.short-

[BswInternalBehavior](#page-67-0).[receptionPolicy](#page-70-1) receptionPolicy, variationPoint.short-

[BswInternalBehavior](#page-67-0).[releasedTriggerPolicy](#page-70-2) releasedTriggerPolicy, variationPoint.

[BswInternalBehavior](#page-67-0).[schedulerNamePrefix](#page-70-3) schedulerNamePrefix, variationPoint.

[BswInternalBehavior](#page-67-0).[sendPolicy](#page-70-4) sendPolicy, variationPoint.shortLabel [BswInternalBehavior](#page-67-0).[serviceDependency](#page-71-2) serviceDependency, variationPoint.

[BswInternalBehavior](#page-67-0).[triggerDirectImplementation](#page-71-3) triggerDirectImplementation, varia-

[BswModuleDescription](#page-29-2).[bswModuleDependency](#page-29-3) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[bswModuleDocumentation](#page-29-4) bswModuleDocumentation, variation-

[BswModuleDescription](#page-29-2).[expectedEntry](#page-30-2) expectedEntry, variationPoint.shortLa-

— AUTOSAR CONFIDENTIAL —

[BswModuleDescription](#page-29-2).[implementedEntry](#page-30-1) implementedEntry, variationPoint.

[BswInternalBehavior](#page-67-0).[variationPointProxy](#page-71-4) shortName [BswModuleDependency](#page-49-0).[serviceItem](#page-49-2) shortName

343 of 346

[BswInternalBehavior](#page-67-0).[modeSenderPolicy](#page-69-0) modeSenderPolicy, variationPoint.

[BswInternalBehavior](#page-67-0).[perInstanceParameter](#page-70-0) atp.Splitkey shortName, variation-

bel

shortLabel

shortLabel

shortLabel

Point.shortLabel

Label

Label

shortLabel

ShortLabel

shortLabel

tionPoint.shortLabel

Point.shortLabel

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

bel

shortLabel

tionPoint.shortPoint

and the applicable value of the tagged value atp.Splitkey.

<span id="page-342-1"></span>**Name of splitable element Splitkey**

[ARPackage](#page-275-1).[referenceBase](#page-276-2) shortLabel [BswEvent](#page-90-0).[disabledInMode](#page-91-6) disabledInMode

[BswInternalBehavior](#page-67-0).[includedDataTypeSet](#page-69-2) includedDataTypeSet

[BswModuleDescription](#page-29-2).[internalBehavior](#page-30-3) shortName

[Implementation](#page-126-0).[mcSupport](#page-126-8) mcSupport [Implementation](#page-126-0).[resourceConsumption](#page-127-5) shortName [ImplementationDataType](#page-294-0).[symbolProps](#page-295-1) shortName

[McFunction](#page-183-0).[subFunction](#page-184-4) subFunction [McFunctionDataRefSet](#page-185-2).[flatMapEntry](#page-185-3) flatMapEntry [McFunctionDataRefSet](#page-185-2).[mcDataInstance](#page-185-4) mcDataInstance

[McSupportData](#page-170-1).[rptSupportData](#page-170-5) rptSupportData

344 of 346

[InternalBehavior](#page-66-0).[constantValueMapping](#page-66-2) constantValueMapping [InternalBehavior](#page-66-0).[dataTypeMapping](#page-66-3) dataTypeMapping

[McFunction](#page-183-0).[defCalprmSet](#page-183-1) variationPoint.shortLabel [McFunction](#page-183-0).[inMeasurementSet](#page-184-1) variationPoint.shortLabel [McFunction](#page-183-0).[locMeasurementSet](#page-184-3) variationPoint.shortLabel [McFunction](#page-183-0).[outMeasurementSet](#page-184-2) variationPoint.shortLabel [McFunction](#page-183-0).[refCalprmSet](#page-184-0) variationPoint.shortLabel

[BswModuleDescription](#page-29-2).[providedClientServerEntry](#page-30-4) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[providedData](#page-31-3) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[providedModeGroup](#page-31-0) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[releasedTrigger](#page-31-1) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[requiredClientServerEntry](#page-31-2) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[requiredData](#page-32-2) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[requiredModeGroup](#page-32-0) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[requiredTrigger](#page-32-1) shortName, variationPoint.shortLabel [BswServiceDependency](#page-218-0).[assignedEntryRole](#page-218-3) assignedEntryRole, variationPoint.

[InternalBehavior](#page-66-0).[constantMemory](#page-66-1) shortName, variationPoint.shortLabel

[InternalBehavior](#page-66-0).[exclusiveArea](#page-66-4) shortName, variationPoint.shortLabel [InternalBehavior](#page-66-0).[exclusiveAreaNestingOrder](#page-67-2) shortName, variationPoint.shortLabel [InternalBehavior](#page-66-0).[staticMemory](#page-67-1) shortName, variationPoint.shortLabel

[McSupportData](#page-170-1).[mcParameterInstance](#page-170-3) shortName, variationPoint.shortLabel [McSupportData](#page-170-1).[mcVariableInstance](#page-170-4) shortName, variationPoint.shortLabel

[ResourceConsumption](#page-136-0).[accessCountSet](#page-136-2) shortName, variationPoint.shortLabel [ResourceConsumption](#page-136-0).[executionTime](#page-137-1) shortName, variationPoint.shortLabel [ResourceConsumption](#page-136-0).[heapUsage](#page-137-2) shortName, variationPoint.shortLabel [ResourceConsumption](#page-136-0).[memorySection](#page-137-0) shortName, variationPoint.shortLabel [ResourceConsumption](#page-136-0).[stackUsage](#page-137-3) shortName, variationPoint.shortLabel

**Table D.1: Usage of splitable elements**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

shortLabel

<span id="page-344-0"></span>**E Variation Points in the Scope of this Document**

applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[1\]](#page-9-0).

in the scope of this document.

345 of 346

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in Table [E.1](#page-344-1) consists of the identification of the model element itself and the

For more information about the concept of variation points and how model elements

[ARPackage](#page-275-1).[arPackage](#page-275-3) blueprintDerivationTime

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-344-1"></span>**Variation Point Latest Binding Time**

[ARPackage](#page-275-1).[element](#page-275-4) systemDesignTime ArrayValueSpecification.element preCompileTime [BswInternalBehavior](#page-67-0).[arTypedPerInstanceMemory](#page-68-2) preCompileTime [BswInternalBehavior](#page-67-0).[bswPerInstanceMemoryPolicy](#page-68-3) preCompileTime [BswInternalBehavior](#page-67-0).[clientPolicy](#page-68-4) preCompileTime [BswInternalBehavior](#page-67-0).[distinguishedPartition](#page-68-5) preCompileTime [BswInternalBehavior](#page-67-0).[entity](#page-68-0) preCompileTime [BswInternalBehavior](#page-67-0).[event](#page-68-1) preCompileTime [BswInternalBehavior](#page-67-0).[exclusiveAreaPolicy](#page-69-1) preCompileTime [BswInternalBehavior](#page-67-0).[internalTriggeringPoint](#page-69-3) preCompileTime [BswInternalBehavior](#page-67-0).[internalTriggeringPointPolicy](#page-69-4) preCompileTime [BswInternalBehavior](#page-67-0).[modeReceiverPolicy](#page-69-5) preCompileTime [BswInternalBehavior](#page-67-0).[modeSenderPolicy](#page-69-0) preCompileTime [BswInternalBehavior](#page-67-0).[parameterPolicy](#page-69-6) preCompileTime [BswInternalBehavior](#page-67-0).[perInstanceParameter](#page-70-0) preCompileTime [BswInternalBehavior](#page-67-0).[receptionPolicy](#page-70-1) preCompileTime [BswInternalBehavior](#page-67-0).[releasedTriggerPolicy](#page-70-2) preCompileTime [BswInternalBehavior](#page-67-0).[schedulerNamePrefix](#page-70-3) preCompileTime [BswInternalBehavior](#page-67-0).[sendPolicy](#page-70-4) preCompileTime [BswInternalBehavior](#page-67-0).[serviceDependency](#page-71-2) preCompileTime [BswInternalBehavior](#page-67-0).[triggerDirectImplementation](#page-71-3) preCompileTime [BswModuleDependency](#page-49-0).[targetModuleRef](#page-50-4) preCompileTime [BswModuleDescription](#page-29-2).[bswModuleDependency](#page-29-3) preCompileTime [BswModuleDescription](#page-29-2).[bswModuleDocumentation](#page-29-4) preCompileTime [BswModuleDescription](#page-29-2).[expectedEntry](#page-30-2) preCompileTime [BswModuleDescription](#page-29-2).[implementedEntry](#page-30-1) preCompileTime [BswModuleDescription](#page-29-2).[providedClientServerEntry](#page-30-4) preCompileTime [BswModuleDescription](#page-29-2).[providedData](#page-31-3) preCompileTime [BswModuleDescription](#page-29-2).[providedModeGroup](#page-31-0) preCompileTime [BswModuleDescription](#page-29-2).[releasedTrigger](#page-31-1) preCompileTime [BswModuleDescription](#page-29-2).[requiredClientServerEntry](#page-31-2) preCompileTime [BswModuleDescription](#page-29-2).[requiredData](#page-32-2) preCompileTime [BswModuleDescription](#page-29-2).[requiredModeGroup](#page-32-0) preCompileTime [BswModuleDescription](#page-29-2).[requiredTrigger](#page-32-1) preCompileTime [BswModuleEntity](#page-73-0).[accessedModeGroup](#page-73-1) preCompileTime [BswModuleEntity](#page-73-0).[activationPoint](#page-73-4) preCompileTime [BswModuleEntity](#page-73-0).[calledEntry](#page-74-6) preCompileTime [BswModuleEntity](#page-73-0).[callPoint](#page-74-2) preCompileTime [BswModuleEntity](#page-73-0).[dataReceivePoint](#page-74-4) preCompileTime [BswModuleEntity](#page-73-0).[dataSendPoint](#page-74-3) preCompileTime

[BswModuleEntity](#page-73-0).[issuedTrigger](#page-74-1) preCompileTime [BswModuleEntity](#page-73-0).[managedModeGroup](#page-74-0) preCompileTime

[BswServiceDependency](#page-218-0).[assignedData](#page-218-4) preCompileTime [BswServiceDependency](#page-218-0).[assignedEntryRole](#page-218-3) preCompileTime [ErrorTracerNeeds](#page-261-0).[tracedFailure](#page-261-1) preCompileTime [Implementation](#page-126-0).[buildActionManifest](#page-126-9) codeGenerationTime [Implementation](#page-126-0).[generatedArtifact](#page-126-5) preCompileTime [Implementation](#page-126-0).[requiredArtifact](#page-126-4) preCompileTime [Implementation](#page-126-0).[requiredGeneratorTool](#page-127-8) preCompileTime [ImplementationDataType](#page-294-0).[subElement](#page-294-1) preCompileTime [ImplementationDataTypeElement](#page-295-0).[arraySize](#page-295-2) preCompileTime [ImplementationDataTypeElement](#page-295-0).[subElement](#page-295-3) preCompileTime [InternalBehavior](#page-66-0).[constantMemory](#page-66-1) preCompileTime [InternalBehavior](#page-66-0).[exclusiveArea](#page-66-4) preCompileTime [InternalBehavior](#page-66-0).[exclusiveAreaNestingOrder](#page-67-2) preCompileTime [InternalBehavior](#page-66-0).[staticMemory](#page-67-1) preCompileTime [McDataInstance](#page-174-0).[subElement](#page-175-1) preCompileTime [McFunctionDataRefSet](#page-185-2) preCompileTime [McSupportData](#page-170-1).[emulationSupport](#page-170-6) preCompileTime [McSupportData](#page-170-1).[mcParameterInstance](#page-170-3) postBuild [McSupportData](#page-170-1).[mcVariableInstance](#page-170-4) postBuild

[BswModuleEntry](#page-34-1).[argument](#page-34-2) blueprintDerivationTime

[ModeDeclarationGroup](#page-44-0).[modeDeclaration](#page-44-2) blueprintDerivationTime

**Table E.1: Usage of variation points**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

346 of 346

NumericalOrText.vf preCompileTime NumericalValueSpecification.value preCompileTime RecordValueSpecification.field preCompileTime [ResourceConsumption](#page-136-0).[accessCountSet](#page-136-2) preCompileTime [ResourceConsumption](#page-136-0).[executionTime](#page-137-1) preCompileTime [ResourceConsumption](#page-136-0).[heapUsage](#page-137-2) preCompileTime [ResourceConsumption](#page-136-0).[memorySection](#page-137-0) preCompileTime [ResourceConsumption](#page-136-0).[sectionNamePrefix](#page-137-4) preCompileTime [ResourceConsumption](#page-136-0).[stackUsage](#page-137-3) preCompileTime [RptComponent](#page-193-2).[rptExecutableEntity](#page-193-3) preCompileTime [RptExecutableEntity](#page-194-2).[rptExecutableEntityEvent](#page-194-5) preCompileTime [RptExecutableEntity](#page-194-2).[rptRead](#page-194-3) preCompileTime [RptExecutableEntity](#page-194-2).[rptWrite](#page-194-4) preCompileTime [RptSupportData](#page-192-2).[rptComponent](#page-192-5) preCompileTime [RptSupportData](#page-192-2).[rptServicePoint](#page-192-6) preCompileTime RuleArguments.vf preCompileTime RuleArguments.vtf preCompileTime RuleBasedValueSpecification.arguments preCompileTime [ServiceDependency](#page-218-1).[assignedDataType](#page-218-5) preCompileTime [SupervisedEntityNeeds](#page-229-0).[checkpoints](#page-229-1) preCompileTime [SwcBswMapping](#page-110-1).[runnableMapping](#page-110-5) preCompileTime [SwcBswMapping](#page-110-1).[synchronizedModeGroup](#page-110-6) preCompileTime [SwcBswMapping](#page-110-1).[synchronizedTrigger](#page-110-7) preCompileTime [SwDataDefProps](#page-313-0) codeGenerationTime [SwDataDefProps](#page-313-0).[swValueBlockSize](#page-317-2) preCompileTime SwTextProps.swMaxTextSize preCompileTime ValueList.vf preCompileTime