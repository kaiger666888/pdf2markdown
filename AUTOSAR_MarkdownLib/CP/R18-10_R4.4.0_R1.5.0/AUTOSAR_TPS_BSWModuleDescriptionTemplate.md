• Added support for Structuring of Measurement and Calibration • Added Use-Case description for Upload and download of data • Added Use-Case description for

• Added Use-Case description for

• Extended Use-Case descriptions for

• Standardization of Rapid Prototyping

• Extended Use-Case descriptions for

• Minor corrections / clarifications /

• Extended splittables for BSW • Added Use-Case descriptions for

editorial changes; For details please refer to the ChangeDocumentation

Hardware Test Manager

• Improve Callout handling

• Editorial changes

OBD services

BSW modules • Editorial changes

BSW modules • Editorial changes

BSW modules • Editorial changes

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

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

**Document Identification No** 089

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

1 of 325

• Extended Upstream mapping for

• Added support for indexing of array

• Meta-model extensions for multicore

• Meta-model extensions for functional modeling of measurement and

• Meta-model extensions for rapid

• Improved support for production

• Added appendix [C](#page-306-0) on Upstream

• Added several clarifications, examples and constraints • Improved support for AUTOSAR Services, memory mapping and

explanations and model attributes • Added hyper-links to requirements

• Introduced formal specification items and Constraint and Specification

• New attributes in various parts of the

• Reworked description of Memory

• Added chapter on Implementation

Conformance Statement

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• Added several clarifications,

prototyping use cases

and model elements

• Various fixes and clarifications

BSW

elements

use cases

calibration

error modeling

Mapping

History

calibration

model

Section

— AUTOSAR CONFIDENTIAL —

• Editorial changes

• Editorial changes

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2 of 325

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

• Harmonized with SW Component

• Harmonized with Generic Structure

• Added support for measurement and

• General rework of implementation

• Revision of data types concept

• Added variant handling • Added debugging support

etc.)

Template

calibration

description

• Layout adaptations

Administration • Added OBD Features

Administration • Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Template (triggers, events, local data

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

3 of 325

Administration

Administration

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

4 of 325

writing from the publisher.

[1 General Information](#page-12-0) 13

[2 Requirements Traceability](#page-16-0) 17

[3 Use Cases and Modeling Approach](#page-21-0) 22

[4 BSW Module Description Overview](#page-26-0) 27

[5 BSW Interface](#page-32-0) 33

[5.1 BSW Module Entry](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [5.2 BSW Mode Declaration](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [5.3 BSW Trigger Declaration](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [5.4 BSW Module Dependency](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [5.4.1 General](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [5.4.2 Dependency and Packages](#page-47-0) . . . . . . . . . . . . . . . . . . . 48 [5.4.3 Dependency: Examples and Constraints](#page-48-0) . . . . . . . . . . . 49 5.5 [BswModuleEntry](#page-49-0) Relationship Set . . . . . . . . . . . . . . . . . . . 50 [5.6 BSW Inter-Partition Interface](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . 52 [5.6.1 Overview](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [5.6.2 Client-Server](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [5.6.3 Sender-Receiver](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [5.7 Count Value Sets](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [5.7.1 Background](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [5.7.2 AccessCountSets](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . . 56

[5.7.3 Definition of countProfile: DISTIN-](#page-58-0)

[6 BSW Behavior](#page-61-0) 62

— AUTOSAR CONFIDENTIAL —

[6.1 BSW Behavior Overview](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [6.2 BSW Module Entity](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [6.2.1 Overview](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [6.2.2 BSW Module Entity Attributes](#page-70-0) . . . . . . . . . . . . . . . . . 71 [6.2.3 BSW Module Entity Constraints](#page-71-0) . . . . . . . . . . . . . . . . 72 [6.2.4 BswCalledEntity](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . 74 [6.2.5 BswSchedulableEntity](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . 74

[5.7.4 Structuring of AccessCountSets](#page-59-0) . . . . . . . . . . . . . . . . 60

[GUISH\\_SINGULAR\\_ACCESSES](#page-58-0) . . . . . . . . . . . . . . . 59

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[3.1 Use Cases](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [3.2 Three Layer Approach](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.3 Several Implementations of the same BSW Module or BSW Cluster](#page-24-0) . . 25 [3.4 Relation to SwComponentType](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25

[1.1 Document Scope](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.2 Input Documents](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.3 Abbreviations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.4 Document Conventions](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Table of Contents**

5 of 325

[6.2.6 BswInterruptEntity](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . 75 [6.3 BSW Module Call Point](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [6.3.1 Overview](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [6.3.2 Direct Call Points](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . 76 [6.3.3 Client-Server Call Points](#page-76-0) . . . . . . . . . . . . . . . . . . . . 77 [6.4 BSW Sender-Receiver Data Access](#page-78-0) . . . . . . . . . . . . . . . . . . . 79 [6.5 BSW Exclusive Areas](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [6.6 BSW Scheduler Name Prefix](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . 83 [6.7 BSW Event](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [6.7.1 Overview](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [6.7.2 Timing and Background Events](#page-86-0) . . . . . . . . . . . . . . . . . 87 [6.7.3 Trigger Events](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [6.7.4 Mode Events](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [6.7.5 BSW Events for Client-Server Communication](#page-93-0) . . . . . . . . 94 [6.7.6 BSW Events for Sender-Receiver Communication](#page-94-0) . . . . . . 95 [6.8 Activation Reason of a BSW Module Entity](#page-95-0) . . . . . . . . . . . . . . . . 96 [6.9 BSW Communication Policy](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . 98 [6.10 BSW Local Data](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [6.11 Synchronization with a Corresponding SWC](#page-103-0) . . . . . . . . . . . . . . . 104 [6.12 BSW Behavior Distributed over Partitions](#page-109-0) . . . . . . . . . . . . . . . . 110

[7 BSW Implementation](#page-113-0) 114

[8 Implementation](#page-119-0) 120

[9 ResourceConsumption](#page-129-0) 130

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

6 of 325

[9.1 Static and Dynamic Resources](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . 130 [9.2 Resource consumption overview](#page-129-2) . . . . . . . . . . . . . . . . . . . . . 130 [9.3 Static Memory Needs](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [9.3.1 General](#page-132-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [9.3.2 Memory Sections](#page-132-2) . . . . . . . . . . . . . . . . . . . . . . . . 133 [9.4 Dynamic Memory Needs](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [9.4.1 General](#page-142-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [9.4.2 Stack](#page-142-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [9.4.3 Heap](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [9.5 Execution Time](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148

[7.1 Overview](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [7.2 Configuration Parameter Definitions and Values as Part of a BSWMD](#page-116-0) . 117

[8.1 Introduction](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [8.2 Implementation Description Overview](#page-119-2) . . . . . . . . . . . . . . . . . . . 120 [8.3 Assertions and Requirements](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . 123 [8.4 Implementation of a Software Component](#page-122-1) . . . . . . . . . . . . . . . . 123 [8.5 Linking to Code](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [8.6 Dependencies](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [8.7 Compiler](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [8.8 Linker](#page-127-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [8.9 Build Action Manifest](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129

[9.5.1 General](#page-147-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [9.5.2 Preliminaries](#page-147-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [9.5.3 Scope](#page-147-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [9.5.3.1 Assertions Versus Requirements](#page-147-4) . . . . . . . . . . . 148 [9.5.3.2 In Scope](#page-147-5) . . . . . . . . . . . . . . . . . . . . . . . . . 148 [9.5.3.3 Out of Scope](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . 149 [9.5.4 Background](#page-148-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 149 [9.5.4.1 Dependency of the Execution Time on Hardware](#page-149-0) . . 150 [9.5.4.2 Dependency on Hardware State](#page-149-1) . . . . . . . . . . . 150 [9.5.4.3 Dependency on Logical Context](#page-150-0) . . . . . . . . . . . . 151 [9.5.4.4 Dependency on External Code](#page-150-1) . . . . . . . . . . . . 151 [9.5.5 Description-Model for the Execution Time](#page-151-0) . . . . . . . . . . . 152 [9.5.5.1 Detailed Structure of an Execution-Time Description](#page-151-1) 152 [9.5.5.2 ExecutionTime References an "ECU"](#page-153-0) . . . . . . . . . 154 [9.5.5.3 ExecutionTime Includes a HW-Configuration](#page-153-1) . . . . . 154 [9.5.5.4 ExecutionTime Includes a MemorySectionLocation](#page-154-0) . 155 [9.5.5.5 ExecutionTime Includes a SoftwareContext](#page-155-0) . . . . . 156 [9.5.5.6 Dependency on External Libraries](#page-155-1) . . . . . . . . . . 156 [9.5.5.7 Several Qualities of Execution Times](#page-156-0) . . . . . . . . . 157

[10 Measurement and Calibration Support](#page-159-0) 160

[10.1 Overview on McSupportData](#page-159-1) . . . . . . . . . . . . . . . . . . . . . . . 160 [10.2 Attributes for McSupportData](#page-164-0) . . . . . . . . . . . . . . . . . . . . . . . 165 [10.3 Support for Software Emulation of Calibration Data](#page-168-0) . . . . . . . . . . . 169 [10.4 Support for Functional Modeling of Measurement and Calibration](#page-172-0) . . . 173 [10.5 Support for Structuring of Measurement and Calibration](#page-177-0) . . . . . . . . 178 [10.6 McSupportData for Rapid Prototyping](#page-180-0) . . . . . . . . . . . . . . . . . . 181 [10.7 Rapid Prototyping support data](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . 187 [10.7.1 Rapid Prototyping support for software components or basic](#page-186-1)

[software modules](#page-186-1) . . . . . . . . . . . . . . . . . . . . . . . . 187

[10.7.2 Differentiation of execution contexts](#page-191-0) . . . . . . . . . . . . . . 192

[11 BSW Variant Handling](#page-197-0) 198

[12 Implementation Conformance Statement](#page-203-0) 204

[13 BSW Service Needs](#page-208-0) 209

— AUTOSAR CONFIDENTIAL —

7 of 325

[13.1 Overview](#page-208-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 209 [13.2 Specific Service Needs](#page-214-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 215

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[12.1 Background](#page-203-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 204 [12.2 Interface Level](#page-203-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 204 [12.3 Internal Behavior Level](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 206 [12.4 Implementation Level](#page-205-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 206 [12.5 Configuration and Variants](#page-206-0) . . . . . . . . . . . . . . . . . . . . . . . . . 207

[11.1 BSW Interface Variation Points](#page-197-1) . . . . . . . . . . . . . . . . . . . . . . 198 [11.2 BSW Behavior Variation Points](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . 200 [11.3 BSW Implementation Variation Points](#page-201-0) . . . . . . . . . . . . . . . . . . . 202

[nization](#page-226-0) . . . . . . . . . . . . . . . . . . . . . . . . . 227

[get global supervision status](#page-240-0) . . . . . . . . . . . . . . . . . . 241

[13.2.1 NvM Service Dependencies](#page-223-0) . . . . . . . . . . . . . . . . . . 224 13.2.1.1 Nvm [Use Case: Permanent RAM Block](#page-223-1) . . . . . . . . 224 [13.2.1.2 Nvm Use Case:](#page-225-0) Temporary RAM Block . . . . . . 226

[13.2.1.3 Nvm Use Case: RAM Block with explicit synchro-](#page-226-0)

[13.2.2 Diagnostic Service Dependency](#page-228-0) . . . . . . . . . . . . . . . . 229 [13.2.2.1 Function Inhibition Needs](#page-228-1) . . . . . . . . . . . . . . . 229 [13.2.2.2 Diagnostic Event Needs](#page-229-0) . . . . . . . . . . . . . . . . 230 [13.2.2.3 Diagnostic Communication Needs](#page-230-0) . . . . . . . . . . 231 [13.2.2.4 OBD Service Needs](#page-237-0) . . . . . . . . . . . . . . . . . . 238 [13.2.3 Watchdog Service Dependencies](#page-239-0) . . . . . . . . . . . . . . . 240 [13.2.4 Watchdog Service use Case: Local Supervision](#page-239-1) . . . . . . . 240

[13.2.5 Watchdog Service use Case: Control global supervision or](#page-240-0)

[13.3 Basic Software Production Errors](#page-243-0) . . . . . . . . . . . . . . . . . . . . . 244 [13.4 Error Tracer Needs](#page-248-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 249 [13.4.1 Default Error Tracer Service use Case: report failure](#page-249-0) . . . . . 250 [13.5 Hardware Test Manager](#page-250-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 251 [13.5.1 HtssM Service Use Case: Query results of hardware tests](#page-250-1) . 251

[A Constraint and Specification History](#page-252-0) 253

[A.3 Constraint and Specification History of this Document according to](#page-253-5)

[A.4 Constraint and Specification History of this Document according to](#page-255-2)

— AUTOSAR CONFIDENTIAL —

8 of 325

[AUTOSAR R4.0.3](#page-253-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 254 [A.3.1 Changed Constraints in R4.0.3](#page-253-6) . . . . . . . . . . . . . . . . . 254 [A.3.2 Added Specification Items in R4.0.3](#page-253-7) . . . . . . . . . . . . . . 254 [A.3.3 Added Constraints in R4.0.3](#page-255-0) . . . . . . . . . . . . . . . . . . 256 [A.3.4 Deleted Constraints in R4.0.3](#page-255-1) . . . . . . . . . . . . . . . . . . 256

[AUTOSAR R4.1.1](#page-255-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 256 [A.4.1 Changed Specification Items in R4.1.1](#page-255-3) . . . . . . . . . . . . 256 [A.4.2 Changed Constraints in R4.1.1](#page-256-0) . . . . . . . . . . . . . . . . . 257 [A.4.3 Added Specification Items in R4.1.1](#page-256-1) . . . . . . . . . . . . . . 257 [A.4.4 Added Constraints in R4.1.1](#page-257-0) . . . . . . . . . . . . . . . . . . 258 [A.4.5 Deleted Specification Items in R4.1.1](#page-257-1) . . . . . . . . . . . . . 258

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[A.1 Constraint History of this Document according to AUTOSAR R4.0.1](#page-252-1) . . 253 [A.1.1 Changed Constraints in R4.0.1](#page-252-2) . . . . . . . . . . . . . . . . . 253 [A.1.2 Added Constraints in R4.0.1](#page-252-3) . . . . . . . . . . . . . . . . . . 253 [A.1.3 Deleted Constraints](#page-253-0) . . . . . . . . . . . . . . . . . . . . . . . 254 [A.2 Constraint History of this Document according to AUTOSAR R4.0.2](#page-253-1) . . 254 [A.2.1 Changed Constraints in R4.0.2](#page-253-2) . . . . . . . . . . . . . . . . . 254 [A.2.2 Added Constraints in R4.0.2](#page-253-3) . . . . . . . . . . . . . . . . . . 254 [A.2.3 Deleted Constraints in R4.0.2](#page-253-4) . . . . . . . . . . . . . . . . . . 254

[13.2.6 ECU State Manager Service Needs](#page-241-0) . . . . . . . . . . . . . . 242 [13.2.6.1 EcuM Flex Use Case: select Shutdown Target](#page-241-1) . . . . 242 [13.2.6.2 EcuM Flex Use Case: select Boot Target](#page-242-0) . . . . . . . 243 [13.2.6.3 EcuM Flex Use Case: use Alarm Clock](#page-242-1) . . . . . . . 243

[A.4.6 Deleted Constraints in R4.1.1](#page-257-2) . . . . . . . . . . . . . . . . . . 258 [A.5 Constraint History of this Document according to AUTOSAR R4.2.1](#page-258-0) . . 259 [A.5.1 Changed Constraints in R4.2.1](#page-258-1) . . . . . . . . . . . . . . . . . 259 [A.5.2 Added Constraints in R4.2.1](#page-258-2) . . . . . . . . . . . . . . . . . . 259 [A.5.3 Deleted Constraints in R4.2.1](#page-258-3) . . . . . . . . . . . . . . . . . . 259 [A.5.4 Changed Specification Items in R4.2.1](#page-258-4) . . . . . . . . . . . . 259 [A.5.5 Added Specification Items in R4.2.1](#page-258-5) . . . . . . . . . . . . . . 259 [A.5.6 Deleted Specification Items in R4.2.1](#page-259-0) . . . . . . . . . . . . . 260 [A.6 Constraint History of this Document according to AUTOSAR R4.2.2](#page-259-1) . . 260 [A.6.1 Added Traceables in 4.2.2](#page-259-2) . . . . . . . . . . . . . . . . . . . . 260 [A.6.2 Changed Traceables in 4.2.2](#page-259-3) . . . . . . . . . . . . . . . . . . 260 [A.6.3 Deleted Traceables in 4.2.2](#page-259-4) . . . . . . . . . . . . . . . . . . . 260 [A.6.4 Added Constraints in 4.2.2](#page-260-0) . . . . . . . . . . . . . . . . . . . 261 [A.6.5 Changed Constraints in 4.2.2](#page-260-1) . . . . . . . . . . . . . . . . . . 261 [A.6.6 Deleted Constraints in 4.2.2](#page-260-2) . . . . . . . . . . . . . . . . . . 261 [A.7 Constraint History of this Document according to AUTOSAR R4.3.0](#page-260-3) . . 261 [A.7.1 Added Traceables in 4.3.0](#page-260-4) . . . . . . . . . . . . . . . . . . . . 261 [A.7.2 Changed Traceables in 4.3.0](#page-261-0) . . . . . . . . . . . . . . . . . . 262 [A.7.3 Deleted Traceables in 4.3.0](#page-262-0) . . . . . . . . . . . . . . . . . . . 263 [A.7.4 Added Constraints in 4.3.0](#page-262-1) . . . . . . . . . . . . . . . . . . . 263 [A.7.5 Changed Constraints in 4.3.0](#page-262-2) . . . . . . . . . . . . . . . . . . 263 [A.7.6 Deleted Constraints in 4.3.0](#page-262-3) . . . . . . . . . . . . . . . . . . 263 [A.8 Constraint History of this Document according to AUTOSAR R4.3.1](#page-263-0) . . 264 [A.8.1 Added Traceables in 4.3.1](#page-263-1) . . . . . . . . . . . . . . . . . . . . 264 [A.8.2 Changed Traceables in 4.3.1](#page-263-2) . . . . . . . . . . . . . . . . . . 264 [A.8.3 Deleted Traceables in 4.3.1](#page-263-3) . . . . . . . . . . . . . . . . . . . 264 [A.8.4 Added Constraints in 4.3.1](#page-263-4) . . . . . . . . . . . . . . . . . . . 264 [A.8.5 Changed Constraints in 4.3.1](#page-263-5) . . . . . . . . . . . . . . . . . . 264 [A.8.6 Deleted Constraints in 4.3.1](#page-263-6) . . . . . . . . . . . . . . . . . . 264 [A.9 Constraint History of this Document according to AUTOSAR R4.4.0](#page-264-0) . . 265 [A.9.1 Added Traceables in 4.4.0](#page-264-1) . . . . . . . . . . . . . . . . . . . . 265 [A.9.2 Changed Traceables in 4.4.0](#page-264-2) . . . . . . . . . . . . . . . . . . 265 [A.9.3 Deleted Traceables in 4.4.0](#page-264-3) . . . . . . . . . . . . . . . . . . . 265 [A.9.4 Added Constraints in 4.4.0](#page-265-0) . . . . . . . . . . . . . . . . . . . 266 [A.9.5 Changed Constraints in 4.4.0](#page-265-1) . . . . . . . . . . . . . . . . . . 266 [A.9.6 Deleted Constraints in 4.4.0](#page-265-2) . . . . . . . . . . . . . . . . . . 266

[B Mentioned Class Tables](#page-266-0) 267

[C Upstream Mapping](#page-306-0) 307

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

9 of 325

[C.1 Introduction](#page-306-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 307 [C.2 NvM](#page-306-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 307 [C.3 WdgM](#page-314-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 315 [C.4 Dcm](#page-315-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 316 [C.5 Dem](#page-317-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 318 [C.6 FiM](#page-319-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 320 [C.7 ComM](#page-319-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 320

[C.8 StbM](#page-319-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 320

[D Splitable Elements in the Scope of this Document](#page-321-0) 322

[E Variation Points in the Scope of this Document](#page-323-0) 324

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

10 of 325

**References**

<span id="page-10-3"></span>[4] Methodology

<span id="page-10-6"></span>[7] System Template

<span id="page-10-4"></span>[5] Glossary

<span id="page-10-0"></span>[1] Generic Structure Template

AUTOSAR\_SRS\_BSWGeneral

AUTOSAR\_TR\_Methodology

AUTOSAR\_TR\_Glossary

<span id="page-10-5"></span>[6] Software Component Template

<span id="page-10-7"></span>[8] XML Schema Production Rules

<span id="page-10-10"></span>[11] Specification of ECU Configuration

<span id="page-10-11"></span>[12] Specification of Timing Extensions

<span id="page-10-12"></span>[13] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-10-13"></span>[14] List of Basic Software Modules

ASAM-AE-MDX-V1\_0\_0.pdf

<http://www.asam.net>

<span id="page-10-15"></span>[16] Guide to BSW Distribution

<span id="page-10-16"></span>[17] Virtual Functional Bus AUTOSAR\_EXP\_VFB

11 of 325

AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_EXP\_BSWDistributionGuide

AUTOSAR\_TPS\_ECUConfiguration

AUTOSAR\_TPS\_TimingExtensions

<span id="page-10-8"></span>[9] Standardization Template

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_RS\_BSWModuleDescriptionTemplate

<span id="page-10-2"></span>[3] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_TPS\_XMLSchemaProductionRules

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-10-14"></span>[15] Meta Data Exchange Format for Software Module Sharing V1.0 (MDX V1.0)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-10-9"></span>[10] Basic Software Module Description Template

<span id="page-10-1"></span>[2] Requirements on Basic Software Module Description Template

<span id="page-11-0"></span>[18] Specification of Operating System

<span id="page-11-1"></span>[19] Specification of Memory Mapping

AUTOSAR\_SWS\_MemoryMapping

AUTOSAR\_SWS\_CompilerAbstraction

AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-11-4"></span>[22] ASAM MCD 2MC ASAP2 Interface Specification

AUTOSAR\_EXP\_AcceptanceTestsOverview

<span id="page-11-6"></span>[24] Collection of blueprints for AUTOSAR M1 models

AUTOSAR\_SWS\_FunctionInhibitionManager

AUTOSAR\_SWS\_DiagnosticEventManager

<span id="page-11-11"></span>[29] General Specification of Basic Software Modules

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AUTOSAR\_MOD\_GeneralBlueprints

<span id="page-11-7"></span>[25] Specification of Function Inhibition Manager

<span id="page-11-8"></span>[26] Specification of Diagnostic Event Manager

AUTOSAR\_SWS\_WatchdogManager

AUTOSAR\_SWS\_ECUStateManager

AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-11-9"></span>[27] Specification of Watchdog Manager

<span id="page-11-10"></span>[28] Specification of ECU State Manager

AUTOSAR\_SWS\_BSWGeneral

<span id="page-11-12"></span>[30] Specification of Default Error Tracer

12 of 325

<span id="page-11-3"></span>[21] Specification of ECU Resource Template

<span id="page-11-2"></span>[20] Specification of Compiler Abstraction

AUTOSAR\_SWS\_OS

<http://www.asam.net> ASAP2-V1.51.pdf

<span id="page-11-5"></span>[23] Overview of Acceptance Tests

This is the documentation of the template for the Basic Software Module Description

The BSWMD is a formal notation of all information belonging to a certain BSW artifact (BSW module or BSW cluster) in addition to the implementation of that artifact. There

The BSWMDT - the *template* to be used for the BSWMD - is the standardized format which has to be used for this description in AUTOSAR. The template is represented in UML as part of the overall AUTOSAR meta-model and is part of the XML schema generated out of this meta-model. This document describes all the elements which belong to this template. These elements are maintained in two different packages of

• The package BswModuleTemplate contains all elements which are used exclu-

• Some elements of the BSWMDT, for example for the description of implementation aspects and resource consumption, are used also within the Software Component Template (SWCT). These elements belong to the CommonStructure

package of the meta-model and are also described within this document.

For clarification, please note that the GenericStructure package of the meta-model contains some fundamental infrastructure meta-classes and common patterns that are described in [\[1\]](#page-10-0). These elements are also used within the BswModuleTemplate but

This document addresses people who need to have a deeper understanding of the BSWMDT part of the meta-model, for example tool developers and those who maintain the meta-model. It is not intended as a guideline for the BSW developers who will have

For further information on the overall goal of this document refer to the related require-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

to provide the actual BSWMD, i.e. who have to "fill out" the template.

are several possible use cases for such a description, see [3.1](#page-21-1) for details.

<span id="page-12-0"></span>**1 General Information**

<span id="page-12-1"></span>**1.1 Document Scope**

the AUTOSR meta-model:

for details refer to [\[1\]](#page-10-0).

• Variant handling

• Documentation

ments document, see [\[2\]](#page-10-1).

13 of 325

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

• Requirements on BSW Module Description Template [\[2\]](#page-10-1)

• General Requirements on Basic Software Modules [\[3\]](#page-10-2)

along with the spelled-out meaning of each of the abbreviations.

BSWMDT Basic Software Module Description Template

ICS Implementation Conformance Statement IOC Inter OS-Application Communication MC Measurement and Calibration MSR Manufacturer Supplier Relationship

ICC1, ICC2, ICC3 AUTOSAR Implementation Conformance Class 1...3

BSWMD Basic Software Module Description

DEM Diagnostic Event Manager ECU Electronic Control Unit ECUC ECU Configuration

ISR Interrupt Service Routine

NvM Non Volatile Memory NVRAM Non Volatile RAM OS Operating System

14 of 325

RAM Random Access Memory ROM Read-only Memory SWC Software Component SWS Software Specification

SWCT Software Component Template

<span id="page-13-0"></span>**1.2 Input Documents**

• Generic Structure Template [\[1\]](#page-10-0)

• AUTOSAR Methodology [\[4\]](#page-10-3)

• Software Component Template [\[6\]](#page-10-5)

• XML Schema Production Rules [\[8\]](#page-10-7)

• AUTOSAR Glossary [\[5\]](#page-10-4)

• System Template [\[7\]](#page-10-6)

<span id="page-13-1"></span>**1.3 Abbreviations**

*Abbreviation meaning* BSW Basic Software

UML Unified Modeling Language

XML Extensible Markup Language

**Table 1.1: Abbreviations used in the scope of this Document**

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-287-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-287-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

5

— AUTOSAR CONFIDENTIAL —

arPackage [ARPackage](#page-266-1) \* aggr This is the top level package in an AUTOSAR model.

**Tags:** xml.sequenceOffset=10

xml.sequenceOffset=30

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment **Tags:** xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

ARXML AUTOSAR XML

<span id="page-14-0"></span>**1.4 Document Conventions**

AUTOSAR XML Schema.

*Class* **AUTOSAR**

*Base ARObject*

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:** xml.globalElement=true

*Attribute Type Mul. Kind Note*

tool.

fileInfo Comment

15 of 325

intended for example to rpresent disclaimers and legal

4

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table 1.2: AUTOSAR**

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The first rows in the table have the following meaning:

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

field.

([\[9\]](#page-10-8)).

16 of 325

ventions of the standard.

Traceability ([\[9\]](#page-10-8)).

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

notes.

**Tags:** xml.sequenceOffset=20

*Class* **AUTOSAR**

[\[TPS\\_BSWMDT\\_04000\]](#page-24-2) [\[TPS\\_BSWMDT\\_04001\]](#page-27-0) [\[TPS\\_BSWMDT\\_04016\]](#page-47-1) [\[TPS\\_BSWMDT\\_04017\]](#page-47-2) [\[TPS\\_BSWMDT\\_04030\]](#page-115-0) [\[TPS\\_BSWMDT\\_04031\]](#page-115-1) [\[TPS\\_BSWMDT\\_04036\]](#page-118-0) [\[TPS\\_BSWMDT\\_04039\]](#page-122-2) [\[TPS\\_BSWMDT\\_04040\]](#page-123-1) [\[TPS\\_BSWMDT\\_04045\]](#page-129-3) [\[TPS\\_BSWMDT\\_04071\]](#page-27-1) [\[TPS\\_BSWMDT\\_04079\]](#page-26-1) [\[TPS\\_BSWMDT\\_04085\]](#page-128-1) [\[TPS\\_BSWMDT\\_04086\]](#page-128-2)

[\[TPS\\_BSWMDT\\_04045\]](#page-129-3) [\[TPS\\_BSWMDT\\_04046\]](#page-133-0) [\[TPS\\_BSWMDT\\_04048\]](#page-135-0) [\[TPS\\_BSWMDT\\_04049\]](#page-141-0) [\[TPS\\_BSWMDT\\_04080\]](#page-140-0)

[\[TPS\\_BSWMDT\\_04033\]](#page-116-1) [\[TPS\\_BSWMDT\\_04034\]](#page-116-2)

[\[TPS\\_BSWMDT\\_04126\]](#page-20-0)

[\[TPS\\_BSWMDT\\_04032\]](#page-116-3)

[\[TPS\\_BSWMDT\\_04068\]](#page-205-2)

[\[TPS\\_BSWMDT\\_04007\]](#page-32-2) [\[TPS\\_BSWMDT\\_04156\]](#page-33-0)

[\[TPS\\_BSWMDT\\_04076\]](#page-20-1)

[\[TPS\\_BSWMDT\\_04047\]](#page-133-1) [\[TPS\\_BSWMDT\\_04049\]](#page-141-0) [\[TPS\\_BSWMDT\\_04071\]](#page-27-1)

[\[TPS\\_BSWMDT\\_04051\]](#page-153-2) [\[TPS\\_BSWMDT\\_04052\]](#page-153-3) [\[TPS\\_BSWMDT\\_04053\]](#page-154-1) [\[TPS\\_BSWMDT\\_04054\]](#page-155-2) [\[TPS\\_BSWMDT\\_04055\]](#page-155-3) [\[TPS\\_BSWMDT\\_04077\]](#page-20-2)

[\[TPS\\_BSWMDT\\_04035\]](#page-117-0) [\[TPS\\_BSWMDT\\_04069\]](#page-206-1)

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

17 of 325

are satisfied in this document.

The following table references the requirements specified in [\[10\]](#page-10-9) and denotes how they

BSW Module ECU Configuration

**Requirement Description Satisfied by**

activity and integration

needs of the software implementation

published information

SHALL be tool processable

<span id="page-16-11"></span>**[RS\_BSWMD\_00010]** Compiler version and settings [\[TPS\\_BSWMDT\\_04043\]](#page-127-2)

ECU Configuration Parameters

<span id="page-16-6"></span>**[RS\_BSWMD\_00014]** Support of BSW Module clusters [\[TPS\\_BSWMDT\\_04020\]](#page-82-1)

<span id="page-16-4"></span><span id="page-16-3"></span>**[RS\_BSWMD\_00015]** Timing requirements [\[TPS\\_BSWMDT\\_04077\]](#page-20-2) **[RS\_BSWMD\_00016]** Timing guarantees [\[TPS\\_BSWMDT\\_04050\]](#page-151-2)

specific published information

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_BSWMDT\\_04030\]](#page-115-0) [\[TPS\\_BSWMDT\\_04031\]](#page-115-1) [\[TPS\\_BSWMDT\\_04040\]](#page-123-1) [\[TPS\\_BSWMDT\\_04068\]](#page-205-2) [\[TPS\\_BSWMDT\\_04085\]](#page-128-1) [\[TPS\\_BSWMDT\\_04086\]](#page-128-2) [\[TPS\\_BSWMDT\\_04092\]](#page-134-0) [\[TPS\\_BSWMDT\\_04097\]](#page-135-1)

[\[TPS\\_BSWMDT\\_04032\]](#page-116-3) [\[TPS\\_BSWMDT\\_04068\]](#page-205-2)

[\[TPS\\_BSWMDT\\_04033\]](#page-116-1) [\[TPS\\_BSWMDT\\_04069\]](#page-206-1)

[\[TPS\\_BSWMDT\\_04016\]](#page-47-1) [\[TPS\\_BSWMDT\\_04017\]](#page-47-2) [\[TPS\\_BSWMDT\\_04126\]](#page-20-0)

[\[TPS\\_BSWMDT\\_04126\]](#page-20-0)

[\[TPS\\_BSWMDT\\_04006\]](#page-29-0) [\[TPS\\_BSWMDT\\_04019\]](#page-70-1) [\[TPS\\_BSWMDT\\_04020\]](#page-82-1) [\[TPS\\_BSWMDT\\_04027\]](#page-100-1) [\[TPS\\_BSWMDT\\_04067\]](#page-205-3) [\[TPS\\_BSWMDT\\_04072\]](#page-68-0) [\[TPS\\_BSWMDT\\_04128\]](#page-101-0)

[\[TPS\\_BSWMDT\\_04046\]](#page-133-0) [\[TPS\\_BSWMDT\\_04047\]](#page-133-1) [\[TPS\\_BSWMDT\\_04049\]](#page-141-0) [\[TPS\\_BSWMDT\\_04080\]](#page-140-0)

[\[TPS\\_BSWMDT\\_04034\]](#page-116-2)

[\[TPS\\_BSWMDT\\_04034\]](#page-116-2) [\[TPS\\_BSWMDT\\_04035\]](#page-117-0)

[\[TPS\\_BSWMDT\\_04041\]](#page-124-1) [\[TPS\\_BSWMDT\\_04042\]](#page-124-2)

[\[TPS\\_BSWMDT\\_04033\]](#page-116-1) [\[TPS\\_BSWMDT\\_04069\]](#page-206-1)

[\[TPS\\_BSWMDT\\_04042\]](#page-124-2)

[\[TPS\\_BSWMDT\\_04007\]](#page-32-2) [\[TPS\\_BSWMDT\\_04156\]](#page-33-0)

[\[TPS\\_BSWMDT\\_04000\]](#page-24-2) [\[TPS\\_BSWMDT\\_04002\]](#page-27-2) [\[TPS\\_BSWMDT\\_04008\]](#page-36-0) [\[TPS\\_BSWMDT\\_04009\]](#page-37-0) [\[TPS\\_BSWMDT\\_04028\]](#page-106-0) [\[TPS\\_BSWMDT\\_04066\]](#page-203-3) [\[TPS\\_BSWMDT\\_04130\]](#page-27-3) [\[TPS\\_BSWMDT\\_04153\]](#page-27-4)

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

<span id="page-17-12"></span>**[RS\_BSWMD\_00037]** Needed libraries [\[TPS\\_BSWMDT\\_04041\]](#page-124-1)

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

18 of 325

Definition

API calls

API and functions

<span id="page-17-9"></span>**[RS\_BSWMD\_00032]** Recommended ECU

<span id="page-17-10"></span>**[RS\_BSWMD\_00033]** Pre-configured ECU

[\[TPS\\_BSWMDT\\_04008\]](#page-36-0) [\[TPS\\_BSWMDT\\_04009\]](#page-37-0) [\[TPS\\_BSWMDT\\_04066\]](#page-203-3)

[\[TPS\\_BSWMDT\\_04002\]](#page-27-2) [\[TPS\\_BSWMDT\\_04007\]](#page-32-2) [\[TPS\\_BSWMDT\\_04009\]](#page-37-0) [\[TPS\\_BSWMDT\\_04010\]](#page-37-1) [\[TPS\\_BSWMDT\\_04011\]](#page-38-0) [\[TPS\\_BSWMDT\\_04012\]](#page-39-0) [\[TPS\\_BSWMDT\\_04066\]](#page-203-3) [\[TPS\\_BSWMDT\\_04091\]](#page-40-1) [\[TPS\\_BSWMDT\\_04130\]](#page-27-3) [\[TPS\\_BSWMDT\\_04153\]](#page-27-4) [\[TPS\\_BSWMDT\\_04156\]](#page-33-0)

[\[TPS\\_BSWMDT\\_04007\]](#page-32-2) [\[TPS\\_BSWMDT\\_04009\]](#page-37-0) [\[TPS\\_BSWMDT\\_04010\]](#page-37-1) [\[TPS\\_BSWMDT\\_04011\]](#page-38-0) [\[TPS\\_BSWMDT\\_04012\]](#page-39-0) [\[TPS\\_BSWMDT\\_04066\]](#page-203-3) [\[TPS\\_BSWMDT\\_04091\]](#page-40-1) [\[TPS\\_BSWMDT\\_04156\]](#page-33-0)

[\[TPS\\_BSWMDT\\_04030\]](#page-115-0) [\[TPS\\_BSWMDT\\_04031\]](#page-115-1) [\[TPS\\_BSWMDT\\_04035\]](#page-117-0)

[\[TPS\\_BSWMDT\\_04041\]](#page-124-1) [\[TPS\\_BSWMDT\\_04042\]](#page-124-2)

[\[TPS\\_BSWMDT\\_04026\]](#page-100-2) [\[TPS\\_BSWMDT\\_04029\]](#page-208-2) [\[TPS\\_BSWMDT\\_04110\]](#page-246-0) [\[TPS\\_BSWMDT\\_04111\]](#page-247-0) [\[TPS\\_BSWMDT\\_04112\]](#page-247-1) [\[TPS\\_BSWMDT\\_04113\]](#page-214-1) [\[TPS\\_BSWMDT\\_04127\]](#page-208-3)

[\[TPS\\_BSWMDT\\_04072\]](#page-68-0)

[\[TPS\\_BSWMDT\\_04018\]](#page-75-3)

[\[TPS\\_BSWMDT\\_04076\]](#page-20-1)

[\[TPS\\_BSWMDT\\_04063\]](#page-197-2) [\[TPS\\_BSWMDT\\_04064\]](#page-199-1) [\[TPS\\_BSWMDT\\_04065\]](#page-201-1) [\[TPS\\_BSWMDT\\_04070\]](#page-207-0) [\[TPS\\_BSWMDT\\_04090\]](#page-197-3)

[\[TPS\\_BSWMDT\\_04033\]](#page-116-1)

[\[TPS\\_BSWMDT\\_04026\]](#page-100-2) [\[TPS\\_BSWMDT\\_04048\]](#page-135-0)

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

19 of 325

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

[\[TPS\\_BSWMDT\\_04021\]](#page-84-2) [\[TPS\\_BSWMDT\\_04022\]](#page-86-1) [\[TPS\\_BSWMDT\\_04023\]](#page-87-1)

[\[TPS\\_BSWMDT\\_04004\]](#page-28-0) [\[TPS\\_BSWMDT\\_04013\]](#page-40-2) [\[TPS\\_BSWMDT\\_04021\]](#page-84-2) [\[TPS\\_BSWMDT\\_04025\]](#page-89-1)

[\[TPS\\_BSWMDT\\_04074\]](#page-103-1)

[\[TPS\\_BSWMDT\\_04004\]](#page-28-0) [\[TPS\\_BSWMDT\\_04013\]](#page-40-2) [\[TPS\\_BSWMDT\\_04014\]](#page-43-0) [\[TPS\\_BSWMDT\\_04019\]](#page-70-1) [\[TPS\\_BSWMDT\\_04025\]](#page-89-1)

[\[TPS\\_BSWMDT\\_04005\]](#page-29-1) [\[TPS\\_BSWMDT\\_04015\]](#page-44-1) [\[TPS\\_BSWMDT\\_04021\]](#page-84-2) [\[TPS\\_BSWMDT\\_04023\]](#page-87-1) [\[TPS\\_BSWMDT\\_04024\]](#page-87-2)

[\[TPS\\_BSWMDT\\_04000\]](#page-24-2) [\[TPS\\_BSWMDT\\_04074\]](#page-103-1)

[\[TPS\\_BSWMDT\\_04015\]](#page-44-1) [\[TPS\\_BSWMDT\\_04019\]](#page-70-1)

[\[TPS\\_BSWMDT\\_04073\]](#page-79-1)

[\[TPS\\_BSWMDT\\_04026\]](#page-100-2) [\[TPS\\_BSWMDT\\_04027\]](#page-100-1) [\[TPS\\_BSWMDT\\_04056\]](#page-162-0) [\[TPS\\_BSWMDT\\_04057\]](#page-162-1) [\[TPS\\_BSWMDT\\_04058\]](#page-163-0) [\[TPS\\_BSWMDT\\_04059\]](#page-167-0) [\[TPS\\_BSWMDT\\_04060\]](#page-167-1) [\[TPS\\_BSWMDT\\_04061\]](#page-170-0) [\[TPS\\_BSWMDT\\_04062\]](#page-170-1) [\[TPS\\_BSWMDT\\_04078\]](#page-172-1) [\[TPS\\_BSWMDT\\_04087\]](#page-175-0) [\[TPS\\_BSWMDT\\_04088\]](#page-175-1) [\[TPS\\_BSWMDT\\_04114\]](#page-168-1) [\[TPS\\_BSWMDT\\_04115\]](#page-168-2) [\[TPS\\_BSWMDT\\_04128\]](#page-101-0) [\[TPS\\_BSWMDT\\_04168\]](#page-177-1) [\[TPS\\_BSWMDT\\_04169\]](#page-179-0) [\[TPS\\_BSWMDT\\_04170\]](#page-179-1)

[\[TPS\\_BSWMDT\\_04089\]](#page-96-0)

[\[TPS\\_BSWMDT\\_04081\]](#page-82-2) [\[TPS\\_BSWMDT\\_04082\]](#page-82-3) [\[TPS\\_BSWMDT\\_04083\]](#page-82-4) [\[TPS\\_BSWMDT\\_04084\]](#page-82-5) [\[TPS\\_BSWMDT\\_04154\]](#page-80-0) [\[TPS\\_BSWMDT\\_04155\]](#page-81-0)

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-19-8"></span>**[RS\_BSWMD\_00053]** Cyclic time based scheduling of

<span id="page-19-3"></span>**[RS\_BSWMD\_00056]** API for Mode switch notification

<span id="page-19-2"></span>**[RS\_BSWMD\_00054]** Mode Switches for BSW

<span id="page-19-4"></span>**[RS\_BSWMD\_00057]** Triggering of BSW Main

<span id="page-19-1"></span>**[RS\_BSWMD\_00058]** Simultaneous Triggering by

<span id="page-19-10"></span>**[RS\_BSWMD\_00062]** Provide Measurement and

<span id="page-19-9"></span>**[RS\_BSWMD\_00063]** Allow enabling of providing

20 of 325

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

modules shall be supported

<span id="page-19-0"></span>**[RS\_BSWMD\_00055]** Simultaneous Mode transitions [\[TPS\\_BSWMDT\\_04000\]](#page-24-2)

Functions by Triggered Events

[\[TPS\\_BSWMDT\\_04094\]](#page-182-0) [\[TPS\\_BSWMDT\\_04095\]](#page-183-0) [\[TPS\\_BSWMDT\\_04096\]](#page-184-0) [\[TPS\\_BSWMDT\\_04159\]](#page-184-1) [\[TPS\\_BSWMDT\\_04160\]](#page-187-0) [\[TPS\\_BSWMDT\\_04161\]](#page-187-1) [\[TPS\\_BSWMDT\\_04162\]](#page-188-0) [\[TPS\\_BSWMDT\\_04163\]](#page-191-1) [\[TPS\\_BSWMDT\\_04164\]](#page-192-0)

[\[TPS\\_BSWMDT\\_04098\]](#page-53-0) [\[TPS\\_BSWMDT\\_04099\]](#page-53-1) [\[TPS\\_BSWMDT\\_04100\]](#page-54-1) [\[TPS\\_BSWMDT\\_04102\]](#page-76-1) [\[TPS\\_BSWMDT\\_04103\]](#page-71-1) [\[TPS\\_BSWMDT\\_04104\]](#page-77-0) [\[TPS\\_BSWMDT\\_04105\]](#page-77-1)

[\[TPS\\_BSWMDT\\_04101\]](#page-54-2) [\[TPS\\_BSWMDT\\_04106\]](#page-79-2) [\[TPS\\_BSWMDT\\_04107\]](#page-99-0)

[\[TPS\\_BSWMDT\\_04108\]](#page-110-0) [\[TPS\\_BSWMDT\\_04109\]](#page-111-0)

[\[TPS\\_BSWMDT\\_04110\]](#page-246-0) [\[TPS\\_BSWMDT\\_04111\]](#page-247-0) [\[TPS\\_BSWMDT\\_04112\]](#page-247-1)

<span id="page-20-6"></span>**[RS\_BSWMD\_00065]** Provide Rapid Prototyping

Support

<span id="page-20-3"></span>**[RS\_BSWMD\_00066]** BSW inter-partition client-server

<span id="page-20-4"></span>**[RS\_BSWMD\_00067]** BSW inter-partition

<span id="page-20-1"></span>*[RS\\_BSWMD\\_00028,](#page-17-0) [RS\\_BSWMD\\_00029\)](#page-17-1)*

*[\(RS\\_BSWMD\\_00015,](#page-16-3) [RS\\_BSWMD\\_00016\)](#page-16-4)*

<span id="page-20-2"></span>*[RS\\_BSWMD\\_00048\)](#page-18-0)*

21 of 325

<span id="page-20-5"></span>**[RS\_BSWMD\_00068]** BSW Service Execution on

<span id="page-20-7"></span>**[RS\_BSWMD\_00069]** Configuration for production

errors

<span id="page-20-0"></span>together with other documents as listed in the following:

communication

sender-receiver communication

errors and extended production

Some input requirements cannot (or not completely) be traced down to single specification items found in this document. They are satisfied by BSWMDT in a general way

**[TPS\_BSWMDT\_04126] General meta-model methodology** dThese requirements are implicitly fulfilled because the BSWMDT follows the general methodology of the AUTOSAR meta-model defined in [\[1\]](#page-10-0) and [\[8\]](#page-10-7). c*[\(RS\\_BSWMD\\_00008,](#page-16-1)*

**[TPS\_BSWMDT\_04076] ECUC features** dThese requirements are fulfilled by BSWMDT in general due to the possibility of linking ECU configuration artifacts with a BSWMD. For the specific features see [\[11\]](#page-10-10). c*[\(RS\\_BSWMD\\_00013,](#page-16-2)*

**[TPS\_BSWMDT\_04077] Timing requirements and guarantees** dThese requirements are fulfilled by the Specification of Timing Extensions, see [\[12\]](#page-10-11) due to the fact, that timing models can be linked to a BSWMD. The BSWMDT supports this by the specification of meta-model elements for execution time values. c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Local or Remote Partition

<span id="page-21-0"></span>**3 Use Cases and Modeling Approach**

in this document as a synonym for all three types of artifacts.

There are several possible use cases for the BSWMDT. The following uses cases can be applied for BSW modules (ICC3 conformance class) or for BSW clusters (ICC2 conformance class) and for libraries. For convenience we often use the word "module"

A library can be seen as a special kind of module which provides services to be used within the basic or application software and which are accessed via direct function calls. Thus the following use cases can also be applied to a library. The main difference between a library and a "normal" BSW module is, that library services can directly be called from application SWCs without going via the RTE. As a consequence, there will be certain restrictions on the model elements which can be used for libraries, e.g. a library should not have scheduled functions. However, these restrictions are currently

• The BSWMDT can be used to *specify* a BSW module or cluster (or a set of those) in terms of interfaces and dependencies before it is actually implemented. Details of the internal behavior and implementation are not filled out for this use case. Since the BSWMDT includes variation points, several variants of a BSW module or cluster can be described by a single specification (for details see chapter [11\)](#page-197-0). According to the Methodology [\[4\]](#page-10-3), artifacts on this level are delivered as **BSW**

• The BSWMDT can be used as input for a *conformance test* which tests the conformance of the product (a module, cluster or library) with respect to the AUTOSAR standard. In other words this means that for a conformance test the BSWMD must be usable as an ICS (implementation conformance statement). See [12](#page-203-0) for details. According to the Methodology, artifacts on this level are delivered as **BSW Module ICS Bundle**. Note that this delivery has to be distinguished from the following one (the BSW Module Delivered Bundle) because

• The BSWMDT can be used to describe an *actually implemented* BSW module or cluster delivered to the integrator of an AUTOSAR ECU. It will contain details of the internal behavior, the implementation and constraints w.r.t. the specification. Especially, there may be more than one implementation (for example for different processors) which have the same specification. According to the Methodology, artifacts on this level are part of a **BSW Module Delivered Bundle** as a result of the activity **Develop BSW Module** (the same delivery also contains the code, as

• The BSWMDT does not only serve as an "upstream" template - i.e. as a format for information provided prior to ECU configuration time - but certain parts of the BSWMD can be used by the *integrator* to add further information or adjust information which was not available at the delivery time of the module. In

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Design Bundle** as a result of the activity **Design Basic Software**.

conformance tests require completely configured software.

far it is not generated during integration).

<span id="page-21-1"></span>**3.1 Use Cases**

not formalized.

22 of 325

the Methodology, artifacts on this level are part of the **BSW Module Integration Bundle** and they are created or refined during the activity **Integrate Software**

This use case includes for example adding documentation about the actual resource consumption and adding information in response to the needs of software components and other BSW modules integrated on the ECU (see chapter [5.4\)](#page-45-0).

• Similar to the last case, the BSWMDT allows to add data which are generated from the 'upstream" descriptions in order to support measurement and calibration

• The source code which implements the RTE and the BSW Scheduler is typically generated completely during ECU integration. Therefore the parts of the BSWMD which documents the implementation of this code (e.g. version information, memory sections, data structures for calibration support), shall be generated or updated by the RTE generator (see [\[13\]](#page-10-12) for mandatory parts to be generated).

Details of the work flow for the different use cases are not in the scope of this document (please refer to [\[4\]](#page-10-3)), but the information to be provided in these various steps influences

There is only limited use for the BSWMDT to describe software according to ICC1 conformance class, because in this case the complete BSW (including RTE) on an ECU consists of one single cluster, so that no interfaces or dependencies within the BSW can be described by this template, which means that the relevant parts of the template will be empty. However, even in this case the BSWMDT may be used to document implementation aspects (e.g. the required compiler, resource consumption

The meta-model of the BSWMDT consists of three abstraction layers similar to the SWCT. This approach allows for a better reuse of the more abstract parts of the de-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**for ECU**.

tools (see chapter [10\)](#page-159-0).

the meta-model of the BSWMDT.

or vendor specific configuration parameters).

scription. An overview is shown in Figure [3.1.](#page-23-0)

<span id="page-22-0"></span>**3.2 Three Layer Approach**

23 of 325

InternalBehavior

Implementation

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswInternalBehavior

«atpSplitable»

+internalBehavior 0..\*

BswImplementation

**Figure 3.1: Three Layers of the BSW Module Description**

The upper layer, the [BswModuleDescription](#page-29-2), contains the specification of all the

The middle layer, the [BswInternalBehavior](#page-64-0), contains a model of some basic activity inside the module. This model defines the requirements of the module for the configuration of the OS and the BSW Scheduler. There may be several different instances of [BswInternalBehavior](#page-64-0) based on the same [BswModuleDescription](#page-29-2) (even on the same CPU, for example several drivers adhering to the same [BswMod](#page-29-2)[uleDescription](#page-29-2)). The term "behavior" has been chosen in analogy to a similar term in the SWCT. Note that it is restricted only to the scheduling behavior here and does

The bottom layer, the [BswImplementation](#page-114-0) contains information on the individual code. Again, there may be several instances of [BswImplementation](#page-114-0) for the same

The usage of splitable aggregations resp. references between these layers instead of "ordinary" aggregations allows for more flexibility in the XML artifacts: If for example the [BswInternalBehavior](#page-64-0) would aggregate [BswImplementation](#page-114-0), a concrete XML artifact of a [BswInternalBehavior](#page-64-0) would have to be duplicated for every instance of [BswImplementation](#page-114-0). By using splitable aggregations and references, the layers may be kept in separate files and also the lower layers can be modified in later project phases. This is analog to the inclusion of header files in a C-source file: Several implementation files can share the same header file which typically declares more abstract things as function prototypes and the like. The relation from [BswMod](#page-29-2)[uleDescription](#page-29-2) to [BswInternalBehavior](#page-64-0) is a splitable aggregation instead

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+behavior 1

<span id="page-23-0"></span>+ arReleaseVersion: RevisionLabelString + vendorApiInfix: Identifier [0..1]

provided and required interfaces including the dependencies to other modules.

not describe the algorithmic behavior of the module or cluster.

of a reference for semantical reasons and in analogy to the SWCT.

[BswInternalBehavior](#page-64-0).

24 of 325

BswModuleDescription

+ moduleId: PositiveInteger [0..1]

<span id="page-24-0"></span>**3.3 Several Implementations of the same BSW Module or BSW**

According to the three layer approach, the meta-class [BswModuleDescription](#page-29-2) and an aggregated [BswInternalBehavior](#page-64-0) describe a type of a BSW module or cluster, for which different implementations may exist which are represented by different [BswImplementation](#page-114-0)s (note that the name of the meta-class [BswModuleDescrip](#page-29-2)[tion](#page-29-2) is misleading here, because this meta-class does not contain the complete de-

In case the different implementations of a BSW module or cluster are compiled for different CPUs, the corresponding BSWMDs can be treated as separate artifacts which

In case the implementations are compiled for the same CPU, i.e. are integrated on the same ECU and same address space (for example CAN drivers for several CAN channels), their BSWMDs still should share the [BswModuleDescription](#page-29-2) and (in case it is equal) the [BswInternalBehavior](#page-64-0), but there must be a mechanism to ensure, that the globally visible C symbols derived from the [BswModuleDescription](#page-29-2) and [BswInternalBehavior](#page-64-0) are unique. This is handled with infixes defined in the

Some BSW modules or clusters not only have interfaces to other BSW modules or clusters, but have also more abstract interfaces accessed from Application SW-Cs via the RTE. These BSW modules or clusters can be AUTOSAR Services, part of the ECU

The more abstract interfaces required here are called AUTOSAR Interfaces (see [\[6\]](#page-10-5)

These AUTOSAR Interfaces are described by means of the Software Component Template (SWCT), they consist of ports, port interfaces and their further detailing. The root classes of the SWCT used to describe these elements for BSW modules are [Ser](#page-293-0)[viceSwComponentType](#page-293-0), [EcuAbstractionSwComponentType](#page-275-0) and [ComplexDe](#page-273-0)[viceDriverSwComponentType](#page-273-0) (see [\[6\]](#page-10-5)) which all are derived from [AtomicSwCom-](#page-269-0)

In addition, the function calls from the RTE into these BSW module must be modeled as [RunnableEntity](#page-289-0)-s which are also contained in the SWCT. The root class of the SWCT used to describe the [RunnableEntity](#page-289-0)-s (and a few other things) is called

**[TPS\_BSWMDT\_04000] BSW modules with AUTOSAR Interfaces** d Thus for BSW modules or clusters which can be accessed via AUTOSAR Interfaces there must

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

may share the [BswModuleDescription](#page-29-2) and/or [BswInternalBehavior](#page-64-0).

implementation part of the BSWMDT (see chapters [5.1](#page-32-1) and [7\)](#page-113-0).

<span id="page-24-1"></span>**3.4 Relation to SwComponentType**

Abstraction, or Complex Drivers.

and [\[5\]](#page-10-4)).

[ponentType](#page-269-0).

25 of 325

<span id="page-24-2"></span>[SwcInternalBehavior](#page-300-0).

**Cluster**

scription of a module or cluster).

be an XML-artifact defining an [AtomicSwComponentType](#page-269-0) and an [SwcInternal-](#page-300-0)[Behavior](#page-300-0) *in addition* to the BSWMD. c*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00039,](#page-17-2)*

These additional descriptions are required to generate the RTE. Note that in the case of AUTOSAR Services the content of these additional descriptions can vary between different ECUs (for example due to the number of ports the RTE has to create for an AUTOSAR Service) and thus must be created per ECU. The detailed steps for creating

In order to trace the dependencies between these additional SWCT descriptions and the associated BSWMD, there is a mapping between the classes [SwcInternalBe-](#page-300-0)

Due to the usage of two different templates for the description of modules mentioned above (i.e. those which have ports for connection to the application software) there is a certain ambiguity how to described the scheduling: With the help of an event model defined in the BSWMDT (see chapter [6](#page-61-0) in this document) or with an event model defined in the [SwcInternalBehavior](#page-300-0) of the SWCT. The two different event models result in different interfaces toward the RTE (the BSW-Scheduler-style C-interfaces resp. the SWC-style C-interfaces which are both generated during RTE contract phase). For the standardized AUTOSAR Services defined up to now the SWC-style interfaces are only used for function calls directly related to communication via ports, whereas for e.g. cyclic events the BSW-Scheduler interfaces shall be used. Note, that there is no such rule for the BSW parts which are not standardized (ECU Abstraction and Complex

Another special case arises when the BSW Scheduler or an interrupt routine triggers a cyclic function which then has to call into the RTE in order to access an SWC. In order to generate the RTE API with the means of the current SWCT, it is required to specify

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

a [RunnableEntity](#page-289-0) in this case even if it is not triggered by an RTE event.

[havior](#page-300-0) and [BswInternalBehavior](#page-64-0), see chapter [6.11](#page-103-0) for details.

*[RS\\_BSWMD\\_00055,](#page-19-0) [RS\\_BSWMD\\_00058\)](#page-19-1)*

these artifacts are described in [\[6\]](#page-10-5).

Drivers).

26 of 325

<span id="page-26-0"></span>**4 BSW Module Description Overview**

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription + moduleId: PositiveInteger [0..1]

InternalBehavior

BswInternalBehavior

«atpSplitable»

+internalBehavior 0..\*

*[\(RS\\_BSWMD\\_00001\)](#page-16-5)*

27 of 325

the BswModuleDescription.

Figure [4.1](#page-26-2) and the following class table show all the relations of the BSWMDT top layer,

«atpVariation,atpSplitable» +providedModeGroup

+targetModuleRef

0..1

«atpVariation,atpSplitable» +requiredModeGroup

0..\*

0..\*

+bswModuleDependency

+implementedEntry

+bswModuleDocumentation

+expectedEntry 0..\*

0..\*

0..\*

0..1

«atpVariation,atpSplitable»

«atpUriDef,atpVariation»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+requiredClientServerEntry

<span id="page-26-2"></span>+arTypedPerInstanceMemory «atpVariation,atpSplitable» 0..\*

**Figure 4.1: BSW Module Description Overview**

<span id="page-26-1"></span>**[TPS\_BSWMDT\_04079] Usage of module [shortName](#page-288-0)** d For a standardized module of ICC3 conformance class the [BswModuleDescription](#page-29-2).[shortName](#page-288-0) shall be chosen identical to the module abbreviation (resp. library abbreviation) defined in [\[14\]](#page-10-13). c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-26-3"></span>In addition, the [BswModuleDescription](#page-29-2) contains an attribute [moduleId](#page-30-0):

+providedClientServerEntry

+releasedTrigger 0..\*

+requiredTrigger 0..\*

0..\*

0..\*

+providedData 0..\*

+requiredData 0..\* AUTOSAR CP Release 4.4.0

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

BswModuleDependency + targetModuleId: PositiveInteger [0..1]

Trigger + swImplPolicy: SwImplPolicyEnum [0..1]

BswModuleClientServerEntry + isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1]

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1]

**[constr\_4019] BSW module identifier** d [BswModuleDescription](#page-29-2).[moduleId](#page-30-0) shall refer to the identifier of the standardized AUTOSAR modules according to [\[14\]](#page-10-13), if appli-

<span id="page-27-1"></span>**[TPS\_BSWMDT\_04071] Usage of module identifier and category** d In any case, this identifier in the BSWMD shall be used to document the relation of an artifact to the standard and thus is a useful information for the conformance test. In addition to this, the generic [category](#page-281-0) attribute (inherited from [Identifiable](#page-281-1)) shall be used for a general classification of a [BswModuleDescription](#page-29-2) as shown in the following table. This allows to check for constraints. c*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00014,](#page-16-6)*

<span id="page-27-7"></span>**[constr\_4020] Categories of [BswModuleDescription](#page-29-2)** d Only categories listed in

**Table 4.1: BSWMD Categories**

<span id="page-27-0"></span>**[TPS\_BSWMDT\_04001] Attaching [SwComponentDocumentation](#page-294-0) to a BSWMD** dIt is possible to attach documentation to a [BswModuleDescription](#page-29-2) by using the metaclass [SwComponentDocumentation](#page-294-0). This uses the same concept as the documentation for software components and is described in detail in [\[6\]](#page-10-5).c*[\(RS\\_BSWMD\\_00001,](#page-16-5)*

The meta-class [BswModuleEntry](#page-33-1) describes a single C-function prototype (see chap-

<span id="page-27-2"></span>**[TPS\_BSWMDT\_04002] Provision of [BswModuleEntry](#page-33-1)** dThe interface exported by a [BswModuleDescription](#page-29-2) is the set of [implementedEntry](#page-30-1)-s provided for the usage by other modules (including "main"-functions called by the BSW Scheduler). c

**[TPS\_BSWMDT\_04153] Usage of [BswModuleEntry](#page-33-1)** dThe interface required by a [BswModuleDescription](#page-29-2) is the set of [expectedEntry](#page-29-3)-s implemented by other

<span id="page-27-3"></span>**[TPS\_BSWMDT\_04130] Linkage of [BswModuleEntry](#page-33-1)** d[BswModuleEntry](#page-33-1) referenced as [implementedEntry](#page-30-1) by one [BswModuleDescription](#page-29-2) and a [BswMod](#page-33-1)[uleEntry](#page-33-1) referenced as [expectedEntry](#page-29-3) by another [BswModuleDescription](#page-29-2) are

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

28 of 325

ter [5.1\)](#page-32-1) and is used here as follows:

<span id="page-27-4"></span>*[\(RS\\_BSWMD\\_00039,](#page-17-2) [RS\\_BSWMD\\_00041\)](#page-18-2)*

matching if one of the following applies:

modules. c*[\(RS\\_BSWMD\\_00039,](#page-17-2) [RS\\_BSWMD\\_00041\)](#page-18-2)*

• The identical [BswModuleEntry](#page-33-1) is referenced

according to the standard Complex Drivers all have the same identifier.

<span id="page-27-6"></span>*category Explanation*

differently from the ones given in [\[14\]](#page-10-13). c*()*

• the 2 [BswModuleEntry](#page-33-1).[shortName](#page-288-0)s are identical.

<span id="page-28-1"></span>**[constr\_4093] Entries linked to [BswModuleEntry](#page-33-1)s shall have compatible signature** d Matching [BswModuleEntry](#page-33-1)s according to [\[TPS\\_BSWMDT\\_04130\]](#page-27-3) are com-

• when the [returnType](#page-34-0)s are defined, the [SwServiceArg](#page-37-2)s in the role [return-](#page-34-0)

<span id="page-28-2"></span>**[constr\_4094] compatibility of [SwServiceArg](#page-37-2) in role [returnType](#page-34-0)** d [SwSer-](#page-37-2)

<span id="page-28-3"></span>**[constr\_4095] Compatibility of [SwServiceArg](#page-37-2) in role [argument](#page-33-2)** d [SwSer-](#page-37-2)

<span id="page-28-4"></span>**[constr\_4096] Matching [BswModuleEntry](#page-33-1)s should have compatible attributes** d Matching [BswModuleEntry](#page-33-1)s according to [\[TPS\\_BSWMDT\\_04130\]](#page-27-3) should be defined

<span id="page-28-0"></span>**[TPS\_BSWMDT\_04004] [BswModuleDescription](#page-29-2).[providedModeGroup](#page-30-2)** dWith the optional attribute [providedModeGroup](#page-30-2) a BSW module can provide a set of modes (mode group) in order to control other BSW modules which in turn

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• both define the same number of compatible arguments in same order

[viceArg](#page-37-2) in role [returnType](#page-34-0) are compatible if they are identically typed c*()*

c*[\(RS\\_BSWMD\\_00039,](#page-17-2) [RS\\_BSWMD\\_00041\)](#page-18-2)*

patible if the following condtions are fullfilled:

[viceArg](#page-37-2) in role [returnType](#page-34-0) are compatible if:

• if both do have the same [shortName](#page-288-0)

[Type](#page-34-0) shall be compatible

• they are identically typed

with identical values of the attributes

• [executionContext](#page-33-4)

• [swServiceImplPolicy](#page-34-3)

• [callType](#page-33-3)

• [isReentrant](#page-33-5)

• [serviceId](#page-34-2)

• [isSynchronous](#page-34-1)

• [bswEntryKind](#page-33-6)

c*()*

and

c*()*

c*()*

29 of 325

• both or neither of them define a [returnType](#page-34-0)

have to declare a corresponding [requiredModeGroup](#page-31-0).c*[\(RS\\_BSWMD\\_00054,](#page-19-2)*

<span id="page-29-1"></span>**[TPS\_BSWMDT\_04005] [BswModuleDescription](#page-29-2).[releasedTrigger](#page-30-3)** dWith the optional attribute [releasedTrigger](#page-30-3) a BSW module can declare a trigger which it releases. A trigger is used to raise events in other BSW modules which in turn have to

<span id="page-29-0"></span>**[TPS\_BSWMDT\_04006] [BswModuleDescription](#page-29-2).[internalBehavior](#page-30-4)** dBy the aggregation of class [BswInternalBehavior](#page-64-0) in [BswModuleDescription](#page-29-2) it is possible to add scheduling aspects to the description.c*[\(RS\\_BSWMD\\_00030,](#page-17-4)*

The declaration of function calls, dependencies, triggers and modes make up the interface of a module or cluster to be used for communication among modules on the same

For communication between partition and/or core boundaries, additional declarations

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-288-1)*

<span id="page-29-3"></span>expectedEntry [BswModuleEntry](#page-33-1) \* ref Indicates an entry which is required by this module.

5

— AUTOSAR CONFIDENTIAL —

<span id="page-29-2"></span>In case it describes a BSW module, the short name of this element equals the name of the BSW module.

<span id="page-29-4"></span>[BswModuleDependency](#page-46-0) \* aggr Describes the dependency to another BSW module.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

xml.sequenceOffset=20

Point.shortLabel

Label

xml.sequenceOffset=6

0..1 aggr This adds a documentation to the BSW module.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=bswModuleDocumentation, variation

Replacement of outgoingCallback / requiredEntry.

**Tags:** atp.Splitkey=expectedEntry, variationPoint.short

declare a corresponding [requiredTrigger](#page-31-1).c*[\(RS\\_BSWMD\\_00057\)](#page-19-4)*

memory and processor core. The details are described in chapter [5.](#page-32-0)

*[RS\\_BSWMD\\_00056\)](#page-19-3)*

*[RS\\_BSWMD\\_00046\)](#page-18-3)*

bswModule Dependency

bswModule Documentation

30 of 325

are required, see chapter [5.6](#page-51-0)

*Class* **BswModuleDescription**

For [BswInternalBehavior](#page-64-0) see chapter [6.](#page-61-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

*Attribute Type Mul. Kind Note*

<span id="page-29-5"></span>[SwComponent](#page-294-0) [Documentation](#page-294-0)

*Note* Root element for the description of a single BSW module or BSW cluster.

**Tags:** atp.recommendedPackage=BswModuleDescriptions

called by other modules. This includes "main" functions,

Replacement of providedEntry / expectedCallback.

ModuleDescription can be distributed over several physical files. Therefore the aggregation is «atpSplitable».

AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally chosen.

which can be called from another parition or core.This entry is declared locally to this context and will be connected to the requiredClientServerEntry of another or the same module via the configuration of the BSW

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

module or cluster. It can be connected to the required ModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via ports by an associated ServiceSwComponentType, EcuAbstraction SwComponentType or ComplexDeviceDriverSw

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated ServiceSwComponentType, Ecu

5

order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData of another or the same module via the configuration of the BSW Scheduler.

interrupt routines, and callbacks.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=implementedEntry, variation

vh.latestBindingTime=preCompileTime

4

<span id="page-30-4"></span>internalBehavior [BswInternalBehavior](#page-64-0) \* aggr The various BswInternalBehaviors associated with a Bsw

<span id="page-30-0"></span>moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by the

<span id="page-30-6"></span>providedData [VariableDataPrototype](#page-102-0) \* aggr Specifies a data prototype provided by this module in

<span id="page-30-3"></span>releasedTrigger [Trigger](#page-45-2) \* aggr A Trigger released by this module or cluster. It can be

5

— AUTOSAR CONFIDENTIAL —

[BswModuleEntry](#page-33-1) \* ref Specifies an entry provided by this module which can be

Point.shortLabel

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=65

**Tags:** xml.sequenceOffset=5

Scheduler.

\* aggr Specifies that this module provides a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

\* aggr A set of modes which is owned and provided by this

xml.sequenceOffset=45

xml.sequenceOffset=55

ComponentType.

xml.sequenceOffset=25

*Class* **BswModuleDescription**

[BswModuleClientServer](#page-52-1)

[ModeDeclarationGroup](#page-41-0)

[Prototype](#page-41-0)

<span id="page-30-5"></span>[Entry](#page-52-1)

<span id="page-30-1"></span>implemented Entry

providedClient ServerEntry

<span id="page-30-2"></span>providedMode Group

31 of 325

4 AbstractionSwComponentType or ComplexDeviceDriver

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

4

<span id="page-31-3"></span>requiredData [VariableDataPrototype](#page-102-0) \* aggr Specifies a data prototype required by this module in oder

<span id="page-31-1"></span>requiredTrigger [Trigger](#page-45-2) \* aggr Specifies that this module or cluster reacts upon an

**Table 4.2: BswModuleDescription**

— AUTOSAR CONFIDENTIAL —

SwComponentType.

xml.sequenceOffset=35

xml.sequenceOffset=50

xml.sequenceOffset=60

xml.sequenceOffset=30

xml.sequenceOffset=40

BswScheduler.

BswScheduler.

Scheduler.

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

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

which can be implemented on another parition or core.This entry is declared locally to this context and will be connected to the providedClientServerEntry of another or the same module via the configuration of the BSW

*Class* **BswModuleDescription**

<span id="page-31-2"></span>[Entry](#page-52-1)

[BswModuleClientServer](#page-52-1)

[ModeDeclarationGroup](#page-41-0)

[Prototype](#page-41-0)

requiredClient ServerEntry

<span id="page-31-0"></span>requiredMode Group

32 of 325

This chapter describes the meta-model elements which are used to define the interface level of a BSW module: The description of [implementedEntry](#page-30-1)-s, [expectedEn](#page-29-3)[try](#page-29-3)-s, declaration of mode groups, declaration of triggers, dependencies from other

<span id="page-32-2"></span>**[TPS\_BSWMDT\_04007] [BswModuleEntry](#page-33-1)** dThe meta-class [BswModuleEntry](#page-33-1) is used to model the signature of a C-function callc*[\(RS\\_BSWMD\\_00011,](#page-16-7) [RS\\_BSWMD\\_00038,](#page-17-5) [RS\\_BSWMD\\_00041,](#page-18-2) [RS\\_BSWMD\\_00042\)](#page-18-4)*, see figure [5.1.](#page-32-3)

«atpVariation»

«enumeration» SwServiceImplPolicyEnum

+functionPointerSignature

 standard inline macro inlineConditional

0..1

+swDataDefProps

0..1

modules and the interfaces for inter-partition communication.

ARElement AtpBlueprint AtpBlueprintable

BswModuleEntry + bswEntryKind: BswEntryKindEnum [0..1]

+ swServiceImplPolicy: SwServiceImplPolicyEnum

+ executionContext: BswExecutionContext + functionPrototypeEmitter: NameToken [0..1]

> AtpBlueprint AtpBlueprintable BaseType

ImplementationDataType + dynamicArraySizeProfile: String [0..1] + isStructWithOptionalElement: Boolean [0..1] + typeEmitter: NameToken [0..1]

«atpVariation»

0..\* {ordered}

+subElement

33 of 325

A

+baseType 0..1

0..1

+swPointerTargetProps

AbstractImplementationDataType

+ isOptional: Boolean [0..1] «atpVariation»

+ arraySize: PositiveInteger [0..1]

«enumeration» BswCallType regular callback interrupt scheduled callout

SwPointerTargetProps + targetCategory: Identifier [0..1]

SwBaseType

+ callType: BswCallType

+ isReentrant: Boolean + isSynchronous: Boolean + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

«enumeration» BswExecutionContext

 task interruptCat1 interruptCat2 hook unspecified

<span id="page-32-0"></span>**5 BSW Interface**

<span id="page-32-1"></span>**5.1 BSW Module Entry**

AUTOSAR CP Release 4.4.0

Identifiable

SwServiceArg

ArgumentDirectionEnum

+swDataDefProps 0..1

+ direction:

+argument 0..\* {ordered}

+returnType 0..1

[0..1]

«atpVariation» SwDataDefProps + additionalNativeTypeQualifier: NativeDeclarationString

+ swCalibrationAccess: SwCalibrationAccessEnum [0..1] + swImplPolicy: SwImplPolicyEnum [0..1] + swIntendedResolution: Numerical [0..1] + swInterpolationMethod: Identifier [0..1] + swIsVirtual: Boolean [0..1] «atpVariation»

«atpVariation»

+subElement 0..\* {ordered}

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+ displayFormat: DisplayFormatString [0..1] + displayPresentation: DisplayPresentationEnum [0..1]

+ swValueBlockSize: Numerical [0..1] + swValueBlockSizeMult: Numerical [0..\*] {ordered}

> +swDataDefProps 0..1

[0..1]

AbstractImplementationDataTypeElement

**Figure 5.1: Details of meta-class BswModuleEntry**

— AUTOSAR CONFIDENTIAL —

<span id="page-32-3"></span>ImplementationDataTypeElement

+ arraySizeHandling: ArraySizeHandlingEnum [0..1] + arraySizeSemantics: ArraySizeSemanticsEnum [0..1] + stepSize: Float [0..1] + swAlignment: AlignmentType [0..1]

The attributes of meta-class [BswModuleEntry](#page-33-1) are shown in the following table. The attribute [serviceId](#page-34-2) is used to identify the C-function and thus is an important infor-

**[constr\_4013] BSW service identifier** d For Standardized Interfaces, this identifier is defined in the AUTOSAR Software Specification (SWS) of the module. In case the C-function prototype represented by the entry is not standardized, it still can be used

<span id="page-33-0"></span>**[TPS\_BSWMDT\_04156] Usage of [functionPrototypeEmitter](#page-33-7)** dIf attribute [functionPrototypeEmitter](#page-33-7) is set to "RTE" the RTE shall generate the function prototypes in the Module Interlink Header File. If the attribute is set to any other value or does not exist, the BSW module shall generate and provide the prototype in its header file(s). c*[\(RS\\_BSWMD\\_00011,](#page-16-7) [RS\\_BSWMD\\_00038,](#page-17-5) [RS\\_BSWMD\\_00041,](#page-18-2)*

*Note* This class represents a single API entry (C-function prototype) into the BSW module or cluster.

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-281-1)*, *Multilanguage*

<span id="page-33-6"></span>bswEntryKind [BswEntryKindEnum](#page-34-4) 0..1 attr This describes whether the entry is concrete or abstract.

<span id="page-33-3"></span>callType [BswCallType](#page-36-1) 1 attr The type of call associated with this service.

<span id="page-33-5"></span>isReentrant [Boolean](#page-272-0) 1 attr Reentrancy from the viewpoint of function callers:

5

— AUTOSAR CONFIDENTIAL —

<span id="page-33-1"></span>The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules for "infixes" apply, see description of class

[SwServiceArg](#page-37-2) \* aggr An argument belonging to this BswModuleEntry.

concrete.

[BswExecutionContext](#page-34-5) 1 attr Specifies the execution context which is required (in case

NameToken 0..1 attr This attribute is used to control the generation of function

**Stereotypes:** atpVariation

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=30

xml.sequenceOffset=45

**Tags:** vh.latestBindingTime=blueprintDerivationTime

If the attribute is missing the entry is considered as

of entries into this module) or guaranteed (in case of entries called from this module) for this service.

prototypes. If set to "RTE", the RTE generates the function prototypes in the Module Interlink Header File.

before the service has finished.

before is has finished.

**Tags:** xml.sequenceOffset=15

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• True: Enables the service to be invoked again,

• False: It is prohibited to invoke the service again

optionally, but its value must differ from the standardized ones. c*()*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.recommendedPackage=BswModuleEntrys

*Referrable*, *PackageableElement*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

BswImplementation.

<span id="page-33-8"></span>mation for an AUTOSAR conformance test.

*[RS\\_BSWMD\\_00042\)](#page-18-4)*

<span id="page-33-2"></span>argument (ordered)

<span id="page-33-4"></span>execution Context

<span id="page-33-7"></span>function Prototype Emitter

34 of 325

*Class* **BswModuleEntry**

• True: This calls a synchronous service, i.e. the service is completed when the call returns. • False: The service (on semantical level) may not

be complete when the call returns.

be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one instance).

non-standardized interfaces, it can optionally be used for

call, inline function or macro. This has to be specified on interface level because it determines the signature of the

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=35

proprietary identification. **Tags:** xml.sequenceOffset=5

call.

<span id="page-34-4"></span>**Table 5.1: BswModuleEntry**

abstract This BswModuleEntry specifies an abstract signature of C-functions. The signature needs to be

<span id="page-34-5"></span>**Table 5.2: BswEntryKindEnum**

*Note* Specifies the execution context required or guaranteed for the call associated with this service.

5

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Interfaces of AUTOSAR basic software. For

1 attr Denotes the implementation policy as a standard function

4

<span id="page-34-1"></span>isSynchronous [Boolean](#page-272-0) 1 attr Synchronicity from the viewpoint of function callers:

<span id="page-34-0"></span>returnType [SwServiceArg](#page-37-2) 0..1 aggr The return type belonging to this bswModuleEntry.

<span id="page-34-2"></span>serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

role Identifier 0..1 attr Specifies the role of the entry in the given context. It shall

*Class* **BswModuleEntry**

<span id="page-34-3"></span>swServiceImpl Policy

[SwServiceImplPolicy](#page-36-2)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

implemented by concrete BswModuleEntrys

concrete This BswModuleEntry specifies a concrete C-function with its signature.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Note* Denotes the mechanism by which the entry into the Bsw module shall be called.

[Enum](#page-36-2)

*Enumeration* **BswEntryKindEnum**

*Enumeration* **BswExecutionContext**

hook Context of an OS "hook" routine always

*Literal Description*

35 of 325

*Literal Description*

4

**Table 5.3: BswExecutionContext**

The RTE and *Basic Software Scheduler* do support the invocation of triggered ExecutableEntity via direct function call in some special cases. Nevertheless it shall be prevented that an [ExecutableEntity](#page-68-1) from a particular execution context calls a triggered ExecutableEntity which requires an execution context with more

**task** Supported Supported Supported Supported **interruptCat2** Supported Supported Supported **interruptCat1** Supported Supported

**unspecified** Supported Supported

**Table 5.4: Possible invocation of [ExecutableEntity](#page-68-1)s by direct function call dependent**

<span id="page-35-4"></span>**[constr\_4086] invocation of [ExecutableEntity](#page-68-1)s by direct function call depen-**

For example, if we take the fourth column in table [5.4](#page-35-0) , the invocation of an [Ex](#page-68-1)[ecutableEntity](#page-68-1) with an interruptCat1 [BswExecutionContext](#page-34-5) can be implemented with a direct function call if the [BswExecutionContext](#page-34-5) of the caller [BswMod-](#page-33-1)

This applies to the invocation of a triggered ExecutableEntity by the SchM\_Trigger, SchM\_ActMain or Rte\_Trigger APIs, or to the invocation of an OnEntry ExecutableEntity, OnTransition ExecutableEntity, OnExit ExecutableEntity or mode switch acknowledge ExecutableEntity by the SchM\_Switch or Rte\_Switch APIs. For more information about the technical terms

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[uleEntry](#page-33-1) is set to task, interruptCat2, or interruptCat1.

<span id="page-35-2"></span><span id="page-35-1"></span><sup>1</sup>The execution context of a [RunnableEntity](#page-289-0) is considered as task <sup>2</sup>The execution context of a [RunnableEntity](#page-289-0) is considered as task

callee's [BswExecutionContext](#page-34-5)[2](#page-35-2)

**task interruptCat2 interruptCat1 hook unspecified**

*Enumeration* **BswExecutionContext** interruptCat1 CAT1 interrupt context always

<span id="page-35-3"></span>task Task context always

<span id="page-35-0"></span>.9 caller's [BswExecution-](#page-34-5)

**from [BswExecutionContext](#page-34-5)**

**dent from [BswExecutionContext](#page-34-5)** d

[Context](#page-34-5)[1](#page-35-1)

**hook**

refer to [\[13\]](#page-10-12)

c*()*

36 of 325

interruptCat2 CAT2 interrupt context always

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3 unspecified The execution context is not specified by the API **Tags:** atp.EnumerationValue=4

permissions. The table [5.4](#page-35-0) lists the supported combinations.

*Enumeration* **BswCallType**

*Literal Description*

interrupt Interrupt routine

<span id="page-36-3"></span>regular Regular API call

*Literal Description*

<span id="page-36-0"></span>c*()*

37 of 325

scheduled Called by the scheduler

*Enumeration* **SwServiceImplPolicyEnum**

Entry-s).

inline inline service definition.

macro macro service definition.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

<span id="page-36-4"></span>callback Callback (i.e. the caller specifies the signature)

specifies the signature.

<span id="page-36-1"></span>**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=4

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2 standard Standard service and default value, if nothing is defined. **Tags:** atp.EnumerationValue=3

• [callType=](#page-33-3)='interrupt' is not allowed together with [executionContext=](#page-33-4)='task' or =='hook'

• [callType=](#page-33-3)='scheduled' is not allowed together with

• other combinations of these two enums are allowed

the following constraint holds for its attributes:

*Package* M2::MSR::DataDictionary::ServiceProcessTask

*Note* Denotes the mechanism by which the entry into the Bsw module shall be called.

callout Callout - provide defined means to extend the functionality of an existing module. In this case caller

<span id="page-36-2"></span>**Table 5.5: BswCallType**

*Note* This specifies the legal values for the implementation policies for services (in AUTOSAR: BswModule

inlineConditional The service (in AUTOSAR: BswModuleEntry) is implemented in a way that it either resolves to an

**Table 5.6: SwServiceImplPolicyEnum**

<span id="page-36-5"></span>**[constr\_4014] Call type and execution context** d Within a given [BswModuleEntry](#page-33-1),

[executionContext=](#page-33-4)='interruptCat1' or =='interruptCat2'

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

inline function or to a standard function depending on conditions set at a later point in time. This could be handled by using the AUTOSAR compiler abstraction macros (INLINE, LOCAL\_INLINE) and/or by further compiler switches depending on ECU configuration values.

**[TPS\_BSWMDT\_04008] C-symbol of [BswModuleEntry](#page-33-1)** dThe [shortName](#page-288-0) of a [BswModuleEntry](#page-33-1) shall be equal to the name of the C-function implementing it, with one exception: In case of several instances of the same module (e.g. several CAN drivers) on a single CPU, the C-function names must be made unique by inserting additional characters called "infixes". Since each BSW module instance is implemented by a separate piece of code, the infixes are defined as part of each single BswImplementation of the providing module.c*[\(RS\\_BSWMD\\_00039,](#page-17-2) [RS\\_BSWMD\\_00040\)](#page-18-5)* For

As a result, also the code of a module requiring a [BswModuleEntry](#page-33-1) with infixes needs some adjustment, but this adjustment can be made only at integration time. Currently there is no standardized mechanisms for this task in AUTOSAR, but it can be solved with vendor specific configuration parameters (of the requiring modules) whose values are set at integration time according to the infixes of the actually providing modules.

<span id="page-37-0"></span>**[TPS\_BSWMDT\_04009] Usage of [SwServiceArg](#page-37-2)** dClass [SwServiceArg](#page-37-2) [3](#page-37-3)

used to declare the properties of the function arguments as well as of the return type. c*[\(RS\\_BSWMD\\_00039,](#page-17-2) [RS\\_BSWMD\\_00040,](#page-18-5) [RS\\_BSWMD\\_00041,](#page-18-2)*

*Note* Specifies the properties of a data object exchanged during the call of an SwService, e.g. an argument or

The SwServiceArg can also be used in the argument list of a C-macro. For this purpose the category shall be set to "MACRO". A reference to implementationDataType can optional be added if the actual

reasons.

"out".

swArraysize ValueList 0..1 aggr This turns the argument of the service to an array.

[SwDataDefProps](#page-295-0) 0..1 aggr Data properties of this SwServiceArg.

**Table 5.7: SwServiceArg**

<span id="page-37-3"></span><span id="page-37-1"></span><sup>3</sup>[SwServiceArg](#page-37-2) and its attributes belong to the meta-model part re-engineered from MSR-SW. This subset of MSR-SW is defined by the AUTOSAR meta-model and the XML schema published as part of an AUTOSAR release. The relevant classes are shown as green in the class diagrams. See [\[6\]](#page-10-5) and [\[15\]](#page-10-14)

— AUTOSAR CONFIDENTIAL —

0..1 attr Specifies the direction of the data transfer. The direction

direction of formal arguments in C.

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

shall indicate the direction of the actual information that is being consumed by the caller and/or the callee, not the

The attribute is optional for backwards compatibility

For example, if a pointer is used to pass a memory address for the expected result, the direction shall be

If a pointer is used to pass a memory address with content to be read by the callee, its direction shall be "in".

details see [7.](#page-113-0)

*[RS\\_BSWMD\\_00042\)](#page-18-4)*

*Class* **SwServiceArg**

<span id="page-37-5"></span>direction [ArgumentDirection](#page-39-1) [Enum](#page-39-1)

<span id="page-37-4"></span>swDataDef Props

for more explanation.

38 of 325

*Package* M2::MSR::DataDictionary::ServiceProcessTask

argument has an implementationDataType. *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

<span id="page-37-2"></span>a return value.

AUTOSAR CP Release 4.4.0

is

of a function pointer definition. Primary use case: function

• In case of a data pointer, it shall specify the category of the referenced data.

• In case of a function pointer, it could be used to denote the category of the referenced Bsw ModuleEntry. Since currently no categories for BswModuleEntry are defined it will be empty.

pointer passed as argument to other function.

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=5

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[TPS\_BSWMDT\_04010] [SwServiceArg](#page-37-2).[swDataDefProps](#page-37-4).[implementation-](#page-296-0)[DataType](#page-296-0)** d shall be used to relate the data definition to a reusable type definition (corresponds to a C typedef). Because [ImplementationDataType](#page-282-0) is an [AREle](#page-266-2)[ment](#page-266-2) and itself contains [SwDataDefProps](#page-295-0), it is possible to declare the required data properties as part of an [ImplementationDataType](#page-282-0) and reuse it as a data type by

[ImplementationDataTypeElement](#page-283-0) within an [ImplementationDataType](#page-282-0) allows

<span id="page-38-0"></span>**[TPS\_BSWMDT\_04011] [SwServiceArg](#page-37-2).[swDataDefProps](#page-37-4).[swPointerTarget-](#page-298-0)[Props](#page-298-0)** d together with its category (see [\[6\]](#page-10-5)) is used to declare an argument or return type as a pointer to either another data object or to a function: c*[\(RS\\_BSWMD\\_00041,](#page-18-2)*

*Note* This element defines, that the data object (which is specified by the aggregating element) contains a

[SwDataDefProps](#page-295-0) 0..1 aggr The properties of the target data type.

**Table 5.8: SwPointerTargetProps**

A [BswModuleEntry](#page-33-1) can only be used as target of a function pointer ([SwPoint](#page-38-1)[erTargetProps](#page-38-1).[functionPointerSignature](#page-38-2)), if its [swServiceImplPolicy](#page-34-3) is

For more information on [ImplementationDataType](#page-282-0), [SwBaseType](#page-293-1) and the usage of [SwServiceArg](#page-37-2).[category](#page-281-0) in relation to [SwDataDefProps](#page-295-0) see [\[6\]](#page-10-5). Note that due to constraints on [SwServiceArg](#page-37-2).[category](#page-281-0) (the category VALUE is not allowed), it is not possible to base the declaration of [SwServiceArg](#page-37-2) directly on a [SwBaseType](#page-293-1),

— AUTOSAR CONFIDENTIAL —

targetCategory Identifier 0..1 attr This specifies the category of the target:

<span id="page-38-3"></span>**[constr\_4021] Implementation policy of function pointer target** d

i.e. [SwServiceArg](#page-37-2).[swDataDefProps](#page-37-4).[baseType](#page-296-1) must never be set.

<span id="page-38-1"></span>reference to another data object or to a function in the CPU code. This corresponds to a pointer in the

The attributes of this element describe the category and the detailed properties of the target which is

[BswModuleEntry](#page-33-1) 0..1 ref The referenced BswModuleEntry serves as the signature

referring to it. c*[\(RS\\_BSWMD\\_00041,](#page-18-2) [RS\\_BSWMD\\_00042\)](#page-18-4)*

either a data description or a function signature.

*[RS\\_BSWMD\\_00042\)](#page-18-4)*

*Base ARObject*

<span id="page-38-2"></span>functionPointer Signature

swDataDef Props

'standard'. c*()*

39 of 325

*Class* **SwPointerTargetProps**

C-language.

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mul. Kind Note*

to declare composite types (corresponding to C-structs or -arrays).

<span id="page-39-6"></span>Function signatures containing the keyword **void** in C deserve special attention:

In case of an empty return type ("void" in C) the reference [BswModuleEntry](#page-33-1).[return-](#page-34-0)

In case of an empty argument list ("void" in C) no reference [BswModuleEntry](#page-33-1).[argu-](#page-33-2)

Note that nonetheless a [SwBaseType](#page-293-1) exists which represents the **void** type as a

It is only allowed to use the category "MACRO" for [SwServiceArg](#page-37-2) if the owning

Furthermore the usage of category "MACRO" defined in chapter "Data Categories" in [\[6\]](#page-10-5) is restricted to [SwServiceArg](#page-37-2) like defined in [\[constr\\_4087\]](#page-39-2). It is still supported that [BswModuleEntry](#page-33-1) being a macro describes its [SwServiceArg](#page-37-2) with other categories defined in table 5.7 in [\[6\]](#page-10-5) in order to express the assumed type of the return value and

**[TPS\_BSWMDT\_04012] [SwServiceArg](#page-37-2).[direction](#page-37-5)** d allows to declare the direction of data flow c*[\(RS\\_BSWMD\\_00041,](#page-18-2) [RS\\_BSWMD\\_00042\)](#page-18-4)* (the attribute was introduced

used to specify the semantics, especially of pointer arguments.

<span id="page-39-3"></span>inout The argument value is passed to the callee but also passed back from the callee to the caller.

**Table 5.9: ArgumentDirectionEnum**

This value must be chosen compatible to the role and the formal signature of the

<span id="page-39-5"></span>[BswModuleEntry](#page-33-1).[returnType](#page-34-0).[direction](#page-37-5) must not have the value **in** or **inout**. c*()*

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-39-1"></span>• Arguments in ClientServerOperation can have different directions that need to be formally indicated because they have an impact on how the function signature looks like eventually. • Arguments in BswModuleEntry already determine a function signature, but the direction is

[BswModuleEntry](#page-33-1) has its [swServiceImplPolicy](#page-34-3) attribute set to macro.c*()*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

in R4.0.3 and is optional for backwards compatibility reasons):

**[constr\_4056] [BswModuleEntry](#page-33-1) with no [returnType](#page-34-0)** d

<span id="page-39-7"></span>**[constr\_4057] [BswModuleEntry](#page-33-1) with no argument** d

**[constr\_4087] Usage of category "MACRO"** d

[Type](#page-34-0) shall not be set. c*()*

[ment](#page-33-2) shall be set. c*()*

<span id="page-39-2"></span>pointer target.

<span id="page-39-0"></span>macro argument.

*Enumeration* **ArgumentDirectionEnum**

in The argument value is passed to the callee.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1 out The argument value is passed from the callee to the caller. **Tags:** atp.EnumerationValue=2

**[constr\_4052] [BswModuleEntry](#page-33-1) returnType direction** d

*Note* Use cases:

*Literal Description*

<span id="page-39-4"></span>[SwServiceArg](#page-37-2) instance:

40 of 325

**[constr\_4053] [BswModuleEntry](#page-33-1) argument direction** d

[puMethod](#page-273-1) with category TEXTTABLE.

<span id="page-40-0"></span>**5.2 BSW Mode Declaration**

figure [5.2.](#page-41-1) c*[\(RS\\_BSWMD\\_00054,](#page-19-2) [RS\\_BSWMD\\_00056\)](#page-19-3)*

*[RS\\_BSWMD\\_00042\)](#page-18-4)*

41 of 325

c*()*

If [BswModuleEntry](#page-33-1).[argument](#page-33-2).[direction](#page-37-5) has the value **out** or **inout**, the corresponding [BswModuleEntry](#page-33-1).[argument](#page-33-2).[swDataDefProps](#page-37-4) plus eventually referred [ImplementationDataType](#page-282-0) must be such that they result in a pointer declaration.

It is also possible to specify function signatures containing the keyword **enum** in C[4](#page-40-3)

<span id="page-40-1"></span>**[TPS\_BSWMDT\_04091] Function signature containing the keyword enum in C** dThe respective [ImplementationDataType](#page-282-0) or [ImplementationDataType-](#page-283-0)[Element](#page-283-0) has to include the string "enum" in the associated [SwDataDef-](#page-295-0)[Props](#page-295-0).additionalNativeTypeDeclaration and use an associated [Com-](#page-273-1)

Hints: This information can be used by a code generator to create the correct signature. In case this method is applied to generate C-style enums it should be avoided to use the same [CompuMethod](#page-273-1) as input to a generator (for example the RTE generator) that produces preprocessor literals instead. Otherwise, the enumliterals and the preprocessor-literals might get in conflict. c*[\(RS\\_BSWMD\\_00041,](#page-18-2)*

<span id="page-40-2"></span>**[TPS\_BSWMDT\_04013] Usage of [BswModuleDescription](#page-29-2).[providedMode-](#page-30-2)[Group](#page-30-2)** d With the optional attribute [providedModeGroup](#page-30-2) a BSW module can declare one or more [ModeDeclarationGroupPrototype](#page-41-0)s, each defining a set of modes (mode group) which is used to control the activity of other BSW modules. Those other modules which require to be controlled by the mode group, must declare a compatible [ModeDeclarationGroupPrototype](#page-41-0) as attribute [requiredModeGroup](#page-31-0). See

<span id="page-40-3"></span><sup>4</sup>Note that the usage of C-enum types is not allowed for signatures created by the RTE generator.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AUTOSAR CP Release 4.4.0

:

ModeDeclarationGroup + onTransitionValue: PositiveInteger [0..1]

ModeErrorBehavior

<span id="page-41-0"></span>0..1 attr This allows for specifying whether or not the enclosing

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

run-time.

ModeDeclarationGroupPrototype can be measured at

+modeUserErrorBehavior 0..1 +modeManagerErrorBehavior 0..1

+ errorReactionPolicy: ModeErrorReactionPolicyEnum

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1]

«isOfType»

1 {redefines atpType}

+type

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+providedModeGroup

**Figure 5.2: Details of BSW Interfaces for modes**

For the compatibility of [ModeDeclarationGroupPrototype](#page-41-0)s see [\[6\]](#page-10-5) [constr\_1074]. These declarations allow for the appropriate API generation and coordination of mode switches by the BSW Scheduler. Note that the configuration of the BSW Scheduler actually determines which provided mode group is connected to which required one. This makes the specification of the individual module independent of the overall BSW

A [ModeDeclarationGroupPrototype](#page-41-0) is based on a type definition by meta-class [ModeDeclarationGroup](#page-42-0). It is possible to use the same [ModeDeclarationGroup](#page-42-0) within the basic software and for software components above the RTE as well, therefore [ModeDeclarationGroupPrototype](#page-41-0) and [ModeDeclarationGroup](#page-42-0) are part of the CommonStructure package of the meta-model. For more information on the

By aggregation of [ModeErrorBehavior](#page-43-1) a [ModeDeclarationGroup](#page-42-0) can define the behavior of mode managers and/or mode users in case of errors. This is further ex-

*Note* The ModeDeclarationGroupPrototype specifies a set of Modes (ModeDeclarationGroup) which is

5

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.ManifestKind=ExecutionManifest,MachineManifest *Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

+requiredModeGroup

0..\*

0..\*

«enumeration» ModeErrorReactionPolicyEnum

<span id="page-41-1"></span> lastMode defaultMode

setup.

<span id="page-41-2"></span>swCalibration Access

42 of 325

semantics of modes see [\[6\]](#page-10-5).

plained in [\[6\]](#page-10-5), chapter "Mode Error Behavior".

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

provided or required in the given context.

*Attribute Type Mul. Kind Note*

[SwCalibrationAccess](#page-294-1)

[Enum](#page-294-1)

*Class* **ModeDeclarationGroupPrototype**

BswModuleDescription + moduleId: PositiveInteger [0..1] AUTOSAR CP Release 4.4.0

AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

mode is active before any mode switches occurred.

**Tags:** vh.latestBindingTime=blueprintDerivationTime

mode user side (e.g. terminated mode user).

expected by the mode manager in case of errors on the

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode manager).

the RTE generator for programmatically representing a value used for the transition between two statuses.

generating the source code representation of this Mode

Group) supported by a component

**Stereotypes:** isOfType

4

type [ModeDeclarationGroup](#page-42-0) 1 tref The "collection of ModeDeclarations" ( = ModeDeclaration

<span id="page-42-0"></span>**Table 5.10: ModeDeclarationGroupPrototype**

Note that by aggregating [SwCalibrationAccessEnum](#page-294-1) in the role [swCalibra](#page-41-2)[tionAccess](#page-41-2) [ModeDeclarationGroupPrototype](#page-41-0) gains the ability to become measurable. For the constraint on the possible values of [swCalibrationAccess](#page-41-2) please

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-288-1)*

initialMode [ModeDeclaration](#page-42-1) 1 ref The initial mode of the ModeDeclarationGroup. This

modeTransition [ModeTransition](#page-43-2) \* aggr This represents the avaliable ModeTransitions of the

<span id="page-42-1"></span>**Table 5.11: ModeDeclarationGroup**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model.

**Table 5.12: ModeDeclaration**

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

<span id="page-42-2"></span>value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

<span id="page-42-4"></span>[ModeDeclaration](#page-42-1) 1..\* aggr The ModeDeclarations collected in this ModeDeclaration Group.

[ModeErrorBehavior](#page-43-1) 0..1 aggr This represents the ability to define the error behavior

[ModeErrorBehavior](#page-43-1) 0..1 aggr This represents the definition of the error behavior

PositiveInteger 0..1 attr The value of this attribute shall be taken into account by

Declaration.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Stereotypes:** atpVariation

ModeDeclarationGroup

*Class* **ModeDeclarationGroupPrototype**

*Class* **ModeDeclarationGroup**

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Attribute Type Mul. Kind Note*

**Tags:** atp.ManifestKind=ExecutionManifest,MachineManifest

*Attribute Type Mul. Kind Note*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:** atp.ManifestKind=ExecutionManifest,MachineManifest atp.recommendedPackage=ModeDeclarationGroups

refer to [\[6\]](#page-10-5).

mode Declaration

modeManager ErrorBehavior

modeUserError Behavior

<span id="page-42-3"></span>onTransition Value

43 of 325

*Class* **ModeDeclaration**

*[Referrable](#page-288-1)*

the error mode in the context of the enclosing Mode

<span id="page-43-3"></span>which default model shall apply in case an error occurs.

<span id="page-43-1"></span>1 attr This represents the ability to define the policy in terms of

*Class* **ModeTransition**

<span id="page-43-2"></span>DeclarationGroup.

<span id="page-43-5"></span>*[Referrable](#page-288-1)*

*Class* **ModeErrorBehavior**

*Base ARObject*

*Literal Description*

errorReaction Policy

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration *Note* This represents the ability to specify the reaction on a mode error.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

defaultMode This represents the ability to switch to the defaultMode in case of a mode error.

lastMode This represents the ability to keep the last mode in case of a mode error.

*Note* This represents the ability to define the error behavior in the context of mode handling.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[ModeErrorReaction](#page-43-3) [PolicyEnum](#page-43-3)

*Enumeration* **ModeErrorReactionPolicyEnum**

<span id="page-43-6"></span>C-file, the following constraint holds:

<span id="page-43-0"></span>attributes refer to [\[6\]](#page-10-5).

44 of 325

same [shortName](#page-288-0) but different elements. c*()*

*Note* This meta-class represents the ability to describe possible ModeTransitions in the context of a Mode

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

<span id="page-43-4"></span>enteredMode [ModeDeclaration](#page-42-1) 1 ref This represents the entered model of the ModeTransition. exitedMode [ModeDeclaration](#page-42-1) 1 ref This represents the exited mode of the ModeTransition **Table 5.13: ModeTransition**

defaultMode [ModeDeclaration](#page-42-1) 0..1 ref This represents the ModeDeclaration that is considered

**Table 5.14: ModeErrorBehavior**

**Table 5.15: ModeErrorReactionPolicyEnum**

In order to avoid conflicts in generated header files which might be included in the same

**[constr\_4059] Different mode groups referred by a BSWM must have different names** d A [BswModuleDescription](#page-29-2) may not refer to different [ModeDeclara](#page-42-0)[tionGroup](#page-42-0)s (via [requiredModeGroup](#page-31-0) and/or [providedModeGroup](#page-30-2)) having the

The attributes [ModeDeclaration](#page-42-1).[value](#page-42-2) and [ModeDeclarationGroup](#page-42-0).[onTran](#page-42-3)[sitionValue](#page-42-3) and the [category](#page-281-0) of [ModeDeclarationGroup](#page-42-0) allow to determine the generation of source code from the formal definition. For constraints on these

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

DeclarationGroup.

<span id="page-44-2"></span>1 ref This is the corresponding AbstractImplementationData

integer-like" data type.

Type. It shall be modeled along the idea of an "unsigned

**[TPS\_BSWMDT\_04014] [ModeRequestTypeMap](#page-44-2) in BSW** dFurthermore, it is required to define a [ModeRequestTypeMap](#page-44-2) in order to explicitly specify by which data type a

*Note* Specifies a mapping between a ModeDeclarationGroup and an ImplementationDataType. This ImplementationDataType shall be used to implement the ModeDeclarationGroup.

modeGroup [ModeDeclarationGroup](#page-42-0) 1 ref This is the corresponding ModeDeclarationGroup.

**Table 5.16: ModeRequestTypeMap**

<span id="page-44-3"></span>**[constr\_4063] Restrictions of [ModeRequestTypeMap](#page-44-2) in BSW** d For every [Mod](#page-42-0)[eDeclarationGroup](#page-42-0) referenced by a [ModeDeclarationGroupPrototype](#page-41-0) used in a [BswModuleDescription](#page-29-2) a [ModeRequestTypeMap](#page-44-2) shall exist that points to the [ModeDeclarationGroup](#page-42-0) and also to an eligible [ImplementationDataType](#page-282-0).

The [ModeRequestTypeMap](#page-44-2) shall be aggregated by a [DataTypeMappingSet](#page-274-0) which is referenced from the [BswInternalBehavior](#page-64-0) that is aggregated by the [BswMod-](#page-29-2)

Refer to [\[6\]](#page-10-5) for restrictions on the [ImplementationDataType](#page-282-0) that can be used for such a mapping. Since provided and required modes are connected via ECU configuration, it is not possible to check constraints on these [ImplementationDataType](#page-282-0)s

<span id="page-44-1"></span>**[TPS\_BSWMDT\_04015] Usage of [Trigger](#page-45-2) in BSW** dWith the optional attribute [re](#page-30-3)[leasedTrigger](#page-30-3) a BSW module can declare that it releases one or more [Trig](#page-45-2)[ger](#page-45-2)s which are used to trigger events across BSW modules. Other modules which want to react on such a trigger, must declare a compatible [Trigger](#page-45-2) as attribute [requiredTrigger](#page-31-1) (for the compatibility of [Trigger](#page-45-2)s refer to [\[6\]](#page-10-5) [constr\_1038]). These declarations together with the associated event model (see chapter [6.7\)](#page-84-0) allow for the appropriate API generation and coordination by the BSW Scheduler. c

Note that the configuration of the BSW Scheduler actually determines which released trigger is connected to which required one. This makes the specification of the individ-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[ModeDeclarationGroup](#page-42-0) is implemented: c*[\(RS\\_BSWMD\\_00056\)](#page-19-3)*

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Attribute Type Mul. Kind Note*

AbstractImplementation

*Class* **ModeRequestTypeMap**

DataType

*Base ARObject*

[uleDescription](#page-29-2). c*()*

45 of 325

on the level of BSWMDs only.

<span id="page-44-0"></span>**5.3 BSW Trigger Declaration**

*[\(RS\\_BSWMD\\_00057,](#page-19-4) [RS\\_BSWMD\\_00059\)](#page-19-5)*

ual module independent of the overall BSW setup.

implementation DataType

queued processing of Triggers.

(time or angle) driven external trigger.

*Class* **Trigger**

<span id="page-45-2"></span>context.

<span id="page-45-3"></span>*[Referrable](#page-288-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::TriggerDeclaration

*Attribute Type Mul. Kind Note*

processing of [Trigger](#page-45-2)s positively uses a queue). c*()*

<span id="page-45-0"></span>**5.4 BSW Module Dependency**

are used their values must be consistent.

A module cannot state a dependency to itself:

for Complex Driver modules).

<span id="page-45-1"></span>**5.4.1 General**

module or cluster.

recommended.

46 of 325

*Note* A trigger which is provided (i.e. released) or required (i.e. used to activate something) in the given

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

swImplPolicy [SwImplPolicyEnum](#page-299-0) 0..1 attr This attribute, when set to value queued, allows for a

triggerPeriod MultidimensionalTime 0..1 aggr Optional definition of a period in case of a periodically

**Table 5.17: Trigger**

A [Trigger](#page-45-2) declaration can optionally set an attribute to define its queuing behavior. This is in more detail explained in [\[6\]](#page-10-5). The usage of the enumeration type [SwImplPol-](#page-299-0)

<span id="page-45-5"></span>**[constr\_4060] Allowed values of [Trigger](#page-45-2).[swImplPolicy](#page-45-3) for BSW** d The **only** allowed values for the attribute [Trigger](#page-45-2).[swImplPolicy](#page-45-3) are either STANDARD (in which case the [Trigger](#page-45-2) processing does not use a queue) or QUEUED (in which case the

Figure [5.3](#page-46-1) and the following table show the details of class [BswModuleDependency](#page-46-0). This class represents the expectations of one BSW module or cluster on another BSW

It should be noted, that in order to define a dependency it is not required to have a complete model of the the targeted [BswModuleDescription](#page-29-2). This allows to maintain each BSWMD separately. Nonetheless, the target module needs to be identified by the attribute [BswModuleDependency](#page-46-0).[targetModuleId](#page-47-3) and/or the «atpUriDef» reference [BswModuleDependency](#page-46-0).[targetModuleRef](#page-47-4). Of course, if both attributes

Because the module identifier is not always sufficient to identify the target module (e.g. Complex Drivers all have the same module ID), the usage of [targetModuleRef](#page-47-4) is

• [BswModuleDescription](#page-29-2).[bswModuleDependency](#page-29-4).[targetModuleId](#page-47-3) (if given) must differ from [BswModuleDescription](#page-29-2).[moduleId](#page-30-0). This does not hold if the value is 254 (used for IO Hardware Abstraction modules) or 255 (used

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-45-4"></span>**[constr\_4038] [bswModuleDependency](#page-29-4) must refer to a different module** d

[icyEnum](#page-299-0) in [Trigger](#page-45-2).[swImplPolicy](#page-45-3) is restricted in the following way:

Identifiable

Identifiable

 

 

ServiceNeeds

«atpSplitable» +serviceItem 0..\*

---

The aggregation is marked as «atpSplitable» to allow for extension during the ECU configuration process. This association is deprecated since R4.0.3, since ServiceNeeds shall be associated with the new element BswServiceDependency within the BswInternalBehavior.

ARElement AtpBlueprint AtpBlueprintable

BswModuleDependency + targetModuleId: PositiveInteger [0..1]

+ swServiceImplPolicy: SwServiceImplPolicyEnum

BswModuleEntry + bswEntryKind: BswEntryKindEnum [0..1]

+ executionContext: BswExecutionContext + functionPrototypeEmitter: NameToken [0..1]

+ callType: BswCallType

+ isReentrant: Boolean + isSynchronous: Boolean + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

• [BswModuleDependency](#page-46-0).[targetModuleRef](#page-47-4) (if given) must differ from the package location of the [BswModuleDescription](#page-29-2) that owns the [BswMod-](#page-46-0)

[uleDependency](#page-46-0).

+targetModuleRef 0..1

*Class* **BswModuleDependency**

47 of 325

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription + moduleId: PositiveInteger [0..1]

<span id="page-46-1"></span>«atpUriDef,atpVariation»

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

«atpVariation,atpSplitable» +bswModuleDependency

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+implementedEntry

+expectedEntry 0..\*

0..\*

0..\*

<span id="page-46-0"></span>**Figure 5.3: Details of class BswModuleDependency**

*Note* This class collects the dependencies of a BSW module or cluster on a certain other BSW module.

<span id="page-46-2"></span>serviceItem [ServiceNeeds](#page-213-0) \* aggr A single item (example: Nv block) for which the quality of

5

— AUTOSAR CONFIDENTIAL —

a service is defined.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

atp.Status=removed xml.sequenceOffset=20

c*()*

This information is optional, because the target module

because the reference shall be used to identify the target module without actually needing the description of that

may also be identified by targetModuleRef.

**Stereotypes:** atpUriDef; atpVariation **Tags:** vh.latestBindingTime=preCompileTime

dependencies are defined.

**Tags:** xml.sequenceOffset=5

4

**Table 5.18: BswModuleDependency**

The set of [expectedEntry](#page-29-3)-s represent the interface imported from another module

It is important to note that via [BswModuleDependency](#page-46-0) the module description that owns the dependency refers to model elements which are also referred by the description of the module it depends on. This holds especially for instances of [BswMod](#page-33-1)[uleEntry](#page-33-1) but also for other [ARElement](#page-266-2)s like data types referred from there. In order to avoid inconsistencies, one should put such mutually used M1 elements under a well

Rules for the package location of standardized M1 model elements are given in [\[1\]](#page-10-0),

<span id="page-47-1"></span>**[TPS\_BSWMDT\_04016] Location of standardized [BswModuleEntry](#page-33-1)-s** d Instances of standardized [BswModuleEntry](#page-33-1)s defined for an AUTOSAR module <module>[5](#page-47-5) shall be located under a package AUTOSAR\_<module>/BswModuleEntrys/c

**[TPS\_BSWMDT\_04017] Reference to standardized [BswModuleEntry](#page-33-1)-s** d If a BSWMD refers to a standardized [BswModuleEntry](#page-33-1) via [implementedEntry](#page-30-1) or [ex](#page-29-3)[pectedEntry](#page-29-3) it shall also use the path AUTOSAR\_<module>/BswModuleEntrys/ thus indicating that it relies on the AUTOSAR compliant implementation of the referred

<span id="page-47-5"></span><sup>5</sup>Here <module> is the module abbreviation of the standardized ICC3 module to which the API is

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

chapter *Identifying M1 elements in packages*. As a consequence we can state:

[BswModuleDescription](#page-29-2) 0..1 ref Reference to the target module. It is an «atpUriDef»

target module.

xml.sequenceOffset=7

<span id="page-47-3"></span>targetModuleId PositiveInteger 0..1 attr AUTOSAR identifier of the target module of which the

*Class* **BswModuleDependency**

<span id="page-47-4"></span>targetModule Ref

for example

belongs.

48 of 325

in terms of function calls.

<span id="page-47-0"></span>**5.4.2 Dependency and Packages**

defined location in terms of [ARPackage](#page-266-1)s.

*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00028\)](#page-17-0)*

<span id="page-47-2"></span>AUTOSAR\_Can/BswModuleEntrys/Can\_SetControllerMode

API functions. c*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00028\)](#page-17-0)*

It is highly recommended to follow an analog pattern (but not starting with AUTOSAR)

this would indicate that the BSWMD relies on a vendor specific function resp. callback

In this example, we would instead of *Can* use a non-standardized module name if the referred module is a Complex Driver. In this case, the module name would be equal to the [BswModuleDescription](#page-29-2).[shortName](#page-288-0) of the BSWMD of that Complex Driver.

Note that [expectedEntry](#page-29-3)-s do also include calls in interrupt context. An example

Consider we want to describe the callback-dependencies of an external EEPROM driver module from the (standardized) AUTOSAR SPI module. Consider the SPI driver offers an outgoing callback "EndJobNotification" always called in interrupt context. To describe the dependency we would have to create an instance [BswModuleDescrip-](#page-29-2)

• [bswModuleDependency](#page-29-4).[targetModuleId](#page-47-3) = module identifier of the SPI driver (alternatively, we could use [bswModuleDependency](#page-29-4).[targetMod-](#page-47-4)

Figure [5.4](#page-49-1) shows another example for an M1 model of a dependency between two hypothetical BSW modules. The dependency includes one regular function implemented by the lower layer module "Any" (which could stand for an MCAL module) and two

<span id="page-48-1"></span><sup>6</sup>The recommended name of the package that should be the immediate container of instances of a given meta-class derived from [ARElement](#page-266-2) is defined as an UML-tag and can be seen in the respective

<span id="page-48-2"></span><sup>7</sup>The AUTOSAR BSW architecture distinguishes the semantics of *callback* and *callout*: Whereas a *callback* notifies something to an upper layer module, a *callout* is used to add functionality to the calling

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[tion](#page-29-2).[bswModuleDependency](#page-29-4) and do the following assignments:

callbacks implemented by the upper layer Module "MyComplexDriver"[7](#page-48-2)

module. Within the BSWMD, these two mechanisms can be described in the same way.

for the package names of non-standardized [ARElement](#page-266-2)s too.[6](#page-48-1)

<vendor\_specific\_prefix>\_<module>/BswModuleEntrys/

In addition, the value of [targetModuleRef](#page-47-4) should be set to

VendorX\_Can/BswModuleEntrys/Can\_SpecialFunction

<span id="page-48-0"></span>**5.4.3 Dependency: Examples and Constraints**

of the referred module (for example *Can*).

VendorX\_Can/BswModuleDescriptions/Can

its dependency to a path like

for example

could be as follows:

[uleRef](#page-47-4))

class table.

49 of 325

AUTOSAR CP Release 4.4.0

.

If a BSWMD refers in

:BswModuleDescription shortName = MyComplexDriver

:BswModuleDescription

:BswModuleEntry callType = callback shortName = Any\_Job1Done

+implementedEntry

moduleId = 42 shortName = Any

:BswModuleEntry serviceId = 111 callType = regular shortName = Any\_DoJob

+implementedEntry +expectedEntry

**Figure 5.4: Example for an M1 model of a dependency between two modules**

Note that the model of the outgoing callbacks can (in general) only be completed at configuration time, because the number and names of the [BswModuleEntry](#page-33-1)s used as callbacks might be unknown at the time the BSWMD of the lower level module is delivered. However at that point in time it is still possible to describe the signature of the callback function by using an [AtpBlueprint](#page-269-1) of the intended [BswModuleEntry](#page-33-1) and to deliver this description together with the BSWMD of the lower level module. For

In addition to direct function calls, two BSW modules can also be connected via triggers or modes declared in their interfaces. This does not show up as a dependency, because the actual connection is created by the configuration of the BSW Scheduler.

Note that a [BswModuleDependency](#page-46-0) can also contain [ServiceNeeds](#page-213-0). However, this is a deprecated relationship (only allowed for backwards compatibility) since the declaration of [ServiceNeeds](#page-213-0) has been moved to the internal behavior level, see chap-

The [BswEntryRelationshipSet](#page-50-0) describes a collection of [BswEntryRelation](#page-50-1)[ship](#page-50-1)s. A [BswEntryRelationship](#page-50-1) describes a relationship between two [BswMod](#page-33-1)[uleEntry](#page-33-1)s and the type of relationship. This is typically used to express that a concrete [BswModuleEntry](#page-33-1) is derived from an abstract [BswModuleEntry](#page-33-1). In this case the bswEntryRelationshipType is set to drivedFrom, the [BswEntryRelation](#page-50-1)[ship](#page-50-1).[from](#page-50-2) references the abstract [BswModuleEntry](#page-33-1) and the [BswEntryRelation-](#page-50-1)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+expectedEntry

+bswModuleDependency

:BswModuleDependency targetModuleId = 42 shortName = MyDependency

<span id="page-49-1"></span>+targetModuleRef

more details on the blueprint concept refer to [\[9\]](#page-10-8).

<span id="page-49-0"></span>**5.5 [BswModuleEntry](#page-33-1) Relationship Set**

[ship](#page-50-1).[to](#page-50-3) references the concrete [BswModuleEntry](#page-33-1).

ter [13.](#page-208-0)

50 of 325

AUTOSAR CP Release 4.4.0

:BswModuleEntry callType = callback shortName = Any\_Job2Done

+implementedEntry

+expectedEntry

BswModuleEntry

+from 1 +to 1

BswEntryRelationship + bswEntryRelationshipType: BswEntryRelationshipEnum

+ bswEntryKind: BswEntryKindEnum [0..1]

+ executionContext: BswExecutionContext + functionPrototypeEmitter: NameToken [0..1]

+ swServiceImplPolicy: SwServiceImplPolicyEnum

+ callType: BswCallType

+ isReentrant: Boolean + isSynchronous: Boolean + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

ARElement AtpBlueprint AtpBlueprintable BswEntryRelationshipSet

*Class* **BswEntryRelationshipSet**

*Class* **BswEntryRelationship**

[Enum](#page-51-2)

*Base ARObject*

bswEntry Relationship

bswEntry Relationship Type

51 of 325

«enumeration» BswEntryKindEnum

**Tags:** atp.recommendedPackage=BswEntryRelationshipSets

*Note* Describes a relationship between two BswModuleEntrys and the type of relationship.

«enumeration» BswEntryRelationshipEnum derivedFrom

+bswEntryRelationship

1..\*

<span id="page-50-0"></span>**Figure 5.5: BswEntryRelationshipSet**

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-281-1)*, *Multilanguage*

<span id="page-50-1"></span>**Table 5.19: BswEntryRelationshipSet**

<span id="page-50-2"></span>from [BswModuleEntry](#page-33-1) 1 ref Type of relationship that refers to the abstract BswModule

**Table 5.20: BswEntryRelationship**

— AUTOSAR CONFIDENTIAL —

<span id="page-50-3"></span>to [BswModuleEntry](#page-33-1) 1 ref Type of relationship that refers to the concrete Bsw

Entry.

ModuleEntry

[BswEntryRelationship](#page-50-1) 1..\* aggr Relationship between two BswModuleEntrys.

1 attr Denotes the type of the relationship.

**Tags:** xml.sequenceOffset=5

Type shall be set to drivedFrom.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Please notice that in this case the bswEntryRelationship

 abstract concrete

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces *Note* Describes a set of relationships between two BswModuleEntrys.

*Referrable*, *PackageableElement*, *[Referrable](#page-288-1)*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[BswEntryRelationship](#page-51-2)

AUTOSAR CP Release 4.4.0

ARElement AtpBlueprint AtpBlueprintable

*Enumeration* **BswEntryRelationshipEnum**

<span id="page-51-0"></span>**5.6 BSW Inter-Partition Interface**

*Literal Description*

<span id="page-51-1"></span>**5.6.1 Overview**

ECU communication.

52 of 325

*Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.EnumerationValue=0

cludes communication across processor core boundaries.[8](#page-51-3)

part of the RTE. See [\[16\]](#page-10-15) for a detailed guideline.

The required meta-model part is shown in Figure [5.6.](#page-52-2)

described here is independent on this restriction.

"abstract" BswModuleEntry referenced as "from".

derivedFrom Describes that the BswModuleEntry referenced as "to" needs to have the same signature as the

<span id="page-51-2"></span>**Table 5.21: BswEntryRelationshipEnum**

AUTOSAR BSW has the ability to communicate across partition boundaries which in-

While this is in general possible over the RTE by using Ports and Software Components (e.g. Complex Drivers) on top of the BSW modules, there exist more efficient mechanisms of doing this with the help of "glue code" provided by the BSW Scheduler

These mechanisms follow the Client-Server communication pattern or the Sender-Receiver communication pattern of the VFB - see [\[17\]](#page-10-16) - but cannot be used for inter-

<span id="page-51-3"></span><sup>8</sup>AUTOSAR currently supports at most one BSW partition per core. However, the meta-model part

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswModuleEntry + bswEntryKind: BswEntryKindEnum [0..1]

+ swServiceImplPolicy: SwServiceImplPolicyEnum

+ executionContext: BswExecutionContext + functionPrototypeEmitter: NameToken [0..1]

+encapsulatedEntry 1

+ callType: BswCallType

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription + moduleId: PositiveInteger [0..1]

<span id="page-52-0"></span>**5.6.2 Client-Server**

*Class* **BswModuleClientServerEntry**

*Base ARObject*, *[Referrable](#page-288-1)*

<span id="page-52-4"></span>encapsulated Entry

53 of 325

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Attribute Type Mul. Kind Note*

called in client-server fashion via the BSW Scheduler.

ModuleEntry to which it refers (property encapsulatedEntry). **Tags:** atp.recommendedPackage=BswModuleEntrys

+ isReentrant: Boolean + isSynchronous: Boolean + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

<span id="page-52-1"></span>«atpVariation,atpSplitable»

*Note* This meta-class represents a single API entry into the BSW module or cluster that has the ability to be

<span id="page-52-3"></span>[BswModuleEntry](#page-33-1) 1 ref The underlying BswModuleEntry.

isReentrant [Boolean](#page-272-0) 0..1 attr Reentrancy from the viewpoint of clients invoking the

5

— AUTOSAR CONFIDENTIAL —

In this regard it is more special than BswModuleEntry and can be seen as a wrapper around the Bsw

**Tags:** xml.sequenceOffset=5

service via the BSW Scheduler:

**Tags:** xml.sequenceOffset=10

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• True: Enables the service to be invoked again,

• False: It is prohibited to invoke the service again

before the service has finished.

before is has finished.

<span id="page-52-2"></span>**Figure 5.6: BSW Interfaces for inter-partition and multicore communication**

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+providedClientServerEntry

+requiredClientServerEntry

0..\*

+implementedEntry

+expectedEntry 0..\*

> +requiredData 0..\*

+providedData 0..\*

0..\*

0..\*

AUTOSAR CP Release 4.4.0

ARElement AtpBlueprint AtpBlueprintable

AutosarDataPrototype

Referrable

VariableDataPrototype

BswModuleClientServerEntry + isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1]

• True: This calls a synchronous service, i.e. the service is completed when the call returns. • False: The service (on semantical level) may not

be complete when the call returns.

service via the BSW Scheduler:

**Tags:** xml.sequenceOffset=15

4

<span id="page-53-3"></span>isSynchronous [Boolean](#page-272-0) 0..1 attr Synchronicity from the viewpoint of clients invoking the

**Table 5.22: BswModuleClientServerEntry**

<span id="page-53-0"></span>**[TPS\_BSWMDT\_04098] Declaration of [BswModuleClientServerEntry](#page-52-1)** d With the optional attribute [providedClientServerEntry](#page-30-5) a BSW module can declare that it provides a [BswModuleClientServerEntry](#page-52-1) that can be used in the server

(which may be a different or the same module) must declare a compatible [BswModule-](#page-52-1)[ClientServerEntry](#page-52-1) as attribute [requiredClientServerEntry](#page-31-2). These declarations together with the associated event model (see chapter [6.7\)](#page-84-0) allow for the appropriate API generation and coordination by the BSW Scheduler. c*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

<span id="page-53-4"></span>**[constr\_4074] Compatibility of [BswModuleClientServerEntry](#page-52-1)-s** dTwo [BswMod](#page-52-1)[uleClientServerEntry](#page-52-1)-s are compatible if and only if all of the following conditions

• Their reentrancy values are identical. These values are taken from the attribute [isReentrant](#page-52-3) or, if this is undefined, from [encapsulatedEntry](#page-52-4).[isReen-](#page-33-5)

• Their synchronicity values are identical. These values are taken from the attribute [isSynchronous](#page-53-3) or, if this is undefined, from [encapsulatedEntry](#page-52-4).[isSyn-](#page-34-1)

• The two [BswModuleEntry](#page-33-1)-s referred as [encapsulatedEntry](#page-52-4) have com-

Note that the configuration of the BSW Scheduler determines which [provided-](#page-30-5)[ClientServerEntry](#page-30-5) is actually connected to which [requiredClientServerEn](#page-31-2)[try](#page-31-2). This makes the specification of the individual module independent of the overall

<span id="page-53-1"></span>**[TPS\_BSWMDT\_04099] Semantics of [BswModuleClientServerEntry](#page-52-1) attributes** d The optional attributes [BswModuleClientServerEntry](#page-52-1).[isReentrant](#page-52-3) and [BswModuleClientServerEntry](#page-52-1).[isSynchronous](#page-53-3) can have different values than the corresponding attributes of the referred [BswModuleClientServerEntry](#page-52-1).[en](#page-52-4)[capsulatedEntry](#page-52-4), because the first two attributes describe properties seen by a

<span id="page-53-2"></span><sup>9</sup>This does not exclude configurations where client and server are executed in the same partition.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

role for client-server communication across partition boundaries.[9](#page-53-2)

*Class* **BswModuleClientServerEntry**

hold:

c*()*

BSW setup.

54 of 325

[trant](#page-33-5).

[chronous](#page-34-1).

pletely identical attributes.

AUTOSAR CP Release 4.4.0

. The client module

client calling via the BSW Scheduler wheres the latter contains the properties seen by

If one of these attributes is undefined, its value is considered as equal to the respective

<span id="page-54-1"></span>**[TPS\_BSWMDT\_04100] Different ways of referring [BswModuleEntry](#page-33-1)** d In a given BSWMD a [BswModuleEntry](#page-33-1), i.e. the declaration of a function signature, can be

1. as part of the "direct" module interface, namely as [implementedEntry](#page-30-1) or [ex-](#page-29-3)

2. as part of the client-server "remote" interface via [BswModuleClientServer-](#page-52-1)

The two possibilities may be combined for one [BswModuleEntry](#page-33-1) in the same BSWMD if the entry is called directly and via client-server as well. However, if the [BswMod](#page-33-1)[uleEntry](#page-33-1) is *only* used in client-server manner it is recommended not to use the first

Especially, it is not required to state a [bswModuleDependency](#page-29-4) in this case, since the actual connection is done at configuration time and the two module environments

Client-Server communication via the BSW Scheduler implies some constraints on the

**[constr\_4076] Constraints on [BswModuleEntry](#page-33-1) used for Client-Server** d A [BswModuleEntry](#page-33-1) used in the role [BswModuleClientServerEntry](#page-52-1).[encapsu-](#page-52-4)

<span id="page-54-2"></span>**[TPS\_BSWMDT\_04101] Declaration of [providedData](#page-30-6) and [requiredData](#page-31-3)** d With the optional attribute [providedData](#page-30-6) a BSW module can declare that it provides a [VariableDataPrototype](#page-102-0) that can be used in the sender role for sender-server communication across partition boundaries.[10](#page-54-3) The receiver module (which may be a different or the same module) shall declare a compatible [VariableDataPrototype](#page-102-0)

<span id="page-54-3"></span><sup>10</sup>This does not exclude configurations where sender and receiver are executed in the same partition.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

attribute of the referred [encapsulatedEntry](#page-52-4). c*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

direct callers.

referred in two different ways:

[Entry](#page-52-1).[encapsulatedEntry](#page-52-4)

<span id="page-54-4"></span>nature of the function call on the server side:

• executionContext must be [task](#page-35-3).

[latedEntry](#page-52-4) must have attribute values as follows:

• callType must be [regular](#page-36-3) or [callback](#page-36-4).

need not to exchange header files. c*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

[pectedEntry](#page-29-3)

possibility *in addition*.

<span id="page-54-0"></span>**5.6.3 Sender-Receiver**

c*()*

55 of 325

as attribute [requiredData](#page-31-3) (for the compatibility of [VariableDataPrototype](#page-102-0)s refer to [\[6\]](#page-10-5) [constr\_1068]). These declarations together with the associated event model (see chapter [6.7\)](#page-84-0) and ECU configuration allow for the appropriate API generation and

<span id="page-55-3"></span>**[constr\_4075] Constraints for [providedData](#page-30-6) and [requiredData](#page-31-3)** d Sender-Receiver communication in BSW is restricted to the pattern of so-called *explicit communication* (in the same way as described for software components in [\[6\]](#page-10-5)) with queued behavior. This leads to some constraints for the [VariableDataProto](#page-102-0)[type](#page-102-0) referred in the role [BswModuleDescription](#page-29-2).[providedData](#page-30-6) or [BswMod-](#page-29-2)

• Its swDataDefProps.calibrationAccess shall be set to notAccessable.

There are no further formal constraints on the attributes of the [VariableDataPro](#page-102-0)[totype](#page-102-0) to be used in these roles or on the underlying [AutosarDataPrototype](#page-269-2). c

Note that the ECU configuration of the BSW Scheduler determines which [provided-](#page-30-6)[Data](#page-30-6) is actually connected to which [requiredData](#page-31-3). This makes the specification of

When a high number of software components are integrated on an ECU the allocation of the RTE communication buffers (e.g. for implicit communication) or allocation of specific functions is getting a crucial performance factor. With the knowledge how often RTE API is invoked and consequential how often accesses to data are executed it is possible to optimize the implementation. For instance buffers with a high access

The meta-class [AccessCountSet](#page-56-0) provides a collection of count values how often an implementation invokes RTE / SchM APIs provided for certain [AbstractAccess-](#page-56-1)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

coordination by the BSW Scheduler. c*[\(RS\\_BSWMD\\_00067\)](#page-20-4)*

the individual module independent of the overall BSW setup.

frequency are put to a memory with low latency.

[Point](#page-56-1) of a specific [ExecutableEntity](#page-68-1).

• Its swDataDefProps.[swImplPolicy](#page-297-0) shall be set to [queued](#page-299-1).

[uleDescription](#page-29-2).[requiredData](#page-31-3):

<span id="page-55-0"></span>**5.7 Count Value Sets**

<span id="page-55-2"></span>**5.7.2 AccessCountSets**

56 of 325

<span id="page-55-1"></span>**5.7.1 Background**

*()*

• It shall not have an [initValue](#page-102-1).

**Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=preCompileTime

to determine the AccessCount.value numbers.

<span id="page-56-0"></span>*Class* **AccessCountSet**

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Class AbstractAccessPoint* (abstract)

*[Referrable](#page-288-1)*

57 of 325

*Base ARObject*

*Class* **AccessCount**

*Base ARObject*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::AccessCount

accessCount [AccessCount](#page-56-2) 1..\* aggr Count value for a AbstractAccessPoint.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::AccessCount

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::AccessCount

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

*Subclasses* [AsynchronousServerCallResultPoint,](#page-268-0) ExternalTriggeringPointIdent, [InternalTriggeringPoint,](#page-284-0) ModeAccess PointIdent, [ModeSwitchPoint,](#page-285-0) [ParameterAccess,](#page-286-0) *[ServerCallPoint](#page-293-2)*, [VariableAccess](#page-305-0)

**Table 5.25: AbstractAccessPoint**

<span id="page-56-5"></span>**[TPS\_BSWMDT\_04140] [AccessCount](#page-56-2).[value](#page-56-3) describes an intrinsic property** d The [AccessCount](#page-56-2).[value](#page-56-3)s in an [AccessCountSet](#page-56-0) are statements about the implementation of single [ExecutableEntity](#page-68-1)s with respect to RTE/SchM API usage when the code is executed. Those values are independent from the later integration of the

This means, that the numbers are a characteristic of a single [AbstractAccessPoint](#page-56-1) of a specific [ExecutableEntity](#page-68-1) and depending on the resulting call graph it might be required to calculate the consolidated numbers of accesses as the basis for the integration decisions. For instance if a server runnable is called **5** times in a loop by direct function call from a periodically scheduled runnable, the intrinsic count values for

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

respective [AbstractAccessPoint](#page-56-1) of a specific [ExecutableEntity](#page-68-1)s. c*()*

accessPoint [AbstractAccessPoint](#page-56-1) 1 ref AbstractAccessPoint for which the count value is

<span id="page-56-3"></span>value PositiveInteger 1 attr This attribute represents the number of determined

<span id="page-56-1"></span>**Table 5.24: AccessCount**

applicable.

accesses

**Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=preCompileTime

*Note* This meta-class provides one count value for a AbstractAccessPoint.

*Note* Abstract class indicating an access point from an ExecutableEntity.

*Attribute Type Mul. Kind Note* – – – – –

*Note* This meta-class provides a set of count values evaluated according to the rules of a specific countProfile.

<span id="page-56-4"></span>countProfile NameToken 1 attr This attribute defines the name of the count profile used

<span id="page-56-2"></span>**Table 5.23: AccessCountSet**

the data accesses in the server runnable needs to multiplied by **5** in order to get the

AccessCountSet + countProfile: NameToken

+accessCountSet 0..\*

«atpVariation,atpSplitable»

AccessCount «atpVariation» + value: PositiveInteger

+accessCount 1..\*

+accessPoint 1

«atpVariation»

AtpStructureElement AbstractAccessPoint

IdentCaption

ExternalTriggeringPointIdent

AtpStructureElement Identifiable

AsynchronousServerCallResultPoint

**Figure 5.7: Overview AccessCountSet**

In general the provider of the count values and the consumer of the count values need a common understanding how the values are determined in order to consider them appropriately for the optimization. Since the topic of optimizations may be a subject of further enhancements the [AccessCountSet](#page-56-0) provides information about the counting

**[TPS\_BSWMDT\_04141] The attribute [countProfile](#page-56-4) denotes the counting rules** d The attribute [countProfile](#page-56-4) denotes the set of applicable counting rules used to

<span id="page-57-1"></span>**[TPS\_BSWMDT\_04142] Standardized values of attribute [countProfile](#page-56-4)** d AUTOSAR defines following standardized values of the attribute [countProfile](#page-56-4):

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

IdentCaption ModeAccessPointIdent

AtpStructureElement Identifiable ServerCallPoint + timeout: TimeValue

> AtpStructureElement Identifiable

> AtpStructureElement Identifiable ModeSwitchPoint

InternalTriggeringPoint + swImplPolicy: SwImplPolicyEnum [0..1]

ResourceConsumption

Identifiable

consolidated effective number of access per time period.

AtpStructureElement Identifiable

<span id="page-57-0"></span>strategy with the attribute [countProfile](#page-56-4).

determine the [AccessCount](#page-56-2).[value](#page-56-3)s. c*()*

58 of 325

• DISTINGUISH\_SINGULAR\_ACCESSES

AtpStructureElement Identifiable ParameterAccess

VariableAccess + scope: VariableAccessScopeEnum [0..1]

c*()*

reference is important.

condition. c*()*

59 of 325

Please note that further count profiles might be defined in future.

<span id="page-58-0"></span>**5.7.3 Definition of countProfile: DISTINGUISH\_SINGULAR\_ACCESSES**

The purpose of the [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES is to determine on one hand the typical frequentness of RTE API invocation supporting the adjustment of the memory allocation. On the other hand it shall be information rich enough to provide precise information about the maximum number of access to data via implicit communication pattern which can also be used to optimize the memory allocation or even to question the existence of buffers at all. The [AccessCountSet](#page-56-0)s provide a collection of count values how often an implementation invokes RTE / SchM APIs provided for certain [AbstractAccessPoint](#page-56-1) of a specific [ExecutableEntity](#page-68-1). In case of implicit communication accesses to data the RTE API may return data references to the location in memory where the data can be accessed. For that kind of [AbstractAccessPoint](#page-56-1) the counting of the API invocations would not be sufficient but rather the number of implemented access to composite data elements via the data

<span id="page-58-1"></span>**[TPS\_BSWMDT\_04143] [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES, Explicit Communication, single access** d The [AccessCount](#page-56-2).[value](#page-56-3) applied to a [VariableAccess](#page-305-0) in role [dataReceivePointByArgument](#page-290-0), [dataReceivePoint-](#page-290-1)[ByValue](#page-290-1), [dataSendPoint](#page-290-2) or a [VariableAccess](#page-305-0) in role [writtenLocalVari](#page-292-0)[able](#page-292-0) / [readLocalVariable](#page-291-0) referencing an [explicitInterRunnableVariable](#page-301-0) shall be given as **1**, if the according implementation of the [RunnableEntity](#page-289-0) invokes the according RTE API at most once per execution of the [RunnableEntity](#page-289-0) in any

<span id="page-58-2"></span>**[TPS\_BSWMDT\_04144] [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES, Explicit Communication, multiple accesses** d The [AccessCount](#page-56-2).[value](#page-56-3) applied to a [VariableAccess](#page-305-0) in role [dataReceivePointByArgument](#page-290-0), [dataReceive-](#page-290-1)[PointByValue](#page-290-1), [dataSendPoint](#page-290-2) or a [VariableAccess](#page-305-0) in role [writtenLo](#page-292-0)[calVariable](#page-292-0) / [readLocalVariable](#page-291-0) referencing an [explicitInterRunnabl](#page-301-0)[eVariable](#page-301-0) shall be given greater than **1**, if the according implementation of the [RunnableEntity](#page-289-0) may invoke the according RTE API multiple times per execution of the [RunnableEntity](#page-289-0). Thereby the [AccessCount](#page-56-2).[value](#page-56-3) shall state the number

<span id="page-58-3"></span>**[TPS\_BSWMDT\_04145] [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES, Implicit Communication and parameter accesses, single access** d The [Ac](#page-56-2)[cessCount](#page-56-2).[value](#page-56-3) applied to a [ParameterAccess](#page-286-0) or a [VariableAccess](#page-305-0) in role [dataWriteAccess](#page-290-3), [dataReadAccess](#page-289-1) or a [VariableAccess](#page-305-0) in role [writtenLo](#page-292-0)[calVariable](#page-292-0) or [readLocalVariable](#page-291-0) referencing an [implicitInterRunnabl](#page-301-1)[eVariable](#page-301-1) shall be given as **1**, if the according implementation of the [Exe](#page-68-1)[cutableEntity](#page-68-1) access at most one-time one primitive data or at most one-time one

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

of invocations in typically execution conditions. c*()*

primitive composite data element per execution of the [RunnableEntity](#page-289-0) in any con-

<span id="page-59-1"></span>**[TPS\_BSWMDT\_04146] [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES, Implicit Communication and parameter accesses, multiple accesses** d The [Ac](#page-56-2)[cessCount](#page-56-2).[value](#page-56-3) applied to a [ParameterAccess](#page-286-0) or a [VariableAccess](#page-305-0) in role [dataWriteAccess](#page-290-3), [dataReadAccess](#page-289-1) or a [VariableAccess](#page-305-0) in role [writtenLo](#page-292-0)[calVariable](#page-292-0) or [readLocalVariable](#page-291-0) referencing an [implicitInterRunnabl](#page-301-1)[eVariable](#page-301-1) shall be given greater than **1**, if the according implementation of the [RunnableEntity](#page-289-0) may access primitive data multiple times or multiple primitive composite data element per execution of the [RunnableEntity](#page-289-0). Thereby the [Access-](#page-56-2)[Count](#page-56-2).[value](#page-56-3) shall state the number of accesses to primitive data or accesses to

For instance accessing a structure with **3** elements of type uint8, uint16 and uint64 in

For instance a [RunnableEntity](#page-289-0) accesses an array of size **42** in a way, that for each execution of the [RunnableEntity](#page-289-0) exactly one element of this array is read by implicit

**[TPS\_BSWMDT\_04147] [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES, Server calls, issued Triggers, Mode Switch Notifications, single access** d The [AccessCount](#page-56-2).[value](#page-56-3) applied to a [ServerCallPoint](#page-293-2), [AsynchronousServer-](#page-268-0)[CallResultPoint](#page-268-0), [InternalTriggeringPoint](#page-284-0), [ExternalTriggeringPoint](#page-277-0), [ModeSwitchPoint](#page-285-0), [ModeAccessPoint](#page-284-1) shall be given as **1**, if the according implementation of the [ExecutableEntity](#page-68-1) invokes the according RTE API at most once

<span id="page-59-3"></span>**[TPS\_BSWMDT\_04148] [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES, Server calls, issued Triggers, Mode Switch Notifications, multiple accesses** d The [AccessCount](#page-56-2).[value](#page-56-3) applied to a [ServerCallPoint](#page-293-2), [AsynchronousServer-](#page-268-0)[CallResultPoint](#page-268-0), [InternalTriggeringPoint](#page-284-0), [ExternalTriggeringPoint](#page-277-0), [ModeSwitchPoint](#page-285-0), [ModeAccessPoint](#page-284-1) shall be given greater than **1**, if the according implementation of the [ExecutableEntity](#page-68-1) invokes the according RTE API multiple times per execution of the [ExecutableEntity](#page-68-1). Thereby the [Access-](#page-56-2)[Count](#page-56-2).[value](#page-56-3) shall state the number of invocations in typically execution conditions. c

For instance if a server is invoked in a loop the [AccessCount](#page-56-2).[value](#page-56-3) is set to the

In general the detailed usage how [AccessCountSet](#page-56-0)s are used to structure a M1 model is not standardized. Nevertheless this section provides some hints how it might

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

primitive composite data elements in typically execution conditions. c*()*

per execution of the [ExecutableEntity](#page-68-1) in any condition. c*()*

a loop executed **5** times counts a **15**.

<span id="page-59-2"></span>access. This counts as **1**.

number of typical loop iterations.

<span id="page-59-0"></span>**5.7.4 Structuring of AccessCountSets**

*()*

60 of 325

dition. c*()*

be applied for different use cases. Regardless how the [AccessCountSet](#page-56-0)s are substructured in detail a valid AUTOSAR model can only provide at most one value according a specific [countProfile](#page-56-4) for a particular [AbstractAccessPoint](#page-56-1). Otherwise the count values would be ambiguous since multiple values would be stated for one kind

**[constr\_4091] [AccessCount](#page-56-2).[value](#page-56-3) needs to be unambiguous** d AUTOSAR model shall define at most one [AccessCount](#page-56-2).[value](#page-56-3) per [countProfile](#page-56-4) for a specific [Ab-](#page-56-1)

<span id="page-60-0"></span>**[TPS\_BSWMDT\_04149] Structuring according [ExecutableEntity](#page-68-1)s** d The metaclass [AccessCountSet](#page-56-0) should be used to group the [AccessCount](#page-56-2).[value](#page-56-3)s for one

<span id="page-60-1"></span>**[TPS\_BSWMDT\_04150] Structuring according Variants** d The meta-class [Access-](#page-56-0)[CountSet](#page-56-0) should be used to group the [AccessCount](#page-56-2).[value](#page-56-3)s which are valid for one particular variant of the software. The grouping might be used if the [Access-](#page-56-2)[Count](#page-56-2).[value](#page-56-3)s are evaluated by code parsing since the parsing might be done for a

<span id="page-60-2"></span>**[TPS\_BSWMDT\_04151] Structuring according different [countProfile](#page-56-4) definitions** d The meta-class [AccessCountSet](#page-56-0) should be used to group the [Access-](#page-56-2)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[Count](#page-56-2).[value](#page-56-3)s which are valid for one particular [countProfile](#page-56-4) value. c*()*

<span id="page-60-3"></span>of access.

61 of 325

[stractAccessPoint](#page-56-1). c*()*

particular [ExecutableEntity](#page-68-1). c*()*

specific variant of the C-implementation. c*()*

Figure [6.1](#page-62-0) and the following class table show the attributes and description of class [BswInternalBehavior](#page-64-0). Since several attributes on this level are the same for BSW modules and SWCs, these are aggregated by the abstract class [InternalBehavior](#page-63-0)

The following subsections give a more detailed explanation of the various attributes.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

which is shown in the same figure and in a separate class table.

<span id="page-61-0"></span>**6 BSW Behavior**

62 of 325

<span id="page-61-1"></span>**6.1 BSW Behavior Overview**

Identifiable

Referrable

0..\*

AutosarDataPrototype

AutosarDataPrototype

ExecutableEntity

AbstractEvent

BswModuleEntity

+startsOnEvent 1

ExclusiveArea

ExclusiveAreaNestingOrder

VariableDataPrototype

ParameterDataPrototype

«atpVariation,atpSplitable»

+perInstanceParameter 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +exclusiveAreaNestingOrder

«atpVariation,atpSplitable»

+exclusiveArea 0..\*

+staticMemory 0..\*

+constantMemory

0..\*

0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-62-0"></span>«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+distinguishedPartition

+internalTriggeringPoint

+receptionPolicy 0..\*

0..\*

**Figure 6.1: Overview of meta-class [BswInternalBehavior](#page-64-0)**

— AUTOSAR CONFIDENTIAL —

0..\*

+event 0..\*

+entity 0..\*

+modeSenderPolicy

+triggerDirectImplementation

+modeReceiverPolicy

+serviceDependency

0..\*

0..\*

0..\*

0..\*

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

63 of 325

AtpStructureElement InternalBehavior

AUTOSAR CP Release 4.4.0

+arTypedPerInstanceMemory

«atpVariation,atpSplitable»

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

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

this software component.

\* aggr This represents the set of ExclusiveAreaNestingOrder owned by the InternalBehavior.

The exclusiveArea is local to the component resp.

The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or BswModule

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

representing measurerment variables implemented by

"non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if

5

**Stereotypes:** atpSplitable

particular InternalBehavior **Stereotypes:** atpSplitable

<span id="page-63-5"></span>[DataTypeMappingSet](#page-274-0) \* ref Reference to the DataTypeMapping to be applied for the

module.

Entities.

exclusiveArea [ExclusiveArea](#page-80-1) \* aggr This specifies an ExclusiveArea for this InternalBehavior.

<span id="page-63-1"></span>staticMemory [VariableDataPrototype](#page-102-0) \* aggr Describes a read and writeable static memory object

5

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The shortName of ParameterDataPrototype has to be equal to the "C' identifier of the described constant. The characteristic value(s) might be shared between SwComponentPrototypes of the same SwComponent

\* aggr Describes a read only memory object containing

Behavior.

Type.

*Class InternalBehavior* (abstract)

*[Referrable](#page-288-1)*

[ParameterData](#page-102-2) [Prototype](#page-102-2)

<span id="page-63-2"></span>constant Memory

<span id="page-63-3"></span>constantValue Mapping

<span id="page-63-4"></span>dataType Mapping

exclusiveArea NestingOrder

64 of 325

<span id="page-63-0"></span>modules/clusters.

*Subclasses* [BswInternalBehavior,](#page-64-0) [SwcInternalBehavior](#page-300-0)

ConstantSpecification MappingSet

[ExclusiveAreaNesting](#page-82-6)

<span id="page-63-6"></span>[Order](#page-82-6)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Note* Common base class (abstract) for the internal behavior of both software components and basic software

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

4 The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described variable. The aggregation of staticMemory is subject to variability with the purpose to support variability in the software

Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

be available for each instance of the Basic Software

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

enclosing BswModuleEntity can be executed. **Stereotypes:** atpSplitable; atpVariation

\* aggr Indicates an abstract partition context in which the

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

xml.sequenceOffset=60

\* aggr Policy for a arTypedPerInstanceMemory The policy

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the Basic Software Module's implementations. Typically different algorithms in the implementation are requiring

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

the options of the Schedule Manager API generation.

**Tags:** atp.Splitkey=clientPolicy, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.ShortLabel

selects the options of the Schedule Manager API

component's implementations.

vh.latestBindingTime=preCompileTime

4

<span id="page-64-0"></span>**Table 6.1: InternalBehavior**

*Note* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*, *[InternalBehavior](#page-63-0)*, *Multilanguage*

<span id="page-64-3"></span>clientPolicy BswClientPolicy \* aggr Policy for a requiredClientServerEntry. The policy selects

5

— AUTOSAR CONFIDENTIAL —

It is possible to have several different BswInternalBehaviors referring to the same BswModuleDescription.

[VariableDataPrototype](#page-102-0) \* aggr Defines an AUTOSAR typed memory-block that needs to

Module.

generation.

*Class InternalBehavior* (abstract)

*Class* **BswInternalBehavior**

<span id="page-64-1"></span>arTypedPer Instance Memory

bswPerInstance MemoryPolicy

<span id="page-64-4"></span>distinguished Partition

65 of 325

Scheduler.

*Referrable*, *[Referrable](#page-288-1)*

<span id="page-64-2"></span>BswPerInstance MemoryPolicy

[BswDistinguished](#page-112-0) [Partition](#page-112-0)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The policy selects the options of the Schedule Manager

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Behavior.. The policy selects the options of the Schedule

**Tags:** atp.Splitkey=internalTriggeringPointPolicy, variation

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

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=modeSenderPolicy, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Behavior. The policy selects the options of the Schedule

**Tags:** atp.Splitkey=parameterPolicy, variatioPoint.short

\* aggr Implementation policy for the reception of mode switches. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=modeReceiverPolicy, variation

module for its implementation. **Stereotypes:** atpSplitable

xml.sequenceOffset=2

Manager API generation.

Point.shortPoint

Point.shortLabel

Point.shortLabel

[BswModeSenderPolicy](#page-98-0) \* aggr Implementation policy for providing a mode group.

Label

<span id="page-65-8"></span>parameterPolicy BswParameterPolicy \* aggr Policy for a perInstanceParameter in this BswInternal

5

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=25

xml.sequenceOffset=20

Manager API generation.

xml.sequenceOffset=5

xml.sequenceOffset=10

API generation.

Point.shortLabel

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a basic software

\* aggr An internal triggering point.

4

<span id="page-65-0"></span>entity [BswModuleEntity](#page-69-0) \* aggr A code entity for which the behavior is described

<span id="page-65-1"></span>event [BswEvent](#page-86-2) \* aggr An event required by this module behavior.

*Class* **BswInternalBehavior**

[BswExclusiveArea](#page-80-2)

[BswInternalTriggering](#page-88-0)

BswInternalTriggering

[BswModeReceiver](#page-99-1)

PointPolicy

[Policy](#page-99-1)

[Policy](#page-80-2)

<span id="page-65-5"></span>[Point](#page-88-0)

<span id="page-65-3"></span>exclusiveArea Policy

<span id="page-65-4"></span>includedData TypeSet

internal TriggeringPoint

<span id="page-65-6"></span>internal TriggeringPoint Policy

<span id="page-65-7"></span>modeReceiver Policy

<span id="page-65-2"></span>modeSender Policy

66 of 325

characteristic value(s) needed by this BswInternal Behavior. The role name perInstanceParameter is chosen in analogy to the similar role in the context of SwcInternal

In contrast to constantMemory, this object is not allocated locally by the module's code, but by the BSW Scheduler and it is accessed from the BSW module via the BSW Scheduler API. The main use case is the support of

The aggregation is subject to variability with the purpose

**Tags:** atp.Splitkey=atp.Splitkey shortName, variation

**Tags:** atp.Splitkey=receptionPolicy, variationPoint.short

options of the Schedule Manager API generation.

**Tags:** atp.Splitkey=releasedTriggerPolicy, variation

**Tags:** atp.Splitkey=schedulerNamePrefix, variation

**Tags:** atp.Splitkey=sendPolicy, variationPoint.shortLabel

The aggregation is subject to variability with the purpose to support the conditional existence of ServiceNeeds. The aggregation is splitable in order to support that ServiceNeeds might be provided in later development

\* aggr Describes a read only memory object containing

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

of the Schedule Manager API generation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=serviceDependency, variation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

\* aggr Policy for a releasedTrigger. The policy selects the

to support implementation variants. **Stereotypes:** atpSplitable; atpVariation

4

Behavior.

Point.shortLabel

communication.

Point.shortLabel

the BswScheduler.

Point.ShortLabel

particular item.

Point.shortLabel

xml.sequenceOffset=40

steps.

5

— AUTOSAR CONFIDENTIAL —

<span id="page-66-5"></span>sendPolicy BswDataSendPolicy \* aggr Policy for a providedData. The policy selects the options

xml.sequenceOffset=50

Label

xml.sequenceOffset=45

xml.sequenceOffset=55

*Class* **BswInternalBehavior**

<span id="page-66-2"></span>receptionPolicy [BswDataReception](#page-100-3) [Policy](#page-100-3)

BswReleasedTrigger

[BswSchedulerName](#page-83-0)

Policy

[Prefix](#page-83-0)

<span id="page-66-0"></span>[BswService](#page-210-0) [Dependency](#page-210-0)

<span id="page-66-3"></span>releasedTrigger Policy

<span id="page-66-4"></span>schedulerName

Prefix

service Dependency

67 of 325

<span id="page-66-1"></span>[ParameterData](#page-102-2) [Prototype](#page-102-2)

perInstance Parameter

**Tags:** atp.Splitkey=triggerDirectImplementation, variation

\* aggr Specifies a trigger to be directly implemented via OS

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

4

**Table 6.2: BswInternalBehavior**

Figure [6.2](#page-68-2) and the next class tables shows the attributes of [BswModuleEntity](#page-69-0), its base class [ExecutableEntity](#page-68-1) and its specializations for called, scheduled and interrupt entities. These attributes are mainly required to configure the BSW Scheduler.

It is important to understand the difference between [BswModuleEntity](#page-69-0) and [BswMod](#page-33-1)[uleEntry](#page-33-1): The first one describes properties of a code fragment whereas the second one describes only the interface (i.e. the signature) used to invoke a code fragment.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

calls.

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

Point.shortLabel

xml.sequenceOffset=15

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

*Class* **BswInternalBehavior**

<span id="page-67-0"></span>**6.2 BSW Module Entity**

<span id="page-67-2"></span>[BswTriggerDirect](#page-98-1) [Implementation](#page-98-1)

triggerDirect Implementation

<span id="page-67-3"></span>variationPoint Proxy

<span id="page-67-1"></span>**6.2.1 Overview**

68 of 325

«enumeration» ReentrancyLevelEnum multicoreReentrant singleCoreReentrant nonReentrant

BswSchedulableEntity

**Figure 6.2: Relationships of meta-class BswModuleEntity**

<span id="page-68-0"></span>**[TPS\_BSWMDT\_04072] Executable entity in BSW** d The abstract meta-class [ExecutableEntity](#page-68-1) is not specific for the Basic Software, it is imported from the CommonStructure package of the meta-model and is defined as follows: c

<span id="page-68-1"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«atpVariation»

«atpVariation»

«atpVariation» +accessedModeGroup

«atpVariation»

«atpVariation»

«atpVariation»

+dataSendPoint 0..\*

0..\*

0..\*

0..\*

+dataReceivePoint

+managedModeGroup

+issuedTrigger 0..\*

1

+implementedEntry

+callPoint 0..\*

<span id="page-68-2"></span>BswCalledEntity

Identifiable

ExecutableEntity + minimumStartInterval: TimeValue + reentrancyLevel: ReentrancyLevelEnum [0..1]

BswInternalBehavior BswModuleEntity

«atpVariation,atpSplitable»

*[\(RS\\_BSWMD\\_00030,](#page-17-4) [RS\\_BSWMD\\_00046\)](#page-18-3)*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

*Class ExecutableEntity* (abstract)

*Note* Abstraction of executable code.

*Subclasses [BswModuleEntity](#page-69-0)*, [RunnableEntity](#page-289-0)

69 of 325

+entity 0..\*

AtpStructureElement InternalBehavior

AUTOSAR CP Release 4.4.0

BswModuleEntry

BswModuleCallPoint

ModeDeclarationGroupPrototype

BswVariableAccess

Trigger + swImplPolicy: SwImplPolicyEnum [0..1]

+ swCalibrationAccess: SwCalibrationAccessEnum [0..1]

BswInterruptEntity + interruptCategory: BswInterruptCategory

«enumeration» BswInterruptCategory cat1 cat2

+ interruptSource: String

ARElement AtpBlueprint AtpBlueprintable

Referrable

AtpPrototype

Referrable

AtpStructureElement Identifiable

Reason element the RTE resp. BSW Scheduler shall provide means to read the activation vector of this

If no activationReason element is provided the feature of being able to determine the activating RTEEvent is

referenced exclusive area through explicit API calls.

starts of an ExecutableEntity are guaranteed to be

documentation of the enumeration type ReentrancyLevel

Please note that nonReentrant interfaces can have also reentrant or multicoreReentrant implementations, and reentrant interfaces can also have multicoreReentrant

association to the same SwAddrMethod, it can be specified that several code entities (even of different modules or components) shall be located in the same memory without already specifying the memory section

\* aggr If the ExecutableEntity provides at least one activation

executable entity execution.

[ExclusiveArea](#page-80-1) \* ref This means that the executable entity can enter/leave the

[TimeValue](#page-304-0) 1 attr Specifies the time in seconds by which two consecutive

separated.

Enum for details.

implementations.

referenced exclusive area.

\* ref A mode group which is accessed via API call by this

required by this module or cluster. **Stereotypes:** atpVariation

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

or more internal triggers. **Stereotypes:** atpVariation

entity. It must be a ModeDeclarationGroupPrototype

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

\* ref Activation point used by the module entity to activate one

<span id="page-69-4"></span>[ExclusiveArea](#page-80-1) \* ref The executable entity runs completely inside the

itself.

disabled for this ExecutableEntity.

\* ref This represents the set of ExclusiveAreaNestingOrders recognized by this ExecutableEntity.

4

reentrancyLevel [ReentrancyLevelEnum](#page-71-2) 0..1 attr The reentrancy level of this ExecutableEntity. See the

swAddrMethod [SwAddrMethod](#page-138-0) 0..1 ref Addressing method related to this code entity. Via an

<span id="page-69-0"></span>**Table 6.3: ExecutableEntity**

5

— AUTOSAR CONFIDENTIAL —

*Note* Specifies the smallest code fragment which can be described for a BSW module or cluster within

*Class ExecutableEntity* (abstract)

[Order](#page-82-6)

*Class BswModuleEntity* (abstract)

AUTOSAR.

<span id="page-69-5"></span>[Prototype](#page-41-0)

activationPoint [BswInternalTriggering](#page-88-0) [Point](#page-88-0)

[ModeDeclarationGroup](#page-41-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Subclasses* [BswCalledEntity,](#page-73-2) [BswInterruptEntity,](#page-74-1) [BswSchedulableEntity](#page-73-3) *Attribute Type Mul. Kind Note*

*Base ARObject*, *[ExecutableEntity](#page-68-1)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

[ExecutableEntity](#page-277-1) [ActivationReason](#page-277-1)

[ExclusiveAreaNesting](#page-82-6)

<span id="page-69-2"></span>activation Reason

canEnter ExclusiveArea

exclusiveArea NestingOrder

<span id="page-69-3"></span>minimumStart Interval

runsInside ExclusiveArea

<span id="page-69-1"></span>accessedMode Group

70 of 325

The variablity of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which

**Tags:** vh.latestBindingTime=preCompileTime

called by this entry (usually via C function call). This information allows to set up a model of call chains. The variablity of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which

Note that this relation has been merked as obsolete, since the more powerful definition of a callPoint should be used.

4

<span id="page-70-8"></span>calledEntry [BswModuleEntry](#page-33-1) \* ref The entry of another (or the same) BSW module which is

doesn't.

doesn't.

<span id="page-70-5"></span>[BswVariableAccess](#page-79-3) \* aggr The data is received via the BSW Scheduler.

issuedTrigger [Trigger](#page-45-2) \* ref A trigger issued by this entity via BSW Scheduler API call.

<span id="page-70-3"></span>[BswModuleEntry](#page-33-1) 1 ref The entry which is implemented by this module entity.

dataSendPoint [BswVariableAccess](#page-79-3) \* aggr The data is sent via the BSW Scheduler.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation **Tags:** atp.Status=removed

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

0..1 ref A prefix to be used in generated names for the Bsw

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

with exclusive areas, header file names. Details are defined in the SWS RTE.

module or cluster.

module or cluster.

names.

**Table 6.4: BswModuleEntity**

<span id="page-70-1"></span>**[TPS\_BSWMDT\_04019] [BswModuleEntity](#page-69-0) attributes for exchange of modes and triggers** d The attributes [BswModuleEntity](#page-69-0).[managedModeGroup](#page-70-2), [BswModuleEn](#page-69-0)[tity](#page-69-0).[accessedModeGroup](#page-69-1) and [BswModuleEntity](#page-69-0).[issuedTrigger](#page-70-3) specify, that

— AUTOSAR CONFIDENTIAL —

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

\* ref A mode group which is managed by this entity. It must be

It must be a BswTrigger released (i.e. owned) by this

a ModeDeclarationGroupPrototype provided by this

ModuleScheduler in the context of this BswModuleEntity, for example entry point prototypes, macros for dealing

The prefix supersedes default rules for the prefix of those

<span id="page-70-4"></span>callPoint [BswModuleCallPoint](#page-75-4) \* aggr A call point used in the code of this entitiy.

*Class BswModuleEntity* (abstract)

<span id="page-70-6"></span>dataReceive Point

<span id="page-70-7"></span>implemented Entry

<span id="page-70-2"></span>managedMode Group

schedulerName

Prefix

71 of 325

[ModeDeclarationGroup](#page-41-0)

[BswSchedulerName](#page-83-0)

<span id="page-70-0"></span>**6.2.2 BSW Module Entity Attributes**

[Prototype](#page-41-0)

[Prefix](#page-83-0)

this [BswModuleEntity](#page-69-0) initiates resp. receives mode switches or activates triggers for other modules by using the BSW Scheduler API. This is mandatory information to configure the BSW Scheduler. c*[\(RS\\_BSWMD\\_00030,](#page-17-4) [RS\\_BSWMD\\_00056,](#page-19-3)*

For an explanation of the attributes [dataSendPoint](#page-70-5) and [dataReceivePoint](#page-70-6) see

**[TPS\_BSWMDT\_04103] [BswModuleEntity](#page-69-0) reentrancy level** d With the optional attribute reentrancyLevel a [BswModuleEntity](#page-69-0) can state its implemented reentrancy level within the limits given by its interface(see [\[constr\\_4077\]](#page-71-3)). This attribute is

If this attribute is omitted, reentrancy is assumed to be implemented as defined by the attribute [BswModuleEntity](#page-69-0).[implementedEntry](#page-70-7).[isReentrant](#page-33-5), in which case

multicoreReentrant Unlimited concurrent execution of this entity is possible, including preemption and parallel execution

**Table 6.5: ReentrancyLevelEnum**

The actually implemented reentrancy level can only be "better" than stated on the in-

• If the attribute [isReentrant](#page-33-5) of a [BswModuleEntry](#page-33-1) referred by an [BswMod](#page-69-0)[uleEntity](#page-69-0) in the role implementedEntry has the value true, then the attribute reentrancyLevel of the same [BswModuleEntity](#page-69-0) (if it exists) can only

• If the attribute [isReentrant](#page-33-5) of a [BswModuleEntry](#page-33-1) referred by an [BswMod](#page-69-0)[uleEntity](#page-69-0) in the role implementedEntry has the values false, then there are no retrictions for the values of the attribute reentrancyLevel of the same

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

have the values [singleCoreReentrant](#page-71-4) or multiCoreReentrant.

<span id="page-71-3"></span>**[constr\_4077] Constraints for [BswModuleEntity](#page-69-0).reentrancyLevel** d

Pseudo-concurrent execution (i.e. preemption) of this entity is possible on single core systems.

For an explanation of the attribute [callPoint](#page-70-4) see chapter [6.3](#page-75-0)

true means single core reentrancy. c*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior *Note* Specifies if and in which kinds of environments an entity is reentrant.

<span id="page-71-2"></span>on multi core systems.

<span id="page-71-0"></span>**6.2.3 BSW Module Entity Constraints**

terface level, as the following constraint says:

[BswModuleEntity](#page-69-0) (if it exists).

**Tags:** atp.EnumerationValue=0 nonReentrant Concurrent execution of this entity is not possible. **Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

especially targeted at multicore scenarios.

*Enumeration* **ReentrancyLevelEnum**

*Literal Description*

*[RS\\_BSWMD\\_00059\)](#page-19-5)*

<span id="page-71-1"></span>chapter [6.4.](#page-78-0)

<span id="page-71-4"></span>singleCore Reentrant

72 of 325

A [BswModuleEntity](#page-69-0) can only implement resp. use elements which have been de-

• [BswModuleEntity](#page-69-0).[implementedEntry](#page-70-7) must refer to an element declared as

• [BswModuleEntity](#page-69-0).[callPoint](#page-70-4).[calledEntry](#page-76-2) - where [callPoint](#page-70-4) is instantiated from [BswDirectCallPoint](#page-76-3) - must refer to an element declared as [ex](#page-29-3)[pectedEntry](#page-29-3) or [implementedEntry](#page-30-1) of the enclosing [BswModuleDescrip-](#page-29-2)

• [BswModuleEntity](#page-69-0).[callPoint](#page-70-4).[calledEntry](#page-76-2) - where [callPoint](#page-70-4) is instantiated from [BswSynchronousServerCallPoint](#page-77-2) or [BswAsyn](#page-77-3)[chronousServerCallPoint](#page-77-3) - must refer to an element declared as [re](#page-31-2)[quiredClientServerEntry](#page-31-2) of the enclosing [BswModuleDescription](#page-29-2).

• [BswModuleEntity](#page-69-0).[callPoint](#page-70-4) - where [callPoint](#page-70-4) is instantiated from [BswAsynchronousServerCallResultPoint](#page-78-1) - must refer to an [BswAsyn](#page-77-3)[chronousServerCallPoint](#page-77-3) declared in turn as callPoint of the same

• [BswModuleEntity](#page-69-0).[issuedTrigger](#page-70-3) must refer to an element declared as [re-](#page-30-3)

• [BswModuleEntity](#page-69-0).[managedModeGroup](#page-70-2) must refer to an element declared as

• [BswModuleEntity](#page-69-0).[accessedModeGroup](#page-69-1) must refer to an element declared

• [BswModuleEntity](#page-69-0).[dataSendPoint](#page-70-5).[accessedVariable](#page-79-4) must refer to an element declared as [providedData](#page-30-6) of the enclosing [BswModuleDescription](#page-29-2)

• [BswModuleEntity](#page-69-0).[dataReceivePoint](#page-70-6).[accessedVariable](#page-79-4) must refer to an element declared as [requiredData](#page-31-3) of the enclosing [BswModuleDescrip-](#page-29-2)

• an [accessedModeGroup](#page-69-1) should be allowed to refer to an element declared as

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[leasedTrigger](#page-30-3) of the enclosing [BswModuleDescription](#page-29-2)

[providedModeGroup](#page-30-2) of the enclosing [BswModuleDescription](#page-29-2)

as [requiredModeGroup](#page-31-0) of the enclosing [BswModuleDescription](#page-29-2)

<span id="page-72-0"></span>clared on the interface level of the respective module or cluster, in other words:

[implementedEntry](#page-30-1) of the enclosing [BswModuleDescription](#page-29-2)

**[constr\_4022] [BswModuleEntity](#page-69-0) only uses the module's interface** d

c*()*

[tion](#page-29-2).

[tion](#page-29-2)

c*()*

73 of 325

[BswModuleEntity](#page-69-0).

[providedModeGroup](#page-30-2)

<span id="page-73-0"></span>**6.2.4 BswCalledEntity**

straints apply:

c*()*

'callback'

Server communication.

<span id="page-73-1"></span>**6.2.5 BswSchedulableEntity**

*Class* **BswSchedulableEntity**

<span id="page-73-5"></span>constraints apply:

'task'

c*()*

74 of 325

*Class* **BswCalledEntity**

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-73-4"></span>**[constr\_4016] [BswCalledEntity](#page-73-2) constraints** d

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

**[constr\_4017] [BswSchedulableEntity](#page-73-3) constraints** d

<span id="page-73-3"></span>so-called "main" function.

*Attribute Type Mul. Kind Note* – – – – –

*Note* BSW module entity which is designed to be called from another BSW module or cluster.

*Base ARObject*, *[BswModuleEntity](#page-69-0)*, *[ExecutableEntity](#page-68-1)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

<span id="page-73-2"></span>**Table 6.6: BswCalledEntity**

[BswCalledEntity](#page-73-2) represents an "ordinary" function call for which the following con-

• [BswCalledEntity](#page-73-2).[implementedEntry](#page-70-7).[callType](#page-33-3) must be 'regular' or

• [BswCalledEntity](#page-73-2).[implementedEntry](#page-70-7).[executionContext](#page-33-4) is in general not restricted, but see [\[constr\\_4076\]](#page-54-4) for constraints on the server side of a Client-

*Note* BSW module entity, which is designed for control by the BSW Scheduler. It may for example implement a

**Table 6.7: BswSchedulableEntity**

[BswSchedulableEntity](#page-73-3) represents a scheduled function call for which the following

• [BswModuleEntity](#page-69-0).[implementedEntry](#page-70-7).[callType](#page-33-3) must be 'scheduled'

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• [BswModuleEntity](#page-69-0).[implementedEntry](#page-70-7).[executionContext](#page-33-4) must be

*Base ARObject*, *[BswModuleEntity](#page-69-0)*, *[ExecutableEntity](#page-68-1)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

<span id="page-74-0"></span>**6.2.6 BswInterruptEntity**

<span id="page-74-3"></span>interrupt Category

*Class* **BswInterruptEntity**

*Enumeration* **BswInterruptCategory**

*Literal Description*

<span id="page-74-4"></span>straints apply:

rupt'

c*()*

75 of 325

[gory](#page-74-3) is 'Cat1'

[gory](#page-74-3) is 'Cat2'

*Note* Category of the interrupt service

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* BSW module entity, which is designed to be triggered by an interrupt.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**[constr\_4018] [BswInterruptEntity](#page-74-1) constraints** d

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[BswModuleEntity](#page-69-0)*, *[ExecutableEntity](#page-68-1)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

interruptSource [String](#page-293-3) 1 attr Allows a textual documentation of the intended interrupt

<span id="page-74-2"></span>**Table 6.8: BswInterruptEntity**

cat1 Cat1 interrupt routines are not controlled by the OS and are only allowed to make a very limited

cat2 Cat2 interrupt routines are controlled by the OS and they are allowed to make OS calls. The Bsw

InterruptEntity is implemented by the interrupt handler, which is called from the OS.

**Table 6.9: BswInterruptCategory**

[BswInterruptEntity](#page-74-1) represents an interrupt routine for which the following con-

• [BswInterruptEntity](#page-74-1).[implementedEntry](#page-70-7).[callType](#page-33-3) must be 'inter-

• [BswInterruptEntity](#page-74-1).[implementedEntry](#page-70-7).[executionContext](#page-33-4) must be 'interruptCat1' if and only if [BswInterruptEntity](#page-74-1).[interruptCate-](#page-74-3)

• [BswInterruptEntity](#page-74-1).[implementedEntry](#page-70-7).[executionContext](#page-33-4) must be 'interruptCat2' if and only if [BswInterruptEntity](#page-74-1).[interruptCate-](#page-74-3)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

source.

selection of OS calls to enable and disable all interrupts. The BswInterruptEntity is implemented by the interrupt service routine, which is directly called from the interrupt vector (not via the OS).

<span id="page-74-1"></span>[BswInterruptCategory](#page-74-2) 1 attr Category of the interrupt

By aggregation of [BswModuleCallPoint](#page-75-4)s a [BswModuleEntity](#page-69-0) defines how it uses

[BswModuleEntry](#page-33-1)-s in order to call into other (or the same) BSW module.

BswSynchronousServerCallPoint

BswDirectCallPoint

BswAsynchronousServerCallPoint

+asynchronousServerCallPoint 1

BswAsynchronousServerCallResultPoint

<span id="page-75-4"></span>**Figure 6.3: Details of BswModuleCallPoint**

*Note* Represents a point at which a BswModuleEntity handles a procedure call into a BswModuleEntry, either

*Subclasses* [BswAsynchronousServerCallPoint,](#page-77-3) [BswAsynchronousServerCallResultPoint,](#page-78-1) [BswDirectCallPoint,](#page-76-3) [Bsw](#page-77-2)

**Table 6.10: BswModuleCallPoint**

<span id="page-75-3"></span>**[TPS\_BSWMDT\_04018] Usage of [BswDirectCallPoint](#page-76-3)** d The meta-class [BswDi](#page-76-3)[rectCallPoint](#page-76-3) aggregated in the role [callPoint](#page-70-4) in a [BswModuleEntity](#page-69-0) allows to declare which entry of another module (or the same module) is called in the code of the given [BswModuleEntity](#page-69-0) directly, i.e. not via the BSW Scheduler. c

— AUTOSAR CONFIDENTIAL —

<span id="page-75-0"></span>**6.3 BSW Module Call Point**

Referrable BswModuleCallPoint

*Class BswModuleCallPoint* (abstract)

*Base ARObject*, *[Referrable](#page-288-1)*

<span id="page-75-2"></span>**6.3.2 Direct Call Points**

*[\(RS\\_BSWMD\\_00047\)](#page-18-6)*

76 of 325

<span id="page-75-5"></span>context Limitation

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

directly or via the BSW Scheduler.

[SynchronousServerCallPoint](#page-77-2) *Attribute Type Mul. Kind Note*

> [BswDistinguished](#page-112-0) [Partition](#page-112-0)

<span id="page-75-1"></span>**6.3.1 Overview**

AUTOSAR CP Release 4.4.0

Referrable

ARElement AtpBlueprint AtpBlueprintable

BswInterfaces:: BswModuleClientServerEntry

+calledEntry

+calledEntry

+calledEntry

1

1

\* ref The existence of this reference indicates that the call

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

DistinguishedPartitions.

point is used only in the context of the referred Bsw

1

BswInterfaces::BswModuleEntry

+encapsulatedEntry 1

0..1 ref This indicates that the call point is located at the deepest

level inside one or more ExclusiveAreas that are nested

*Class* **BswDirectCallPoint**

calledFrom WithinExclusive

Area

see [6.5.](#page-79-0)

<span id="page-76-4"></span>call:

c*()*

<span id="page-76-3"></span>BSW Scheduler.

configure the BSW Scheduler. *Base ARObject*, *[BswModuleCallPoint](#page-75-4)*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

<span id="page-76-2"></span>[ExclusiveAreaNesting](#page-82-6)

code fragment a call is actually invoked.

value 'regular' or 'callback'

<span id="page-76-0"></span>**6.3.3 Client-Server Call Points**

the BSW Scheduler.

77 of 325

[Order](#page-82-6)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* Represents a concrete point in the code from where a BswModuleEntry is called directly, i.e. not via the

**Table 6.11: BswDirectCallPoint**

Note that this is not a mandatory information in order to be able to integrate a module, but it is a very important information if an integrator wants to analyze a call chain among several modules in order to setup a proper scheduling. It is further important to note that this attribute contains additional information in comparison to [BswMod](#page-29-2)[uleDescription](#page-29-2).[bswModuleDependency](#page-29-4), because the latter only denotes the dependencies between the module interfaces whereas [calledEntry](#page-70-8) shows from which

In addition, a [BswDirectCallPoint](#page-76-3) contains information about resource locking

Of course, the execution context (like task, interrupt, etc.) is preserved during a direct

**[constr\_4015] [calledEntry](#page-76-2) constraints for direct calls** d The following holds if

• [BswModuleEntity](#page-69-0).callPoint.[calledEntry](#page-76-2).[executionContext](#page-33-4) must be identical to [BswModuleEntity](#page-69-0).[implementedEntry](#page-70-7).[executionContext](#page-33-4)

• [BswModuleEntity](#page-69-0).callPoint.[calledEntry](#page-76-2).[callType](#page-33-3) must have the

<span id="page-76-1"></span>**[TPS\_BSWMDT\_04102] Usage of [BswSynchronousServerCallPoint](#page-77-2)** d The meta-class [BswSynchronousServerCallPoint](#page-77-2) aggregated in the role [callPoint](#page-70-4) in a [BswModuleEntity](#page-69-0) allows to declare which entry of another module (or the same module) is called synchronously in the code of the client-side [BswModuleEntity](#page-69-0) via

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

callPoint is aggregated as an instance of [BswDirectCallPoint](#page-76-3):

calledEntry [BswModuleEntry](#page-33-1) 1 ref The BswModuleEntry called at this point.

This information can be used to analyze call tree and resource locking scenarios. It is not needed to

in the given order.

The intended use case is inter-partition or inter-core communication.[1](#page-77-4) Note that it is a valid use case for a given [BswInternalBehavior](#page-64-0) to have two different [BswMod](#page-69-0)[uleEntity](#page-69-0)-s which eventually run on different partitions and/or processor cores. c

**Table 6.12: BswSynchronousServerCallPoint**

In the same way as a [BswDirectCallPoint](#page-76-3) also a [BswSynchronousServer-](#page-77-2)

<span id="page-77-0"></span>**[TPS\_BSWMDT\_04104] Usage of [BswAsynchronousServerCallPoint](#page-77-3)** d The meta-class [BswAsynchronousServerCallPoint](#page-77-3) aggregated in the role [call-](#page-70-4)[Point](#page-70-4) in a [BswModuleEntity](#page-69-0) allows to declare which entry of another module (or the same module) is called asynchronously in the code of the client-side [BswMod-](#page-69-0)

The intended use case is inter-partition or inter-core communication. Note that it is a valid use case for a given [BswInternalBehavior](#page-64-0) to have two different [BswMod](#page-69-0)[uleEntity](#page-69-0)-s which eventually run on different partitions and/or processor cores. c

<span id="page-77-3"></span>1 ref The entry to be called.

**Table 6.13: BswAsynchronousServerCallPoint**

<span id="page-77-1"></span>**[TPS\_BSWMDT\_04105] Usage of [BswAsynchronousServerCallResultPoint](#page-78-1)** d The meta-class [BswAsynchronousServerCallResultPoint](#page-78-1) aggregated in the role [callPoint](#page-70-4) in a [BswModuleEntity](#page-69-0) indicates that the client-side [BswMod](#page-69-0)[uleEntity](#page-69-0) has the possibility to retrieve the results (return value and arguments)

<span id="page-77-4"></span><sup>1</sup>This does not exclude configurations where client and server are executed in the same partition

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-77-2"></span>1 ref The entry to be called.

in the given order.

0..1 ref This indicates that the call point is located at the deepest

level inside one or more ExclusiveAreas that are nested

*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

calledFrom WithinExclusive

Area

*Class* **BswSynchronousServerCallPoint**

<span id="page-77-5"></span>calledEntry [BswModuleClientServer](#page-52-1) [Entry](#page-52-1)

[Order](#page-82-6)

[uleEntity](#page-69-0) via the BSW Scheduler.

*Class* **BswAsynchronousServerCallPoint**

<span id="page-77-6"></span>calledEntry [BswModuleClientServer](#page-52-1) [Entry](#page-52-1)

*Base ARObject*, *[BswModuleCallPoint](#page-75-4)*, *[Referrable](#page-288-1)*

within the limits defined by [contextLimitation](#page-75-5).

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* Represents an asynchronous procedure call point via the BSW Scheduler.

*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

78 of 325

*Base ARObject*, *[BswModuleCallPoint](#page-75-4)*, *[Referrable](#page-288-1)*

[ExclusiveAreaNesting](#page-82-6)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* Represents a synchronous procedure call point via the BSW Scheduler.

[CallPoint](#page-77-2) contains information about resource locking see [6.5.](#page-79-0)

<span id="page-78-1"></span>1 ref The call point invoking the call to which the result belongs.

of a former asynchronous call done via the associated [BswAsynchronousServer-](#page-77-3)

*Note* The callback point for an BswAsynchronousServerCallPoint i.e. the point at which the result can be

**Table 6.14: BswAsynchronousServerCallResultPoint**

Note that the [BswModuleEntity](#page-69-0) that retrieves such a result may be scheduled in different ways: It may be started via a [BswAsynchronousServerCallReturnsEvent](#page-94-1)

• The [BswModuleClientServerEntry](#page-52-1) aggregated as [calledEntry](#page-77-5) in a [BswSynchronousServerCallPoint](#page-77-2) must have the attribute [isSyn-](#page-53-3)

• The [BswModuleClientServerEntry](#page-52-1) aggregated as [calledEntry](#page-77-6) in a [BswAsynchronousServerCallPoint](#page-77-3) must have the attribute [isSyn-](#page-53-3)

By aggregation of meta-class [BswVariableAccess](#page-79-3) a [BswModuleEntity](#page-69-0) defines how it accesses data for (potential) inter-partition communication with another (or the

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-78-2"></span>**[constr\_4079] [calledEntry](#page-77-5) constraints for client-server calls** d

[CallPoint](#page-77-3). c*[\(RS\\_BSWMD\\_00066\)](#page-20-3)*

asynchronous ServerCallPoint

c*()*

*Class* **BswAsynchronousServerCallResultPoint**

*Base ARObject*, *[BswModuleCallPoint](#page-75-4)*, *[Referrable](#page-288-1)*

[BswAsynchronous](#page-77-3) [ServerCallPoint](#page-77-3)

and/or by other kind of [BswEvent](#page-86-2)s.

[chronous](#page-53-3) = true.

[chronous](#page-53-3) = false.

same) BSW module.

79 of 325

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

retrieved from the BSW Scheduler.

*Attribute Type Mul. Kind Note*

<span id="page-78-0"></span>**6.4 BSW Sender-Receiver Data Access**

VariableDataPrototype

+accessedVariable 1

AutosarDataPrototype

ExecutableEntity

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

Prototype via the BSW Scheduler.

*Attribute Type Mul. Kind Note*

[BswDistinguished](#page-112-0) [Partition](#page-112-0)

InternalBehavior

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation»

«atpVariation»

<span id="page-79-3"></span>**Figure 6.4: Usage of BswVariableAccess**

*Note* The presence of a BswVariableAccess implies that a BswModuleEntity needs access to a VariableData

[VariableDataPrototype](#page-102-0) 1 ref The data accessed via the BSW Scheduler.

**Table 6.15: BswVariableAccess**

<span id="page-79-2"></span>**[TPS\_BSWMDT\_04106] [BswModuleEntity](#page-69-0) attributes for sender-receiver data exchange** d The attributes [BswModuleEntity](#page-69-0).[dataSendPoint](#page-70-5) and [BswMod](#page-69-0)[uleEntity](#page-69-0).[dataReceivePoint](#page-70-6) specify, that this [BswModuleEntity](#page-69-0) has access to the BSW Scheduler in order to send resp. receive the data declared in the referred [VariableDataPrototype](#page-102-0). This is targeted at inter-partition and/or multicore com-

<span id="page-79-1"></span>**[TPS\_BSWMDT\_04073] Exclusive area in BSW** d The meta-class [ExclusiveArea](#page-80-1) (including the associations from [ExecutableEntity](#page-68-1)) is not specific for the Basic Software, is is imported from the CommonStructure package of the meta-model and

<span id="page-79-5"></span><sup>2</sup>This does not exclude configurations where sender and receiver are executed in the same partition

— AUTOSAR CONFIDENTIAL —

The kind of access is specified by the role in which the class is used.

c*[\(RS\\_BSWMD\\_00067\)](#page-20-4)*

+providedData 0..\*

+requiredData 0..\*

+dataSendPoint 0..\*

+dataReceivePoint

0..\*

BswModuleEntity

BswInternalBehavior

+internalBehavior 0..\*

*Class* **BswVariableAccess**

*Base ARObject*, *[Referrable](#page-288-1)*

munication scenarios.[2](#page-79-5)

<span id="page-79-0"></span>**6.5 BSW Exclusive Areas**

is defined as follows: c*[\(RS\\_BSWMD\\_00060\)](#page-19-6)*

within the limits defined by [contextLimitation](#page-79-6).

<span id="page-79-4"></span>accessed Variable

<span id="page-79-6"></span>context Limitation

80 of 325

«atpSplitable»

«atpVariation,atpSplitable» +entity 0..\*

BswModuleDescription

AUTOSAR CP Release 4.4.0

Referrable

BswVariableAccess

\* ref The existence of this reference indicates that the variable

BswDistinguishedPartitions.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

is recevied resp. sent only in the context of the referred

<span id="page-80-2"></span>of Enter and Exit APIs for the whole BSW module is requested from the SchM or if the set of Enter and Exit

APIs is expected per BswModuleEntity. The default value is "common".

*Class* **ExclusiveArea**

*Class* **BswExclusiveAreaPolicy**

*Base ARObject*, *BswApiOptions*

*Enumeration* **ApiPrincipleEnum**

Module

*Literal Description*

*[\(RS\\_BSWMD\\_00064\)](#page-19-7)*

81 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* The ExclusiveArea for which the BSW Scheduler using this policy.

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Note* This enumeration represents the ability to control the granularity of API generation.

common The Rte or SchM API is provided for the whole software component / BSW Module

perExecutable The Rte or SchM API is provided for a specific ExecutableEntity of a software component / BSW

**Table 6.18: ApiPrincipleEnum**

<span id="page-80-0"></span>**[TPS\_BSWMDT\_04154] [ExclusiveArea](#page-80-1) is entered and exit by common set of API** d If the [BswExclusiveAreaPolicy](#page-80-2).[apiPrinciple](#page-80-4) is set to "common" the SchM provides one sets of enter and exit APIs for the whole BSW module. c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Attribute Type Mul. Kind Note*

*Note* Prevents an executable entity running in the area from being preempted.

<span id="page-80-1"></span>**Table 6.16: ExclusiveArea**

For certain implementations of the [ExclusiveArea](#page-80-1) mechanisms it is advantageous if each [BswModuleEntity](#page-69-0) uses a distinct set of enter and exit APIs. This distinct set of APIs support [ExclusiveArea](#page-80-1) implementations where for the highest prior [RunnableEntity](#page-289-0)(s) the lock is omitted. This is possible when the highest prior [BswModuleEntity](#page-69-0)(s) cannot get interrupted by [BswModuleEntity](#page-69-0)s scheduled with lower priority in any circumstance. To support this kind of implementations the software component description has to state that it requests APIs individually for each [BswMod](#page-69-0)[uleEntity](#page-69-0) accessing an [ExclusiveArea](#page-80-1) with the canEnterExclusiveArea manner.

<span id="page-80-4"></span>apiPrinciple [ApiPrincipleEnum](#page-80-3) 0..1 attr Specifies for this ExclusiveArea if either one common set

exclusiveArea [ExclusiveArea](#page-80-1) 1 ref The ExclusiveArea for which the BSW Scheduler using

<span id="page-80-3"></span>**Table 6.17: BswExclusiveAreaPolicy**

this policy.

In this case the same enter and exit code is executed by all affected [BswModuleEn](#page-69-0)[tity](#page-69-0)s and there is no way to have a special treatment for the [BswModuleEntity](#page-69-0)s

**[TPS\_BSWMDT\_04155] [ExclusiveArea](#page-80-1) is entered and exit by individual set of API** d If the [BswExclusiveAreaPolicy](#page-80-2).[apiPrinciple](#page-80-4) is set to "perExecutable" the SchM provides individual sets of enter and exit APIs for each affected [BswMod-](#page-69-0)

In this case enter and exit code for the [BswModuleEntity](#page-69-0) executed in the highest

To avoid contradicting settings of [BswExclusiveAreaPolicy](#page-80-2)s for one [Exclu-](#page-80-1)

<span id="page-81-1"></span>**[constr\_4097] Limitation on the number of [BswExclusiveAreaPolicy](#page-80-2)s** d An [Ex](#page-80-1)[clusiveArea](#page-80-1) can only be referenced by at most one [BswExclusiveAreaPolicy](#page-80-2).

Identifiable

+exclusiveAreaNestingOrder

0..\*

+exclusiveArea 0..\* {ordered}

0..\* +runsInsideExclusiveArea

Identifiable

BswDirectCallPoint

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswSynchronousServerCallPoint

ExclusiveArea

«atpVariation,atpSplitable»

+exclusiveArea 0..\*

ExecutableEntity

Referrable BswModuleCallPoint

<span id="page-81-2"></span>**Figure 6.5: Details of defining [ExclusiveArea](#page-80-1)s in BSWMDT**

In addition to defining that a [BswModuleEntity](#page-69-0) can enter an exclusive area or completely runs in an exclusive area, it is possible to define possible nesting orders of exclusive areas. Furthermore one can define at which level of a nesting order function calls are invoked from the [BswModuleEntity](#page-69-0). The information on nesting orders can

— AUTOSAR CONFIDENTIAL —

be used to analyze the call tree with respect to resource locking scenarios.

«atpVariation» +callPoint 0..\*

Figure [6.5](#page-81-2) shows the detailed meta-model of exclusive areas in BSW.

BswInternalBehavior BswModuleEntity

+entity 0..\*

«atpVariation,atpSplitable»

+canEnterExclusiveArea 0..\*

«atpVariation,atpSplitable»

<span id="page-81-0"></span>executed in the highest prior context.

[uleEntity](#page-69-0). c*[\(RS\\_BSWMD\\_00064\)](#page-19-7)*

priority context can be left empty.

[siveArea](#page-80-1) [\[constr\\_4097\]](#page-81-1) applies.

AtpStructureElement InternalBehavior

c*()*

82 of 325

AUTOSAR CP Release 4.4.0

Referrable

0..1

+calledFromWithinExclusiveArea

0..1

ExclusiveAreaNestingOrder

0..\*

+calledFromWithinExclusiveArea

+exclusiveAreaNestingOrder

<span id="page-82-6"></span>Areas can be used in terms of the nesting order.

*Class* **ExclusiveAreaNestingOrder**

*Base ARObject*, *[Referrable](#page-288-1)*

<span id="page-82-3"></span>*[\(RS\\_BSWMD\\_00064\)](#page-19-7)*

s. c*[\(RS\\_BSWMD\\_00064\)](#page-19-7)*

ior. c*[\(RS\\_BSWMD\\_00064\)](#page-19-7)*

83 of 325

<span id="page-82-0"></span>**6.6 BSW Scheduler Name Prefix**

tribute [BswModuleDescription](#page-29-2).[shortName](#page-288-0).

exclusive Area (ordered)

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to define a nesting order of ExclusiveAreas. A nesting order (that

**Table 6.19: ExclusiveAreaNestingOrder**

<span id="page-82-2"></span>**[TPS\_BSWMDT\_04081] [ExclusiveAreaNestingOrder](#page-82-6)** d The optional [Exclu](#page-82-6)[siveAreaNestingOrder](#page-82-6)s shall (if used at all) describe possible nesting orders (including single [ExclusiveArea](#page-80-1)s) which can occur in the [BswModuleEntity](#page-69-0). Each possible locking situation requires its own [ExclusiveAreaNestingOrder](#page-82-6). c

**[TPS\_BSWMDT\_04082] Indicate that the locking behavior is fully described for [BswModuleEntity](#page-69-0)** d All [ExclusiveArea](#page-80-1)s which are configured in the [Internal-](#page-63-0)[Behavior](#page-63-0) should be referenced by an [ExclusiveAreaNestingOrder](#page-82-6) to indicate that the locking behavior is fully described for the corresponding [BswModuleEntity](#page-69-0)-

<span id="page-82-4"></span>**[TPS\_BSWMDT\_04083] Locking behavior is not described for [BswModuleEn](#page-69-0)[tity](#page-69-0)-s** d If [ExclusiveArea](#page-80-1)s are not referenced by any [ExclusiveAreaNestin](#page-82-6)[gOrder](#page-82-6) (this is the default scenario), this means that the locking behavior is not described for the corresponding [BswModuleEntity](#page-69-0)-s and the provided information might be incomplete and cannot be used for a global offline analysis of locking behav-

<span id="page-82-5"></span>**[TPS\_BSWMDT\_04084] Relation of [BswModuleCallPoint](#page-75-4) to [ExclusiveAre](#page-82-6)[aNestingOrder](#page-82-6)** d In case other [BswModuleEntity](#page-69-0)s are called from within the [BswModuleEntity](#page-69-0) the [ExclusiveAreaNestingOrder](#page-82-6) can then be referenced by one or several [BswModuleCallPoint](#page-75-4)s to specify the calling environment of the in-

<span id="page-82-1"></span>**[TPS\_BSWMDT\_04020] Usage of [BswSchedulerNamePrefix](#page-83-0)** d The Basic Software Scheduler API defines several generated artifacts (macro code and header file names) containing a so-called **module prefix**. This is by default derived from the at-

However in order to allow a more fine granular definition of these artifacts, it is possible to specify own prefixes within a [BswInternalBehavior](#page-64-0) and assign them individually to each [BswSchedulableEntity](#page-73-3). Such an assignment will supersede

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

voked function with regard to [ExclusiveArea](#page-80-1)s. c*[\(RS\\_BSWMD\\_00064\)](#page-19-7)*

may occur in the executable code) is formally defined to be able to analyze the resource locking behavior.

[ExclusiveArea](#page-80-1) \* ref This represents a specific scenario of how Exclusive

ExecutableEntity BswModuleEntity

case) either a complete replacement or a prefix.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+entity 0..\*

the prefix given by [BswModuleDescription](#page-29-2).[shortName](#page-288-0). This is especially useful if the BSWMD in questions represents a cluster of several other modules. c

Note that this prefix cannot be used to modify any names visible in the module's interface to other modules, namely module abbreviations being part of [BswModuleEn-](#page-33-1)

Figure [6.6](#page-83-1) and the following class table show how the meta-class [BswScheduler-](#page-83-0)[NamePrefix](#page-83-0) is placed in the meta-model. Refer to [\[13\]](#page-10-12) for the details how this infor-

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

0..\*

<span id="page-83-1"></span><span id="page-83-0"></span>**Figure 6.6: Name Prefix for BSW Scheduler artifacts**

*Note* A prefix to be used in names of generated code artifacts which make up the interface of a BSW module

<span id="page-83-2"></span>**Table 6.20: BswSchedulerNamePrefix**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete replacement or a

*Subclasses* [BswSchedulerNamePrefix,](#page-83-0) [ExecutableEntityActivationReason,](#page-277-1) [SectionNamePrefix,](#page-140-1) SymbolProps,

symbol CIdentifier 1 attr The symbol to be used as (depending on the concrete

**Table 6.21: ImplementationProps**

— AUTOSAR CONFIDENTIAL —

+schedulerNamePrefix

ImplementationProps BswSchedulerNamePrefix

+schedulerNamePrefix 0..1

*[\(RS\\_BSWMD\\_00014,](#page-16-6) [RS\\_BSWMD\\_00030\)](#page-17-4)*

[try](#page-33-1).[shortName](#page-288-0) cannot be superseded by it.

InternalBehavior BswInternalBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

prefix when generating code artifacts.

*Attribute Type Mul. Kind Note*

mation is used by the RTE generator.

*Class* **BswSchedulerNamePrefix**

to the BswScheduler. *Base ARObject*, *[ImplementationProps](#page-83-2)*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note* – – – – –

*Class ImplementationProps* (abstract)

SymbolicNameProps

*Base ARObject*, *[Referrable](#page-288-1)*

84 of 325

<span id="page-84-2"></span>**[TPS\_BSWMDT\_04021] Usage of [BswEvent](#page-86-2)** d The abstract class [BswEvent](#page-86-2) is used as base class for all kinds of events which can start a [BswModuleEntity](#page-69-0) (which means it does not include direct function calls that are not visible to the BSW Scheduler). Figure [6.7](#page-85-0) gives an overview on these events and their association to the different kinds of [BswModuleEntity](#page-69-0). c*[\(RS\\_BSWMD\\_00053,](#page-19-8) [RS\\_BSWMD\\_00054,](#page-19-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-84-0"></span>**6.7 BSW Event**

*[RS\\_BSWMD\\_00057\)](#page-19-4)*

85 of 325

<span id="page-84-1"></span>**6.7.1 Overview**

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

BswModeSwitchEvent + activation: ModeActivationKind

BswModeSwitchedAckEvent

BswDataReceivedEvent

BswModeManagerErrorEvent

<span id="page-85-0"></span>BswAsynchronousServerCallReturnsEvent

**Figure 6.7: Overview on [BswEvent](#page-86-2)s**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+ period: TimeValue

BswInternalBehavior

+startsOnEvent

1

BswEvent

«atpVariation,atpSplitable» +event 0..\*

BswScheduleEvent

86 of 325

AUTOSAR CP Release 4.4.0

BswSchedulableEntity

\* ref The existence of this reference indicates that the usage of

DistinguishedPartitions.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=disabledInMode

the event is limited to the context of the referred Bsw

*Class BswEvent* (abstract)

<span id="page-86-6"></span>context Limitation

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* BswEvent that is able to start a BswSchedulabeEntity.

*Attribute Type Mul. Kind Note* – – – – –

*Subclasses* [BswOperationInvokedEvent,](#page-93-1) *[BswScheduleEvent](#page-86-3) Attribute Type Mul. Kind Note*

> <span id="page-86-5"></span>[BswDistinguished](#page-112-0) [Partition](#page-112-0)

*Class BswScheduleEvent* (abstract)

[BswSchedulableEntity](#page-73-3). c*()*

87 of 325

shall only refer to a [BswCalledEntity](#page-73-2). c*()*

<span id="page-86-0"></span>**6.7.2 Timing and Background Events**

resp. OS without external sources. c*[\(RS\\_BSWMD\\_00053\)](#page-19-8)*

*Base ARObject*, *AbstractEvent*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

*Note* Base class of various kinds of events which are used to trigger a BswModuleEntity of this BSW module or

<span id="page-86-3"></span>**Table 6.22: BswEvent**

intended as an input to configure the required API of the BSW Scheduler.

disabledInMode [ModeDeclaration](#page-42-1) \* iref The modes, in which this event is disabled.

<span id="page-86-4"></span>startsOnEvent [BswModuleEntity](#page-69-0) 1 ref The entity which is started by the event.

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-86-2)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

[ModeSwitchEvent,](#page-91-0) [BswModeSwitchedAckEvent,](#page-92-1) [BswTimingEvent](#page-87-4)

*Subclasses* [BswAsynchronousServerCallReturnsEvent,](#page-94-1) [BswBackgroundEvent,](#page-87-3) [BswDataReceivedEvent,](#page-95-1) [Bsw](#page-89-2)

**Table 6.23: BswScheduleEvent**

<span id="page-86-7"></span>**[constr\_1275] Applicability of reference [startsOnEvent](#page-86-4) for [BswScheduleEvent](#page-86-3)** d The reference [BswScheduleEvent](#page-86-3).[startsOnEvent](#page-86-4) shall only refer to a

<span id="page-86-8"></span>**[constr\_1276] Applicability of reference [startsOnEvent](#page-86-4) for [BswOperationIn](#page-93-1)[vokedEvent](#page-93-1)** d The reference [BswOperationInvokedEvent](#page-93-1).[startsOnEvent](#page-86-4)

<span id="page-86-1"></span>**[TPS\_BSWMDT\_04022] Timing and background events for BSW** d A [BswTimingEvent](#page-87-4) and [BswBackgroundEvent](#page-87-3) are directly driven by the Scheduler

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[ExternalTriggerOccurredEvent,](#page-89-2) [BswInternalTriggerOccurredEvent,](#page-89-3) [BswModeManagerErrorEvent,](#page-92-0) [Bsw](#page-91-0)

<span id="page-86-2"></span>cluster. The event is local to the BSW module or cluster. The short name of the meta-class instance is

*Class* **BswTimingEvent**

greater than 0. c*()*

<span id="page-87-0"></span>**6.7.3 Trigger Events**

internal or external triggers.

modules. c*[\(RS\\_BSWMD\\_00057\)](#page-19-4)*

88 of 325

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mul. Kind Note* – – – – –

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-86-2)*, *[BswScheduleEvent](#page-86-3)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

<span id="page-87-5"></span>period [TimeValue](#page-304-0) 1 attr Requirement for the time period (in seconds) by which

<span id="page-87-3"></span>**Table 6.24: BswTimingEvent**

<span id="page-87-7"></span>**[constr\_4043] Period of [BswTimingEvent](#page-87-4)** d [BswTimingEvent](#page-87-4).[period](#page-87-5) shall be

*Note* A recurring BswEvent which is used to perform background activities. It is similar to a BswTimingEvent

**Table 6.25: BswBackgroundEvent**

Figure [6.8](#page-88-1) and the following tables give a more detailed picture on the events driven by

Note the difference in the activation of internally triggered events and timing events:

<span id="page-87-1"></span>**[TPS\_BSWMDT\_04023] Internal trigger and timing events for BSW** d A [BswMod](#page-69-0)[uleEntity](#page-69-0) can trigger a [BswInternalTriggerOccurredEvent](#page-89-3) (of the same module) with the help of an API generated by the BSW Scheduler, whereas a [BswTimingEvent](#page-87-4) is triggered by the BswScheduler via the OS timer. c *[\(RS\\_BSWMD\\_00053,](#page-19-8) [RS\\_BSWMD\\_00057\)](#page-19-4)* Further information can be found in [\[13\]](#page-10-12).

<span id="page-87-2"></span>**[TPS\_BSWMDT\_04024] External trigger event for BSW** d The [BswExternalTrig](#page-89-2)[gerOccurredEvent](#page-89-2) specifies the fact that the event is raised in response to a trigger issued by another BSW module. This can for example be used to communicate ECU-external events, like wakeup-events or crank-shaft-events directly between BSW

<span id="page-87-6"></span>**[constr\_4023] External trigger must belong to the interface** d A [BswExternal-](#page-89-2)[TriggerOccurredEvent](#page-89-2) must refer to a [Trigger](#page-45-2) that is declared via [BswMod-](#page-29-2)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[uleDescription](#page-29-2).[requiredTrigger](#page-31-1) for the same module. c*()*

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-86-2)*, *[BswScheduleEvent](#page-86-3)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

but has no fixed time period and is activated only with low priority.

this event is triggered.

*Note* A recurring BswEvent driven by a time period.

*Attribute Type Mul. Kind Note*

<span id="page-87-4"></span>*[Referrable](#page-288-1)*

*Class* **BswBackgroundEvent**

*[Referrable](#page-288-1)*

AtpStructureElement Identifiable

AbstractEvent

queued processing of the internal trigger event.

BswExternalTriggerOccurredEvent

BswSchedulableEntity

BswModuleEntity

Trigger + swImplPolicy: SwImplPolicyEnum [0..1]

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription

BswInternalBehavior

«atpSplitable»

+internalBehavior 0..\*

BswInternalTriggeringPoint + swImplPolicy: SwImplPolicyEnum [0..1]

+internalTriggeringPoint 0..\*

*Class* **BswInternalTriggeringPoint**

an attribute to define its queuing behavior:

uses a queue). c*()*

89 of 325

InternalBehavior

Identifiable

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

«atpVariation,atpSplitable»

«atpVariation»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+requiredTrigger 0..\*

«atpVariation,atpSplitable»

+activationPoint

<span id="page-88-1"></span><span id="page-88-0"></span>+eventSource 1

*Note* Represents the activation point for one or more BswInternalTriggerOccurredEvents.

0..\*

ExecutableEntity

BswEvent

BswScheduleEvent

BswInternalTriggerOccurredEvent

**Figure 6.8: Details on BSW Trigger Events**

<span id="page-88-2"></span>swImplPolicy [SwImplPolicyEnum](#page-299-0) 0..1 attr This attribute, when set to value queued, specifies a

**Table 6.26: BswInternalTriggeringPoint**

In a similar way as for external triggers, the [BswInternalTriggeringPoint](#page-88-0) can set

<span id="page-88-3"></span>**[constr\_4065] Allowed values of [BswInternalTriggeringPoint](#page-88-0).[swImplPol](#page-88-2)[icy](#page-88-2)** d The **only** allowed values for the attribute [BswInternalTriggering-](#page-88-0)[Point](#page-88-0).[swImplPolicy](#page-88-2) are either STANDARD (in which case the internal trigger processing does not use a queue) or QUEUED (in which case the internal trigger processing

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+event 0..\*

+startsOnEvent 1

+entity 0..\*

AUTOSAR CP Release 4.4.0

+trigger 1

*Class* **BswInternalTriggerOccurredEvent**

*[Referrable](#page-288-1)*

*Class* **BswExternalTriggerOccurredEvent**

further classes related to mode switches.

to be suppressed in a certain mode.

*[Referrable](#page-288-1)*

<span id="page-89-0"></span>**6.7.4 Mode Events**

90 of 325

eventSource [BswInternalTriggering](#page-88-0) [Point](#page-88-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mul. Kind Note*

*Note* A BswEvent resulting from a trigger released by another module or cluster.

*Attribute Type Mul. Kind Note*

*Note* A BswEvent, which can happen sporadically. The event is activated by explicit calls from the module to

**Table 6.27: BswInternalTriggerOccurredEvent**

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-86-2)*, *[BswScheduleEvent](#page-86-3)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-86-2)*, *[BswScheduleEvent](#page-86-3)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

trigger [Trigger](#page-45-2) 1 ref The trigger associated with this event. The trigger is

**Table 6.28: BswExternalTriggerOccurredEvent**

In addition to these mechanisms, external events can directly trigger a [BswInter](#page-74-1)[ruptEntity](#page-74-1) by the means of an interrupt. This situation is not part of the event model,

Figure [6.9](#page-91-1) and the following tables give a more detailed picture on the events and

<span id="page-89-1"></span>Mode switches can influence the activation of [BswEvent](#page-86-2)s by different mechanisms:

• Via the optional attribute [disabledInMode](#page-86-5) a [BswEvent](#page-86-2) can specify, that it has

• A special kind of event, the [BswModeSwitchEvent](#page-91-0) can be used to start a

• At the sender side of a mode switch (i.e. in the module managing the mode group), a [BswModeSwitchedAckEvent](#page-92-1) can be used to start a [BswModuleEn-](#page-69-0)

• At the sender side of a mode switch (i.e. in the module managing the mode group), a [BswModeManagerErrorEvent](#page-92-0) can be used to start a [BswMod](#page-69-0)[uleEntity](#page-69-0) after an error has been announced. This event will be thrown by

[tity](#page-69-0) after a mode switch has been acknowledged by the BSW Scheduler.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[TPS\_BSWMDT\_04025] Mode switches and events in BSW** d

[BswModuleEntity](#page-69-0) at the entry or exit of a specific mode.

because it is not handled via the BSW Scheduler and is local to a BSW module.

the BSW Scheduler. The main purpose for such an event is to cause a context switch, e.g. from an ISR context into a task context. Activation and switching are handled within the same module or cluster only.

<span id="page-89-3"></span><span id="page-89-2"></span>1 ref The activation point is the source of this event.

external to this module.

the BSW Scheduler after an error that lead to the termination of one of the partitions involved. This could be the partition in which the mode switch was managed

The referred [ModeDeclaration](#page-42-1) and the enumeration [ModeActivationKind](#page-92-2) are

<span id="page-90-0"></span>**[constr\_4024] Semantics of BSW mode switch event** d If [BswMod](#page-91-0)[eSwitchEvent](#page-91-0).[activation](#page-91-2) has the value [onTransition](#page-92-3) [BswModeSwitchEvent](#page-91-0) shall refer to two different modes belonging to the same instance of ModeDeclarationGroup, their order defining the direction of the transition. In all other cases,

<span id="page-90-3"></span>**[constr\_4066] [BswModeSwitchEvent](#page-91-0) and the definition of [ModeTransition](#page-43-2)** d For each pair of [ModeDeclaration](#page-42-1)s referenced by a [BswModeSwitchEvent](#page-91-0) with attribute [activation](#page-91-2) set to [onTransition](#page-92-3) a [ModeTransition](#page-43-2) shall be defined in the corresponding direction (i.e. from [exitedMode](#page-43-4) to [enteredMode](#page-43-5)). This constraint shall only apply if the respective [ModeDeclarationGroup](#page-42-0) defines at least one mod-

<span id="page-90-1"></span>**[constr\_4025] Modes used by BSW mode switch event** d The [ModeDeclaration](#page-42-1) used by [BswModeSwitchEvent](#page-91-0) must belong to the [ModeDeclarationGroupPro](#page-41-0)[totype](#page-41-0) referred as [BswInternalBehavior](#page-64-0).[entity](#page-65-0).[accessedModeGroup](#page-69-1) of the

<span id="page-90-2"></span>**[constr\_4026] Mode group used by BSW mode switch acknowledge event** d The [ModeDeclarationGroupPrototype](#page-41-0) used by [BswModeSwitchedAckEvent](#page-92-1) must be referred as [BswModuleDescription](#page-29-2).[providedModeGroup](#page-30-2) by the same mod-

<span id="page-90-4"></span>**[constr\_4081] Mode group used by BSW mode manager error event** d The [Mod](#page-41-0)[eDeclarationGroupPrototype](#page-41-0) used by [BswModeManagerErrorEvent](#page-92-0) must be referred as [BswModuleDescription](#page-29-2).[providedModeGroup](#page-30-2) by the same module. c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

both imported from the CommonStructure package of the meta-model.

[BswModeSwitchEvent](#page-91-0) shall refer to exactly one mode. c*()*

or the partition in which it was used.

c*[\(RS\\_BSWMD\\_00054,](#page-19-2) [RS\\_BSWMD\\_00056\)](#page-19-3)*

eTransition. c*()*

ule. c*()*

91 of 325

*()*

enclosing [BswInternalBehavior](#page-64-0). c*()*

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1]

> +modeGroup 1

BswModeSwitchEvent

BswModeSwitchedAckEvent

BswModeManagerErrorEvent

+ activation: ModeActivationKind

+modeDeclaration 1..\* «atpVariation»

«atpVariation»

+accessedModeGroup 0..\*

0..\*

0..\*

AtpStructureElement Identifiable

«instanceRef» +mode 1..2 {ordered}

ModeDeclaration + value: PositiveInteger [0..1]

+defaultMode 0..1

**Figure 6.9: Details on BSW Events related to Mode Switches**

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-86-2)*, *[BswScheduleEvent](#page-86-3)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

5

— AUTOSAR CONFIDENTIAL —

<span id="page-91-2"></span>activation [ModeActivationKind](#page-92-2) 1 attr Kind of activation w.r.t. to the referred mode.

ExecutableEntity BswModuleEntity

+providedModeGroup

+requiredModeGroup

BswSchedulableEntity

«enumeration» ModeActivationKind onEntry onExit onTransition

«enumeration» ModeErrorReactionPolicyEnum

<span id="page-91-1"></span><span id="page-91-0"></span> lastMode defaultMode

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

+disabledInMode

0..\*

BswScheduleEvent

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+startsOnEvent <sup>1</sup>

+entity 0..\*

«atpVariation,atpSplitable»

AbstractEvent

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

InternalBehavior

BswEvent

«instanceRef»

*Class* **BswModeSwitchEvent**

92 of 325

*[Referrable](#page-288-1)*

*Note* A BswEvent resulting from a mode switch.

*Attribute Type Mul. Kind Note*

+event 0..\*

«atpVariation,atpSplitable»

BswInternalBehavior

«atpSplitable» +internalBehavior 0..\*

AUTOSAR CP Release 4.4.0

+modeGroup

1

AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

+type

«isOfType»

ModeDeclarationGroup + onTransitionValue: PositiveInteger [0..1]

1 {redefines atpType}

+modeManagerErrorBehavior0..1

ModeErrorBehavior

+ errorReactionPolicy: ModeErrorReactionPolicyEnum

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+modeUserErrorBehavior 0..1

4

<span id="page-92-1"></span>**Table 6.29: BswModeSwitchEvent**

Switch Event.

<span id="page-92-0"></span>1 ref A mode group provided by this module. The

1 ref This represents the ModeDeclarationGroupPrototype for

which the error behavior of the mode manager applies.

event.

acknowledgement of a switch of this group raises this

mode (ordered) [ModeDeclaration](#page-42-1) 1..2 iref Reference to one or two Modes that initiate the Mode

*Note* The event is raised after a switch of the referenced mode group has been acknowledged or an error occurs. The referenced mode group must be provided by this module. *Base ARObject*, *AbstractEvent*, *[BswEvent](#page-86-2)*, *[BswScheduleEvent](#page-86-3)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

**Table 6.30: BswModeSwitchedAckEvent**

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-86-2)*, *[BswScheduleEvent](#page-86-3)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

*Note* Kind of mode switch condition used for activation of an event, as further described for each

<span id="page-92-2"></span>**Table 6.31: BswModeManagerErrorEvent**

**Table 6.32: ModeActivationKind**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **BswModeSwitchEvent**

*Class* **BswModeSwitchedAckEvent**

*[Referrable](#page-288-1)*

*Class* **BswModeManagerErrorEvent**

*[Referrable](#page-288-1)*

modeGroup [ModeDeclarationGroup](#page-41-0) [Prototype](#page-41-0)

*Enumeration* **ModeActivationKind**

*Literal Description*

93 of 325

modeGroup [ModeDeclarationGroup](#page-41-0) [Prototype](#page-41-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

<span id="page-92-3"></span>onTransition On transition of the 1st referred mode to the 2nd referred mode.

*Attribute Type Mul. Kind Note*

enumeration field.

onEntry On entering the referred mode.

onExit On exiting the referred mode.

*Note* This represents the ability to react on errors occurring during mode handling.

*Attribute Type Mul. Kind Note*

<span id="page-93-0"></span>**6.7.5 BSW Events for Client-Server Communication**

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

BswModuleDescription + moduleId: PositiveInteger [0..1]

BswInternalBehavior

*Class* **BswOperationInvokedEvent**

<span id="page-93-4"></span>entry [BswModuleClientServer](#page-52-1) [Entry](#page-52-1)

94 of 325

«atpSplitable»

+internalBehavior 0..\*

InternalBehavior

munication.[3](#page-93-3)

Figure [6.10](#page-93-2) and the following tables give a more detailed picture on the events driven by client-server calls. The intended use case is inter-partition and/or inter-core com-

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

BswSchedulableEntity

+entity 0..\*

+event 0..\*

<span id="page-93-2"></span>BswAsynchronousServerCallResultPoint

Note this event is not needed in case of direct function calls. *Base ARObject*, *AbstractEvent*, *[BswEvent](#page-86-2)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mul. Kind Note*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

AbstractEvent

<span id="page-93-1"></span>BswAsynchronousServerCallReturnsEvent BswModuleCallPoint

1 ref The providedClientServerEntry invoked by this event.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswModuleEntity

+startsOnEvent 1

+requiredClientServerEntry

+providedClientServerEntry

ExecutableEntity

0..\*

0..\*

BswCalledEntity

BswEvent

BswScheduleEvent

+eventSource 1

**Figure 6.10: Details on BSW Events related to Client-Server Communication**

*Note* This event is thrown on operation invocation in Client-Server-Communication via the BSW Scheduler. Its "entry" reference provides the BswClientServerEntry that is called subsequently.

**Table 6.33: BswOperationInvokedEvent**

<span id="page-93-5"></span>**[constr\_4078] Consistent usage of [BswOperationInvokedEvent](#page-93-1)** d The [BswCalledEntity](#page-73-2) referred by the attribute [BswOperationInvokedE](#page-93-1)[vent](#page-93-1).startsOnEvent shall refer to the same [BswModuleEntry](#page-33-1) (via its atttribute

<span id="page-93-3"></span><sup>3</sup>This does not exclude configurations where client and server are executed in the same partition.

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.4.0

Referrable

+entry 1

BswModuleClientServerEntry + isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1]

BswOperationInvokedEvent

<span id="page-94-1"></span>1 ref The call point to be used for retrieving the result.

AbstractEvent

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

BswDataReceivedEvent

AutosarDataPrototype

+data 1

VariableDataPrototype

ExecutableEntity

BswScheduleEvent

BswEvent

BswModuleEntity

+startsOnEvent 1

+providedData 0..\*

+requiredData 0..\*

[implementedEntry](#page-70-7)) as the [BswOperationInvokedEvent](#page-93-1) (via its attribute

<span id="page-94-4"></span>**[constr\_4098] No mode disabling for [BswOperationInvokedEvent](#page-93-1)** d A [BswOp](#page-93-1)[erationInvokedEvent](#page-93-1) shall not have a reference to a [ModeDeclaration](#page-42-1) in the

*Note* This is the "callback" event for asynchronous Client-Server-Communication via the BSW Scheduler which is thrown after completion of the asynchronous Client-Server call. Its eventSource specifies the call point to be used for retrieving the result. *Base ARObject*, *AbstractEvent*, *[BswEvent](#page-86-2)*, *[BswScheduleEvent](#page-86-3)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

**Table 6.34: BswAsynchronousServerCallReturnsEvent**

Figure [6.11](#page-94-2) and the following table give a more detailed picture on the events driven by sender-receiver calls. The intended use case is inter-partition and/or inter-core

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+entity 0..\*

BswSchedulableEntity

+event 0..\*

<span id="page-94-2"></span>**Figure 6.11: Details on BSW Events related to Sender-Receiver Communication**

<span id="page-94-3"></span><sup>4</sup>This does not exclude configurations where sender and receiver are executed in the same partition.

— AUTOSAR CONFIDENTIAL —

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

[entry](#page-93-4).[encapsulatedEntry](#page-52-4). c*()*

*[Referrable](#page-288-1)*

eventSource [BswAsynchronous](#page-78-1)

communication.[4](#page-94-3)

95 of 325

*Class* **BswAsynchronousServerCallReturnsEvent**

*Attribute Type Mul. Kind Note*

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

InternalBehavior

BswModuleDescription

BswInternalBehavior

+internalBehavior 0..\*

«atpSplitable»

[ServerCallResultPoint](#page-78-1)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

<span id="page-94-0"></span>**6.7.6 BSW Events for Sender-Receiver Communication**

role [disabledInMode](#page-86-5). c*()*

*Class* **BswDataReceivedEvent**

<span id="page-95-1"></span>BSW Scheduler.

*[Referrable](#page-288-1)*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

data [VariableDataPrototype](#page-102-0) 1 ref The received data.

<span id="page-95-0"></span>**6.8 Activation Reason of a BSW Module Entity**

[BswEvent](#page-86-2) from within the implementation of the [BswModuleEntity](#page-69-0).

cally, e.g. in response to mode switch ([BswModeSwitchEvent](#page-91-0)).

activation reason to the [BswModuleEntity](#page-69-0).

96 of 325

*Attribute Type Mul. Kind Note*

*Note* This event is thrown on reception of the referenced data via Sender-Receiver-Communication over the

**Table 6.35: BswDataReceivedEvent**

It is feasible to activate a given [BswModuleEntity](#page-69-0) by means of several [BswEvent](#page-86-2)s. In many cases, it is therefore necessary to retrieve the information about the activating

As a typical use case, consider a [BswSchedulableEntity](#page-73-3) that is cyclically activated (by means of a [BswTimingEvent](#page-87-4)) and in addition it shall also be executed sporadi-

By using the meta-model extract shown in Figure [6.12](#page-96-1) (which is further explained in [\[6\]](#page-10-5)) it is possible to generate the RTE in a way that it provides a bit vector representing the

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Base ARObject*, *AbstractEvent*, *[BswEvent](#page-86-2)*, *[BswScheduleEvent](#page-86-3)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

Identifiable

ExecutableEntity

BswSchedulableEntity

BswScheduleEvent

BswModuleEntity

BswEvent

<span id="page-96-1"></span>**Figure 6.12: [BswModuleEntity](#page-69-0) and activation reason**

<span id="page-96-0"></span>**[TPS\_BSWMDT\_04089] Access to activation reason** dThe same mechanism is available for both application software and basic software, therefore the following spec-

An activation reason can only be provided to those [BswModuleEntity](#page-69-0)-s that are potentially triggered by [BswEvent](#page-86-2)s and thus are handled by the RTE. As a further restriction, the current RTE Specification [\[13\]](#page-10-12) does not support retrieving the activation reason for [BswCalledEntity](#page-73-2)s even if they are triggered via the BSW Scheduler. This

**[constr\_4070] Applicability of [BswModuleEntity](#page-69-0).[activationReason](#page-69-2)** d An [ac-](#page-69-2)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ification items and constraints defined in [\[6\]](#page-10-5) also hold for the BSWMDT:

• [TPS\_SWCT\_01469]

<span id="page-96-2"></span>leads to the following constraint:

[tivationReason](#page-69-2) shall not be set

• [constr\_1226]

• [constr\_1227]

c*[\(RS\\_BSWMD\\_00063\)](#page-19-9)*

97 of 325

ExecutableEntityActivationReason

0..1 +activationReasonRepresentation 0..\* +activationReason

Referrable ImplementationProps + symbol: CIdentifier

+ bitPosition: PositiveInteger

Identifiable AbstractEvent

+startsOnEvent 1

• for instances of [BswInterruptEntity](#page-74-1)

• for instances of [BswCalledEntity](#page-73-2)

<span id="page-97-0"></span>**6.9 BSW Communication Policy**

for VFB communication, see [\[6\]](#page-10-5).

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

InternalBehavior

BswInternalBehavior

98 of 325

«atpSplitable» +internalBehavior 0..\*

The implementation of triggers, mode switches and sender-receiver-communication can follow various policies which have to be known by the generator of the RTE resp. BSW Scheduler in order to generate the correct "glue" code. The required attributes

This kind of information is similar to what is represented by the so-called ComSpecs

are shown in Figures [6.13](#page-97-1) and [6.14](#page-99-2) and are explained in the class tables below.

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

BswModeSwitchAckRequest + timeout: TimeValue

0..\*

<span id="page-97-1"></span>«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable» +triggerDirectImplementation

+releasedTrigger 0..\*

BswTriggerDirectImplementation

+ackRequest 0..1

+modeReceiverPolicy

0..\*

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..\*

0..\*

Trigger + swImplPolicy: SwImplPolicyEnum [0..1]

+requiredModeGroup

+providedModeGroup

+ task: Identifier

+modeSenderPolicy

**Figure 6.13: Special Implementation Policy for Modes and Triggers**

— AUTOSAR CONFIDENTIAL —

+masteredTrigger 1

c*()*

AUTOSAR CP Release 4.4.0

AtpPrototype

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum

+requiredModeGroup 1

BswModeReceiverPolicy + enhancedModeApi: Boolean [0..1] + supportsAsynchronousModeSwitch: Boolean

[0..1]

+providedModeGroup 1

BswModeSenderPolicy + enhancedModeApi: Boolean [0..1] + queueLength: PositiveInteger

AtpStructureElement Identifiable

0..\*

0..\*

<span id="page-98-1"></span>There may be several different BswTriggerDirect Implementations mastering the same Trigger. This may

referred trigger. This means, that the module uses the trigger condition to directly activate an OS task instead of calling an API of the BswScheduler. The task name is required by the RTE generator resp. BswScheduler to raise the appropriate events in components or modules

returns information about the previous mode and the next mode. If set to TRUE the enhanced mode API is supposed to be generated. For more details please refer

implemented by the RTE resp.BswScheduler. The value must be greater or equal to 0. Setting the value of queue Length to 0 implies non-queued communication.

1 ref The provided mode group for which the policy is specified.

be required e.g. due to memory partitioning.

receiving the trigger.

0..1 aggr Request for acknowledgement

[Boolean](#page-272-0) 0..1 attr This controls the creation of the enhanced mode API that

to the SWS\_RTE.

*Class* **BswTriggerDirectImplementation**

module.

*Class* **BswModeSenderPolicy**

ackRequest [BswModeSwitchAck](#page-98-2) [Request](#page-98-2)

*Base ARObject*

enhancedMode

providedMode Group

Api

*Base ARObject*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mul. Kind Note*

*Note* Requests acknowledgements that a mode switch has been processed successfully

timeout [TimeValue](#page-304-0) 1 attr Number of seconds before an error is reported.

**Table 6.38: BswModeSwitchAckRequest**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Attribute Type Mul. Kind Note*

[ModeDeclarationGroup](#page-41-0)

[Prototype](#page-41-0)

*Class* **BswModeSwitchAckRequest**

*Base ARObject*

99 of 325

*Note* Specifies the details for the sending of a mode switch for the referred mode group.

*Attribute Type Mul. Kind Note*

*Note* Specifies a released trigger to be directly implemented via OS calls, for example in a Complex Driver

masteredTrigger [Trigger](#page-45-2) 1 ref The trigger which is directly mastered by this module.

task Identifier 1 attr The name of the OS task, which is controlled by the

<span id="page-98-0"></span>**Table 6.36: BswTriggerDirectImplementation**

queueLength PositiveInteger 1 attr Length of call queue on the sender side. The queue is

<span id="page-98-2"></span>**Table 6.37: BswModeSenderPolicy**

<span id="page-99-1"></span>returns information about the previous mode and the next mode. If set to TRUE the enhanced mode API is supposed to be generated. For more details please refer

1 ref The required mode group for which the policy is specified.

an asynchronous mode switch (true) or not (false).

BswApiOptions

AutosarDataPrototype VariableDataPrototype

BswDataReceptionPolicy

+receivedData 1

BswQueuedDataReceptionPolicy + queueLength: PositiveInteger

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **BswModeReceiverPolicy**

*Base ARObject*

enhancedMode

requiredMode Group

supports Asynchronous ModeSwitch

100 of 325

Api

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mul. Kind Note*

[ModeDeclarationGroup](#page-41-0)

[Prototype](#page-41-0)

*Note* Specifies the details for the reception of a mode switch for the referred mode group.

[Boolean](#page-272-0) 0..1 attr This controls the creation of the enhanced mode API that

[Boolean](#page-272-0) 1 attr Specifies whether the module can handle the reception of

**Table 6.39: BswModeReceiverPolicy**

<span id="page-99-0"></span>**[TPS\_BSWMDT\_04107] Data reception policy** d By aggregating a [BswDataRecep](#page-100-3)[tionPolicy](#page-100-3) a [BswInternalBehavior](#page-64-0) specifies the detailed reception policy of the referred [VariableDataPrototype](#page-102-0). Note the reception policy is the same for all reception points - defined via [BswModuleEntity](#page-69-0).[dataReceivePoint](#page-70-6) - of the re-

Note that due to limitations of the sender-receiver communication mechanism in BSW (in contrast to VFB communication) it is only possible to specify queued reception.

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

<span id="page-99-2"></span>**Figure 6.14: Implementation Policy for BSW Sender-Receiver Communication**

— AUTOSAR CONFIDENTIAL —

+requiredData 0..\*

+receptionPolicy 0..\*

spective [VariableDataPrototype](#page-102-0) in this module. c*[\(RS\\_BSWMD\\_00067\)](#page-20-4)*

Furthermore, there are no communication attributes on the sender side.

InternalBehavior

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

BswInternalBehavior

«atpSplitable» +internalBehavior 0..\*

to the SWS\_RTE.

*Class BswDataReceptionPolicy* (abstract)

*Class* **BswQueuedDataReceptionPolicy**

*Base ARObject*, *BswApiOptions Subclasses* [BswQueuedDataReceptionPolicy](#page-100-4)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior *Note* Reception policy attributes specific for queued receiving. *Base ARObject*, *BswApiOptions*, *[BswDataReceptionPolicy](#page-100-3) Attribute Type Mul. Kind Note*

aggregated by this [BswInternalBehavior](#page-64-0). c*()*

<span id="page-100-0"></span>**6.10 BSW Local Data**

(see chapter [13\)](#page-208-0)

ter [10\)](#page-159-0)

101 of 325

queueLength PositiveInteger 1 attr Length of queue for received events.

*Attribute Type Mul. Kind Note*

*Note* Specifies the reception policy for the referred data in sender-receiver communication over the BSW Scheduler. To be used for inter-partition and/or inter-core communication.

receivedData [VariableDataPrototype](#page-102-0) 1 ref The data received over the BSW Scheduler using this

**Table 6.40: BswDataReceptionPolicy**

**Table 6.41: BswQueuedDataReceptionPolicy**

<span id="page-100-5"></span>**[constr\_4080] Existence of reception policy** d If a [VariableDataPrototype](#page-102-0) is referred from a [dataReceivePoint](#page-70-6) of any [BswModuleEntity](#page-69-0) in a given [BswInter](#page-64-0)[nalBehavior](#page-64-0), then exactly one corresponding [BswDataReceptionPolicy](#page-100-3) must by

A BSW module (or cluster) needs the ability to declare data in its BSWMD, for example

• in order to make them available for measurement and calibration tools (see chap-

• in order to declare these data in relation to ServiceNeeds, e.g. as NvM blocks

<span id="page-100-2"></span>**[TPS\_BSWMDT\_04026] Local BSW data without RTE or BSW Scheduler support** d In many cases such data in the context of a module (or cluster) do not need any support by the RTE resp. BSW Scheduler. They are simply allocated by the module's code but they still may be accessed from outside of the module for measurement,

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

calibration or as NvM mirrors. These data are described by the following roles:

• [BswInternalBehavior](#page-64-0).[staticMemory](#page-63-1) for variable data

<span id="page-100-1"></span>c*[\(RS\\_BSWMD\\_00045,](#page-18-7) [RS\\_BSWMD\\_00052,](#page-18-8) [RS\\_BSWMD\\_00062\)](#page-19-10)*

• [BswInternalBehavior](#page-64-0).[constantMemory](#page-63-2) for constant data

<span id="page-100-4"></span><span id="page-100-3"></span>policy.

+arTypedPerInstanceMemory

«atpVariation,atpSplitable»

0..\*

**[TPS\_BSWMDT\_04027] Local BSW data accessed via BSW Scheduler API** d However it is also possible to have local data allocated by the BSW Scheduler. This is especially required in the case of calibration with software emulation. These kind of

For compatibility reasons with the SWCT these various data are declared on the behavior level using the abstract class [InternalBehavior](#page-63-0) as shown in figure [6.15.](#page-101-1) The

AutosarDataPrototype

AutosarDataPrototype

VariableDataPrototype

ParameterDataPrototype

+perInstanceParameter 0..\*

class table for [InternalBehavior](#page-63-0) has already been listed in chapter [6.1.](#page-61-1)

0..\*

<span id="page-101-1"></span>**Figure 6.15: BSW Local Data**

<span id="page-101-0"></span>**[TPS\_BSWMDT\_04128] BSW measurement data accessed via BSW Scheduler API** d BSW measurement data accessed via BSW Scheduler API It is also possible to

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

have local data allocated by the BSW Scheduler. This kind of data is declared by

«atpVariation,atpSplitable» +staticMemory 0..\*

«atpVariation,atpSplitable» +constantMemory

«atpVariation,atpSplitable»

• [BswInternalBehavior](#page-64-0).ArTypedPerInstanceMemory

• [BswInternalBehavior](#page-64-0).perInstanceParameter

c*[\(RS\\_BSWMD\\_00030,](#page-17-4) [RS\\_BSWMD\\_00062\)](#page-19-10)*

AtpStructureElement InternalBehavior

BswInternalBehavior

c*[\(RS\\_BSWMD\\_00030,](#page-17-4) [RS\\_BSWMD\\_00062\)](#page-19-10)*

102 of 325

data are declared by:

BswPerInstanceMemoryPolicy

«atpVariation,atpSplitable»

+bswPerInstanceMemoryPolicy 0..\*

BswApiOptions + enableTakeAddress: Boolean [0..1]

BswInternalBehavior

+arTypedPerInstanceMemory

<span id="page-102-2"></span>**Figure 6.16: BSW Measurement Data**

These data use the type system of [AutosarDataPrototype](#page-269-2)s which is explained in

*Note* A parameter element used for parameter interface and internal behavior, supporting signal like parameter

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-269-2)*, *[DataPrototype](#page-274-1)*, *[Identifiable](#page-281-1)*, *Multilanguage*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the ParameterDataPrototype **Table 6.42: ParameterDataPrototype**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-269-2)*, *[DataPrototype](#page-274-1)*, *[Identifiable](#page-281-1)*, *Multilanguage*

<span id="page-102-1"></span>initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table 6.43: VariableDataPrototype**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

might lead to a situation where the memory allocation can be avoided.

and characteristic value communication patterns and parameter and characteristic value definition.

<span id="page-102-0"></span>VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

AutosarDataPrototype VariableDataPrototype

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

«atpVariation,atpSplitable»

+arTypedPerInstanceMemory 0..\*

more detail in [\[6\]](#page-10-5):

*Class* **ParameterDataPrototype**

*Class* **VariableDataPrototype**

executes.

103 of 325

*Referrable*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

*Referrable*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

1

AtpStructureElement InternalBehavior

<span id="page-103-0"></span>**6.11 Synchronization with a Corresponding SWC**

the RTE resp. the BSW Scheduler.

ingly. c*[\(RS\\_BSWMD\\_00055,](#page-19-0) [RS\\_BSWMD\\_00058\)](#page-19-1)*

to allow calls to or from the RTE via ports:

104 of 325

<span id="page-103-1"></span>One use case is as follows:

BSW modules which implement a [ServiceSwComponentType](#page-293-0), [EcuAbstraction-](#page-275-0)[SwComponentType](#page-275-0) or [ComplexDeviceDriverSwComponentType](#page-273-0) require several mappings between their SWC description and BSWM description in order to generate

**[TPS\_BSWMDT\_04074] Synchronization of mode switches or triggers** d A BSW module which communicates via the RTE is able to provide triggers and mode switches within the basic software and toward SWCs above the RTE as well (for example a BSW module implementing an [EcuAbstractionSwComponentType](#page-275-0)). It may happen, that a module wants to issue a mode switch or a trigger to both BSW and to SWCs "above the RTE" , i.e. a call via the BSW Scheduler API shall result in the same trigger resp. mode switch as a call via the RTE port-API (details are specified in [\[13\]](#page-10-12)). In this case the [Trigger](#page-45-2) resp. [ModeDeclarationGroupPrototype](#page-41-0) provided within the BSW must be mapped to the [Trigger](#page-45-2) resp. [ModeDeclarationGroupPrototype](#page-41-0) provided by the port interface. This information is an input to configure the RTE accord-

Another use case is the specification of a [RunnableEntity](#page-289-0) in a BSW module in order

<span id="page-103-2"></span>**[TPS\_BSWMDT\_04075] [RunnableEntity](#page-289-0) in BSW for RTE access** d In this case, a [BswModuleEntity](#page-69-0) should be specified in addition to allow for the BSW specific descriptions and the two elements have to be associated. This is e.g. required, if the

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

RTE needs to find out whether a [RunnableEntity](#page-289-0) runs in interrupt context. c*()*

ARElement AtpStructureElement SwcBswMapping

+swcBswMapping 0..1

+swcBehavior 1

 - 

-

«atpVariation» +runnableMapping

> -

105 of 325

-

«atpVariation» +synchronizedTrigger

 

0..\*

+runnable 0..\*

«atpVariation,atpSplitable»

+bswBehavior

1

 

«atpVariation»

+synchronizedModeGroup

ARElement Implementation

AUTOSAR CP Release 4.4.0

AtomicSwComponentType

SwComponentType

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

> -

---

AtpStructureElement Identifiable

+trigger 1..\*

PortInterface TriggerInterface

PortInterface ModeSwitchInterface

 - 

Trigger

0..\* +releasedTrigger

AtpPrototype

0..\*

+providedModeGroup

+modeGroup 1

«atpVariation,atpSplitable»

ModeDeclarationGroupPrototype

+bswModeGroup 1

0..\*

ExecutableEntity BswModuleEntity

 

«atpSplitable» +internalBehavior

«atpVariation,atpSplitable»

SwcBswSynchronizedModeGroupPrototype

+swcTrigger 1

+bswTrigger 1

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«instanceRef»

1

+accessedModeGroup

+swcModeGroup

0..\*

SwcBswSynchronizedTrigger

0..\* «instanceRef»

**Figure 6.17: Mapping between an SWC and a BSW module.**

— AUTOSAR CONFIDENTIAL —

AtpStructureElement ExecutableEntity

+swcRunnable 1 «atpVariation»

+bswEntity 1

SwcBswRunnableMapping

InternalBehavior SwcInternalBehavior

> InternalBehavior BswInternalBehavior

0..1

 - 

 - 

0..\*

+internalBehavior

«atpVariation,atpSplitable» +entity 0..\*

-

-

 

«atpVariation,atpSplitable»

RunnableEntity

\* aggr A mapping between a pair of SWC and BSW runnables.

\* aggr A pair of SWC and BSW mode group prototypes to be synchronized by the scheduler. **Stereotypes:** atpVariation

\* aggr A pair of SWC and BSW Triggers to be synchronized by

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

the scheduler.

an AUTOSAR Service, a Complex Driver or an ECU Abstraction). The mapping can be used by a tool to find relevant information on the behavior, e.g. whether the bswEntity shall be running in interrupt context.

<span id="page-105-1"></span>1 ref The BSW mode group prototype.

port.

1 iref The SWC mode group prototype provided by a particular

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-105-0"></span>**Table 6.44: SwcBswMapping**

*Note* Maps a BswModuleEntity to a RunnableEntity if it is implemented as part of a BSW module (in the case of

**Table 6.45: SwcBswRunnableMapping**

*Note* Synchronizes a mode group provided by a component via a port with a mode group provided by a BSW

**Table 6.46: SwcBswSynchronizedModeGroupPrototype**

— AUTOSAR CONFIDENTIAL —

*Class* **SwcBswMapping**

<span id="page-105-6"></span>runnable Mapping

synchronized ModeGroup

<span id="page-105-8"></span>synchronized Trigger

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

*Attribute Type Mul. Kind Note*

<span id="page-105-3"></span>[SwcBswRunnable](#page-105-0) [Mapping](#page-105-0)

<span id="page-105-7"></span>[SwcBswSynchronized](#page-105-1) [ModeGroupPrototype](#page-105-1)

[SwcBswSynchronized](#page-106-1)

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

<span id="page-105-5"></span><span id="page-105-4"></span>bswEntity [BswModuleEntity](#page-69-0) 1 ref The mapped BswModuleEntity swcRunnable [RunnableEntity](#page-289-0) 1 ref The mapped SWC runnable.

*Attribute Type Mul. Kind Note*

*Class* **SwcBswSynchronizedModeGroupPrototype**

*Attribute Type Mul. Kind Note*

module or cluster.

[Trigger](#page-106-1)

*Class* **SwcBswRunnableMapping**

*Base ARObject*

*Base ARObject*

106 of 325

bswModeGroup [ModeDeclarationGroup](#page-41-0) [Prototype](#page-41-0)

swcModeGroup [ModeDeclarationGroup](#page-41-0) [Prototype](#page-41-0)

**Tags:** atp.recommendedPackage=SwcBswMappings

bswBehavior [BswInternalBehavior](#page-64-0) 1 ref The mapped BswInternalBehavior

swcBehavior [SwcInternalBehavior](#page-300-0) 1 ref The mapped SwcInternalBehavior.

*Note* Maps an SwcInternalBehavior to an BswInternalBehavior. This is required to coordinate the API

*Base [ARElement](#page-266-2)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-288-1)*

Complex Driver Components by the RTE and the BSW scheduling mechanisms.

<span id="page-105-2"></span>generation and the scheduling for AUTOSAR Service Components, ECU Abstraction Components and

*Class* **SwcBswSynchronizedTrigger**

<span id="page-106-1"></span>cluster.

*Base ARObject*

The rule is:

- the [shortName](#page-288-0)s of the

- [BswModuleEntry](#page-33-1) referenced by the - [BswModuleEntity](#page-69-0) mapped in the - [SwcBswRunnableMapping](#page-105-0) to the - [RunnableEntity](#page-289-0) referenced by the

- [PortPrototype](#page-287-0) in question.

guments as well.

107 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

<span id="page-106-3"></span>bswTrigger [Trigger](#page-45-2) 1 ref The BSW Trigger.

*Attribute Type Mul. Kind Note*

*Note* Synchronizes a Trigger provided by a component via a port with a Trigger provided by a BSW module or

**Table 6.47: SwcBswSynchronizedTrigger**

<span id="page-106-0"></span>**[TPS\_BSWMDT\_04028] Determination of argument names for BSW functions called via ports** d In the case of functions calls via ports over the RTE, the RTE API generator shall determine the name of function arguments (for declaration purposes

This rule applies to [PortDefinedArgumentValue](#page-286-2) and "ordinary" port operation ar-

If a [SwcBswRunnableMapping](#page-105-0) exists, the above rule supersedes the definition of any argument identifiers by the attribute(s) [RunnableEn-](#page-289-0)

The meta-model elements involved in this rule are shown in the following diagram.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-106-2"></span>swcTrigger [Trigger](#page-45-2) 1 iref The SWC Trigger provided by a particular port.

only) from the signature of the [BswModuleEntry](#page-33-1) referred via the mapping.

The name of the function arguments shall be taken (in the given order) from

- [SwServiceArg](#page-37-2)s (according to the given order) defined in the

- [OperationInvokedEvent](#page-286-1) that in turn references the

[tity](#page-289-0).runnableEntityArgument. c*[\(RS\\_BSWMD\\_00039\)](#page-17-2)*

- [ClientServerOperation](#page-273-2) that belongs to the - [ClientServerInterface](#page-272-1) that types the

BswModuleEntity

+bswEntity 1

BswModuleEntry

+implementedEntry 1

SwServiceArg

«atpVariation» +argument 0..\* {ordered}

> 

-

SwcBswRunnableMapping

RunnableEntity

+startOnEvent 0..1

+swcRunnable 1

RTEEvent

OperationInvokedEvent

ArgumentDataPrototype

+argument \* {ordered} «atpVariation»

> 

«instanceRef» +operation 1

ClientServerOperation

1..\* +operation «atpVariation»

-

**Figure 6.18: Mapping of function arguments between an SWC and a BSW module.**

All mappings for one component/module are aggregated in [SwcBswMapping](#page-105-2) which belongs to the CommonStructure of the meta-model. The mapping is considered as an add-on to the internal behavior (because it is mainly required to set up the RTE) but can be specified as a separate artifact which can be referred by the [Implementation](#page-121-0)

**[TPS\_BSWMDT\_04138] Determination of the [BswModuleEntry](#page-33-1) symbol** d The symbol of the [BswModuleEntry](#page-33-1) is composed as following:

<bsnp> the [BswModuleDescription](#page-29-2) shortName if no [BswSchedulerNamePre](#page-83-0)[fix](#page-83-0) is defined or the value of the symbol attribute of the [BswSchedulerNamePrefix](#page-83-0)

<name> is the substring after "<bsnp>\_" of the [BswModuleEntry](#page-33-1) [shortName](#page-288-0) re-

However if <bsnp>\_ is not the prefix of the related [BswModuleEntry](#page-33-1) [shortName](#page-288-0)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-107-0"></span>of the module. Therefore [SwcBswMapping](#page-105-2) is derived from [ARElement](#page-266-2).

of the [BswModuleEntity](#page-69-0) if a [BswSchedulerNamePrefix](#page-83-0) is defined,

PortDefinedArgumentValue

<bsnp>[\_<vi>\_<ai>]\_<name> where:

<vi> is the [vendorId](#page-122-3) of the BSW module,

ferred as [implementedEntry](#page-70-7).

108 of 325

<ai> is the [vendorApiInfix](#page-114-1) of the BSW module,

then <name> is identical to [BswModuleEntry](#page-33-1).[shortName](#page-288-0).

+portArgValue 0..\* {ordered}

PortAPIOption

PortPrototype

+port 1

PPortPrototype

«isOfType»

{redefines atpType}

AbstractProvidedPortPrototype

PortInterface

+providedInterface 1

ClientServerInterface

Please note also the SWS\_RTE for further details. c*()*

<span id="page-108-0"></span>limited to the relevant parts of the basic software:

[nentType](#page-273-0). c*()*

<span id="page-108-2"></span>Further constraints are:

[SwcBswRunnableMapping](#page-105-0):

lying code entity.

109 of 325

fined in [\[TPS\\_BSWMDT\\_04138\]](#page-107-0).

[tity](#page-105-5).[minimumStartInterval](#page-69-3).

[tity](#page-105-5).[implementedEntry](#page-70-7).[isReentrant](#page-33-5).

<span id="page-108-1"></span>Please note also the SWS\_RTE for further details. c*()*

This synchronization mechanism between software components and BSW modules is

**[constr\_4039] Semantics of [SwcBswMapping](#page-105-2)** d An [SwcBswMapping](#page-105-2) is only valid, if the referred [SwcInternalBehavior](#page-300-0) is aggregated by a [ServiceSwComponent-](#page-293-0)[Type](#page-293-0), [EcuAbstractionSwComponentType](#page-275-0) or [ComplexDeviceDriverSwCompo-](#page-273-0)

<span id="page-108-3"></span>**[constr\_4084] Consistency of references of [InternalBehavior](#page-63-0)** d The [SwcIn](#page-300-0)[ternalBehavior](#page-300-0) referenced by [SwcBswMapping](#page-105-2).SwcBehavior in the [SwcB](#page-105-2)[swMapping](#page-105-2) determined by [SwcImplementation](#page-300-1).[swcBswMapping](#page-122-4) shall be identical to the [SwcInternalBehavior](#page-300-0) referenced by [SwcImplementation](#page-300-1).[behavior](#page-300-2). c*()*

<span id="page-108-4"></span>**[constr\_4085] Consistency of references of [InternalBehavior](#page-63-0)** d The [BswIn](#page-64-0)[ternalBehavior](#page-64-0) referenced by [SwcBswMapping](#page-105-2).[bswBehavior](#page-105-3) in the [SwcB](#page-105-2)[swMapping](#page-105-2) determined by [BswImplementation](#page-114-0).[swcBswMapping](#page-122-4) shall be identical to the [BswInternalBehavior](#page-64-0) referenced by [BswImplementation](#page-114-0).[behavior](#page-114-2). c*()*

**[constr\_4071] Synchronized runnables and schedulable entities must be consistent** d In the case that a [RunnableEntity](#page-289-0) is mapped to a [BswSchedulableEn](#page-73-3)[tity](#page-73-3) the RTE Generator emits an Entry Point Prototype only for the [BswSchedu](#page-73-3)[lableEntity](#page-73-3) (depending on the specified events for SWC resp. BSW). The [SwcB](#page-105-0)[swRunnableMapping](#page-105-0) instance controlling this case is only valid if several attributes of the mapped [RunnableEntity](#page-289-0) and [BswSchedulableEntity](#page-73-3) are consistent, especially all of the following constraints apply to the attributes of the given instance of

• [swcRunnable](#page-105-4).[symbol](#page-292-1) must be identical to the symbol of [bswEntity](#page-105-5) as de-

• [swcRunnable](#page-105-4).[minimumStartInterval](#page-69-3) must be identical to [bswEn-](#page-105-5)

• [swcRunnable](#page-105-4).[canBeInvokedConcurrently](#page-289-2) must be identical to [bswEn-](#page-105-5)

• [swcRunnable](#page-105-4).[swAddrMethod](#page-69-4) must either be empty or must have identical attributes as the [SwAddrMethod](#page-138-0) defined via [bswEntity](#page-105-5).[swAddrMethod](#page-69-4). This is required to ensure a unique configuration for the memory segment of the under-

• [swcRunnable](#page-105-4).[activationReason](#page-69-2) and [bswEntity](#page-105-5).[activationReason](#page-69-2) must have identical [shortName](#page-288-0) if they define the same [bitPosition](#page-277-2) and must

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

have identical [bitPosition](#page-277-2) if they define the same [shortName](#page-288-0)

**[constr\_4040] Synchronized mode groups must have same type** d [SwcBswSyn](#page-105-1)[chronizedModeGroupPrototype](#page-105-1) can only refer to equally typed [ModeDeclara](#page-41-0)[tionGroupPrototype](#page-41-0)s, i.e. which have identical [ModeDeclarationGroup](#page-42-0)s. c*()*

<span id="page-109-2"></span>**[constr\_4041] Synchronized mode groups must have same context** d The mapping defined by [SwcBswSynchronizedModeGroupPrototype](#page-105-1) implies that the component providing the one mode group prototype is also mapped to the module which provides the other mode group prototype by means of synchronizing their respective

<span id="page-109-3"></span>**[constr\_4042] Synchronized triggers must have same context** d The mapping defined by [SwcBswSynchronizedTrigger](#page-106-1) implies that the component providing the one trigger is also mapped to the module which provides the other trigger by means of

<span id="page-109-5"></span>**[constr\_4064] Synchronized triggers must implement same policy** d The mapping defined by [SwcBswSynchronizedTrigger](#page-106-1) is only valid if the attribute [SwcB](#page-106-1)[swSynchronizedTrigger](#page-106-1).[swcTrigger](#page-106-2).[swImplPolicy](#page-45-3) has the same value as the

The next constraint is to avoid conflicts in generated header files for the same reason

**[constr\_4058] Different mode groups in mapped BSWM and SWC must have different names** d If an [SwcInternalBehavior](#page-300-0) is mapped to a [BswInternalBehav](#page-64-0)[ior](#page-64-0) the corresponding SWC and BSW module descriptions may not refer to different [ModeDeclarationGroup](#page-42-0)s having the same [shortName](#page-288-0) but different elements. This holds especially if these mode groups are not synchronized but used independently. c

There a valid use cases in which parts of a given BSW module are executed on different partitions related to different processor cores[5](#page-109-1) within one ECU (see [\[RS\\_BSWMD\\_00068\]](#page-20-5) and [\[16\]](#page-10-15)). This includes the case, that on a given ECU different services of the same module run within different partitions and also the case, that on the same ECU the same service is available within different partitions.

In a BSWMD there is no strict information on the association of software entities to partitions or processor cores. This information is added later in the ECU configuration phase through the mapping of [BswEvent](#page-86-2)s to OS tasks which in turn are mapped to OsApplications which are assigned to a partition and/or processor core (see [\[18\]](#page-11-0)). The [BswModuleEntity](#page-69-0)-s that are driven by these [BswEvent](#page-86-2)s are then indirectly

<span id="page-109-1"></span><sup>5</sup>AUTOSAR currently supports at most one BSW partition per core. However, the rules outlined here

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

attribute [SwcBswSynchronizedTrigger](#page-106-1).[bswTrigger](#page-106-3).[swImplPolicy](#page-45-3). c*()*

synchronizing their respective behaviors in [SwcBswMapping](#page-105-2). c*()*

<span id="page-109-4"></span>as constraint [\[constr\\_4059\]](#page-43-6) does within one module (see [5.2\)](#page-40-0):

<span id="page-109-0"></span>**6.12 BSW Behavior Distributed over Partitions**

behaviors in [SwcBswMapping](#page-105-2). c*()*

mapped to partitions and cores.

are independent on this restriction.

110 of 325

*()*

Note that under certain circumstances (e.g. no memory protection, reentrancy) it is possible to use [BswModuleEntity](#page-69-0)-s and [BswOperationInvokedEvent](#page-93-1)s that are not mapped to tasks but still can be accessed from several partitions (see [\[16\]](#page-10-15) for

Likewise, the information whether a service is potentially called across partition boundaries is added via ECU configuration of the BSW Scheduler (in case of BSW communication) or via port connectors created at ECU configuration time (in case of AUTOSAR

Nonetheless the [BswInternalBehavior](#page-64-0) must be prepared for such a configuration because pieces of a module's code that potentially will run in different partitions and shall be explicitly mapped to different tasks must be driven by separate [BswEvent](#page-86-2)s. In addition, it is useful to distinguish the communication behavior of a [BswModuleEntity](#page-69-0) per partition, for example if it sends out data when running on one processor core and receives them when running on another core. Such information may be needed for the fine grained configuration of the RTE and IOC as well as for documentation, timing and

<span id="page-110-0"></span>**[TPS\_BSWMDT\_04108] [BswInternalBehavior](#page-64-0) containing [BswModuleEntity](#page-69-0)s executed on different partitions** d If a module is designed to let the same code entities (after proper ECU configuration) run in different partitions, each code entity shall be described by only one [BswModuleEntity](#page-69-0). In other words, for a given code

Furthermore, in case the behavior per partition shall be distinguished, the following

cess as part of the configuration of the "virtual" module EcuC, see [\[11\]](#page-10-10).

• Each potential partition context in which some of the contained [BswModuleEn](#page-69-0)[tity](#page-69-0)-s are able to run shall be modeled by an aggregation of an instance of meta-class [BswDistinguishedPartition](#page-112-0), see figure [6.19.](#page-111-1) Note that this is an abstract notation and the concrete partition must be defined later in the pro-

• The [BswEvent](#page-86-2)s starting the [BswModuleEntity](#page-69-0)s of this [BswInternalBehav](#page-64-0)[ior](#page-64-0) must be separate per potential partition and - in case there are limitations shall indicate by the reference [BswEvent](#page-86-2).[contextLimitation](#page-86-6) to which parti-

• The [BswModuleCallPoint](#page-75-4)s of this [BswInternalBehavior](#page-64-0) shall - in case there are limitations - indicate by the reference [BswModuleCallPoint](#page-75-4).[con-](#page-75-5)

<span id="page-110-1"></span><sup>6</sup>The code has the possibility to retrieve information on which processor core it is running - see [\[16\]](#page-10-15)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

details).

Services).

call tree analysis.[6](#page-110-1)

In particular, the following rules can be stated:

tion they are allowed to be mapped.

and/or by which event it was started, see [6.8.](#page-95-0)

111 of 325

there shall be no separate [BswModuleEntity](#page-69-0)-s per partition.

[textLimitation](#page-75-5) in which partitions they are used.

elements shall be provided in the module's [BswInternalBehavior](#page-64-0):

• The [BswVariableAccess](#page-79-3) elements of this [BswInternalBehavior](#page-64-0) shall in case there are limitations - indicate by the reference [BswVariableAc-](#page-79-3)

Note that no [BswOperationInvokedEvent](#page-93-1) and no [BswModuleClientServerEn](#page-52-1)[try](#page-52-1) are needed for a function that is provided only for callers within one partition.

Furthermore, this rule is not applicable for [BswCalledEntity](#page-73-2)-s that shall always run

<span id="page-111-0"></span>**[TPS\_BSWMDT\_04109] [BswInternalBehavior](#page-64-0) for the same AUTOSAR Service provided on different partitions** d If a module is designed to implement an AUTOSAR Service - represented as a particular [ServiceSwComponentType](#page-293-0) - which shall run (after proper ECU configuration) by the same code on several different BSW partitions in explicitly mapped tasks, then it is enough to define for each [RunnableEntity](#page-289-0) one [SwcBswRunnableMapping](#page-105-0) and one mapped [BswModuleEntity](#page-69-0). However, the

This rule does not apply for those [RTEEvent](#page-287-1)s and their corresponding [RunnableEn-](#page-289-0)

Rule [\[TPS\\_BSWMDT\\_04108\]](#page-110-0) applies in addition, if the behavior of the involved [BswModuleEntity](#page-69-0)-s shall be distinguished per partition. c*[\(RS\\_BSWMD\\_00068\)](#page-20-5)*

BswInternalBehavior

BswEvent

«atpVariation,atpSplitable» +event 0..\*

BswModuleCallPoint

BswVariableAccess

**Figure 6.19: Usage of [BswDistinguishedPartition](#page-112-0).**

— AUTOSAR CONFIDENTIAL —

AbstractEvent

Referrable

Referrable

[cess](#page-79-3).[contextLimitation](#page-79-6) in which partitions they are accessed.

in the task context of the caller. c*[\(RS\\_BSWMD\\_00068\)](#page-20-5)*

ExecutableEntity BswModuleEntity

112 of 325

«atpVariation,atpSplitable» +entity 0..\*

> +startsOnEvent 1

> > «atpVariation» +dataReceivePoint

> > <span id="page-111-1"></span>«atpVariation» +dataSendPoint 0..\*

«atpVariation»

0..\*

+callPoint 0..\*

necessary [RTEEvent](#page-287-1)s must be different for each potential partition.

[tity](#page-289-0)-s and [BswModuleEntity](#page-69-0)-s which shall not be mapped to tasks.

AUTOSAR CP Release 4.4.0

InternalBehavior

Referrable

BswDistinguishedPartition

«atpVariation,atpSplitable»

+distinguishedPartition 0..\*

+contextLimitation

+contextLimitation

+contextLimitation

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..\*

0..\*

0..\*

*Class* **BswDistinguishedPartition**

*Base ARObject*, *[Referrable](#page-288-1)*

113 of 325

shared BSW code.

*Attribute Type Mul. Kind Note* – – – – –

referred [BswDistinguishedPartition](#page-112-0). c*()*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

<span id="page-112-0"></span>enclosing BswModuleBehavior can be executed.

*Note* Each instance of this meta-class represents an abstract partition in which context the code of the

**Table 6.48: BswDistinguishedPartition**

<span id="page-112-1"></span>**[constr\_4083] [BswDistinguishedPartition](#page-112-0) shall be used only in the context of a particular [BswInternalBehavior](#page-64-0)** d All instances of [BswEvent](#page-86-2), [BswModule-](#page-75-4)[CallPoint](#page-75-4) and [BswVariableAccess](#page-79-3) which refer to a [BswDistinguishedPar](#page-112-0)[tition](#page-112-0) shall belong to the same [BswInternalBehavior](#page-64-0) that also aggregates the

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The intended use case is to distinguish between several partitions in order to implement different behavior per partition, for example to behave either as a master or satellite in a multicore ECU with

The template elements to be used by the developer in order to document the actual implementation of a BSW module or cluster are very similar to what is needed for the same purpose in the case of SWCs. Therefore it is based on the CommonStructure part or the meta-model. This includes also the documentation of resource consumption. The generic classes of the meta-model used to document implementation and resource consumption are described in chapter [8](#page-119-0) and chapter [9](#page-129-0) in this document.

There are however some special features in describing the implementation of BSW. This is the purpose of the meta-class [BswImplementation](#page-114-0) (see Figure [7.1](#page-113-2) and the

> +behavior 1

+hwElement \*

<span id="page-113-0"></span>**7 BSW Implementation**

BswImplementation + arReleaseVersion: RevisionLabelString + vendorApiInfix: Identifier [0..1]

Implementation::Implementation

+ programmingLanguage: ProgramminglanguageEnum + swVersion: RevisionLabelString + usedCodeGenerator: String [0..1] + vendorId: PositiveInteger

ARElement

+moduleDescription

<span id="page-113-2"></span>+recommendedConfiguration

**Figure 7.1: Overview of class BswImplementation**

— AUTOSAR CONFIDENTIAL —

+preconfiguredConfiguration

+vendorSpecificModuleDef

0..\*

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..\*

0..\*

0..1

<span id="page-113-1"></span>**7.1 Overview**

following class table).

114 of 325

AUTOSAR CP Release 4.4.0

InternalBehavior

ARElement HwDescriptionEntity

ARElement

ARElement AtpBlueprint AtpBlueprintable EcucDefinitionElement

BswBehavior::BswInternalBehavior

EcuResourceTemplate::HwElement

ECUCDescriptionTemplate:: EcucModuleConfigurationValues + ecucDefEdition: RevisionLabelString + implementationConfigVariant: EcucConfigurationVariantEnum + postBuildVariantUsed: Boolean [0..1]

ECUCParameterDefTemplate::EcucModuleDef

+definition 1

+refinedModuleDef 0..1

«atpUriDef»

implementation is based. The numbering contains three levels (major, minor, revision) which are defined by

• since ARElement cannot be splitted, but we want supply the implementation later, the Bsw Implementation is not aggregated in BswBehavior

This relation is made as an association because • it follows the pattern of the SWCT

configuration values for this BswImplementation. If the BswImplementation represents a cluster of several modules, more than one EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at most one such element can be referred.

configuration values for this module or module cluster.

on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a

This parameter is used to specify the vendor specific name. In total, the implementation specific API name is

<ModuleName>\_<vendorId>\_ <vendorApiInfix>\_<API

E.g. assuming that the vendorId of the implementer is 123 and the implementer chose a vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS

This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for modules with

> • the vendor specific EcucModuleDef used in this BswImplementation if it represents a single

> > 5

will translate to Can\_123\_v11r456\_Write.

\* ref Reference to the set of preconfigured (i.e. fixed)

**Tags:** xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

vendor specific name.

generated as follows:

name from SWS>.

upper multiplicity =1.

module

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

See also SWS\_BSW\_00102.

*Class* **BswImplementation**

<span id="page-114-5"></span>[EcucModule](#page-275-1) [ConfigurationValues](#page-275-1)

<span id="page-114-6"></span><span id="page-114-1"></span>[EcucModule](#page-275-1) [ConfigurationValues](#page-275-1)

<span id="page-114-3"></span>arRelease Version

preconfigured Configuration

recommended Configuration

vendorSpecific ModuleDef

115 of 325

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation

**Tags:** atp.recommendedPackage=BswImplementations

<span id="page-114-2"></span>behavior [BswInternalBehavior](#page-64-0) 1 ref The behavior of this implementation.

<span id="page-114-4"></span>[EcucModuleDef](#page-276-0) \* ref Reference to

<span id="page-114-0"></span>Description and BswBehavior).

*PackageableElement*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

*Note* Contains the implementation specific information in addition to the generic specification (BswModule

*Base [ARElement](#page-266-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-281-1)*, *[Implementation](#page-121-0)*, *MultilanguageReferrable*,

vendorApiInfix Identifier 0..1 attr In driver modules which can be instantiated several times

5

— AUTOSAR CONFIDENTIAL —

It is possible to have several different BswImplementations referring to the same BswBehavior.

RevisionLabelString 1 attr Version of the AUTOSAR Release on which this

AUTOSAR.

4 • several EcucModuleDefs used in this Bsw Implementation if it represents a cluster of

• one or no EcucModuleDefs used in this Bsw Implementation if it represents a library

modules

**Tags:** xml.roleWrapperElement=true

4

**Table 7.1: BswImplementation**

<span id="page-115-0"></span>**[TPS\_BSWMDT\_04030] [BswImplementation](#page-114-0).[arReleaseVersion](#page-114-3)** d The inclusion of the AUTOSAR version information [arReleaseVersion](#page-114-3) is specific for AUTOSAR BSW and specified per instance of [BswImplementation](#page-114-0). c

<span id="page-115-1"></span>**[TPS\_BSWMDT\_04031] Instances of [BswImplementation](#page-114-0)** d Note that in case a BSW module can potentially be used in multiple implementations on the same ECU (which means, that the code has to be there multiple times with the exception of shared libraries), for each module implementation there has to be a separate instance of [BswImplementation](#page-114-0). This allows to define name expansions required for global symbols via the attribute [vendorApiInfix](#page-114-1). c*[\(RS\\_BSWMD\\_00001,](#page-16-5)*

**[constr\_4099] Support of multiple instantiation** d If a BSW Module supports multiple

Note: If a standardized BSW Module shall support multiple instantiation is defined by AUTOSAR and described in the according STMD. For more information see [\[11\]](#page-10-10). It is the responsibility of a BSW Module vendor to apply unique [vendorApiInfix](#page-114-1) values

**[constr\_4100] Uniqueness of module implementation prefixes** d Inside one ECU

The mechanism of [vendorApiInfix](#page-114-1)es can be seen as a special method of resolving

The notation "Wayx" in Figure [7.2](#page-116-4) and Figure [7.3](#page-116-5) describes that a different HW mechanism (e.g. register set) can be used to achieve the same functionality (e.g. calculation

Use-case for [vendorApiInfix](#page-114-1)es would be that the microcontroller on chip and an off chip device provide the same functionality like e.g. CanDriver capabilities. Here the

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the Module implementation prefixes (Mip) of BSW Modules shall be unique. c*()*

name conflicts. This aspect is further explained in [\[4\]](#page-10-3) [TR\_METH\_03010].

*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00025,](#page-17-3) [RS\\_BSWMD\\_00043\)](#page-18-9)*

instantiation the attribute [vendorApiInfix](#page-114-1) is mandatory. c*()*

Note: The definition of Mip is given in [SWS\_BSW\_00102]

abstraction shall be done via the [vendorApiInfix](#page-114-1)es.

<span id="page-115-2"></span>*[RS\\_BSWMD\\_00025,](#page-17-3) [RS\\_BSWMD\\_00043\)](#page-18-9)*

<span id="page-115-3"></span>for its delivered modules.

of a PWM output).

116 of 325

*Class* **BswImplementation**

<span id="page-116-4"></span>**Figure 7.2: Example of a use case for [vendorApiInfix](#page-114-1)**

Non use-case for vendorApiInfixes would be that the microcontroller provides on chip for the calculation of a PWM different mechanisms for different channels. Here the

<span id="page-116-5"></span>**Figure 7.3: Example of a none use case for [vendorApiInfix](#page-114-1)**

With attribute debugInfo it is possible to specify information for the AUTOSAR BSW

<span id="page-116-3"></span>**[TPS\_BSWMDT\_04032] [Implementation](#page-121-0).[hwElement](#page-121-1)** d The attribute [hwElement](#page-121-1) allows to document special hardware dependencies of a BSW module or cluster in addition to what can be expressed by the generic attribute [Implementation](#page-121-0).[re](#page-121-2)[sourceConsumption](#page-121-2) c*[\(RS\\_BSWMD\\_00009,](#page-16-8) [RS\\_BSWMD\\_00026\)](#page-17-6)* (see also chapter [9\)](#page-129-0). The intended use case of this attribute is to document hardware dependencies of BSW modules or clusters namely in the layers MCAL, ECU Abstraction or Complex

Finally it is possible to specify vendor specific configuration parameter definitions and predefined or recommended configuration parameter values within the scope of a BSW implementation and deliver them as part of a BSWMD. This is further explained in the

<span id="page-116-0"></span>**7.2 Configuration Parameter Definitions and Values as Part of a**

<span id="page-116-1"></span>**[TPS\_BSWMDT\_04033] Reference to vendor specific configuration parameters** d Vendor specific configuration parameters are expressed by an association from [BswImplementation](#page-114-0) to [EcucModuleDef](#page-276-0). c*[\(RS\\_BSWMD\\_00007,](#page-16-9)*

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-116-2"></span>*[RS\\_BSWMD\\_00027,](#page-17-7) [RS\\_BSWMD\\_00035,](#page-17-8) [RS\\_BSWMD\\_00050\)](#page-18-10)*

abstraction shall be done via the handled ChannelNumber of the PWM.

Debug Module.

Drivers.

next chapter.

117 of 325

**BSWMD**

**[TPS\_BSWMDT\_04034] Reference to predefined or recommended configuration values** d Predefined or recommended configuration parameter values are expressed by associations from [BswImplementation](#page-114-0) to [EcucModuleConfigurationVal-](#page-275-1)

The meta-classes [EcucModuleDef](#page-276-0) and [EcucModuleConfigurationValues](#page-275-1) are

Note that different implementations of the same [BswModuleDescription](#page-29-2) can have different predefined or recommended parameter values and different sets of vendor specific configuration parameters. Of course it is also possible that different implementations of the same module refer to the same configuration parameter definitions resp.

A [BswImplementation](#page-114-0) can either represent the implementation of a single module (or library) or the implementation of a cluster of modules. Therefore the following constraints hold for the multiplicities of the vendor specific configuration parameters and

<span id="page-117-3"></span>**[constr\_4047] Multiplicity of vendor specific configuration parameters** d The association [BswImplementation](#page-114-0).[vendorSpecificModuleDef](#page-114-4) shall be implemented as reference to one or more instances of [EcucModuleDef](#page-276-0) if the underlying [BswModuleDescription](#page-29-2) has the [category](#page-281-0) BSW\_CLUSTER. In all other cases, it shall refer to exactly one instance of [EcucModuleDef](#page-276-0) (the one belonging to this mod-

<span id="page-117-4"></span>**[constr\_4048] Multiplicity of preconfigured values** d The association [BswImple](#page-114-0)[mentation](#page-114-0).[preconfiguredConfiguration](#page-114-5) shall be implemented as reference to zero or more different instances of [EcucModuleConfigurationValues](#page-275-1) if the underlying [BswModuleDescription](#page-29-2) has the [category](#page-281-0) BSW\_CLUSTER. In all other cases, it shall refer to at most one instance of [EcucModuleConfigurationValues](#page-275-1)

In order to specify the roles of predefined or recommended parameter values and distinguish them from the parameter value sets used finally in the ECU configuration, the following constraints hold for the enumeration attribute [EcucModuleConfigura](#page-275-1)[tionValues](#page-275-1).[implementationConfigVariant](#page-276-1) (see [\[11\]](#page-10-10) for definition and further

**[constr\_4045] [implementationConfigVariant](#page-276-1) of preconfigured configuration** d An [EcucModuleConfigurationValues](#page-275-1) element with the [implementationCon](#page-276-1)[figVariant](#page-276-1) set to the value PreconfiguredConfiguration shall only be referenced in the role [preconfiguredConfiguration](#page-114-5) and no other value for [imple-](#page-276-1)

<span id="page-117-2"></span>**[constr\_4046] [implementationConfigVariant](#page-276-1) of recommended configuration** d An [EcucModuleConfigurationValues](#page-275-1) element with the [implementationCon](#page-276-1)[figVariant](#page-276-1) set to the value RecommendedConfiguration shall only be referenced in the role [recommendedConfiguration](#page-114-6) and no other value for [implemen-](#page-276-1)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[ues](#page-275-1). c*[\(RS\\_BSWMD\\_00007,](#page-16-9) [RS\\_BSWMD\\_00032,](#page-17-9) [RS\\_BSWMD\\_00033\)](#page-17-10)*

to the same predefined or recommended configuration parameter values.

specified in the ECU Configuration Specification document [\[11\]](#page-10-10).

predefined configuration values:

(the one belonging to this module). c*()*

<span id="page-117-1"></span>usage of this attribute in the ECU configuration):

[mentationConfigVariant](#page-276-1) is allowed in this role. c*()*

<span id="page-117-0"></span>[tationConfigVariant](#page-276-1) is allowed in this role. c*()*

ule). c*()*

118 of 325

**[TPS\_BSWMDT\_04035] Published parameter values** dSome AUTOSAR modules define so-called published parameters. A value of a published parameter cannot be set by the integrator, but has to be known. Thus the existence of published parameters always requires that their values have to be given as part of the [preconfiguredCon](#page-114-5)[figuration](#page-114-5). c*[\(RS\\_BSWMD\\_00024,](#page-16-10) [RS\\_BSWMD\\_00033,](#page-17-10) [RS\\_BSWMD\\_00043\)](#page-18-9)*

<span id="page-118-0"></span>**[TPS\_BSWMDT\_04036] Back-reference from [EcucModuleConfigurationVal](#page-275-1)[ues](#page-275-1)** d In addition the [EcucModuleConfigurationValues](#page-275-1) from the ECU Configuration Template can refer to the [BswImplementation](#page-114-0) for which it defines the configuration parameters. This relation is intended to be used by the integrator or tester to indicate for which [BswImplementation](#page-114-0) an actual ECU configuration has been set

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

up. c*[\(RS\\_BSWMD\\_00001\)](#page-16-5)*

119 of 325

This chapter explains, how the implementation details of AUTOSAR Software Components and Basic Software can be described. While AUTOSAR contains various component types, only Atomic Software Components and Basic Software Modules possess an [Implementation](#page-121-0). In the meta model this means that [Implementation](#page-121-0) can be provided for [AtomicSwComponentType](#page-269-0) or its derived classes and [BswMod-](#page-29-2)

On the other hand, compositions simply structure and encapsulate their contained components in a hierarchical manner, without adding any implementation relevant behavior or functionality. So they cannot be implemented directly. Instead, the leaf components in such a composition tree which by definition are again atomic, are imple-

The [Implementation](#page-121-0) class shown in Figure [8.1](#page-120-0) serves the following main purposes:

• provide information about the resource consumption (chapter [9\)](#page-129-0)

• specify data to support measurement and calibration tools (chapter [10\)](#page-159-0)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-119-2"></span>**8.2 Implementation Description Overview**

• link to code (source code, object code) (chapter [8.5\)](#page-123-0)

• specify required and generated artifacts (chapter [8.6\)](#page-124-0)

• specify the compiler (chapter [8.7\)](#page-127-0)

• specify the linker (chapter [8.8\)](#page-127-1)

<span id="page-119-0"></span>**8 Implementation**

<span id="page-119-1"></span>**8.1 Introduction**

[uleDescription](#page-29-2) only.

mented.

120 of 325

Code

 -

ResourceConsumption

DependencyOnArtifact

--- 

-

Compiler

Linker

McSupportData

BuildActionManifest

+ name: String + options: String + vendor: String + version: String

+ name: String + options: String + vendor: String + version: String

ARElement

«enumeration» ProgramminglanguageEnum

«atpVariation»

«atpVariation»

«atpVariation»

--- 

<span id="page-120-0"></span>**Figure 8.1: Overview of implementation description**

As the figure shows, [Implementation](#page-121-0) is derived from [ARElement](#page-266-2), i.e. it may be shipped as a separate engineering artifact, e.g. independent of the description of

The following table lists all attributes shown in Figure [8.1,](#page-120-0) thereby explaining the meaning of the remaining simple assertions and requirements of class [Implementation](#page-121-0).

— AUTOSAR CONFIDENTIAL —

«atpVariation»

«atpSplitable»

-

 -

 -

+mcSupport 0..1

+swcBswMapping 0..1

+buildActionManifest

+linker \*

+hwElement \*

+compiler \*

0..\*

0..\*

+requiredArtifact 0..\*

+resourceConsumption «atpSplitable» 1

> +codeDescriptor 1..\*

+generatedArtifact

+requiredGeneratorTool

0..1

 

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

 c cpp java

Implementation + programmingLanguage: ProgramminglanguageEnum + swVersion: RevisionLabelString + usedCodeGenerator: String

+ vendorId: PositiveInteger

interfaces, ports and the component type.

121 of 325

[0..1]

AUTOSAR CP Release 4.4.0

Identifiable

Identifiable

Identifiable

Identifiable

ARElement HwDescriptionEntity HwElement

Identifiable

ARElement AtpStructureElement SwcBswMapping

> ARElement AtpBlueprint AtpBlueprintable

actions for the software delivered with this

**Tags:** vh.latestBindingTime=codeGenerationTime

integration of this Implementation by an associated generator tool. Note that this is an optional information since it might not always be in the scope of a single module or component to provide this information.

**Tags:** vh.latestBindingTime=preCompileTime

this implementation. The aggregtion is «atpSplitable» because in case of an already exisiting BSW

in the process, namely at code generation time.

existance of another artifact (e.g. a library). This aggregation of DependencyOnArtifact is subject to variability with the purpose to support variability in the

implementation might cause different dependencies, e.g.

implementations. Different algorithms in the

**Tags:** vh.latestBindingTime=preCompileTime

generate additional artifacts during integration.

**Tags:** vh.latestBindingTime=preCompileTime

are described within the ResourceConsumption class.

contains three levels (like major, minor, patch), its values

1 attr Programming language the implementation was created

Implementation model, this description will be added later

*Class Implementation* (abstract)

<span id="page-121-12"></span>buildAction Manifest

<span id="page-121-6"></span>generated Artifact

<span id="page-121-7"></span>programming Language

required GeneratorTool

resource Consumption

122 of 325

*Element*, *[Referrable](#page-288-1) Subclasses* [BswImplementation,](#page-114-0) [SwcImplementation](#page-300-1)

Programminglanguage

<span id="page-121-5"></span>Enum

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Note* Description of an implementation a single software component or module.

*Base [ARElement](#page-266-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *Packageable*

codeDescriptor [Code](#page-124-3) 1..\* aggr Specifies the provided implementation code.

<span id="page-121-0"></span>[BuildActionManifest](#page-128-3) 0..1 ref A manifest specifying the intended build

<span id="page-121-3"></span>compiler [Compiler](#page-127-3) \* aggr Specifies the compiler for which this implementation has

<span id="page-121-1"></span>hwElement [HwElement](#page-280-0) \* ref The hardware elements (e.g. the processor) required for

<span id="page-121-11"></span>mcSupport [McSupportData](#page-162-2) 0..1 aggr The measurement & calibration support data belonging to

in.

<span id="page-121-10"></span>[DependencyOnArtifact](#page-125-0) \* aggr Relates this Implementation to a generator tool in order to

<span id="page-121-2"></span>[ResourceConsumption](#page-130-0) 1 aggr All static and dynamic resources for each implementation

<span id="page-121-8"></span>swVersion RevisionLabelString 1 attr Software version of this implementation. The numbering

5

— AUTOSAR CONFIDENTIAL —

<span id="page-121-9"></span>linker [Linker](#page-127-4) \* aggr Specifies the linker for which this implementation has

requiredArtifact [DependencyOnArtifact](#page-125-0) \* aggr Specifies that this Implementation depends on the

implementation.

been released

<span id="page-121-4"></span>[DependencyOnArtifact](#page-125-0) \* aggr Relates to an artifact that will be generated during the

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=mcSupport

the number of used libraries. **Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

are vendor specific.

this implementation.

been released.

behavior to be attached to an implementation description (for AUTOSAR Service, ECU Abstraction and Complex Driver Components). It is up to the methodology to define whether this reference has to be set for the Swc- or Bsw

4

[String](#page-293-3) 0..1 attr Optional: code generator used.

<span id="page-122-3"></span>vendorId PositiveInteger 1 attr Vendor ID of this Implementation according to the

**Table 8.1: Implementation**

For some of the attributes mentioned below it is ambiguous whether they describe a requirement on the target environment or whether they are assertions made by the particular component implementation. The [Implementation](#page-121-0) description's [compiler](#page-121-3) attribute is an example for this: does it describe a requirement for source code to be compiled with the named compiler, or is this simply information which compiler was used in the process of creating an object file? The simple answer is: if possible, this is derived from the context. Otherwise the attribute needs to have proper documentation. For the [compiler](#page-121-3) example just mentioned, the situation is straightforward: for source code, the attribute describes a requirement, for object code it is documented

<span id="page-122-2"></span>**[TPS\_BSWMDT\_04039] Association of an [Implementation](#page-121-0) with a component or module** dProbably the most important information in [Implementation](#page-121-0) is which Atomic Software Component or BSW Module is actually implemented. At first glance, this link seems to be missing in the overview in Figure [8.1.](#page-120-0) However, implementations are actually given for a particular component behavior, specified through the class [SwcInternalBehavior](#page-300-0) respectively [BswInternalBehavior](#page-64-0). The contents of such a behavior are not of interest here, but as Figure [8.2](#page-123-2) shows, it in turn is associated with a single [AtomicSwComponentType](#page-269-0) or [BswModuleDescription](#page-29-2). c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

information. The same needs to be applied to all attributes in this section.

<span id="page-122-1"></span>**8.4 Implementation of a Software Component**

[SwcBswMapping](#page-105-2) 0..1 ref This allows a mapping between an SWC and a BSW

Implementtion or for both.

AUTOSAR vendor list

*Class Implementation* (abstract)

<span id="page-122-0"></span>**8.3 Assertions and Requirements**

<span id="page-122-4"></span>swcBsw Mapping

<span id="page-122-5"></span>usedCode Generator

*[\(RS\\_BSWMD\\_00001\)](#page-16-5)*

123 of 325

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription

«atpSplitable»

+internalBehavior 0..\*

ARElement

Implementation

SwcImplementation BswImplementation

AtpStructureElement InternalBehavior

SwcInternalBehavior BswInternalBehavior

<span id="page-123-2"></span>**Figure 8.2: An implementation is associated with a single software component or mod-**

When a component is released the descriptions are accompanied by actual implementation code. This code can come in different ways: Source code in C, C++ or Java,

**[TPS\_BSWMDT\_04040] [Implementation](#page-121-0).[codeDescriptor](#page-121-4)** dFor each available form of component code a [Code](#page-124-3) element is used. For each [codeDescriptor](#page-121-4), all relevant artifacts are then referenced through the attribute artifactDescriptor (class [AutosarEngineeringObject](#page-126-0)) which in turn references to a catalog of available files through a set of attributes as shown below. If for instance a component implementation is given as source code only, then the respective [Implementation](#page-121-0) would contain exactly one [codeDescriptor](#page-121-4), whose artifactDescriptor.[category](#page-281-0) attribute would denote the files to be source files. c*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00025\)](#page-17-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

.

<span id="page-123-1"></span>Figure [8.3](#page-124-4) shows how an [Implementation](#page-121-0) is linked to [Code](#page-124-3).

<span id="page-123-3"></span><sup>1</sup>Delivery of executable code is currently not supported by AUTOSAR.

+behavior 1 +behavior 1

 -

--- 

-

SwComponentType

+internalBehavior 0..1

AtomicSwComponentType

**ule**

124 of 325

<span id="page-123-0"></span>**8.5 Linking to Code**

object code or even executable code[1](#page-123-3)

«atpVariation,atpSplitable»

ARElement

Identifiable

1..\* aggr Refers to the artifact belonging to this code descriptor.

are provided to a service module.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

header files the function declarations of callback functions

With this information the service module can include the appropriate header files in its configuration files.

Implementation

Code

+codeDescriptor 1..\*

EngineeringObject

<span id="page-124-4"></span>**Figure 8.3: An [Implementation](#page-121-0) references the code artifacts through the [Code](#page-124-3) class**

*Note* A generic code descriptor. The type of the code (source or object) is defined via the category attribute of

callbackHeader [ServiceNeeds](#page-213-0) \* ref The association callbackHeader describes in which

**Table 8.2: Code**

An implementation can generally depend on other artifacts, e.g. files. Such files could

<span id="page-124-1"></span>**[TPS\_BSWMDT\_04041] [DependencyOnArtifact](#page-125-0)** dThis is described by the class [DependencyOnArtifact](#page-125-0) which relates to meta-information via the class [Au](#page-126-0)[tosarEngineeringObject](#page-126-0) as shown in Figure [8.4.](#page-125-1) c*[\(RS\\_BSWMD\\_00034,](#page-17-11)*

**[TPS\_BSWMDT\_04042] Usage of [DependencyOnArtifact](#page-125-0)** dThe class [Depen](#page-125-0)[dencyOnArtifact](#page-125-0) can be aggregated by [Implementation](#page-121-0) in several different roles. By this it can also be used to specify that a certain generator tool is required

— AUTOSAR CONFIDENTIAL —

AutosarEngineeringObject +artifactDescriptor 1..\*

+ category: NameToken + domain: NameToken [0..1] + revisionLabel: RevisionLabelString [0..\*]

<span id="page-124-3"></span>+ shortLabel: NameToken

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

for example be required header, configuration or library files.

to integrate a module and/or that a certain artifact is generated.

the associated engineering object. *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

[AutosarEngineering](#page-126-0)

<span id="page-124-2"></span>*[RS\\_BSWMD\\_00037,](#page-17-12) [RS\\_BSWMD\\_00044\)](#page-18-11)*

<span id="page-124-5"></span>[Object](#page-126-0)

<span id="page-124-0"></span>**8.6 Dependencies**

*Class* **Code**

artifact Descriptor

125 of 325

EngineeringObject

+ category: NameToken + domain: NameToken [0..1] + revisionLabel: RevisionLabelString [0..\*]

+ shortLabel: NameToken

1 aggr The specified artifact needs to exist.

required.

1..\* attr Specification for which process step(s) this dependency is

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

For libraries, like e.g. a math.lib, the desired version numbers can be specified via the attribute [revisionLabel](#page-126-1), therefore trying to ensure compatibility. Note that the specification of version numbers and other attributes is a meta-information about certain artifacts which must refer to a concrete catalog description. c*[\(RS\\_BSWMD\\_00034,](#page-17-11) [RS\\_BSWMD\\_00037,](#page-17-12) [RS\\_BSWMD\\_00044\)](#page-18-11)*This mechanism is described in more detail

AutosarEngineeringObject

<span id="page-125-1"></span><span id="page-125-0"></span>**Figure 8.4: Dependencies of an [Implementation](#page-121-0)**

<span id="page-125-2"></span>**Table 8.3: DependencyOnArtifact**

5

— AUTOSAR CONFIDENTIAL —

Identifiable

DependencyOnArtifact + usage: DependencyUsageEnum [1..\*]

«enumeration» DependencyUsageEnum codegeneration compile link build execute

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation *Note* Dependency on the existence of another artifact, e.g. a library. *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation *Note* Enumeration describing the process steps a dependency is valid in.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

build The object referred by the dependency is required during the build process.

codegeneration The object referred by the dependency is required during code generation

compile The object referred by the dependency is required during compilation.

+artifactDescriptor 1

in the AUTOSAR Methodology, see [\[4\]](#page-10-3).

*Class* **DependencyOnArtifact**

[Object](#page-126-0)

*Enumeration* **DependencyUsageEnum**

usage [DependencyUsage](#page-125-2) [Enum](#page-125-2)

*Literal Description*

[AutosarEngineering](#page-126-0)

artifact Descriptor

126 of 325

4

<span id="page-126-0"></span>**Table 8.4: DependencyUsageEnum**

*Note* This denotes an engineering object being part of the process. It is a specialization of the abstract class

<span id="page-126-2"></span>**Table 8.5: AutosarEngineeringObject**

*Note* This class specifies an engineering object. Usually such an object is represented by a file artifact. The

<span id="page-126-3"></span>category NameToken 1 attr This denotes the role of the engineering object in the

domain NameToken 0..1 attr This denotes the domain in which the engineering object

<span id="page-126-1"></span>revisionLabel RevisionLabelString \* attr This is a revision label denoting a particular version of the

5

— AUTOSAR CONFIDENTIAL —

The engineering object is uniquely identified by domain+category+shortLabel+revisionLabel.

properties of engineering object are such that the artifact can be found by querying an ASAM catalog file.

development cycle. Categories are such as

> • SWSRC for source code • SWOBJ for object code • SWHDR for a C-header file

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

engineering object.

Further roles need to be defined via Methodology.

Attribute is optional to support a default domain.

is stored. This allows to indicate various segments in the repository keeping the engineering objects. The domain may segregate companies, as well as automotive domains. Details need to be defined by the Methodology.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::EngineeringObject

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::EngineeringObject

execute The object referred by the dependency is required at execution time.

link The object referred by the dependency is required during linking.

EngineeringObject for usage within AUTOSAR.

*Attribute Type Mul. Kind Note* – – – – –

*Subclasses* [AutosarEngineeringObject,](#page-126-0) BuildEngineeringObject, Graphic

*Attribute Type Mul. Kind Note*

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=4

*Enumeration* **DependencyUsageEnum**

*Class* **AutosarEngineeringObject**

*Base ARObject*, *[EngineeringObject](#page-126-2)*

*Class EngineeringObject* (abstract)

*Base ARObject*

127 of 325

that it is modeled as NameToken and not as Identifier

since in ASAM-CC it is also a NameToken.

**Tags:** xml.sequenceOffset=10

4

**Table 8.6: EngineeringObject**

<span id="page-127-2"></span>**[TPS\_BSWMDT\_04043] [Compiler](#page-127-3)** dFor the specification of the used (or to be used)

*Note* Specifies the compiler attributes. In case of source code this specifies requirements how the compiler shall be invoked. In case of object code this documents the used compiler settings.

**Table 8.7: Compiler**

<span id="page-127-5"></span>**[TPS\_BSWMDT\_04044] [Linker](#page-127-4)** dFor the specification of the to be used linker the

**Table 8.8: Linker**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

compiler the [Compiler](#page-127-3) element shall be used: c*[\(RS\\_BSWMD\\_00010\)](#page-16-11)*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

name [String](#page-293-3) 1 attr Compiler name (like gcc). options [String](#page-293-3) 1 attr Specifies the compiler options.

version [String](#page-293-3) 1 attr Exact version of compiler executable.

vendor [String](#page-293-3) 1 attr Vendor of compiler.

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note* name [String](#page-293-3) 1 attr Linker name.

vendor [String](#page-293-3) 1 attr Vendor of linker.

*Note* Specifies the linker attributes used to describe how the linker shall be invoked.

options [String](#page-293-3) 1 attr Specifies the linker options.

version [String](#page-293-3) 1 attr Exact version of linker executable.

shortLabel NameToken 1 attr This is the short name of the engineering object. Note

*Class EngineeringObject* (abstract)

<span id="page-127-0"></span>**8.7 Compiler**

<span id="page-127-3"></span>*Class* **Compiler**

<span id="page-127-1"></span>**8.8 Linker**

128 of 325

<span id="page-127-4"></span>*Class* **Linker**

[Linker](#page-127-4) element shall be used: c*()*

<span id="page-128-1"></span>**[TPS\_BSWMDT\_04085] [Implementation](#page-121-0) refers to a [BuildActionManifest](#page-128-3)** dAn [Implementation](#page-121-0) can optionally be linked to a [BuildActionManifest](#page-128-3) in order to specify the intended build actions for the software delivered with this implementation.

*Note* This meta-class represents the ability to specify a manifest for processing artifacts. An example use case

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-281-1)*, *Multilanguage*

buildAction BuildAction \* aggr This represents a particular action in the build chain.

BuildActionEnvironment \* aggr This represents a build action environment.

dynamicAction BuildAction \* ref This denots an Action which is to be executed as part of

startAction BuildAction \* ref This specifies the list of actions to be performed at the

tearDownAction BuildAction \* ref This specifies the set of action which shall be performed

**Table 8.9: BuildActionManifest**

<span id="page-128-2"></span>**[TPS\_BSWMDT\_04086] Artifacts referred in [Implementation](#page-121-0) and/or [BuildAc](#page-128-3)[tionManifest](#page-128-3)** d It should be noted that the [Implementation](#page-121-0) instance as well as the [BuildActionManifest](#page-128-3) instance can aggregate descriptive elements derived from meta-class [EngineeringObject](#page-126-2) which eventually represent file artifacts to be used by the integrator. These two sets of artifacts may differ but are not necessarily exclusive, i.e. it shall be allowed to describe the same artifact under [Implementation](#page-121-0) and

Especially, the element [Implementation](#page-121-0).[codeDescriptor](#page-121-4) is mandatory, so this element cannot be omitted even if an equivalent [EngineeringObject](#page-126-2) describing the code file is part of the [BuildActionManifest](#page-128-3). c*[\(RS\\_BSWMD\\_00001,](#page-16-5)*

— AUTOSAR CONFIDENTIAL —

The setup of such a manifest is further explained in [\[1\]](#page-10-0), see [TPS\_GST\_00294].

under [BuildActionManifest](#page-128-3) as well (of course not in contradiction).

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

the dynamic action set.

beginning of the process. **Tags:** xml.sequenceOffset=-90

**Tags:** xml.sequenceOffset=-80

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** vh.latestBindingTime=blueprintDerivationTime

**Tags:** vh.latestBindingTime=blueprintDerivationTime

after all other actions in the manifest were performed.

<span id="page-128-0"></span>**8.9 Build Action Manifest**

*Class* **BuildActionManifest**

buildAction Environment

*[RS\\_BSWMD\\_00025\)](#page-17-3)*

129 of 325

c*[\(RS\\_BSWMD\\_00001,](#page-16-5) [RS\\_BSWMD\\_00025\)](#page-17-3)*

xml.globalElement=false

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest

<span id="page-128-3"></span>is the processing of ECUC parameter values.

*Referrable*, *PackageableElement*, *[Referrable](#page-288-1)*

**Tags:** atp.recommendedPackage=BuildActionManifests

AUTOSAR software needs to be mapped on ECUs at some point during the development. Application Software Components can be basically mapped to any ECU available within the car. The mapping freedom is limited by the *System Constraints* [\[7\]](#page-10-6) and the available resources on each ECU. BSW Modules are present in each ECU which provides the corresponding service. The [ResourceConsumption](#page-130-0) element provides information about the needed resources concerning memory and execution time for

**Static resources** can only be allocated by one entity and stay with this entity. If the required amount of resources is bigger than the available resources the mapping does not fit physically. ROM is an example of a spare resource where obviously only the

**Dynamic resources** are shared and therefore can be allocated dynamically to different control threads over time. Processing time is a good example, where different tasks are given the processor for some time. If some runnable entity uses more processing time than originally planned, it can lead to functional failure. Also some sections of RAM can be seen as dynamic resources (e.g. stack, heap which grow and shrink dynamically).

In Figure [9.1,](#page-130-1) the meta-model of the [ResourceConsumption](#page-130-0) description is depicted.

<span id="page-129-3"></span>**[TPS\_BSWMDT\_04045] [Implementation](#page-121-0).[resourceConsumption](#page-121-2)** dThe [Re](#page-130-0)[sourceConsumption](#page-130-0) is attached to an [Implementation](#page-121-0). For each [Implemen](#page-121-0)[tation](#page-121-0), there is one [ResourceConsumption](#page-130-0) description. c*[\(RS\\_BSWMD\\_00001,](#page-16-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-129-0"></span>**9 ResourceConsumption**

each [SwcImplementation](#page-300-1) or [BswImplementation](#page-114-0).

Resources can be divided into static and dynamic resources.

amount of data can be stored that is provided by the storage capacity.

<span id="page-129-1"></span>**9.1 Static and Dynamic Resources**

<span id="page-129-2"></span>**9.2 Resource consumption overview**

*[RS\\_BSWMD\\_00005\)](#page-16-12)*

130 of 325

Implementation

«atpSplitable»

ResourceConsumption

+resourceConsumption 1

 -

Identifiable

--- 

-

ExecutionTime

+executionTime 0..\* «atpVariation,atpSplitable»

<span id="page-130-1"></span>**Figure 9.1: Resource consumption overview**

As depicted by Figure [9.1,](#page-130-1) all resources are described within the [ResourceConsump-](#page-130-0)

[ExecutionTime](#page-152-0) (chapter [9.5\)](#page-147-0) and [StackUsage](#page-143-0) (chapter [9.4.2\)](#page-142-2) are used to provide information on the implementation specific resource usage of the [ExecutableEntity](#page-68-1) defined in the [InternalBehavior](#page-63-0) of SW-Component respectively in the [BswInter-](#page-64-0)

[MemorySection](#page-136-0) (chapter [9.3.2\)](#page-132-2) documents the resources needed to load the object

[HeapUsage](#page-145-0) (chapter [9.4.3\)](#page-144-0) describes the dynamic memory usage of the software.

<span id="page-130-0"></span>[AccessCountSet](#page-56-0) \* aggr Set of access count values

5

— AUTOSAR CONFIDENTIAL —

Identifiable

A

StackUsage

+stackUsage 0..\* «atpVariation,atpSplitable»

Identifiable ExecutableEntity

> +executableEntity 0..1

> +executableEntity

0..1

+executableEntity

file containing the implementation on the ECU.

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Description of consumed resources by one implementation of a software.

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

0..\*

[nalBehavior](#page-64-0) of BSW Module.

*Class* **ResourceConsumption**

[tion](#page-130-0) meta-class.

<span id="page-130-2"></span>accessCount Set

131 of 325

ARElement

AUTOSAR CP Release 4.4.0

Identifiable

«atpVariation,atpSplitable»

Identifiable HeapUsage

Identifiable MemorySection

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

+memorySection 0..\* +heapUsage 0..\*

«atpVariation,atpSplitable»

The aggregation of executionTime is subject to variability with the purpose to support the conditional existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of StackUsage is subject to variability with the purpose to support the conditional existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

entity of this implementation.

runnable entities.

4

implementation.

runnable entities.

implementation.

Implementation.

[SectionNamePrefix](#page-140-1) \* aggr A prefix to be used for the memory section symbol in the code.

<span id="page-131-1"></span>executionTime [ExecutionTime](#page-152-0) \* aggr Collection of the execution time descriptions for this

<span id="page-131-2"></span>heapUsage [HeapUsage](#page-145-0) \* aggr Collection of the heap memory allocated by this

<span id="page-131-0"></span>memorySection [MemorySection](#page-136-0) \* aggr An abstract memory section required by this

<span id="page-131-3"></span>stackUsage [StackUsage](#page-143-0) \* aggr Collection of the stack memory usage for each runnable

**Table 9.1: ResourceConsumption**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **ResourceConsumption**

<span id="page-131-4"></span>sectionName Prefix

132 of 325

)

This sub-chapter describes how the static memory needs for the [Implementation](#page-121-0) are specified. This includes all memory needs of software for code or data both at the

• stack space needed in the task that activates an [ExecutableEntity](#page-68-1) of the

• dynamic heap-behavior of the software (in case the software uses malloc/free

Memory will be needed to load the object-file containing an implementation of the software on an ECU. In which kind of memory the code and data of the software have to be allocated has to be defined in an abstract (i.e. platform and compiler independent)

To support the integration and configuration of the software component or module the used (abstract) memory sections and their attributes have to be described also in XML

<span id="page-132-3"></span><sup>1</sup> This is often problematic in embedded and real-time systems: most software will only need static

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-132-0"></span>**9.3 Static Memory Needs**

<span id="page-132-2"></span>**9.3.2 Memory Sections**

133 of 325

class and at the instance level except for:

implementation (see chapter [9.4.2](#page-142-2) )

to get/free buffers from the heap, see chapter [9.4.3](#page-144-0)[1](#page-132-3)

way in the source code of the software according to [\[19\]](#page-11-1).

memory blocks and stack-size but will not require dynamic memory allocation

via the [MemorySection](#page-136-0) element from figure [9.2.](#page-133-2)

<span id="page-132-1"></span>**9.3.1 General**

Identifiable

ExecutableEntity

Identifiable

<span id="page-133-2"></span>**Figure 9.2: Meta-model related to the [MemorySection](#page-136-0)**

<span id="page-133-0"></span>**[TPS\_BSWMDT\_04046] Memory section name** d The actual section name is given by the [MemorySection](#page-136-0).[symbol](#page-137-0), if this attribute is missing the [MemorySection](#page-136-0).[short-](#page-288-0)[Name](#page-288-0) is taken as default (this is for backwards compatibility reasons). The section name of each [MemorySection](#page-136-0) instance shall be a part of the so-called memory allocation keyword used in preprocessor statements in the actual code. c

For example for a memory section entered by the macro RTE\_START\_SEC\_VAR\_FAST\_8 the [MemorySection](#page-136-0).[symbol](#page-137-0) shall be

The preprocessor macros contain in addition so-called prefixes which set up a kind of name space and by default are equal to the [shortName](#page-288-0) of the enclosing [BswMod](#page-29-2)[uleDescription](#page-29-2) or the [AtomicSwComponentType](#page-269-0) (in the above example, the pre-

**[TPS\_BSWMDT\_04047] Memory section prefix** dIt is possible to supersede these prefixes by more fine granular values using the meta-class [SectionNamePrefix](#page-140-1). c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

--- 

-

 -

+executableEntity 0..\*

+swAddrmethod

1

Identifiable

«atpSplitable»

ARElement

Implementation

MemorySection + alignment: AlignmentType [0..1] + memClassSymbol: CIdentifier [0..1] + option: Identifier [0..\*] + size: PositiveInteger [0..1] + symbol: Identifier [0..1]

+memorySection 0..\*

«enumeration» MemoryAllocationKeywordPolicyType

 addrMethodShortName addrMethodShortNameAndAlignment

ResourceConsumption

+resourceConsumption 1

«atpVariation,atpSplitable»

ImplementationProps SectionNamePrefix

+prefix 0..1

--- 

+implementedIn 0..1

DependencyOnArtifact

-

Identifiable

 -

0..\*

*[\(RS\\_BSWMD\\_00005,](#page-16-12) [RS\\_BSWMD\\_00031\)](#page-17-13)*

*[\(RS\\_BSWMD\\_00031,](#page-17-13) [RS\\_BSWMD\\_00014\)](#page-16-6)*

VAR\_FAST\_8.

<span id="page-133-1"></span>fix is RTE).

134 of 325

0..\*

+sectionNamePrefix

«atpVariation» +requiredArtifact 0..\*

«atpVariation» +generatedArtifact

«atpVariation»

AUTOSAR CP Release 4.4.0

«atpVariation» SwDataDefProps

> ARElement AtpBlueprint AtpBlueprintable

+swAddrMethod 0..1

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType

> «enumeration» MemorySectionType

[0..1] + option: Identifier [0..\*] + sectionInitializationPolicy: SectionInitializationPolicyType [0..1] + sectionType: MemorySectionType [0..1]

+swAddrMethod 0..1

 var code const calprm configData excludeFromFlash calibrationVariables

There are basically two use cases to supersede the prefix of a memory allocation key

• A Basic Software Module Description provides the description for a ICC1 or ICC2 cluster which still has a sub granularity in its memory allocation implemented.

• A BSW module or software component is split into in allocatable memory parts. These memory parts are used to assign the sections (CODE, CONST, VAR) belonging to a certain functionality to a set of physical controller memories. For instance the interface code is put to memory which is rather fast accessibly from all interface users whereas the inner functionality is mapped to memory where

<span id="page-134-1"></span>**[constr\_4103] Name convention for [SectionNamePrefix](#page-140-1)** d In case a BSW module or Software Component is split into allocatable memory parts the [SectionNamePre-](#page-140-1)

• For Software Component: <software-component symbol name>\_<feature>

• <software-component symbol name>: is the symbol of the software component

• <feature>: is the name of the sub-feature in the module or SWC denoting the

<span id="page-134-2"></span>**[constr\_4104] Referencing of [MemorySection](#page-136-0)s to [SectionNamePrefix](#page-140-1)** d In case a BSW module or Software Component is split into allocatable memory parts all [Memo](#page-136-0)[rySection](#page-136-0)s belonging to the same allocatable memory part shall reference the iden-

The mapping of the allocation keywords to the compiler specific code is done via header files. It is possible to generate these header files from an ECU configuration description, which in turn is constrained by the [MemorySection](#page-136-0)s and [SwAddrMethod](#page-138-0)s

**[TPS\_BSWMDT\_04092] Provide memory mapping header file names** dAs a default rule, there is one memory mapping header file per BSW module or per SWC and the name of this file includes the [shortName](#page-288-0) of the [BswModuleDescription](#page-29-2) resp. the

However, for BSW modules or clusters it is possible to supersede the default rule by explicit reference to one or more files with specific names and granularity. This is specified by defining one or more [DependencyOnArtifact](#page-125-0) elements aggregated by

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

tical [SectionNamePrefix](#page-140-1) representing the allocatable memory part. c*()*

<span id="page-134-0"></span>used in the "upstream" descriptions of modules and components.

the used hard ware can be accessed with less overhead.

• <MIP>: is the capitalized Module Implementation Prefix

[fix](#page-140-1) shall be set in the following form correspondingly:

according to [TPS\_SWCT\_01000] in [\[6\]](#page-10-5)

allocatable memory part

[AtomicSwComponentType](#page-269-0) as a prefix.

• For BSW moduel: <MIP>\_<feature>

word:

where:

c*()*

135 of 325

[BswImplementation](#page-114-0) in the role [requiredArtifact](#page-121-5) and with [DependencyOnAr-](#page-125-0)

The detailed rules on how these header file names are derived are given in [\[19\]](#page-11-1): [SWS\_MemMap\_00028], [SWS\_MemMap\_00029], [SWS\_MemMap\_00032],

<span id="page-135-1"></span>**[TPS\_BSWMDT\_04097] Assigning different header files per section prefix** dIn case more than one memory mapping header is referred by one [BswImplemen](#page-114-0)[tation](#page-114-0) according to [\[TPS\\_BSWMDT\\_04092\]](#page-134-0), the different header files have to be assigned to individual memory section prefixes by setting the references [Section-](#page-140-1)

• The [SectionNamePrefix](#page-140-1) and the [DependencyOnArtifact](#page-125-0) connected via

• The [DependencyOnArtifact](#page-125-0) referred by this link must be aggregated by

• The [DependencyOnArtifact](#page-125-0) referred by this link must have the [category](#page-126-3)

For a list of standardized allocation keywords, further explanation of the memory map-

<span id="page-135-0"></span>**[TPS\_BSWMDT\_04048] Scope of declared memory sections** dIt is further important to note, that a BSW module or an SWC shall declare only those sections which are actually part of its implemented code. c*[\(RS\\_BSWMD\\_00005,](#page-16-12) [RS\\_BSWMD\\_00052\)](#page-18-8)*

That means in particular, if an SWC requires some data to be allocated by the RTE, for example shared calibration parameters or buffers for communication via ports, the memory sections of these data have to be declared via an [BswImplementation](#page-114-0) which is generated by the RTE and represents the implementation of the module RTE.

Several different instances of [MemorySection](#page-136-0) (also across module or component boundaries) can refer to the same [SwAddrMethod](#page-138-0), indicating that these abstract sections share a common means of being handled which is further characterized by [SwAd-](#page-138-0)

The attributes of [SwAddrMethod](#page-138-0) (namely [sectionType](#page-138-1), [memoryAllocationKey](#page-138-2)[wordPolicy](#page-138-2) ,[option](#page-138-3) and [sectionInitializationPolicy](#page-138-4)) as well as [Memory-](#page-136-0)[Section](#page-136-0).[alignment](#page-136-1) put constraints on the selection of appropriate allocation key-

<span id="page-135-2"></span><sup>2</sup>Note that in any case the AUTOSAR memory mapping header files are considered as implementation of an own virtual BSW module MemMap, therefore other modules need to refer to these headers via the role [requiredArtifact](#page-121-5). In contrast, a [BswImplementation](#page-114-0) representing the implementation of

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

words resp. their configuration values. This is further explained in [\[19\]](#page-11-1).

module MemMap would refer to these files via the role [generatedArtifact](#page-121-6).

<span id="page-135-3"></span>**[constr\_4072] Constraints of [SectionNamePrefix](#page-140-1).[implementedIn](#page-140-2)** d

this link must belong to the same [BswImplementation](#page-114-0).

[BswImplementation](#page-114-0) in the role [requiredArtifact](#page-121-5).

ping header files and their configuration parameters see [\[19\]](#page-11-1).

[2](#page-135-2)

[tifact](#page-125-0).category set to the value MEMMAP.

[SWS\_MemMap\_00035] c*[\(RS\\_BSWMD\\_00025\)](#page-17-3)*

value set to MEMMAP.

[drMethod](#page-138-0).[sectionType](#page-138-1).

136 of 325

c*()*

[NamePrefix](#page-140-1).[implementedIn](#page-140-2). c*[\(RS\\_BSWMD\\_00025\)](#page-17-3)*

Note that the [shortName](#page-288-0) of [SwAddrMethod](#page-138-0) also has some relationship to the allocation keyword and thus to the section name defined by [MemorySection](#page-136-0), which is an

[SwAddrMethod](#page-138-0) is also referred by the "upstream" specifications of the data or executable entities belonging to these sections, so that the section type can be predefined

*Note* Provides a description of an abstract memory section used in the Implementation for code or data. It shall

<SwAddrMethod shortName>[\_<further specialization nominator>][\_<alignment>]

referring to the same or equally named SwAddrMethods.

<span id="page-136-0"></span>be declared by the Implementation Description of the module or component, which actually allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the generated Implementation Description of the RTE shall contain the corresponding MemorySections. The attribute "symbol" (if symbol is missing: "shortName") defines the module or component specific section name used in the code. For details see the document "Specification of Memory Mapping".

• **[<SwAddrMethod shortName>]** is the shortName of the referenced SwAddrMethod

• **[\_<further specialization nominator>]** is an optional infix to indicate the specialization in the case that several MemorySections for different purpose of the same Implementation Description

• **[\_<alignment>]** is the alignment attributes value and is only applicable in the case that the memoryAllocationKeywordPolicy value of the referenced SwAddrMethod is set to addrMethod

MemorySection used to Implement the code of RunnableEntitys and BswSchedulableEntitys shall have a symbol (if missing: shortName) identical to the referred SwAddrMethod to conform to the generated RTE

this memory section.

Addrmethod is the same.

section. This allows to locate different Executable Entitities in different sections even if the associated Sw

compiler abstraction "memclass" code for this Memory Section. The existence of this attribute supersedes the usage of swAddrmethod.shortName for this purpose. The complete name of the "memclass" preprocessor symbol is constructed as <prefix>\_<memClassSymbol> where prefix is defined in the same way as for the

This is applicable to code sections only.

enclosing MemorySection. See also AUTOSAR\_SWS\_CompilerAbstraction

SWS\_COMPILER\_00040.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

In addition to the section name described above, a prefix is used in the corresponding macro code in order to define a name space. This prefix is by default given by the shortName of the BswModule

CIdentifier 0..1 attr Defines a specific symbol in order to generate the

5

— AUTOSAR CONFIDENTIAL —

Description resp. the SwComponentType. It can be superseded by the prefix attribute.

<span id="page-136-1"></span>alignment [AlignmentType](#page-137-1) 0..1 attr The attribute describes the alignment of objects within

<span id="page-136-2"></span>executableEntity [ExecutableEntity](#page-68-1) \* ref Reference to the ExecutableEntitites located in this

The attributes of [MemorySection](#page-136-0) and [SwAddrMethod](#page-138-0) are shown below:

Typically the section name is build according the pattern:

ShortNameAndAlignment

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::MemorySectionUsage

intended redundancy.

early in the process.

*Class* **MemorySection**

where

header files.

<span id="page-136-3"></span>memClass Symbol

137 of 325

intended properties of this MemorySection.

LOCAL\_INLINE

The following two values are standardized (to be used for code sections only and exclusively to each other):

• INLINE - The code section is declared with the compiler abstraction macro INLINE.

• LOCAL\_INLINE - The code section is declared with the compiler abstraction macro

In both cases (INLINE and LOCAL\_INLINE) the inline expansion depends on the compiler specific

in the code. The existence of a prefix element supersedes rules for a default prefix (such as the Bsw ModuleDescription's shortName). This allows the user to define several name spaces for memory sections within

the scope of one module, cluster or SWC.

implementation of these macros. Depending on this, the code section either corresponds to an actual section in memory or is put into the section of the caller. See AUTOSAR\_SWS\_CompilerAbstraction for more details.

(abstract) memory section is part of an overall SwAddr Method, referred by the upstream declarations (e.g. calibration parameters, data element prototypes, code entities) which share a common addressing strategy. This can be evaluated for the ECU configuration of the build

This association shall always be declared by the Implementation description of the module or component, which allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the software components only declare the grouping of its data prototypes to SwAddrMethods, and the generated Implementation Description of the RTE actually

description. By using this attribute for code generation (instead of the shortName) it is possible to define several different MemorySections having the same name - e.g. symbol = CODE - but using different sectionName

4

<span id="page-137-2"></span>option Identifier \* attr This attribute introduces the ability to specify further

<span id="page-137-3"></span>prefix [SectionNamePrefix](#page-140-1) 0..1 ref The prefix used to set the memory section's namespace

swAddrmethod [SwAddrMethod](#page-138-0) 1 ref This association indicates that this module specific

<span id="page-137-0"></span>symbol Identifier 0..1 attr Defines the section name as explained in the main

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

<span id="page-137-1"></span>**Table 9.2: MemorySection**

5

— AUTOSAR CONFIDENTIAL —

support.

Prefixes.

sets up this association.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

size PositiveInteger 0..1 attr The size in bytes of the section.

*Class* **MemorySection**

*Primitive* **AlignmentType**

138 of 325

0..1 attr Enumeration to specify the name pattern of the Memory

related objects shall be placed.

0..1 attr Specifies the expected initialization of the variables

as the attribute value "INIT"

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-138-5"></span>associated with this addresssing method.

intended properties of the MemorySection in with the

These properties are handled as to be selected. The

In the Memory Mapping configuration, this option list is used to determine an appropriate MemMapAddressing

(inclusive those which are implementing VariableData Prototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarData Prototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical semantic

intended options are mentioned in the list.

Allocation Keyword.

ModeSet.

mapped.

4

*Note* This primitive represents the alignment of objects within a memory section. The value is in number of bits

<span id="page-138-0"></span>**Table 9.3: AlignmentType**

*Note* Used to assign a common addressing method, e.g. common memory section, to data or code objects.

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-281-1)*, *Multilanguage*

<span id="page-138-3"></span>option Identifier \* attr This attribute introduces the ability to specify further

<span id="page-138-1"></span>sectionType [MemorySectionType](#page-139-1) 0..1 attr Defines the type of memory sections which can be

*Note* Enumeration to specify the name pattern of the Memory Allocation Keyword.

**Table 9.4: SwAddrMethod**

5

— AUTOSAR CONFIDENTIAL —

These objects could actually live in different modules or components.

or UNKNOWN (deprecated), 8 , 16, 32 UNSPECIFIED, BOOLEAN, or PTR. Typical values for numbers

*Primitive* **AlignmentType**

*Class* **SwAddrMethod**

memory Allocation KeywordPolicy

<span id="page-138-4"></span>section Initialization Policy

139 of 325

are 8, 16, 32.

xml.xsd.type=string

*Package* M2::MSR::DataDictionary::AuxillaryObjects

<span id="page-138-2"></span>[MemoryAllocation](#page-138-5) [KeywordPolicyType](#page-138-5)

[SectionInitialization](#page-139-0) [PolicyType](#page-139-0)

*Enumeration* **MemoryAllocationKeywordPolicyType** *Package* M2::MSR::DataDictionary::AuxillaryObjects

*Literal Description*

**Tags:** xml.xsd.customType=ALIGNMENT-TYPE xml.xsd.pattern=[1-9][0-9]\*|0[xX][0-9a-fA-F]\*|0[bB] [0-1]+|0[0-7]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

**Tags:** atp.recommendedPackage=SwAddrMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

4

<span id="page-139-0"></span>**Table 9.5: MemoryAllocationKeywordPolicyType**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes *Note* SectionInitializationPolicyType describes the intended initialization of MemorySections. The following values are standardized in AUTOSAR Methodology:

there might be several resets between power on resets.

**Tags:** xml.xsd.customType=SECTION-INITIALIZATION-POLICY-TYPE

class by the means of the AUTOSAR Memory Mapping.

measurement session but do not exist in the ECU memory.

code To be used for mapping code to application block, boot block, external flash etc.

configData Constants with attributes that show that they reside in one segment for module configuration.

5

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

before one has written a value into it.

schema to ensure backward compatibility.

xml.xsd.type=NMTOKEN

*Package* M2::MSR::DataDictionary::AuxillaryObjects

**Tags:** atp.EnumerationValue=2 calprm To be used for calibratable constants of ECU-functions. **Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=4

**Tags:** atp.EnumerationValue=5

*Enumeration* **MemorySectionType**

*Literal Description*

140 of 325

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod. This is the

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod and a variable

• **NO-INIT**: No initialization and no clearing is performed. Such data elements shall not be read

• **INIT**: To be used for data that are initialized by every reset to the specified value (initValue). • **POWER-ON-INIT**: To be used for data that are initialized by "Power On" to the specified value

• **POWER-ON-CLEARED**: To be used for data that are initialized by "Power On" to zero. Note:

Please note that the values are defined similar to the representation of enumeration types in the XML

(initValue). Note: there might be several resets between power on resets. • **CLEARED**: To be used for data that are initialized by every reset to zero.

<span id="page-139-1"></span>**Table 9.6: SectionInitializationPolicyType**

*Note* Enumeration to specify the essential nature of the data which can be allocated in a common memory

calibrationVariables This memory section is reserved for "virtual variables" that are computed by an MCD system during a

Thereby the alignment postfix needs to be consistent with the alignment attribute of the related

*Enumeration* **MemoryAllocationKeywordPolicyType**

alignment postfix.

MemorySection.

*Primitive* **SectionInitializationPolicyType**

default value if the attribute does not exist.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

addrMethodShort

addrMethodShort NameAndAlignment

Name

(header file) containing the preprocessor implementation

The usage of this link supersedes the usage of a memory mapping header with the default name (derived from the

of memory sections with this prefix.

BswModuleDescription's shortName).

4

excludeFromFlash This memory section is reserved for "virtual parameters" that are taken for computing the values of

var To be used for global or static variables. The expected initialization is specified with the attribute

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::MemorySectionUsage

<span id="page-140-1"></span>**Table 9.7: MemorySectionType**

*Note* A prefix to be used for generated code artifacts defining a memory section name in the source code of

<span id="page-140-2"></span>implementedIn [DependencyOnArtifact](#page-125-0) 0..1 ref Optional reference that allows to Indicate the code artifact

**Table 9.8: SectionNamePrefix**

<span id="page-140-3"></span>**[constr\_4028] Semantics of memory section type** d [sectionType](#page-138-1) must be semantically compatible to the usage of the enclosing [SwAddrMethod](#page-138-0), this means especially that if [SwAddrMethod](#page-138-0) is associated by [ExecutableEntity](#page-68-1)-s, the sectionType must be usable as code section, if it is associated by [SwDataDefProps](#page-295-0), [section-](#page-138-1)

In case [sectionType](#page-138-1) has the value userDefined, additional documentation is needed to support the integrator in selecting the proper memory segment from the

Note: The section type userDefined is deprecated. Instead of this, user defined selection criteria shall be given by the attribute [SwAddrMethod](#page-138-0).[option](#page-138-3). This allows a more formal support for selecting the memory segment during integration. (see [\[19\]](#page-11-1)).

Several values that can be used both for [SwAddrMethod](#page-138-0).[option](#page-138-3) and [MemorySec](#page-136-0)[tion](#page-136-0).[option](#page-137-2) are predefined by AUTOSAR, see [TPS\_SWCT\_01456] in [\[6\]](#page-10-5). In addi-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

time "virtual parameters" are allocated in the ECU memory.

parameters) during an offline-calibration session.

so-called dependent parameter of an MCD system. Dependent Parameters that are not at the same

Virtual parameters, on the other hand, are not allocated in the ECU memory. Virtual parameters exist in the ECU Hex file for the purpose of being considered (for computing the values of dependent

*Enumeration* **MemorySectionType**

*Class* **SectionNamePrefix**

const To be used for global or static constants.

**Tags:** atp.EnumerationValue=6

**Tags:** atp.EnumerationValue=7

sectionInitializationPolicy. **Tags:** atp.EnumerationValue=9

the using module or SWC. *Base ARObject*, *[ImplementationProps](#page-83-2)*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

[Type](#page-138-1) must be usable as data section. c*()*

<span id="page-140-0"></span>tion to this, the following two values are standardized:

ECU.

141 of 325

**[TPS\_BSWMDT\_04080] Options for inline code sections** dFor code sections the following two values of [MemorySection](#page-136-0).[option](#page-137-2) are standardized (to be used exclu-

• INLINE - The code section is declared with the compiler abstraction macro IN-

• LOCAL\_INLINE - The code section is declared with the compiler abstraction

In both cases the inline expansion depends on the compiler specific implementation of these macros. Depending on this, the code section either corresponds to an actual section in memory or is put into the section of the caller. See [\[20\]](#page-11-2) for more details. c

<span id="page-141-1"></span>**[constr\_4054] Unambiguous links to addressing method** d [MemorySection](#page-136-0).[ex](#page-136-2)[ecutableEntity](#page-136-2) must not be defined, if [MemorySection](#page-136-0).swAddrMethod represents a data section. [MemorySection](#page-136-0).[executableEntity](#page-136-2) must not refer to an [ExecutableEntity](#page-68-1) which is linked to a different [SwAddrMethod](#page-138-0) than [MemorySec-](#page-136-0)

<span id="page-141-0"></span>**[TPS\_BSWMDT\_04049] Usage of [MemorySection](#page-136-0).[executableEntity](#page-136-2)** d It is in general not mandatory to define the relation [MemorySection](#page-136-0).[executableEntity](#page-136-2) for code sections because this relationship might be sufficiently determined via the [SwAddrMethod](#page-138-0) referred by both [MemorySection](#page-136-0) and [ExecutableEntity](#page-68-1). However, if explicit name spaces are defined using the [MemorySection](#page-136-0).[prefix](#page-137-3) attribute and if [MemorySection](#page-136-0).sectionType defines a code section, it is mandatory to assign all [ExecutableEntity](#page-68-1)-s running in this section explicitly via [MemorySec](#page-136-0)[tion](#page-136-0).[executableEntity](#page-136-2). Note that this is not a constraint that can be checked on ARXML level. c*[\(RS\\_BSWMD\\_00005,](#page-16-12) [RS\\_BSWMD\\_00014,](#page-16-6) [RS\\_BSWMD\\_00031\)](#page-17-13)*

The meta-classes described in this chapter are also used to predefine the so-called compiler abstraction memory class per memory section, so that the macro memclass can be generated as part of the AUTOSAR compiler abstraction header Com-

**[TPS\_BSWMDT\_04093] Memory classes for compiler abstraction** dAs a default rule, the memclass symbols for basic software are constructed with a prefix defined in the same way as for the associated memory section plus the [SwAddrMethod](#page-138-0).[short-](#page-288-0)[Name](#page-288-0) referred by the individual [MemorySection](#page-136-0)s. However, it is possible to supersede the rule for the 2nd part of the name (after the prefix) and define an individual memclass symbol by the value [MemorySection](#page-136-0).[memClassSymbol](#page-136-3). This is e.g.

For application software, the memclass symbols are always constructed from the [AtomicSwComponentType](#page-269-0).[shortName](#page-288-0) plus the [SwAddrMethod](#page-138-0).[shortName](#page-288-0) re-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

useful if many small callout code sections share a common [SwAddrMethod](#page-138-0).

For the detailed rule refer to [\[20\]](#page-11-2), [SWS\_COMPILER\_00040]. c*()*

sively to each other):

macro LOCAL\_INLINE

[tion](#page-136-0).swAddrMethod. c*()*

<span id="page-141-2"></span>piler\_Cfg.h:

142 of 325

*[\(RS\\_BSWMD\\_00005,](#page-16-12) [RS\\_BSWMD\\_00031\)](#page-17-13)*

ferred by the individual [MemorySection](#page-136-0)s.

LINE.

The dynamic memory is mainly divided into two categories, the stack and the heap. While the stack is almost always used in embedded software, the heap is avoided as much as possible due to the complexity of its implementation, and fragmentation issues. The dynamic memory consumption of software has a much different quality than the static memory consumption. The amount of the static memory consumption can be retrieved from the compiler and is only dependent on the compiler and processor

Dynamic memory consumption is heavily dependent on the actual code being executed which is dependent on the state of the software and the parameters. With the introduction of recursive concepts the uncertainty is even higher. Therefore the approach for dynamic memory consumption is far more related to the description of the execution

The stack is an area in memory that is used to store temporary information like parameters and local variables of function calls. Therefore the stack usage is highly dependent on the calling hierarchy and the nesting level of function calls. The stack is organized in a LIFO (last in first out) manner. So each time a function is called the necessary stack memory is occupied. After leaving the function also the associated memory area is freed again and can be used for the next function call. Among tasks, that do not interrupt each other, fragmentation is not a problem for a stack. Only the available amount of stack memory is relevant from the software point of view. However, there can be several stacks in a concurrent task environment. Note that it is not in the scope of a module or component to define the number of stacks, only the amount of used stack

Different mechanisms can be used to describe the stack memory needs of software. Needed stack size can either be *calculated*, *measured* or *estimated*. This is shown in

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-142-0"></span>**9.4 Dynamic Memory Needs**

used as well as on the number of instances.

time introduced in chapter [9.5.](#page-147-0)

<span id="page-142-2"></span>**9.4.2 Stack**

memory can be given.

Figure [9.3.](#page-143-1)

143 of 325

<span id="page-142-1"></span>**9.4.1 General**

Identifiable StackUsage

ResourceConsumption

+stackUsage 0..\* «atpVariation,atpSplitable»

Identifiable

A

MeasuredStackUsage + averageMemoryConsumption: PositiveInteger + maximumMemoryConsumption: PositiveInteger + minimumMemoryConsumption: PositiveInteger [0..1]

<span id="page-143-0"></span>**Figure 9.3: Stack Memory Consumption**

The given stack memory consumption is dependent on the ECU, the software context and maybe also on the hardware configuration. The software context and the hardware configuration describe the state of the software and hardware under which the given stack usage was gathered. So for each given stack memory consumption these

<span id="page-143-1"></span>+ testPattern: String [0..1]

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::StackUsage

executableEntity [ExecutableEntity](#page-68-1) 0..1 ref The executable entity for which this stack usage is

hwElement [HwElement](#page-280-0) 0..1 ref Specifies for which hardware element (e.g. ECU) this

softwareContext [SoftwareContext](#page-155-4) 0..1 aggr Contains details about the software context this stack

**Table 9.9: StackUsage**

— AUTOSAR CONFIDENTIAL —

described.

stack usage is describing.

stack usage is given.

usage is provided for.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[HardwareConfiguration](#page-154-2) 0..1 aggr Contains information about the hardware context this

*Subclasses* [MeasuredStackUsage,](#page-144-1) [RoughEstimateStackUsage,](#page-144-2) [WorstCaseStackUsage](#page-144-3)

WorstCaseStackUsage + memoryConsumption: PositiveInteger

*Class StackUsage* (abstract)

hardware Configuration

144 of 325

environmental descriptions have to be provided.

*Note* Describes the stack memory usage of a software.

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

Identifiable

+executableEntity

0..1

ExecutableEntity

AUTOSAR CP Release 4.4.0

SoftwareContext

ARElement HwDescriptionEntity HwElement

HardwareConfiguration + additionalInformation: String + processorMode: String + processorSpeed: String

+ input: String + state: String

+softwareContext 0..1

+hwElement 0..1

+hardwareConfiguration

0..1

RoughEstimateStackUsage + memoryConsumption: PositiveInteger

*Class* **WorstCaseStackUsage**

*Class* **MeasuredStackUsage**

*Note* The stack usage has been measured.

memory Consumption

averageMemory Consumption

[StackUsage](#page-144-1) must fulfill:

[MemoryConsumption](#page-144-6) c*()*

*Class* **RoughEstimateStackUsage**

*Note* Rough estimation of the stack usage.

*Attribute Type Mul. Kind Note*

maximum Memory Consumption

minimum Memory Consumption

memory Consumption

<span id="page-144-0"></span>**9.4.3 Heap**

145 of 325

*Note* Provides a formal worst case stack usage.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::StackUsage

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::StackUsage

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[StackUsage](#page-143-0)*

PositiveInteger 1 attr Worst case stack consumption. Unit: byte.

<span id="page-144-5"></span>PositiveInteger 1 attr The average stack usage measured. Unit: byte.

<span id="page-144-6"></span>PositiveInteger 1 attr The maximum stack usage measured. Unit: byte.

<span id="page-144-4"></span>PositiveInteger 0..1 attr The minimum stack usage measured. Unit: byte.

measured values.

testPattern [String](#page-293-3) 0..1 attr Description of the test pattern used to acquire the

<span id="page-144-2"></span>**Table 9.11: MeasuredStackUsage**

<span id="page-144-7"></span>**[constr\_4029] Measured stack usage** d The attribute values of [Measured-](#page-144-1)

[minimumMemoryConsumption](#page-144-4) <= [averageMemoryConsumption](#page-144-5) <= [maximum-](#page-144-6)

PositiveInteger 1 attr Rough estimate of the stack usage. Unit: byte.

**Table 9.12: RoughEstimateStackUsage**

Heap is the memory segment that is used to cover dynamic memory needs with explicit memory allocation and de-allocation. Since the allocation of the memory is controlled by the application program it also survives changes in the context of invocation from entering a function nesting level and leaving it again. So a memory block allocated

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::StackUsage

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[StackUsage](#page-143-0)*

<span id="page-144-3"></span><span id="page-144-1"></span>**Table 9.10: WorstCaseStackUsage**

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[StackUsage](#page-143-0)*

in the subroutine can be used in the calling routine after the subroutine has returned.

Because of the independence of the heap consumption from processes and tasks only the whole software component or BSW Module heap consumption is provided in the

> MeasuredHeapUsage + averageMemoryConsumption: PositiveInteger + maximumMemoryConsumption: PositiveInteger + minimumMemoryConsumption: PositiveInteger [0..1]

**Figure 9.4: Heap Memory Consumption**

The heap memory consumption also depends on the ECU, the software context and

Due to the highly dynamic nature of heap memory one problem is the fragmentation of the available memory area. So in some cases there can be not enough memory allocated, even though the total amount of free heap memory is big enough, because

<span id="page-145-0"></span>[HardwareConfiguration](#page-154-2) 0..1 aggr Contains information about the hardware context this

hwElement [HwElement](#page-280-0) 0..1 ref Specifies for which hardware element (e.g. ECU) this

5

— AUTOSAR CONFIDENTIAL —

heap usage is describing.

heap usage usage is given.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Also the allocated memory can be freed again in a different context.

ResourceConsumption

+heapUsage 0..\* «atpVariation,atpSplitable»

> Identifiable HeapUsage

<span id="page-145-1"></span>+ testPattern: String [0..1]

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::HeapUsage

*Subclasses* [MeasuredHeapUsage,](#page-146-0) [RoughEstimateHeapUsage,](#page-146-1) [WorstCaseHeapUsage](#page-146-2)

the available memory space is not available contiguously.

*Note* Describes the heap memory usage of a SW-Component. *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

Identifiable

description. The meta-model is shown in Figure [9.4.](#page-145-1)

WorstCaseHeapUsage + memoryConsumption: PositiveInteger

the hardware configuration.

*Class HeapUsage* (abstract)

hardware Configuration

146 of 325

 -

--- 

-

AUTOSAR CP Release 4.4.0

RoughEstimateHeapUsage + memoryConsumption: PositiveInteger

SoftwareContext

ARElement HwDescriptionEntity HwElement

HardwareConfiguration + additionalInformation: String + processorMode: String + processorSpeed: String

+ input: String + state: String

+hardwareConfiguration

0..1

+hwElement 0..1

+softwareContext 0..1

4

<span id="page-146-2"></span>**Table 9.13: HeapUsage**

PositiveInteger 1 attr Worst case heap consumption. Unit: byte.

<span id="page-146-4"></span>PositiveInteger 1 attr The average heap usage measured. Unit: byte.

<span id="page-146-5"></span>PositiveInteger 1 attr The maximum heap usage measured. Unit: byte.

<span id="page-146-3"></span>PositiveInteger 0..1 attr The minimum heap usage measured. Unit: byte.

measured values.

testPattern [String](#page-293-3) 0..1 attr Description of the test pattern used to acquire the

<span id="page-146-1"></span>**Table 9.15: MeasuredHeapUsage**

<span id="page-146-6"></span>**[constr\_4030] Measured heap usage** d The attribute values of [MeasuredHea-](#page-146-0)

[minimumMemoryConsumption](#page-146-3) <= [averageMemoryConsumption](#page-146-4) <= [maximum-](#page-146-5)

PositiveInteger 1 attr Rough estimate of the heap usage. Unit: byte.

**Table 9.16: RoughEstimateHeapUsage**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::HeapUsage

*Base ARObject*, *[HeapUsage](#page-145-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

<span id="page-146-0"></span>**Table 9.14: WorstCaseHeapUsage**

usage is provided for.

softwareContext [SoftwareContext](#page-155-4) 0..1 aggr Contains details about the software context this heap

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::HeapUsage

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::HeapUsage

*Base ARObject*, *[HeapUsage](#page-145-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

*Base ARObject*, *[HeapUsage](#page-145-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

*Class HeapUsage* (abstract)

*Class* **WorstCaseHeapUsage**

*Class* **MeasuredHeapUsage**

*Note* The heap usage has been measured.

memory Consumption

averageMemory Consumption

[pUsage](#page-146-0) must fulfill:

[MemoryConsumption](#page-146-5) c*()*

*Class* **RoughEstimateHeapUsage**

*Note* Rough estimation of the heap usage.

*Attribute Type Mul. Kind Note*

maximum Memory Consumption

minimum Memory Consumption

memory Consumption

147 of 325

*Note* Provides a formal worst case heap usage.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

This subsection defines a model to describe the [ExecutionTime](#page-152-0) of a specific [Exe-](#page-68-1)

Chapter [9.5.3](#page-147-3) describes the goals and scope of the [ExecutionTime](#page-152-0) description pro-

Chapter [9.5.4](#page-148-1) lists all the thoughts and observations that lead to the actual model which

This subsection assumes that the reader is familiar with the definition of the following

The [ExecutionTime](#page-152-0) is an ASSERTION: a statement about the duration of the execution of a piece of code in a given situation. The execution time is NOT a REQUIRE-

This section proposes a description of the [ExecutionTime](#page-152-0) of an [ExecutableEn-](#page-68-1)

• a description of the entire context in which the execution time measurement or

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

MENT on the software, on the hardware or on the scheduling policy.

[tity](#page-68-1) of an [Implementation](#page-121-0). Very roughly, this description includes:

• the nominal execution time ("0.000137 s") or a range of times

terminology (please see the AUTOSAR Glossary [\[5\]](#page-10-4) for details):

<span id="page-147-0"></span>**9.5 Execution Time**

is described in chapter [9.5.5.](#page-151-0)

<span id="page-147-2"></span>**9.5.2 Preliminaries**

• task

• thread

• process

<span id="page-147-3"></span>**9.5.3 Scope**

<span id="page-147-5"></span>**9.5.3.2 In Scope**

148 of 325

• executable entity

• (worst case) execution time

• (worst case) response time

analysis has been made

<span id="page-147-4"></span>**9.5.3.1 Assertions Versus Requirements**

[cutableEntity](#page-68-1) of a specific [Implementation](#page-121-0).

<span id="page-147-1"></span>**9.5.1 General**

posed.

• some indication of the quality of this measurement or estimation

ate structure for this information.

<span id="page-148-0"></span>**9.5.3.3 Out of Scope**

of a piece of software.

<span id="page-148-1"></span>**9.5.4 Background**

The goal is to find a good compromise between flexibility and precision. The description must be flexible enough so that the entire range between analytic results ("worst-case execution time") and rough estimates can be described. The description should be precise enough so that it is entirely clear what the relevance or meaning of the stated execution time is. This implies that a large amount of context information needs to be provided. The following sections analyze what this context is and provide an appropri-

It is however not in the scope of this section to specify how the execution time of a runnable entity can be or should be measured or analyzed. We will not discuss what tools or techniques can be used to find the execution time or worst-case execution time

It also is not in the scope of this section to define how information about execution times is used when integrating various software onto one ECU. Similarly this section does not deal with the response time of the system to certain events. The response time does not only depend on the execution times of the involved software but also on

The focus also is on the description of the execution time of assembly instructions (typically generated out of compiled C or C++ code). The execution time of e.g. Java

This section provides some background to the proposed solution. Readers who want to skip to the result should go to chapter [9.5.5.](#page-151-0) The execution time can be described for a specific sequence of assembly instructions. It does not make sense to describe the execution time of a runnable provided as source-code unless a precise compiler (and compiler options) are also provided so that a unique set of assembly instructions can be generated out of the source-code. In addition, the execution time of such a

the infrastructure overhead and on the scheduling policies which are used.

4. execution time of external pieces of code called from the software

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

These dependencies are discussed in detail in the following sections.

byte-code on a virtual machine has not been explicitly considered.

sequence of assembly instructions depends on:

1. the hardware-platform

3. the logical (software) context

2. the hardware state

149 of 325

<span id="page-149-0"></span>**9.5.4.1 Dependency of the Execution Time on Hardware**

**–** the internal Processor frequency ("100 MHz")

• Aspects of the periphery that need to be described include:

**–** configuration of CPU (e.g. power-mode)

**–** kind of processor (e.g. "PPC603")

**–** MMU (memory management unit)

**–** memory (kind of RAM, RAM speed)

might have very different execution times

ory might also influence the execution time

<span id="page-149-1"></span>**9.5.4.2 Dependency on Hardware State**

need to be read from external RAM

**–** amount of processor cache

**–** external bus-speed

**–** external cache

the execution time of software.

For example:

state are:

150 of 325

peripheral hardware:

ing:

The execution time depends both on the CPU-hardware and on certain parts of the

**–** configuration of the MMU (data-cache, code-cache, write-back,...)

In addition, when other devices (I/O) are eventually accessed *as memory* by the I/O Hardware Abstraction, the speed of those devices potentially has a large influence on

On top of this, the ECU might provide several ways to store the code and data that needs to be executed. This might also have a large influence on the execution time.

• execution of assembly instructions stored in RAM versus execution out of ROM

• when caching is present, the relative physical location of data accessed in mem-

In addition to the static configuration of the hardware and location of the code and data on this hardware, the dynamically changing state of the hardware might have a large influence on the execution time of a piece of code : some examples of this hardware

• which parts of the code are available in the execution cache and what parts will

• what part of the data is stored in data cache versus must be fetched from RAM

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

• The execution time depends on a complete description of the processor, includ-

• potentially, the state of the processor pipeline

will not provide explicit attributes for this purpose.

1. the input parameters with which the runnable is called

<span id="page-150-0"></span>**9.5.4.3 Dependency on Logical Context**

This logical context includes:

subset of logical contexts.

<span id="page-150-1"></span>**9.5.4.4 Dependency on External Code**

can be given an execution time

library might have an influence.

description would include:

151 of 325

take one of the following approaches:

Although this influence is not relevant on simple or deterministic processors (without cache), the influence of the cache state on modern processors can be enormous (an order of magnitude difference is not impossible). Despite the potential importance of this initial hardware-state when caching is present, it is almost impossible and definitely impractical to describe this hardware state. Therefore it is important and clear that we

2. also the logical "state" of the component to which the runnable belongs (or more

While a description of the input-parameters is relatively straight-forward to specify, it might be very hard to describe the entire logical state that the software depends on.

In addition, in certain cases, one wants to provide a specific (e.g. measured or simulated) execution time for a very specific logical context; whereas in other cases, one wants to describe a *worst-case execution time* over all valid logical contexts or over a

Things get very complex when the piece of code whose execution time is described makes calls into ("jumps into") external libraries. To deal with this problem, we could

1. Do not support this case at all: only code that does not rely on external libraries

2. Support a description of the execution time for a very specific version (again at object-code level) of the libraries. The exact versions of external libraries used would be described together with the execution time. In addition, the relative location in memory of the runnable and the library, the HW-state with respect to the library (e.g. whether this code is in cache or not) and the logical state of the

3. Conceptually, it might be possible to support a description of the software which explicitly describes the dependency on the execution times of the library. This

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

(a) the execution time of the code provided by the software itself

precisely: the contents of all the memory that is used by the runnable)

(b) a specification of which external library-calls are made (with what parame-

Option 3 is deemed unrealistic and impractical and is not supported. Option 2 however is important as many software might depend on very simple but very common external libraries (like a math-library that provides floating-point capability in software). Option 2 will therefore be supported for the case that the external library does not have an

Figure [9.5](#page-151-3) shows how the [ExecutionTime](#page-152-0) is part of the overall description of the

**[TPS\_BSWMDT\_04050] [ExecutionTime](#page-152-0)** dTo each [ExecutableEntity](#page-68-1) (of a specific [Implementation](#page-121-0)) an arbitrary number of [ExecutionTime](#page-152-0) descriptions can be related. Thereby this [ExecutionTime](#page-152-0) description may also depend on code or data

> MemorySection + alignment: AlignmentType [0..1] + memClassSymbol: CIdentifier [0..1] + option: Identifier [0..\*] + size: PositiveInteger [0..1] + symbol: Identifier [0..1]

> > Identifiable

+executionTime 0..\*

0..1

+executableEntity

+includedLibrary 0..\*

**Figure 9.5: Detailed relations of an [ExecutionTime](#page-152-0) description**

It is expected that many [ExecutableEntity](#page-68-1)-s will not have an associated [Execu](#page-152-0)[tionTime](#page-152-0) description. For [ExecutableEntity](#page-68-1)-s that do have [ExecutionTime](#page-152-0)

— AUTOSAR CONFIDENTIAL —

Identifiable DependencyOnArtifact

+runsInsideExclusiveArea 0..\*

> +exclusiveArea 0..1

Identifiable

1

Identifiable ExecutionTime

+softwareMemorySection

+hwElement 0..1

+softwareContext

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

1

+memorySectionLocation \*

+hardwareConfiguration 1

ters, how often, in what order, ...)

<span id="page-151-0"></span>**9.5.5 Description-Model for the Execution Time**

variant of the [Implementation](#page-121-0). c*[\(RS\\_BSWMD\\_00016\)](#page-16-4)*

«atpVariation,atpSplitable» +memorySection 0..\*

ExecutableEntity + minimumStartInterval: TimeValue + reentrancyLevel: ReentrancyLevelEnum [0..1]

«atpVariation,atpSplitable»

+executableEntity 0..\*

Identifiable

ExclusiveArea

0..\*

0..\*

Identifiable ResourceConsumption

1 +resourceConsumption

ARElement Implementation

«atpSplitable»

152 of 325

«atpVariation»

«atpVariation»

«atpVariation» +requiredGeneratorTool

+canEnterExclusiveArea

<span id="page-151-3"></span>+generatedArtifact

+requiredArtifact 0..\*

0..\*

additional logical context which influences its execution time.

<span id="page-151-1"></span>**9.5.5.1 Detailed Structure of an Execution-Time Description**

<span id="page-151-2"></span>[Implementation](#page-121-0) and how it relates to various other model elements.

AUTOSAR CP Release 4.4.0

HardwareConfiguration + additionalInformation: String + processorMode: String + processorSpeed: String

+providedMemory 1

ARElement HwDescriptionEntity HwElement

MemorySectionLocation

SoftwareContext + input: String + state: String

descriptions, the software-implementor can provide several such descriptions with different scope: For example one per specific ECU on which the [Implementation](#page-121-0) can run and on which the time was measured or estimated. Furthermore, even in a given ECU context it is possible to specify several different types of execution times, as will

If an [ExecutableEntity](#page-68-1) is defined to be running completely in an [ExclusiveArea](#page-80-1) the related [ExecutionTime](#page-152-0) can be considered as a constraint for configuring the data

If an [ExecutableEntity](#page-68-1) is defined to be able to enter an [ExclusiveArea](#page-80-1) the [Exe](#page-152-0)[cutionTime](#page-152-0) can be specified for each area. The time provided is the time consumed AFTER the call to enter the [ExclusiveArea](#page-80-1) and BEFORE the call to leave the [Ex-](#page-80-1)

Figure [9.6](#page-152-1) shows the various sub-classes of [ExecutionTime](#page-152-0). The following paragraphs describe the aspects of this model in more detail. For the definition of class

Identifiable

+ additionalInformation: String

+estimatedExecutionTime 1

+nominalExecutionTime

+maximumExecutionTime

+minimumExecutionTime

1

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

1

1

ExecutionTime

MeasuredExecutionTime RoughEstimateOfExecutionTime

+nominalExecutionTime

1

AnalyzedExecutionTime MultidimensionalTime::MultidimensionalTime SimulatedExecutionTime

**Figure 9.6: Sub-classes of [ExecutionTime](#page-152-0) and their usage of [TimeValue](#page-304-0)**

+ cseCode: CseCodeType + cseCodeFactor: Integer

The following shows the attributes of the [ExecutionTime](#page-152-0) in tabular form:

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime

*Note* Base class for several means how to describe the ExecutionTime of software. The required context

*Subclasses* [AnalyzedExecutionTime,](#page-156-1) [MeasuredExecutionTime,](#page-156-2) [RoughEstimateOfExecutionTime,](#page-158-0) [Simulated](#page-157-0)

5

— AUTOSAR CONFIDENTIAL —

+minimumExecutionTime1 1 +maximumExecutionTime

be explained below.

[clusiveArea](#page-80-1).

consistency mechanism in the RTE.

[TimeValue](#page-304-0) refer to the timing specification ( [\[12\]](#page-10-11)).

+bestCaseExecutionTime

<span id="page-152-1"></span>+worstCaseExecutionTime

*Class ExecutionTime* (abstract)

153 of 325

[ExecutionTime](#page-157-0)

1

<span id="page-152-0"></span>1

information is provided through this class. *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

4

exclusiveArea [ExclusiveArea](#page-80-1) 0..1 ref Reference to the ExclusiveArea this execution time is

executableEntity [ExecutableEntity](#page-68-1) 0..1 ref The executable entity for which this execution time is

hwElement [HwElement](#page-280-0) 0..1 ref The hardware element (e.g. type of ECU) for which the

softwareContext [SoftwareContext](#page-155-4) 1 aggr Provides information on the detailed SoftwareContext

**Table 9.17: ExecutionTime**

<span id="page-153-2"></span>**[TPS\_BSWMDT\_04051] [ExecutionTime](#page-152-0) references an ECU** dThe [Execution-](#page-152-0)[Time](#page-152-0) references an ECU (the concept ECU is defined by the ECU-Resource-Template [\[21\]](#page-11-3)) via the attribute [hwElement](#page-153-4). This reference uniquely describes the hardware for which the [ExecutionTime](#page-152-0) is provided. c*[\(RS\\_BSWMD\\_00016\)](#page-16-4)* This includes: the kind of processor, the type of MMU, the type of caches, type of memory

Note that this reference to an [HwElement](#page-280-0) has a different semantic than the attribute processor in the [Implementation](#page-121-0). The processor defines the family of processors on which the provided implementation may run (it is a requirement on the hardware on which the component may be deployed). The ECU on the other hand (of which the processor only is one part) is a statement on the context of the [ExecutionTime](#page-152-0). Of course, the processor of the ECU should be equal to the processor specified in the [Implementation](#page-121-0). Note that the ECU might include specific hardware that has no influence on the [ExecutionTime](#page-152-0). Despite of this, it seems better to specify a reference to the entire hardware-platform used rather than introduce another hardware sub-system that includes all hardware-elements that influence the [ExecutionTime](#page-152-0) of

<span id="page-153-3"></span>**[TPS\_BSWMDT\_04052] [ExecutionTime](#page-152-0).[hardwareConfiguration](#page-153-5)** dThe ECU described through the [hwElement](#page-153-4) attribute can still run in several HW-modes. For

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

includedLibrary [DependencyOnArtifact](#page-125-0) \* ref If this dependency is specified, the execution

provided for.

described.

<span id="page-153-5"></span><span id="page-153-4"></span>[HardwareConfiguration](#page-154-2) 1 aggr Provides information on the HardwareConfiguration used

<span id="page-153-8"></span><span id="page-153-7"></span>[MemorySectionLocation](#page-154-3) \* aggr Provides information on the MemorySectionLocation

to specify this ExecutionTime.

time of the library code is included in the execution time data for the runnable.

which is involved in the ExecutionTime description.

used to provide the ExecutionTime description.

execution time is specified.

*Class ExecutionTime* (abstract)

hardware Configuration

<span id="page-153-6"></span>memorySection Location

available,...

software.

154 of 325

*Attribute Type Mul. Kind Note*

<span id="page-153-0"></span>**9.5.5.2 ExecutionTime References an "ECU"**

<span id="page-153-1"></span>**9.5.5.3 ExecutionTime Includes a HW-Configuration**

example, many ECUs can run in several "speed"-modes (for example a normal fastmode and a low-power slow mode). The goal of the [HardwareConfiguration](#page-154-2) is to describe this. The attributes [processorSpeed](#page-154-4) and [processorMode](#page-154-5) should describe

Because of the potential dependency on many other HW-Configuration settings (such as caching policy, MMU-settings, ...), a generic attribute [additionalInformation](#page-154-6) is provided. Because the exact structure of the information seems to depend so much

<span id="page-154-6"></span><span id="page-154-2"></span>[String](#page-293-3) 1 attr Specifies additional information on the Hardware

<span id="page-154-5"></span>[String](#page-293-3) 1 attr Specifies the speed the processor is operating.

Configuration.

on the specific case, all attributes are unstructured text. c*[\(RS\\_BSWMD\\_00016\)](#page-16-4)*

*Note* Describes in which mode the hardware is operating while needing this resource consumption.

processorMode [String](#page-293-3) 1 attr Specifies in which mode the processor is operating.

**Table 9.18: HardwareConfiguration**

<span id="page-154-1"></span>**[TPS\_BSWMDT\_04053] [ExecutionTime](#page-152-0).[memorySectionLocation](#page-153-6)** dFor each [memorySection](#page-131-0) of the [Implementation](#page-121-0), the [ExecutionTime](#page-152-0) must specify where this section was located on the physical memory of the ECU. The [memorySection](#page-131-0)s of the software are described in the [resourceConsumption](#page-121-2) of the [Implementation](#page-121-0). The available memory-regions on the hardware are described inside the description of the ECU. The [ExecutionTime](#page-152-0) contains descriptions of the location of the memory sections [MemorySectionLocation](#page-154-3) which link a software memory section to a

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption

<span id="page-154-0"></span>**9.5.5.4 ExecutionTime Includes a MemorySectionLocation**

hardware memory section on the ECU. c*[\(RS\\_BSWMD\\_00016\)](#page-16-4)*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime

*Note* Specifies in which hardware ProvidedMemorySegment the softwareMemorySection is located.

<span id="page-154-3"></span>[HwElement](#page-280-0) 1 ref Reference to the hardware ProvidedMemorySegment.

[MemorySection](#page-136-0) 1 ref Reference to the MemorySection which is mapped on a

**Table 9.19: MemorySectionLocation**

— AUTOSAR CONFIDENTIAL —

certain hardware memory segment.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Attribute Type Mul. Kind Note*

the specific mode of the ECU.

*Class* **HardwareConfiguration**

*Class* **MemorySectionLocation**

*Base ARObject*

provided Memory

software MemorySection

155 of 325

*Base ARObject*

additional Information

<span id="page-154-4"></span>processor Speed

<span id="page-155-0"></span>**9.5.5.5 ExecutionTime Includes a SoftwareContext**

1. the values of the input-parameters to the software

the template supports an arbitrary number of [ExecutionTime](#page-152-0)s.

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Specifies the context of the software for this resource consumption.

*Attribute Type Mul. Kind Note*

<span id="page-155-1"></span>**9.5.5.6 Dependency on External Libraries**

aggregated by the corresponding [Implementation](#page-121-0).

2. the state the logic of the runnable depends on

describing this state. c*[\(RS\\_BSWMD\\_00016\)](#page-16-4)*

two aspects:

state.

*Class* **SoftwareContext**

that specific library version.

156 of 325

*Base ARObject*

<span id="page-155-2"></span>**[TPS\_BSWMDT\_04054] [ExecutionTime](#page-152-0).[softwareContext](#page-153-7)** dThe [Software-](#page-155-4)[Context](#page-155-4) is the logical context for which the [ExecutionTime](#page-152-0) is given. This includes

In the current form, both attributes are of type [String](#page-293-3) and can contain free-form text

For the attribute [input](#page-155-5), it might be appropriate to refine this into a more formal description of the values of the parameters. For the attribute [state](#page-155-6), it is difficult to go beyond an informal text-field, because the state is a private matter of the component and there currently is no explicit mechanism in AUTOSAR to describe the value of this

Further, it is possible to provide several execution times of a runnable entity, for example, in case of different values of the input-parameters. This is one of the reasons why

<span id="page-155-5"></span>input [String](#page-293-3) 1 attr Specifies the input vector which is used to provide the

<span id="page-155-6"></span>state [String](#page-293-3) 1 attr Specifies the state the software is in when the Execution

<span id="page-155-4"></span>**Table 9.20: SoftwareContext**

<span id="page-155-3"></span>**[TPS\_BSWMDT\_04055] [ExecutionTime](#page-152-0).[includedLibrary](#page-153-8)** dThe [Execution-](#page-152-0)[Time](#page-152-0) measurements can depend on the precise version of external libraries (such as a math-emulation library) that have been used. This information can be included by adding a reference to an object of type [DependencyOnArtifact](#page-125-0) which must be

If such a reference is specified, the [ExecutionTime](#page-152-0) includes the execution time of

In case the [Implementation](#page-121-0) aggregates attributes of type [DependencyOnArti](#page-125-0)[fact](#page-125-0), to which the [ExecutionTime](#page-152-0) does not refer, it means that the execution time

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ExecutionTime.

Time is provided.

minimum amount of time the related executable entity

maximum amount of time the related executable entity

of the library code is NOT included in the execution time of the [ExecutableEntity](#page-68-1).

The [AnalyzedExecutionTime](#page-156-1) means that an "analytic" method was used to find guaranteed boundaries. These boundaries have a lower-limit (best case) and an

Considering the cache processor ECU, an execution time could be computed, and it depends on cache level. A [bestCaseExecutionTime](#page-156-3) and a [bestCaseExecu-](#page-156-3)

*Note* AnalyzedExecutionTime provides an analytic method for specifying the best and worst case execution

**Table 9.21: AnalyzedExecutionTime**

<span id="page-156-4"></span>**[constr\_4031] Analyzed execution time** d The attribute values of [AnalyzedExecu-](#page-156-1)

The [MeasuredExecutionTime](#page-156-2) describes the [ExecutableEntity](#page-68-1) runtime on an

<span id="page-156-2"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime *Note* Specifies the ExecutionTime which has been gathered using measurement means. *Base ARObject*, *[ExecutionTime](#page-152-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

<span id="page-156-3"></span>MultidimensionalTime 1 aggr The best case execution time (BCET) defines the

MultidimensionalTime 1 aggr The worst case execution time (WCET) defines the

requires for its execution.

requires for its execution.

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime

*Base ARObject*, *[ExecutionTime](#page-152-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

[bestCaseExecutionTime](#page-156-3) <= [bestCaseExecutionTime](#page-156-3) c*()*

*Attribute Type Mul. Kind Note*

c*[\(RS\\_BSWMD\\_00016\)](#page-16-4)*

upper-limit (worst case).

[tionTime](#page-156-3) have to be filled.

bestCase ExecutionTime

worstCase ExecutionTime

ECU.

157 of 325

[tionTime](#page-156-1) must fulfill:

**9.5.5.7.2 MeasuredExecutionTime**

*Class* **MeasuredExecutionTime**

*Attribute Type Mul. Kind Note*

*Class* **AnalyzedExecutionTime**

<span id="page-156-1"></span>time.

<span id="page-156-0"></span>**9.5.5.7 Several Qualities of Execution Times**

**9.5.5.7.1 AnalyzedExecutionTime**

4

<span id="page-157-3"></span>MultidimensionalTime 1 aggr The maximum measured execution time.

<span id="page-157-1"></span>MultidimensionalTime 1 aggr The minimum measured execution time.

<span id="page-157-2"></span>MultidimensionalTime 1 aggr The nominal measured execution time.

**Table 9.22: MeasuredExecutionTime**

<span id="page-157-7"></span>**[constr\_4032] Measured execution time** d The attribute values of [MeasuredExecu-](#page-156-2)

[minimumExecutionTime](#page-157-1) <= [nominalExecutionTime](#page-157-2) <= [maximumExecution-](#page-157-3)

A [SimulatedExecutionTime](#page-157-0) describes the time information which are coming from

• [ExecutableEntity](#page-68-1) model on specific hardware with time weighting to simulate

<span id="page-157-6"></span><span id="page-157-0"></span>MultidimensionalTime 1 aggr The maximum simulated execution time.

<span id="page-157-4"></span>MultidimensionalTime 1 aggr The minimum simulated execution time.

<span id="page-157-5"></span>MultidimensionalTime 1 aggr The nominal simulated execution time.

**Table 9.23: SimulatedExecutionTime**

<span id="page-157-8"></span>**[constr\_4033] Simulated execution time** d The attribute values of [SimulatedExe-](#page-157-0)

[minimumExecutionTime](#page-157-4) <= [nominalExecutionTime](#page-157-5) <= [maximumExecution-](#page-157-6)

A [RoughEstimateOfExecutionTime](#page-158-0) describes the time information which are

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **MeasuredExecutionTime**

**9.5.5.7.3 SimulatedExecutionTime**

processor time behavior

*Class* **SimulatedExecutionTime**

a simulation. Simulation could be based on:

• [ExecutableEntity](#page-68-1) model before generation code

*Attribute Type Mul. Kind Note*

**9.5.5.7.4 RoughEstimateOfExecutionTime**

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime *Note* Specifies the ExecutionTime which has been gathered using simulation means. *Base ARObject*, *[ExecutionTime](#page-152-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

maximum ExecutionTime

minimum ExecutionTime

nominal ExecutionTime

[Time](#page-157-3) c*()*

maximum ExecutionTime

minimum ExecutionTime

nominal ExecutionTime

[Time](#page-157-6) c*()*

158 of 325

[cutionTime](#page-157-0) must fulfill:

based on some estimation.

[tionTime](#page-156-2) must fulfill:

*Class* **RoughEstimateOfExecutionTime**

additional Information

estimated ExecutionTime

159 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::ExecutionTime

MultidimensionalTime 1 aggr The estimated execution time.

**Table 9.24: RoughEstimateOfExecutionTime**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[String](#page-293-3) 1 attr Provides description on the rough estimate of the

<span id="page-158-0"></span>ExecutionTime.

*Note* Provides a description of a rough estimate on the ExecutionTime.

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[ExecutionTime](#page-152-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

<span id="page-159-0"></span>**10 Measurement and Calibration Support**

AUTOSAR allows to declare data for measurement and calibration (MC-data) in the description of software components as a well as for basic software. Software components can declare MC-data which are handled locally, as well as MC-data for which the location and access (during normal execution) is implemented by the RTE, for example data elements in ports, data shared between instances or data requiring software emulation support. BSW modules usually have only local data, but for software emulation support they also may declare calibration data that are handled by the RTE (see also

For the final configuration of the measurement and calibration tools another represen-

For a given RTE generator and ECU configuration, the data description part of the A2L-file could in principle be generated out of the "upstream" AUTOSAR descriptions of all involved components and modules (with additional address information from the linker). However, instead of this it has been decided for the AUTOSAR methodology to provide an additional intermediate ARXML work product, the so-called MC Support Data which is produced rather late in the ECU configuration process, out of which (with additional address information from the linker) the final A2L-file can be generated. The

• For the MC data coded by the RTE generator, the actual C-symbols - which are needed to find the memory addresses - depend on the RTE implementation and

• The names used for the data in the BSWM- and SWC-descriptions are not necessarily unique, due to the distributed development in AUTOSAR. In order to define unique names for display in the MC system (and also for other use cases) a so-called ECU Flat Map is provided (see [\[4\]](#page-10-3) [TR\_METH\_03008] and [TR\_METH\_02003] for the method and [\[7\]](#page-10-6) for the meta-model). These names

• The definition of data attributes - namely [SwDataDefProps](#page-295-0) - is subject to additions or redefinitions in several artifacts which could be produced in different process steps (for more on this see [\[6\]](#page-10-5)). In many cases this finally has to be evaluated by the RTE generator, therefore it is convenient, that the RTE generator also puts these final decisions on the [SwDataDefProps](#page-295-0) into a generated set of

• Information on the so-called calibration method has to be provided which is cur-

• By making use of a dedicated support format, an external tool is less dependent

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

rently only available in the ECU configuration of the RTE.

on the overall AUTOSAR meta-model.

shall be made available to the MC tools through the MC-support-data.

tation is needed (so-called "A2L"-file) which is not part of AUTOSAR (see [\[22\]](#page-11-4)).

<span id="page-159-1"></span>**10.1 Overview on McSupportData**

chapter [6.10](#page-100-0) for the various data roles).

reasons for this approach are:

MC support data.

160 of 325

are not available in the "upstream" descriptions.

• By making use of a dedicated support format, it is possible to restrict the information given to the operator of the final A2L generation to what is actually required

It has further been decided, that the MC support format (i.e. its part of the meta-model) reuses already existing concepts of the meta-model like categories and [SwDataDef-](#page-295-0)[Props](#page-295-0), because these concepts are close to the "upstream" descriptions and to "A2L"

The resulting model is shown in an overview in figure [10.1,](#page-161-0) which illustrates also the placement in the context of an ECU configuration. As the figure shows, the root element of the MC support [McSupportData](#page-162-2) is aggregated as splitable in an [Implemen](#page-121-0)[tation](#page-121-0). This means, that one such element describes the calibration support for all data located in this implementation which could be a BSW module/cluster/library or an SWC as well. The splitable-stereotype allows, that the data can be defined as a separate artifact and at another point in time, than the [Implementation](#page-121-0) itself. Especially, the support data for all calibration data located in the RTE shall be generated as

In addition to the support for external MCD-tools, the MC-support-data produced by the RTE generator also can contain information which is needed to support the software emulation of calibration data inside the ECU. This is explained in more detail in

Furthermore, the MC-support-data produced by the RTE generator or a proprietary tool can contain information which is needed to support rapid prototyping. This is explained

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

in this step.

part of the RTE's own [BswImplementation](#page-114-0).

concepts as well.

chapter [10.3.](#page-168-0)

in chapter [10.6.](#page-180-0)

161 of 325

 -

ARElement

0..1

--- 

-

McSupportData

 -

«atpVariation» SwDataDefProps + additionalNativeTypeQualifier: NativeDeclarationString [0..1]

+resultingProperties 0..1

«atpVariation»

+ displayFormat: DisplayFormatString [0..1] + displayPresentation: DisplayPresentationEnum [0..1]

+ swValueBlockSize: Numerical [0..1] + swValueBlockSizeMult: Numerical [0..\*] {ordered}

+ swCalibrationAccess: SwCalibrationAccessEnum [0..1] + swImplPolicy: SwImplPolicyEnum [0..1] + swIntendedResolution: Numerical [0..1] + swInterpolationMethod: Identifier [0..1] + swIsVirtual: Boolean [0..1] «atpVariation»

+ stepSize: Float [0..1] + swAlignment: AlignmentType [0..1]

two cases:

162 of 325

McSwEmulationMethodSupport + category: Identifier + shortLabel: Identifier

+emulationSupport 0..\*

«atpVariation»

Identifiable

+mcVariableInstance 0..\*

«atpVariation,atpSplitable»

--- 

-

 -

+flatMapEntry 0..1

0..\*

+mcDataAssignment

RptSwPrototypingAccess

+ rptWriteAccess: RptAccessEnum A

«enumeration» SwCalibrationAccessEnum

«enumeration» RptEnablerImplTypeEnum

 readOnly notAccessible readWrite

 none rptEnablerRam rptEnablerRom rptEnablerRamAndRom

+ rptHookAccess: RptAccessEnum + rptReadAccess: RptAccessEnum

+resultingRptSwPrototypingAccess

+mcDataInstance

«enumeration» RptAccessEnum

«enumeration» RptPreparationEnum

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

 none protected enabled

0..1

0..\*

 none rptLevel1 rptLevel2 rptLevel3

<span id="page-161-0"></span>**Figure 10.1: Calibration Support Data attached to Implementation**

In general, MC support data must be generated for all data with measurement or calibration access in modules or components. For the methodology, we have to distinguish

• MC support data is generated by the RTE generator for those data, which are allocated also by the RTE (resp. the BSW Scheduler). For BSW modules, this means that those data need to be declared as [BswInternalBehav](#page-64-0)[ior](#page-64-0).perInstanceMemory. This is mandatory if calibration data need emulation

— AUTOSAR CONFIDENTIAL —

ARElement

 -

+ecucValue 1..\*

--- 

-

«atpVariation»

SwSystemconstantValueSet

McDataInstance + arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

«atpVariation,atpSplitable» +mcParameterInstance 0..\*

+subElement 0..\* {ordered}

ARElement

--- 

+measurableSystemConstantValues 0..\*

-

EcucModuleConfigurationValues

Implementation

«atpSplitable» +mcSupport 0..1

BswImplementation

+moduleDescription

AUTOSAR CP Release 4.4.0

EcucValueCollection

+ecuExtract 1

+rootSoftwareComposition 0..1

Identifiable

ARElement AtpBlueprint AtpBlueprintable FlatMap

AtpPrototype Identifiable

ARElement

ARElement AtpStructureElement System

RootSwCompositionPrototype

«atpSplitable» +flatMap 0..1

«atpVariation,atpSplitable»

FlatInstanceDescriptor + role: Identifier [0..1]

«atpVariation,atpSplitable» +instance 1..\*

RoleBasedMcDataAssignment + role: Identifier [0..1]

support - note that for measurement data within basic software there is no use

• MC support data are generated by any other tool if the data are allocated by the module or component itself, i.e. for [InternalBehavior](#page-63-0).[staticMemory](#page-63-1) and

case requiring BSW data allocation by the RTE resp. the BSW Scheduler.

<span id="page-162-0"></span>**[TPS\_BSWMDT\_04056] Multiplicity of [McSupportData](#page-162-2)** dThus in an ECU there will be at most one (generated) instance of [McSupportData](#page-162-2) for each [Implementation](#page-121-0)

*Note* Root element for all measurement and calibration support data related to one Implementation artifact on

[McDataInstance](#page-165-0) \* aggr A data instance to be used for calibration.

[McDataInstance](#page-165-0) \* aggr A data instance to be used for measurement.

rptSupportData [RptSupportData](#page-186-2) 0..1 aggr The rapid prototyping support data belonging to this

**Table 10.1: McSupportData**

<span id="page-162-1"></span>**[TPS\_BSWMDT\_04057] Self-contained MC support artifact** dIt is important to understand, that the M1 model of an [McSupportData](#page-162-2) element shall be a self-contained tree of XML elements witch can be given to an external tool without needing all the "upstream" descriptions. This rule cannot be expressed by the meta-model, it is part of the methodology. This means that all XML elements which are taken over from SWC and BSWM descriptions without change (e.g. data types) still have to be copied into an own artifact. Especially, the links to input variables of axis definitions must be modified

— AUTOSAR CONFIDENTIAL —

as to point to the corresponding elements within the [McSupportData](#page-162-2).

separate one for each module or component, which owns private MC data.

<span id="page-162-2"></span>an ECU. There shall be one such element related to the RTE implementation (if it owns MC data) and a

\* aggr Describes the calibration method used by the RTE. This

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

\* ref Sets of system constant values to be transferred to the

"swCalibrationAccess" = readonly.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=rptSupportData

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** vh.latestBindingTime=preCompileTime

software emulation in the ECU. **Stereotypes:** atpVariation

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

specified with

information is not needed for A2L generation, but to setup

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

MCD system, because the system constants have been

Implementation model, this description will be added later

implementation. The aggregtion is «atpSplitable» because in case of an already exisiting BSW

in the process, namely at code generation time.

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

[InternalBehavior](#page-63-0).[constantMemory](#page-63-2)

*Attribute Type Mul. Kind Note*

[McSwEmulationMethod](#page-169-0)

SwSystemconstant

<span id="page-162-6"></span><span id="page-162-3"></span>ValueSet

instance: c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

[Support](#page-169-0)

*Class* **McSupportData**

*Base ARObject*

<span id="page-162-7"></span>emulation Support

<span id="page-162-4"></span>mcParameter Instance

<span id="page-162-5"></span>mcVariable Instance

measurable System ConstantValues

163 of 325

• The association to [FlatMap](#page-279-0) shall be handled in a way that it points to the actual ECU Flat Map, in order to provide a backward link to the actual sources of the

• In order to support software emulation of calibration data, a special reference to the description of the actual data in memory is needed (see [10.3\)](#page-168-0). However, this

• As indicated in figure [10.1,](#page-161-0) the elements under [McSupportData](#page-162-2) can still contain compile-time variation points. These need to be resolved in sync with the variants selected before compilation of the software, so that the generated A2L content corresponds to the actual code. Therefore, as long as the variants are not resolved, the variation points in the MC support artifact will depend on the system

• In order to support the functional modeling of measurement and calibration data, additional artifacts (based on meta-class [McFunction](#page-173-0)) are (optionally) needed

• In order to support particular rapid prototyping solutions, references to the description of communication behavior of the involved software components are

<span id="page-163-0"></span>**[TPS\_BSWMDT\_04058] [McSupportData](#page-162-2).[measurableSystemConstantValues](#page-162-3)** dIn addition to variables and parameters, also names and values of system constants may need to be transferred to an MCD tool in order to be displayed. These are modeled by the role [McSupportData](#page-162-2).[measurableSystemConstantValues](#page-162-3). Note that the values of system constants are also possibly subject to compile-time variation (not

The final A2L-generation is not part of AUTOSAR, but in order to get the complete picture, it should be mentioned, that in addition to the MC support data some further

• Output from the linker to find the actual memory addresses, as the MC support data will only contain the C-symbols. In addition, the actual (physical) memory segments must be found from the linker output in cases where the address is not global. Note that the abstract sections defined by [MemorySection](#page-136-0) do not

• Driver specific access information (so called IF-DATA sections) needed by the MC system as part of the A2L-file. These are described in a special non-AUTOSAR data format and shall be generated by the driver modules, e.g. XCP.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

There are several exceptions from this rule:

data for documentation purposes.

is not relevant for A2L generation.

constants needed to resolve these variants.

as input to the A2L generator, see [10.4.](#page-172-0)

required, see chapter [10.6.](#page-180-0)

visible in the figure). c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

For details on variant handling refer to [\[1\]](#page-10-0).

information is required (see also [\[4\]](#page-10-3)) :

deliver this information.

164 of 325

c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

• Via the AUTOSAR meta-class [AliasNameSet](#page-267-0) (see [\[7\]](#page-10-6)) one can provide alternative names as identifiers for the A2L data which could be used by the A2L generator to supersede names given by the MC support data. One possible use case is to resolve name conflicts of system constants which may happen if [SwSys](#page-299-2)[temconst](#page-299-2) names are to be copied to the A2L file out of different [ARPackage](#page-266-1)s

(this kind of name conflict cannot be resolved by a [FlatMap](#page-279-0)).

types are converted into A2L which are coded as C-enums.[1](#page-164-1)

<span id="page-164-0"></span>**10.2 Attributes for McSupportData**

[ties](#page-166-0).additionalNativeTypeQualifier.

tools.

165 of 325

• Administrative data for the A2L-File which are nor delivered by AUTOSAR.

• It is up to the A2L generator (and possibly project specific configuration) how data

Figure [10.2](#page-165-1) and the following class tables show the attributes which are to be attached to the [McSupportData](#page-162-2) in order to support measurement and calibration by external

<span id="page-164-1"></span><sup>1</sup>This is indicated by the string "enum" as part of the [McDataInstance](#page-165-0).[resultingProper-](#page-166-0)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

McSupportData

McDataInstance

«atpVariation» SwDataDefProps

+resultingProperties 0..1

+ arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

+ additionalNativeTypeQualifier: NativeDeclarationString [0..1] + displayFormat: DisplayFormatString [0..1] + displayPresentation: DisplayPresentationEnum

+ swImplPolicy: SwImplPolicyEnum [0..1] + swIntendedResolution: Numerical [0..1] + swInterpolationMethod: Identifier [0..1] + swIsVirtual: Boolean [0..1] «atpVariation»

+ swValueBlockSize: Numerical [0..1] + swValueBlockSizeMult: Numerical [0..\*]

> <span id="page-165-1"></span>SwBitRepresentation + bitPosition: Integer [0..1] + numberOfBits: Integer [0..1]

**Figure 10.2: Attributes of MC Support Data**

Note that [McSupportData](#page-162-2) is a list of calibration elements (parameters) and measurement elements (variables) in which the component hierarchy has been removed. All elements of the list are described by meta-class [McDataInstance](#page-165-0). This meta-class allows to define arrays and structures, but is does not need a type-prototype-pattern,

<span id="page-165-0"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+swBitRepresentation 0..1

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

SwCalprmAxisSet ARElement

[0..1] + stepSize: Float [0..1] + swAlignment: AlignmentType [0..1] + swCalibrationAccess: SwCalibrationAccessEnum

«atpVariation»

+swHostVariable 0..1

+subElement 0..\* {ordered}

+mcParameterInstance 0..\*

[0..1]

AtpBlueprint AtpBlueprintable BaseType SwBaseType

+baseType 0..1

+swRecordLayout 0..1

because it is not designed for reuse on M1:

*Class* **McDataInstance**

166 of 325

SwRecordLayout

SwVariableRefProxy

--- 

-

 -

{ordered}

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

«atpVariation,atpSplitable»

Identifiable

0..\* +mcVariableInstance

«atpVariation,atpSplitable»

AUTOSAR CP Release 4.4.0

ARElement AtpBlueprint AtpBlueprintable CompuMethod

Identifiable

FlatInstanceDescriptor + role: Identifier [0..1]

ARElement

ARElement AtpBlueprint AtpBlueprintable DataConstr

Unit + factorSiToUnit: Float [0..1] + offsetSiToUnit: Float [0..1]

+unit 0..1

«enumeration» SwCalibrationAccessEnum

 readOnly notAccessible readWrite

+dataConstr 0..1

+compuMethod

+flatMapEntry 0..1

0..1

+unit 0..1

+swCalprmAxisSet

0..1

an array of data. The attribute determines the size of the

Map. This allows to trace back to the original specification of the generated data instance. This link shall be added by the RTE generator mainly for documentation purposes.

• The McDataInstance may represent an array or struct in which only the subElements correspond

• The McDataInstance may represent a task local buffer for rapid prototyping access which is different from the "main instance" used for

description of calibration data structures published by the RTE generator. This is used to support emulation methods inside the ECU, it is not required for A2L

This supports the indication of related McDataElement implementing the of "RP global buffer", "RP global measurement buffer", "RP enabler flag".

decisions taken by the RTE generator for the actually implemented data instance. Only those properties are relevant here, which are needed for the measurement

array in terms of number of elements.

DISPLAY\_IDENTIFIER attribute.

The reference is optional because

to FlatMap entries.

measurement access.

0..1 aggr Reference to the corresponding data instance in the

generation.

this data instance.

Use Case: Rapid Prototyping

\* aggr An assignment between McDataInstances.

and calibration system.

0..1 aggr Describes the implemented accessibility of data and modes by the rapid prototyping tooling.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[McDataAccessDetails](#page-183-1) 0..1 aggr Refers to "upstream" information on how the RTE uses

<span id="page-166-0"></span>[SwDataDefProps](#page-295-0) 0..1 aggr These are the generated properties resulting from

5

— AUTOSAR CONFIDENTIAL —

4

• Its shortName is copied from the ECU Flat map (if applicable) and will be used as identifier and

• The symbol is the one used in the programming language. It will be used to find out the actual memory address by the final generation tool with the help of linker generated information. It is assumed that in the M1 model this part and all the aggregated and referred elements (with the exception of the Flat Map and the references from ImplementationElementInParameterInstanceRef and McAccessDetails) are completely generated from "upstream" information. This means, that even if an element like e.g. a CompuMethod is only used via reference here, it will be copied into the M1 artifact

• The category is copied from the corresponding data type (ApplicationDataType if defined,

*Note* Describes the specific properties of one data instance in order to support measurement and/or

otherwise ImplementationDataType) as far as applicable.

which holds the complete McSupportData for a given Implementation.

arraySize PositiveInteger 0..1 attr The existence of this attribute turns the data instance into

displayIdentifier McdIdentifier 0..1 attr An optional attribute to be used to set the ASAM ASAP2

flatMapEntry [FlatInstanceDescriptor](#page-278-0) 0..1 ref Reference to the corresponding entry in the ECU Flat

*Class* **McDataInstance**

<span id="page-166-1"></span>instanceIn Memory

<span id="page-166-2"></span>mcDataAccess Details

mcData Assignment

resulting Properties

resultingRptSw Prototyping Access

167 of 325

calibration of this data instance. The most important attributes are:

for display by the MC system.

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

> [ImplementationElement](#page-171-0) [InParameterInstance](#page-171-0)

[RoleBasedMcData](#page-184-2) [Assignment](#page-184-2)

[RptSwPrototyping](#page-186-3)

[Access](#page-186-3)

[Ref](#page-171-0)

on the role of this data instance, for example in the

"struct" which is given by the source element. This information will be used by the final generator to set up

**Tags:** vh.latestBindingTime=preCompileTime

prototyping at data accesses for a hook based bypassing.

during final generation of the MC configuration data (e.g. "A2L" file) . It shall be the name of the element in the programming language such that it can be identified in

In case the McDataInstance is part of composite data in the programming language, the symbol String may include parts denoting the element context, unless the context is given by the symbol attribute of an enclosing McDataInstance. This means in particular for the C language that the "." character shall be used as a separator between the name of a "struct" variable the

The symbol can differ from the shortName in case of

It is an optional attribute since it may be missing in case the instance represents an element (e.g. a single array element) which has no name in the linker map.

context of rapid prototyping.

the correct addressing scheme. **Stereotypes:** atpVariation

linker generated information.

name of one of its elements.

generated C data declarations.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=symbol

<span id="page-167-2"></span>[McDataInstance](#page-165-0) \* aggr This relation indicates, that the target element is part of a

4

<span id="page-167-4"></span>role Identifier 0..1 attr An optional attribute to be used for additional information

rptImplPolicy [RptImplPolicy](#page-189-0) 0..1 aggr Describes the implemented code preparation for rapid

<span id="page-167-3"></span>symbol SymbolString 0..1 attr This String is used to determine the memory address

**Table 10.2: McDataInstance**

An [McDataInstance](#page-165-0) may represent the root of a nested composite of arrays and/or structs. This is modeled by adding appropriate [subElement](#page-167-2)s. In this case, the attribute [McDataInstance](#page-165-0).[symbol](#page-167-3) shall be set only for those elements which actually are visible in the linker map. This should be always the case for the the root element of

**[constr\_4062] Mandatory symbol for [McDataInstance](#page-165-0) root** d [McDataInstance](#page-165-0)s directly aggregated in [McSupportData](#page-162-2) must have a valid [McDataInstance](#page-165-0).[symbol](#page-167-3).

<span id="page-167-0"></span>**[TPS\_BSWMDT\_04059] Granularity of [McDataInstance](#page-165-0).[subElement](#page-167-2)s** dNote that it is possible to e.g. define single array elements or struct elements as to be measured or calibrated (the referencing mechanism used in the [FlatInstanceDescriptor](#page-278-0) is capable of stating array indexes). In this case one needs to define one [McDataIn](#page-165-0)[stance](#page-165-0) representing the globally visible C-array or -struct (and stating its symbol) and appropriate [subElement](#page-167-2)s for the nested elements to be measured and link these el-

<span id="page-167-5"></span>such a composite (otherwise its address cannot be assigned via the linker map):

ements to the individual [FlatInstanceDescriptor](#page-278-0)s. c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

<span id="page-167-1"></span>**[TPS\_BSWMDT\_04060] [McDataInstance](#page-165-0).[resultingProperties](#page-166-0)** dThe figure also shows the meta-classes of the typical elements which might be attached to an

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **McDataInstance**

subElement (ordered)

c*()*

168 of 325

[McDataInstance](#page-165-0) via its [SwDataDefProps](#page-295-0). These elements (and their further detailing, which is not shown here) are used in the same way as in the SWCT (see [\[6\]](#page-10-5)) though, as already mentioned, it is expected that the support data will contain copies of the elements found in the SWC- and BSWM-descriptions which refer to each other

<span id="page-168-1"></span>**[TPS\_BSWMDT\_04114] Using the hierarchical structuring of [McDataIn](#page-165-0)[stance](#page-165-0).[subElement](#page-167-2)s** dThe structure of the [subElement](#page-167-2)s shall follow the structure of the corresponding [ApplicationDataType](#page-268-1) respectively [Implementation-](#page-282-0)[DataType](#page-282-0). The value of the symbol attribute of the [subElement](#page-167-2)s shall exist and it shall reflect the symbol of the [subElement](#page-167-2) only (as opposed to reflecting the full

<span id="page-168-2"></span>**[TPS\_BSWMDT\_04115] Use of indexing for array element of [subElement](#page-167-2)s** d[Mc-](#page-165-0)[DataInstance](#page-165-0)s have to be created for those array elements that are accessed by MCD in separate and these have to be put as [subElement](#page-167-2)s under an [McDataIn](#page-165-0)[stance](#page-165-0) representing the whole array. The symbol of the [subElement](#page-167-2) shall contain

The RTE generator provides several methods to allocate calibration data in a way, that they can be emulated by software on the ECU during an online calibration procedure, see [\[13\]](#page-10-12) for a more detailed description. If such an emulation is configured, the calibration data changed during online calibration are "emulated" by e.g. a Complex Driver, but the access to these data by the functional software is still handled by the RTE. In order to generate or configure the emulation code of e.g. the Complex Driver, the RTE generator has to publish a detailed description of the data structure of the calibration data and supporting elements which directly correspond to its C-code. This information is created by the RTE generator as part the [BswInternalBehavior](#page-64-0) of its own

BSWMD, namely by defining local data descriptions as had been shown earlier.

the BSWMD of the using module, see figure [6.15.](#page-101-1))

tures (see [\[13\]](#page-10-12) for details).

class tables.

169 of 325

(Note: These local data descriptions should not be mixed up with the input defining the calibration data from the perspective of the module or component using the data. These are for example given as [BswInternalBehavior](#page-64-0).perInstanceMemory in

The generated data descriptions of the RTE are an M1 model of [DataPrototype](#page-274-1)s based on [ImplementationDataType](#page-282-0)s using the "normal" meta-model elements. But in addition the RTE generator has to provide an information on the so-called calibration method which it actually uses and how this relates to the generated data struc-

This is expressed by the meta-class [McSwEmulationMethodSupport](#page-169-0) which for convenience is attached to the [McSupportData](#page-162-2) as shown in figure [10.3](#page-169-1) and the next two

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

combined symbol starting from the root element). c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

<span id="page-168-0"></span>**10.3 Support for Software Emulation of Calibration Data**

the array index in the C-notation, e.g [4]. c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

in a self-contained manner. c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

--- 

-

McSupportData

Implementation

«atpSplitable» +mcSupport 0..1

ARElement

McSwEmulationMethodSupport

«atpVariation»

McParameterElementGroup + shortLabel: Identifier

+elementGroup 0..\*

generator and can be used e.g. to generate the corresponding emulation method in a Complex Driver. According to the actual method given by the category attribute, not all attributes are always needed:

Note: For single/double pointered method the group locations are implicitly accessed via the reference table and their location can be found from the initial values in the M1 model of the respective pointers. Therefore, the description of elementGroups is not needed in these cases. Likewise, for double pointered method the reference table description can be accessed via the M1 model under baseReference.

method.

method.

correspond to the symbols of the ECU configuration parameter for the calibration method of the RTE, and can

actual RTE code. Depending on the category, this information maybe required to set up the emulation code.

include vendor specific methods. **Tags:** xml.sequenceOffset=-90

\* aggr Denotes the grouping of calibration parameters in the

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Figure 10.3: Describing the Software Emulation Method for Calibration Data**

*Note* This denotes the method used by the RTE to handle the calibration data. It is published by the RTE

category Identifier 1 attr Identifies the actual method. The possible names shall

<span id="page-169-2"></span>baseReference [VariableDataPrototype](#page-102-0) 0..1 ref Refers to the base pointer in case of the double-pointered

<span id="page-169-3"></span>referenceTable [VariableDataPrototype](#page-102-0) 0..1 ref Refers to the pointer table in case of the single-pointered

5

— AUTOSAR CONFIDENTIAL —

• double pointered method: only baseReference is mandatory • single pointered method: only referenceTable is mandatory • initRam method: only elementGroup(s) are mandatory

+ category: Identifier + shortLabel: Identifier

+emulationSupport 0..\*

AutosarDataPrototype VariableDataPrototype

+staticMemory 0..\*

AtpStructureElement

«atpVariation,atpSplitable»

InternalBehavior

 -

--- 

+constantMemory 0..\*

*Base ARObject*

170 of 325

<span id="page-169-4"></span>elementGroup [McParameterElement](#page-170-2) [Group](#page-170-2)

«atpVariation,atpSplitable»

-

<span id="page-169-1"></span>AutosarDataPrototype ParameterDataPrototype

*Attribute Type Mul. Kind Note*

*Class* **McSwEmulationMethodSupport**

<span id="page-169-0"></span>+romLocation 1

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

+ramLocation 1

+baseReference 0..1

+referenceTable 0..1

AUTOSAR CP Release 4.4.0

RteCalibrationSupport: EcucEnumerationParamDef defaultValue = NONE

 -

Provides the possible names for the category. This could include vendor specific methods.

**Tags:** xml.sequenceOffset=-100

used for the init-RAM method.

**Tags:** xml.sequenceOffset=-100

1 ref Refers to the ROM location of this parameter group. To be used for the init-RAM method.

4

<span id="page-170-2"></span>**Table 10.3: McSwEmulationMethodSupport**

ramLocation [VariableDataPrototype](#page-102-0) 1 ref Refers to the RAM location of this parameter group. To be

**Table 10.4: McParameterElementGroup**

<span id="page-170-0"></span>**[TPS\_BSWMDT\_04061] [McSwEmulationMethodSupport](#page-169-0).[category](#page-281-0)** dThe value of [McSwEmulationMethodSupport](#page-169-0).[category](#page-281-0) can either correspond to the enumeration value of the RTE configuration parameter RteCalibrationSupport (namely DOUBLE\_POINTERED, SINGLE\_POINTERED or INITIALIZED\_RAM, see [\[13\]](#page-10-12)), or it can be chosen differently in order to denote a vendor specific method. c

**[constr\_4044] Content of [McSwEmulationMethodSupport](#page-169-0)** d The following con-

• If [category](#page-281-0) is INITIALIZED\_RAM, one or more [elementGroup](#page-169-4)s must exist.

<span id="page-170-1"></span>**[TPS\_BSWMDT\_04062] Upstream reference for emulation support** dFor a full support of software emulation, we also need a relation between the "upstream" parameter description (represented by an entry in the ECU Flat Map) and the actually implemented code element. This is shown in figure [10.4.](#page-171-1) The required reference [Imple](#page-171-0)[mentationElementInParameterInstanceRef](#page-171-0) is attached to [McDataInstance](#page-165-0). This is mainly done for convenience, as [McDataInstance](#page-165-0) is generated in the same step and already refers to the Flat Map. This part of the meta-model assumes, that the RTE generator uses [ImplementationDataType](#page-282-0)s to describe the implemented data structures and that each implemented parameter element is part of a group, thus resulting in a [ImplementationDataTypeElement](#page-283-0) as the target of the reference. c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• If [category](#page-281-0) is DOUBLE\_POINTERED, a [baseReference](#page-169-2) must exist.

• If [category](#page-281-0) is SINGLE\_POINTERED, a [referenceTable](#page-169-3) must exist.

*Note* Denotes a group of calibration parameters which are handled by the RTE as one data structure.

shortLabel Identifier 1 attr Assigns a name to this element.

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

shortLabel Identifier 1 attr Assigns a name to this element.

straints hold for the attributes of [McSwEmulationMethodSupport](#page-169-0):

*Class* **McSwEmulationMethodSupport**

*Class* **McParameterElementGroup**

[Prototype](#page-102-2)

*Attribute Type Mul. Kind Note*

*Base ARObject*

romLocation [ParameterData](#page-102-2)

<span id="page-170-3"></span>*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

171 of 325

c*()*

ARElement

--- 

-

McSupportData

«atpVariation»

AbstractImplementationDataTypeElement ImplementationDataTypeElement

+target 1

 -

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-171-0"></span>

--- 

-

Implementation

«atpSplitable» +mcSupport 0..1

McSwEmulationMethodSupport + category: Identifier + shortLabel: Identifier

+emulationSupport 0..\*

«atpVariation»

 -

--- 

«atpVariation»

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

+subElement 0..\* {ordered}

<span id="page-171-1"></span>**Figure 10.4: Reference to the Implemented Data needed for Emulation**

*Note* Describes a reference to a particular ImplementationDataTypeElement instance in the context of a given

5

— AUTOSAR CONFIDENTIAL —

Thus it refers to a particular element in the implementation description of a software data structure.

The RTE generator publishes its generated structure of calibration parameters in its BSW module description using the "constantMemory" role of ParameterDataPrototypes. Each ParameterData Prototype describes a group of single calibration parameters. In order to point to these single

Note that this class follows the pattern of an InstanceRef but is not implemented based on the abstract classes because the ImplementationDataType isn't either, especially because ImplementationDataType

-

AtpStructureElement InternalBehavior

«atpVariation,atpSplitable»

+constantMemory 0..\*

BswInternalBehavior

ParameterDataPrototype

 -

+perInstanceParameter 0..\*

+context 1

«atpVariation,atpSplitable»

+behavior 1

DataPrototype AutosarDataPrototype

--- 

-

ARElement AtpType

ImplementationDataType + dynamicArraySizeProfile: String [0..1] + isStructWithOptionalElement: Boolean [0..1] + typeEmitter: NameToken [0..1]

AbstractImplementationDataType

*Class* **ImplementationElementInParameterInstanceRef**

parameters, this "instance ref" is needed.

Element isn't derived from AtpPrototype.

ParameterDataPrototype.

Use Case:

172 of 325

AutosarDataType

+type 1 {redefines atpType}

«isOfType»

BswImplementation

AUTOSAR CP Release 4.4.0

Identifiable

McDataInstance + arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

«atpVariation,atpSplitable»

+instanceInMemory 0..1

+subElement 0..\* {ordered}

«atpVariation»

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

+mcParameterInstance 0..\*

+subElement 0..\* {ordered}

ImplementationElementInParameterInstanceRef

 -

4

**Table 10.5: ImplementationElementInParameterInstanceRef**

<span id="page-172-4"></span>**[constr\_4034] Target and context of MC emulation reference** d Within one [Im](#page-171-0)[plementationElementInParameterInstanceRef](#page-171-0), the [target](#page-172-2) must refer to a sub-element of the [ParameterDataPrototype](#page-102-2) which is referred as [context](#page-172-3). c*()*

If the elements to be measured or calibrated are part of arrays or structs, it is important to define the references in a consistent and complete way for all sub-elements involved in order to avoid ambiguities. Since the [ImplementationElementInParam](#page-171-0)[eterInstanceRef](#page-171-0) allows to define only one context element, we need the following

**[constr\_4061] Completeness of MC emulation reference** d If an [McDataInstance](#page-165-0) in the role of a [subElement](#page-167-2) of another [McDataInstance](#page-165-0) specifies an [instanceIn-](#page-166-1)[Memory](#page-166-1), then the containing [McDataInstance](#page-165-0) must also specify an [instanceIn-](#page-166-1)[Memory](#page-166-1). The [target](#page-172-2) of the latter (i.e. upper level) [instanceInMemory](#page-166-1) must be identical (including array index, if defined) to the [context](#page-172-3) of the first (i.e. lower level)

Without this constraint, it would be possible to define a reference to an inner element of nested arrays/structs without that the corresponding global C variable could be iden-

<span id="page-172-0"></span>**10.4 Support for Functional Modeling of Measurement and Cali-**

The "A2L" description format for measurement and calibration data allows to associate the data with so-called *functions* in order to guide the calibration engineer in handling

Such functions are mainly logical constructs and do not necessarily match to software objects like modules or components in the sense of AUTOSAR. However, since it is the goal of measurement and calibration support of AUTOSAR to be able to generate A2L descriptions from AUTOSAR XML descriptions, the AUTOSAR meta-model also

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

a large number of such data (see description of the keyword FUNCTION in [\[22\]](#page-11-4)).

<span id="page-172-1"></span>provides the means to define such functions in the sense of A2L.

1 ref The context for the referred element.

1 ref The referred data element.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

*Class* **ImplementationElementInParameterInstanceRef**

*Attribute Type Mul. Kind Note*

*Base ARObject*

<span id="page-172-5"></span>constraint:

tified.

173 of 325

[instanceInMemory](#page-166-1). c*()*

**bration**

<span id="page-172-3"></span>context [ParameterData](#page-102-2)

<span id="page-172-2"></span>target [ImplementationData](#page-283-0)

[Prototype](#page-102-2)

[TypeElement](#page-283-0)

**[TPS\_BSWMDT\_04078] Semantics of [McFunction](#page-173-0)** d The meta-class [McFunction](#page-173-0) together with associated [McFunctionDataRefSet](#page-174-0)s can be used to define the association of measurement and/or calibration data in a software system to a logical function in various roles. In addition, it allows to structure such functions hierarchically.

Note that [McFunction](#page-173-0) is an [ARElement](#page-266-2) so it can be used to define standalone artifacts which strictly speaking do not belong to any particular BSWMD. Nonetheless this part of the meta-model is described in this document because it belongs to the overall

McFunction

«atpVariation» McFunctionDataRefSet

«atpSplitable»

+inMeasurementSet 0..1

«atpSplitable»

 

 

 

<span id="page-173-0"></span>**Figure 10.5: Meta-model for [McFunction](#page-173-0)**

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

support for measurement and calibration.

+subFunction 0..\*

«atpSplitable»

+refCalprmSet 0..1

Identifiable

- - 

+flatMapEntry 0..1

> - -- -

 - 

ARElement AtpBlueprint AtpBlueprintable

FlatInstanceDescriptor

+instance 1..\*

«atpSplitable»

0..\*

FlatMap

*Class* **McFunction**

174 of 325

«atpVariation,atpSplitable»

+ role: Identifier [0..1]

+flatMapEntry

«atpSplitable»

+defCalprmSet 0..1

AUTOSAR CP Release 4.4.0

ARElement

«atpSplitable»

+locMeasurementSet 0..1

Identifiable

0..\* +mcVariableInstance

«atpVariation,atpSplitable»

McDataInstance

«atpSplitable»

0..\*

McSupportData

+ arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

+mcDataInstance

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

+mcParameterInstance 0..\*

«atpSplitable»

+outMeasurementSet 0..1

«atpVariation,atpSplitable»

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

parameters) defined in this function.

**Tags:** atp.Splitkey=variationPoint.shortLabel

**Tags:** atp.Splitkey=variationPoint.shortLabel

**Tags:** atp.Splitkey=variationPoint.shortLabel

**Tags:** atp.Splitkey=variationPoint.shortLabel

**Tags:** atp.Splitkey=variationPoint.shortLabel

parameters) referred by this function.

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=subFunction xml.sequenceOffset=70

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

xml.sequenceOffset=20

xml.sequenceOffset=60

xml.sequenceOffset=50

xml.sequenceOffset=30

xml.sequenceOffset=10

[McFunctionDataRefSet](#page-174-0) 0..1 aggr Refers to the set of measurable input data for this function.

[McFunctionDataRefSet](#page-174-0) 0..1 aggr Refers to the set of measurable local data in this function.

[McFunctionDataRefSet](#page-174-0) 0..1 aggr Refers to the set of measurable output data from this function.

function.

4

*Note* Represents a functional element to be used as input to support measurement and calibration. It is used to

*Base [ARElement](#page-266-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *Packageable*

defCalprmSet [McFunctionDataRefSet](#page-174-0) 0..1 aggr Refers to the set of adjustable data (= calibration

<span id="page-174-2"></span>refCalprmSet [McFunctionDataRefSet](#page-174-0) 0..1 aggr Refers to the set of adjustable data (= calibration

<span id="page-174-6"></span>subFunction [McFunction](#page-173-0) \* ref A sub-function that is seen as part of the enclosing

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

**Table 10.6: McFunction**

<span id="page-174-0"></span>5

— AUTOSAR CONFIDENTIAL —

• assign calibration parameters to a logical function • assign measurement variables to a logical function

• structure functions hierarchically **Tags:** atp.recommendedPackage=McFunctions

<span id="page-174-1"></span>*Element*, *[Referrable](#page-288-1)*

*Class* «atpVariation» **McFunctionDataRefSet**

*Attribute Type Mul. Kind Note*

*Class* **McFunction**

<span id="page-174-3"></span>inMeasurement

Measurement

<span id="page-174-4"></span>Measurement

175 of 325

Set

loc

<span id="page-174-5"></span>Set

out

Set

example a calibration parameter or measured variable.

part of the set, i.e. a calibration parameter or measured

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=flatMapEntry xml.sequenceOffset=10

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=mcDataInstance

xml.sequenceOffset=20

4

These two possibilities are exclusive within a given McFunctionDataRefSet. Which one to use depends

variable.

The set is subject to variability because the same functional model may be used with various

<span id="page-175-4"></span>flatMapEntry [FlatInstanceDescriptor](#page-278-0) \* ref Refers to an entry in a FlatMap that is part of the set, for

<span id="page-175-2"></span>mcDataInstance [McDataInstance](#page-165-0) \* ref Refers to a data instance within MC support data that is

**Table 10.7: McFunctionDataRefSet**

<span id="page-175-0"></span>**[TPS\_BSWMDT\_04087] Scope of [McFunctionDataRefSet](#page-174-0)s** dIt should be noted that [McFunctionDataRefSet](#page-174-0)s can refer to the data either via instances of [FlatIn-](#page-278-0)

• The first possibility, i.e. the association via a [FlatMap](#page-279-0) allows to define [McFunc](#page-173-0)[tion](#page-173-0)s rather early in the project on ECU or even System level before the actual

• The second possibility, the association to [McDataInstance](#page-165-0)s allows to define (or transform) [McFunction](#page-173-0)s for usage in a self-contained manner together with the

<span id="page-175-1"></span>**[TPS\_BSWMDT\_04088] Usage of [McFunction](#page-173-0)** d Since the use cases for [McFunc](#page-173-0)[tion](#page-173-0) are considered as rather project specific and the specification how to generate A2L does not belong to AUTOSAR, not all possible constraints on the attributes and association owned by [McFunction](#page-173-0) are specified in this document. Especially it is not standardized, how instances of [McFunction](#page-173-0)s have to be derived from an M1 model

**[constr\_4068] [McFunctionDataRefSet](#page-174-0).flatInstanceDescriptor's semantic**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

of AUTOSAR software components or modules. c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

*Note* Refers to a set of data assigned to an McFunction in a particular role. The data are given

• or by data instances that are part of MC support data.

*Class* «atpVariation» **McFunctionDataRefSet**

• either by entries in a FlatMap

**Tags:** vh.latestBindingTime=preCompileTime

on the process and tool environment.

representation of the data.

[stanceDescriptor](#page-278-0) or [McDataInstance](#page-165-0):

McSupport has been generated.

McSupport data for A2L generation.

<span id="page-175-3"></span>Still some constraints are considered as mandatory:

c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

d

176 of 325

*Attribute Type Mul. Kind Note*

*Base ARObject*

• An [McFunctionDataRefSet](#page-174-0) aggregated in the role of [McFunction](#page-173-0).[de](#page-174-1)[fCalprmSet](#page-174-1) or [McFunction](#page-173-0).[refCalprmSet](#page-174-2) shall only refer to [FlatIn-](#page-278-0)

**–** or can be traced down to a [VariableDataPrototype](#page-102-0) of category COM\_AXIS, RES\_AXIS, CURVE, MAP, CUBOID, CUBE\_4, CUBE\_5 or

and which are declared for calibration access i.e. have an associated [Sw-](#page-295-0)[DataDefProps](#page-295-0).[swCalibrationAccess](#page-297-1) set to [readWrite](#page-294-2) or [readOnly](#page-294-3).

• An [McFunctionDataRefSet](#page-174-0) aggregated in the role of [McFunction](#page-173-0).[inMea](#page-174-3)[surementSet](#page-174-3), [McFunction](#page-173-0).[outMeasurementSet](#page-174-4) or [McFunction](#page-173-0).[locMea](#page-174-5)[surementSet](#page-174-5) shall only refer to [FlatInstanceDescriptor](#page-278-0)s that can be traced down to either a [VariableDataPrototype](#page-102-0), an [ArgumentDataPro](#page-268-2)[totype](#page-268-2) or a [ModeDeclarationGroupPrototype](#page-41-0) and are declared as measurable i.e. have an associated [SwDataDefProps](#page-295-0).[swCalibrationAccess](#page-297-1) set

• An [McFunctionDataRefSet](#page-174-0) aggregated in the role of [McFunction](#page-173-0).[defCal](#page-174-1)[prmSet](#page-174-1) or [McFunction](#page-173-0).[refCalprmSet](#page-174-2) shall only refer to [McDataInstance](#page-165-0)s that are declared for calibration access i.e. are aggregated in the role [Mc-](#page-162-2)[SupportData](#page-162-2).[mcParameterInstance](#page-162-4) or [McSupportData](#page-162-2).[mcVariableIn](#page-162-5)[stance](#page-162-5) of category COM\_AXIS, RES\_AXIS, CURVE, MAP, CUBOID, CUBE\_4,

• An [McFunctionDataRefSet](#page-174-0) aggregated in the role of [McFunction](#page-173-0).[inMea](#page-174-3)[surementSet](#page-174-3), [McFunction](#page-173-0).[outMeasurementSet](#page-174-4) or [McFunction](#page-173-0).[locMea](#page-174-5)[surementSet](#page-174-5) shall only refer to [McDataInstance](#page-165-0)s that are declared as measurable i.e. are aggregated in the role [McSupportData](#page-162-2).[mcVariableIn-](#page-162-5)

Please note, that [VariableDataPrototype](#page-102-0)s - end corresponding McDataInstances - of category of category COM\_AXIS, RES\_AXIS, CURVE, MAP, CUBOID, CUBE\_4, CUBE\_5 or VAL\_BLK are describing so called adaptive characteristics. Those are modifiable during the ECU run-time and therefore described as [VariableDataPro-](#page-102-0)

Older versions of the meta-model didn't contain the meta-class [McFunction](#page-173-0) but there was already the possibility to specify the name of a function associated with a data object by the attribute [SwDataDefProps](#page-295-0).mcFunction. This had serious limitations as is was neither possible to define input data to a function, nor to define more than one function associated with some data, nor to define sub-functions. For backward

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[totype](#page-102-0)s but are CHARACTERISTICs in the sense of A2L.

**–** either can be traced down to a [ParameterDataPrototype](#page-102-2)

<span id="page-176-0"></span>**[constr\_4069] [McFunctionDataRefSet](#page-174-0).[mcDataInstance](#page-175-2)'s semantic** d

[stanceDescriptor](#page-278-0)s that

VAL\_BLK

to [readOnly](#page-294-3).

CUBE\_5 or VAL\_BLK.

[stance](#page-162-5).

c*()*

c*()*

177 of 325

compatibility reasons this possibility still exists but the attribute has been tagged as

The "A2L" description format for measurement and calibration data allows to associate the data with so-called *groups* in order to support structuring of projects involving a very large number measurement and calibration data (see description of the keyword

Such groups are used to structure measurement and calibration data as well as functions according user specific criteria, e.g. a structuring according the C file assignment or calibration components which describe the calibration engineers viewpoint. Therefor groups are mainly logical constructs and do not necessarily match to software objects like modules or components in the sense of AUTOSAR. However, since it is the goal of measurement and calibration support of AUTOSAR to be able to generate A2L descriptions from AUTOSAR XML descriptions, the AUTOSAR meta-model also provides

<span id="page-177-1"></span>**[TPS\_BSWMDT\_04168] Semantics of [McGroup](#page-178-0)** d The meta-class [McGroup](#page-178-0) together with associated [McGroupDataRefSet](#page-179-2)s can be used to define the association of measurement and/or calibration data and/or functions in a software system to a logical structure in various roles. In addition, it allows to structure such groups hierarchically.

Similar as [McFunction](#page-173-0) the [McGroup](#page-178-0) is an [ARElement](#page-266-2) so it can be used to define standalone artifacts which strictly speaking do not belong to any particular BSWMD. Nonetheless this part of the meta-model is described in this document because it be-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the means to define such groups in the sense of A2L.

longs to the overall support for measurement and calibration.

<span id="page-177-0"></span>**10.5 Support for Structuring of Measurement and Calibration**

obsolete.

GROUP in [\[22\]](#page-11-4)).

c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

178 of 325

«atpSplitable»

AUTOSAR CP Release 4.4.0

ARElement

ARElement

McFunction

+mcFunction 0..\*

«atpSplitable»

«atpSplitable»

+subFunction 0..\*

Identifiable

0..\* +mcVariableInstance

«atpVariation,atpSplitable»

provide selection lists (groups) of calibration parameters, measurement variables, and functions in a

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=mcFunction xml.sequenceOffset=40

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

xml.sequenceOffset=30

xml.sequenceOffset=20

[McGroupDataRefSet](#page-179-2) 0..1 aggr Refers to the set of measurable belonging to this Mc Group.

parameters) referred by this McGroup.

**Tags:** atp.Splitkey=variationPoint.shortLabel

**Tags:** atp.Splitkey=variationPoint.shortLabel

McDataInstance + arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

«atpSplitable»

«atpSplitable»

+refMeasurementSet 0..1

McGroup

+subGroup 0..\*

McSupportData

<span id="page-178-0"></span>**Figure 10.6: Meta-model for [McGroup](#page-178-0)**

*Note* Represents a group element to be used as input to support measurement and calibration. It is used to

mcFunction [McFunction](#page-173-0) \* ref A McFunction that is seen as part of the enclosing group.

5

— AUTOSAR CONFIDENTIAL —

*Base [ARElement](#page-266-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *Packageable*

<span id="page-178-1"></span>refCalprmSet [McGroupDataRefSet](#page-179-2) 0..1 aggr Refers to the set of adjustable data (= calibration

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

«atpVariation,atpSplitable»

+mcDataInstance 0..\*

 -

+flatMapEntry 0..1

«atpVariation» McGroupDataRefSet

+mcParameterInstance 0..\*

Identifiable

ARElement AtpBlueprint AtpBlueprintable

--- 

-

*Package* M2::AUTOSARTemplates::CommonStructure::McGroups

hierarchical manner (subGroups).

*Attribute Type Mul. Kind Note*

<span id="page-178-3"></span>*Element*, *[Referrable](#page-288-1)*

**Tags:** atp.recommendedPackage=McFunctions

FlatInstanceDescriptor

«atpSplitable» +flatMapEntry 0..\*

«atpSplitable» +refCalprmSet 0..1

FlatMap

*Class* **McGroup**

ref

<span id="page-178-2"></span>Set

Measurement

179 of 325

«atpVariation,atpSplitable»

+instance 1..\*

+ role: Identifier [0..1]

example a calibration parameter or measured variable.

part of the set, i.e. a calibration parameter or measured

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=subGroup xml.sequenceOffset=10

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=flatMapEntry xml.sequenceOffset=50

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=mcDataInstance

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

xml.sequenceOffset=60

4

<span id="page-179-4"></span>subGroup [McGroup](#page-178-0) \* ref A sub-group that is seen as part of the enclosing group.

<span id="page-179-2"></span>**Table 10.8: McGroup**

The set is subject to variability because the same functional model may be used with various

<span id="page-179-5"></span>flatMapEntry [FlatInstanceDescriptor](#page-278-0) \* ref Refers to an entry in a FlatMap that is part of the set, for

<span id="page-179-3"></span>mcDataInstance [McDataInstance](#page-165-0) \* ref Refers to a data instance within MC support data that is

**Table 10.9: McGroupDataRefSet**

<span id="page-179-0"></span>**[TPS\_BSWMDT\_04169] Scope of [McGroupDataRefSet](#page-179-2)s** d [McGroupDataRefSet](#page-179-2)s can refer to the data either via instances of [FlatInstanceDescriptor](#page-278-0) or [Mc-](#page-165-0)

• The first possibility, i.e. the association via a [FlatMap](#page-279-0) allows to define [McGroup](#page-178-0)s rather early in the project on ECU or even System level before the actual McSup-

• The second possibility, the association to [McDataInstance](#page-165-0)s allows to define (or transform) [McGroup](#page-178-0)s for usage in a self-contained manner together with the

<span id="page-179-1"></span>**[TPS\_BSWMDT\_04170] Usage of [McGroup](#page-178-0)** d Since the use cases for [McGroup](#page-178-0) are considered as rather project specific and the specification how to generate A2L does not belong to AUTOSAR, not all possible constraints on the attributes and association owned by [McGroup](#page-178-0) are specified in this document. Especially it is not standardized,

— AUTOSAR CONFIDENTIAL —

variable.

*Note* Refers to a set of data assigned to an McGroup in a particular role. The data are given

• or by data instances that are part of MC support data. These two possibilities can be mixed within a given McGroupDataRefSet. Which one to use depends on the process and tool environment.

*Class* **McGroup**

*Base ARObject*

[DataInstance](#page-165-0):

c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

180 of 325

port has been generated.

McSupport data for A2L generation.

*Class* «atpVariation» **McGroupDataRefSet**

*Package* M2::AUTOSARTemplates::CommonStructure::McGroups

representation of the data.

*Attribute Type Mul. Kind Note*

• either by entries in a FlatMap

**Tags:** vh.latestBindingTime=preCompileTime

how instances of [McGroup](#page-178-0)s have to be derived from an M1 model of AUTOSAR soft-

**[constr\_4101] Semantics of [McGroupDataRefSet](#page-179-2).flatInstanceDescriptor** d

• An [McGroupDataRefSet](#page-179-2) aggregated in the role of [McGroup](#page-178-0).[refCalprmSet](#page-178-1) or [McGroup](#page-178-0).[refCalprmSet](#page-178-1) shall only refer to [FlatInstanceDescriptor](#page-278-0)s that can either be traced down to a [ParameterDataPrototype](#page-102-2) or can be traced down to a [VariableDataPrototype](#page-102-0) of category COM\_AXIS, RES\_AXIS, CURVE, MAP, CUBOID, CUBE\_4, CUBE\_5 or VAL\_BLK and which are declared for calibration access i.e. have an associated [SwDataDefProps](#page-295-0).[swCalibra-](#page-297-1)

• An [McGroupDataRefSet](#page-179-2) aggregated in the role of [McGroup](#page-178-0).[refMeasure](#page-178-2)[mentSet](#page-178-2) shall only refer to [FlatInstanceDescriptor](#page-278-0)s that can be traced down to either a [VariableDataPrototype](#page-102-0), an [ArgumentDataPrototype](#page-268-2) or a [ModeDeclarationGroupPrototype](#page-41-0) and are declared as measurable i.e. have an associated [SwDataDefProps](#page-295-0).[swCalibrationAccess](#page-297-1) set to [read-](#page-294-3)

• An [McGroupDataRefSet](#page-179-2) aggregated in the role of [McGroup](#page-178-0).[refCalprmSet](#page-178-1) shall only refer to [McDataInstance](#page-165-0)s that are declared for calibration access i.e. are aggregated in the role [McSupportData](#page-162-2).[mcParameterInstance](#page-162-4) or [McSupportData](#page-162-2).[mcParameterInstance](#page-162-4) of category COM\_AXIS, RES\_AXIS,

• An [McGroupDataRefSet](#page-179-2) aggregated in the role of [McGroup](#page-178-0).[refMeasure](#page-178-2)[mentSet](#page-178-2) shall only refer to [McDataInstance](#page-165-0)s that are declared as measurable

i.e. are aggregated in the role [McSupportData](#page-162-2).[mcVariableInstance](#page-162-5).

Please note, that [VariableDataPrototype](#page-102-0)s - end corresponding McDataInstances - of category of category COM\_AXIS, RES\_AXIS, CURVE, MAP, CUBOID, CUBE\_4, CUBE\_5 or VAL\_BLK are describing so called adaptive characteristics. Those are modifiable during the ECU run-time and therefore described as [VariableDataPro-](#page-102-0)

The AUTOSAR meta-model supports the description of a software system that include rapid prototyping scenarios of Application Software Components. The high level part of

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-180-2"></span>**[constr\_4102] Semantics of [McGroupDataRefSet](#page-179-2).[mcDataInstance](#page-179-3)** d

CURVE, MAP, CUBOID, CUBE\_4, CUBE\_5 or VAL\_BLK.

[totype](#page-102-0)s but are CHARACTERISTICs in the sense of A2L.

<span id="page-180-0"></span>**10.6 McSupportData for Rapid Prototyping**

ware components or modules. c*[\(RS\\_BSWMD\\_00062\)](#page-19-10)*

[tionAccess](#page-297-1) set to [readWrite](#page-294-2) or [readOnly](#page-294-3).

[Only](#page-294-3).

c*()*

c*()*

181 of 325

<span id="page-180-1"></span>Still some constraints are considered as mandatory:

such a description is done with the help of the meta-class [RapidPrototypingSce-](#page-288-2)

So far this "high level" description of rapid prototyping is not a topic for the BSWMDT. However some special solutions for rapid prototyping require a direct access to RTE internal data buffers that are used to hold the data for communication between software

• The rapid prototyping implementation (which could run on an external ECU or as a Complex Driver on the same ECU) may directly[2](#page-181-0) access the RTE data buffers

• The rapid prototyping functionality may be embedded in the RTE itself. In this case, external data access is needed to monitor the data as well as to switch between the "prototyping" and the "original" behavior of the RTE for a particular

in a similar way as it is done from an MCD system (e.g. via an XCP driver)

In order to configure a rapid prototyping system that works according to the solutions outlined above, some knowledge on the RTE internal data buffers has to be provided to external tools in a similar way as for MCD access. Therefore the meta-classes below [McSupportData](#page-162-2) are used for this purpose too. Several extensions to these

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[nario](#page-288-2), see [\[6\]](#page-10-5) for documentation.

data access point.

meta-classes are needed for these use cases.

<span id="page-181-0"></span>"directly" means not via an RTE API or an RTE hook function

components:

2

182 of 325

McSupportData

Identifiable

+ symbol: CIdentifier

«atpVariation»

+rptExecutableEntity 1..\*

«atpVariation»

+rptExecutableEntityEvent 1..\*

RptComponent

«atpVariation» +rptComponent 1..\*

+rptImplPolicy 0..1

AUTOSAR CP Release 4.4.0

Identifiable

+subElement 0..\* {ordered}

+mcVariableInstance

+mcDataAssignment

 0..\*

0..\*

«atpVariation,atpSplitable»

McDataInstance + arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

«atpVariation»

+mcDataInstance

0..\*

RoleBasedMcDataAssignment + role: Identifier [0..1]

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

Identifiable

\*

«atpVariation» +rptWrite \*

RptSwPrototypingAccess

+ rptWriteAccess: RptAccessEnum A

«enumeration» RptExecutionControlEnum

+ rptHookAccess: RptAccessEnum + rptReadAccess: RptAccessEnum

+resultingRptSwPrototypingAccess 0..1

A

Identifiable

+rptImplPolicy 0..1

RptExecutableEntity

+mcDataAssignment

+mcDataAssignment

0..\*

«atpVariation» +rptRead

0..\*

 none conditional

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«enumeration» RptEnablerImplTypeEnum

RptImplPolicy + rptEnablerImplType: RptEnablerImplTypeEnum + rptPreparationLevel: RptPreparationEnum

> none rptEnablerRam rptEnablerRom rptEnablerRamAndRom

**Figure 10.7: Extension of [McSupportData](#page-162-2) for Rapid Prototyping**

<span id="page-182-0"></span>**[TPS\_BSWMDT\_04094] Details of [McDataInstance](#page-165-0) for rapid prototyping** d Especially for the prototyping of a [RunnableEntity](#page-289-0) with implicit communication, typically more than one RTE internal buffer needs to be accessed and it needs to be described

This information can be provided (for example generated) by setting the references in [McDataInstance](#page-165-0).[mcDataAccessDetails](#page-166-2). The base of these references shall be the ECU Extract to which also the RTE implementation belongs for which the [McSup-](#page-162-2)

— AUTOSAR CONFIDENTIAL —

what kind of data access and what RTE event is associated with each buffer.

«enumeration» RptAccessEnum

«enumeration» RptServicePointEnum none enabled

RptExecutableEntityProperties

+ rptExecutionControl: RptExecutionControlEnum + rptServicePoint: RptServicePointEnum A

+ maxRptEventId: PositiveInteger + minRptEventId: PositiveInteger

+rptExecutableEntityProperties 1

+ rptEventId: PositiveInteger

Identifiable

1..\*

+rptServicePointPost

RptSupportData

«atpSplitable» +rptSupportData 0..1

RptServicePoint + serviceId: PositiveInteger + symbol: CIdentifier

+rptServicePoint 1..\*

«atpVariation»

1..\*

+rptServicePointPre

«enumeration» RptPreparationEnum

RptExecutableEntityEvent

 none rptLevel1 rptLevel2 rptLevel3

[portData](#page-162-2) is meant (see also constraint below).

 none protected enabled

183 of 325

In addition to this, the attribute [McDataInstance](#page-165-0).[role](#page-167-4) may be used to add more information on the particular role of this data instance. Note the the content of this

<span id="page-183-2"></span>**[constr\_4073] [McDataAccessDetails](#page-183-1) shall refer to one ECU Extract** d Within one given [McDataAccessDetails](#page-183-1), all instances of [System](#page-303-0) referenced as the base of any [McDataAccessDetails](#page-183-1).rol[eMcDataAccessDetails](#page-183-1) or as the base of any [Mc-](#page-183-1)[DataAccessDetails](#page-183-1).rol[eMcDataAccessDetails](#page-183-1) shall be identical and of [cat-](#page-281-0)

*Note* This meta-class allows to attach detailed information about the usage of a data buffer by the RTE to a

rteEvent [RTEEvent](#page-287-1) 1..\* iref The RTE event used to receive the data via this buffer. variableAccess [VariableAccess](#page-305-0) 1..\* iref The VariableAccess for which the data buffer is used. **Table 10.10: McDataAccessDetails**

<span id="page-183-0"></span>**[TPS\_BSWMDT\_04095] Relationships between [McDataInstance](#page-165-0)s** d In the case that rapid prototyping is embedded in the RTE, several [McDataInstance](#page-165-0)s are needed which have relationships to each other. For example, there could be a buffer holding the "original" data, a buffer holding the "replacement" data coming from a prototype implementation and a data instance holding the "switch" for switching between normal

The meta-class [RoleBasedMcDataAssignment](#page-184-2) offers the possibility to express the relationships between such associated RTE data formally and use them as input to configure external software. Note that the meta-model is rather generic at this point in order to allow project specific use cases. Therefore the values of the attribute [Role-](#page-184-2)

• The value mainInstance of this attribute shall be used to characterize the relation to that particular [McDataInstance](#page-165-0) that represent the main instance of this data buffer - i.e. the one that would be normally displayed in an MCD system.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[BasedMcDataAssignment](#page-184-2).[role](#page-184-3) are not standardized except one:

Use Case: Direct memory access to RTE internal buffers for rapid prototyping. In case of implicit communication, the various task local buffers need to be identified in relation to RTE events and variable

Note that the SwComponentPrototype, the RunnableEntity and the VariableDataPrototype are implicitly

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

given be the referred instances of RTEEvent and VariableAccess.

attribute is not standardized. c*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

<span id="page-183-1"></span>corresponding McDataInstance.

*Attribute Type Mul. Kind Note*

[egory](#page-281-0) ECU\_EXTRACT. c*()*

*Base ARObject*

and replacement functionality.

c*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

184 of 325

*Class* **McDataAccessDetails**

access points.

Instance describing a local (e.g Task-Local) buffer of a

instance in relation to the instance that owns the

The standardized roles of the RoleBasedMcData

• GlobalMeasurementBuffer

• RpRunnableDisablerFlag

Specifies the relationship between a global buffer holding the data value used by ECU SW and the memory location which used by the MCD System to access the value for subsequent measurement pur-

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

poses before replacement by the RP generated value.

*Class* **RoleBasedMcDataAssignment**

points in time. c*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

according semantic are standardized.

<span id="page-184-4"></span>*role Explanation*

*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

[Buffer](#page-184-5)

185 of 325

<span id="page-184-5"></span>[RptGlobalMeasurement-](#page-184-5)

*Base ARObject*

execution Context

<span id="page-184-2"></span>Possible Use Case:

which have relationships to each other.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

mcDataInstance [McDataInstance](#page-165-0) \* ref The target of the assignment.

*Note* This meta-class allows to define links that specify logical relationships between single McDataInstances. The details on the existence and semantics of such links are not standardized.

<span id="page-184-3"></span>role Identifier 0..1 attr Shall be used to specify the role of the assigned data

**Table 10.11: RoleBasedMcDataAssignment**

<span id="page-184-0"></span>**[TPS\_BSWMDT\_04096] Split between different use cases of [McSupportData](#page-162-2)** d It should be noted that the aggregation of [McDataInstance](#page-165-0) by [McSupportData](#page-162-2) is splitable. This allows to keep the data description for MCD use cases and rapid prototyping use cases in separate artifacts and also to generate them at a different

In the case that rapid prototyping is embedded in the RTE, different kinds of [Mc-](#page-165-0)[DataInstance](#page-165-0)s are needed. To describe the kind of the memory to which the [Mc-](#page-165-0)[DataInstance](#page-165-0) relates, the attribute [role](#page-167-4) is used. To describe the relationships between different kinds of [McDataInstance](#page-165-0)s or other elements the [RoleBasedMc-](#page-184-2)[DataAssignment](#page-184-2).[role](#page-184-3) attribute is used. Basically the role values can be defined project specific but for the use case of rapid prototyping several role values and the

<span id="page-184-1"></span>**[TPS\_BSWMDT\_04159] Standardized values of attribute [RoleBasedMcDataAs](#page-184-2)[signment](#page-184-2).[role](#page-184-3)** d For the use case of rapid prototyping several role values and the according semantic are standardized and described in the following table[:10.12.](#page-184-4) c

— AUTOSAR CONFIDENTIAL —

Rapid Prototyping solutions in which additional communication buffers and switches are implemented in the RTE that allow to switch between the usage of the original and the bypass buffers. The different buffers and the switch can be represented by McDataInstances (in order to be accessed by MC tools)

[RptExecutionContext](#page-192-1) \* ref Determines the executionContext in which the McData

assignment.

gobal buffer is valid.

Assignment.role attribute are:

• RpEnablerFlag

• BufferOf

Specifies the relationship between a global buffer holding a [inout](#page-39-3) [argument](#page-273-3) of a [ClientServerOperation](#page-273-2) and the data value used by ECU SW and the memory location which used by the RP tool or

Specifies the relationship between a global buffer holding a [inout](#page-39-3) [argument](#page-273-3) of a [ClientServerOperation](#page-273-2) and the data value used by ECU SW and the memory location which used by the RP tool or

Specifies the relationship between a rapid prototyping global buffer holding the data value written / read by the RP tool and the memory location which used by the RTE holding the value used for communi-

Specifies the relationship between a rapid prototyping global buffer holding the data value for a [inout](#page-39-3) [argument](#page-273-3) of a [ClientServer-](#page-273-2)[Operation](#page-273-2) written / read by the RP tool for the IN direction and the memory location which used by the RTE holding the value used for

Specifies the relationship between a rapid prototyping global buffer holding the data value for a [inout](#page-39-3) [argument](#page-273-3) of a [ClientServer-](#page-273-2)[Operation](#page-273-2) written / read by the RP tool for the OUT direction and the memory location which used by the RTE holding the value used for

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in ROM. This is used for run-time enabling/dis-

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in ROM for the IN direction of an [inout](#page-39-3) [ar](#page-273-3)[gument](#page-273-3) of a [ClientServerOperation](#page-273-2). This is used for runtime

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in ROM for the OUT direction of an [inout](#page-39-3) [argument](#page-273-3) of a [ClientServerOperation](#page-273-2). This is used for runtime

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in RAM. This is used for run-time enabling/dis-

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in RAM for the IN direction of an [inout](#page-39-3) [ar](#page-273-3)[gument](#page-273-3) of a [ClientServerOperation](#page-273-2). This is used for runtime

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag in RAM for the OUT direction of an [inout](#page-39-3) [argument](#page-273-3) of a [ClientServerOperation](#page-273-2). This is used for runtime

Specifies the relationship to the memory location implementing a rapid prototyping enabler flag controlling the execution of [ExecutableEn-](#page-68-1)

Specifies the relationship to the memory location implementing the service point stimulation enabler flag. This is used for run-time en-

Specifies the relationship from a [McDataInstance](#page-165-0) describing a implicit communication buffer to the [McDataInstance](#page-165-0) describing a

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

abling/disabling the stimulation by the service point.

communication from/to other software component instances.

communication from/to other software component instances.

abling the bypass.

abling the bypass.

[tity](#page-68-1)s

global buffer.

enabling/disabling the bypass.

enabling/disabling the bypass.

enabling/disabling the bypass.

enabling/disabling the bypass.

— AUTOSAR CONFIDENTIAL —

MCD System to access the originally IN value.

MCD System to access the originally OUT value.

cation from/to other software component instances.

<span id="page-185-0"></span>[RptGlobalMeasurement-](#page-185-0)

<span id="page-185-1"></span>[RptGlobalMeasurement-](#page-185-1)

[BufferIn](#page-185-0)

[BufferOut](#page-185-1)

<span id="page-185-2"></span>[RptGlobalBuffer](#page-185-2)

<span id="page-185-3"></span>[RptGlobalBufferIn](#page-185-3)

<span id="page-185-4"></span>[RptGlobalBufferOut](#page-185-4)

<span id="page-185-5"></span>[RptRomEnablerFlag](#page-185-5)

<span id="page-185-6"></span>[RptRomEnablerFlagIn](#page-185-6)

<span id="page-185-7"></span>[RptRomEnablerFlagOut](#page-185-7)

<span id="page-185-8"></span>[RptRamEnablerFlag](#page-185-8)

<span id="page-185-9"></span>[RptRamEnablerFlagIn](#page-185-9)

<span id="page-185-10"></span>[RptRamEnablerFlagOut](#page-185-10)

<span id="page-185-12"></span>[RptStimEnabler](#page-185-12)

<span id="page-185-13"></span>[ImplicitBuffer](#page-185-13)

[Flag](#page-185-11)

186 of 325

<span id="page-185-11"></span>[RptRunnableDisabler-](#page-185-11)

**Table 10.12: [RoleBasedMcDataAssignment](#page-184-2).[role](#page-184-3) values**

<span id="page-186-1"></span>**10.7.1 Rapid Prototyping support for software components or basic software**

The meta class [RptSupportData](#page-186-2) provides the infrastructure to describe the implemented Rapid Prototyping support in a software component or basic software module(s). Thereby it is possible, that the Rapid Prototyping is locally implemented in a software component or basic software module for the software entity itself or in case of RTE that the Rapid Prototyping support is implemented on the demand of the [Rapid-](#page-288-2)[PrototypingScenario](#page-288-2) for the integration of the respective software components or

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

*Note* Root element for rapid prototyping support data related to one Implementation artifact on an ECU, in

rptComponent [RptComponent](#page-187-2) 1..\* aggr Description of components for which rapid prototyping

<span id="page-186-5"></span>rptServicePoint [RptServicePoint](#page-193-0) 1..\* aggr This aggregation represents the collection of service

<span id="page-186-3"></span>**Table 10.13: RptSupportData**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

rptHookAccess [RptAccessEnum](#page-192-2) 1 attr The related data element can be modified using a

rptReadAccess [RptAccessEnum](#page-192-2) 1 attr The related data element can be used as input for bypass

5

— AUTOSAR CONFIDENTIAL —

*Note* Describes the accessibility of data and modes by the rapid prototyping tooling.

The rapid prototyping support data may reference to elements provided for McSupportData.

<span id="page-186-4"></span>[RptExecutionContext](#page-192-1) 1..\* aggr Defines an environment for the execution of Executable Entites.

> support is implemented. **Stereotypes:** atpVariation

> **Stereotypes:** atpVariation

read points are created.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

points associated with the enclosing RptSuportData

post-build hooking tool. An ENABLED VariableData Prototype is implicitly READABLE/WRITABLE.

functionality by RP tool. If rptImplPolicy is not specified then RTE generation must ensure at least suitable MC

<span id="page-186-0"></span>**10.7 Rapid Prototyping support data**

**modules**

basic software modules.

*Base ARObject*

execution Context

*Class* **RptSupportData**

<span id="page-186-2"></span>particular the RTE.

*Class* **RptSwPrototypingAccess**

*Base ARObject*

187 of 325

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

bypass functionality by RP tool. The data element must be prepared to rptLevel2 and related write service points

\* aggr Reference to related McDataElement describing the

runnable disabler flag".

prototyping at data accesses.

**Stereotypes:** atpVariation

implementation of "RP global buffer", "RP global measurement buffer", "RP enabler flag" and the "RP

**Tags:** vh.latestBindingTime=preCompileTime

MeasurementCalibrationSupport:: RoleBasedMcDataAssignment

MeasurementCalibrationSupport:: McDataInstance + arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

+mcDataInstance 0..\*

Identifiable

+ role: Identifier [0..1]

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

4

<span id="page-187-2"></span>**Table 10.14: RptSwPrototypingAccess**

are present.

rptWriteAccess [RptAccessEnum](#page-192-2) 1 attr The related data element can be used as output for

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport *Note* Description of component instance for which rapid prototyping support is implemented.

rpImplPolicy [RptImplPolicy](#page-189-0) 0..1 aggr Describes the implemented code preparation for rapid

**Table 10.15: RptComponent**

<span id="page-187-0"></span>**[TPS\_BSWMDT\_04160] [RptComponent](#page-187-2) represents a software component or basic software module** d [RptComponent](#page-187-2) describes a software component or basic software module (e.g. a CDD) for which rapid prototyping support is implemented. c

**Figure 10.8: Meta-model for the usage of [RptServicePoint](#page-193-0)**

<span id="page-187-1"></span>**[TPS\_BSWMDT\_04161] [RptExecutableEntity](#page-188-1) represents a [ExecutableEn](#page-68-1)[tity](#page-68-1) with rapid prototyping support** d The [RptExecutableEntity](#page-188-1) describes

— AUTOSAR CONFIDENTIAL —

 -

+mcDataAssignment

0..\*

Identifiable

Identifiable

--- 

-

RptServicePoint

RptExecutableEntityEvent

«atpVariation»

Identifiable RptExecutableEntity + symbol: CIdentifier

+ serviceId: PositiveInteger + symbol: CIdentifier

+ rptEventId: PositiveInteger

+rptServicePointPre 1..\* +rptServicePointPost 1..\*

+rptExecutableEntityEvent 1..\*

[RptExecutableEntity](#page-188-1) 1..\* aggr ExecutableEntity instance which can be bypassed.

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

> [RoleBasedMcData](#page-184-2) [Assignment](#page-184-2)

*Class* **RptSwPrototypingAccess**

*Class* **RptComponent**

mcData Assignment

<span id="page-187-3"></span>rptExecutable Entity

188 of 325

*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

<span id="page-188-1"></span>1..\* aggr ExecutableEntity event instance activation the owning Rpt

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

ExecutableEntity.

\* aggr read access to a variable

\* aggr write access to a variable

symbol CIdentifier 1 attr The symbol describing this ExecutableEntity's entry point. **Table 10.16: RptExecutableEntity**

<span id="page-188-0"></span>**[TPS\_BSWMDT\_04162] [RptExecutableEntityEvent](#page-188-2) represents a [RTEEvent](#page-287-1) or [BswEvent](#page-86-2) for with rapid prototyping support** d The [RptExecutableEnti](#page-188-2)[tyEvent](#page-188-2) describes a instance of a [RTEEvent](#page-287-1) or [BswEvent](#page-86-2) for which rapid prototyping support is implemented. This means typically that Service Function calls before and after the call of the [ExecutableEntity](#page-68-1) implementing the activation by the

[RptExecutionContext](#page-192-1) 1..\* ref This describes the context in which the event of the

executable entity is executed.

Assignment.role attribute are:

"stimulation enabler flag"

service based bypassing.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[RptServicePoint](#page-193-0) 1..\* ref This describes the applicable Post Service Points for a

<span id="page-188-2"></span>\* aggr Reference to related McDataElements describing the

implementation of "RP runnable disabler flag" and

RTEEvent / BswEvent of a bypassed ExecutableEntity.

The possible roles of the RoleBasedMcData

• RpRunnableDisablerFlag"

1 aggr Describes the implemented code preparation for rapid prototyping at ExecutableEntity invocation.

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

rptEventId PositiveInteger 1 attr RPT event id used for service points call.

rptImplPolicy [RptImplPolicy](#page-189-0) 0..1 aggr Describes the RptImplPolicy of a RptExecutableEvent for

5

— AUTOSAR CONFIDENTIAL —

*Note* This describes an ExecutableEntity event instance which can be bypassed.

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

a [ExecutableEntity](#page-68-1) for which rapid prototyping support is implemented. c

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

*Note* This describes a ExecutableEntity instance which can be bypassed. *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

rptExecutable EntityEvent

execution Context

mcData Assignment

rptExecutable EntityProperties

rptServicePoint

Post

189 of 325

*Class* **RptExecutableEntity**

<span id="page-188-5"></span>[Event](#page-188-2)

[Assignment](#page-184-2)

[Assignment](#page-184-2)

*Class* **RptExecutableEntityEvent**

[RoleBasedMcData](#page-184-2) [Assignment](#page-184-2)

[RptExecutableEntity](#page-190-0) [Properties](#page-190-0)

[RTEEvent](#page-287-1) or [BswEvent](#page-86-2). c*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

<span id="page-188-3"></span>rptRead [RoleBasedMcData](#page-184-2)

<span id="page-188-4"></span>rptWrite [RoleBasedMcData](#page-184-2)

[RptExecutableEntity](#page-188-2)

RTEEvent / BswEvent of a bypassed ExecutableEntity.

1 attr For Level 2 or Level3 this property determines how the

RTE implements the additional "RP enabler" flag.

Prototype within generated RTE implementation.

4

<span id="page-189-0"></span>**Table 10.17: RptExecutableEntityEvent**

<span id="page-189-1"></span>**Table 10.18: RptImplPolicy**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport *Note* Describes the required / implemented usage of enabler flags for data access in the code.

The RTE generator implements both the RAM and ROM "RP enabler".

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

rptLevel1 The RTE implementation uses an "RP global buffer" for measurement and post-build hooking

5

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-189-2"></span>**Table 10.19: RptEnablerImplTypeEnum**

*Note* Determines the RP preparation level for access to VariableDataPrototypes within the generated RTE

*Package* M2::AUTOSARTemplates::SWComponentTemplate::RPTScenario *Note* Describes the code preparation for rapid prototyping at data accesses.

*Attribute Type Mul. Kind Note*

[RptEnablerImplType](#page-189-1)

[Enum](#page-189-1)

*Enumeration* **RptEnablerImplTypeEnum**

none No "RP enabler" is implemented.

*Enumeration* **RptPreparationEnum**

*Literal Description*

implementation.

purposes.

none No RP preparation for VariableDataPrototype.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0 rptEnablerRam "RP enabler" is implemented as a RAM variable **Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=3 rptEnablerRom "RP enabler" is implemented as a calibrateable ROM variable. **Tags:** atp.EnumerationValue=2

*Literal Description*

[RptServicePoint](#page-193-0) 1..\* ref This describes the applicable Pre Service Points for a

[RptPreparationEnum](#page-189-2) 1 attr Mandates RP preparation level for access to VariableData

*Class* **RptExecutableEntityEvent**

*Class* **RptImplPolicy**

*Base ARObject*

rptServicePoint

rptEnablerImpl Type

rptPreparation Level

rptEnablerRamAnd

Rom

190 of 325

Pre

This attribute is relevant, if dedicated id range shall be applied to the ExecutableEntitys of a software component

This attribute is relevant, if dedicated id range shall be applied to the ExecutableEntitys of a software component

4

rptLevel2 As rpLevel1 but the RTE implementation also uses both "RP enabler flag" to permit RP overwrite at

<span id="page-190-2"></span>rptLevel3 As rpLevel2 but the RTE implementation also uses "RP global measurement buffer" to record the

<span id="page-190-0"></span>**Table 10.20: RptPreparationEnum**

maxRptEventId PositiveInteger 1 attr Highest RPT event id useable for RTE generated service

minRptEventId PositiveInteger 1 attr Lowest RPT event id useable for RTE generated service

rptServicePoint [RptServicePointEnum](#page-191-2) 1 attr Enables generation of service points by the RTE

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

conditional The ExecutableEntity is only executed when the rapid prototyping disable flag is NOT set.

none The ExecutableEntity is executed without specific rapid prototyping condition.

*Note* Determines rapid prototyping preparation of an ExecutableEntity.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Table 10.21: RptExecutableEntityProperties**

**Table 10.22: RptExecutionControlEnum**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

points.

points.

executable

<span id="page-190-1"></span>generator.

or specific ExecutableEntitys.

or specific ExecutableEntitys.

1 attr This attribute specifies the rapid prototyping control of the

original ECU-generated value in addition to the RP value.

*Note* Describes the code preparation for rapid prototyping at ExecutableEntity invocation.

*Enumeration* **RptPreparationEnum**

run-time.

*Class* **RptExecutableEntityProperties**

*Base ARObject*

rptExecution Control

191 of 325

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

*Package* M2::AUTOSARTemplates::SWComponentTemplate::RPTScenario

*Attribute Type Mul. Kind Note*

[RptExecutionControl](#page-190-1)

[Enum](#page-190-1)

*Enumeration* **RptExecutionControlEnum**

*Literal Description*

*Enumeration* **RptServicePointEnum**

none No Service Points are requested.

*Literal Description*

--- 

--- 

*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

192 of 325

-

-

*Package* M2::AUTOSARTemplates::SWComponentTemplate::RPTScenario

enabled Enables generation of service points by the RTE generator. **Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

<span id="page-191-0"></span>**10.7.2 Differentiation of execution contexts**

 -

+subElement 0..\* {ordered}

+mcDataAssignment 0..\*

«atpVariation»

 -

<span id="page-191-2"></span>Events requires the insertion of Service Points.

*Note* Specifies whether the invocation of ExecutableEntitys due to activation of specific RteEvents/Bsw

**Table 10.23: RptServicePointEnum**

Identifiable

**Figure 10.9: Meta-model for [RptExecutionContext](#page-192-1)**

<span id="page-191-1"></span>**[TPS\_BSWMDT\_04163] [RptExecutionContext](#page-192-1) represents a common environment for a set of [RptExecutableEntity](#page-188-1)s or [McDataInstance](#page-165-0)s** d The [Rp](#page-192-1)[tExecutionContext](#page-192-1) represents a common environment for a set of [RptExe](#page-188-1)[cutableEntity](#page-188-1)s or [McDataInstance](#page-165-0)s. This common environment is qualified by the identical OSTask context and a identical set of implicit communication buffers. c

— AUTOSAR CONFIDENTIAL —

+mcDataInstance 0..\*

RptExecutableEntityEvent

+executionContext

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..\*

McSupportData

McDataInstance + arraySize: PositiveInteger [0..1] + displayIdentifier: McdIdentifier [0..1]

«atpVariation,atpSplitable»

RoleBasedMcDataAssignment

+ role: Identifier [0..1] «atpSplitable» + symbol: SymbolString [0..1]

+mcVariableInstance 0..\*

+ role: Identifier [0..1]

+mcDataAssignment 0..\*

+ rptEventId: PositiveInteger

AUTOSAR CP Release 4.4.0

Identifiable

Identifiable

RptExecutionContext

+executionContext 1..\*

+executionContext 1..\*

RptSupportData

«atpSplitable» +rptSupportData 0..1

*Class* **RptExecutionContext**

OSTask changes at such a point.

*Enumeration* **RptAccessEnum**

*Literal Description*

193 of 325

<span id="page-192-1"></span>• OSTask

• communication buffer usage *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

**Table 10.24: RptExecutionContext**

With the means of [RptExecutionContext](#page-192-1)s its possible to denote the temporary validity of [McDataInstance](#page-165-0)s describing implicit communication buffers. This is important if the identical implicit communication buffer is reused during a sequence of [RunnableEntity](#page-289-0)s. In this case the [McDataInstance](#page-165-0)s describing implicit communication buffers holds the value of different global buffers at different point of times. For example the same OSTask can be split into several sub-sequences where the usage of the implicit communication buffers changes between the sub-sequences. This is the case when the content of the implicit buffer (previously used by a [RunnableEntity](#page-289-0) is written back to the global buffer and after wards fill by the value of an other global buffer in order to be used by a successor [RunnableEntity](#page-289-0). Please note that the validity of [RptExecutionContext](#page-192-1)s can even overlap (with respect to execution time) since not necessarily the whole implicit communication buffers set used for sub-sequence in a

<span id="page-192-0"></span>**[TPS\_BSWMDT\_04164] Description of implicit communication buffers** d The [Mc-](#page-165-0)[DataInstance](#page-165-0) describing a implicit communication buffers shall reference the [Mc-](#page-165-0)[DataInstance](#page-165-0) describing the global buffer with a [RoleBasedMcDataAssignment](#page-184-2)

where the [role](#page-184-3) attribute is set to [ImplicitBuffer](#page-185-13). c*[\(RS\\_BSWMD\\_00065\)](#page-20-6)*

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

*Note* Determines the access rights to a data object with respect to rapid prototyping.

protected The data element is known to the RP tool however its usage for RP can be restricted.

**Table 10.25: RptAccessEnum**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-192-2"></span>Use case: limitation based on access rights

**Tags:** atp.EnumerationValue=2

enabled The related data element is accessible by RP tool. **Tags:** atp.EnumerationValue=0 none The related data element is not accessible by RP tool. **Tags:** atp.EnumerationValue=1

*Note* Defines an environment for the execution of ExecutableEntites which is qualified by

service point. This symbol is used for post-build hooking

 

 

 

<span id="page-193-0"></span>*Class* **RptServicePoint**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport::RptSupport

serviceId PositiveInteger 1 attr Unique ID (Range: 0 ... 65535) representing the service

**Table 10.26: RptServicePoint**

The following examples illustrate the usage of the [McDataInstance](#page-165-0)s and the [RoleBasedMcDataAssignment](#page-184-2)s with the [role](#page-184-3) attribute values according [\[TPS\\_BSWMDT\\_04159\]](#page-184-1) to describe the different locations in memory with their re-

+mcDataAssignment

+mcDataInstance

+mcDataInstance

+mcDataAssignment

**Figure 10.10: Example about Level3 RPT support implementation**

Figure [10.10](#page-193-1) shows the description of the rapid prototyping support created for the [RunnableEntity](#page-289-0) "'Comp2\_Run1"' which had original a [dataReadAccess](#page-289-1) and a [dataWriteAccess](#page-290-3) to [dataElement](#page-292-2) "'dA"' in [PRPortPrototype](#page-286-3) "'pA"'. The requested rapid prototype support was [rptLevel3](#page-190-2). For the communication of the data value to other components the RTE implements the variable "'globalDataA"' and describes it as [McDataInstance](#page-165-0). Typically this is also the normal buffer used for measurement. The [RunnableEntity](#page-289-0) is described by [RptExecutableEntity](#page-188-1)

— AUTOSAR CONFIDENTIAL —

symbol CIdentifier 1 attr Complete symbol of the function implementing the

point.

globalDataA: McDataInstance

:RoleBasedMcDataAssignment role = ImplicitBuffer

Comp2\_Bypass\_pA\_dA: McDataInstance

- 

 - 

+mcDataInstance

+mcDataAssignment

 

pA\_dA\_Original: McDataInstance

 

 

:RoleBasedMcDataAssignment role = RpGlobalMeasurementBuffer

:RoleBasedMcDataAssignment role = RpGlobalBuffer

> Rte\_Buf\_TaskA\_DataA: McDataInstance

 

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

purposes.

*Note* Description of a Service Point implemented for rapid prototyping. *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

lationships and specific meaning for an rapid prototyping tooling.

+executionContext

Comp2\_Run1: RptExecutableEntity

ContextTaskA: RptExecutionContext

 

<span id="page-193-1"></span> 

194 of 325

+executionContext

+rptExecutableEntityEvent

 

Comp2\_Run1\_Ev1: RptExecutableEntityEvent

Comp2\_Run1 and this references the [McDataInstance](#page-165-0) "'globalDataA"' in the roles [rptRead](#page-188-3) and [rptWrite](#page-188-4) to document the [dataReadAccess](#page-289-1) and [dataWriteAc-](#page-290-3)

The access for the rapid prototype tooling is provided by the RP global buffer "'Comp2\_Bypass\_pA\_dA"' which his as well described as [McDataInstance](#page-165-0) referencing the [McDataInstance](#page-165-0) "'globalDataA"' with the [RoleBasedMcDataAs-](#page-184-2)

In this example the RTE uses distinct implicit communication buffers and the according buffer is described as well by an [McDataInstance](#page-165-0) "'Rte\_Buf\_TaskA\_DataA"' with the [RoleBasedMcDataAssignment](#page-184-2).[role](#page-184-3) = [ImplicitBuffer](#page-185-13) to indicate that this buffer the RP global buffer. For the [rptLevel3](#page-190-2) support it's required that the RTE provides an additional location in memory, where the original value produced by the [RunnableEntity](#page-289-0) can be accessed. This RP global measurement buffer is described by a [McDataInstance](#page-165-0) pA\_dA\_Original and linked by [RoleBasedMcDataAssignment](#page-184-2).[role](#page-184-3) = RpGlobalMeasurementBuffer to the RP

> Comp2\_Bypass\_pA\_dA\_EnableRam: McDataInstance

+mcVariableInstance

:McSupportData

:RoleBasedMcDataAssignment role = RpRamEnablerFlag

+mcDataAssignment

<span id="page-194-0"></span>**Figure 10.11: Example about Level3 enabler**

— AUTOSAR CONFIDENTIAL —

 

+mcDataInstance

Comp2\_Bypass\_pA\_dA: McDataInstance

+mcVariableInstance

 

 

Comp2\_Bypass\_pA\_dA\_EnableRom: McDataInstance

+mcDataInstance

+mcParameterInstance

:RoleBasedMcDataAssignment role = RpRomEnablerFlag

+mcDataAssignment

 

- 

 - 

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[cess](#page-290-3) of the original [RunnableEntity](#page-289-0).

[signment](#page-184-2).[role](#page-184-3) = [RptGlobalBuffer](#page-185-2).

Comp2\_Run1: RptExecutableEntity

Comp2\_Run1\_Ev1: RptExecutableEntityEvent

Comp2\_Run1\_Ev1\_Disabler: McDataInstance

+mcVariableInstance

+mcDataInstance

:RoleBasedMcDataAssignment role = RpRunnableDisablerFlag

 

+mcDataAssignment

+rptExecutableEntityEvent

195 of 325

global buffer.

:RoleBasedMcDataAssignment role = RpGlobalMeasurementBuffer

> pA\_dA\_Original: McDataInstance

Comp2\_Bypass\_pA\_dA\_TaskA: McDataInstance

:RoleBasedMcDataAssignment role = RpGlobalBuffer

 

+mcDataInstance

+mcDataInstance

+mcDataAssignment

+mcDataAssignment

 

+rptRead

+rptWrite

globalDataA: McDataInstance

Figure [10.11](#page-194-0) shows the according enabler flags required for the [rptLevel3](#page-190-2) rapid prototyping support. Thereby the the [McDataInstance](#page-165-0) describing the RP global

> --

**Figure 10.12: Example about optimized RPT support implementation**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

-

 -

 -- 

 

--

 

 -- - 

 - 

buffer is referencing the

196 of 325

Comp2\_Run1: RptExecutableEntity

Comp2\_Run1\_Ev1: RptExecutableEntityEvent

> ContextTaskA: RptExecutionContext

+executionContext

+executionContext

+rptExecutableEntityEvent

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

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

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

197 of 325

+mcVariableInstance

+mcVariableInstance

AUTOSAR CP Release 4.4.0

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

<span id="page-197-0"></span>**11 BSW Variant Handling**

<span id="page-197-1"></span>**11.1 BSW Interface Variation Points**

models maintainable. c*[\(RS\\_BSWMD\\_00049\)](#page-18-12)*

<span id="page-197-3"></span>or alternative function arguments:

*[\(RS\\_BSWMD\\_00049\)](#page-18-12)*

198 of 325

two compile-time variants just for a single argument.

handling in AUTOSAR see [\[1\]](#page-10-0)).

The BSWMDT includes variation points which allow to describe a set of variants of a BSW module or cluster by a single XML artifact (for general information on variant

<span id="page-197-2"></span>**[TPS\_BSWMDT\_04063] BSW Interface Variation Points** dThe variation points in the scope of [BswModuleDescription](#page-29-2) with latestBindingTime = [preCompileTime](#page-272-2) allow to declare variable sets of optional documentation, communication interfaces, dependencies, triggers and mode groups as part of one BSW module description, see figures [11.1](#page-198-0) and [11.2.](#page-198-1) Further variation points in this hierarchy with can be bound at compile-time are not allowed in order to keep the meta-model and the resulting M1

If for example one wants to specify two variants of a module which handles a certain C-function argument either as a 16 bit or as a 32 bit type respectively and this needs to be bound at compile-time, this is possible by variation of the associations to [BswModuleEntry](#page-33-1), but is is not possible to declare a single [BswModuleEntry](#page-33-1) with

However, at an earlier stage of development it is possible to include this kind of additional variability into Blueprints of [BswModuleEntry](#page-33-1)-s (see [\[9\]](#page-10-8)). This is especially useful if a BSWMD is used to represent an SWS of the AUTOSAR standard, since interfaces are specified here on the level of Blueprints, i.e. they still contain optional

**[TPS\_BSWMDT\_04090] Variation Points for [BswModuleEntry](#page-33-1) arguments** dIt is possible to declare a [BswModuleEntry](#page-33-1).[argument](#page-33-2) as a variation point but its binding time must not be later than [blueprintDerivationTime](#page-267-1), see figure [11.1](#page-198-0) c

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Variation points are provided at all three levels of the template.

+ direction:

+argument

«atpVariation»

 

+implementedEntry

+expectedEntry 0..\*

+bswModuleDependency

0..\*

0..\*

AUTOSAR CP Release 4.4.0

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

BswModuleClientServerEntry + isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1]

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

-

-

 -

 -

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpUriDef,atpVariation»

«atpVariation,atpSplitable»

 -

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+targetModuleRef

0..1

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

<span id="page-198-0"></span>--- 

-

BswModuleDescription + moduleId: PositiveInteger [0..1]

199 of 325

+requiredTrigger 0..\*

**Figure 11.1: Variation points under [BswModuleDescription](#page-29-2), Part 1**

«atpVariation,atpSplitable»

<span id="page-198-1"></span>**Figure 11.2: Variation points under [BswModuleDescription](#page-29-2), Part 2**

— AUTOSAR CONFIDENTIAL —

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+requiredData 0..\*

+providedData 0..\*

0..\*

0..\*

+requiredClientServerEntry

+providedClientServerEntry

+releasedTrigger 0..\*

+requiredModeGroup

+providedModeGroup

0..\*

0..\*

0..1 +returnType

 
 -

BswModuleDescription + moduleId: PositiveInteger [0..1]

«atpVariation,atpSplitable» +bswModuleDocumentation

SwComponentDocumentation

One use case is to maintain a specification which includes optional or alternative interfaces/dependencies for a module at design time. For example, as already mentioned above, it is possible to provide one BSWMD (as an XML artifact) which describes the AUTOSAR standard for the C-interfaces of a standardized AUTOSAR module including specification of the optional parts as variants. These variants will be selected in the BSWMD of a module which is actually implemented against such a specification.

Another use case is to deliver a BSWMD still including some variation points to the integrator, which means in this case the variants will be selected by the integrator. Since most of the variation points described in this section influence the executable code, this use case requires that the relevant parts of the code are regenerated and/or recompiled at integration time. Due to this reason, the latest possible binding time of

The second use case may require that the actual selection of a variation points will constraint the ECU configuration parameter values of the module (for example, if a configuration parameter configures the existence/non-existence of a callback function this will be constrained by deselecting a variant of the attributes [expectedEntry](#page-29-3) or implementedEntry. This could simply be done by delivering sets of preconfigured parameter values which obey to the same variant conditions as the corresponding elements referred/aggregated by [BswModuleDescription](#page-29-2). However, a more elegant solution will be to derive the parameter definition in question "automatically" (.e. via its definition) from the condition which is implicitly defined in the M1 model with each

<span id="page-199-1"></span>**[TPS\_BSWMDT\_04064] BSW Behavior Variation Points** dIn a similar way, variation points underneath [BswInternalBehavior](#page-64-0) allow to declare variants in the aggrega-

Likewise, several references and aggregations owned by [BswModuleEntity](#page-69-0) are vari-

The figure [11.3](#page-200-0) also shows the variation point in the aggregation of local data for calibration and measurement and of [ExclusiveArea](#page-80-1) by the base class [InternalBe-](#page-63-0)

The use cases are similar to the ones described above (chapter [11.1\)](#page-197-1). For the same reasons, the latest possible binding time for these variation points is defined as Pre-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

tion of [BswModuleEntity](#page-69-0)-s, [BswEvent](#page-86-2)s and further elements, see figure [11.3.](#page-200-0)

most variation points described here is set to to [preCompileTime](#page-272-2).

variant selection (see [\[1\]](#page-10-0)).

ation points, see figure [11.4.](#page-201-2)

CompileTime.

200 of 325

[havior](#page-63-0). c*[\(RS\\_BSWMD\\_00049\)](#page-18-12)*

<span id="page-199-0"></span>**11.2 BSW Behavior Variation Points**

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

> ---

«atpVariation,atpSplitable»

+exclusiveArea 0..\*

«atpVariation,atpSplitable» +exclusiveAreaNestingOrder

«atpVariation,atpSplitable»

-

 -

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+receptionPolicy 0..\*

0..\*

+modeReceiverPolicy

0..\*

+modeSenderPolicy

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

AUTOSAR CP Release 4.4.0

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

+event 0..\*

0..\*

+entity 0..\*

BswDataReceptionPolicy

BswDistinguishedPartition

BswApiOptions

Referrable

ServiceDependency BswServiceDependency

**Figure 11.3: Variation points under [BswInternalBehavior](#page-64-0)**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

+triggerDirectImplementation

0..\*

ImplementationProps BswSchedulerNamePrefix

0..\*

+distinguishedPartition

«atpVariation,atpSplitable»

<span id="page-200-0"></span>0..\*

«atpVariation,atpSplitable» +schedulerNamePrefix

201 of 325

+serviceDependency

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

BswInterfaces::BswModuleEntry

BswModuleCallPoint

TriggerDeclaration::Trigger

BswInternalTriggeringPoint

ModeDeclaration::ModeDeclarationGroupPrototype

BswVariableAccess

ExecutableEntity

«atpVariation» +issuedTrigger 0..\*

«atpVariation»

«atpVariation» +managedModeGroup

«atpVariation» +accessedModeGroup

> «atpVariation» +dataSendPoint 0..\*

«atpVariation» +dataReceivePoint

«atpVariation» +activationPoint 0..\*

0..\*

0..\*

0..\*

**Figure 11.4: Variation points under [BswModuleEntity](#page-69-0)**

<span id="page-201-1"></span>**[TPS\_BSWMDT\_04065] BSW Implementation Variation Points** dFigure [11.5](#page-202-0) shows the only variation point below meta-class [BswImplementation](#page-114-0) which is the aggregation debugInfo. Also for this variation point the latest possible binding time is

In addition, there are several variation points in the base class [Implementation](#page-121-0) and the elements aggregated from there. These are visible in the respective figures of chapter [8.](#page-119-0) They are usable for BSW and SWC descriptions as well. They all support the use case, that a module or component is delivered as source code leading to

Furthermore, if an Implementation contains [McSupportData](#page-162-2), these can also have

The associations to [vendorSpecificModuleDef](#page-114-4) and [preconfiguredConfigu](#page-114-5)[ration](#page-114-5) are not considered as variation points, since they correspond to artifacts which

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

variation points, as explained in chapter [10.1.](#page-159-1) c*[\(RS\\_BSWMD\\_00049\)](#page-18-12)*

«atpVariation» +calledEntry

0..\*

+callPoint 0..\*

BswModuleEntity

--- 

[preCompileTime](#page-272-2).

202 of 325

several implementation variants.

-

<span id="page-201-2"></span> -

<span id="page-201-0"></span>**11.3 BSW Implementation Variation Points**

AUTOSAR CP Release 4.4.0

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

+ implementationConfigVariant: EcucConfigurationVariantEnum

+ ecucDefEdition: RevisionLabelString

EcucModuleDef

+refinedModuleDef 0..1

+ postBuildVariantUsed: Boolean [0..1]

are supposed to be fixed at the time a module is delivered. Also [recommendedCon-](#page-114-6)

+preconfiguredConfiguration

<span id="page-202-0"></span>+recommendedConfiguration

+moduleDescription

0..1

+vendorSpecificModuleDef

0..\*

0..\* **Figure 11.5: Variation points under [BswImplementation](#page-114-0)**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..\*

[figuration](#page-114-6) corresponds to a fixed set of artifacts at delivery time.

Implementation

BswImplementation + arReleaseVersion: RevisionLabelString + vendorApiInfix: Identifier [0..1]

203 of 325

AUTOSAR CP Release 4.4.0

ARElement

<span id="page-203-0"></span>**12 Implementation Conformance Statement**

corresponding sets of object code files must be delivered.

as far as needed to declare the conformity and to set up the test.

AUTOSAR specification. See also [\[5\]](#page-10-4) for the overall definition of the ICS.

the background on conformance tests refer to [\[23\]](#page-11-5).

The use case assumed in this chapter is as follows:

• The test is done for an ICC3 module.

This chapter describes, which elements of the BSWMDT have to be used to specify the delivery of a BSW module for the purpose of an AUTOSAR conformance test. For

• The code to be tested is delivered as fully configured object code. Note that this could be more than one file, e.g. core code + separately compiled configuration

• The tester has no means to change the configuration. This implies that, if AUTOSAR has specified tests for several different sets of configuration values,

• In addition to the object code, header files and ARXML-descriptions are delivered

Especially, the BSWMD (and the attached configuration parameter definitions and configuration values) shall contain the Implementation Conformance Statement (ICS). The purpose of the ICS is to declare the extent to which the module covers the relevant

The ARXML model elements that form an Implementation Conformance Statement shall be aggregated under a [ARPackage](#page-266-1) with the category **ICS**. It is not required (but possible) that sub-packages below this package also have the category **ICS**, but they may not have the category **BLUEPRINT**. See [\[1\]](#page-10-0) for formal constraints on the package

Note that in the current AUTOSAR release, the standardized specification elements (i.e. the content of an SWS) for an ICC3 module are published by AUTOASAR not in the format of ARXML, but as pdf-Document. Therefore, the mechanism how to trace between a given BSWMD and the corresponding SWS is currently not standardized.

<span id="page-203-3"></span>**[TPS\_BSWMDT\_04066] Relevant elements for ICS on Interface level** dOn the Interface level of the BSWMDT, the following elements are relevant for the Conformance

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-203-1"></span>**12.1 Background**

data.

categories.

Test:

204 of 325

<span id="page-203-2"></span>**12.2 Interface Level**

• [BswModuleDescription](#page-29-2).[moduleId](#page-30-0)

This identifies the ICC3 module and its specification.

• [BswModuleDescription](#page-29-2).[implementedEntry](#page-30-1) [BswModuleDescription](#page-29-2).[expectedEntry](#page-29-3)

backs shall not be included.

values must also be delivered.

other standardized elements.

• [BswModuleEntry](#page-33-1).[shortName](#page-288-0)

describe C data types in this way.

conformance test. They are listed here for completeness:

• [BswModuleDescription](#page-29-2).[providedModeGroup](#page-30-2) [BswModuleDescription](#page-29-2).[requiredModeGroup](#page-31-0) [BswModuleDescription](#page-29-2).[releasedTrigger](#page-30-3) [BswModuleDescription](#page-29-2).[requiredTrigger](#page-31-1)

*[RS\\_BSWMD\\_00042\)](#page-18-4)*

within the ICS.

205 of 325

[BswModuleEntry](#page-33-1). - all attributes of this meta-class [BswModuleEntry](#page-33-1).[argument](#page-33-2).[swDataDefProps](#page-37-4) [BswModuleEntry](#page-33-1).[returnType](#page-34-0).[swDataDefProps](#page-37-4)

[getModuleId](#page-47-3)).

These elements are required to describe the name and signature of standardized provided functions resp. outgoing callbacks which are actually present in the tested code (mandatory as well as optional ones). Vendor specific functions/call-

Note: If the names of callbacks are configurable, the respective configuration

These elements are required as far as they describe the dependency on standardized elements of other standardized ICC3 modules (identified by the [tar-](#page-47-3)

Note: Conformance test cases on standardized functions must be executable without any dependency on non-standardized functions/modules. Therefore the test setup must be possible by knowing only the dependencies of the module on

Here, [BswModuleEntry](#page-33-1) stands for the root element for a function signature referred by the function declarations - e.g. [implementedEntry](#page-30-1) - listed above. The major amount of the aggregated or referred elements below [SwDataDefProps](#page-295-0) are not required for the ICS. Only those parts of [SwDataDefProps](#page-295-0) are needed, which uniquely specify the C data type of the [argument](#page-33-2)s and the [returnType](#page-34-0). Please refer to chapter "Implementation Data Type" of [\[6\]](#page-10-5) for example how to

c*[\(RS\\_BSWMD\\_00039,](#page-17-2) [RS\\_BSWMD\\_00040,](#page-18-5) [RS\\_BSWMD\\_00041,](#page-18-2)*

The rest of the elements on the Interface level of the BSWMDT are not relevant for the

These elements are used to support the delegation of mode switching or triggering to the BSW Scheduler. These mechanisms are currently not referred by any standardized ICC3 specification; they are mainly targeted at Complex Drivers or IO HW Abstraction. Therefore is its currently not required to use these elements

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• [BswModuleDescription](#page-29-2).[bswModuleDependency](#page-29-4).[targetModuleId](#page-47-3)

<span id="page-205-3"></span>**[TPS\_BSWMDT\_04067] No relevant elements for ICS on Internal Behavior level** dOn the Internal Behavior level of the BSWMDT, there are no elements relevant for the

The main use case of these elements is to provide input for configuring the Basic Software Scheduler (part of the RTE). In addition, they provide information for timing or call-chain analysis. These elements are neither relevant for the ICS nor otherwise needed for the conformance test, since the conformance test does not

These elements are used to declare data that are local to the module, main use case is for measurement and calibration and for data needed to set up the configuration of the NVRAM Manager. They need not to be declared for the confor-

This element (and further elements aggregated by it) are used to declare requirements on the configuration of other standardized service modules like NVRAM Manager or DEM. It is not considered as relevant for the conformance test, since the conformance test environment does not have to simulate the behavior of these service modules in such detail, that is needs to be configured in response

<span id="page-205-2"></span>**[TPS\_BSWMDT\_04068] Relevant elements for ICS on Implementation level** dOn the Implementation level of the BSWMDT, a couple of elements are relevant for the Conformance Test. Though not part of the ICS in a strict sense, they are required for administrative reasons and to set up the test environment. The following Elements are

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

conformance test c*[\(RS\\_BSWMD\\_00030\)](#page-17-4)* as the following overview shows:

[BswInternalBehavior](#page-64-0).bswTriggerDirectImplementation

<span id="page-205-0"></span>**12.3 Internal Behavior Level**

• [BswInternalBehavior](#page-64-0).[entity](#page-65-0) [BswInternalBehavior](#page-64-0).[event](#page-65-1)

[BswInternalBehavior](#page-64-0).triggeringPoint

[BswInternalBehavior](#page-64-0).[modeSenderPolicy](#page-65-2)

need this information to call single C-functions.

• [BswInternalBehavior](#page-64-0).[serviceDependency](#page-66-0)

to [ServiceNeeds](#page-213-0) (see chapter [13\)](#page-208-0).

relevant on the implementation level of the BSWMDT:

[BswImplementation](#page-114-0).[swVersion](#page-121-8)

[BswImplementation](#page-114-0).[vendorId](#page-122-3)

206 of 325

• [BswImplementation](#page-114-0).[programmingLanguage](#page-121-7)

[BswImplementation](#page-114-0).arRelaseVersion

[BswImplementation](#page-114-0).[vendorApiInfix](#page-114-1)

<span id="page-205-1"></span>**12.4 Implementation Level**

• [BswInternalBehavior](#page-64-0).[constantMemory](#page-63-2) [BswInternalBehavior](#page-64-0).[staticMemory](#page-63-1)

mance test.

[BswImplementation](#page-114-0).[codeDescriptor](#page-121-4)

Defining the programming language, version information, identifiers to expand the API names (in case of multiple instantiation), code files attached to the delivery,

This may be added in case there is a formal description of hardware dependency, especially for MCAL modules. However, the details and the amount of

The rest of the elements on the Implementation level of the BSWMDT are not relevant

Since only object code is delivered, information on code generation is not needed. Also as far as the test cases is concerned, there should be no dependencies on other artifacts except on other ICC3 modules, but the latter are already defined

Information about resource consumption, measurement, calibration and data for

This is not relevant to test the conformity of the "naked" ICC3 module. The additional specification of Ports on top of a BSW module does not change its code. They are relevant to generate the RTE but not to set up the test environment

<span id="page-206-1"></span>**[TPS\_BSWMDT\_04069] Configuration in ICS** dConfiguration parameters and configuration values also form part of the ICS. They shall be attached to the BSWMD as

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

compiler and linker settings. For details see chapters [7](#page-113-0) and [8.](#page-119-0)

c*[\(RS\\_BSWMD\\_00010,](#page-16-11) [RS\\_BSWMD\\_00025,](#page-17-3) [RS\\_BSWMD\\_00026\)](#page-17-6)*

for the conformance test. They are listed here for completeness:

[BswImplementation](#page-114-0).[requiredGeneratorTool](#page-121-10)

via bswModuleDependency on the interface level.

debugging is not relevant for the conformance test.

• [BswImplementation](#page-114-0).[vendorSpecificModuleDef](#page-114-4)

• [BswImplementation](#page-114-0).[resourceConsumption](#page-121-2)

[BswImplementation](#page-114-0).[mcSupport](#page-121-11) [BswImplementation](#page-114-0).debugInfo

• [BswImplementation](#page-114-0).[swcBswMapping](#page-122-4)

<span id="page-206-0"></span>**12.5 Configuration and Variants**

follows:

207 of 325

• [BswImplementation](#page-114-0).[usedCodeGenerator](#page-122-5) [BswImplementation](#page-114-0).[requiredArtifact](#page-121-5)

[BswImplementation](#page-114-0).[generatedArtifact](#page-121-6)

[BswImplementation](#page-114-0).[compiler](#page-121-3) [BswImplementation](#page-114-0).[linker](#page-121-9)

• [BswImplementation](#page-114-0).[hwElement](#page-121-1)

this information are not standardized.

1. It must be possible to run the ICC3 test cases without knowledge of nonstandardized vendor specific configuration parameters. However, copies of the supported standardized parameter definitions is also part of the [ven](#page-114-4)[dorSpecificModuleDef](#page-114-4) (as usual) and is needed here, because the

2. Vendor specific parameter definitions which are "derived" from standardized ones have to be included for static test (i.e. whether they are derived according to the standard). Parameters should also declare the value range that is supported by the given release of the module - even if only some of

However, it is not required to include completely new vendor specific parameter definitions (no "origin" in the standardized configuration parameters), because in

Since each delivered implementation is a fully configured object code, for each such implementation a complete set of pre-configured values (i.e. values for all of the parameters given in the above [vendorSpecificModuleDef](#page-114-4)) must be attached. Of course, if more than one configuration set shall be tested, there will be several such [preconfiguredConfiguration](#page-114-5)s (and likewise several [BswImplementation](#page-114-0)s and object files) but only one [vendorSpecificMod-](#page-114-4)

The following is obviously not relevant for the conformance test, because the tester

<span id="page-207-0"></span>**[TPS\_BSWMDT\_04070] No variants in ICS** dA BSWMD that describes an actual product can contain variation points (see chapter [11\)](#page-197-0). But since the conformance tester gets fully configured object code, this means also, that the ICS-version of a BSWMD must be free of any variation points, because the tester has no means to resolve the

If several variants of such a module shall be tested for conformance, for each variant a separate extract of the BSWMD (representing the ICS) plus object code must be

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[preconfiguredConfiguration](#page-114-5) references them.

this case there is nothing to be tested for conformity.

• [BswImplementation](#page-114-0).[preconfiguredConfiguration](#page-114-5)

[uleDef](#page-114-4) (the one belonging to the release of this module).

c*[\(RS\\_BSWMD\\_00024,](#page-16-10) [RS\\_BSWMD\\_00027,](#page-17-7) [RS\\_BSWMD\\_00035\)](#page-17-8)*

• [BswImplementation](#page-114-0).[recommendedConfiguration](#page-114-6)

cannot change the configuration:

delivered to the testerc*[\(RS\\_BSWMD\\_00049\)](#page-18-12)*.

variants.

208 of 325

the values are actually pre-configured and tested (see below).

This is needed for two reasons:

BswServiceDependency

+ role: Identifier

+callbackHeader 0..\*

Identifiable

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«atpVariation» +assignedData 0..\*

RoleBasedBswModuleEntryAssignment

+assignedEntryRole 0..\*

Identifiable Code

«atpVariation,atpSplitable»

The mechanism of so-called Service Dependencies and Service Needs is used by Software Components above the RTE to express their needs on the configuration of AUTOSAR Services. The same mechanism can be used also in the basic software in order to have a uniform approach, if an AUTOSAR Service has to be configured per

Figure [13.1](#page-208-4) shows the various meta-classes which can be used on the behavior level

ServiceDependency

RoleBasedDataAssignment

ServiceNeeds

**Figure 13.1: Concept of [ServiceDependency](#page-210-1) for BSW and SWC**

<span id="page-208-2"></span>**[TPS\_BSWMDT\_04029] Usage of [BswServiceDependency](#page-210-0)** dIn figure [13.2](#page-209-0) the set of [BswServiceDependency](#page-210-0)-s represents the requirements of the module or cluster on the configuration of AUTOSAR Services like NVRAM Manager or Watchdog Manager. These requirements include not only the specific [ServiceNeeds](#page-213-0) attributes, but can optionally include references to local data (for example to declare RAM mirror or ROM default data for the NVRAM Manager) or to [BswModuleEntry](#page-33-1)-s (for example to declare which expected callbacks belong to a specific NvM block).c

**[TPS\_BSWMDT\_04127] Callback header declarations** dWhen a service configures callback functions the header files providing the callback function declarations needs to be identified. The reference [callbackHeader](#page-124-5) describes in which header files the

— AUTOSAR CONFIDENTIAL —

+serviceNeeds 1 +serviceNeeds 1

+ role: Identifier

of BSW modules and SWCs in order to express these dependencies.

AtpStructureElement Identifiable

> «atpVariation» 0..\* +assignedData

<span id="page-208-0"></span>**13 BSW Service Needs**

ECU for the needs of both BSW and SWCs.

SwcServiceDependency

+symbolicNameProps

0..1

<span id="page-208-4"></span>AtpStructureElement Identifiable

<span id="page-208-3"></span>Further explanation could be found in the class tables below.

PortGroup

+representedPortGroup 0..1

RoleBasedPortAssignment + role: Identifier

«atpVariation,atpSplitable» +assignedPort 0..\*

*[\(RS\\_BSWMD\\_00045\)](#page-18-7)*

209 of 325

ImplementationProps SymbolicNameProps

<span id="page-208-1"></span>**13.1 Overview**

RoleBasedBswModuleEntryAssignment

«atpVariation,atpSplitable» +assignedEntryRole

BswModuleEntry

ARElement AtpBlueprint AtpBlueprintable

RoleBasedDataTypeAssignment

0..1

«atpVariation» +assignedDataType

+ role: Identifier

+ role: Identifier

0..\*

+assignedEntry 1

function declarations of callback functions are provided for the AUTOSAR service im-

<span id="page-209-1"></span>**[constr\_4089] Association [callbackHeader](#page-124-5) is only applicable for BSW modules** d The association [callbackHeader](#page-124-5) is only supported for [codeDescriptor](#page-121-4)s of [BswImplementation](#page-114-0) and only permitted to reference [ServiceNeeds](#page-213-0) owned by

<span id="page-209-2"></span>**[constr\_4090] The [callbackHeader](#page-124-5) reference has to be consistent with behavior reference** d The reference [callbackHeader](#page-124-5) is only allowed to reference [Ser](#page-213-0)[viceNeeds](#page-213-0) in the context of the [BswServiceDependency](#page-210-0) which in turn is referenced by the [BswImplementation](#page-114-0) behavior of the [BswImplementation](#page-114-0) owning

BswServiceDependency

ServiceDependency

--- 

-

 -

RoleBasedDataAssignment + role: Identifier

> +usedDataElement 0..1

«atpVariation» +assignedData 0..\*

AutosarVariableRef VariableDataPrototype

+localVariable 0..1

<span id="page-209-0"></span>AutosarDataPrototype AtpPrototype

+localParameter 0..1

**Figure 13.2: [BswServiceDependency](#page-210-0) attached to a [BswInternalBehavior](#page-64-0)**

— AUTOSAR CONFIDENTIAL —

0..\* +usedParameterElement 0..1

Identifiable

«atpVariation,atpSplitable»

+serviceDependency 0..\*

ServiceNeeds

+serviceNeeds 1

+arTypedPerInstanceMemory

0..\*

«atpVariation,atpSplitable»

AutosarParameterRef

«instanceRef»

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

DataPrototype

+autosarParameter 0..1

plementing the [ServiceNeeds](#page-213-0).c*[\(RS\\_BSWMD\\_00045\)](#page-18-7)*

[BswServiceDependency](#page-210-0). c*()*

the [codeDescriptor](#page-121-4). c*()*

BswInternalBehavior

AtpStructureElement InternalBehavior

«atpVariation,atpSplitable»

+staticMemory 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+perInstanceParameter 0..\*

210 of 325

ParameterDataPrototype

+constantMemory

0..1 aggr This is the role of the assignment data type in the given

\* aggr Defines the role of an associated data object (owned by

**Tags:** vh.latestBindingTime=preCompileTime

\* aggr Defines the role of an associated BswModuleEntry in the context of the ServiceNeeds element. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=assignedEntryRole, variation

vh.latestBindingTime=preCompileTime

0..1 aggr This adds the ability to become referrable to BswService

**Tags:** atp.Status=shallBecomeMandatory

**Stereotypes:** atpVariation

<span id="page-210-2"></span>xml.sequenceOffset=-100

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

this module or cluster) in the context of the ServiceNeeds

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

symbolic name values.

*Class ServiceDependency* (abstract)

*Base ARObject*

<span id="page-210-6"></span>assignedData Type

symbolicName Props

<span id="page-210-4"></span>assignedEntry Role

211 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

serviceNeeds [ServiceNeeds](#page-213-0) 1 aggr The associated ServiceNeeds.

*Attribute Type Mul. Kind Note*

ServiceSwComponentTypes.

*Subclasses* [BswServiceDependency,](#page-210-0) SwcServiceDependency *Attribute Type Mul. Kind Note*

> [RoleBasedDataType](#page-213-1) [Assignment](#page-213-1)

*Class* **BswServiceDependency**

*Base ARObject*, *[ServiceDependency](#page-210-1)*

<span id="page-210-5"></span>[Assignment](#page-212-0)

[RoleBasedBswModule](#page-210-2) [EntryAssignment](#page-210-2)

<span id="page-210-3"></span>DependencyIdent

*Class* **RoleBasedBswModuleEntryAssignment**

callback).

Service.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

assignedData [RoleBasedData](#page-212-0)

ident BswService

*Note* Collects all dependencies of a software module or component on an AUTOSAR Service related to a

Needs) of this item as well as (optionally) references to additional elements.

<span id="page-210-1"></span>specific item (e.g. an NVRAM Block, a diagnostic event etc.). It defines the quality of service (Service

This information is required for tools in order to generate the related basic software configuration and

context.

SymbolicNameProps 0..1 aggr This attribute can be taken to contribute to the creation of

BswModuleEntries and data defined for a BSW module or cluster to a given ServiceNeeds element.

element.

Point.shortLabel

Dependency.

With this assignment, the role of the callback is mapped to a specific ServiceNeeds element, so that a tool is able to create appropriate configuration values for the module that implements the AUTOSAR

**Table 13.2: BswServiceDependency**

*Note* This class specifies an assignment of a role to a particular BswModuleEntry (usually a configurable

5

— AUTOSAR CONFIDENTIAL —

<span id="page-210-0"></span>**Table 13.1: ServiceDependency**

*Note* Specialization of ServiceDependency in the context of an BswInternalBehavior. It allows to associate

expectedEntry of the module or cluster that requires the

given context. The attribute is required (for example) because different kind of callbacks may be associated with the same ServiceNeeds (e.g. end-notification vs.

The value must be the role name of a configurable function call (usually a callback) as standardized in the Software Specification of the related AUTOSAR Service.

4

assignedEntry [BswModuleEntry](#page-33-1) 1 ref The assigned entry. It should be an implementedEntry or

<span id="page-211-0"></span>role Identifier 1 attr This is the role of the assigned BswModuleEntry in the

**Table 13.3: RoleBasedBswModuleEntryAssignment**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ServiceNeeds.

error-notification).

*Class* **RoleBasedBswModuleEntryAssignment**

*Attribute Type Mul. Kind Note*

*Base ARObject*

212 of 325

for example for an NVRAM Block it is used to distinguish between an mirror block and a ROM default block. Possible values need to be specified on M1 level. This also is intended to support the so called "Signal based Approach" of the DCM. In this use case the name of the involved data element is required. This name shall be taken from the DataElement referenced by the

• **ramBlock** indicates data to be used as a mirror

• **defaultValue** indicates constant data to be used as default in the context of this ServiceNeeds,

• **signalBasedDiagnostics** indicates the Role BasedDataAssignment shall be used for signal

• Permanent RAM Block of an NVRAM Block which shall belong to the same SwcInternal

• In the role signalBasedDiagnostics it has to refer to a VariableDataPrototype in a SenderReceiver

• ROM Block of an NVRAM Block. It shall belong to the same SwcInternalBehavior or Bsw

• In the role signalBasedDiagnostics it has to refer to a ParameterDataPrototype in a Parameter

Behavior or BswInternalBehavior.

Interface or a NvDataInterface.

*Class* **RoleBasedDataAssignment**

Service.

*Base ARObject*

<span id="page-212-1"></span>usedData Element

<span id="page-212-2"></span>usedParameter Element

213 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

tool is able to create the correct access.

*Attribute Type Mul. Kind Note*

*Note* This class specifies an assignment of a role to a particular data object in the SwcInternalBehavior of a

<span id="page-212-3"></span>role Identifier 1 attr This is the role of the assigned data in the given context,

[AutosarVariableRef](#page-270-0) 0..1 aggr The VariableDataPrototype used in this role, e.g.

[AutosarParameterRef](#page-270-1) 0..1 aggr The ParameterDataPrototype used in this role, e.g.

5

— AUTOSAR CONFIDENTIAL —

<span id="page-212-0"></span>software component (or in the BswModuleBehavior of a module or cluster) in the context of an AUTOSAR

With this assignment, the role of the data can be mapped to a specific ServiceNeeds element, so that a

property usedDataElement.

The following values are standardized:

for an NVRAM Block.

based diagnostics.

Internalbehavior.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Interface.

e.g. for an NVRAM Block.

<span id="page-213-1"></span>as a Permanent RAM Block for an NVRAM Block).

1 ref This represents the associated ImplementationDataType.

4

<span id="page-213-2"></span>usedPim PerInstanceMemory 0..1 ref The (untyped) PerInstanceMemory used in this role (e.g.

**Table 13.4: RoleBasedDataAssignment**

*Note* This class specifies an assignment of a role to a particular data type of a software component (or in the BswModuleBehavior of a module or cluster) in the context of an AUTOSAR Service.

<span id="page-213-3"></span>role Identifier 1 attr This is the role of the associated data type in the given

<span id="page-213-0"></span>**Table 13.5: RoleBasedDataTypeAssignment**

*Note* This expresses the abstract needs that a Software Component or Basic Software Module has on the

*Subclasses* BswMgrNeeds, [ComMgrUserNeeds,](#page-221-0) CryptoServiceJobNeeds, [CryptoServiceNeeds,](#page-221-1) *[Diagnostic](#page-222-0)*

model abstracts from the Configuration Parameters of the underlying Basic Software.

**Table 13.6: ServiceNeeds**

Note that several kinds of data assignments are restricted to be used within an SWC

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-213-4"></span>used to calculate the NvBlock size and minimum Ram Mirror size.

This denotes the type of a temporary Ram Block and used internal data structure in case of explicit synchronization with NvMReadRamBlockFromNvM and NvMWriteRamBlockToNvM interface respectively. The type information can be

With this assignment, the role of the data type can be mapped to a specific ServiceNeeds element, so

context.

configuration of an AUTOSAR Service to which it will be connected. "Abstract needs" means that the

*[CapabilityElement](#page-222-0)*, [DltUserNeeds,](#page-222-1) *[DoIpServiceNeeds](#page-223-2)*, [EcuStateMgrUserNeeds,](#page-221-2) [ErrorTracerNeeds,](#page-249-1) [FunctionInhibitionAvailabilityNeeds,](#page-280-1) [FunctionInhibitionNeeds,](#page-223-3) [GlobalSupervisionNeeds,](#page-280-2) [HardwareTest](#page-250-2) [Needs,](#page-250-2) IndicatorStatusNeeds, J1939RmIncomingRequestServiceNeeds, J1939RmOutgoingRequest ServiceNeeds, [NvBlockNeeds,](#page-218-0) SecureOnBoardCommunicationNeeds, [SupervisedEntityCheckpoint](#page-239-2) [Needs,](#page-239-2) [SupervisedEntityNeeds,](#page-220-0) [SyncTimeBaseMgrUserNeeds,](#page-222-2) V2xFacUserNeeds, V2xMUserNeeds,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ServiceMapping

that a tool is able to create the correct access.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

VendorSpecificServiceNeeds *Attribute Type Mul. Kind Note* – – – – –

• temporaryRamBlock [0..1]

[ImplementationData](#page-282-0)

[Type](#page-282-0)

*Class ServiceNeeds* (abstract)

because they need RTE support:

**RoleBasedDataTypeAssignment**

214 of 325

*Class* **RoleBasedDataAssignment**

*Class* **RoleBasedDataTypeAssignment**

*Base ARObject*

used

Implementation DataType

**[constr\_4051] [RoleBasedDataAssignment](#page-212-0) in BSW** d When used in the context of [BswServiceDependency](#page-210-0), the following restriction hold for date references described

• Within [RoleBasedDataAssignment](#page-212-0).[usedDataElement](#page-212-1), only the reference

• Within [RoleBasedDataAssignment](#page-212-0).[usedParameterElement](#page-212-2), only the ref-

erence [AutosarParameterRef](#page-270-1).localParameter is applicable.

• The reference [RoleBasedDataAssignment](#page-212-0).[usedPim](#page-213-2) shall not be set.

<span id="page-214-1"></span>**[TPS\_BSWMDT\_04113] Rule for setting [RoleBasedBswModuleEntryAssign](#page-210-2)[ment](#page-210-2).[role](#page-211-0)** d The value of [RoleBasedBswModuleEntryAssignment](#page-210-2).[role](#page-211-0) cannot arbitrarily set but shall to equal to the [shortName](#page-288-0) of the applicable [BswModuleEntry](#page-33-1) taken from the standardized AUTOSAR [BswModuleEntry](#page-33-1) model (this implies that the [category](#page-281-0) of the [ARPackage](#page-266-1) that owns the [BswModuleEntry](#page-33-1) is set to BLUEPRINT[1](#page-214-2) and the top-most [ARPackage](#page-266-1).[shortName](#page-288-0) is set to AUTOSAR, see also [\[24\]](#page-11-6)). c

The abstract meta-class [ServiceNeeds](#page-213-0) and its more specific child classes are defined in the CommonStructure package of the meta-model. This class hierarchy is

The subsequent tables show those specialized [ServiceNeeds](#page-213-0) which are of interest

Note that several detailed meta-classes for diagnostic capabilities (derived from [Di](#page-222-0)[agnosticCapabilityElement](#page-222-0)) and for diagnostic over IP (derived from [DoIpSer](#page-223-2)[viceNeeds](#page-223-2)) are not shown here, because they are mainly of interest for application

Note that the [ServiceNeeds](#page-213-0) describes only the source data of an abstract dependency. How this is actually traced down to the configuration parameters is specified by the configuration parameters of the dependent modules itself. For a description of this mechanism see [TPS\_ECUC\_02047] under topic "Derived Parameter Definition" in [\[11\]](#page-10-10). To get the complete picture, it should be noted that also other templates can define source data for dependencies, for example the configuration of the COM stack

This information as defined by AUTOSAR for standardized configuration parameters is also called "Upstream Mapping". The Upstream Mapping relevant for BSWMDT is

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[AutosarVariableRef](#page-270-0).[localVariable](#page-271-0) is applicable.

by [RoleBasedDataAssignment](#page-212-0):

c*()*

*[\(RS\\_BSWMD\\_00045\)](#page-18-7)*

for the basic software.

<span id="page-214-0"></span>**13.2 Specific Service Needs**

listed in this document in appendix [C.](#page-306-0)

<span id="page-214-2"></span><sup>1</sup>see [TPS\_STDT\_00033]

215 of 325

shown in the three figures [\(13.3,](#page-215-0) [13.4](#page-216-0) and [13.5\)](#page-217-0).

software. For a detailed description of those refer to [\[6\]](#page-10-5).

depends on information defined via the AUTOSAR System Template.

If a BSW module implements an AUTOSAR Service, it is possible that parts of its own [ServiceNeeds](#page-213-0) are in turn influenced by the [ServiceNeeds](#page-213-0) of the SWCs and BSW modules integrated on an ECU. In this case, the [ServiceNeeds](#page-213-0) of that module must be adjusted at ECU integration time before the initial ECU configuration is set up. For example, the [NvBlockNeeds](#page-218-0) of the Diagnostic Event Manager will be determined in response to the number of diagnostic events on an ECU which are given by the [DiagnosticEventNeeds](#page-243-1) of all integrated SWCs and BSW modules. Since parts of the XML-description of AUTOSAR Services (namely the SWC-part) are generated at integration time anyway, the adjustment of [ServiceNeeds](#page-213-0) can be done in the same

SupervisedEntityNeeds

GlobalSupervisionNeeds

ComMgrUserNeeds

EcuStateMgrUserNeeds

CryptoServiceNeeds

DltUserNeeds

CryptoServiceJobNeeds

SyncTimeBaseMgrUserNeeds

BswMgrNeeds

DoIpServiceNeeds

VendorSpecificServiceNeeds

<span id="page-215-0"></span>**Figure 13.3: Class [ServiceNeeds](#page-213-0) from CommonStructure and some derived classes**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

SecureOnBoardCommunicationNeeds

+ maxCommMode: MaxCommModeEnum

+ algorithmFamily: String [0..1] + algorithmMode: String [0..1] + cryptoKeyDescription: String [0..1] + maximumKeyLength: PositiveInteger [0..1]

+ activateAtStart: Boolean + enableDeactivation: Boolean + expectedAliveCycle: TimeValue + maxAliveCycle: TimeValue + minAliveCycle: TimeValue + toleratedFailedCycles: PositiveInteger

step.

216 of 325

Identifiable ServiceNeeds

AUTOSAR CP Release 4.4.0

«enumeration» MaxCommModeEnum

 none silent full

DiagnosticValueNeeds

DiagnosticCommunicationManagerNeeds + serviceRequestCallbackType: DiagnosticServiceRequestCallbackTypeEnum [0..1]

DiagnosticIoControlNeeds

+ dataLength: PositiveInteger [0..1]

+ didNumber: PositiveInteger [0..1] + fixedLength: Boolean [0..1]

+ didNumber: PositiveInteger [0..1] + freezeCurrentStateSupported: Boolean [0..1] + resetToDefaultSupported: Boolean [0..1] + shortTermAdjustmentSupported: Boolean [0..1]

+ diagnosticValueAccess: DiagnosticValueAccessEnum [0..1]

+ processingStyle: DiagnosticProcessingStyleEnum [0..1]

DiagnosticRoutineNeeds + diagRoutineType: DiagnosticRoutineTypeEnum + ridNumber: PositiveInteger [0..1]

DiagnosticsCommunicationSecurityNeeds

DiagnosticComponentNeeds

DiagnosticResponseOnEventNeeds

DiagnosticControlNeeds

DiagnosticRequestFileTransferNeeds

«enumeration» DiagnosticRoutineTypeEnum

> «enumeration» DiagnosticServiceRequestCallbackTypeEnum requestCallbackTypeManufacturer requestCallbackTypeSupplier

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

 synchronous asynchronous

«enumeration» DiagnosticValueAccessEnum

«enumeration» DiagnosticProcessingStyleEnum processingStyleSynchronous processingStyleAsynchronous processingStyleAsynchronousWithError

**Figure 13.4: Class [ServiceNeeds](#page-213-0) from CommonStructure and derived classes for di-**

— AUTOSAR CONFIDENTIAL —

 readOnly readWrite writeOnly

«enumeration» DiagnosticAudienceEnum

«enumeration» ObdRatioConnectionKindEnum

DiagnosticCapabilityElement + audience: DiagnosticAudienceEnum [0..\*] + diagRequirement: DiagRequirementIdString [0..1] + securityAccessLevel: PositiveInteger [0..1]

SwcServiceDependency

ServiceNeeds

+serviceNeeds 1

AtpStructureElement Identifiable ServiceDependency

Identifiable

 development manufacturing afterSales supplier aftermarket

<span id="page-216-0"></span> apiUse observer

**agnosis use cases**

217 of 325

AUTOSAR CP Release 4.4.0

+currentValue 0..1

FunctionInhibitionNeeds

DiagnosticEventNeeds

+inhibitingFid 0..1 +deferringFid 0..\* +inhibitingSecondaryFid 0..\*

DiagnosticEventManagerNeeds

DiagnosticEnableConditionNeeds + initialStatus: EventAcceptanceStatusEnum [0..1]

DiagnosticStorageConditionNeeds + initialStatus: StorageConditionStatusEnum [0..1]

DtcStatusChangeNotificationNeeds + dtcFormatType: DtcFormatTypeEnum [0..1]

WarningIndicatorRequestedBitNeeds

DiagnosticOperationCycleNeeds + operationCycle: OperationCycleTypeEnum [0..1] + operationCycleAutomaticEnd: Boolean [0..1] + operationCycleAutostart: Boolean [0..1]

> «enumeration» EventAcceptanceStatusEnum eventAcceptanceEnabled eventAcceptanceDisabled

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

«enumeration» OperationCycleTypeEnum

 ignition obdDcy warmup power time other

DiagnosticEventInfoNeeds

+ considerPtoStatus: Boolean [0..1] + dtcKind: DtcKindEnum [0..1] + obdDtcNumber: PositiveInteger [0..1] + prestoredFreezeframeStoredInNvm: Boolean [0..1] + reportBehavior: ReportBehaviorEnum [0..1] + udsDtcNumber: PositiveInteger [0..1] + usesMonitorData: Boolean [0..1]

+ dtcKind: DtcKindEnum [0..1] + obdDtcNumber: PositiveInteger [0..1] + udsDtcNumber: PositiveInteger [0..1]

DiagnosticCapabilityElement + audience: DiagnosticAudienceEnum [0..\*] + diagRequirement: DiagRequirementIdString [0..1] + securityAccessLevel: PositiveInteger [0..1]

> «enumeration» DtcFormatTypeEnum

«enumeration» ReportBehaviorEnum

 obd uds j1939

**agnosis use cases**

218 of 325

<span id="page-217-0"></span> reportAfterInit reportBeforeInit

SwcServiceDependency

ServiceNeeds

+serviceNeeds 1

AtpStructureElement Identifiable ServiceDependency

Identifiable

«enumeration» DtcKindEnum emissionRelatedDtc nonEmmissionRelatedDtc

**Figure 13.5: Class [ServiceNeeds](#page-213-0) from CommonStructure and derived classes for di-**

— AUTOSAR CONFIDENTIAL —

«enumeration» StorageConditionStatusEnum eventStorageEnabled eventStorageDisabled

*Class* **NvBlockNeeds**

calcRamBlock

checkStatic BlockId

cyclicWriting Period

ramBlockStatus Control

resistantTo ChangedSw

selectBlockFor FirstInitAll

storeAt Shutdown

store Emergency

useAuto ValidationAt ShutDown

219 of 325

useCRCComp Mechanism

Crc

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

[RamBlockStatusControl](#page-219-0)

[ReliabilityEnum](#page-219-1)

[Enum](#page-219-0)

reliability [NvBlockNeeds](#page-219-1)

*Note* Specifies the abstract needs on the configuration of a single NVRAM Block. *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

<span id="page-218-0"></span>[Boolean](#page-272-0) 0..1 attr Defines if CRC (re)calculation for the permanent RAM

[Boolean](#page-272-0) 0..1 attr Defines if the Static Block Id check shall be enabled.

nDataSets PositiveInteger 0..1 attr Number of data sets to be provided by the NVRAM

nRomBlocks PositiveInteger 0..1 attr Number of ROM Blocks to be provided by the NVRAM

readonly [Boolean](#page-272-0) 0..1 attr True: data of this NVRAM Block are write protected for

restoreAtStart [Boolean](#page-272-0) 0..1 attr Defines whether the associated RAM Block shall be

storeCyclic [Boolean](#page-272-0) 0..1 attr Defines whether or not the associated RAM Block shall

storeImmediate [Boolean](#page-272-0) 0..1 attr Defines whether or not the associated RAM Block shall

writeOnlyOnce [Boolean](#page-272-0) 0..1 attr Defines write protection after first write:

[TimeValue](#page-304-0) 0..1 attr This represents the period for cyclic writing of NvData to

Block is required.

store the associated RAM Block.

This is the total number of ROM Blocks and RAM Blocks.

manager for this block. Please note that these multiple

ROM Blocks are given in a contiguous area.

normal operation (but protection can be disabled)

resistant to configuration changes (true) or not (false). For details how to handle initialization in the latter case,

implicitly restored during startup by the basic software.

implicitly stored during shutdown by the basic software.

be implicitly stored periodically by the basic software.

be implicitly stored in case of ECU failure (e.g. loss of power) by the basic software. If the attribute store Emergency is set to true the associated RAM Block shall

be implicitly stored immediately during or after execution of the according SW-C RunnableEntity by the basic

compared during a write job with the CRC which was calculated during the last successful read or write job in

true: This block is prevented from being changed/erased or being replaced with the default ROM data after first

order to skip unnecessary NVRAM writings.

initialization by the software-component.

false: No such restriction.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1 attr This attribute defines how the management of the RAM

0..1 attr Reliability against data loss on the non-volatile medium.

please refer to the NVRAM specification.

block in the NvM\_FirstInitAll() function.

be configured to have immediate priority.

manager for this block.

Block status is controlled.

false: no restriction

[Boolean](#page-272-0) 0..1 attr Defines whether an NVRAM Block shall be treated

[Boolean](#page-272-0) 0..1 attr If this attribute is set to true the NvM shall process this

[Boolean](#page-272-0) 0..1 attr Defines whether or not the associated RAM Block shall be

[Boolean](#page-272-0) 0..1 attr Defines whether or not the associated RAM Block shall

software.

[Boolean](#page-272-0) 0..1 attr If set to true the RAM Block shall be auto validated during shutdown phase.

[Boolean](#page-272-0) 0..1 attr If set to true the CRC of the RAM Block shall be

5

— AUTOSAR CONFIDENTIAL —

application point of view. It has to be provided in "number

4

<span id="page-219-1"></span>**Table 13.7: NvBlockNeeds**

<span id="page-219-2"></span>**Table 13.8: NvBlockNeedsReliabilityEnum**

**Table 13.9: NvBlockNeedsWritingPriorityEnum**

*Note* This enumeration type defines options for how the management of the ramBlock status is controlled.

api The ramBlock status is controlled via service interface by usage of the SetRamBlockStatus operation.

<span id="page-219-0"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Note* Specifies the priority of writing this block in case of concurrent requests to write other blocks.

NVRAM Block.

These requirements give only a relative indication, for example on the required degree of redundancy

They do, however, not specify by which means (e.g. software or hardware) the reliability is actually

of write access per year".

0..1 attr Requires the priority of writing this block in case of concurrent requests to write other blocks.

PositiveInteger 0..1 attr Provides the amount of updates to this block from the

writeVerification [Boolean](#page-272-0) 0..1 attr Defines if Write Verification shall be enabled for this

*Class* **NvBlockNeeds**

writingPriority [NvBlockNeedsWriting](#page-219-2)

[PriorityEnum](#page-219-2)

*Enumeration* **NvBlockNeedsReliabilityEnum**

for storage.

achieved.

errorCorrection Errors shall be corrected

errorDetection Errors shall be detected

*Literal Description*

*Literal Description*

*Literal Description*

220 of 325

high Writing priority is high.

low Writing priority is low.

medium Writing priority is medium.

*Enumeration* **RamBlockStatusControlEnum**

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds *Note* Reliability against data loss on the non-volatile medium.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=0

*Package* M2::AUTOSARTemplates::SWComponentTemplate::NvBlockComponent

noProtection Data need not to be handled with protection

*Enumeration* **NvBlockNeedsWritingPriorityEnum**

writing Frequency

4

<span id="page-220-1"></span>**Table 13.10: RamBlockStatusControlEnum**

*Note* Maximum bus communication mode required by a user of the Communication Manager Service.

<span id="page-220-0"></span>**Table 13.11: MaxCommModeEnum**

*Note* Specifies the abstract needs on the configuration of the Watchdog Manager for one specific Supervised

activateAtStart [Boolean](#page-272-0) 1 attr True/false: supervision activation status of Supervised

maxAliveCycle [TimeValue](#page-304-0) 1 attr Maximum cycle time of alive trigger of this Supervised

minAliveCycle [TimeValue](#page-304-0) 1 attr Minimum cycle time of alive trigger of this Supervised

5

— AUTOSAR CONFIDENTIAL —

Entity shall be enabled/disabled at start.

\* ref This reference indicates the checkpoints belonging to the

supervision of this SupervisedEntity

**Tags:** vh.latestBindingTime=preCompileTime

false: software-component shall be not allowed to deactivate supervision of this SupervisedEntity

Supervised Entity.

Entity (in seconds).

Entity (in seconds).

Entity (in seconds).

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[Boolean](#page-272-0) 1 attr True: software-component shall be allowed to deactivate

[TimeValue](#page-304-0) 1 attr Expected cycle time of alive trigger of this Supervised

**Stereotypes:** atpVariation

nvRamManager The ramBlock status is controlled exclusively by the Nv Ram Manager.

**Tags:** atp.EnumerationValue=1

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

<span id="page-220-2"></span>[CheckpointNeeds](#page-239-2)

silent Silent communication is requested: Only listening but not "talking".

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

*Enumeration* **RamBlockStatusControlEnum**

*Enumeration* **MaxCommModeEnum**

full Full communication is requested.

none No communication is requested.

*Class* **SupervisedEntityNeeds**

Entity.

checkpoints [SupervisedEntity](#page-239-2)

enable Deactivation

expectedAlive Cycle

221 of 325

*Literal Description*

SupervisedEntity which shall be tolerated until the supervision status of the SupervisedEntity is set to WDGM\_ALIVE\_EXPIRED (see SWS WdgM for more

Note that this value has to be recalculated with respect to the WdgM's own cycle time for ECU configuration.

4

<span id="page-221-0"></span>**Table 13.12: SupervisedEntityNeeds**

<span id="page-221-2"></span>**Table 13.13: ComMgrUserNeeds**

*Note* Specifies the abstract needs on the configuration of the ECU State Manager for one "user". This class

<span id="page-221-1"></span>**Table 13.14: EcuStateMgrUserNeeds**

algorithmFamily [String](#page-293-3) 0..1 attr This attribute represents a description of the family (e.g.

**Table 13.15: CryptoServiceNeeds**

— AUTOSAR CONFIDENTIAL —

algorithmMode [String](#page-293-3) 0..1 attr This meta-class has the ability to represent a crypto

*Note* Specifies the needs on the configuration of the CryptoServiceManager for one ConfigID (see

*Note* Specifies the abstract needs on the configuration of the Communication Manager for one "user".

PositiveInteger 1 attr Number of consecutive failed alive cycles for this

details).

[MaxCommModeEnum](#page-220-1) 1 attr Maximum communication mode requested by this ComM user.

currently contains no attributes. Its name can be regarded as a symbol identifying the user from the

Specification AUTOSAR\_SWS\_CSM.doc). An instance of this class is used to find out which ports of a

service use case.

service use case.

service use case.

configuration. Unit: bit.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

PositiveInteger 0..1 attr The maximum length of a cryptographic key, that is used

[String](#page-293-3) 0..1 attr This attribute allows for a verbal description of the

AES) of crypto algorithm implemented by the crypto

applicable cryptographic key. The goal is to pass a hint for the integrator about how to treat the corresponding

by the software-component or module for this

*Class* **SupervisedEntityNeeds**

*Class* **ComMgrUserNeeds**

*Class* **EcuStateMgrUserNeeds**

*Class* **CryptoServiceNeeds**

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

software-component belong to this ConfigID.

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

viewpoint of the component or module which owns this class. *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

toleratedFailed Cycles

maxComm Mode

cryptoKey Description

maximumKey Length

222 of 325

*Class* **DltUserNeeds**

<span id="page-222-1"></span>SessionId.

specification.

*Class* **SyncTimeBaseMgrUserNeeds**

port specification.

*Class DiagnosticCapabilityElement* (abstract)

DiagRequirementId

audience DiagnosticAudience Enum

String

diag Requirement

223 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

This class currently contains no attributes.

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

WarningIndicatorRequestedBitNeeds *Attribute Type Mul. Kind Note*

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

*Note* This meta-class specifies the needs on the configuration of the Diagnostic Log and Trace module for one

<span id="page-222-2"></span>**Table 13.16: DltUserNeeds**

*Note* Specifies the needs on the configuration of the Synchronized Time-base Manager for one time-base.

<span id="page-222-0"></span>**Table 13.17: SyncTimeBaseMgrUserNeeds**

*Note* This class identifies the capability to provide generic information about diagnostic capabilities

*Subclasses* [DiagnosticCommunicationManagerNeeds,](#page-234-0) [DiagnosticComponentNeeds,](#page-275-2) DiagnosticControlNeeds,

DiagnosticEnableConditionNeeds, DiagnosticEventInfoNeeds, DiagnosticEventManagerNeeds, [DiagnosticEventNeeds,](#page-243-1) [DiagnosticIoControlNeeds,](#page-233-0) DiagnosticOperationCycleNeeds, DiagnosticRequest FileTransferNeeds, DiagnosticResponseOnEventNeeds, [DiagnosticRoutineNeeds,](#page-232-0) DiagnosticStorage ConditionNeeds, [DiagnosticUploadDownloadNeeds,](#page-237-1) [DiagnosticValueNeeds,](#page-231-0) [DiagnosticsCommunication](#page-233-1) [SecurityNeeds,](#page-233-1) DtcStatusChangeNotificationNeeds, ObdControlServiceNeeds, [ObdInfoServiceNeeds,](#page-285-1) ObdMonitorServiceNeeds, [ObdPidServiceNeeds,](#page-285-2) ObdRatioDenominatorNeeds, ObdRatioServiceNeeds,

\* attr This specifies the intended audience for the diagnostic

0..1 attr This denotes the requirement identifier to which the object

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

can be linked to.

obsolete.

5

— AUTOSAR CONFIDENTIAL —

object. Note that this is not only for the documentation but also subsequent audience specific implementation.

Note that with the implementation of a generic tracing concept in AUTOSAR this attribute might become

An instance of this class is used to find out which PortPrototypes of an AtomicSwComponentType belong to this SessionId in order to group the request and response PortPrototypes of the same SessionId. The actual SessionId value is stored in the PortDefinedArgumentValue of the respective PortPrototype

This class currently contains no attributes. An instance of this class is used to find out which ports of a software-component belong to this time-base in order to group the request and response ports of the same time-base. The actual time-base value is stored in the PortDefinedArgumentValue of the respective

touched by the diagnostic object. The higher the level the

This level shall be mapped to the security level in the

more relevance for the security exists.

4

<span id="page-223-3"></span>**Table 13.18: DiagnosticCapabilityElement**

*Note* Specifies the abstract needs on the configuration of the Function Inhibition Manager for one Function

<span id="page-223-2"></span>**Table 13.19: FunctionInhibitionNeeds**

*Subclasses* DoIpActivationLineNeeds, DoIpGidNeeds, DoIpGidSynchronizationNeeds, DoIpPowerModeStatus

**Table 13.20: DoIpServiceNeeds**

This chapter describes the usage of the specific meta-classes derived from [Service-](#page-213-0)[Needs](#page-213-0) within a Basic Software Module. The meta-class [NvBlockNeeds](#page-218-0) is used to define requirements to configure the NVRAM Manager Service. There are several use cases how a Basic Software Module can interact with the NVRAM Manager

Scenario: a Basic Software Module is using an an NvBlock with a Permanent

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**[TPS\_BSWMDT\_04116] Setup for Nvm Use Case: Permanent RAM Block** d

PositiveInteger 0..1 attr This attribute denotes the level of security which is

ECU.

Identifier (FID). This class currently contains no attributes. Its name can be regarded as a symbol identifying the FID from the viewpoint of the component or module which owns this class.

Needs, DoIpRoutingActivationAuthenticationNeeds, DoIpRoutingActivationConfirmationNeeds, Further

*Class DiagnosticCapabilityElement* (abstract)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Note* This represents an abstract base class for ServiceNeeds related to DoIP. *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

service. Each use case is discussed in a separate sub-chapter.

<span id="page-223-1"></span>**13.2.1.1 Nvm Use Case: Permanent RAM Block**

*Attribute Type Mul. Kind Note* – – – – –

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

*Class* **FunctionInhibitionNeeds**

*Class DoIpServiceNeeds* (abstract)

ActionByteNeeds

<span id="page-223-0"></span>**13.2.1 NvM Service Dependencies**

**ServiceNeeds kind [NvBlockNeeds](#page-218-0)**

<span id="page-223-4"></span>RAM Block.

224 of 325

*Attribute Type Mul. Kind Note* – – – – –

securityAccess Level

For every used [BswModuleEntry](#page-33-1) provided by the NvM it is necessary to create a [RoleBasedBswModuleEntryAssignment](#page-210-2) and set the value of the attribute [role](#page-211-0) of the [RoleBasedBswModuleEntryAssignment](#page-210-2) to the name of the used standardized [BswModuleEntry](#page-33-1). The following [BswModuleEntry](#page-33-1)s shall (i.e.

lower multiplicity > 0) or can (lower multiplicity = 0) be used in this context:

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

• ramBlock [1]

225 of 325

• NvM\_SetBlockProtection [0..1]

• NvM\_SetRamBlockStatus [0..1]

• NvM\_SetBlockLockStatus [0..1]

• InitBlockCallbackFunction [0..1]

• NvM\_SingleBlockCallbackFunction [0..1]

of the [RoleBasedDataAssignment](#page-212-0) shall be set to ramBlock.

[BasedDataAssignment](#page-212-0) shall be set to defaultValue.

Therefore, the following roles are applicable:

[RoleBasedDataAssignment](#page-212-0) shall be created that refers to the [Variable-](#page-102-0)[DataPrototype](#page-102-0) in the role [usedDataElement](#page-212-1). The value of the attribute [role](#page-212-3)

Optionally, it is possible to create an additional [RoleBasedDataAssignment](#page-212-0) to a [ParameterDataPrototype](#page-102-2) in the role [usedParameterElement](#page-212-2). The value of the [ParameterDataPrototype](#page-102-2) is then taken as the initial or default value for the NvBlock. In this case the value of the attribute [role](#page-212-3) of the [Role-](#page-212-0)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• NvM\_InvalidateNvBlock [0..1]

• NvM\_RestoreBlockDefaults [0..1]

• NvM\_RestorePRAMBlockDefaults [0..1]

• defaultValue [0 .. 1]

[SWS\_NvM\_00736], and [SWS\_NvM\_00737].

<span id="page-225-0"></span>**13.2.1.2 Nvm Use Case: Temporary RAM Block**

**RoleBasedBswModuleEntryAssignment** valid roles:

• NvM\_RestoreBlockDefaults [0..1]

For more information please refer to [SWS\_NvM\_00734], [SWS\_NvM\_00735],

Scenario: a Basic Software Module is using some NV blocks with a Tempo-

For every used [BswModuleEntry](#page-33-1) provided by the NvM it is necessary to create a [RoleBasedBswModuleEntryAssignment](#page-210-2) and set the value of the attribute [role](#page-211-0) of the [RoleBasedBswModuleEntryAssignment](#page-210-2) to the name of the used standardized [BswModuleEntry](#page-33-1). The following [BswModuleEntry](#page-33-1)s shall (i.e.

lower multiplicity > 0) or can (lower multiplicity = 0) be used in this context:

**[TPS\_BSWMDT\_04117] Setup for Nvm Use Case: Temporary RAM Block** d

**RoleBasedDataTypeAssignment**

**ServiceNeeds kind [NvBlockNeeds](#page-218-0)**

• NvM\_ReadBlock [0..1]

• NvM\_WriteBlock [0..1]

• NvM\_EraseNvBlock [0..1]

• NvM\_SetDataIndex [0..1]

• NvM\_GetDataIndex [0..1]

• NvM\_GetErrorStatus [0..1]

• NvM\_CancelJobs [0..1]

226 of 325

• NvM\_InvalidateNvBlock [0..1]

• NvM\_SetBlockProtection [0..1]

• NvM\_SetRamBlockStatus [0..1]

• NvM\_SetBlockLockStatus [0..1]

• InitBlockCallbackFunction [0..1]

• NvM\_SingleBlockCallbackFunction [0..1]

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

N/A

<span id="page-225-1"></span>rary RAM Block.

c*()*

[RoleBasedDataAssignment](#page-212-0) may be created that refers to a [ParameterDat](#page-102-2)[aPrototype](#page-102-2) in the role [usedParameterElement](#page-212-2). The value of the [Parame](#page-102-2)[terDataPrototype](#page-102-2) is then taken as the initial or default value for the NvBlock. In this case the value of the attribute [role](#page-212-3) of the [RoleBasedDataAssignment](#page-212-0)

This denotes the type of the temporary Ram Block. The type information can be

<span id="page-226-1"></span>**[constr\_4088] Existence of [RoleBasedDataTypeAssignment](#page-213-1).[role](#page-213-3) vs. [Role-](#page-212-0)[BasedDataAssignment](#page-212-0).[role](#page-212-3)** d The usage of a [RoleBasedDataTypeAssignment](#page-213-1) with attribute [role](#page-213-3) set to the value temporaryRamBlock is only allowed if **no** [Role-](#page-212-0)[BasedDataAssignment](#page-212-0) defined with attribute [role](#page-212-3) set to value defaultValue ex-

The rationale for [\[constr\\_4088\]](#page-226-1) is that the existence of a [RoleBasedDataAssign](#page-212-0)[ment](#page-212-0) would already provide sufficient information for the intended purpose. The parallel existence of a [RoleBasedDataTypeAssignment](#page-213-1) is therefore fully redundant and

Scenario: a Basic Software Module is using some NV blocks where the RAM Block is synchronized by means of explicit synchronizatin using the mirror interfaces.

<span id="page-226-2"></span>**[TPS\_BSWMDT\_04118] Setup for Nvm Use Case: RAM Block synchronised with**

lower multiplicity > 0) or can (lower multiplicity = 0) be used in this context:

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

For every used [BswModuleEntry](#page-33-1) provided by the NvM it is necessary to create a [RoleBasedBswModuleEntryAssignment](#page-210-2) and set the value of the attribute [role](#page-211-0) of the [RoleBasedBswModuleEntryAssignment](#page-210-2) to the name of the used standardized [BswModuleEntry](#page-33-1). The following [BswModuleEntry](#page-33-1)s shall (i.e.

**RoleBasedDataAssignment**

shall be set to defaultValue.

• defaultValue [0 .. 1]

• temporaryRamBlock [0 .. 1]

ists in the owning [BswServiceDependency](#page-210-0). c*()*

**RoleBasedBswModuleEntryAssignment** valid roles:

could only lead to potential inconsistencies.

• NvM\_ReadBlock [0..1]

• NvM\_WriteBlock [0..1]

**explicit synchronization** d

227 of 325

**RoleBasedDataTypeAssignment**

c*()*

Therefore, the following roles are applicable:

used to calculate the NVRAM block. [\[constr\\_4088\]](#page-226-1) applies.

<span id="page-226-0"></span>**13.2.1.3 Nvm Use Case: RAM Block with explicit synchronization**

• NvM\_RestoreBlockDefaults [0..1]

• NvM\_RestorePRAMBlockDefaults [0..1]

• NvM\_EraseNvBlock [0..1]

• NvM\_ReadPRAMBlock [0..1]

• NvM\_WritePRAMBlock [0..1]

• NvM\_SetDataIndex [0..1]

• NvM\_GetDataIndex [0..1]

• NvM\_GetErrorStatus [0..1]

• NvM\_CancelJobs [0..1]

shall be set to defaultValue.

• defaultValue [0 .. 1]

ror size. [\[constr\\_4088\]](#page-226-1) applies.

• temporaryRamBlock [0 .. 1]

**RoleBasedDataTypeAssignment**

228 of 325

Therefore, the following roles are applicable:

**RoleBasedDataAssignment**

• NvM\_SetBlockProtection [0..1]

• NvM\_SetRamBlockStatus [0..1]

• NvM\_SetBlockLockStatus [0..1]

• InitBlockCallbackFunction [0..1]

• NvM\_ReadRamBlockFromNvm [1]

• NvM\_WriteRamBlockToNvm [1]

• NvM\_SingleBlockCallbackFunction [0..1]

[RoleBasedDataAssignment](#page-212-0) may be created that refers to a [ParameterDat](#page-102-2)[aPrototype](#page-102-2) in the role [usedParameterElement](#page-212-2). The value of the [Parame](#page-102-2)[terDataPrototype](#page-102-2) is then taken as the initial or default value for the NvBlock. In this case the value of the attribute [role](#page-212-3) of the [RoleBasedDataAssignment](#page-212-0)

This denotes the type of the internal data structure synchronized with NvMRead-RamBlockFromNvM and NvMWriteRamBlockToNvM interface. The type information can be used to calculate the NVRAM block size and minimum RAM Mir-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• NvM\_InvalidateNvBlock [0..1]

c*()*

<span id="page-228-0"></span>**13.2.2 Diagnostic Service Dependency**

<span id="page-228-1"></span>**13.2.2.1 Function Inhibition Needs**

**sion**

**read function permission** d

**RoleBasedDataAssignment**

**read function permission** d

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

229 of 325

[ServiceNeeds](#page-213-0) within a Basic Software Module.

to configure the Function Inhibition Manager.

**ServiceNeeds kind** [FunctionInhibitionNeeds](#page-223-3)

**RoleBasedBswModuleEntryAssignment** valid roles:

• FiM\_GetFunctionPermission [1]

**or unavailable events**

related to the AUTOSAR Function Inhibition Manager, see [\[25\]](#page-11-7)).

This chapter describes the usage of the specific diagnostic meta-classes derived from

The meta-class [FunctionInhibitionNeeds](#page-223-3) is used to define requirements in order

A [BswInternalBehavior](#page-64-0) may provide several [FunctionInhibitionNeeds](#page-223-3) elements, each defines the requirements related to one function inhibition ID (for the terms

**13.2.2.1.1 Function Inhibition Manager Service use Case: read function permis-**

<span id="page-228-2"></span>**[TPS\_BSWMDT\_04119] Setup for Function Inhibition Manager Service use Case:**

Scenario: a Basic Software Module reads the function permission from FiM in

**13.2.2.1.2 Function Inhibition Manager Service use Case: react on suppressed**

<span id="page-228-3"></span>**[TPS\_BSWMDT\_04167] Setup for Function Inhibition Manager Service use Case:**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

order to enable or disable a functionality. In this case the following setup apply:

Scenario: a Basic Software Module wants to react on suppressed or unavailable events and disable the permission to run for a FID. In this case, the following setup

Note: for variant coding [ClientServerInterface](#page-272-1), ControlFunctionAvailable is used to deactivate a certain functionality (e.g. to set the FID to not available).

The meta-classes [DiagnosticEventNeeds](#page-243-1) is used to define requirements in order

An [BswInternalBehavior](#page-64-0) may provide several [DiagnosticEventNeeds](#page-243-1) elements that each defines the requirements related to one diagnostic monitor. (For the

**13.2.2.2.1 Dem Service Use Case: diagnostic monitor, debouncing by Dem**

Scenario: a Basic Software Module implements a Diagnostic Monitor. The debouncing of the failure condition shall be configured and processed by the Dem. In this

**[TPS\_BSWMDT\_04120] Basic Software Module implements a Diagnostic**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

terms related to the AUTOSAR Diagnostic Event Manager see [\[26\]](#page-11-8)).

**ServiceNeeds kind** [FunctionInhibitionAvailabilityNeeds](#page-280-1)

**RoleBasedBswModuleEntryAssignment** valid roles:

• FiM\_SetFunctionAvailable [1]

For more information please refer to [SWS\_Fim\_00106].

to configure the Diagnostic Event Manager Service.

**ServiceNeeds kind** [DiagnosticEventNeeds](#page-243-1)

• Dem\_SetEventStatus [1]

• Dem\_GetEventStatus [0..1]

**RoleBasedBswModuleEntryAssignment** valid roles:

• Dem\_ResetEventDebounceStatus [0..1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

<span id="page-229-0"></span>**13.2.2.2 Diagnostic Event Needs**

<span id="page-229-1"></span>case the following setup apply:

**Monitor** d

230 of 325

applies:

N/A

N/A

c*()*

• Dem\_GetEventFailed [0..1]

• Dem\_GetEventTested [0..1]

• Dem\_GetDTCOfEvent [0..1]

• Dem\_SetEventDisabled [0..1]

• InitMonitorForEvent [0..1]

• DemClearEventAllowed [0..1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

**ware Shutdown**

**RoleBasedPortAssignment** valid roles:

<span id="page-230-0"></span>**13.2.2.3 Diagnostic Communication Needs**

**RoleBasedDataAssignment**

**RepresentedPortGroups**

**ServiceNeeds kind** [DiagnosticComponentNeeds](#page-275-2)

• DemTriggerOnComponentStatus [1]

N/A

N/A

**shutdown** d

N/A

N/A

c*()*

tions.

231 of 325

c*()*

• DemTriggerOnEventStatus [0..1]

**13.2.2.2.2 Service Use Case: Basic Software Module implements a Hard-**

Scenario: when a hardware component is detected as being defective, the Dem shall

**[TPS\_BSWMDT\_04139] Dem Use Case: Bsw Module implements a hardware**

The meta-class [DiagnosticValueNeeds](#page-231-0) is used to define requirements in order to configure the Diagnostic Communication Manager Service as well as the Diagnostic Event Manager Service. The DcM and Dem can access local values via callback func-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-230-1"></span>inform the Bsw Module which is responsible for executing a hardware-shutdown.

aggregated within BswModuleDependency.

from the OEM or from a standardization body.

provided for this particular PID signal.

0..1 attr This attribute controls whether the data can be read and written or whether it is to be handled read-only.

0..1 attr This attribute controls whether interaction requires the

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-231-2"></span>the result of the request.

This attribute represents the length of data (in bytes)

This allows to predefine the DID number if the responsible function developer has received a particular requirement

software-component to react synchronously on a request or whether it processes the request in background but still the DCM has to issue the call again to eventually obtain

The attribute [DiagnosticValueNeeds](#page-231-0).[diagnosticValueAccess](#page-231-1) of type [Diag](#page-231-2)[nosticValueAccessEnum](#page-231-2) allows for distinguishing between current values to read diagnostic information (readOnly) and data elements which are additionally classified

*Note* Specifies the general needs on the configuration of the Diagnostic Communication Manager (DCM)

conventions) are specified in the related software specifications (SWS). *Base ARObject*, *[DiagnosticCapabilityElement](#page-222-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[Service](#page-213-0)*

dataLength PositiveInteger 0..1 attr This attribute is applicable only if the ServiceNeed is

didNumber PositiveInteger 0..1 attr This represents a Data identifier for the diagnostic value.

fixedLength [Boolean](#page-272-0) 0..1 attr This attribute controls whether the data length of the data

**Table 13.21: DiagnosticValueNeeds**

*Note* Defines the access of the configured diagnostic current values which will be used by the Dem or Dcm

readOnly The access to the data element is limited to read-only. This is typically used to read-out diagnostic

readWrite The value of the diagnostic data element is classified as configurable (read and write access is

writeOnly The access to the data element is limited to write-only. This supports the use case where the Dcm just writes data to the application software without the intention to read it back,

**Table 13.22: DiagnosticValueAccessEnum**

— AUTOSAR CONFIDENTIAL —

is fixed.

<span id="page-231-0"></span>which are not related to a particular item (e.g. a PID). The main use case is the mapping of service ports

In the case of using a sender receiver communicated value, the related value shall be taken via assigned

In case of using a client/server communicated value, the related value shall be communicated via the port referenced by asssignedPort. The details of this communication (e.g. appropriate naming

as configurable (readWrite).

*Class* **DiagnosticValueNeeds**

*[Needs](#page-213-0)*

[Enum](#page-231-2)

processingStyle [DiagnosticProcessing](#page-232-1) [StyleEnum](#page-232-1)

*Enumeration* **DiagnosticValueAccessEnum**

module.

possible).

*Literal Description*

232 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

information (e.g. current values). **Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

<span id="page-231-1"></span>diagnosticValue Access

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

Data in the role "signalBasedDiagnostics".

*Attribute Type Mul. Kind Note*

[DiagnosticValueAccess](#page-231-2)

to the DCM which are not related to a particular item.

*Enumeration* **DiagnosticProcessingStyleEnum**

*Literal Description*

processingStyle Asynchronous

processingStyle AsynchronousWith

processingStyle Synchronous

ping the routine.

diagRoutine Type

233 of 325

*Class* **DiagnosticRoutineNeeds**

*[Needs](#page-213-0)*

[Enum](#page-232-2)

Error

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

[DiagnosticRoutineType](#page-232-2)

*Enumeration* **DiagnosticRoutineTypeEnum**

*Literal Description*

Dcm which are not related to a particular item.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds *Note* This enumerator specifies the different types of diagnostic routines.

**Tags:** atp.EnumerationValue=0

again to eventually obtain the result of the request.

*Note* This meta-class represents the ability to define the processing style of diagnostic requests.

again to eventually obtain the result of the request or handle error code.

The software-component is supposed to react synchronously on the request.

**Table 13.23: DiagnosticProcessingStyleEnum**

The meta-class [DiagnosticRoutineNeeds](#page-232-0) is used to define requirements to configure the Diagnostic Communication Manager Service. A Basic Software Module may provide [BswModuleEntry](#page-33-1)s (for example, "start", "stop", and "RequestResults"). The [BswModuleEntry](#page-33-1)s correspond to the diagnostic service RoutineControl for one routine identifier. The enumeration parameter [DiagnosticRoutineType-](#page-232-2)[Enum](#page-232-2) is used to define whether the diagnostic server or client is responsible for stop-

*Note* Specifies the general needs on the configuration of the Diagnostic Communication Manager (Dcm) which

*Base ARObject*, *[DiagnosticCapabilityElement](#page-222-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[Service](#page-213-0)*

ridNumber PositiveInteger 0..1 attr This represents a routine identifier for the diagnostic

**Table 13.24: DiagnosticRoutineNeeds**

asynchronous This indicates that the diagnostic server is not blocked while the diagnostic routine is running.

5

— AUTOSAR CONFIDENTIAL —

are not related to a particular item (e.g. a PID). The main use case is the mapping of service ports to the

routine.

<span id="page-232-0"></span>1 attr This denotes the type of diagnostic routine which is implemented by the referenced server port.

<span id="page-232-2"></span>OEM or from a standardization body.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

This allows to predefine the RID number if the a function developer has received a particular requirement from the

<span id="page-232-1"></span>The software-component processes the request in background but still the Dcm has to issue the call

The software-component processes the request in background but still the Dcm has to issue the call

access to the current value via signalBasedDiagnostics.

This allows to predefine the DID number if the a function developer has received a particular requirement from the

OEM or from a standardization body.

Default operation in the service interface.

temporarily setting of I/O value to a specific value

temporary freezing of I/O value.

<span id="page-233-1"></span>provided by the diagnostic tester.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

4

synchronous This indicates that the diagnostic routine blocks the diagnostic server in the ECU while the routine is

<span id="page-233-0"></span>**Table 13.25: DiagnosticRoutineTypeEnum**

The meta-class [DiagnosticIoControlNeeds](#page-233-0) is used to define requirements to con-

*Note* Specifies the general needs on the configuration of the Diagnostic Communication Manager (DCM)

*Base ARObject*, *[DiagnosticCapabilityElement](#page-222-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[Service](#page-213-0)*

currentValue [DiagnosticValueNeeds](#page-231-0) 0..1 ref Reference to the DiagnosticValueNeeds indicating the

didNumber PositiveInteger 0..1 attr This represents a Data identifier for the diagnostic value.

**Table 13.26: DiagnosticIoControlNeeds**

*Note* This meta-class represents the needs of a software-component to verify the access to security level via

**Table 13.27: DiagnosticsCommunicationSecurityNeeds**

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *[DiagnosticCapabilityElement](#page-222-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[Service](#page-213-0)*

which are not related to a particular item (e.g. a PID). The main use case is the mapping of service ports

[Boolean](#page-272-0) 0..1 attr This attribute determines, if the referenced port supports

[Boolean](#page-272-0) 0..1 attr This represents a flag for the existence of the ResetTo

[Boolean](#page-272-0) 0..1 attr This attribute determines, if the referenced port supports

*Enumeration* **DiagnosticRoutineTypeEnum**

running.

*Class* **DiagnosticIoControlNeeds**

*[Needs](#page-213-0)*

freezeCurrent StateSupported

resetToDefault Supported

shortTerm Adjustment Supported

234 of 325

**Tags:** atp.EnumerationValue=1

figure the Diagnostic Communication Manager Service.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticsCommunicationSecurityNeeds**

*Attribute Type Mul. Kind Note* – – – – –

diagnostic services.

*[Needs](#page-213-0)*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

to the Dcm which are not related to a particular item.

0..1 attr This represents the ability to define whether the usage of

<span id="page-234-0"></span>PortInterface ServiceRequestNotification has the characteristics of being initiated by a manufacturer or by a

*Class* **DiagnosticCommunicationManagerNeeds**

*[Needs](#page-213-0)*

Enum

**[try](#page-33-1)s**

current value via diagnostic services.

DiagnosticService RequestCallbackType

serviceRequest CallbackType

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

**read/write current value via diagnostic services** d

**RoleBasedBswModuleEntryAssignment** valid roles:

• Xxx\_ReadData [0..1] (1 in case read is supported)

• Xxx\_WriteData [0..1] (1 in case write is supported)

• Xxx\_ReadDataLength [0..1] (1 in case of variable length)

**13.2.2.3.2 Dcm Service Use Case: start/stop or request routine results**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-33-1)s to start/stop or

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• Xxx\_ConditionCheckRead [0..1] ](1 in case the read condition is provided

**ServiceNeeds kind** [DiagnosticValueNeeds](#page-231-0)

by the BSW module)

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

<span id="page-234-2"></span>request routines via diagnostic services.

N/A

N/A

c*()*

235 of 325

*Note* Specifies the general needs on the configuration of the Diagnostic Communication Manager (Dcm) which

**Table 13.28: DiagnosticCommunicationManagerNeeds**

**13.2.2.3.1 Dcm Service Use Case: read/write current values by [BswModuleEn-](#page-33-1)**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-33-1)s to read/write

<span id="page-234-1"></span>**[TPS\_BSWMDT\_04121] Basic Software Module offers [BswModuleEntry](#page-33-1)s to**

mapping of service ports to the Dcm which are not related to a particular item. *Base ARObject*, *[DiagnosticCapabilityElement](#page-222-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[Service](#page-213-0)*

are not related to a particular item (e.g. a PID or DiagnosticRoutineNeeds). The main use case is the

supplier.

**[TPS\_BSWMDT\_04122] Basic Software Module offers [BswModuleEntry](#page-33-1)s to**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-33-1)s BswModuleEn-

<span id="page-235-0"></span>**[TPS\_BSWMDT\_04123] Basic Software Module offers [BswModuleEntry](#page-33-1)s to**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**start/stop or request routines via diagnostic services** d

**ServiceNeeds kind** [DiagnosticRoutineNeeds](#page-232-0)

• Xxx\_RequestResults [0..1]

• Xxx\_StartConfirmation [0..1]

• Xxx\_StopConfirmation [0..1]

**13.2.2.3.3 Dcm Service Use Case: IO control**

trys to adjust the IO signal via diagnostic services.

**adjust the IO signal via diagnostic services** d

• Xxx\_ReadData [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

236 of 325

**ServiceNeeds kind** [DiagnosticIoControlNeeds](#page-233-0)

**RoleBasedBswModuleEntryAssignment** valid roles:

• Xxx\_ReturnControlToECU [0..1]

• Xxx\_FreezeCurrentState [0..1]

• Xxx\_ShortTermAdjustment [0..1]

• Xxx\_ResetToDefault [0..1]

• Xxx\_RequestResultsConfirmation [0..1]

• Xxx\_Start [1]

• Xxx\_Stop [0..1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

**RoleBasedBswModuleEntryAssignment** valid roles:

**13.2.2.3.4 Dcm Service Use Case: Access to protocol, session and security**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-33-1)s to access pro-

**[TPS\_BSWMDT\_04124] Basic Software Module offers [BswModuleEntry](#page-33-1)s to**

**13.2.2.3.5 Dcm Service Use Case: Seed / Key handling for security level access**

Scenario: a Basic Software Module offers [BswModuleEntry](#page-33-1)s for the Seed and Key handling for security level access and the optional security attempt counter han-

<span id="page-236-1"></span>**[TPS\_BSWMDT\_04125] Basic Software Module offers [BswModuleEntry](#page-33-1)s for the Seed adn Key handling for security level access and the optional security**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**and the optional security attempt counter handling**

**ServiceNeeds kind** [DiagnosticsCommunicationSecurityNeeds](#page-233-1)

**RoleBasedBswModuleEntryAssignment** valid roles:

• Xxx\_GetSecurityAttemptCounter [0..1]

• Xxx\_CompareKey [1]

• Xxx\_GetSeed [1]

c*()*

**Information**

<span id="page-236-0"></span>tocol, session and security information.

**access protocol, session and security information** d

**RoleBasedBswModuleEntryAssignment** valid roles:

• Dcm\_GetSecurityLevel [0..1]

• Dcm\_GetSesCtrlTypel [0..1]

**RoleBasedDataAssignment**

**attempt counter handling** d

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

dling.

237 of 325

• Dcm\_GetActiveProtocol [0..1]

• Dcm\_ResetToDefaultSession [0..1]

**ServiceNeeds kind** [DiagnosticCommunicationManagerNeeds](#page-234-0)

• Xxx\_SetSecurityAttemptCounter [0..1]

**13.2.2.3.6 Dcm Service Use Case: Upload and download of data**

**ServiceNeeds kind** [DiagnosticUploadDownloadNeeds](#page-237-1)

**RoleBasedBswModuleEntryAssignment** valid roles:

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note* – – – – –

• UploadDownloadServices [1]

Scenario: a Basic Software Module implements the ability to accept data for upload and/or provide data for download. For this purpose the Basic Software Module provides a [BswModuleEntry](#page-33-1) that connects to the Dcm service component.

<span id="page-237-2"></span>**[TPS\_BSWMDT\_04172] Basic Software Module implements the ability to accept data for upload and/or provide data for download. For this purpose the Basic Software Module provides a [BswModuleEntry](#page-33-1) that connects to the Dcm**

*Note* This meta-class represents the ability to specify needs regarding upload and download by means of

*Base ARObject*, *[DiagnosticCapabilityElement](#page-222-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[Service](#page-213-0)*

**Table 13.29: DiagnosticUploadDownloadNeeds**

The meta-class [ObdPidServiceNeeds](#page-285-2) is used to define requirements to configure

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

OBD Services in relation to a particular PID (parameter identifier).

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

**service component.** d

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

*[Needs](#page-213-0)*

<span id="page-237-0"></span>**13.2.2.4 OBD Service Needs**

*Class* **DiagnosticUploadDownloadNeeds**

<span id="page-237-1"></span>diagnostic services.

N/A

N/A

c*()*

238 of 325

c*()*

**13.2.2.4.1 OBD Service Use Case: Read value via OBD services**

• Xxx\_ReadData [1] (1 in case read is supported)

OBD Services in relation to a given InfoType (OBD Service 09).

<span id="page-238-1"></span>trys to read vehicle information via OBD services.

**read vehicle information via OBD services** d

**ServiceNeeds kind** [ObdInfoServiceNeeds](#page-285-1)

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

239 of 325

**RoleBasedBswModuleEntryAssignment** valid roles:

<span id="page-238-0"></span>trys to read value via OBD services.

**ServiceNeeds kind** [ObdPidServiceNeeds](#page-285-2)

**RoleBasedBswModuleEntryAssignment** valid roles:

**read value via OBD services** d

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-33-1)s BswModuleEn-

**[TPS\_BSWMDT\_04165] Basic Software Module offers [BswModuleEntry](#page-33-1)s to**

The meta-class [ObdInfoServiceNeeds](#page-285-1) is used to define requirements to configure

**13.2.2.4.2 OBD Service Use Case: Read vehicle information via OBD services**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-33-1)s BswModuleEn-

**[TPS\_BSWMDT\_04166] Basic Software Module offers [BswModuleEntry](#page-33-1)s to**

• Xxx\_GetInfoTypeValueData [1] (1 in case read is supported)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-239-0"></span>**13.2.3 Watchdog Service Dependencies**

<span id="page-239-1"></span>**13.2.4 Watchdog Service use Case: Local Supervision**

and cannot be used independently of each other.

*Class* **SupervisedEntityCheckpointNeeds**

<span id="page-239-2"></span>Supervised Entity.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note* – – – – –

**ServiceNeeds kind** : [SupervisedEntityNeeds](#page-220-0)

• WdgM\_GetLocalStatus [0..1]

• WdgM\_LocalMode [0..1]

**RoleBasedBswModuleEntryAssignment** valid roles:

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

see [\[27\]](#page-11-9).

• supervised entity

• checkpoint

[CheckpointNeeds](#page-239-2).

its checkpoints.

**Module** d

240 of 325

The meta-class [SupervisedEntityNeeds](#page-220-0) is used to define requirements to configure the Watchdog Service. For the terms related to the AUTOSAR Watchdog Manager

For each of the two aspects a separated [ServiceNeeds](#page-213-0) is defined. However, the [BswServiceDependency](#page-210-0)s that own these [ServiceNeeds](#page-213-0) are semantically bound

In other words, the usage of two kinds of [BswServiceDependency](#page-210-0) in concert creates a higher-level semantics. Of course, in order to express this higher-level semantics a

However, since the [BswServiceDependency](#page-210-0) represents a generic concept the actual reference needs to be implemented on the level of specific subclass of [Service-](#page-213-0)[Needs](#page-213-0), in this case the [SupervisedEntityNeeds](#page-220-0) and the [SupervisedEntity-](#page-239-2)

The former refers to the latter in order to express the relation of a supervised entity to

*Note* Specifies the abstract needs on the configuration of the Watchdog Manager to support a Checkpoint for a

**Table 13.30: SupervisedEntityCheckpointNeeds**

<span id="page-239-3"></span>**[TPS\_BSWMDT\_04129] Definition a Supervised Entity in a Basic Software**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The service interaction with the *Watchdog Manager* consists of two aspects:

reference between the [BswServiceDependency](#page-210-0)s has to be available.

For more information please refer to [SWS\_WdgM\_00333], and [SWS\_WdgM\_00335].

Please note that an [BswInternalBehavior](#page-64-0) may provide several [SupervisedEn](#page-220-0)[tityNeeds](#page-220-0) elements where each defines the requirements in relation to one super-

**[TPS\_BSWMDT\_04157] Definition of Checkpoints for a Supervised Entity in a**

For more information please refer to [SWS\_WdgM\_00333], and [SWS\_WdgM\_00335].

Please note that an [BswInternalBehavior](#page-64-0) may provide several [SupervisedEn](#page-239-2)[tityCheckpointNeeds](#page-239-2) elements where each defines the relation to one [Super-](#page-220-0)

<span id="page-240-0"></span>**13.2.5 Watchdog Service use Case: Control global supervision or get global**

Scenario: a Basic Software Module either controls the global operation of the watchdog manager or gets information about the current operations status requiring at

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**ServiceNeeds kind** : [SupervisedEntityCheckpointNeeds](#page-239-2)

**RoleBasedBswModuleEntryAssignment** valid roles:

• WdgM\_CheckpointReached [1]

**RoleBasedDataAssignment**

**Basic Software Module** d

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

**supervision status**

least one of the following use cases:

• Sets the current mode of Watchdog Manager

• Gets the current mode of the Watchdog Manager

• Gets the global supervision status of the Watchdog Manager

• Instructs the Watchdog Manager to cause a watchdog reset

• Identifier of the supervised entity that first reached the expired state

**RoleBasedDataTypeAssignment**

N/A

N/A

<span id="page-240-1"></span>vised entity.

N/A

N/A

[visedEntityNeeds](#page-220-0) .

c*()*

241 of 325

c*()*

For instance the Basic Software Module sets the current mode of the Watchdog Manager according the operational state of the ECU or polls the global supervision

<span id="page-241-3"></span>**[TPS\_BSWMDT\_04158] Setup for a Basic Software Module which sets or gets**

The meta-class [EcuStateMgrUserNeeds](#page-221-2) is used to define the requirements to configure the ECU State Manager Service. There are actually two variants of AUTOSAR ECU management: flexible and fixed. An [BswInternalBehavior](#page-64-0) may provide several [EcuStateMgrUserNeeds](#page-221-2) elements where each defines the requirements from one "user" of the EcuM Service (for the terms related to the AUTOSAR ECU State

Scenario: a Basic Software Module wants to select a shutdown target. This cor-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

status.

In this case the following setup applies:

**RoleBasedPortAssignment** valid roles:

• WdgM\_GetMode [0..1]

• WdgM\_SetMode [0..1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

<span id="page-241-2"></span>In this case the following rules apply:

N/A

N/A

Manager see [\[28\]](#page-11-10)).

242 of 325

c*()*

**ServiceNeeds kind** : [GlobalSupervisionNeeds](#page-280-2)

• WdgM\_GetGlobalStatus [0..1]

• WdgM\_GetLocalStatus [0..1]

• WdgM\_PerformReset [0..1]

<span id="page-241-0"></span>**13.2.6 ECU State Manager Service Needs**

<span id="page-241-1"></span>**13.2.6.1 EcuM Flex Use Case: select Shutdown Target**

responds to the "select shutdown target" use case of the fix EcuM.

• WdgM\_GetFirstExpiredSEID [0..1]

**Global Supervision Status** d

**[TPS\_BSWMDT\_04135] Basic Software Module wants to select a shutdown**

**target (flexible variant)** d

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

In this case the following rules apply:

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

<span id="page-242-3"></span>In this case the following rules apply:

N/A

N/A

**(flexible variant)** d

N/A

N/A

c*()*

243 of 325

c*()*

**RoleBasedBswModuleEntryAssignment** valid roles:

• EcuM\_SelectShutdownTarget [1]

• EcuM\_GetLastShutdownTarget [1]

• EcuM\_GetShutdownTarget [1]

• EcuM\_GetShutdownCause [1]

• EcuM\_SelectShutdownCause [1]

<span id="page-242-0"></span>**13.2.6.2 EcuM Flex Use Case: select Boot Target**

**RoleBasedBswModuleEntryAssignment** valid roles:

• EcuM\_GetBootTarget [1]

• EcuM\_SelectBootTarget [1]

<span id="page-242-1"></span>**13.2.6.3 EcuM Flex Use Case: use Alarm Clock**

Scenario: a Basic Software Module wants to use an alarm clock.

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

Scenario: a Basic Software Module wants to select a boot target.

<span id="page-242-2"></span>**[TPS\_BSWMDT\_04136] Basic Software Module wants to select a boot target**

**[TPS\_BSWMDT\_04137] Basic Software Module wants to use an alarm clock**

The meta-class [DiagnosticEventNeeds](#page-243-1) is used to specify production errors in a

*Note* Specifies the abstract needs on the configuration of the Diagnostic Event Manager for one diagnostic

*Base ARObject*, *[DiagnosticCapabilityElement](#page-222-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[Service](#page-213-0)*

deferringFid [FunctionInhibitionNeeds](#page-223-3) \* ref This reference contains the link to a function identifier

dtcKind [DtcKindEnum](#page-246-1) 0..1 attr This attribute indicates the kind of the diagnostic monitor

5

— AUTOSAR CONFIDENTIAL —

<span id="page-243-1"></span>event. Its shortName can be regarded as a symbol identifying the diagnostic event from the viewpoint of

[Boolean](#page-272-0) 0..1 attr PTO (Power Take Off) has an impact on the respective

this attribute is typically false.

0..1 aggr Specifies the abstract need on the Debounce Algorithm applied by the Diagnostic Event Manager.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

delivering a result.

emission-related event (OBD). This information shall be provided by SW-C description in order to consider the PTO relevance e.g. for readiness (PID \$01) computation. For events with dtcKind set to 'nonEmmissionRelatedDtc'

within the FiM which is used by the monitor before

according to the SWS Diagnostic Event Manger. This attribute applies for the UDS diagnostics use case.

In case the diagnostic event specifies a production error, the shortName shall be the name of the

**RoleBasedBswModuleEntryAssignment** valid roles:

• EcuM\_SetRelWakeupAlarm [1]

• EcuM\_SetAbsWakeupAlarm [1]

• EcuM\_AbortWakeupAlarm [1]

<span id="page-243-0"></span>**13.3 Basic Software Production Errors**

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

the component or module which owns this element.

• EcuM\_SetClock [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

*Class* **DiagnosticEventNeeds**

production error.

[DiagEventDebounce](#page-244-0)

[Algorithm](#page-244-0)

*[Needs](#page-213-0)*

**(flexible variant)** d

N/A

N/A

c*()*

BSWMD.

considerPto Status

diagEvent Debounce Algorithm

244 of 325

used for inhibition of the diagnostic monitor. The FID might either inhibit the monitoring of a symptom or the

Identifier used for inhibition of the diagnostic monitor. Any of the FID inhibitions leads to an inhibition of the monitoring of a symptom or the reporting of detected

This allows to predefine the Diagnostic Trouble Code, e.g. if the a function developer has received a particular requirement from the OEM or from a standardization

This attribute applies for the OBD diagnostics use case.

operations PrestoreFreezeFrame and ClearPrestored FreezeFrame of the service interface DiagnosticMonitor) this attribute indicates if the Event requires the data to be stored in non-volatile memory. TRUE = Dem shall store the prestored data in non-volatile memory, FALSE = Data

allowed to report the related Events before Dem\_Init().

This allows to predefine the Diagnostic Trouble Code, e.g. if the a function developer has received a particular requirement from the OEM or from a standardization

This attribute applies for the UDS diagnostics use case.

can be lost at shutdown (not stored in Nvm).

shall be added to the reporting of events.

reporting of detected faults.

4

inhibitingFid [FunctionInhibitionNeeds](#page-223-3) 0..1 ref This represents the primary Function Inhibition Identifier

obdDtcNumber PositiveInteger 0..1 attr This represents a reasonable Diagnostic Trouble Code.

reportBehavior [ReportBehaviorEnum](#page-246-2) 0..1 attr This switch indicates whether or not the BSW module is

udsDtcNumber PositiveInteger 0..1 attr This represents a reasonable Diagnostic Trouble Code.

<span id="page-244-0"></span>**Table 13.31: DiagnosticEventNeeds**

*Note* This class represents the ability to specify the pre-debounce algorithm which is selected and/or required

*Subclasses* [DiagEventDebounceCounterBased,](#page-245-0) [DiagEventDebounceMonitorInternal,](#page-246-3) [DiagEventDebounceTime](#page-245-1)

**Table 13.32: DiagEventDebounceAlgorithm**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

This class inherits from Identifiable in order to allow further documentation of the expected or implemented debouncing and to use the category for the identification of the expected / implemented

[FunctionInhibitionNeeds](#page-223-3) \* ref This represents the secondary Function Inhibition

faults.

body.

[Boolean](#page-272-0) 0..1 attr If the Event uses a prestored freeze-frame (using the

body.

[Boolean](#page-272-0) 0..1 attr This attribute defines whether additional monitor data

*Class* **DiagnosticEventNeeds**

inhibiting SecondaryFid

prestored Freezeframe StoredInNvm

usesMonitor Data

245 of 325

*Class DiagEventDebounceAlgorithm* (abstract)

by the particular monitor.

debouncing.

[Based](#page-245-1)

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DiagEventDebounceCounterBased**

CounterBased.

*Class* **DiagEventDebounceTimeBased**

Base.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

used by the Dem for this diagnostic monitor.

counterBased FdcThreshold StorageValue

counterFailed Threshold

counterJump Down

counterJump DownValue

counterJumpUp

counterPassed Threshold

timeBasedFdc Threshold StorageValue

timeFailed Threshold

timePassed Threshold

246 of 325

Value

counter DecrementStep

counter IncrementStep

Size

Size

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

used by the DEM for this diagnostic monitor.

*Note* This meta-class represents the ability to indicate that the counter-based debounce algorithm shall be

*Base ARObject*, *[DiagEventDebounceAlgorithm](#page-244-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

This is related to set the ECUC choice container DemDebounceAlgorithmClass to DemDebounce

Integer 0..1 attr Threshold to allocate an event memory entry and to

Integer 1 attr This value shall be taken to decrement the internal

Integer 1 attr This value shall be taken to increment the internal

[Boolean](#page-272-0) 1 attr This value activates or deactivates the counter

counterJumpUp [Boolean](#page-272-0) 1 attr This value activates or deactivates the counter jump-up

**Table 13.33: DiagEventDebounceCounterBased**

*Note* This meta-class represents the ability to indicate that the time-based pre-debounce algorithm shall be

*Base ARObject*, *[DiagEventDebounceAlgorithm](#page-244-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

Integer 1 attr This value represents the initial value of the internal

behavior.

Integer 1 attr This value defines the event-specific limit that indicates

This is related to set the EcuC choice container DemDebounceAlgorithmClass to DemDebounceTime

[TimeValue](#page-304-0) 0..1 attr Threshold to allocate an event memory entry and to

[TimeValue](#page-304-0) 1 attr This value represents the event-specific delay indicating the "failed" status.

[TimeValue](#page-304-0) 1 attr This value represents the event-specific delay indicating

**Table 13.34: DiagEventDebounceTimeBased**

— AUTOSAR CONFIDENTIAL —

the "passed" status.

Integer 1 attr This value represents the initial value of the internal

Integer 1 attr This value defines the event-specific limit that indicates

<span id="page-245-0"></span>capture the Freeze Frame.

the "failed" counter status.

debounce counter.

debounce counter.

jump-down behavior.

incrementing to decrementing.

decrementing to incrementing.

<span id="page-245-1"></span>the "passed" counter status.

capture the Freeze Frame.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

debounce counter if the counting direction changes from

debounce counter if the counting direction changes from

*Class* **DiagEventDebounceMonitorInternal**

MonitorInternal.

by an assignedPort.

*Enumeration* **DtcKindEnum**

*Literal Description*

*Enumeration* **ReportBehaviorEnum**

*Literal Description*

initialization.

nonEmmission RelatedDtc

247 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

<span id="page-246-3"></span>Dem for this diagnostic monitor.

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

[viceDependency](#page-210-1) element in the role [serviceDependency](#page-66-0).

reportAfterInit This allows reporting related events after initialization **Tags:** atp.EnumerationValue=0 reportBeforeInit This allows reporting related events before initialization **Tags:** atp.EnumerationValue=1

emissionRelatedDtc This indicates that the monitor reports a OBD-relevant malfunction.

*Note* This meta-class represents the ability to indicate that the pre-debounce algorithm shall be used by the

reference bswModuleEntry points to the function specification.

*Base ARObject*, *[DiagEventDebounceAlgorithm](#page-244-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

<span id="page-246-1"></span>**Table 13.35: DiagEventDebounceMonitorInternal**

*Note* This enumeration defines the possible kinds of diagnostic monitors regarding the OBD relevance.

This indicates that the monitor reports a non-OBD-relevant malfunction.

*Note* This enumeration specifies the report status of related events before or after diagnostic event

<span id="page-246-2"></span>**Table 13.36: DtcKindEnum**

**Table 13.37: ReportBehaviorEnum**

<span id="page-246-0"></span>**[TPS\_BSWMDT\_04110] Declaration of production errors** d If a BSW module reports diagnostic events to the module DEM (= Diagnostic Event Manager ,see [\[26\]](#page-11-8)), its [BswInternalBehavior](#page-64-0) shall contain for each kind of diagnostic event one [Ser-](#page-210-1)

This diagnostic event is further characterized by the element [ServiceDepen](#page-210-1)[dency](#page-210-1).[serviceNeeds](#page-210-3) which shall be an instance of meta-class [Diagnos](#page-243-1)[ticEventNeeds](#page-243-1). If the diagnostic event describes a production error, its [Diagnos-](#page-243-1)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[ticEventNeeds](#page-243-1).[category](#page-281-0) attribute shall have one of the following values:

• **PRODUCTION\_ERROR** if it represents a production error.

This is related to setting the EcuC choice container DemDebounceAlgorithmClass to DemDebounce

If the FaultDetectionAlogrithm is already known to be implemented by a specific BswModuleEntry the

If the FaultDetectionCounter value is accessible at a PortPrototype this PortPrototype shall be referenced

• **EXTENDED\_PRODUCTION\_ERROR** if it represents an extended production er-

Its [DiagnosticEventNeeds](#page-243-1).shortName shall be equal to the error symbol defined in the AUTOSAR SWS of the respective module if the production error is standardized.

Production errors and extended production errors are reported to the DEM via the Cfunction Dem\_SetEventStatus(). This scenario shall be specified in the following

**[TPS\_BSWMDT\_04111] BswServiceDependency refers to Dem\_SetEventStatus()** d A [BswModuleEntry](#page-33-1) representing the signature of the C-function Dem\_SetEventStatus() shall be specified. According to the rules [\[TPS\\_BSWMDT\\_04008\]](#page-36-0) and [\[TPS\\_BSWMDT\\_04016\]](#page-47-1) defined earlier in this document, its shortName shall have the value Dem\_SetEventStatus and the package

Each [BswServiceDependency](#page-210-0) representing a production error in a BSDWMD shall refer to this [BswModuleEntry](#page-33-1) via an aggregated [assignedEntryRole](#page-210-4) which has its [role](#page-211-0) attribute set to the value ReportErrorStatus. c*[\(RS\\_BSWMD\\_00045,](#page-18-7)*

Note that in order to model the complete picture, the module in question should also

and one more [BswModuleCallPoint](#page-75-4)s representing the calls into Dem\_SetEventStatus(). This additional information is not mandatory to configure the DEM, but it can be used for documentation and call tree or timing analysis.

If the diagnostic event is associated with a callback routine to be called by the DEM and implemented by the module in question, this shall also be modeled by a [BswMod](#page-33-1)[uleEntry](#page-33-1) which is referred as [BswServiceDependency](#page-210-0).[assignedEntryRole](#page-210-4). This holds namely for the standardized callback InitMonitorForEvent specified

<span id="page-247-1"></span>**[TPS\_BSWMDT\_04112] BswServiceDependency refers to InitMonitor-ForEvent** d If a module implements the callback InitMonitorForEvent, a

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• shortName = Service name as defined in [SWS\_Dem\_00256]

<span id="page-247-2"></span><sup>2</sup>This must be modeled differently, if the call crosses partition boundaries, see [5.6.2](#page-52-0)

have a [BswModuleDescription](#page-29-2).[bswModuleDependency](#page-29-4).expectedEntry[2](#page-247-2)

AUTOSAR\_Dem/BswModuleEntrys/Dem\_SetEventStatus

ror.

<span id="page-247-0"></span>way:

location in XML shall be:

*[RS\\_BSWMD\\_00069\)](#page-20-7)*

in [SWS\_Dem\_00256]:

248 of 325

[BswModuleEntry](#page-33-1) shall be defined with

ring to

AUTOSAR\_Dem/BswModuleEntrys/

c*[\(RS\\_BSWMD\\_00045,](#page-18-7) [RS\\_BSWMD\\_00069\)](#page-20-7)*

For further information on production error reporting refer to [\[29\]](#page-11-11).

AUTOSAR CP Release 4.4.0

refer-

referring to the [BswModuleEntry](#page-33-1) that describes the

The [BswServiceDependency](#page-210-0) representing this diagnostic event shall refer to this [BswModuleEntry](#page-33-1) via its assignedEntry and its [assignedEntryRole](#page-210-4) shall have the value InitMonitorForEvent. c*[\(RS\\_BSWMD\\_00045,](#page-18-7) [RS\\_BSWMD\\_00069\)](#page-20-7)*

Note that in order to model the complete picture for such a callback, the module in question should also have a [BswModuleDescription](#page-29-2).[bswModuleDepen-](#page-29-4)

callback signature and a [BswModuleEntity](#page-69-0) representing the implementation of the callback. This additional information is not mandatory to configure the DEM, but it can

The meta-class [ErrorTracerNeeds](#page-249-1) is used to define requirements in order to configure the Default Error Tracer and to implement the according transient fault handler.

ServiceNeeds

ErrorTracerNeeds

Identifiable

Identifiable

TracedFailure

«atpVariation» +tracedFailure 1..\*

DevelopmentError RuntimeError

**Figure 13.6: Modeling of [ErrorTracerNeeds](#page-249-1)**

<span id="page-248-2"></span>**[constr\_4092] Number of [ErrorTracerNeeds](#page-249-1) in [BswInternalBehavior](#page-64-0)** d A BswInternalBehavior shall provide at most one [ErrorTracerNeeds](#page-249-1) element. c*()*

This [ErrorTracerNeeds](#page-249-1) element provides the exhaustive list of all [tracedFail](#page-249-2)[ure](#page-249-2)s implemented in the BSW module. Each [tracedFailure](#page-249-2) relates to one ID. For

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

more suggestion see Specification of Default Error Tracer [\[30\]](#page-11-12).

249 of 325

<span id="page-248-1"></span><sup>3</sup>This must be modeled differently, if the call crosses partition boundaries, see [5.6.2](#page-52-0)

+ id: PositiveInteger

be used for documentation and call tree or timing analysis.

[dency](#page-29-4).implementedEntry[3](#page-248-1)

<span id="page-248-0"></span>**13.4 Error Tracer Needs**

**Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=preCompileTime

*Class* **ErrorTracerNeeds**

*Class TracedFailure* (abstract)

*Class* **DevelopmentError**

*Class* **RuntimeError**

250 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds *Note* Specifies the need to report failures to the error tracer.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds *Note* Specifies the ability to report a specific failure to the error tracer.

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds *Note* The reported failure is classified as development error.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Note* The reported failure is classified as runtime error.

*Attribute Type Mul. Kind Note* – – – – –

Tracer. In this case the following setup apply:

**ServiceNeeds kind** [ErrorTracerNeeds](#page-249-1)

*Attribute Type Mul. Kind Note* – – – – –

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[TracedFailure](#page-249-3)*

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[TracedFailure](#page-249-3)*

<span id="page-249-0"></span>**13.4.1 Default Error Tracer Service use Case: report failure**

*Subclasses* [DevelopmentError,](#page-249-4) [RuntimeError,](#page-249-5) TransientFault *Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

<span id="page-249-3"></span><span id="page-249-1"></span>**Table 13.38: ErrorTracerNeeds**

The short name specifies the literal applicable for the Default Error Tracer.

id PositiveInteger 1 attr ID of detected failure used in reporting API as error or

<span id="page-249-4"></span>**Table 13.39: TracedFailure**

<span id="page-249-5"></span>**Table 13.40: DevelopmentError**

**Table 13.41: RuntimeError**

<span id="page-249-6"></span>**[TPS\_BSWMDT\_04152] Setup for Default Error Tracer Service use Case: report failure:** d Scenario: a Basic Software Module reports a failure to the Default Error

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

fault id.

<span id="page-249-2"></span>tracedFailure [TracedFailure](#page-249-3) 1..\* aggr list of traced failures

**RoleBasedBswModuleEntryAssignment** valid roles:

• Det\_ReportRuntimeError [0..1]

• Det\_ReportTransientFault [0..1]

This meta-class represents the ability to indicate that a Basic Software Module is interested in the results of the hardware test and will establish a [BswModuleEntry](#page-33-1) to

ServiceNeeds

Identifiable

HardwareTestNeeds

<span id="page-250-2"></span>**Figure 13.7: Modeling of [HardwareTestNeeds](#page-250-2)**

*Note* This meta-class represents the ability to indicate that a software-component is interested in the results of the hardware test and will establish a PortPrototype to query the hardware test manager.

**Table 13.42: HardwareTestNeeds**

Scenario: a Basic Software Module offers a [BswModuleEntry](#page-33-1) to query the re-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• Det\_ReportError [0..1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

<span id="page-250-0"></span>**13.5 Hardware Test Manager**

query the hardware test manager HtssM.

*Class* **HardwareTestNeeds**

251 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-250-3"></span>sults of hardware tests conducted by the HtssM.

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

<span id="page-250-1"></span>**13.5.1 HtssM Service Use Case: Query results of hardware tests**

N/A

N/A

c*()*

**[TPS\_BSWMDT\_04171] HtssM Service Use Case: Query results of hardware**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**tests** d

**ServiceNeeds kind** : [HardwareTestNeeds](#page-250-2)

• GetTestStatus [1]

**RoleBasedDataAssignment**

**RoleBasedDataTypeAssignment**

N/A

N/A

c*()*

252 of 325

**RoleBasedBswModuleEntryAssignment** valid roles:

<span id="page-252-0"></span>**A Constraint and Specification History**

**R4.0.1**

**Number Heading**

N/A

<span id="page-252-2"></span>**A.1.1 Changed Constraints in R4.0.1**

<span id="page-252-3"></span>**A.1.2 Added Constraints in R4.0.1**

[\[constr\\_4013\]](#page-33-8) BSW service identifier

[\[constr\\_4019\]](#page-26-3) BSW module identifier

[\[constr\\_4029\]](#page-144-7) Measured stack usage [\[constr\\_4030\]](#page-146-6) Measured heap usage [\[constr\\_4031\]](#page-156-4) Analyzed execution time [\[constr\\_4032\]](#page-157-7) Measured execution time [\[constr\\_4033\]](#page-157-8) Simulated execution time

[\[constr\\_4014\]](#page-36-5) Call type and execution context [\[constr\\_4015\]](#page-76-4) [calledEntry](#page-76-2) constraints [\[constr\\_4016\]](#page-73-4) [BswCalledEntity](#page-73-2) constraints [\[constr\\_4017\]](#page-73-5) [BswSchedulableEntity](#page-73-3) constraints [\[constr\\_4018\]](#page-74-4) [BswInterruptEntity](#page-74-1) constraints

[\[constr\\_4020\]](#page-27-7) Categories of [BswModuleDescription](#page-29-2) [\[constr\\_4021\]](#page-38-3) Implementation policy of function pointer target[1](#page-252-4) [\[constr\\_4022\]](#page-72-0) [BswModuleEntry](#page-33-1) only uses the module's interface

[\[constr\\_4023\]](#page-87-6) External trigger must belong to the interface [\[constr\\_4024\]](#page-90-0) Semantics of BSW mode switch event [\[constr\\_4025\]](#page-90-1) Modes used by BSW mode switch event

[\[constr\\_4034\]](#page-172-4) Target and context of MC emulation reference [constr\_4036] Entries linked to [BswModuleDescription](#page-29-2) [constr\_4037] Entries linked to [BswModuleDependency](#page-46-0)

[\[constr\\_4040\]](#page-108-1) Synchronized mode groups must have same type [\[constr\\_4041\]](#page-109-2) Synchronized mode groups must have same context [\[constr\\_4042\]](#page-109-3) Synchronized triggers must have same context

[\[constr\\_4044\]](#page-170-3) Content of [McSwEmulationMethodSupport](#page-169-0)

[\[constr\\_4028\]](#page-140-3) Semantics of memory section type

[\[constr\\_4039\]](#page-108-0) Semantics of [SwcBswMapping](#page-105-2)

[\[constr\\_4043\]](#page-87-7) Period of [BswTimingEvent](#page-87-4)

<span id="page-252-4"></span>1

253 of 325

[\[constr\\_4026\]](#page-90-2) Mode group used by BSW mode switch acknowledge event

[\[constr\\_4038\]](#page-45-4) [bswModuleDependency](#page-29-4) must refer to a different module

[\[constr\\_4045\]](#page-117-1) [implementationConfigVariant](#page-276-1) of preconfigured configuration [\[constr\\_4046\]](#page-117-2) [implementationConfigVariant](#page-276-1) of recommended configuration

this constraint was by mistake named **Bsw service identifier** in R4.0.1 and R4.0.2

**Table A.1: Added Constraints in R4.0.1**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-252-1"></span>**A.1 Constraint History of this Document according to AUTOSAR**

<span id="page-253-1"></span>**A.2 Constraint History of this Document according to AUTOSAR**

**Table A.2: Added Constraints in R4.0.2**

<span id="page-253-5"></span>**A.3 Constraint and Specification History of this Document ac-**

<span id="page-253-0"></span>**A.1.3 Deleted Constraints**

**R4.0.2**

**Number Heading**

<span id="page-253-2"></span>**A.2.1 Changed Constraints in R4.0.2**

<span id="page-253-3"></span>**A.2.2 Added Constraints in R4.0.2**

<span id="page-253-4"></span>**A.2.3 Deleted Constraints in R4.0.2**

<span id="page-253-6"></span>**A.3.1 Changed Constraints in R4.0.3**

<span id="page-253-7"></span>**A.3.2 Added Specification Items in R4.0.3**

[\[TPS\\_BSWMDT\\_04007\]](#page-32-2) [BswModuleEntry](#page-33-1)

[\[TPS\\_BSWMDT\\_04000\]](#page-24-2) BSW modules with AUTOSAR Interfaces

[\[TPS\\_BSWMDT\\_04002\]](#page-27-2) Usage of [BswModuleEntry](#page-33-1) [TPS\_BSWMDT\_04003] [BswModuleDependency](#page-46-0)

[\[TPS\\_BSWMDT\\_04001\]](#page-27-0) Attaching [SwComponentDocumentation](#page-294-0) to a BSWMD

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04004\]](#page-28-0) [BswModuleDescription](#page-29-2).[providedModeGroup](#page-30-2) [\[TPS\\_BSWMDT\\_04005\]](#page-29-1) [BswModuleDescription](#page-29-2).[releasedTrigger](#page-30-3) [\[TPS\\_BSWMDT\\_04006\]](#page-29-0) [BswModuleDescription](#page-29-2).[internalBehavior](#page-30-4)

**Number Heading**

[\[constr\\_4048\]](#page-117-4) Multiplicity of preconfigured values

**cording to AUTOSAR R4.0.3**

[\[constr\\_4047\]](#page-117-3) Multiplicity of vendor specific configuration parameters

N/A

N/A

N/A

N/A

254 of 325

[SwServiceArg](#page-37-2).[swDataDefProps](#page-37-4).[implementationDataType](#page-296-0)

[SwServiceArg](#page-37-2).[swDataDefProps](#page-37-4).[swPointerTargetProps](#page-298-0)

[\[TPS\\_BSWMDT\\_04008\]](#page-36-0) C-symbol of [BswModuleEntry](#page-33-1) [\[TPS\\_BSWMDT\\_04009\]](#page-37-0) Usage of [SwServiceArg](#page-37-2)

[\[TPS\\_BSWMDT\\_04012\]](#page-39-0) [SwServiceArg](#page-37-2).[direction](#page-37-5) [\[TPS\\_BSWMDT\\_04014\]](#page-43-0) [ModeRequestTypeMap](#page-44-2) in BSW [\[TPS\\_BSWMDT\\_04015\]](#page-44-1) Usage of [Trigger](#page-45-2) in BSW

[\[TPS\\_BSWMDT\\_04019\]](#page-70-1) [BswModuleEntity](#page-69-0) attributes

[\[TPS\\_BSWMDT\\_04024\]](#page-87-2) External trigger event for BSW [\[TPS\\_BSWMDT\\_04025\]](#page-89-1) Mode switches and events in BSW

[\[TPS\\_BSWMDT\\_04021\]](#page-84-2) Usage of [BswEvent](#page-86-2)

[\[TPS\\_BSWMDT\\_04016\]](#page-47-1) Location of standardized [BswModuleEntry](#page-33-1)s [\[TPS\\_BSWMDT\\_04017\]](#page-47-2) Reference to standardized [BswModuleEntry](#page-33-1)-s

[\[TPS\\_BSWMDT\\_04018\]](#page-75-3) [BswDirectCallPoint](#page-76-3).[calledEntry](#page-76-2)

[\[TPS\\_BSWMDT\\_04020\]](#page-82-1) Usage of [BswSchedulerNamePrefix](#page-83-0)

[\[TPS\\_BSWMDT\\_04022\]](#page-86-1) Timing and background events for BSW [\[TPS\\_BSWMDT\\_04023\]](#page-87-1) Internal trigger and timing events for BSW

[\[TPS\\_BSWMDT\\_04029\]](#page-208-2) Usage of [BswServiceDependency](#page-210-0)

[\[TPS\\_BSWMDT\\_04031\]](#page-115-1) Instances of [BswImplementation](#page-114-0) [\[TPS\\_BSWMDT\\_04032\]](#page-116-3) [Implementation](#page-121-0).[hwElement](#page-121-1)

[\[TPS\\_BSWMDT\\_04040\]](#page-123-1) [Implementation](#page-121-0).[codeDescriptor](#page-121-4)

[\[TPS\\_BSWMDT\\_04042\]](#page-124-2) Usage of [DependencyOnArtifact](#page-125-0)

[\[TPS\\_BSWMDT\\_04048\]](#page-135-0) Scope of declared memory sections

[\[TPS\\_BSWMDT\\_04051\]](#page-153-2) [ExecutionTime](#page-152-0) references an ECU

[\[TPS\\_BSWMDT\\_04054\]](#page-155-2) [ExecutionTime](#page-152-0).[softwareContext](#page-153-7) [\[TPS\\_BSWMDT\\_04055\]](#page-155-3) [ExecutionTime](#page-152-0).[includedLibrary](#page-153-8)

[\[TPS\\_BSWMDT\\_04056\]](#page-162-0) Multiplicity of [McSupportData](#page-162-2) [\[TPS\\_BSWMDT\\_04057\]](#page-162-1) Self-contained MC support artifact

[\[TPS\\_BSWMDT\\_04045\]](#page-129-3) [Implementation](#page-121-0).[resourceConsumption](#page-121-2)

[\[TPS\\_BSWMDT\\_04049\]](#page-141-0) Usage of [MemorySection](#page-136-0).[executableEntity](#page-136-2)

[\[TPS\\_BSWMDT\\_04052\]](#page-153-3) [ExecutionTime](#page-152-0).[hardwareConfiguration](#page-153-5) [\[TPS\\_BSWMDT\\_04053\]](#page-154-1) [ExecutionTime](#page-152-0).[memorySectionLocation](#page-153-6)

[\[TPS\\_BSWMDT\\_04059\]](#page-167-0) Granularity of [McDataInstance](#page-165-0).[subElement](#page-167-2)s [\[TPS\\_BSWMDT\\_04060\]](#page-167-1) [McDataInstance](#page-165-0).[resultingProperties](#page-166-0) [\[TPS\\_BSWMDT\\_04061\]](#page-170-0) [McSwEmulationMethodSupport](#page-169-0).[category](#page-281-0)

[\[TPS\\_BSWMDT\\_04058\]](#page-163-0) [McSupportData](#page-162-2).[measurableSystemConstantValues](#page-162-3)

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04035\]](#page-117-0) Published parameter values

[\[TPS\\_BSWMDT\\_04041\]](#page-124-1) [DependencyOnArtifact](#page-125-0)

[\[TPS\\_BSWMDT\\_04046\]](#page-133-0) Memory section name [\[TPS\\_BSWMDT\\_04047\]](#page-133-1) Memory section prefix

[\[TPS\\_BSWMDT\\_04050\]](#page-151-2) [ExecutionTime](#page-152-0)

255 of 325

[\[TPS\\_BSWMDT\\_04043\]](#page-127-2) [Compiler](#page-127-3) [\[TPS\\_BSWMDT\\_04044\]](#page-127-5) [Linker](#page-127-4)

[\[TPS\\_BSWMDT\\_04030\]](#page-115-0) [BswImplementation](#page-114-0).[arReleaseVersion](#page-114-3)

[\[TPS\\_BSWMDT\\_04026\]](#page-100-2) Local BSW data without RTE or BSW Scheduler support [\[TPS\\_BSWMDT\\_04027\]](#page-100-1) Local BSW data accessed via BSW Scheduler API

[\[TPS\\_BSWMDT\\_04033\]](#page-116-1) Reference to vendor specific configuration parameters

[\[TPS\\_BSWMDT\\_04034\]](#page-116-2) Reference to predefined or recommended configuration values

[\[TPS\\_BSWMDT\\_04036\]](#page-118-0) Back-reference from [EcucModuleConfigurationValues](#page-275-1) [\[TPS\\_BSWMDT\\_04039\]](#page-122-2) Association of an [Implementation](#page-121-0) with a component or module

[\[TPS\\_BSWMDT\\_04028\]](#page-106-0) Determination of argument names for BSW functions called via ports

[\[TPS\\_BSWMDT\\_04010\]](#page-37-1)

[\[TPS\\_BSWMDT\\_04011\]](#page-38-0)

[\[TPS\\_BSWMDT\\_04062\]](#page-170-1) Upstream reference for emulation support

[\[TPS\\_BSWMDT\\_04067\]](#page-205-3) No relevant elements for ICS on Internal Behavior level [\[TPS\\_BSWMDT\\_04068\]](#page-205-2) Relevant elements for ICS on Implementation level

**Table A.3: Added Specification Items in 4.0.3**

[\[constr\\_4058\]](#page-109-4) Different mode groups in mapped BSWM and SWC must have different names

[\[constr\\_4059\]](#page-43-6) Different mode groups referred by a BSWM must have different names

[\[constr\\_4065\]](#page-88-3) Allowed values of [BswInternalTriggeringPoint](#page-88-0).[swImplPolicy](#page-88-2)

**Table A.4: Added Constraints in R4.0.3**

<span id="page-255-2"></span>**A.4 Constraint and Specification History of this Document ac-**

**Table A.5: Changed Specification Items in 4.1.1**

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

[\[constr\\_4060\]](#page-45-5) Allowed values of [Trigger](#page-45-2).[swImplPolicy](#page-45-3) for BSW

[\[TPS\\_BSWMDT\\_04063\]](#page-197-2) BSW Interface Variation Points [\[TPS\\_BSWMDT\\_04064\]](#page-199-1) BSW Behavior Variation Points [\[TPS\\_BSWMDT\\_04065\]](#page-201-1) BSW Implementation Variation Points [\[TPS\\_BSWMDT\\_04066\]](#page-203-3) Relevant elements for ICS on Interface level

[\[TPS\\_BSWMDT\\_04069\]](#page-206-1) Configuration in ICS [\[TPS\\_BSWMDT\\_04070\]](#page-207-0) No variants in ICS

[\[constr\\_4051\]](#page-213-4) [RoleBasedDataAssignment](#page-212-0) in BSW [\[constr\\_4052\]](#page-39-4) [BswModuleEntry](#page-33-1) returnType direction [\[constr\\_4053\]](#page-39-5) [BswModuleEntry](#page-33-1) argument direction [\[constr\\_4054\]](#page-141-1) Unambiguous links to addressing method [\[constr\\_4056\]](#page-39-6) [BswModuleEntry](#page-33-1) with no [returnType](#page-34-0) [\[constr\\_4057\]](#page-39-7) [BswModuleEntry](#page-33-1) with no argument

[\[constr\\_4061\]](#page-172-5) Completeness of MC emulation reference [\[constr\\_4062\]](#page-167-5) Mandatory symbol for [McDataInstance](#page-165-0) root [\[constr\\_4063\]](#page-44-3) Restrictions of [ModeRequestTypeMap](#page-44-2) in BSW [\[constr\\_4064\]](#page-109-5) Synchronized triggers must implement same policy

**cording to AUTOSAR R4.1.1**

<span id="page-255-3"></span>**A.4.1 Changed Specification Items in R4.1.1**

[\[TPS\\_BSWMDT\\_04021\]](#page-84-2) Usage of [BswEvent](#page-86-2)

[\[TPS\\_BSWMDT\\_04025\]](#page-89-1) Mode switches and events in BSW [\[TPS\\_BSWMDT\\_04057\]](#page-162-1) Self-contained MC support artifact [\[TPS\\_BSWMDT\\_04063\]](#page-197-2) BSW Interface Variation Points [\[TPS\\_BSWMDT\\_04064\]](#page-199-1) BSW Behavior Variation Points

**Number Heading**

<span id="page-255-1"></span>**A.3.4 Deleted Constraints in R4.0.3**

N/A

256 of 325

<span id="page-255-0"></span>**A.3.3 Added Constraints in R4.0.3**

**Number Heading**

<span id="page-256-0"></span>**A.4.2 Changed Constraints in R4.1.1**

[\[constr\\_4015\]](#page-76-4) [calledEntry](#page-76-2) constraints for direct calls

<span id="page-256-1"></span>**A.4.3 Added Specification Items in R4.1.1**

[\[TPS\\_BSWMDT\\_04072\]](#page-68-0) Executable entity in BSW [\[TPS\\_BSWMDT\\_04073\]](#page-79-1) Exclusive area in BSW

[\[TPS\\_BSWMDT\\_04078\]](#page-172-1) Semantics of [McFunction](#page-173-0) [\[TPS\\_BSWMDT\\_04079\]](#page-26-1) Usage of module [shortName](#page-288-0) [\[TPS\\_BSWMDT\\_04080\]](#page-140-0) Options for inline code sections [\[TPS\\_BSWMDT\\_04081\]](#page-82-2) [ExclusiveAreaNestingOrder](#page-82-6)

**Number Heading**

[\[TPS\\_BSWMDT\\_04076\]](#page-20-1) ECUC features

[\[constr\\_4022\]](#page-72-0) [BswModuleEntry](#page-33-1) only uses the module's interface

[\[TPS\\_BSWMDT\\_04071\]](#page-27-1) Usage of module identifier and category

[\[TPS\\_BSWMDT\\_04126\]](#page-20-0) General meta-model methodology

[\[TPS\\_BSWMDT\\_04077\]](#page-20-2) Timing requirements and guarantees

[tity](#page-69-0)

[gOrder](#page-82-6)

[fest](#page-128-3) [\[TPS\\_BSWMDT\\_04087\]](#page-175-0) Scope of [McFunctionDataRefSet](#page-174-0)s

[\[TPS\\_BSWMDT\\_04088\]](#page-175-1) Usage of [McFunction](#page-173-0) [\[TPS\\_BSWMDT\\_04089\]](#page-96-0) Access to activation reason

[\[TPS\\_BSWMDT\\_04074\]](#page-103-1) Synchronization of mode switches or triggers [\[TPS\\_BSWMDT\\_04075\]](#page-103-2) [RunnableEntity](#page-289-0) in BSW for RTE access

**Table A.6: Changed Constraints in R4.1.1**

[\[TPS\\_BSWMDT\\_04082\]](#page-82-3) Indicate that the locking behavior is fully described for [BswModuleEn-](#page-69-0)

[\[TPS\\_BSWMDT\\_04084\]](#page-82-5) Relation of [BswModuleCallPoint](#page-75-4) to [ExclusiveAreaNestin-](#page-82-6)

[\[TPS\\_BSWMDT\\_04086\]](#page-128-2) Artifacts referred in [Implementation](#page-121-0) and/or [BuildActionMani-](#page-128-3)

[\[TPS\\_BSWMDT\\_04083\]](#page-82-4) Locking behavior is not described for [BswModuleEntity](#page-69-0)-s

[\[TPS\\_BSWMDT\\_04085\]](#page-128-1) [Implementation](#page-121-0) refers to a [BuildActionManifest](#page-128-3)

[\[TPS\\_BSWMDT\\_04090\]](#page-197-3) Variation Points for [BswModuleEntry](#page-33-1) arguments [\[TPS\\_BSWMDT\\_04091\]](#page-40-1) Function signature containing the keyword **enum** in C

[\[TPS\\_BSWMDT\\_04094\]](#page-182-0) Details of [McDataInstance](#page-165-0) for rapid prototyping [\[TPS\\_BSWMDT\\_04095\]](#page-183-0) Relationships between [McDataInstance](#page-165-0)s

[\[TPS\\_BSWMDT\\_04096\]](#page-184-0) Split between different use cases of [McSupportData](#page-162-2) [\[TPS\\_BSWMDT\\_04097\]](#page-135-1) Assigning different header files per section prefix [\[TPS\\_BSWMDT\\_04098\]](#page-53-0) Declaration of [BswModuleClientServerEntry](#page-52-1)

[\[TPS\\_BSWMDT\\_04099\]](#page-53-1) Semantics of [BswModuleClientServerEntry](#page-52-1) attributes

[\[TPS\\_BSWMDT\\_04105\]](#page-77-1) Usage of [BswAsynchronousServerCallResultPoint](#page-78-1) [\[TPS\\_BSWMDT\\_04106\]](#page-79-2) [BswModuleEntity](#page-69-0) attributes for sender-receiver data exchange

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04092\]](#page-134-0) Provide memory mapping header file names [\[TPS\\_BSWMDT\\_04093\]](#page-141-2) Memory classes for compiler abstraction

[\[TPS\\_BSWMDT\\_04100\]](#page-54-1) Different ways of referring [BswModuleEntry](#page-33-1) [\[TPS\\_BSWMDT\\_04101\]](#page-54-2) Declaration of [providedData](#page-30-6) and [requiredData](#page-31-3) [\[TPS\\_BSWMDT\\_04102\]](#page-76-1) Usage of [BswSynchronousServerCallPoint](#page-77-2)

[\[TPS\\_BSWMDT\\_04104\]](#page-77-0) Usage of [BswAsynchronousServerCallPoint](#page-77-3)

[\[TPS\\_BSWMDT\\_04103\]](#page-71-1) [BswModuleEntity](#page-69-0) reentrancy level

[\[TPS\\_BSWMDT\\_04107\]](#page-99-0) Data reception policy

257 of 325

**Number Heading**

[\[TPS\\_BSWMDT\\_04108\]](#page-110-0) [BswInternalBehavior](#page-64-0) containing [BswModuleEntity](#page-69-0)-s executed

[\[TPS\\_BSWMDT\\_04109\]](#page-111-0) [BswInternalBehavior](#page-64-0) for the same AUTOSAR Service provided

[\[TPS\\_BSWMDT\\_04114\]](#page-168-1) Use the hierarchical structuring of [McDataInstance](#page-165-0).[subElement](#page-167-2)s

**Table A.7: Added Specification Items in 4.1.1**

on different partitions

on different partitions

[\[TPS\\_BSWMDT\\_04115\]](#page-168-2) Use of indexing for array element of [subElement](#page-167-2)s

[\[constr\\_1275\]](#page-86-7) Applicability of reference [startsOnEvent](#page-86-4) for [BswScheduleEvent](#page-86-3)

[\[constr\\_4071\]](#page-108-2) Synchronized runnables and schedulable entities must be consistent

[\[constr\\_4066\]](#page-90-3) [BswModeSwitchEvent](#page-91-0) and the definition of [ModeTransition](#page-43-2) [constr\_4067] Exclusive usage of data references in [McFunctionDataRefSet](#page-174-0) [\[constr\\_4068\]](#page-175-3) Semantics of [McFunctionDataRefSet](#page-174-0).flatInstanceDescriptor

[\[constr\\_4069\]](#page-176-0) Semantics of [McFunctionDataRefSet](#page-174-0).[mcDataInstance](#page-175-2) [\[constr\\_4070\]](#page-96-2) Applicability of [BswModuleEntity](#page-69-0).[activationReason](#page-69-2)

[\[constr\\_4072\]](#page-135-3) Constraints of [SectionNamePrefix](#page-140-1).[implementedIn](#page-140-2) [\[constr\\_4073\]](#page-183-2) [McDataAccessDetails](#page-183-1) shall refer to one ECU Extract [\[constr\\_4074\]](#page-53-4) Compatibility of [BswModuleClientServerEntry](#page-52-1)-s [\[constr\\_4075\]](#page-55-3) Constraints for [providedData](#page-30-6) and [requiredData](#page-31-3) [\[constr\\_4076\]](#page-54-4) Constraints on [BswModuleEntry](#page-33-1) used for Client-Server [\[constr\\_4077\]](#page-71-3) Constraints for [BswModuleEntity](#page-69-0).reentrancyLevel [\[constr\\_4078\]](#page-93-5) Consistent usage of [BswOperationInvokedEvent](#page-93-1) [\[constr\\_4079\]](#page-78-2) [calledEntry](#page-77-5) constraints for client-server calls

[\[constr\\_4081\]](#page-90-4) Mode group used by BSW mode manager error event

[\[constr\\_4084\]](#page-108-3) Consistency of references of [InternalBehavior](#page-63-0) [\[constr\\_4085\]](#page-108-4) Consistency of references of [InternalBehavior](#page-63-0)

[BswInternalBehavior](#page-64-0)

<span id="page-257-1"></span>**A.4.5 Deleted Specification Items in R4.1.1**

<span id="page-257-2"></span>**A.4.6 Deleted Constraints in R4.1.1**

N/A

N/A

258 of 325

[\[constr\\_1276\]](#page-86-8) Applicability of reference [startsOnEvent](#page-86-4) for [BswOperationInvokedEvent](#page-93-1)

[\[constr\\_4083\]](#page-112-1) [BswDistinguishedPartition](#page-112-0) shall be used only in the context of a particular

**Table A.8: Added Constraints in R4.1.1**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04111\]](#page-247-0) BswServiceDependency refers to Dem\_SetEventStatus() [\[TPS\\_BSWMDT\\_04112\]](#page-247-1) BswServiceDependency refers to InitMonitorForEvent [\[TPS\\_BSWMDT\\_04113\]](#page-214-1) Rule for setting [RoleBasedPortAssignment](#page-289-3).[role](#page-289-4)

[\[TPS\\_BSWMDT\\_04110\]](#page-246-0) Declaration of production errors

<span id="page-257-0"></span>**A.4.4 Added Constraints in R4.1.1**

[\[constr\\_4080\]](#page-100-5) Existence of reception policy

**Number Heading**

<span id="page-258-0"></span>**A.5 Constraint History of this Document according to AUTOSAR**

[\[constr\\_4086\]](#page-35-4) invocation of [ExecutableEntity](#page-68-1)s by direct function call dependent from [BswExe-](#page-34-5)

[\[constr\\_4088\]](#page-226-1) Existence of [RoleBasedDataTypeAssignment](#page-213-1).[role](#page-213-3) vs. [RoleBasedDataAs-](#page-212-0)

**Table A.9: Added Constraints in R4.2.1**

[\[TPS\\_BSWMDT\\_04113\]](#page-214-1) Rule for setting [RoleBasedBswModuleEntryAssignment](#page-210-2).[role](#page-289-4)

**Table A.10: Changed Specification Items in 4.2.1**

[TPS\_ BSWMDT\_04118] Setup for Nvm Use Case: RAM Block synchronised with explicit syn-

[\[TPS\\_BSWMDT\\_04119\]](#page-228-2) Setup for Function Inhibition Manager Service use Case: read function

[\[TPS\\_BSWMDT\\_04121\]](#page-234-1) Basic Software Module offers [BswModuleEntry](#page-33-1)s to read/write current value via diagnostic services [\[TPS\\_BSWMDT\\_04122\]](#page-234-2) Basic Software Module offers [BswModuleEntry](#page-33-1)s to start/stop or request routines via diagnostic services [\[TPS\\_BSWMDT\\_04123\]](#page-235-0) Basic Software Module offers [BswModuleEntry](#page-33-1)s BswMod-

— AUTOSAR CONFIDENTIAL —

uleEntrys to adjust the IO signal via diagnostic services

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04120\]](#page-229-1) Basic Software Module implements a Diagnostic Monitor

[TPS\_ BSWMDT\_04116] Setup for Nvm Use Case: Permanent RAM Block [TPS\_ BSWMDT\_04117] Setup for Nvm Use Case: Temporary RAM Block

chronisation

permission

**R4.2.1**

**Number Heading**

N/A

N/A

259 of 325

<span id="page-258-1"></span>**A.5.1 Changed Constraints in R4.2.1**

<span id="page-258-2"></span>**A.5.2 Added Constraints in R4.2.1**

[cutionContext](#page-34-5) [\[constr\\_4087\]](#page-39-2) Usage of category "MACRO"

[signment](#page-212-0).[role](#page-212-3)

<span id="page-258-4"></span>**A.5.4 Changed Specification Items in R4.2.1**

<span id="page-258-5"></span>**A.5.5 Added Specification Items in R4.2.1**

<span id="page-258-3"></span>**A.5.3 Deleted Constraints in R4.2.1**

**Number Heading**

**Number Heading**

[\[TPS\\_BSWMDT\\_04124\]](#page-236-0) Basic Software Module offers [BswModuleEntry](#page-33-1)s to access protocol, session and security information [\[TPS\\_BSWMDT\\_04125\]](#page-236-1) Basic Software Module offers [BswModuleEntry](#page-33-1)s for the Seed adn Key handling for security level access

**Table A.11: Added Specification Items in 4.2.1**

<span id="page-259-1"></span>**A.6 Constraint History of this Document according to AUTOSAR**

[\[TPS\\_BSWMDT\\_04118\]](#page-226-2) Setup for Nvm Use Case: RAM Block synchronised with explicit syn-

**Table A.12: Added Traceables in 4.2.2**

**Table A.13: Changed Traceables in 4.2.2**

[TPS\_ BSWMDT\_04118] Setup for Nvm Use Case: RAM Block synchronised with explicit syn-

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-259-0"></span>**A.5.6 Deleted Specification Items in R4.2.1**

N/A

**R4.2.2**

<span id="page-259-2"></span>**A.6.1 Added Traceables in 4.2.2**

**Id Heading** [\[TPS\\_BSWMDT\\_04076\]](#page-20-1) ECUC features

<span id="page-259-3"></span>**A.6.2 Changed Traceables in 4.2.2**

**Id Heading**

<span id="page-259-4"></span>**A.6.3 Deleted Traceables in 4.2.2**

**Id Heading**

[TPS\_BSWMDT\_GEN\_04076] ECUC features

260 of 325

[\[TPS\\_BSWMDT\\_04077\]](#page-20-2) Timing requirements and guarantees

[\[TPS\\_BSWMDT\\_04126\]](#page-20-0) General meta-model methodology [\[TPS\\_BSWMDT\\_04127\]](#page-208-3) Callback header declarations

[\[TPS\\_BSWMDT\\_04116\]](#page-223-4) Setup for Nvm Use Case: Permanent RAM Block [\[TPS\\_BSWMDT\\_04117\]](#page-225-1) Setup for Nvm Use Case: Temporary RAM Block

[\[TPS\\_BSWMDT\\_04027\]](#page-100-1) Local BSW data accessed via BSW Scheduler API

[TPS\_ BSWMDT\_04116] Setup for Nvm Use Case: Permanent RAM Block [TPS\_ BSWMDT\_04117] Setup for Nvm Use Case: Temporary RAM Block

chronization

[TPS\_BSWMDT\_GEN] General meta-model methodology

[TPS\_BSWMDT\_GEN\_04077] Timing requirements and guarantees

[\[TPS\\_BSWMDT\\_04128\]](#page-101-0) BSW measurement data accessed via BSW Scheduler API

chronization

**Table A.14: Deleted Traceables in 4.2.2**

[\[constr\\_4089\]](#page-209-1) Association [callbackHeader](#page-124-5) is only applicable for BSW modules

[\[constr\\_4090\]](#page-209-2) The [callbackHeader](#page-124-5) reference has to be consistent with behavior reference

**Table A.15: Added Constraints in 4.2.2**

<span id="page-260-3"></span>**A.7 Constraint History of this Document according to AUTOSAR**

[\[TPS\\_BSWMDT\\_04129\]](#page-239-3) Definition a Supervised Entity in a Basic Software Module

[TPS\_BSWMDT\_04131] Basic Software Module reads the current ECU mode (fixed vari-

[TPS\_BSWMDT\_04132] Basic Software Module shall keep the ECU alive (fixed variant) [TPS\_BSWMDT\_04133] Basic Software Module wants to select a shutdown target (fixed

[TPS\_BSWMDT\_04134] Basic Software Module wants to select a boot target (fixed vari-

[\[TPS\\_BSWMDT\\_04135\]](#page-241-2) Basic Software Module wants to select a shutdown target (flexi-

[\[TPS\\_BSWMDT\\_04136\]](#page-242-2) Basic Software Module wants to select a boot target (flexible vari-

[\[TPS\\_BSWMDT\\_04137\]](#page-242-3) Basic Software Module wants to use an alarm clock (flexible vari-

[\[TPS\\_BSWMDT\\_04139\]](#page-230-1) Dem Use Case: Bsw Module implements a hardware shutdown

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-260-0"></span>**A.6.4 Added Constraints in 4.2.2**

<span id="page-260-1"></span>**A.6.5 Changed Constraints in 4.2.2**

<span id="page-260-2"></span>**A.6.6 Deleted Constraints in 4.2.2**

<span id="page-260-4"></span>**A.7.1 Added Traceables in 4.3.0**

**Id Heading**

[\[TPS\\_BSWMDT\\_04130\]](#page-27-3) Linkage of [BswModuleEntry](#page-33-1)

ant)

ant)

ant)

ant)

variant)

ble variant)

[\[TPS\\_BSWMDT\\_04138\]](#page-107-0) Determination of the [BswModuleEntry](#page-33-1) symbol

[\[TPS\\_BSWMDT\\_04142\]](#page-57-1) Standardized values of attribute [countProfile](#page-56-4)

[\[TPS\\_BSWMDT\\_04140\]](#page-56-5) [AccessCount](#page-56-2).[value](#page-56-3) describes an intrinsic property [\[TPS\\_BSWMDT\\_04141\]](#page-57-0) The attribute [countProfile](#page-56-4) denotes the counting rules

**Id Heading**

none

none

261 of 325

**R4.3.0**

[\[TPS\\_BSWMDT\\_04143\]](#page-58-1) [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES, Explicit Communication, single access [\[TPS\\_BSWMDT\\_04144\]](#page-58-2) [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES, Explicit Communication, multiple accesses [\[TPS\\_BSWMDT\\_04145\]](#page-58-3) [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES, Implicit

[\[TPS\\_BSWMDT\\_04146\]](#page-59-1) [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES, Implicit

[\[TPS\\_BSWMDT\\_04147\]](#page-59-2) [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES, Server

[\[TPS\\_BSWMDT\\_04148\]](#page-59-3) [countProfile](#page-56-4) DISTINGUISH\_SINGULAR\_ACCESSES, Server

[\[TPS\\_BSWMDT\\_04157\]](#page-240-1) Definition of Checkpoints for a Supervised Entity in a Basic Soft-

[\[TPS\\_BSWMDT\\_04158\]](#page-241-3) Setup for a Basic Software Module which sets or gets Global Su-

[\[TPS\\_BSWMDT\\_04159\]](#page-184-1) Standardized values of attribute [RoleBasedMcDataAssign-](#page-184-2)

[\[TPS\\_BSWMDT\\_04160\]](#page-187-0) [RptComponent](#page-187-2) represents a software component or basic software

[\[TPS\\_BSWMDT\\_04161\]](#page-187-1) [RptExecutableEntity](#page-188-1) represents a [ExecutableEntity](#page-68-1) with

[\[TPS\\_BSWMDT\\_04162\]](#page-188-0) [RptExecutableEntityEvent](#page-188-2) represents a [RTEEvent](#page-287-1) or [Bsw-](#page-86-2)[Event](#page-86-2) for with rapid prototyping support [\[TPS\\_BSWMDT\\_04163\]](#page-191-1) [RptExecutionContext](#page-192-1) represents a common environment for a set

**Table A.16: Added Traceables in 4.3.0**

[\[TPS\\_BSWMDT\\_04010\]](#page-37-1) [SwServiceArg](#page-37-2).[swDataDefProps](#page-37-4).[implementationDataType](#page-296-0) [\[TPS\\_BSWMDT\\_04011\]](#page-38-0) [SwServiceArg](#page-37-2).[swDataDefProps](#page-37-4).[swPointerTargetProps](#page-298-0)

of [RptExecutableEntity](#page-188-1)s or McDatainstances

rapid prototyping support

[\[TPS\\_BSWMDT\\_04149\]](#page-60-0) Structuring according [ExecutableEntity](#page-68-1)s

[\[TPS\\_BSWMDT\\_04156\]](#page-33-0) Usage of [functionPrototypeEmitter](#page-33-7)

ware Module

pervision Status

[ment](#page-184-2).[role](#page-184-3)

[\[TPS\\_BSWMDT\\_04164\]](#page-192-0) Description of implicit communication buffers

[\[TPS\\_BSWMDT\\_04016\]](#page-47-1) Location of standardized [BswModuleEntry](#page-33-1)-s [\[TPS\\_BSWMDT\\_04017\]](#page-47-2) Reference to standardized [BswModuleEntry](#page-33-1)-s

[\[TPS\\_BSWMDT\\_04066\]](#page-203-3) Relevant elements for ICS on Interface level [\[TPS\\_BSWMDT\\_04087\]](#page-175-0) Scope of [McFunctionDataRefSet](#page-174-0)s

[\[TPS\\_BSWMDT\\_04100\]](#page-54-1) Different ways of referring [BswModuleEntry](#page-33-1)

[\[TPS\\_BSWMDT\\_04026\]](#page-100-2) Local BSW data without RTE or BSW Scheduler support

[\[TPS\\_BSWMDT\\_04111\]](#page-247-0) BswServiceDependency refers to Dem\_SetEventStatus() [\[TPS\\_BSWMDT\\_04120\]](#page-229-1) Basic Software Module implements a Diagnostic Monitor

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[TPS\\_BSWMDT\\_04002\]](#page-27-2) Provision of [BswModuleEntry](#page-33-1)

[\[TPS\\_BSWMDT\\_04025\]](#page-89-1) Mode switches and events in BSW

<span id="page-261-0"></span>**A.7.2 Changed Traceables in 4.3.0**

**Id Heading**

262 of 325

module

[\[TPS\\_BSWMDT\\_04151\]](#page-60-2) Structuring according different [countProfile](#page-56-4) definitions [\[TPS\\_BSWMDT\\_04152\]](#page-249-6) Setup for Default Error Tracer Service use Case: report failure:

[\[TPS\\_BSWMDT\\_04154\]](#page-80-0) [ExclusiveArea](#page-80-1) is entered and exit by common set of API [\[TPS\\_BSWMDT\\_04155\]](#page-81-0) [ExclusiveArea](#page-80-1) is entered and exit by individual set of API

[\[TPS\\_BSWMDT\\_04150\]](#page-60-1) Structuring according Variants

[\[TPS\\_BSWMDT\\_04153\]](#page-27-4) Usage of [BswModuleEntry](#page-33-1)

Communication and parameter accesses, single access

Communication and parameter accesses, multiple accesses

calls, issued Triggers, Mode Switch Notifications, single access

calls, issued Triggers, Mode Switch Notifications, multiple accesses

[\[TPS\\_BSWMDT\\_04122\]](#page-234-2) Basic Software Module offers [BswModuleEntry](#page-33-1)s to start/stop or request routines via diagnostic services

**Table A.17: Changed Traceables in 4.3.0**

**Table A.18: Deleted Traceables in 4.3.0**

**Table A.19: Added Constraints in 4.3.0**

[\[constr\\_4086\]](#page-35-4) invocation of [ExecutableEntity](#page-68-1)s by direct function call dependent from [BswEx-](#page-34-5)

**Table A.20: Changed Constraints in 4.3.0**

**Table A.21: Deleted Constraints in 4.3.0**

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_BSWMDT\\_04128\]](#page-101-0) BSW measurement data accessed via BSW Scheduler API

<span id="page-262-0"></span>**A.7.3 Deleted Traceables in 4.3.0**

**Id Heading**

<span id="page-262-1"></span>**A.7.4 Added Constraints in 4.3.0**

<span id="page-262-2"></span>**A.7.5 Changed Constraints in 4.3.0**

[\[constr\\_4015\]](#page-76-4) [calledEntry](#page-76-2) constraints for direct calls [\[constr\\_4020\]](#page-27-7) Categories of [BswModuleDescription](#page-29-2) [\[constr\\_4021\]](#page-38-3) Implementation policy of function pointer target [\[constr\\_4022\]](#page-72-0) [BswModuleEntity](#page-69-0) only uses the module's interface

[ecutionContext](#page-34-5)

<span id="page-262-3"></span>**A.7.6 Deleted Constraints in 4.3.0**

**Id Heading**

263 of 325

**Id Heading**

**Id Heading**

[TPS\_BSWMDT\_04037] BswDebugInfo

[TPS\_BSWMDT\_04003] [BswModuleDependency](#page-46-0)

[TPS\_BSWMDT\_04038] Data types for debug data

[\[constr\\_4091\]](#page-60-3) [AccessCount](#page-56-2).[value](#page-56-3) needs to be unambiguous

[\[constr\\_4094\]](#page-28-2) compatibility of [SwServiceArg](#page-37-2) in role [returnType](#page-34-0) [\[constr\\_4095\]](#page-28-3) Compatibility of [SwServiceArg](#page-37-2) in role [argument](#page-33-2)

[\[constr\\_4092\]](#page-248-2) Number of [ErrorTracerNeeds](#page-249-1) in [BswInternalBehavior](#page-64-0)

[\[constr\\_4096\]](#page-28-4) Matching [BswModuleEntry](#page-33-1)s should have compatible attributes [\[constr\\_4097\]](#page-81-1) Limitation on the number of [BswExclusiveAreaPolicy](#page-80-2)s

[\[constr\\_4093\]](#page-28-1) Entries linked to [BswModuleEntry](#page-33-1)s shall have compatible signature

[\[constr\\_4071\]](#page-108-2) Synchronized runnables and schedulable entities must be consistent

[\[constr\\_4077\]](#page-71-3) Constraints for [BswModuleEntity](#page-69-0).reentrancyLevel

[\[constr\\_4079\]](#page-78-2) [calledEntry](#page-77-5) constraints for client-server calls

[constr\_4036] Entries linked to [BswModuleDescription](#page-29-2)

[constr\_4037] Entries linked to ARMetaClassBswModuleDependency

Basic Software Module offers [BswModuleEntry](#page-33-1)s to read value

Basic Software Module offers [BswModuleEntry](#page-33-1)s to read vehi-

Setup for Function Inhibition Manager Service use Case: read function

Basic Software Module offers [BswModuleEntry](#page-33-1)s for the Seed adn Key handling for security level access and the optional security

<span id="page-263-0"></span>**A.8 Constraint History of this Document according to AUTOSAR**

cle information via OBD services

attempt counter handling

**Table A.22: Added Traceables in 4.3.1**

**Table A.23: Changed Traceables in 4.3.1**

**Table A.24: Added Constraints in 4.3.1**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

via OBD services

permission

[\[constr\\_4098\]](#page-94-4) No mode disabling for [BswOperationInvokedEvent](#page-93-1)

**R4.3.1**

[\[TPS\\_BSWMDT\\_04165\]](#page-238-0)

[\[TPS\\_BSWMDT\\_04166\]](#page-238-1)

[\[TPS\\_BSWMDT\\_04167\]](#page-228-3)

[\[TPS\\_BSWMDT\\_04125\]](#page-236-1)

none

none

none

264 of 325

<span id="page-263-1"></span>**A.8.1 Added Traceables in 4.3.1**

**Number Heading**

<span id="page-263-2"></span>**A.8.2 Changed Traceables in 4.3.1**

**Number Heading**

<span id="page-263-3"></span>**A.8.3 Deleted Traceables in 4.3.1**

<span id="page-263-4"></span>**A.8.4 Added Constraints in 4.3.1**

<span id="page-263-5"></span>**A.8.5 Changed Constraints in 4.3.1**

<span id="page-263-6"></span>**A.8.6 Deleted Constraints in 4.3.1**

**Number Heading**

Basic Software Module implements the ability to accept data for upload and/or provide data for download. For this purpose the Basic Software Module provides a [BswModuleEntry](#page-33-1) that connects to

<span id="page-264-0"></span>**A.9 Constraint History of this Document according to AUTOSAR**

[\[TPS\\_BSWMDT\\_04171\]](#page-250-3) HtssM Service Use Case: Query results of hardware tests

the Dcm service component.

**Table A.25: Added Traceables in 4.4.0**

**Table A.26: Changed Traceables in 4.4.0**

[TPS\_BSWMDT\_04131] Basic Software Module reads the current ECU mode (fixed vari-

[TPS\_BSWMDT\_04132] Basic Software Module shall keep the ECU alive (fixed variant) [TPS\_BSWMDT\_04133] Basic Software Module wants to select a shutdown target (fixed

[TPS\_BSWMDT\_04134] Basic Software Module wants to select a boot target (fixed vari-

**Table A.27: Deleted Traceables in 4.4.0**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**R4.4.0**

[\[TPS\\_BSWMDT\\_04172\]](#page-237-2)

<span id="page-264-1"></span>**A.9.1 Added Traceables in 4.4.0**

**Number Heading**

<span id="page-264-2"></span>**A.9.2 Changed Traceables in 4.4.0**

**Number Heading**

<span id="page-264-3"></span>**A.9.3 Deleted Traceables in 4.4.0**

**Number Heading**

265 of 325

[\[TPS\\_BSWMDT\\_04168\]](#page-177-1) Semantics of [McGroup](#page-178-0)

[\[TPS\\_BSWMDT\\_04170\]](#page-179-1) Usage of [McGroup](#page-178-0)

[\[TPS\\_BSWMDT\\_04169\]](#page-179-0) Scope of [McGroupDataRefSet](#page-179-2)s

[\[TPS\\_BSWMDT\\_04032\]](#page-116-3) [Implementation](#page-121-0).[hwElement](#page-121-1)

ant)

variant)

ant)

<span id="page-265-0"></span>**A.9.4 Added Constraints in 4.4.0**

[\[constr\\_4099\]](#page-115-2) Support of multiple instantiation

<span id="page-265-1"></span>**A.9.5 Changed Constraints in 4.4.0**

<span id="page-265-2"></span>**A.9.6 Deleted Constraints in 4.4.0**

[\[constr\\_4100\]](#page-115-3) Uniqueness of module implementation prefixes

[\[constr\\_4103\]](#page-134-1) Name convention for [SectionNamePrefix](#page-140-1)

[\[constr\\_4101\]](#page-180-1) Semantics of [McGroupDataRefSet](#page-179-2).flatInstanceDescriptor

[\[constr\\_4068\]](#page-175-3) [McFunctionDataRefSet](#page-174-0).flatInstanceDescriptor's semantic

[\[constr\\_4071\]](#page-108-2) Synchronized runnables and schedulable entities must be consistent

[constr\_4067] Exclusive usage of data references in [McFunctionDataRefSet](#page-174-0)

[\[constr\\_4069\]](#page-176-0) [McFunctionDataRefSet](#page-174-0).[mcDataInstance](#page-175-2)'s semantic

**Table A.28: Added Constraints in 4.4.0**

**Table A.29: Changed Constraints in 4.4.0**

**Table A.30: Deleted Constraints in 4.4.0**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[\[constr\\_4102\]](#page-180-2) Semantics of [McGroupDataRefSet](#page-179-2).[mcDataInstance](#page-179-3)

[\[constr\\_4104\]](#page-134-2) Referencing of [MemorySection](#page-136-0)s to [SectionNamePrefix](#page-140-1)

**Number Heading**

**Number Heading**

**Number Heading**

266 of 325

<span id="page-266-0"></span>**B Mentioned Class Tables**

<span id="page-266-2"></span>packages of course).

*Class ARElement* (abstract)

Set

*[Referrable](#page-288-1)*

*Class* **ARPackage**

267 of 325

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-288-1) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, [AliasNameSet,](#page-267-0) ApplicationPartition, *AutosarData*

<span id="page-266-1"></span>**Table B.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

<span id="page-266-3"></span>arPackage [ARPackage](#page-266-1) \* aggr This represents a sub package within an ARPackage,

5

— AUTOSAR CONFIDENTIAL —

ARPackages are open sets. This means that in a file based description system multiple files can be used

thus allowing for an unlimited package hierarchy.

vh.latestBindingTime=blueprintDerivationTime

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=30

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*Type*, *BaseType*, BlueprintMappingSet, [BswEntryRelationshipSet,](#page-50-0) [BswModuleDescription,](#page-29-2) [BswModule](#page-33-1) [Entry,](#page-33-1) [BuildActionManifest,](#page-128-3) CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceTo BswModuleEntryBlueprintMapping, Collection, [CompuMethod,](#page-273-1) ConsistencyNeedsBlueprintSet, Constant Specification, ConstantSpecificationMappingSet, CryptoServiceCertificate, CryptoServiceKey, Crypto ServicePrimitive, DataConstr, DataExchangePoint, DataTransformationSet, [DataTypeMappingSet,](#page-274-0) *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DiagnosticMasterTo SlaveEventMappingSet, Documentation, EcucDefinitionCollection, EcucDestinationUriDefSet, [Ecuc](#page-275-1) [ModuleConfigurationValues,](#page-275-1) [EcucModuleDef,](#page-276-0) EcucValueCollection, EndToEndProtectionSet, Evaluated VariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, [FlatMap,](#page-279-0) General PurposeConnection, HwCategory, [HwElement,](#page-280-0) HwType, IPv6ExtHeaderFilterSet, *[Implementation](#page-121-0)*, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, LifeCycleInfoSet, LifeCycle StateDefinitionGroup, [McFunction,](#page-173-0) [McGroup,](#page-178-0) [ModeDeclarationGroup,](#page-42-0) ModeDeclarationMappingSet, PhysicalDimension, PhysicalDimensionMappingSet, *PortInterface*, PortInterfaceMappingSet, Port PrototypeBlueprint, PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, [RapidPrototypingScenario,](#page-288-2) SdgDef, [SwAddrMethod,](#page-138-0) SwAxisType, *SwComponentType*, SwRecord Layout, [SwSystemconst,](#page-299-2) SwSystemconstantValueSet, [SwcBswMapping,](#page-105-2) [System,](#page-303-0) SystemSignal, System SignalGroup, TcpOptionFilterSet, *TimingExtension*, TransformationPropsSet, Unit, UnitGroup, ViewMap

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

the basis for all relative references within the package. The base needs to be selected according to the base

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortLabel vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

xml.sequenceOffset=20

attribute within the references. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortLabel xml.sequenceOffset=10

4

<span id="page-267-3"></span>referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

**Table B.2: ARPackage**

<span id="page-267-0"></span>**Table B.3: AdditionalBindingTimeEnum**

*Note* This meta-class represents a set of AliasNames. The AliasNameSet can for example be an input to the

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-281-1)*, *Multilanguage*

**Table B.4: AliasNameSet**

— AUTOSAR CONFIDENTIAL —

aliasName AliasNameAssignment 1..\* aggr AliasNames contained in the AliasNameSet.

*Note* This enumeration specifies the additional binding times applicable for vh.latestBindingTime of

The point in time when an object is created from a blueprint.

<span id="page-267-2"></span>element PackageableElement \* aggr Elements that are part of this package

*Class* **ARPackage**

*Enumeration* **AdditionalBindingTimeEnum**

*Literal Description*

*Class* **AliasNameSet**

blueprintDerivation

<span id="page-267-1"></span>Time

268 of 325

variation points.

postBuild After the executable has been built.

A2L-Generator.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=AliasNameSets

*Referrable*, *PackageableElement*, *[Referrable](#page-288-1)*

*Class ApplicationDataType* (abstract)

Types only.

*Class* **ArgumentDataPrototype**

direction [ArgumentDirection](#page-39-1) [Enum](#page-39-1)

serverArgument ImplPolicy

asynchronous ServerCallPoint

269 of 325

*Referrable*, *[Referrable](#page-288-1)*

ServerArgumentImpl PolicyEnum

*Class* **AsynchronousServerCallResultPoint**

AsynchronousServer

CallPoint

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

<span id="page-268-1"></span>whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, ApplicationPrimitiveDataType

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

owned by a particular ClientServerOperation.

*Attribute Type Mul. Kind Note* – – – – –

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-288-1)*

<span id="page-268-2"></span>**Table B.5: ApplicationDataType**

*Note* An argument of an operation, much like a data element, but also carries direction information and is

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-269-2)*, *[DataPrototype](#page-274-1)*, *[Identifiable](#page-281-1)*, *Multilanguage*

**Table B.6: ArgumentDataPrototype**

*Note* If a RunnableEntity owns a AsynchronousServerCallResultPoint it is entitled to get the result of the

*Base ARObject*, *[AbstractAccessPoint](#page-56-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*,

**Table B.7: AsynchronousServerCallResultPoint**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ServerCall

referenced AsynchronousServerCallPoint.

*MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

Point or can lead to the invocation of a RunnableEntity.

prototype.

If it is associated with AsynchronousServerCallReturnsEvent, this RTEEvent notifies the completion of the required ClientServerOperation or a timeout. The occurrence of this event can either unblock a Wait

returned.

1 attr This attribute specifies the direction of the argument

<span id="page-268-0"></span>primitive arguments and structures.

1 ref The referenced Asynchronous Server Call Point defines

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the asynchronous server call from which the results are

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

ComponentType can be located in a different physical file.

**Tags:** atp.Splitkey=internalBehavior, variationPoint.short

Therefore the aggregation is «atpSplitable». **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

*Class AtomicSwComponentType* (abstract)

*Class AtpBlueprint* (abstract)

Timing

*Class AutosarDataPrototype* (abstract)

270 of 325

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-269-0"></span>distributed across multiple ECUs.

Type, [ServiceSwComponentType](#page-293-0) *Attribute Type Mul. Kind Note*

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior [SwcInternalBehavior](#page-300-0) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses* [ArgumentDataPrototype,](#page-268-2) [ParameterDataPrototype,](#page-102-2) [VariableDataPrototype](#page-102-0)

blueprint meta-classes inherit from this one. *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

*Note* Base class for prototypical roles of an AutosarDataType.

*Attribute Type Mul. Kind Note*

<span id="page-269-1"></span>**Table B.8: AtomicSwComponentType**

*Note* This meta-class represents the ability to act as a Blueprint. As this class is an abstract one, particular

*Subclasses* [ARPackage,](#page-266-1) *AbstractImplementationDataType*, AclObjectSet, AclOperation, AclPermission, AclRole,

blueprintPolicy BlueprintPolicy \* aggr This role indicates whether the blueprintable element will

<span id="page-269-2"></span>**Table B.9: AtpBlueprint**

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-274-1)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

**Table B.10: AutosarDataPrototype**

— AUTOSAR CONFIDENTIAL —

type AutosarDataType 1 tref This represents the corresponding data type.

[AliasNameSet,](#page-267-0) *[ApplicationDataType](#page-268-1)*, [BswEntryRelationshipSet,](#page-50-0) [BswModuleDescription,](#page-29-2) [BswModule](#page-33-1) [Entry,](#page-33-1) *BuildActionEntity*, BuildActionEnvironment, [BuildActionManifest,](#page-128-3) ClientServerInterfaceToBsw ModuleEntryBlueprintMapping, [CompuMethod,](#page-273-1) ConsistencyNeeds, DataConstr, [DataTypeMappingSet,](#page-274-0) EcucDefinitionCollection, EcucDestinationUriDefSet, [EcucModuleDef,](#page-276-0) [FlatMap,](#page-279-0) KeywordSet, LifeCycle State, LifeCycleStateDefinitionGroup, [ModeDeclarationGroup,](#page-42-0) *PortInterface*, *PortInterfaceMapping*, Port InterfaceMappingSet, PortPrototypeBlueprint, [SwAddrMethod,](#page-138-0) [SwBaseType,](#page-293-1) *SwComponentType*, Vfb

*[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-288-1)*, *SwComponentType Subclasses* ApplicationSwComponentType, [ComplexDeviceDriverSwComponentType,](#page-273-0) [EcuAbstractionSwComponent](#page-275-0)

[Type,](#page-275-0) NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

Label

ComponentType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

be modifiable or not motifiable.

**Stereotypes:** isOfType

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

parameter is either imported via a port or is part of a

DataPrototypes rather than VariableDataPrototypes. Pointing the reference to a VariableDataPrototype is limited to special use cases, e.g. if the AutosarParameter Ref is used in the context of an SwAxisGrouped. This reference is used if the arParameter is local to the

Of course, it would technically also be feasible to use an InstanceRef for this case. However, the InstanceRef would not have a contextElement (because the current

Hence, the local instance is a special case which may provide further optimization. Therefore an explicit

*Class* **AutosarParameterRef**

<span id="page-270-1"></span>cases:

*Base ARObject*

*Class* **AutosarVariableRef**

cases: localVariable:

autosarVariable:

a curve)

autosar Parameter

271 of 325

localParameter:

autosarVariable:

for a curve)

autosarParameterInImplDatatype:

*Attribute Type Mul. Kind Note*

(e.g. sharedAxis for a curve)

ImplementationDatatype

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements

*Note* This class represents a reference to a parameter within AUTOSAR which can be one of the following use

• a parameter provided via PortPrototype which is used as whole (e.g. parameterAccess)

• an element inside of a composite local parameter typed by ImplementationDatatype • an element inside of a composite parameter provided via PortPrototype and typed by

[DataPrototype](#page-274-1) 0..1 iref This instance reference is used if the callibration

localParameter [DataPrototype](#page-274-1) 0..1 ref In the majority of cases this reference goes to Parameter

<span id="page-270-0"></span>**Table B.11: AutosarParameterRef**

*Note* This class represents a reference to a variable within AUTOSAR which can be one of the following use

• a variable provided via Port which is used as whole (e.g. dataAccesspoints)

5

— AUTOSAR CONFIDENTIAL —

• localVariable which is used as whole (e.g. InterRunnableVariable, inputValue for curve)

• an element inside of a composite local variable typed by ApplicationDatatype (e.g. inputValue for

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

5

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements

• an element inside of a composite local parameter typed by ApplicationDatatype (e.g. sharedAxis

• an element inside of a composite parameter provided via Port and typed by ApplicationDatatype

composite data structure.

current component.

instance is the context).

reference is provided for this case.

• localParameter which is used as whole (e.g. sharedAxis for curve)

and/or which is part of a CompositeDataType.

component. It would also be possible to use the instance

Such an instance ref would not have a contextElement,

But the local instance is a special case which may provide further optimization. Therefore an expclicit reference is

0..1 aggr This is used if the target variable is inside of variableData Prototype typed by an ImplementationDataType.

since the current instance is the context.

4

autosarVariable [DataPrototype](#page-274-1) 0..1 iref This references a variable which is provided by a port

localVariable [VariableDataPrototype](#page-102-0) 0..1 ref This reference is used if the variable is local to the current

**Table B.12: AutosarVariableRef**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

(e.g. inputValue for a curve)

Datatype (e.g. inputValue for a curve)

autosarVariableInImplDatatype:

Data mapping)

*Attribute Type Mul. Kind Note*

<span id="page-271-0"></span>ArVariableIn ImplementationData InstanceRef

4 • an element inside of a composite variable provided via Port and typed by ApplicationDatatype

• an element inside of a composite local variable typed by ImplementationDatatype (e.g. nvram

refence here.

provided for this case.

• an element inside of a composite variable provided via Port and typed by Implementation

*Class* **AutosarVariableRef**

*Base ARObject*

autosarVariable InImplDatatype

272 of 325

*Enumeration* **BindingTimeEnum**

code)

systemDesignTime • Designing the VFB.

*Primitive* **Boolean**

preCompileTime This is typically the C-Preprocessor.

*Literal Description*

codeGeneration

Time

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

**Tags:** atp.EnumerationValue=0 linkTime Configure what is included in object code, and what is omitted Based on which variant(s) are selected

<span id="page-272-2"></span>**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

• Designing the Topology

**Tags:** atp.EnumerationValue=3

<span id="page-272-0"></span>It can be one of "0", "1", "true", "false" **Tags:** xml.xsd.customType=BOOLEAN xml.xsd.pattern=0|1|true|false

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

xml.xsd.type=string

*Class* **ClientServerInterface**

273 of 325

• The model may contain variants.

*Note* This enumerator specifies the applicable binding times for the pre build variation points.

• Coding by hand, based on requirements document. • Tool based code generation, e.g. from a model.

Exclude parts of the code from the compilation process, e.g., because they are not required for the selected variant, because they are incompatible with the selected variant,

Object code is only generated for the selected variant(s).

• Software Component types (PortInterfaces).

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Note* A Boolean value denotes a logical condition that is either 'true' or 'false'.

• ECUs and interconnecting Networks

• Only code for the selected variant(s) is actually generated.

because they require resources that are not present in the selected variant.

The code that is excluded at this stage code will not be available at later stages.

• SWC Prototypes and the Connections between SWCprototypes.

**Table B.13: BindingTimeEnum**

<span id="page-272-1"></span>**Table B.14: Boolean**

*Note* A client/server interface declares a number of operations that can be invoked on a server by a client.

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-288-1)* 5

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• Designing the Communication Matrix and Data Mapping

E.g. for modules that are delivered as object code (as opposed to those that are delivered as source

**Tags:** vh.latestBindingTime=blueprintDerivationTime

**Tags:** vh.latestBindingTime=blueprintDerivationTime

Type to the description of the used HwElements.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

4

operation [ClientServerOperation](#page-273-2) 1..\* aggr ClientServerOperation(s) of this ClientServerInterface.

possibleError ApplicationError \* aggr Application errors that are defined as part of this interface. **Table B.15: ClientServerInterface**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

**Table B.16: ClientServerOperation**

*Note* The ComplexDeviceDriverSwComponentType is a special AtomicSwComponentType that has direct

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtomicSwComponentType](#page-269-0)*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-273-1"></span>**Table B.17: ComplexDeviceDriverSwComponentType**

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-281-1)*, *Multilanguage*

5

— AUTOSAR CONFIDENTIAL —

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-288-1)*

ComplexDeviceDriverSwComponentType introduces the possibility to link from the software representation to its hardware description provided by the ECU Resource Template.

[ArgumentDataPrototype](#page-268-2) \* aggr An argument of this ClientServerOperation

<span id="page-273-0"></span>operation.

access to hardware on an ECU and which is therefore linked to a specific ECU or specific hardware. The

*Type*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-288-1)*, *Sw*

HwDescriptionEntity \* ref Reference from the ComplexDeviceDriverSwComponent

Note that this is still independent of the technical implementation in data types. It only specifies the

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Class* **ClientServerInterface**

*Class* **ClientServerOperation**

<span id="page-273-3"></span>argument (ordered)

hardware Element

274 of 325

<span id="page-273-2"></span>*[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

*Attribute Type Mul. Kind Note*

*Class* **ComplexDeviceDriverSwComponentType**

*ComponentType*

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Class* **CompuMethod**

*Attribute Type Mul. Kind Note*

4

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-274-1"></span>**Table B.18: CompuMethod**

<span id="page-274-0"></span>**Table B.19: DataPrototype**

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-281-1)*, *Multilanguage*

dataTypeMap DataTypeMap \* aggr This is one particular association between an Application

**Table B.20: DataTypeMappingSet**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses ApplicationCompositeElementDataPrototype*, *[AutosarDataPrototype](#page-269-2)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=DataTypeMappingSets

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

Compu 0..1 aggr This specifies the computation from internal values to physical values.

Compu 0..1 aggr This represents the computation from physical values to

[SwDataDefProps](#page-295-0) 0..1 aggr This property allows to specify data definition properties

In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

[ModeRequestTypeMap](#page-44-2) \* aggr This is one particular association between an Mode

Type.

the internal values.

calibration tools.

**Tags:** xml.sequenceOffset=80

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=20

which apply on data prototype level.

DataType and its AbstractImplementationDataType.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

DeclarationGroup and its AbstractImplementationData

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

displayed e.g. in documents or measurement and

*Class* **CompuMethod**

*Class DataPrototype* (abstract)

*Class* **DataTypeMappingSet**

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mul. Kind Note*

compuInternal ToPhys

compuPhysTo Internal

swDataDef Props

modeRequest TypeMap

275 of 325

*Attribute Type Mul. Kind Note*

*Class* **DiagnosticComponentNeeds**

<span id="page-275-2"></span>events.

*[Needs](#page-213-0)*

*Class* **EcuAbstractionSwComponentType**

*ComponentType*

*Class* **EcucModuleConfigurationValues**

Infrastructure.

*Element*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

roles:

hardware Element

276 of 325

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

implementation and cannot be changed.

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

description provided by the ECU Resource Template. **Tags:** atp.recommendedPackage=SwComponentTypes

*Attribute Type Mul. Kind Note* – – – – –

*Note* This meta-class represents the ability to specify the service needs for the configuration of component

*Base ARObject*, *[DiagnosticCapabilityElement](#page-222-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[Service](#page-213-0)*

<span id="page-275-0"></span>**Table B.21: DiagnosticComponentNeeds**

*Note* The ECUAbstraction is a special AtomicSwComponentType that resides between a software-component

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtomicSwComponentType](#page-269-0)*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

**Table B.22: EcuAbstractionSwComponentType**

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as the RTE and ECU

that wants to access ECU periphery and the Microcontroller Abstraction. The EcuAbstractionSw ComponentType introduces the possibility to link from the software representation to its hardware

*Type*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-288-1)*, *Sw*

HwDescriptionEntity \* ref Reference from the EcuAbstractionComponentType to the

As part of the BSW module description, the EcucModuleConfigurationValues element has two different

The recommendedConfiguration contains parameter values recommended by the BSW module vendor.

These two EcucModuleConfigurationValues are used when the base EcucModuleConfigurationValues

configuration.

Point.shortLabel

atpVariation: [RS\_ECUC\_00078] **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=10

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** atp.Splitkey=definition, shortName, variation

The preconfiguredConfiguration contains values for those parameters which are fixed by the

(as part of the base ECU configuration) is created to fill parameters with initial values.

container EcucContainerValue 1..\* aggr Aggregates all containers that belong to this module

5

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=EcucModuleConfigurationValuess *Base [ARElement](#page-266-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *Packageable*

<span id="page-275-1"></span>description of the used HwElements.

ConfigurationValues element. Typically, this is a vendor

Parameter definition to which this values conform to / are

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules between the definition and value revision labels is up to the module's vendor.

ConfigurationValues element provides. If this element is not used in a particular role (e.g. preconfigured Configuration or recommendedConfiguration) then the value must be one of VariantPreCompile, VariantLink

EcucModuleConfigurationValues element is configuring. This is optional because the EcucModuleConfiguration Values element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common" published

to have (i.e., introduced at link or post-build time) new post-build variation points. TRUE means yes, FALSE means no. If the attribute is not defined, FALSE

The shortName of the module definition of a Complex Driver is always "Cdd". Therefore for CDD modules the module apiServicePrefix is described with this attribute.

(previously known as post-build selectable configuration

sets). TRUE means yes, FALSE means no.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

specific module configuration. **Tags:** xml.sequenceOffset=-10

1 attr Specifies the kind of deliverable this EcucModule

Time, VariantPostBuild.

semantics shall be assumed.

based on.

[BswImplementation](#page-114-0) 0..1 ref Referencing the BSW module description, which this

information.

[Boolean](#page-272-0) 0..1 attr Indicates whether a module implementation has or plans

<span id="page-276-0"></span>**Table B.23: EcucModuleConfigurationValues**

*Note* Used as the top-level element for configuration definition for Software Modules, including BSW and RTE

*DefinitionElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-288-1)*

Prefix.

[Boolean](#page-272-0) 0..1 attr Indicates if a module supports different post-build variants

specific module definition. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=11

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *AtpDefinition*, *CollectableElement*, *Ecuc*

apiServicePrefix CIdentifier 0..1 attr For CDD modules this attribute holds the apiService

container EcucContainerDef 1..\* aggr Aggregates the top-level container definitions of this

5

— AUTOSAR CONFIDENTIAL —

4

definition [EcucModuleDef](#page-276-0) 1 ref Reference to the definition of this EcucModule

ecucDefEdition RevisionLabelString 1 attr This is the version info of the ModuleDef ECUC

*Class* **EcucModuleConfigurationValues**

<span id="page-276-1"></span>EcucConfiguration VariantEnum

implementation ConfigVariant

postBuildVariant

postBuildVariant Support

277 of 325

*Class* **EcucModuleDef**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:** atp.recommendedPackage=EcucModuleDefs

as well as ECU Infrastructure.

*Attribute Type Mul. Kind Note*

Used

module Description

Definition to the Standardized Module Definition it refines.

this reference shall not be provided. In case this Ecuc

This attribute is optional if the EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION then this

enclosing ExecutableEntityActivationReason in the

0..1 aggr The aggregation in the role ident provides the ability to make the ExternalTriggeringPoint identifiable.

**Tags:** atp.Status=shallBecomeMandatory

From the semantical point of view, the ExternalTriggering Point is considered a first-class Identifiable and therefore the aggregation in the role ident shall always exist (until it may be possible to let ModeAccessPoint directly inherit

VENDOR\_SPECIFIC\_MODULE\_DEFINITION this

In case this EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION

\* attr Specifies which ConfigurationVariants are supported by

ModuleDef has the category

reference is mandatory. **Stereotypes:** atpUriDef

this software module.

<span id="page-277-1"></span>attribute is mandatory.

activation vector.

from Identifiable).

xml.sequenceOffset=-100

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

4

**Table B.24: EcucModuleDef**

*Note* This meta-class represents the ability to define the reason for the activation of the enclosing Executable

<span id="page-277-0"></span>**Table B.25: ExecutableEntityActivationReason**

*Note* If a RunnableEntity owns an ExternalTriggeringPoint it is entitled to raise an ExternalTriggerOccurred

5

— AUTOSAR CONFIDENTIAL —

<span id="page-277-2"></span>bitPosition PositiveInteger 1 attr This attribute allows for defining the position of the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Trigger

[EcucModuleDef](#page-276-0) 0..1 ref Optional reference from the Vendor Specific Module

*Class* **EcucModuleDef**

EcucConfiguration VariantEnum

*Class* **ExecutableEntityActivationReason**

*Base ARObject*, *[ImplementationProps](#page-83-2)*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

Entity.

*Class* **ExternalTriggeringPoint**

Event.

ident ExternalTriggeringPoint Ident

*Base ARObject*

278 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

refinedModule

supported ConfigVariant

Def

only, if the FlatMap is used in the context of an ECU

particular SwcInternalBehavior. **Tags:** xml.sequenceOffset=40

mode and next mode.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=rtePluginProps

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

The reference shall be such that it uniquely defines the object instance. For example, if a data prototype is declared as a role within an SwcInternalBehavior, it is not enough to state the SwcInternalBehavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying instance of the component prototype and the Atomic SoftwareComponentType, which is refered by the

memory location described by this FlatInstanceDescriptor. It applies to use case where one upstream object results in multiple downstream objects, e.g. ModeDeclaration GroupPrototypes which are measurable. In this case the RTE will provide locations for current mode, previous

the utilization of RTE Implementation Plug-in.

**Tags:** xml.namePlural=TRIGGER-IREF

xml.roleElement=false xml.roleWrapperElement=true xml.typeElement=true xml.typeWrapperElement=false

4

<span id="page-278-0"></span>**Table B.26: ExternalTriggeringPoint**

*Note* Represents exactly one node (e.g. a component instance or data element) of the instance tree of a

instance to a flat representation and assign a unique name (shortName) to it.

• Specify unique names of measurable data to be used by MCD tools • Specify unique names of calibration data to be used by MCD tool

Note that in addition it is possible to assign alias names via AliasNameAssignment.

role Identifier 0..1 attr The role denotes the particular role of the downstream

rtePluginProps RtePluginProps 0..1 aggr The properties of a communication graph with respect to

5

— AUTOSAR CONFIDENTIAL —

[SwDataDefProps](#page-295-0) 0..1 aggr The properties of this FlatInstanceDescriptor.

software system. The purpose of this element is to map the various nested representations of this

• Specify a unique name for an instance of a component prototype in the ECU extract of the

AtpFeature 0..1 iref Refers to the instance in the ECU extract. This is valid

extract.

trigger [Trigger](#page-45-2) 0..1 iref The trigger taken for the ExternalTriggeringPoint.

*Class* **ExternalTriggeringPoint**

*Class* **FlatInstanceDescriptor**

Use cases:

ecuExtract Reference

swDataDef Props

279 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

system description

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

descriptions, wich could be the system or system extract description, the basic software module description or (if a flat map is used in preliminary context) a description of an atomic component or composition. This reference is optional in case the flat map is used in ECU context. The reference shall be such that it uniquely defines the object instance in the given context. For example, if a data prototype is declared as a role within an SwcInternal Behavior, it is not enough to state the SwcInternal Behavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying the instance of the component prototype that contains the particular instance of Swc

The variation point accounts for the fact, that the system in scope can be subject to variability, and thus the existence of some instances is variable.

The aggregation has been made splitable because the content might be contributed by different stakeholders at different times in the workflow. Plus, the overall size might be so big that eventually it becomes more manageable if

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

it is distributed over several files. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

4

<span id="page-279-0"></span>**Table B.27: FlatInstanceDescriptor**

*Note* Contains a flat list of references to software objects. This list is used to identify instances and to resolve

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-281-1)*, *Multilanguage*

**Table B.28: FlatMap**

— AUTOSAR CONFIDENTIAL —

instance [FlatInstanceDescriptor](#page-278-0) 1..\* aggr A descriptor instance aggregated in the flat map.

AtpFeature 0..1 iref Refers to the instance in the context of an "upstream"

InternalBehavior.

name conflicts. The scope is given by the RootSwCompositionPrototype for which it is used, i.e. it can be

An instance of FlatMap may also be used in a preliminary context, e.g. in the scope of a software component before integration into a system. In this case it is not referred by a RootSwComposition

**Tags:** xml.sequenceOffset=20

*Class* **FlatInstanceDescriptor**

*Class* **FlatMap**

280 of 325

Prototype.

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

applied to a system, system extract or ECU-extract.

**Tags:** atp.recommendedPackage=FlatMaps

*Referrable*, *PackageableElement*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

upstream Reference

*Class* **FunctionInhibitionAvailabilityNeeds**

*Class* **GlobalSupervisionNeeds**

*Class* **HwElement**

hwElement Connection

281 of 325

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

Supervision control and status interface.

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*PackageableElement*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

*Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

possible categories and attributes are defined in HwCategory.

**Tags:** atp.recommendedPackage=HwElements

*Attribute Type Mul. Kind Note*

control function for one Function Identifier (FID). *Base ARObject*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[ServiceNeeds](#page-213-0)*

*Note* Specifies the abstract needs on the configuration of the Function Inhibition Manager to provide the

<span id="page-280-2"></span><span id="page-280-1"></span>**Table B.29: FunctionInhibitionAvailabilityNeeds**

*Note* Specifies the abstract needs on the configuration of the Watchdog Manager to get access on the Global

<span id="page-280-0"></span>**Table B.30: GlobalSupervisionNeeds**

*Note* This represents the ability to describe Hardware Elements on an instance level. The particular types of

*Base [ARElement](#page-266-2)*, *ARObject*, *CollectableElement*, *HwDescriptionEntity*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

hwPinGroup HwPinGroup \* aggr This aggregation is used to describe the connection

nestedElement [HwElement](#page-280-0) \* ref This association is used to establish hierarchies of hw

**Table B.31: HwElement**

— AUTOSAR CONFIDENTIAL —

hardware are distinguished by the category. This category determines the applicable attributes. The

HwElementConnector \* aggr This represents one particular connection between two

hardware elements. **Stereotypes:** atpVariation

xml.sequenceOffset=110

**Stereotypes:** atpVariation

xml.sequenceOffset=90

any hierarchy level). **Stereotypes:** atpVariation

xml.sequenceOffset=70

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** vh.latestBindingTime=systemDesignTime

facilities of a hardware element. Note that hardware

**Tags:** vh.latestBindingTime=systemDesignTime

**Tags:** vh.latestBindingTime=systemDesignTime

elements. Note that one particular HwElement can be target of this association only once. I.e. multiple instantiation of the same HwElement is not supported (at

element has no pins but only pingroups.

controlledFid [FunctionInhibitionNeeds](#page-223-3) 0..1 ref This reference represents the controlled FID

*Class Identifiable* (abstract)

Point

desc MultiLanguageOverview Paragraph

282 of 325

*Attribute Type Mul. Kind Note*

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* [ARPackage,](#page-266-1) *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

<span id="page-281-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

CryptoCipherSuite, Topic1, TpAddress, TraceableText, *[TracedFailure](#page-249-3)*, *TransformationProps*, TransformationTechnology, [Trigger,](#page-45-2) [VariableAccess,](#page-305-0) VariationPointProxy, ViewMap, VlanConfig, Wait

<span id="page-281-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

5

— AUTOSAR CONFIDENTIAL —

object.

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, [AsynchronousServer](#page-268-0) [CallResultPoint,](#page-268-0) *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgument Instance, AutosarVariableInstance, [BswInternalTriggeringPoint,](#page-88-0) [BswModuleDependency,](#page-46-0) *BuildAction Entity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContent Conditional, ClientIdDefinition, [ClientServerOperation,](#page-273-2) [Code,](#page-124-3) *CollectableElement*, ComManagement Mapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, [Compiler,](#page-127-3) ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *Crypto ServiceMapping*, DataPrototypeGroup, DataTransformation, [DependencyOnArtifact,](#page-125-0) *[DiagEvent](#page-244-0) [DebounceAlgorithm](#page-244-0)*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibit Source, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutineSubfunction*, DoIpLogicAddress, EC UMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinition Element*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, End ToEndProtection, [ExclusiveArea,](#page-80-1) *[ExecutableEntity](#page-68-1)*, *[ExecutionTime](#page-152-0)*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, [FlatInstanceDescriptor,](#page-278-0) FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTp Node, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *[HeapUsage](#page-145-0)*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPv6Ext HeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, [InternalTriggeringPoint,](#page-284-0) J1939 SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, [Linker,](#page-127-4) MacMulticastGroup, [McDataInstance,](#page-165-0) [MemorySection,](#page-136-0) [ModeDeclaration,](#page-42-1) ModeDeclarationMapping, [ModeSwitchPoint,](#page-285-0) NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *Packageable Element*, [ParameterAccess,](#page-286-0) PduToFrameMapping, PduTriggering, PerInstanceMemory, *Physical Channel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, [ResourceConsumption,](#page-130-0) RootSw CompositionPrototype, [RptComponent,](#page-187-2) RptContainer, [RptExecutableEntity,](#page-188-1) [RptExecutableEntityEvent,](#page-188-2) [RptExecutionContext,](#page-192-1) RptProfile, [RptServicePoint,](#page-193-0) RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, *[ServerCallPoint](#page-293-2)*, *[ServiceNeeds](#page-213-0)*, SocketAddress, SomeipTpChannel, *SpecElementReference*, *[StackUsage](#page-143-0)*, Structured Req, SwGenericAxisParamType, [SwServiceArg,](#page-37-2) SwcServiceDependency, SwcToApplicationPartition Mapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilterList, Timing Condition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Tls

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR

The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of

If the id namespace is omitted, DCE is assumed.

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

are mere design notes.

DocumentationBlock.

models.

An example is

<span id="page-282-0"></span>**Table B.32: Identifiable**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base [ARElement](#page-266-2)*, *ARObject*, *AbstractImplementationDataType*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *AtpClassifier*,

5

— AUTOSAR CONFIDENTIAL —

*AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *Packageable*

[String](#page-293-3) 0..1 attr Specifies the profile which the array will follow in case this

[Boolean](#page-272-0) 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

**Tags:** atp.Status=draft

data type is a variable size array.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

**Tags:** xml.attribute=true

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

the IDs is not in practice disputed.

question is built or is used. Therefore it is a

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

uuid [String](#page-293-3) 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

*Class* **ImplementationDataType**

C-code.

dynamicArray SizeProfile

isStructWith Optional Element

283 of 325

*Element*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

AUTOSAR toolchain is supposed to trigger data type

the size of an array and declares that this Implementation DataTypeElement represents the type of each single

enclosing ImplementationDataTypeElement as optional. This means that, at runtime, the ImplementationDataType Element may or may not have a valid value and shall

The underlying runtime software provides means to set the CppImplementationDataTypeElement as not valid at the sending end of a communication and determine its

**Tags:** vh.latestBindingTime=preCompileTime

0..1 attr The way how the size of the array is handled in case of a

0..1 attr This attribute controls the meaning of the value of the

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

4

<span id="page-283-1"></span>symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table B.33: ImplementationDataType**

*Note* Declares a data object which is locally aggregated. Such an element can only be used within the scope

*Base ARObject*, *AbstractImplementationDataTypeElement*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*,

<span id="page-283-3"></span>arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0) defines

isOptional [Boolean](#page-272-0) 0..1 attr This attribute represents the ability to declare the

5

— AUTOSAR CONFIDENTIAL —

• It can represent an element of a struct, defining its type • It can be the local declaration of a debug element.

This element either consists of further subElements or it is further defined via its swDataDefProps. There are several use cases within the system of ImplementationDataTypes fur such a local declaration:

• It can represent the elements of an array, defining the element type and array size

array element.

variable size array.

therefore be ignored.

validity at the receiving end. **Tags:** atp.Status=draft

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

array size.

**Stereotypes:** atpVariation

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

*[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

ArraySizeHandling

ArraySizeSemantics

Enum

Enum

type.

DataType.

<span id="page-283-0"></span>definitions.

*Class* **ImplementationDataType**

<span id="page-283-2"></span>[ImplementationData](#page-283-0) [TypeElement](#page-283-0)

*Class* **ImplementationDataTypeElement**

where it is aggregated.

subElement (ordered)

arraySize Handling

arraySize Semantics

284 of 325

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Element of an array, struct, or union in case of a nested declaration (i.e. without using "typedefs").

DataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

queued processing of Triggers.

make the ModeAccessPoint identifiable.

**Tags:** atp.Status=shallBecomeMandatory

From the semantical point of view, the ModeAccessPoint is considered a first-class Identifiable and therefore the aggregation in the role ident shall always exist (until it may be possible to let ModeAccessPoint directly inherit

[SwDataDefProps](#page-295-0) 0..1 aggr The properties of this ImplementationDataTypeElement.

4

<span id="page-284-0"></span>**Table B.34: ImplementationDataTypeElement**

*Note* If a RunnableEntity owns an InternalTriggeringPoint it is entitled to trigger the execution of Runnable

swImplPolicy [SwImplPolicyEnum](#page-299-0) 0..1 attr This attribute, when set to value queued, allows for a

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ModeDeclarationGroup *Note* A ModeAccessPoint is required by a RunnableEntity owned by a Mode Manager or Mode User.

ident ModeAccessPointIdent 0..1 aggr The aggregation in the role ident provides the ability to

**Table B.36: ModeAccessPoint**

— AUTOSAR CONFIDENTIAL —

<span id="page-284-1"></span>**Table B.35: InternalTriggeringPoint**

Its semantics implies the ability to access the current mode (provided by the RTE) of a ModeDeclaration

from Identifiable).

runnable.

xml.sequenceOffset=-100

**Tags:** xml.typeElement=true

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

0..1 iref The mode declaration group that is accessed by this

*Base ARObject*, *[AbstractAccessPoint](#page-56-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Trigger

Entities of the corresponding software-component.

*MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

GroupPrototype's ModeDeclarationGroup.

*Attribute Type Mul. Kind Note*

*Class* **ImplementationDataTypeElement**

*Class* **InternalTriggeringPoint**

*Class* **ModeAccessPoint**

modeGroup [ModeDeclarationGroup](#page-41-0) [Prototype](#page-41-0)

285 of 325

*Base ARObject*

<span id="page-284-2"></span>[ImplementationData](#page-283-0) [TypeElement](#page-283-0)

subElement (ordered)

swDataDef Props

0..1 iref The mode declaration group that is switched by this

aggregated within BswModuleDependency.

aggregated within BswModuleDependency.

OBD standard specified in attribute "standard".

provided for this particular PID signal.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

This attribute represents the length of data (in bytes)

given, e.g. "ISO15031-5" or "SAE J1979 Rev May 2007".

provided for this InfoType.

This attribute represents the length of data (in bytes)

runnable.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ModeDeclarationGroup *Note* A ModeSwitchPoint is required by a RunnableEntity owned a Mode Manager. Its semantics implies the

*Base ARObject*, *[AbstractAccessPoint](#page-56-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*,

<span id="page-285-1"></span>**Table B.37: ModeSwitchPoint**

*Note* Specifies the abstract needs of a component or module on the configuration of OBD Services in relation to a given InfoType (OBD Service 09) which is supported by this component or module. *Base ARObject*, *[DiagnosticCapabilityElement](#page-222-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[Service](#page-213-0)*

dataLength PositiveInteger 0..1 attr This attribute is applicable only if the ServiceNeeds is

<span id="page-285-2"></span>**Table B.38: ObdInfoServiceNeeds**

*Note* Specifies the abstract needs of a component or module on the configuration of OBD Services in relation to a particular PID (parameter identifier) which is supported by this component or module.

dataLength PositiveInteger 0..1 attr This attribute is applicable only if the ServiceNeeds is

parameterId PositiveInteger 0..1 attr Standardized parameter identifier (PID) according to the

**Table B.39: ObdPidServiceNeeds**

— AUTOSAR CONFIDENTIAL —

standard [String](#page-293-3) 0..1 attr Annotates the standard according to which the PID is

conventions) are specified in the related software specifications (SWS). *Base ARObject*, *[DiagnosticCapabilityElement](#page-222-0)*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*, *[Service](#page-213-0)*

In case of using a client/server communicated value, the related value shall be communicated via the port referenced by asssignedPort. The details of this communication (e.g. appropriate naming

infoType PositiveInteger 0..1 attr The InfoType according to ISO 15031-5

*Class* **ModeSwitchPoint**

modeGroup [ModeDeclarationGroup](#page-41-0) [Prototype](#page-41-0)

*Class* **ObdInfoServiceNeeds**

*[Needs](#page-213-0)*

*Class* **ObdPidServiceNeeds**

*[Needs](#page-213-0)*

286 of 325

<span id="page-285-0"></span>ability to initiate a mode switch.

*MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Package* M2::AUTOSARTemplates::CommonStructure::ServiceNeeds

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Class* **OperationInvokedEvent**

*Class* **PRPortPrototype**

*Class* **ParameterAccess**

Prototype.

*Class* **PortDefinedArgumentValue**

Interface.

*Base ARObject*

provided Required Interface

accessed Parameter

swDataDef Props

287 of 325

*Referrable*, *[RTEEvent](#page-287-1)*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Attribute Type Mul. Kind Note*

*MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

value ValueSpecification 1 aggr Specifies the actual value.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents *Note* The OperationInvokedEvent references the ClientServerOperation invoked by the client.

*Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*, *Multilanguage*

operation [ClientServerOperation](#page-273-2) 0..1 iref The operation to be executed as the consequence of the

<span id="page-286-3"></span><span id="page-286-1"></span>**Table B.40: OperationInvokedEvent**

<span id="page-286-0"></span>**Table B.41: PRPortPrototype**

*Note* The presence of a ParameterAccess implies that a RunnableEntity needs access to a ParameterData

[AutosarParameterRef](#page-270-1) 1 aggr Refernce to the accessed calibration parameter.

[SwDataDefProps](#page-295-0) 0..1 aggr This allows denote instance and access specific

provided by a given PortPrototype. Note that this is restricted to PPortPrototypes of a ClientServer

<span id="page-286-2"></span>**Table B.42: ParameterAccess**

*Note* A PortDefinedArgumentValue is passed to a RunnableEntity dealing with the ClientServerOperations

5

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *Atp Feature*, *AtpPrototype*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[PortPrototype](#page-287-0)*, *[Referrable](#page-288-1)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements

*Base ARObject*, *[AbstractAccessPoint](#page-56-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPIOptions

event.

PortInterface 1 tref This represents the PortInterface used to type the PRPort Prototype

**Stereotypes:** isOfType

properties, mainly input values and common axis.

1 tref The implementation type of this argument value. It should not be composite type or a pointer.

**Stereotypes:** isOfType

client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

4

<span id="page-287-0"></span>**Table B.43: PortDefinedArgumentValue**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *[Referrable](#page-288-1)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

Event, SwcModeSwitchEvent, TimingEvent, TransformerHardErrorEvent

disabledMode [ModeDeclaration](#page-42-1) \* iref Reference to the Modes that disable the Event.

<span id="page-287-1"></span>**Table B.44: PortPrototype**

*Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*, *Multilanguage*

*Subclasses* AsynchronousServerCallReturnsEvent, BackgroundEvent, DataReceiveErrorEvent, DataReceivedEvent,

startOnEvent [RunnableEntity](#page-289-0) 0..1 ref RunnableEntity starts when the corresponding RTEEvent

**Table B.45: RTEEvent**

— AUTOSAR CONFIDENTIAL —

DataSendCompletedEvent, DataWriteCompletedEvent, ExternalTriggerOccurredEvent, InitEvent, InternalTriggerOccurredEvent, ModeSwitchedAckEvent, [OperationInvokedEvent,](#page-286-1) SwcModeManagerError

occurs.

**Stereotypes:** atpSplitable

GroupPrototype, targetModeDeclaration

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** atp.Splitkey=contextPort, contextModeDeclaration

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to

*Class* **PortDefinedArgumentValue**

valueType [ImplementationData](#page-282-0) [Type](#page-282-0)

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

288 of 325

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

*Note* Abstract base class for all RTE-related events

*Attribute Type Mul. Kind Note*

*Referrable*, *[Referrable](#page-288-1)*

*Class RTEEvent* (abstract)

Annotation

IoHwAbstractionServer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mul. Kind Note*

*Class* **RapidPrototypingScenario**

Hook.

*Class Referrable* (abstract)

TpConnectionIdent

*Attribute Type Mul. Kind Note*

*Base ARObject*

shortName Fragment

289 of 325

*Element*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::RPTScenario

**Tags:** atp.recommendedPackage=RapidPrototypingScenarios

*Note* This meta class provides the ability to describe a Rapid Prototyping Scenario. Such a Rapid Prototyping

hostSystem [System](#page-303-0) 1 ref System which describes the software components of the

rptProfile RptProfile \* aggr Defiens the applicable Rapid Prototyping profils which are

rptSystem [System](#page-303-0) 0..1 ref System which describes the rapid prototyping algorithm in

<span id="page-288-1"></span>**Table B.46: RapidPrototypingScenario**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, [BswDistinguishedPartition,](#page-112-0) *[BswModuleCallPoint](#page-75-4)*, [BswModuleClientServerEntry,](#page-52-1) [Bsw](#page-79-3)

<span id="page-288-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Table B.47: Referrable**

— AUTOSAR CONFIDENTIAL —

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

[VariableAccess,](#page-79-3) CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, [ExclusiveAreaNestingOrder,](#page-82-6) *Hw DescriptionEntity*, *[ImplementationProps](#page-83-2)*, LinSlaveConfigIdent, [ModeTransition,](#page-43-2) *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, TimeSyncServerConfiguration,

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

rptContainer RptContainer 1..\* aggr Top-level rptContainer definitions of this specific rapid

*Base [ARElement](#page-266-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *Packageable*

<span id="page-288-2"></span>Scenario consist out of two main aspects, the description of the byPassPoints and the relation to an rpt

host ECU.

prototyping scenario.

the valid id range.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

service function invocation by RTE.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=rptSystem

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

especially defining the smbol of the service functions and

The order of the RptProfiles determines the order of the

needs to be unique within its context and is intended for humans but even more for technical reference.

**Tags:** xml.enforceMinMultiplicity=true

composed of several shortNameFragments.

xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

the format of AUTOSAR Software Components.

PortPrototype shall either belong to the same AtomicSw ComponentType as the SwcInternalBehavior which owns the ServiceDependency or to the same NvBlockSw ComponentType as the NvBlockDescriptor.

The value shall be a shortName of the Blueprint of a Port Interface as standardized in the Software Specification of

the related AUTOSAR Service.

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this form of concurrency. Note that the default value of this

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional 5

*Class* **RoleBasedPortAssignment**

*Attribute Type Mul. Kind Note*

*Base ARObject*

*Class* **RunnableEntity**

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

<span id="page-289-1"></span>dataRead Access

290 of 325

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ServiceMapping *Note* This class specifies an assignment of a role to a particular service port (RPortPrototype or PPort

portPrototype [PortPrototype](#page-287-0) 1 ref Service PortPrototype used in the assigned role. This

<span id="page-289-4"></span>role Identifier 1 attr This is the role of the assigned Port in the given context.

<span id="page-289-0"></span>**Table B.48: RoleBasedPortAssignment**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[ExecutableEntity](#page-68-1)*, *[Identifiable](#page-281-1)*, *Multilanguage*

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

attribute is set to "false".

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-289-2"></span>[Boolean](#page-272-0) 1 attr If the value of this attribute is set to "true" the enclosing

[VariableAccess](#page-305-0) \* aggr RunnableEntity has implicit read access to dataElement

5

— AUTOSAR CONFIDENTIAL —

PortPrototype.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Referrable*, *[Referrable](#page-288-1)*

[AsynchronousServer](#page-268-0) [CallResultPoint](#page-268-0)

RunnableEntity Argument

*Attribute Type Mul. Kind Note*

<span id="page-289-3"></span>Prototype) of an AtomicSwComponentType. With this assignment, the role of the service port can be mapped to a specific ServiceNeeds element, so that a tool is able to create the correct connector.

4 existence of sender receiver ports or the variant existence

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of

The aggregation of dataReceivePointByValue is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

of data receive points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

an argument in the function signature.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

4

[VariableAccess](#page-305-0) \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

<span id="page-290-1"></span>[VariableAccess](#page-305-0) \* aggr RunnableEntity has explicit read access to dataElement

<span id="page-290-2"></span>dataSendPoint [VariableAccess](#page-305-0) \* aggr RunnableEntity has explicit write access to dataElement

5

— AUTOSAR CONFIDENTIAL —

PortPrototype.

the return value.

PortPrototype.

[VariableAccess](#page-305-0) \* aggr RunnableEntity has implicit write access to dataElement

PortPrototype.

*Class* **RunnableEntity**

<span id="page-290-0"></span>dataReceive PointBy Argument

dataReceive PointByValue

<span id="page-290-3"></span>dataWrite Access

291 of 325

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

**Tags:** atp.Splitkey=externalTriggeringPoint, variation

variability with the purpose to support the variant existence of internal triggering points in the

The aggregation of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode

The aggregation of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit 5

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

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

explicitInterRunnableVariable.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

4

[ModeAccessPoint](#page-284-1) \* aggr The runnable has a mode access point.

[ModeSwitchPoint](#page-285-0) \* aggr The runnable has a mode switch point.

[ParameterAccess](#page-286-0) \* aggr The presence of a ParameterAccess implies that a

[VariableAccess](#page-305-0) \* aggr The presence of a readLocalVariable implies that a

5

— AUTOSAR CONFIDENTIAL —

Prototype.

[ExternalTriggeringPoint](#page-277-0) \* aggr The aggregation of ExternalTriggeringPoint is subject to

[InternalTriggeringPoint](#page-284-0) \* aggr The aggregation of InternalTriggeringPoint is subject to

Point.shortLabel

implementation.

Point.shortLabel

*Class* **RunnableEntity**

external TriggeringPoint

internal TriggeringPoint

modeAccess Point

modeSwitch Point

parameter Access

<span id="page-291-0"></span>readLocal Variable

292 of 325

4 InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

server call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

required during the RTE contract phase.

explicitInterRunnableVariable.

4

<span id="page-292-1"></span>symbol CIdentifier 1 attr The symbol describing this RunnableEntity's entry point.

**Table B.49: RunnableEntity**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-102-0) 1..\* aggr The data elements of this SenderReceiverInterface.

**Table B.50: SenderReceiverInterface**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*DataInterface*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-288-1)*

<span id="page-292-2"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

[VariableAccess](#page-305-0) \* aggr The presence of a writtenLocalVariable implies that a

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

serverCallPoint [ServerCallPoint](#page-293-2) \* aggr The RunnableEntity has a ServerCallPoint.

*Class* **RunnableEntity**

*Class* **SenderReceiverInterface**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=PortInterfaces

<span id="page-292-0"></span>writtenLocal Variable

invalidation Policy

293 of 325

returns with an error message. It depends on the call type (synchronous or asynchronous) how this is reported.

<span id="page-293-2"></span>*Class ServerCallPoint* (abstract)

*Class* **ServiceSwComponentType**

*ComponentType*

*Primitive* **String**

*Class* **SwBaseType**

294 of 325

*Attribute Type Mul. Kind Note* – – – – –

order to compare two Strings:

xml.xsd.type=string

*Package* M2::MSR::AsamHdo::BaseTypes

**Tags:** xml.xsd.customType=STRING

*Note* This meta-class represents a base type used within ECU software. **Tags:** atp.recommendedPackage=BaseTypes

*Attribute Type Mul. Kind Note* – – – – –

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-288-1)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ServerCall

*MultilanguageReferrable*, *[Referrable](#page-288-1) Subclasses* AsynchronousServerCallPoint, SynchronousServerCallPoint *Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

specific RPortPrototype of the corresponding AtomicSwComponentType *Base ARObject*, *[AbstractAccessPoint](#page-56-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*,

operation [ClientServerOperation](#page-273-2) 0..1 iref The operation that is called by this runnable. timeout [TimeValue](#page-304-0) 1 attr Time in seconds before the server call times out and

*Note* If a RunnableEntity owns a ServerCallPoint it is entitled to invoke a particular ClientServerOperation of a

<span id="page-293-0"></span>**Table B.51: ServerCallPoint**

*Note* ServiceSwComponentType is used for configuring services for a given ECU. Instances of this class are

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtomicSwComponentType](#page-269-0)*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-293-3"></span>**Table B.52: ServiceSwComponentType**

*Note* This represents a String in which white-space must be normalized before processing. For example: in

• consecutive white-space (blank, cr, lf, tab) needs to be replaced by one blank.

<span id="page-293-1"></span>**Table B.53: String**

*Base [ARElement](#page-266-2)*, *ARObject*, *[AtpBlueprint](#page-269-1)*, *AtpBlueprintable*, *BaseType*, *CollectableElement*, *[Identifiable](#page-281-1)*,

**Table B.54: SwBaseType**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

• leading and trailing white-space needs to be removed

only to be created in ECU Configuration phase for the specific purpose of the service configuration.

*Type*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-288-1)*, *Sw*

software component that do not fit in the other chapters. Note that this is subject to variation because Chapter aggregations in the role chapter are variant within the

documentation in general. **Stereotypes:** atpVariation

xml.roleElement=true xml.roleWrapperElement=false xml.sequenceOffset=100 xml.typeElement=false

for a calibration engineer. **Tags:** xml.roleElement=true xml.sequenceOffset=60 xml.typeElement=false

**Tags:** xml.roleElement=true xml.sequenceOffset=80 xml.typeElement=false

**Tags:** xml.roleElement=true xml.sequenceOffset=75 xml.typeElement=false

**Tags:** xml.roleElement=true xml.sequenceOffset=20 xml.typeElement=false

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

modeling tools.

diagnostics issues within the component.

functionality of this software component. This definition is more or less formal and is intended to be delivered from

Chapter 0..1 aggr This element contains calibration instructions and hints

CARB.

Chapter 0..1 aggr This element contains general information about

**Tags:** vh.latestBindingTime=postBuild

*Enumeration* **SwCalibrationAccessEnum**

*Class* **SwComponentDocumentation**

FSX.

*Base ARObject*

swCalibration Notes

swDiagnostics Notes

295 of 325

*Literal Description*

*Package* M2::MSR::DataDictionary::DataDefProperties

<span id="page-294-3"></span>**Tags:** atp.EnumerationValue=0 readOnly The element will only appear as read-only in an ASAP file. **Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

*Attribute Type Mul. Kind Note*

*Note* Determines the access rights to a data object w.r.t. measurement and calibration.

<span id="page-294-2"></span>readWrite The element will appear in the ASAP file with both read and write access.

notAccessible The element will not be accessible via MCD tools, i.e. will not appear in the ASAP file.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SoftwareComponentDocumentation

<span id="page-294-1"></span><span id="page-294-0"></span>**Table B.55: SwCalibrationAccessEnum**

*Note* This class specifies the ability to write dedicated documentation to a component type according to ASAM

chapter Chapter \* aggr These chapters provide additional information about the

swCarbDoc Chapter 0..1 aggr This element records the documentation requested by

swFeatureDef Chapter 0..1 aggr This element contains the definition of the physical

5

— AUTOSAR CONFIDENTIAL —

software functionality of this software component. Expert

of the software functionality of this software component.

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

should write this description. **Tags:** xml.roleElement=true xml.sequenceOffset=30 xml.typeElement=false

maintenance of the component. **Tags:** xml.roleElement=true xml.sequenceOffset=70 xml.typeElement=false

**Tags:** xml.roleElement=true xml.sequenceOffset=50 xml.typeElement=false

Chapter 0..1 aggr This element contains information regarding the software

4

swFeatureDesc Chapter 0..1 aggr This element contains the textual description of the

swTestDesc Chapter 0..1 aggr This element contains suggestions and hints for the test

<span id="page-295-0"></span>**Table B.56: SwComponentDocumentation**

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

5

— AUTOSAR CONFIDENTIAL —

be put into one string.

**Tags:** xml.sequenceOffset=235

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

• Code generation policy provided by swRecordLayout

**Tags:** vh.latestBindingTime=codeGenerationTime

*Class* **SwComponentDocumentation**

*Class* «atpVariation» **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

TypeQualifier

invalidValue

*Attribute Type Mul. Kind Note*

*Base ARObject*

additionalNative TypeQualifier

296 of 325

SwDataDefProps covers various aspects:

swMaintenance Notes

...) related to the current data object.

**Tags:** xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

a base type directly

**Tags:** xml.sequenceOffset=215

**Tags:** xml.sequenceOffset=255

**Tags:** xml.sequenceOffset=30

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

refer to a base type directly

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

added to or subtracted from the value of a DataPrototype

this data object.

system.

4

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

<span id="page-296-1"></span>baseType [SwBaseType](#page-293-1) 0..1 ref Base type associated with the containing data object.

compuMethod [CompuMethod](#page-273-1) 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod [SwAddrMethod](#page-138-0) 0..1 ref Addressing method related to this data object. Via an

5

— AUTOSAR CONFIDENTIAL —

element.

section itself.

dataConstr DataConstr 0..1 ref Data constraint for this data object.

*Class* «atpVariation» **SwDataDefProps**

DisplayPresentation

AbstractImplementation

Enum

DataType

display Presentation

297 of 325

<span id="page-296-0"></span>implementation DataType

DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memory AllocationKeywordPolicy of the referenced SwAddr

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

4

Method.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process.

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects.

<span id="page-297-0"></span>Numerical 0..1 attr The purpose of this element is to describe the requested

process.

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

5

— AUTOSAR CONFIDENTIAL —

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy [SwImplPolicyEnum](#page-299-0) 0..1 attr Implementation policy for this data object.

MCD system).

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=170 xml.typeElement=false

**Tags:** xml.sequenceOffset=200

**Tags:** xml.sequenceOffset=220 xml.typeElement=false

**Tags:** xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:** xml.sequenceOffset=240

**Tags:** xml.sequenceOffset=250

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

swIntendedResolution.

0..1 attr Specifies the read or write access by MCD tools for this

swAlignment [AlignmentType](#page-137-1) 0..1 attr The attribute describes the intended alignment of the

*Class* «atpVariation» **SwDataDefProps**

[SwCalibrationAccess](#page-294-1)

[Enum](#page-294-1)

swBit

Set

Representation

<span id="page-297-1"></span>swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

swIntended Resolution

swInterpolation Method

298 of 325

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

have a swDataDependency . **Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

**Tags:** vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:** vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:** xml.sequenceOffset=355

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

**Tags:** xml.sequenceOffset=350

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

Numerical \* attr This attribute is used to specify the dimensions of a value

on.

unit Unit 0..1 ref Physical unit associated with the semantics of this data

**Table B.57: SwDataDefProps**

— AUTOSAR CONFIDENTIAL —

another data object.

4

swIsVirtual [Boolean](#page-272-0) 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

[SwPointerTargetProps](#page-38-1) 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

*Class* «atpVariation» **SwDataDefProps**

swPointerTarget

<span id="page-298-0"></span>Props

swRecord Layout

swRefresh Timing

<span id="page-298-1"></span>swValueBlock Size

<span id="page-298-2"></span>swValueBlock Size Mult (ordered)

valueAxisData Type

299 of 325

ApplicationPrimitive

DataType

*Enumeration* **SwImplPolicyEnum**

*Literal Description*

*Class* **SwSystemconst**

swDataDef Props

300 of 325

*Package* M2::MSR::DataDictionary::DataDefProperties

*Note* Specifies the implementation strategy with respect to consistency mechanisms of variables.

NVRAM) as well as argument data prototypes.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=4

*Note* This element defines a system constant which serves an input to

**Tags:** atp.recommendedPackage=SwSystemconsts

function (swSyscond) in a Variation point.

*PackageableElement*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

*Package* M2::MSR::DataDictionary::SystemConstant

constants.

This value is not applicable for parameters.

place data, (#DEFINE). **Tags:** atp.EnumerationValue=1

const forced implementation such that the running software within the ECU shall not modify it. For example

fixed This data element is fixed. In particular this indicates, that it might also be implemented e.g. as in

measurementPoint The data element is created for measurement purposes only. The data element is never read directly

this unconnection is guaranteed for measurementPoint data elements.

<span id="page-299-1"></span>queued The content of the data element is queued and the data element has 'event' semantics, i.e. data

The queuing is intended to be implemented by RTE Generator.

standard This is applicable for all kinds of data elements. For variable data prototypes the 'last is best'

*Base [ARElement](#page-266-2)*, *ARObject*, *AtpDefinition*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*,

**Table B.59: SwSystemconst**

— AUTOSAR CONFIDENTIAL —

semantics applies. For parameter there is no specific implementation directive.

<span id="page-299-2"></span>**Table B.58: SwImplPolicyEnum**

<span id="page-299-0"></span>implemented with the "const" modifier in C. This can be applied for parameters (not for those in

within the ECU software. In contrast to a "standard" data element in an unconnected provide port is,

elements are stored in a queue and all data elements are processed in 'first in first out' order.

select a particular variation point. In particular a system constant serves as an operand of the binding

Note that the binding process can only happen if a value was assigned to to the referenced system

[SwDataDefProps](#page-295-0) 0..1 aggr This denotes the data defintion properties of the system

values by a compu method. **Tags:** xml.sequenceOffset=40

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

constant. This supports to express the limits and optionally a conversion within the internal to physical

*Class* **SwcImplementation**

perInstance MemorySize

required RTEVendor

arTypedPer Instance Memory

301 of 325

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcImplementation

**Tags:** atp.recommendedPackage=SwcImplementations

<span id="page-300-1"></span>usage in application software.

*PackageableElement*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

PerInstanceMemory

Size

*Class* **SwcInternalBehavior**

to.

*Referrable*, *[Referrable](#page-288-1)*

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents a specialization of the general Implementation meta-class with respect to the

Implementation.

Memory.

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

[VariableDataPrototype](#page-102-0) \* aggr Defines an AUTOSAR typed memory-block that needs to

access via permanent blocks.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[String](#page-293-3) 0..1 attr Identify a specific RTE vendor. This information is

<span id="page-300-0"></span>**Table B.60: SwcImplementation**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*, *[InternalBehavior](#page-63-0)*, *Multilanguage*

5

— AUTOSAR CONFIDENTIAL —

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

for this implementation.

**Stereotypes:** atpVariation

\* aggr Allows a definition of the size of the per-instance memory

**Tags:** vh.latestBindingTime=preCompileTime

potentially important at the time of integrating (in particular: linking) the application code with the RTE. The

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

semantics is that (if the association exists) the corresponding code has been created to fit to the vendor-mode RTE provided by this specific vendor. Attempting to integrate the code with another RTE generated in vendor mode is in general not possible.

The aggregation of PerInstanceMemorySize is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory objects, in this case PerInstance

*Base [ARElement](#page-266-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-281-1)*, *[Implementation](#page-121-0)*, *MultilanguageReferrable*,

<span id="page-300-2"></span>behavior [SwcInternalBehavior](#page-300-0) 1 ref The internal behavior implemented by this

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

When no SwcExclusiveAreaPolicy is specified for an

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=exclusiveAreaPolicy vh.latestBindingTime=preCompileTime

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

1 attr This attribute controls the behavior with respect to

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

DeclarationGroups **Stereotypes:** atpSplitable

communication among runnables of the same

The aggregation of explicitInterRunnableVariable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

stopping and restarting. The corresponding AtomicSw ComponentType may either not support stop and restart, or support only stop, or support both stop and restart.

communication among runnables of the same

The aggregation of implicitInterRunnableVariable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=includedModeDeclarationGroupSet

4

InternalBehavior.

algorithms.

[VariableDataPrototype](#page-102-0) \* aggr Implement state message semantics for establishing

[VariableDataPrototype](#page-102-0) \* aggr Implement state message semantics for establishing

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

5

— AUTOSAR CONFIDENTIAL —

component.

component.

event [RTEEvent](#page-287-1) \* aggr This is a RTEEvent specified for the particular Swc

*Class* **SwcInternalBehavior**

SwcExclusiveArea

HandleTerminationAnd RestartEnum

IncludedMode DeclarationGroupSet

Policy

exclusiveArea Policy

<span id="page-301-0"></span>explicitInter Runnable Variable

handle TerminationAnd Restart

<span id="page-301-1"></span>implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

302 of 325

SwComponentType some data def properties of individual

The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of PortPrototypes and component local memories like "perInstanceParameter" or "arTypedPer

**Tags:** atp.Splitkey=instantiationDataDefProps, variation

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

steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

provided in later development

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

aggregation is «atpSplitable».

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

from a runnable to the RTE and vice versa.

instantiations can be modified.

InstanceMemory".

Point.shortLabel

software component.

number of memory objects.

number of memory objects.

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

runnable [RunnableEntity](#page-289-0) \* aggr This is a RunnableEntity specified for the particular Swc

5

— AUTOSAR CONFIDENTIAL —

ports.

Label

InternalBehavior.

particular item.

ServiceNeeds.

4

*Class* **SwcInternalBehavior**

Props

InstantiationDataDef

[ParameterData](#page-102-2) [Prototype](#page-102-2)

SwcService Dependency

instantiation DataDefProps

perInstance Memory

perInstance Parameter

service Dependency

303 of 325

between SwComponentPrototypes of the same Sw

The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

\* aggr Defines parameter(s) or characteristic value(s) shared

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

client-server communication in the System.

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

Communication and Topology.

Elements can be optional. **Stereotypes:** atpVariation

be referenced from the System Element.

**Tags:** vh.latestBindingTime=postBuild

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

ComponentType

[Boolean](#page-272-0) 1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

<span id="page-303-0"></span>The System description defines five major elements: Topology, Software, Communication, Mapping and

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX description specifying Communication and

ClientIdDefinitionSet \* ref Set of Client Identifiers that are used for inter-ECU

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in ContainerIPdus.

**Table B.61: SwcInternalBehavior**

*Base [ARElement](#page-266-2)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-281-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-288-1)*

RevisionLabelString 0..1 attr Version number of the Ecu Extract.

5

— AUTOSAR CONFIDENTIAL —

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

number of memory objects.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

4

*Class* **SwcInternalBehavior**

[ParameterData](#page-102-2) [Prototype](#page-102-2)

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

clientId DefinitionSet

containerIPdu HeaderByte Order

ecuExtract Version

304 of 325

*Class* **System**

*Package* M2::AUTOSARTemplates::SystemTemplate *Note* The top level element of the System Description.

Mapping Constraints.

**Tags:** atp.recommendedPackage=Systems

*Attribute Type Mul. Kind Note*

Topology.

\* aggr Collection of J1939Clusters that share a common

vh.latestBindingTime=postBuild

signals, and mapping constraints).

is used for a network-only use-case. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

address space for the routing of messages. **Stereotypes:** atpSplitable; atpVariation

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

is defined in bytes as an index starting with 0.

0..1 aggr Aggregation of the root software composition, containing

is used for a network-only use-case.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

composed of several chapters.

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

xml.sequenceOffset=-10

4

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of SW

PositiveInteger 0..1 attr Length of the partial networking request release

structure.

Chapter \* aggr Possibility to provide additional documentation while

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

systemVersion RevisionLabelString 1 attr Version number of the System Description.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

**Table B.62: System**

*Note* This primitive type is taken for expressing time values. The numerical value is supposed to be interpreted

**Table B.63: TimeValue**

— AUTOSAR CONFIDENTIAL —

*Class* **System**

J1939SharedAddress

RootSwComposition

<span id="page-304-0"></span>in the physical unit second.

xml.xsd.type=double

**Tags:** xml.xsd.customType=TIME-VALUE

Prototype

Cluster

j1939Shared AddressCluster

pncVector Length

rootSoftware Composition

system Documentation

305 of 325

*Primitive* **TimeValue**

0..1 attr This attribute allows for constraining the scope of the

cross the boundary of a single partition.

corresponding communication. For example, it possible to express whether the communication is intended to cross the boundary of an ECU or whether it is intended not to

*Class* **VariableAccess**

accessed Variable

306 of 325

<span id="page-305-0"></span>Prototype.

scope VariableAccessScope Enum

*MultilanguageReferrable*, *[Referrable](#page-288-1) Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements *Note* The presence of a VariableAccess implies that a RunnableEntity needs access to a VariableData

The kind of access is specified by the role in which the class is used. *Base ARObject*, *[AbstractAccessPoint](#page-56-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-281-1)*,

[AutosarVariableRef](#page-270-0) 1 aggr This denotes the accessed variable.

**Table B.64: VariableAccess**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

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

<span id="page-306-0"></span>**C Upstream Mapping**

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

<span id="page-306-1"></span>**C.1 Introduction**

answer typical questions like:

**BSW Module:** Name of BSW module

**M2 Template:** The upstream templates

**BSW Type:** Type of parameter

mains

**Mapping Type:**

<span id="page-306-2"></span>**C.2 NvM**

**BSW Module BSW Context**

NvM NvM

**BSW Description**

307 of 325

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

308 of 325

**Template Description**

scriptor table.

**M2 Parameter**

Props.symbol}.

**BSW Description**

**M2 Parameter**

**Template Description**

**Template Description**

AUTOSAR CP Release 4.4.0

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

309 of 325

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

AUTOSAR CP Release 4.4.0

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

310 of 325

block.

true: CRC will be used for this NVRAM block. false: CRC will not be used for this NVRAM block.

Reliability against data loss on the non-volatile medium.

CommonStructure::ServiceNeeds::NvBlockNeeds.reliability

memory.

AUTOSAR CP Release 4.4.0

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

311 of 325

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

312 of 325

**BSW Module BSW Context**

NvM NvM/NvMBlockDescriptor

BlockNum = 1.

AUTOSAR CP Release 4.4.0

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

313 of 325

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

314 of 325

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

<span id="page-314-0"></span>**C.3 WdgM**

**BSW Description**

more details).

ECU configuration. **M2 Parameter**

**BSW Description**

vised Entity. **M2 Parameter**

315 of 325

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

AUTOSAR CP Release 4.4.0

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

<span id="page-315-0"></span>**C.4 Dcm**

**BSW Description**

**Template Description**

**M2 Parameter**

**BSW Description**

316 of 325

dency,

for a Supervised Entity.

dency.symbolicNameProps.symbol}.

**BSW Module BSW Context**

(FreezeCurrentState-function).

become the target of a reference.

**BSW Module BSW Context**

AUTOSAR CP Release 4.4.0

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

317 of 325

type.

**BSW Module BSW Context**

WithError

again to eventually obtain the result of the request.

AUTOSAR CP Release 4.4.0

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

<span id="page-317-0"></span>**C.5 Dem**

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

318 of 325

**BSW Module BSW Context** Dem Dem/DemConfigSet AUTOSAR CP Release 4.4.0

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

319 of 325

**Template Description**

AUTOSAR CP Release 4.4.0

full

full

<span id="page-319-0"></span>**C.6 FiM**

**BSW Description**

**M2 Parameter**

Props.symbol}.

<span id="page-319-1"></span>**C.7 ComM**

**BSW Description**

**M2 Parameter**

Props.symbol}.

<span id="page-319-2"></span>**C.8 StbM**

320 of 325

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

AUTOSAR CP Release 4.4.0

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

321 of 325

AUTOSAR CP Release 4.4.0

<span id="page-321-0"></span>**D Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[1\]](#page-10-0).

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in Table [D.1](#page-321-1) consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

[ARPackage](#page-266-1).[arPackage](#page-266-3) shortName, variationPoint.shortLabel [ARPackage](#page-266-1).[element](#page-267-2) shortName, variationPoint.shortLabel

[BswInternalBehavior](#page-64-0).[arTypedPerInstanceMemory](#page-64-1) shortName, variationPoint.shortLabel [BswInternalBehavior](#page-64-0).[bswPerInstanceMemoryPolicy](#page-64-2) shortName, variationPoint.shortLabel [BswInternalBehavior](#page-64-0).[clientPolicy](#page-64-3) clientPolicy, variationPoint.shortLa-

[BswInternalBehavior](#page-64-0).[distinguishedPartition](#page-64-4) shortName, variationPoint.ShortLabel [BswInternalBehavior](#page-64-0).[entity](#page-65-0) shortName, variationPoint.shortLabel [BswInternalBehavior](#page-64-0).[event](#page-65-1) shortName, variationPoint.shortLabel [BswInternalBehavior](#page-64-0).[exclusiveAreaPolicy](#page-65-3) exclusiveAreaPolicy, variationPoint.

[BswInternalBehavior](#page-64-0).[internalTriggeringPoint](#page-65-5) shortName, variationPoint.shortLabel [BswInternalBehavior](#page-64-0).[internalTriggeringPointPolicy](#page-65-6) internalTriggeringPointPolicy, varia-

[BswInternalBehavior](#page-64-0).[modeReceiverPolicy](#page-65-7) modeReceiverPolicy, variationPoint.

[BswInternalBehavior](#page-64-0).[parameterPolicy](#page-65-8) parameterPolicy, variatioPoint.short-

[BswInternalBehavior](#page-64-0).[receptionPolicy](#page-66-2) receptionPolicy, variationPoint.short-

[BswInternalBehavior](#page-64-0).[releasedTriggerPolicy](#page-66-3) releasedTriggerPolicy, variationPoint.

[BswInternalBehavior](#page-64-0).[schedulerNamePrefix](#page-66-4) schedulerNamePrefix, variationPoint.

[BswInternalBehavior](#page-64-0).[sendPolicy](#page-66-5) sendPolicy, variationPoint.shortLabel [BswInternalBehavior](#page-64-0).[serviceDependency](#page-66-0) serviceDependency, variationPoint.

[BswInternalBehavior](#page-64-0).[triggerDirectImplementation](#page-67-2) triggerDirectImplementation, varia-

[BswModuleDescription](#page-29-2).[bswModuleDependency](#page-29-4) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[bswModuleDocumentation](#page-29-5) bswModuleDocumentation, variation-

[BswModuleDescription](#page-29-2).[expectedEntry](#page-29-3) expectedEntry, variationPoint.shortLa-

— AUTOSAR CONFIDENTIAL —

[BswModuleDescription](#page-29-2).[implementedEntry](#page-30-1) implementedEntry, variationPoint.

[BswInternalBehavior](#page-64-0).[variationPointProxy](#page-67-3) shortName [BswModuleDependency](#page-46-0).[serviceItem](#page-46-2) shortName

322 of 325

[BswInternalBehavior](#page-64-0).[modeSenderPolicy](#page-65-2) modeSenderPolicy, variationPoint.

[BswInternalBehavior](#page-64-0).[perInstanceParameter](#page-66-1) atp.Splitkey shortName, variation-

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

<span id="page-321-1"></span>**Name of splitable element Splitkey**

[ARPackage](#page-266-1).[referenceBase](#page-267-3) shortLabel [BswEvent](#page-86-2).[disabledInMode](#page-86-5) disabledInMode

[BswInternalBehavior](#page-64-0).[includedDataTypeSet](#page-65-4) includedDataTypeSet

shortLabel

[BswModuleDescription](#page-29-2).[internalBehavior](#page-30-4) shortName

[Implementation](#page-121-0).[mcSupport](#page-121-11) mcSupport [Implementation](#page-121-0).[resourceConsumption](#page-121-2) shortName [ImplementationDataType](#page-282-0).[symbolProps](#page-283-1) shortName

[McDataInstance](#page-165-0).[symbol](#page-167-3) symbol

[McFunction](#page-173-0).[subFunction](#page-174-6) subFunction [McFunctionDataRefSet](#page-174-0).[flatMapEntry](#page-175-4) flatMapEntry [McFunctionDataRefSet](#page-174-0).[mcDataInstance](#page-175-2) mcDataInstance [McGroup](#page-178-0).[mcFunction](#page-178-3) mcFunction

[McGroup](#page-178-0).[subGroup](#page-179-4) subGroup [McGroupDataRefSet](#page-179-2).[flatMapEntry](#page-179-5) flatMapEntry [McGroupDataRefSet](#page-179-2).[mcDataInstance](#page-179-3) mcDataInstance

323 of 325

[McSupportData](#page-162-2).[rptSupportData](#page-162-6) rptSupportData

[InternalBehavior](#page-63-0).[constantValueMapping](#page-63-3) constantValueMapping [InternalBehavior](#page-63-0).[dataTypeMapping](#page-63-4) dataTypeMapping

[McFunction](#page-173-0).[defCalprmSet](#page-174-1) variationPoint.shortLabel [McFunction](#page-173-0).[inMeasurementSet](#page-174-3) variationPoint.shortLabel [McFunction](#page-173-0).[locMeasurementSet](#page-174-5) variationPoint.shortLabel [McFunction](#page-173-0).[outMeasurementSet](#page-174-4) variationPoint.shortLabel [McFunction](#page-173-0).[refCalprmSet](#page-174-2) variationPoint.shortLabel

[McGroup](#page-178-0).[refCalprmSet](#page-178-1) variationPoint.shortLabel [McGroup](#page-178-0).[refMeasurementSet](#page-178-2) variationPoint.shortLabel

[McSupportData](#page-162-2).[mcParameterInstance](#page-162-4) shortName, variationPoint.shortLabel [McSupportData](#page-162-2).[mcVariableInstance](#page-162-5) shortName, variationPoint.shortLabel

[ResourceConsumption](#page-130-0).[accessCountSet](#page-130-2) shortName, variationPoint.shortLabel [ResourceConsumption](#page-130-0).[executionTime](#page-131-1) shortName, variationPoint.shortLabel [ResourceConsumption](#page-130-0).[heapUsage](#page-131-2) shortName, variationPoint.shortLabel [ResourceConsumption](#page-130-0).[memorySection](#page-131-0) shortName, variationPoint.shortLabel [ResourceConsumption](#page-130-0).[stackUsage](#page-131-3) shortName, variationPoint.shortLabel

**Table D.1: Usage of splitable elements**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[BswModuleDescription](#page-29-2).[providedClientServerEntry](#page-30-5) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[providedData](#page-30-6) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[providedModeGroup](#page-30-2) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[releasedTrigger](#page-30-3) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[requiredClientServerEntry](#page-31-2) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[requiredData](#page-31-3) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[requiredModeGroup](#page-31-0) shortName, variationPoint.shortLabel [BswModuleDescription](#page-29-2).[requiredTrigger](#page-31-1) shortName, variationPoint.shortLabel [BswServiceDependency](#page-210-0).[assignedEntryRole](#page-210-4) assignedEntryRole, variationPoint.

[InternalBehavior](#page-63-0).[constantMemory](#page-63-2) shortName, variationPoint.shortLabel

[InternalBehavior](#page-63-0).[exclusiveArea](#page-63-5) shortName, variationPoint.shortLabel [InternalBehavior](#page-63-0).[exclusiveAreaNestingOrder](#page-63-6) shortName, variationPoint.shortLabel [InternalBehavior](#page-63-0).[staticMemory](#page-63-1) shortName, variationPoint.shortLabel

<span id="page-323-0"></span>**E Variation Points in the Scope of this Document**

applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[1\]](#page-10-0).

in the scope of this document.

324 of 325

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in Table [E.1](#page-323-1) consists of the identification of the model element itself and the

For more information about the concept of variation points and how model elements

[ARPackage](#page-266-1).[arPackage](#page-266-3) blueprintDerivationTime

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-323-1"></span>**Variation Point Latest Binding Time**

[ARPackage](#page-266-1).[element](#page-267-2) systemDesignTime ArrayValueSpecification.element preCompileTime [BswInternalBehavior](#page-64-0).[arTypedPerInstanceMemory](#page-64-1) preCompileTime [BswInternalBehavior](#page-64-0).[bswPerInstanceMemoryPolicy](#page-64-2) preCompileTime [BswInternalBehavior](#page-64-0).[clientPolicy](#page-64-3) preCompileTime [BswInternalBehavior](#page-64-0).[distinguishedPartition](#page-64-4) preCompileTime [BswInternalBehavior](#page-64-0).[entity](#page-65-0) preCompileTime [BswInternalBehavior](#page-64-0).[event](#page-65-1) preCompileTime [BswInternalBehavior](#page-64-0).[exclusiveAreaPolicy](#page-65-3) preCompileTime [BswInternalBehavior](#page-64-0).[internalTriggeringPoint](#page-65-5) preCompileTime [BswInternalBehavior](#page-64-0).[internalTriggeringPointPolicy](#page-65-6) preCompileTime [BswInternalBehavior](#page-64-0).[modeReceiverPolicy](#page-65-7) preCompileTime [BswInternalBehavior](#page-64-0).[modeSenderPolicy](#page-65-2) preCompileTime [BswInternalBehavior](#page-64-0).[parameterPolicy](#page-65-8) preCompileTime [BswInternalBehavior](#page-64-0).[perInstanceParameter](#page-66-1) preCompileTime [BswInternalBehavior](#page-64-0).[receptionPolicy](#page-66-2) preCompileTime [BswInternalBehavior](#page-64-0).[releasedTriggerPolicy](#page-66-3) preCompileTime [BswInternalBehavior](#page-64-0).[schedulerNamePrefix](#page-66-4) preCompileTime [BswInternalBehavior](#page-64-0).[sendPolicy](#page-66-5) preCompileTime [BswInternalBehavior](#page-64-0).[serviceDependency](#page-66-0) preCompileTime [BswInternalBehavior](#page-64-0).[triggerDirectImplementation](#page-67-2) preCompileTime [BswModuleDependency](#page-46-0).[targetModuleRef](#page-47-4) preCompileTime [BswModuleDescription](#page-29-2).[bswModuleDependency](#page-29-4) preCompileTime [BswModuleDescription](#page-29-2).[bswModuleDocumentation](#page-29-5) preCompileTime [BswModuleDescription](#page-29-2).[expectedEntry](#page-29-3) preCompileTime [BswModuleDescription](#page-29-2).[implementedEntry](#page-30-1) preCompileTime [BswModuleDescription](#page-29-2).[providedClientServerEntry](#page-30-5) preCompileTime [BswModuleDescription](#page-29-2).[providedData](#page-30-6) preCompileTime [BswModuleDescription](#page-29-2).[providedModeGroup](#page-30-2) preCompileTime [BswModuleDescription](#page-29-2).[releasedTrigger](#page-30-3) preCompileTime [BswModuleDescription](#page-29-2).[requiredClientServerEntry](#page-31-2) preCompileTime [BswModuleDescription](#page-29-2).[requiredData](#page-31-3) preCompileTime [BswModuleDescription](#page-29-2).[requiredModeGroup](#page-31-0) preCompileTime [BswModuleDescription](#page-29-2).[requiredTrigger](#page-31-1) preCompileTime [BswModuleEntity](#page-69-0).[accessedModeGroup](#page-69-1) preCompileTime [BswModuleEntity](#page-69-0).[activationPoint](#page-69-5) preCompileTime [BswModuleEntity](#page-69-0).[calledEntry](#page-70-8) preCompileTime [BswModuleEntity](#page-69-0).[callPoint](#page-70-4) preCompileTime [BswModuleEntity](#page-69-0).[dataReceivePoint](#page-70-6) preCompileTime [BswModuleEntity](#page-69-0).[dataSendPoint](#page-70-5) preCompileTime

[BswModuleEntity](#page-69-0).[issuedTrigger](#page-70-3) preCompileTime [BswModuleEntity](#page-69-0).[managedModeGroup](#page-70-2) preCompileTime

[BswServiceDependency](#page-210-0).[assignedData](#page-210-5) preCompileTime [BswServiceDependency](#page-210-0).[assignedEntryRole](#page-210-4) preCompileTime [ErrorTracerNeeds](#page-249-1).[tracedFailure](#page-249-2) preCompileTime [Implementation](#page-121-0).[buildActionManifest](#page-121-12) codeGenerationTime [Implementation](#page-121-0).[generatedArtifact](#page-121-6) preCompileTime [Implementation](#page-121-0).[requiredArtifact](#page-121-5) preCompileTime [Implementation](#page-121-0).[requiredGeneratorTool](#page-121-10) preCompileTime [ImplementationDataType](#page-282-0).[subElement](#page-283-2) preCompileTime [ImplementationDataTypeElement](#page-283-0).[arraySize](#page-283-3) preCompileTime [ImplementationDataTypeElement](#page-283-0).[subElement](#page-284-2) preCompileTime [InternalBehavior](#page-63-0).[constantMemory](#page-63-2) preCompileTime [InternalBehavior](#page-63-0).[exclusiveArea](#page-63-5) preCompileTime [InternalBehavior](#page-63-0).[exclusiveAreaNestingOrder](#page-63-6) preCompileTime [InternalBehavior](#page-63-0).[staticMemory](#page-63-1) preCompileTime [McDataInstance](#page-165-0).[subElement](#page-167-2) preCompileTime [McFunctionDataRefSet](#page-174-0) preCompileTime [McGroupDataRefSet](#page-179-2) preCompileTime [McSupportData](#page-162-2).[emulationSupport](#page-162-7) preCompileTime [McSupportData](#page-162-2).[mcParameterInstance](#page-162-4) postBuild [McSupportData](#page-162-2).[mcVariableInstance](#page-162-5) postBuild

[BswModuleEntry](#page-33-1).[argument](#page-33-2) blueprintDerivationTime

[ModeDeclarationGroup](#page-42-0).[modeDeclaration](#page-42-4) blueprintDerivationTime

**Table E.1: Usage of variation points**

— AUTOSAR CONFIDENTIAL —

Document ID 089: AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

325 of 325

NumericalOrText.vf preCompileTime NumericalValueSpecification.value preCompileTime RecordValueSpecification.field preCompileTime [ResourceConsumption](#page-130-0).[accessCountSet](#page-130-2) preCompileTime [ResourceConsumption](#page-130-0).[executionTime](#page-131-1) preCompileTime [ResourceConsumption](#page-130-0).[heapUsage](#page-131-2) preCompileTime [ResourceConsumption](#page-130-0).[memorySection](#page-131-0) preCompileTime [ResourceConsumption](#page-130-0).[sectionNamePrefix](#page-131-4) preCompileTime [ResourceConsumption](#page-130-0).[stackUsage](#page-131-3) preCompileTime [RptComponent](#page-187-2).[rptExecutableEntity](#page-187-3) preCompileTime [RptExecutableEntity](#page-188-1).[rptExecutableEntityEvent](#page-188-5) preCompileTime [RptExecutableEntity](#page-188-1).[rptRead](#page-188-3) preCompileTime [RptExecutableEntity](#page-188-1).[rptWrite](#page-188-4) preCompileTime [RptSupportData](#page-186-2).[rptComponent](#page-186-4) preCompileTime [RptSupportData](#page-186-2).[rptServicePoint](#page-186-5) preCompileTime RuleArguments.vf preCompileTime RuleArguments.vtf preCompileTime RuleBasedValueSpecification.arguments preCompileTime [ServiceDependency](#page-210-1).[assignedDataType](#page-210-6) preCompileTime [SupervisedEntityNeeds](#page-220-0).[checkpoints](#page-220-2) preCompileTime [SwcBswMapping](#page-105-2).[runnableMapping](#page-105-6) preCompileTime [SwcBswMapping](#page-105-2).[synchronizedModeGroup](#page-105-7) preCompileTime [SwcBswMapping](#page-105-2).[synchronizedTrigger](#page-105-8) preCompileTime [SwDataDefProps](#page-295-0) codeGenerationTime [SwDataDefProps](#page-295-0).[swValueBlockSize](#page-298-1) preCompileTime [SwDataDefProps](#page-295-0).[swValueBlockSizeMult](#page-298-2) preCompileTime SwTextProps.swMaxTextSize preCompileTime ValueList.vf preCompileTime