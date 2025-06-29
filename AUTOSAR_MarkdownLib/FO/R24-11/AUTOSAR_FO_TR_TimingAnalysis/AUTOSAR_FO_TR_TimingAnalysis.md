• Updated TIMEX to ARTI mapping in

• Updated MetaClass used for SL-LET

• Added System Level Logical Execution

• Reworked functional level use-cases in

• Updated TIMEX to ARTI mapping in

• New introduction of timing on functional

• Added description of Timing Reference Platform on functional level(TRP) in

• Reworked end-to-end, network and ECU

• Minor updates and improvements

• Updates on use-cases and

appendix [B](#page-213-0)

Time

chapter [4](#page-51-0)

appendix [B](#page-213-0)

improvements

level in [4](#page-51-0)

appendix [A](#page-204-0)

use-cases.

5

1 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-0-0"></span>**Document Title** Timing Analysis and Design

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 645

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

• Added "Timing Requirements and Abstraction Levels" in section [2.1](#page-27-0)

• Extended description of Timing

• Added TIMEX to ARTI mapping in

• Minor updates and improvements

–Migration of document to standard

Platform (TRP) in appendix [A.](#page-204-0)

• Minor updates and improvements

• Added section [5.9](#page-75-0) on introduction of service oriented communication

• Changed Document Status from Final to

• Extended section [1.4](#page-14-0) to show interaction of AUTOSAR CP and AP concepts

• Added description of AUTOSAR CP task states and extended timing parameter table in section [9.2.1](#page-149-0) and section [9.2.2](#page-149-1)

• Added chapter [10](#page-197-0) including timing tasks

• Reworked chapter structure for better

• Minor updates and improvements

• Added description of Timing Reference

Reference Platform (TRP) in appendix

4

[A](#page-204-0)

appendix [B](#page-213-0)

"Foundation"–

• Editorial changes

• Editorial changes

published

readability

and elements

• Editorial changes

5

2 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-09-31 4.4.0

2017-12-08 4.3.1

• Section [1.10](#page-22-0) added roles and their benefits from reading this document

• Section [4.2](#page-55-0) introduced function-level

• Some ECU UCs are consolidated in

Use-cases is improved (figures [5.1\)](#page-64-0)

• Improved timing tasks in section [10.1](#page-197-1)

• References to methods and properties

• Section [10.1:](#page-197-1) introduced basic timing tasks like "Collect Timing Requirement" or "Create Timing Model". Adapted introduction of chapter [9](#page-147-0) accordingly.

• Clarified relation of the timing properties described in section [9.6](#page-161-0) to AUTOSAR

• New figures for improved overview of use-cases (figures [7.2](#page-104-0) and [6.2\)](#page-82-0)

Editorial changes only: improvements,

• New chapter [End-to-End Timing for](#page-63-0)

• Chapter [Properties and Methods for](#page-147-0) [Timing Analysis:](#page-147-0) additional information

• Added examples, see figures [1.2,](#page-15-0) [7.1](#page-102-0)

• Added index at the end of the document;

• New figure for overview of E2E

are consolidated in chapter [9](#page-147-0)

• improved glossary and index

corrections and additions.

[Distributed Functions;](#page-63-0)

• Added further use-cases;

and restructuring;

and [6.1;](#page-80-0)

• Initial version

3 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Use-cases

chapter [7](#page-101-0)

TIMEX.

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-12-0) 13

[2 Basic Concepts of Timing](#page-27-1) 28

[3 Timing Requirements on Design Levels](#page-40-0) 41

[4 Timing on Functional Level](#page-51-0) 52

5 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[4.1 Introduction](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [4.1.1 Functional Architecture Model Elements](#page-51-2) . . . . . . . . . . . . 52 [4.1.2 Functional Timing Model Elements](#page-53-0) . . . . . . . . . . . . . . . 54 [4.1.3 From Functional Level to Autosar](#page-53-1) . . . . . . . . . . . . . . . . 54 [4.1.4 Functional Modeling Languages](#page-53-2) . . . . . . . . . . . . . . . . 54 [4.1.5 Design at the Functional Level](#page-55-1) . . . . . . . . . . . . . . . . . 56 [4.2 Overview of Function-level Use Cases](#page-55-0) . . . . . . . . . . . . . . . . . . 56

[3.1 Timing Requirements Decomposition Problem](#page-40-1) . . . . . . . . . . . . . . 41 [3.2 Hierarchical Timing Description](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44 [3.3 Methodologies for Timing Requirements Decomposition](#page-45-0) . . . . . . . . 46 [3.3.1 Functional and Software Architectures Modeling Levels](#page-46-0) . . . 47 [3.3.2 Guidelines for Timing Requirements Decomposition](#page-49-0) . . . . . 50 [3.4 Conclusions](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50

[2.1 Timing Requirements and Abstraction Levels](#page-27-0) . . . . . . . . . . . . . . 28 [2.1.1 Timing Abstraction Levels](#page-27-2) . . . . . . . . . . . . . . . . . . . . 28 [2.1.2 Chaining Decompositions and Transformations](#page-27-3) . . . . . . . . 28 [2.2 Basic Concepts of Real Time Architectures](#page-29-0) . . . . . . . . . . . . . . . 30 [2.2.1 Real Time Architecture Definition](#page-29-1) . . . . . . . . . . . . . . . . 30 [2.2.2 Execution and Transmission Times](#page-30-0) . . . . . . . . . . . . . . . 31 [2.2.3 Response Time](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [2.3 Relation between Timing and Data Flow](#page-31-1) . . . . . . . . . . . . . . . . . 32 [2.3.1 Logical Execution Time and data-flow determinism](#page-34-0) . . . . . . 35 [2.4 Languages for Timing Requirements Specification](#page-36-0) . . . . . . . . . . . 37 [2.4.1 EAST-ADL / TADL](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [2.4.2 Basic concepts of AUTOSAR TIMEX](#page-37-1) . . . . . . . . . . . . . . 38

[1.1 Objective](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.2 Overview](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.3 Motivation](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [1.4 Example](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [1.5 Scope](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [1.6 Acronyms and Abbreviations](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [1.7 Glossary of Terms](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [1.8 Limitations](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [1.9 Use Cases](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [1.10 Methodology Roles](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [1.11 Document Structure and Chapter Overview](#page-25-0) . . . . . . . . . . . . . . . 26

**Contents**

[4.3 Function-level use case "Identify timing requirements for a new vehicle](#page-58-0)

[4.4 Function-level use case "Partition a vehicle function into a Functional](#page-59-0)

[4.5 Function-level use case "Map a Functional Architecture to a hardware](#page-61-0)

[5 End-to-End Timing for Distributed Functions](#page-63-0) 64

[5.3 E2E use case "Derive per-hop time budgets from End-to-End timing](#page-65-0)

[5.4 E2E use case "Deriving timing requirements from an existing imple-](#page-67-0)

[5.5 E2E use case "Specify Timing Requirements for functional interfaces](#page-68-0)

[5.6 E2E use case "Aggregate E2E timing guarantees from per-hop timing](#page-70-0)

[5.8 E2E use case "Trace-based timing verification of a distributed imple-](#page-73-0)

[6 Timing for Networks](#page-79-0) 80

6 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[6.1 Example](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [6.2 Overview of Network Use-cases](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . 81 [6.3 NW use case "Integration of new communication"](#page-82-1) . . . . . . . . . . . . 83 [6.3.1 Main Scenario](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [6.3.2 Alternative Scenario](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . 86 [6.3.3 Performance/Timing Requirements](#page-85-1) . . . . . . . . . . . . . . 86 [6.4 NW use case "Design and configuration of a new network"](#page-86-0) . . . . . . . 87 [6.4.1 Main Scenario](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [6.4.2 Performance/Timing Requirements](#page-89-0) . . . . . . . . . . . . . . 90 [6.5 NW use case "Remapping of an existing communication link"](#page-89-1) . . . . . 90 [6.5.1 Main Scenario](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [6.5.2 Performance/Timing Requirements](#page-92-0) . . . . . . . . . . . . . . 93

[5.1 Relation to other chapters](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . 64 [5.2 Overview of End-to-End Use Cases](#page-63-2) . . . . . . . . . . . . . . . . . . . . 64

[function"](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [4.3.1 Main Scenario](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 59

[Architecture"](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [4.4.1 Main Scenario](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 61

[components network"](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [4.5.1 Main Scenario](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 62

[requirements"](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [5.3.1 Main Scenario](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[mentation"](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [5.4.1 Main Scenario](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 68

[based on Signals/Parameters"](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . 69 [5.5.1 Main Scenario](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 70

[guarantees"](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [5.6.1 Main Scenario](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [5.7 E2E use case "Verify guarantees against timing requirements"](#page-71-1) . . . . . 72 [5.7.1 Main Scenario](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 73

[mentation"](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [5.8.1 Main Scenario](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [5.9 E2E use-case "Introduction of Service-Oriented Communication"](#page-75-0) . . . 76 [5.9.1 Main Scenario](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [5.9.2 Validation in Timing Reference Platform](#page-77-0) . . . . . . . . . . . . 78

[6.6 NW use case "Changes of the E/E-Topology"](#page-92-1) . . . . . . . . . . . . . . 93 [6.6.1 Moving a single ECU](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . 94 [6.6.2 Moving multiple ECUs](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . 94 [6.6.3 Adding a network](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . . 94 [6.6.4 Removing a network](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . 95 [6.6.5 Main Scenario](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [6.6.6 Performance/Timing Requirements](#page-96-0) . . . . . . . . . . . . . . 97 [6.7 NW use case "Optimizing the communication timings"](#page-96-1) . . . . . . . . . 97 [6.7.1 Main Scenario](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [6.7.2 Performance/Timing Requirements](#page-98-0) . . . . . . . . . . . . . . 99

[6.8 NW use case "Derive timing properties of a message on a network](#page-99-0)

[7 Timing for SW-Integration on ECU Level](#page-101-0) 102

7 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[7.1 Platform Specific Terminology](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . 102 [7.2 Example](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [7.3 Overview of ECU Use Cases](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . 104 [7.3.1 Assumptions](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [7.4 ECU use case "Create Timing Model of the entire ECU"](#page-105-0) . . . . . . . . 106 [7.4.1 Characteristic Information](#page-106-0) . . . . . . . . . . . . . . . . . . . . 107 [7.4.2 Main Scenario](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [7.4.3 Alternative Scenario](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . 109 [7.5 ECU use case "Collect Timing Information of a SWE"](#page-108-1) . . . . . . . . . . 109 [7.5.1 Characteristic Information](#page-108-2) . . . . . . . . . . . . . . . . . . . . 109 [7.5.2 Main Scenario](#page-108-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [7.5.3 Alternative #1 Scenario](#page-110-0) . . . . . . . . . . . . . . . . . . . . . 111 [7.6 ECU use case "Derive timing properties of an executable entity"](#page-110-1) . . . . 111 [7.6.1 Characteristic Information](#page-110-2) . . . . . . . . . . . . . . . . . . . . 111 [7.6.2 Main Scenario](#page-110-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [7.6.3 Alternative Scenario 1](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . 112 [7.6.4 Alternative Scenario 2](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . 112 [7.7 ECU use case "Verification of Timing"](#page-111-2) . . . . . . . . . . . . . . . . . . 112 [7.7.1 Characteristic Information](#page-111-3) . . . . . . . . . . . . . . . . . . . . 112 [7.7.2 Main Scenario](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [7.8 ECU use case "Debug Timing"](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . 114 [7.8.1 Characteristic Information](#page-114-0) . . . . . . . . . . . . . . . . . . . . 115 [7.8.2 Main Scenario](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [7.9 ECU use case "Optimize Timing of an ECU"](#page-116-0) . . . . . . . . . . . . . . . 117 [7.9.1 Characteristic Information](#page-116-1) . . . . . . . . . . . . . . . . . . . . 117 [7.9.2 Main Scenario](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [7.10 ECU use case "Optimize Scheduling"](#page-118-0) . . . . . . . . . . . . . . . . . . . 119 [7.10.1 Characteristic Information](#page-118-1) . . . . . . . . . . . . . . . . . . . . 119 [7.10.2 Main Scenario](#page-118-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [7.10.3 Scheduling and Sporadic Events](#page-119-0) . . . . . . . . . . . . . . . . 120 [7.11 ECU use case "Optimize Code"](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . 122

[segment"](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [6.8.1 Main Scenario](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 100

[7.11.1 Characteristic Information](#page-121-1) . . . . . . . . . . . . . . . . . . . . 122 [7.11.2 Main Scenario](#page-121-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [7.12 ECU use case "Integrate a new function"](#page-122-0) . . . . . . . . . . . . . . . . . 123 [7.12.1 Characteristic Information](#page-122-1) . . . . . . . . . . . . . . . . . . . . 123 [7.12.2 Main Scenario](#page-122-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 123

[8 System Level Logical Execution Time](#page-125-0) 126

[8.2 SL-LET in early design stages: Specification and budgeting on func-](#page-128-0)

[8.3 Specify a deterministic data flow by using SL-LET intervals for SWC](#page-131-0)

[8.6 Robustness of cause-effect chains against modified execution and](#page-138-0)

[8.6.2 Modified network schedule, intra-ECU communication and](#page-140-0)

[9 Properties and Methods for Timing Analysis](#page-147-0) 148

8 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[9.1 General Introduction](#page-147-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [9.2 AUTOSAR Classic Platform Operating System](#page-149-2) . . . . . . . . . . . . . 150 [9.2.1 OSEK/AUTOSAR CP OS task states](#page-149-0) . . . . . . . . . . . . . 150 [9.2.2 Timing parameters](#page-149-1) . . . . . . . . . . . . . . . . . . . . . . . . 150 [9.2.3 Comments on AUTOSAR OS ECC](#page-151-0) . . . . . . . . . . . . . . . 152 [9.3 A Simple Grammar of Timing Properties](#page-154-0) . . . . . . . . . . . . . . . . . 155 [9.3.1 Introduction of the Grammar](#page-154-1) . . . . . . . . . . . . . . . . . . 155 [9.3.2 Resources and Schedulables](#page-154-2) . . . . . . . . . . . . . . . . . . 155 [9.3.3 Method of Derivation](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . 156 [9.3.4 Statistical Qualifier](#page-155-1) . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.3.5 Constraint Type](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . 157 [9.4 Protocol Specifica](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [9.4.1 CAN](#page-157-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [9.4.2 Activation](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 [9.5 Relations between Use Cases, Tasks, Properties and Methods](#page-159-0) . . . . 160 [9.6 Definition and Classification of Timing Properties](#page-161-0) . . . . . . . . . . . . 162 [9.6.1 Classification and Relation of Properties](#page-161-1) . . . . . . . . . . . 162 [9.6.2 Overview of regarded Timing Properties](#page-161-2) . . . . . . . . . . . . 162 [9.6.3 GENERIC PROPERTY Load](#page-161-3) . . . . . . . . . . . . . . . . . . 162 [9.6.4 SPECIFIC PROPERTY Load \(CAN\)](#page-163-0) . . . . . . . . . . . . . . 164

[8.1 Basic concepts of System Level Logical Execution Time](#page-125-1) . . . . . . . . 126

[tional level](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129

[without given mapping](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 132 [8.3.1 Problem: Data-age dispersion without LET and SL-LET](#page-131-1) . . . 132 [8.3.2 Specifying Deterministic data-age dispersion with SL-LET](#page-132-0) . . 133 [8.3.3 Subsequent use-cases](#page-134-0) . . . . . . . . . . . . . . . . . . . . . 135 [8.4 Decomposition of SL-LET intervals to LET intervals](#page-134-1) . . . . . . . . . . . 135 [8.5 Composition of SL-LET intervals from existing LET specification](#page-137-0) . . . . 138

[communication times with \(SL-\)LET](#page-138-0) . . . . . . . . . . . . . . . . . . . . 139 [8.6.1 Main Scenario](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 140

[8.6.3 Updated specification](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . 142 [8.7 Decompose system in LET Zones with hierarchical clocks](#page-142-0) . . . . . . . 143 [8.7.1 The Role of LET Zones in the Development Process](#page-145-0) . . . . . 146

[WCRTs](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141

[9.6.5 SPECIFIC PROPERTY Load \(CPU\)](#page-164-0) . . . . . . . . . . . . . . 165 [9.6.6 GENERIC PROPERTY Latency](#page-166-0) . . . . . . . . . . . . . . . . 167 [9.6.7 GENERIC PROPERTY Response Time](#page-168-0) . . . . . . . . . . . . 169 [9.6.8 SPECIFIC PROPERTY Response Time \(Routing\)](#page-169-0) . . . . . . 170 [9.6.9 SPECIFIC PROPERTY Response Time \(CAN\)](#page-170-0) . . . . . . . . 171 [9.6.10 SPECIFIC PROPERTY Response Time \(ECU\)](#page-173-0) . . . . . . . . 174 [9.6.11 GENERIC PROPERTY Transmission Time](#page-174-0) . . . . . . . . . . 175 [9.6.12 SPECIFIC PROPERTY Transmission Time \(CAN\)](#page-175-0) . . . . . . 176 [9.6.13 SPECIFIC PROPERTY Execution Time](#page-175-1) . . . . . . . . . . . . 176 [9.7 Definition, Description and Classification of Timing Methods](#page-176-0) . . . . . . 177 [9.7.1 Classification and Relation of Methods](#page-176-1) . . . . . . . . . . . . 177 [9.7.2 Overview of regarded Methods](#page-181-0) . . . . . . . . . . . . . . . . . 182 [9.7.3 GENERIC METHOD Determine Load](#page-182-0) . . . . . . . . . . . . . 183 [9.7.4 SPECIFIC METHOD Determine Load \(CAN\)](#page-183-0) . . . . . . . . . 184 [9.7.5 GENERIC METHOD Determine Latency](#page-187-0) . . . . . . . . . . . 188 [9.7.6 SPECIFIC METHOD Determine Response Time \(Routing\)](#page-188-0) . 189 [9.7.7 SPECIFIC METHOD Determine Response Time \(CAN\)](#page-191-0) . . . 192

[10 Artifacts for Timing Analysis](#page-197-0) 198

[11 Limitations](#page-203-0) 204

[A Timing Reference Platform](#page-204-0) 205

[B TIMEX ARTI Mapping](#page-213-0) 214

[C LET Interval Constraints](#page-224-0) 225

9 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[C.1 Introduction](#page-224-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 225 [C.2 Upper Bound for the LET interval](#page-224-2) . . . . . . . . . . . . . . . . . . . . . 225

[B.1 Introduction](#page-213-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 214 [B.2 Mapping on AUTOSAR Classic Platform](#page-213-2) . . . . . . . . . . . . . . . . . 214 [B.3 Mapping on AUTOSAR Adaptive Platform](#page-222-0) . . . . . . . . . . . . . . . . 223

[A.1 Introduction](#page-204-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 205 [A.2 Relation and Extensions to general AUTOSAR Demonstrator](#page-204-2) . . . . . 205 [A.3 Design of TRP on Functional Level](#page-205-0) . . . . . . . . . . . . . . . . . . . . 206 [A.4 Software Application of TRP](#page-207-0) . . . . . . . . . . . . . . . . . . . . . . . . 208 [A.4.1 Software Application of AP Subscriber](#page-208-0) . . . . . . . . . . . . . 209 [A.4.2 Software Application of CP Provider](#page-208-1) . . . . . . . . . . . . . . 209 [A.4.3 Software Application of AP Provider](#page-209-0) . . . . . . . . . . . . . . 210 [A.5 Hardware Setup of TRP](#page-209-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 210 [A.6 Tracing and Measurement on TRP](#page-210-0) . . . . . . . . . . . . . . . . . . . . 211 [A.6.1 Tracing and Measurement on AP](#page-210-1) . . . . . . . . . . . . . . . . 211 [A.6.2 Tracing and Measurement on CP](#page-210-2) . . . . . . . . . . . . . . . . 211 [A.7 Evaluation of requirements on TRP](#page-210-3) . . . . . . . . . . . . . . . . . . . . 211

[10.1 Description of Timing Tasks](#page-197-1) . . . . . . . . . . . . . . . . . . . . . . . . 198 [10.2 Timing Model Elements](#page-200-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 201 [10.3 Work Products](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 202

[C.3 Lower Bound for the LET interval](#page-226-0) . . . . . . . . . . . . . . . . . . . . . 227

[E.1 Constraint History of this Document related to AUTOSAR R4.1.3](#page-231-1) . . . 232 [E.1.1 Changed Constraints in R4.1.3](#page-231-2) . . . . . . . . . . . . . . . . . 232 [E.1.2 Added Constraints in R4.1.3](#page-231-3) . . . . . . . . . . . . . . . . . . 232 [E.1.3 Deleted Constraints in R4.1.3](#page-231-4) . . . . . . . . . . . . . . . . . . 232 [E.2 Specification Items History of this Document related to AUTOSAR R4.1.32](#page-231-5)32 [E.2.1 Changed Specification Items in R4.1.3](#page-231-6) . . . . . . . . . . . . 232 [E.2.2 Added Specification Items in R4.1.3](#page-231-7) . . . . . . . . . . . . . . 232 [E.2.3 Deleted Specification Items in R4.1.3](#page-231-8) . . . . . . . . . . . . . 232

[D Composability of different implementations of \(System Level-\)LET](#page-228-0) 229

[E History of Constraints and Specification Items](#page-231-0) 232

[F List of figures, list of tables, and index](#page-232-0) 233

10 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**References**

<span id="page-10-0"></span>[1] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<span id="page-10-1"></span>[2] Specification of Timing Extensions for Classic Platform

<span id="page-10-3"></span>[4] Software Process Engineering Meta-Model Specification

Paradigm for Distributed Real-time Automotive Software

<span id="page-10-8"></span><span id="page-10-7"></span>[8] Giotto: a time-triggered language for embedded programming

<http://hal.inria.fr/docs/00/85/06/73/PDF/paper.pdf>

<http://www.omg.org/cgi-bin/apps/doc?formal/05-07-04>

<span id="page-10-13"></span>[14] Architecture Analysis and Design Language (AADL) AS-5506A

<span id="page-10-5"></span><span id="page-10-4"></span>[5] Embedded Systems Development, from Functional Models to Implementations

<span id="page-10-9"></span>[10] Tool Support for the Analysis of TADL2 Timing Constraints using TimeSquare

<span id="page-10-10"></span>[11] Unified Modeling Language: Superstructure, Version 2.0, OMG Available Specifi-

<span id="page-10-12"></span>[13] UML Profile for Modelling and Analysis of Real-Time and Embedded systems

<span id="page-10-17"></span>[18] Scheduling algorithms for multiprogramming in a hard real-time environment

[http://cn.el.yuntech.edu.tw/course/95/real\\\_time\\\_os/present paper/Scheduling](http://cn.el.yuntech.edu.tw/course/95/real_time_os/present paper/Scheduling Algorithms for Multiprogramming in a Hard-.pdf)

11 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[6] System-level Logical Execution Time: Augmenting the Logical Execution Time

AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-10-2"></span>[3] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

<http://www.omg.org/spec/SPEM/2.0/>

<span id="page-10-6"></span>[7] The evolution of real-time programming

[9] EAST-ADL - Model Domain Specification <http://www.east-adl.info/Specification.html>

<span id="page-10-11"></span>[12] System Modeling Language (SysML) <http://www.omg.org/spec/SysML/1.3/>

<http://www.omg.org/spec/MARTE/1.1/>

<http://standards.sae.org/as5506a/>

[16] Specification of Operating System AUTOSAR\_CP\_SWS\_OS

<span id="page-10-16"></span>[17] Methodology for Adaptive Platform AUTOSAR\_AP\_TR\_Methodology

cation, ptc/05-07-04

(MARTE)

<span id="page-10-15"></span><span id="page-10-14"></span>[15] TIMMO-2-USE

[Algorithms for Multiprogramming in a Hard-.pdf](http://cn.el.yuntech.edu.tw/course/95/real_time_os/present paper/Scheduling Algorithms for Multiprogramming in a Hard-.pdf)

[http://www.loria.fr/~nnavet/publi/erts2008\\\_offsets.pdf](http://www.loria.fr/~nnavet/publi/erts2008_offsets.pdf)

<http://dl.acm.org/citation.cfm?id=1227696>

Revised

mance

tation

<span id="page-11-0"></span>[19] Controller Area Network (CAN) Schedulability Analysis: Refuted, Revisited and

<span id="page-11-1"></span>[20] Pushing the limits of CAN-Scheduling frames with offsets provides a major perfor-

<span id="page-11-2"></span>[21] Probabilistic response time bound for CAN messages with arbitrary deadlines <http://ieeexplore.ieee.org/xpl/abstractAuthors.jsp?arnumber=6176662>

<span id="page-11-3"></span>[22] The Esterel synchronous programming language: design, semantics, implemen-

12 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

This document represents recommended methods and practices for timing analysis and design within the AUTOSAR development process. It is intended for different kinds

• system, development and test engineers with no or little knowledge of timing

• engineers with general knowledge of timing analysis who want to enhance their

During the development of AUTOSAR based systems, a common technical approach for timing analysis is needed to fulfill the AUTOSAR main requirement RS\_Main\_00340. This document describes all major steps of timing analysis needed from the definition and validation of functional timing requirements to the verification of timing requirements on component and system level. Figure [1.1](#page-13-1) illustrates the different aspects for timing analysis. Basis for the described methods are AUTOSAR

13 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-12-0"></span>**1 Introduction**

of readers:

analysis

<span id="page-12-1"></span>**1.1 Objective**

understanding of AUTOSAR methodology

Methodology [\[1\]](#page-10-0) and AUTOSAR timing extensions [\[2\]](#page-10-1).

• further stakeholders (listed under [1.10\)](#page-22-0)

**Example Use Cases:**

• …

• Derive per hop timing requirements

based on Signals/Parameters

**Example Use Cases:** • Derive network timing

• …

<span id="page-13-1"></span>**Figure 1.1: Overview of aspects for timing analysis**

For each part, a proposed methodology is presented based using a number of typical real world use-cases. A complete overview of all use-cases is given in section [1.9](#page-22-1) on

14 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

The AUTOSAR timing analysis methodology is divided in following parts:

• Specify Timing Requirements for functional interfaces

• Remapping of an existing communication link

• Identify timing requirements • Map events to implementation

Function Architecture (Chapter 4)

Implementation of Distributed Functions (Chapter 5)

**Example Use Cases:**

ECU Implementation (Chapter 7) Network Implementation (Chapter 6)

**Example Use Cases:**

<span id="page-13-0"></span>**1.2 Overview**

• …

page [23.](#page-22-1)

• Validate Timing after SWC integration

• Decomposition of timing requirements

• Timing analysis on the network level

• Timing analysis on the ECU level

• End-to-end timing analysis for distributed functions

• Timing properties and methods for timing analysis

• Timing analysis on function level

• Optimize Timing of an ECU

• …

The increasing number of functions, complexity in E/E Architectures and the resulting requirements on ECUs and communication networks imply increasing requirements on the development process. A central part of the development process is the design of

In the development of ECUs complexity is introduced through the integration of multiple SW-Cs (constituting various functions) executed in schedulable tasks. The design and verification of the task schedules becomes difficult due to their dependencies on shared

On the network level heterogeneous network types such as CAN, LIN, FlexRay, MOST and Ethernet are used. This makes it hard to ensure robustness, especially when routing between protocols over a gateway takes place. The design of an efficient and robust network architecture and configuration is increasingly difficult. This creates the

These aspects must be addressed in the E/E development process together with additional requirements regarding quality, testability, ability to perform diagnostic services and so on. The overall goal is to achieve sufficient reliability and performance at optimum cost under the requirement of scalability over several vehicle classes. In order to enable integration of additional functions over the life-cycle of a vehicle, the extensibility

To make optimal technical decisions during the development of E/E architectures and their components it is necessary to have suitable criteria to decide how to implement a

One of the most important criteria in the development of current E/E architectures is timing. Many functions are time critical due to their safety requirements. Other functions have certain timing requirements in order to guarantee a high quality (customer) function. These functions often have certain latency and jitter constrains. For distributed functions these constraints consist of several segments of which ECU and network are the two main categories. In order to specify and analyze these timing requirements functional timing chains are important. These are described in more detail

The active steering shown in the figure [1.2](#page-15-0) demonstrates an end-to-end timing constraint with a real-world AUTOSAR Classic Platform (CP) example. The system consists of sensors, ECUs, buses and an actuator. With the vehicle dynamics model of the car and the active steering function the functional developer defined a maximum reaction time for the outlined chain: 30ms. This becomes a top level end-to-end timing

15 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

robust and extendible ECUs and network architectures.

resources such as processing cores and memory.

of an E/E architecture is also very important.

need for a systematic approach.

function.

in Chapter [3.](#page-40-0)

<span id="page-14-0"></span>**1.4 Example**

requirement for the system.

<span id="page-14-1"></span>**1.3 Motivation**

T4

**ASA**

T<sup>3</sup> required Ä angle

This timing requirement then gets decomposed, i.e. it gets sliced into smaller portions T1...T5, one portion for each component of the system. Obviously, ECUs and buses handle many different features with their own timing requirements, all competing for network and computation resources. On an ECU with tasks/interrupts and their runnables, the top level timing requirements are broken down into more fine grained timing requirements and the competition for resources is continued on a lower level.

> yaw rate sensor

> > T1

T2

raw yaw rate

**Flexray**

**ICM**

**C**

**A**

**N**

T motor control <sup>5</sup>

**CAN**

T + T+ T+ T+ T 1 2 3 4 5 **< 30ms !**

<span id="page-15-0"></span>**Figure 1.2: Set-up and end-to-end-timing requirement (red line) from an active steering**

In this example, the embedded software is developed independently from the later allocation on concrete ECUs, i.e. ICM and ASA in Figure [1.2.](#page-15-0) First the functionalities that should be covered by the system are defined and subsequently transfered into a software architecture. A possible AUTOSAR software architecture representing the

The example consist of seven AUTOSAR software components communicating via sender receiver ports. First, the system determines data about the vehicle and environment such as vehicle speed, steering angle, and environmental disturbance (such as yaw rate). This information is provided to the motion arbiter that rates the situation and deduces further activities of the vehicle actuators accordingly. Depending on the input data a deceleration command, an acceleration request, and/or an updated

The executed commands directly influence the wheel speeds and the steering angle. Thereby, the driving program (actuating variable) and the environmental disturbance, e.g. the yaw rate, is controlled. Altogether, software, hardware and environment form a feedback control system. AUTOSAR Classic Platform caters specifically to hard real-

16 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

angle sensor

electric motor

active steering example can be found in Figure [1.3.](#page-16-0)

steering direction can be sent to further components.

time systems like this one.

**project.**

Motion Brake Controller

Deceleration

Brake Forces

Arbiter

Steering Angle

Environment

Vehicle Speed

**Figure 1.3: Software architecture of the above introduced active steering project.**

When considering modern assisted-driving functions, the example above can be extended by adding a collision avoidance system which uses computer vision to recognize obstacles and directs the steering to circumvent them. Recognizing objects from camera images and planning appropriate avoidance trajectories are computationally demanding requirements which are very hard to implement using only AUTOSAR CP. This kind of application is specifically targeted by AUTOSAR Adaptive Platform (AP). This extension adds a second top level end-to-end timing requirement for the system. The collision avoidance system needs to recognize an obstacle and a clear path around it, plan an appropriate trajectory and issue required angle commands to the

<span id="page-16-1"></span>**Figure 1.4: ISO 3888-2 "elk test" schematic overview**

Based on the ISO 3888-2 evasive maneuver (Figure [1.4\)](#page-16-1) this results in a TA1-TA2-TA3- T4-T5 decomposition with the TAx components taking place in the AP domain (See Figure [1.5\)](#page-17-1). At 14m/s (roughly 50kph) TA1...TA3 will have a budget of 860ms (12m at 50kph) for object detection, trajectory planning and communication of the first required angle adjustment to the ASA. The requirement of the duration of T4+T5 is 10ms, based on maximum safe steering gradient and vehicle dynamics, in order to fulfill the lane change requirement of ISO 3888-2 within 13.5m of longitudinal movement. Note that both the CP and AP requirements share the same T4 and T5 due to both control loops

17 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Steering

Acceleration

Deceleration

Vehicle Speed Determination

Wheel Speeds

Vehicle Speed

Virtual Function Bus

<span id="page-16-0"></span>Observable Location of Event

ASA quickly enough to avoid collision.

sharing the same actuator path.

Steering Angle

Environment Detector (Yaw rate)

Environment

Steering Angle

AUTOSAR FO R24-11

Engine

Acceleration

Steering Actuator

Steering

<span id="page-17-1"></span>**Figure 1.5: Active steering project augmented by camera based obstacle avoidance**

The possible AUTOSAR software architecture representing the extended active steering example can be found in Figure [1.6.](#page-17-2) A more thorough discussion of the integration of AUTOSAR CP and AP ECUs can be found in Explanation of Adaptive Platform De-

Arbiter

Vehicle Speed

Steering

Acceleration

Deceleration

Deceleration

Brake Forces

Steering Angle

Yaw rate

C Classic Platform

A Adaptive Platform

**Figure 1.6: Software architecture of the above introduced active steering project.**

This document describes how to implement timing analysis during the development of E/E systems. Similar to [\[1\]](#page-10-0), this does not include a complete process description but rather a set of practical methods to define timing requirements and how to ensure that

18 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

C C C A C C C C

Trajectory

Motion Brake Controller

**(AUTOSAR Adaptive Platform).**

Steering Angle

Yaw rate Detector

Collision avoidance trajectory planning

Trajectory

Yaw rate

Steering Angle

Virtual Function Bus

<span id="page-17-2"></span>Observable Location of Event

sign [\[3\]](#page-10-2).

Vehicle Speed Determination

4x Wheel Speeds

Vehicle Speed

<span id="page-17-0"></span>**1.5 Scope**

AUTOSAR FO R24-11

Steering Actuator

Steering

Engine

Acceleration

<span id="page-18-2"></span>these requirements are met. As stated in [\[1\]](#page-10-0), the methodology is designed to cover the

while identifying points where they interact with other organizations.

AUTOSAR information that is relevant to their specific needs.

• Organizations: Methodology is modeled in a modular format to allow organizations to tailor it and combine the methodology within their own internal processes,

• Engineers: Methodology is scoped to allow engineers of various roles quickly find

• Tool Vendors: Methodology provides a common language to share among all AUTOSAR members and a common expectation of what capabilities tools should

• Definition of appropriate timing analysis methods including related timing properties for all stages of an AUTOSAR development process without disclosure of

• Definition of requirements for timing analysis methods enabling implementation

• Documentation of relevant experience in the area of timing analysis (Network and

• Structuring of timing tasks, timing properties and related methods with regard to

• Timing as an enabler for efficient cooperation on a functional level between OEM

• Contents of this document is complementary, and not overlapping, to the contents

• Definition of meta models to document timing attributes (e.g. AUTOSAR TIMEX)

• Definition of timing behavior for specific SW-Cs or functions in AUTOSAR.

19 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

needs of various AUTOSAR stakeholders:

support.

The following topics are addressed:

of appropriate tools.

use-cases.

and tier1.

Delimitation:

company confidential information.

ECU/software) with relevant use-cases.

of the AUTOSAR timing extensions [\[2\]](#page-10-1)

<span id="page-18-0"></span>**1.6 Acronyms and Abbreviations**

BSW Basic Software

ASA Active Steering Actuator

CAN Controller Area Network COM Communication module CPU Central Processing Unit DES Discrete Event Simulation

AUTOSAR AUTomotive Open System ARchitecture

<span id="page-18-1"></span>*Abbreviation Meaning*

<span id="page-19-2"></span>E2E End to end

ID Identifier I/O Input/Output

NW Network

ECU Electrical Control Unit

ICM Integrated Chassis Management

SPEM Software Process Engineering Meta-Model

**Table 1.1: Acronyms and Abbreviations**

two occurrences. Accuracy The accuracy is the closeness to the true value. For the

overestimation.

Execution Time The execution time is the total time that the function needs

Event Chain An event chain describes a causal order for a set of func-

Hyperperiod The hyperperiod is the least common multiple of all periods in a system.

frame).

20 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Interrupt Load The load of the CPU for servicing interrupts.

EventChain in [\[2\]](#page-10-1)) Frame Message A frame is a data package sent over a communication

producer component.

Sporadic Frame A frame that is sent on an event triggered by the application

independent from a communication schedule. The eventtriggered sending is limited by a debounce time which specifies the shortest allowed temporal distance between

worst case of a timing property it describes the maximum

A cause-effect chain represents the data-flow among communicating components, by relating read events of a consumer component to the corresponding write events of a

tionally dependent timing events. (See TimingDescription-

medium. This element describes the structure of data (OSI layer 2) sent on a channel. For example, a frame on CAN and FlexRay. A commonly used synonym is "message".

Smallest transmittable information unit on a resource (e.g.

to be assigned the resource in order to complete.

TIMEX AUTOSAR Timing Extensions [\[2\]](#page-10-1)

UML Unified Modeling Language WCET Worst case execution time WCRT Worst case response time VFB Virtual Functional Bus

LIN Local Interconnect Network

PIL Processor-In-The-Loop PDU Protocol Data Unit RE Runnable Entities RTE Runtime Environment SW-C Software Component

TD Timing Description

<span id="page-19-1"></span>*Term Synonym Definition*

Interconnect LET ref. Section [8.1.](#page-125-1)

UC Use-Case

<span id="page-19-0"></span>**1.7 Glossary of Terms**

Event-triggered

Cause-Effect Chain

Information Pack-

ages

Frame

Please note that within the context of this document the terms load and utilization are used synonymously. The term load as in the number of users waiting for a resource to become available, is not considered in this document.

Logging collects information to understand the behavior of one or multiple programs running on a real system. In contrast to Tracing, the focus is on collecting information explicitly added by a software developer on source code

Based on the requested Log Level, logging may have an timing and/or load impact on the system, which has to be

event until it is processed. E.g. The time between the transmission request of a message until its reception or the time between activation of a function and its completion.

cupy time on a CPU or on a network resource. The order of execution is decided by scheduling algorithms. Schedulable entities are for example tasks, processes and frames.

alternatives. On the one hand, it may define a restriction for the timing behavior of the system (e.g. minimum (maximum) latency bound for a certain event sequence). In this case, a timing constraint is a requirement which the system must fulfill. On the other hand, a timing constraint may define a guarantee for the timing behavior of the system. In this case, the system developer guarantees that the system has a certain behavior with respect to timing (e.g. a timing event is guaranteed to occur periodically with a certain maximum variation). Compare AUTOSAR Timing Ex-

timing related work products (e.g. timing property, timing

one single place, typically tool-based. The model can be used to describe the timing behavior or it can be used to

generate timing related configuration files.

ily correlated, informational data by software.

Examples: Error logging, Printf output, ara::log

five consecutive bits of the same polarity.

["Description of Timing Tasks"](#page-197-1)).

considered during further analysis.

frame(network) or task(ECU).

<span id="page-20-0"></span>LET Task ref. Section [8.1.](#page-125-1)

Load Utilization The load is the total share of time that a resource is used.

Logging Logging is the activity of providing arbitrary, not necessar-

Period The time period between two activation events of the same

Response Time Latency Response time is the time between the occurrence of an

Schedulable Entity A schedulable entity is defining an execution that can oc-

Stuff Bit In CAN frames, a bit of opposite polarity is inserted after

System Parameter A quantity influencing the timing behavior of the system. Timing Task A number of steps to accomplish a specific goal (see [9](#page-147-0)

Timing Constraint A timing constraint may have two different interpretation

tension [\[2\]](#page-10-1) Timing Method Technique Defines an ordered number of steps to derive particular

21 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

model) Timing Model A timing model collects all relevant timing information in

level.

evant aspect within the system (e.g. the execution time bounds for a RunnableEntity or the priority of a task). Thus, a property does not represent a constraint for the system, but a somehow gathered (e.g. measured, estimated or determined) or defined attribute of the system.

over a certain period of time by observing a real system. Tracing collects events of selected types over time and stores the information persistently in a so called "trace buffer". For proper timing measurement, the events may be stored together with a time stamp. Depending on the tracing method, the trace buffer may be on-board or offboard. Depending on the trace method, tracing may or may not have a timing impact on the system. If it has, the impact has to be considered when doing further analysis. The recording may be done by software solutions (e.g. code instrumentation), hardware assisted solutions (e.g. CPU instruction flow tracing, Ethernet sniffers) or a combination of them. The trace buffer may be analyzed and visualized offline, providing information about the in-

value a certain property can take during run-time. This is usually different from and may never be smaller than the maximum value observed in the actual system. Typically worst-case values are derived using static analyses based

<span id="page-21-1"></span>Timing Property A timing property defines the state or value of a timing rel-

Tracing Tracing is the activity of recording run-time information

Use-case Scenario Typical problem, broken down into tasks

Work Product See SPEM [\[4\]](#page-10-3).

timing for all possible operating conditions.

AUTOSAR Adaptive Platform.

<span id="page-21-0"></span>**1.8 Limitations**

Worst case The term "worst case" denotes an upper bound on any

**Table 1.2: Glossary of Terms**

One of the key features of the AUTOSAR Adaptive Platform is adaptability. Applications can be started and stopped on-the-fly. Existing applications updated or even new applications installed over-the-air. This results in the possibility of operation conditions changing rapidly and unpredictably. It is no longer possible to predict and analyze the

Currently the scope of this document is limited to analysis and design of a well-known system until its delivered. Future extensions will cover possibilities for timing analysis of systems with a high levels of uncertainty introduces by the adaptability of the

22 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

ternal behaviour of the system. Examples: ARTI, VFB Tracing, L&T

on models of the system.

In order to show the proposed usage of timing analysis methodology a number of real-

The use-cases are divided into categories using the same structure as the chapters:

• End-to-end timing analysis for distributed functions (interface between ECU and

**Section Use-case Page** [4.2](#page-55-0) [Overview of Function-level Use Cases](#page-55-0) [56](#page-55-0) [5.2](#page-63-2) [Overview of End-to-End Use Cases](#page-63-2) [64](#page-63-2) [6.2](#page-80-1) [Overview of Network Use-cases](#page-80-1) [81](#page-80-1) [7.3](#page-103-0) [Overview of ECU Use Cases](#page-103-0) [104](#page-103-0)

**Table 1.3: List of all use-cases in this document**

This section introduces roles that can benefit from knowledge about the methods pre-

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Ele-

*Description* Integrates the complete software on an ECU, which includes generating nec-

*Benefit* Receives information about how to define standardized timing requirements

**Table 1.4: ECU Integrator**

*Package* Not in the AUTOSAR methodology yet. A part of AUTOSAR System Engineer

*Benefit* Receives information about how to evaluate the timing quality of the E/E archi-

23 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

(related to the function) and how to verify them.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

*Relation Type Related Element Mul. Note*

essary code and completing the configuration of all software components and

tecture under timing requirements (resources and timing budgets, high level).

sented in this document and will be used in the Timing Analysis Methodology.

<span id="page-22-5"></span><span id="page-22-1"></span>**1.9 Use Cases**

world use-cases are included in the document.

network level) (chapter [5\)](#page-63-0)

<span id="page-22-0"></span>**1.10 Methodology Roles**

<span id="page-22-3"></span>*Role* **ECU Integrator**

<span id="page-22-2"></span>*Role* **E/E Architect**

Role. *Brief Description* Defines E/E topology. *Description* Defines E/E topology.

ments::Roles

*Brief Description* Integrates the complete software on an ECU.

basic software modules.

• Timing analysis on the function level (chapter [4\)](#page-51-0)

• Timing analysis on the network level (chapter [6\)](#page-79-0)

<span id="page-22-4"></span>• Timing analysis on the ECU level (chapter [7\)](#page-101-0)

Performs TBC 1 n.A.

*Brief Description* Defines (high level) timing requirements for the function. *Description* Defines (high level) timing requirements for the function.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

ment, Routing Matrix, content -> data

ment, Routing Matrix, content -> data

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

<span id="page-23-0"></span>*Role* **Function Architect**

<span id="page-23-1"></span>*Role* **Function Engineer**

*Package* Not in the AUTOSAR methodology yet.

System Engineer Role. *Brief Description* Defines and decomposes timing requirements.

into a vehicle.

*Package* Not in the AUTOSAR methodology yet.

cases chapter 4).

*Package* Not in the AUTOSAR methodology yet.

<span id="page-23-2"></span>*Role* **Network Data Engineer**

<span id="page-23-3"></span>*Role* **Software Architect**

**Table 1.5: E/E Architect**

*Benefit* Receives information about how to define standarized timing requirements

**Table 1.6: Function Architect**

*Package* Not in the AUTOSAR methodology yet. Must be adapted from AUTOSAR

*Description* Defines timing requirements at system level, decomposition of E2E timing re-

**Table 1.7: Function Engineer**

*Brief Description* Defines communication matrix, Frames, PDUs, Triggerings, Network Manage-

*Description* Defines communication matrix, Frames, PDUs, Triggerings, Network Manage-

*Benefit* Receives information about the mapping of the function architecture to the

**Table 1.8: Network Data Engineer**

*Brief Description* Refines timing requirements to SW implementation level, decomposition of

*Description* Refines timing requirements to SW implementation level, decomposition of

24 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

timing requirements down to the implementation

timing requirements down to the implementation

resp. content of the transferred data, makes partition. *Benefit* Receives information on how to define, refine and decompose timing require-

quirements into local timing requirements and function can be implemented,

ment related to the function, E2E etc. under condition of a correct implementation and test, can reason about the implications of integrating a subsystem

communication matrix on networks under timing and resource aspects (Use

(related to the function) and how to verify them.

*Benefit* Learns how to consider timing and use time budgeting on SW-Cs when map-

**Table 1.9: Software Architect**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Ele-

*Description* Develops the SW-C internal behavior, which means the code executing the

*Benefit* Gets in contact what the requirements given for developing the SW-C inter-

**Table 1.10: Software Component Developer**

*Benefit* Receives information how to carry out timing analysis and verification on the system, Information about methods and properties.

**Table 1.11: Test Engineer**

*Description* Creates timing model, performs timing analysis, proves the timing results against the timing constraints, resp. tools, models. *Benefit* Receives information on how to model a system and how to carry out timing

**Table 1.12: Timing Engineer**

25 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

analysis and verification on the model (using different methods).

edge he can enhance the requirement set and consult other roles.

function of a SW-C. He respects the interfaces to other SW-Cs and knows about functional and timing requirements for the function he engineers.

nal behavior are used for. With this knowledge he can develop the code more verification-friendly and identify requirement conflicts. Using his system knowl-

ping runnables to tasks.

<span id="page-24-2"></span>*Role* **Software Component Developer**

ments::Roles

<span id="page-24-1"></span>*Role* **Test Engineer**

<span id="page-24-0"></span>*Role* **Timing Engineer**

*Brief Description* Developer of the software component code.

*Package* Not in the AUTOSAR methodology yet.

*Package* Not in the AUTOSAR methodology yet. *Brief Description* Performes timing analysis and verification.

*Brief Description* Performs measurements and timing related tests. *Description* Performs measurements and timing related tests.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

<span id="page-25-0"></span>**1.11 Document Structure and Chapter Overview**

performance constraints typical for the corresponding use-case.

introduces the relevant elements and concepts.

for [E/E Architects](#page-22-2) and [Function Architects](#page-23-0).

and [Function Engineers](#page-23-1).

section [1.9.](#page-22-1)

This section contains an overview of the document and the chapter contents. Figure [1.1](#page-13-1) on page [14](#page-13-1) illustrates the different aspects for timing analysis and indicates the chapters in which these will be addressed. In order to show relevance in real world systems, each aspect is described based on one or more typical use-cases, which are linked to [Methodology Roles](#page-22-0) in Chapter [1.10.](#page-22-0) These use-cases are split into smaller timing tasks. For each of these tasks the necessary timing properties and the corresponding timing methods are presented. These are used to validate the timing and

Chapter [1](#page-12-0) ["Introduction"](#page-12-0) contains the objective, motivation, scope of the document abbreviations and glossary of terms. Additionally, a list of the use-cases is contained in

Chapter [2](#page-27-1) ["Basic Concepts of Timing"](#page-27-1) gives a general overview of timing analyses and

Chapter [3](#page-40-0) ["Timing Requirements on Design Levels"](#page-40-0) contains a short introduction about the challenge of breaking down functional timing requirements from an abstract user's view to the implementation view of AUTOSAR timing extensions. The problem definition, different approaches and concepts for methodological solutions are introduced.

Chapter [4](#page-51-0) ["Timing on Functional Level"](#page-51-0) describes timing-related use-cases for system function analysis and design on functional level. Some use-cases are covering the high-level timing in an early stage of the development while others are dealing with the transition from the functional level to the implementation level. This chapter is intended

Chapter [5](#page-63-0) ["End-to-End Timing for Distributed Functions"](#page-63-0) introduces the techniques and methodology to reason about the end-to-end timing of distributed functions. They can consist of a locally executed function that uses data from distributed sources (e.g. sensor data) or the computation itself can be distributed. Typical constraints are latency, period and data age. This chapter is intended for [E/E Architects](#page-22-2), [Function Architects](#page-23-0)

Chapter [6](#page-79-0) ["Timing for Networks"](#page-79-0) contains use-cases for applying timing analysis at network level, covering scenarios such as extension of an existing network, design of a new network or redesign/reconfiguration of existing network architectures. This chapter

Chapter [7](#page-101-0) ["Timing for SW-Integration on ECU Level"](#page-101-0) contains use-cases for applying timing analysis at ECU level. The chapter covers several use-cases with different levels of abstraction covering the complete development workflow of an ECU ranging from creating a timing model of the entire ECU up to timing optimization. For every usecase the corresponding methods and timing properties are linked. This chapter is

26 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

is addressed mainly to [Network Data Engineers](#page-23-2) and [ECU Integrators](#page-22-3).

addressed mainly to [Software Architects](#page-23-3) and [ECU Integrators](#page-22-3).

Chapter [9](#page-147-0) ["Properties and Methods for Timing Analysis"](#page-147-0) covers the timing tasks, timing properties and the methods derived from the use-cases. Every single method is presented in detail including its classification, description, relation to use-cases, requirements, timing properties, inputs, boundary conditions and its implementation. Some of the methods deliver timing properties as output which can be evaluated by means of timing constraints to check the fulfillment of the timing requirement. Every single timing property is characterized by its classification, description, relation to use-cases, requirements, timing methods, format, (valid) range and implementation. The methods can be grouped in three main groups: simulation, analytical calculation and measurement; whereas the properties can be separated in two main groups: latency-like and bandwidth-like. An overview of the relation between the single methods and the single timing properties respectively is given, but also the interaction between the two is

In chapter [10](#page-197-0) ["Artifacts for Timing Analysis"](#page-197-0) the artifacts (e.g. timing tasks, work products) from the use-cases are collected. Additionally common elements for a timing

27 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

model and timing-related work products are described.

outlined.

<span id="page-27-1"></span>**2 Basic Concepts of Timing**

<span id="page-27-2"></span>**2.1.1 Timing Abstraction Levels**

transformation.

sponding to different levels of abstraction of platforms:

platform (AUTOSAR or non AUTOSAR platforms).

a non AUTOSAR concrete platform (e.g. COVESA).

<span id="page-27-3"></span>**2.1.2 Chaining Decompositions and Transformations**

position. These are used in the following context and definitions.

<span id="page-27-0"></span>**2.1 Timing Requirements and Abstraction Levels**

timing requirements decomposition throughout these abstraction levels.

Timing properties described in the previous section have to be taken into account all along the specification and design process. In the specification phase, these timing properties are expressed as timing requirements on the system functions and decomposed during the system specification and design phases. In order to achieve this decomposition, it is better to follow some methodological principles. The following chapters of this document will present in more details these principles through the description of use cases. This section gives the definitions of the main timing abstraction levels considered in this document. It also gives some preliminary rules for applying

In this document, we will consider the following main timing abstraction levels corre-

phases. It consists in an abstract architecture of the system functions.

• **Functional Level** This abstraction level is out of AUTOSAR modeling scope but is of primary importance to capture timing requirements from the early specification

• **Abstract Platform Level** This abstraction level is in the AUTOSAR modeling scope. It consists of a description of an architecture of abstract components. These components are platform agnostic and can be mapped to any concrete

• **Concrete Platform Level** This abstraction level corresponds, in the scope of AUTOSAR, to Classic Platform or Adaptive Platform, and can also correspond to

Timing requirements decomposition has to be coherent between these levels of abstraction. A minimal set of guidelines shall be followed to ensure this coherence. Among these guidelines, it is important to distinguish concepts of decomposition and

In this document, we will consider two kinds of transitions: transformation and decom-

28 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• **Decomposition** A decomposition consists in splitting a component or a timing requirement (more generally an artifact) at a given level of abstraction (either

at functional-level, or abstract platform level or at a concrete platform level). A

• **Transformation** A transformation is a mapping. It is based on a set of rules describing how one (or many) source concepts are transformed into one (or many) target concepts. In this document we consider that transformations are used between different levels of abstraction (e.g. a transformation from functional level to abstract platform level, or a transformation from an abstract platform level to a concrete platform level). Once the mapping rules are defined, a transformation

In order to simplify the transition between levels of abstraction and ensure a coherent

• The transition between different levels of abstraction are done with a transformation and this transformation shall implement a one-to-one mapping (one-to-many

• A consequence of the previous guideline, is that a decomposition is done at a given level of abstraction (decompositions during the transition between levels of

These guidelines are illustrated on the following example, which shows a chain of decompositions and transformations from a functional-level description down to a

Sensor Processing Actuator

Sensor PreProcessingA Actuator SensorPreProces sing MainProcessing PostProcessing Decomposition

Sensor SensorProcessor DataProcessor MainProcessor PostProcessor Action T T T T T T

T T

<span id="page-28-0"></span>**Figure 2.1: Timing Requirements Abstraction Levels and Decompositions**

29 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

AP

X X X X X X

PostProcessor

AA

A Atomic SWC

AA

X

C SWC Composition Adaptive Application

Abstract Component

Legend T Transformation

decomposition is a result of a design or organizational decision.

can be automated, e.g. by creation of elements on lower layer.

or many-to-one concepts mapping shall be avoided).

abstraction shall be avoided).

Platform

Plaltforms Concrete

CP

Abstract Functional

AUTOSAR classic and adaptive platforms description.

SensorProcessor

Decomposition Filter Adjustment

A A

C

timing requirements decomposition the following guidelines are recommended:

<span id="page-29-2"></span><span id="page-29-0"></span>**2.2 Basic Concepts of Real Time Architectures**

properties allow fulfilling local and global timing requirements.

erties will depend on:

entities);

important:

ing a device to a network);

resources access protocol).

and refinement of timing requirements.

An E/E architecture is the result of early design decisions that are necessary before a group of stakeholders can collaboratively build a system. An architecture defines the constituents (such as components, subsystems, ECUs, functions, compilation units ...) and the relevant relations (such as "calls", "sends data to", "synchronizes with", "uses", "depends on" ...) among them. In addition to the above-mentioned structural aspects, a real-time architecture shall provide means to fulfill timing requirements. Like for the system's constituents, real-time architecting consists of decomposing timing requirements and identifying relationships (such as refinement and traceability) among them. In fact, the timing requirements decomposition is a consequence of the structural decomposition where timing requirements are in part inherited by the decomposed units. However, while structural decomposition could be driven by functional concerns, input/output data flows, and/or provided/required services, timing decomposition is a more complex task to achieve. Correct timing requirement decomposition must be locally and globally feasible. Locally each subcomponent's timing properties must fulfill the assigned timing requirements. The design of a real-time software architecture consists of finding a functional decomposition and a platform configuration whose timing

Timing properties are highly dependent on the underlying software and hardware platform resources. Moreover, access to shared platform resources by the decomposed units introduces some overhead (like blocking times or interferences ...). Timing prop-

• The chosen *placement* (e.g. allocation of function blocks onto a device, connect-

• The chosen *partitioning* (e.g. assigment (split/group) of entities to schedulable

• The chosen *scheduling* (e.g. priority assignment of schedulable entities or shared

In order to assess these architectural choices with regard to timing requirements, timing analysis is necessary. Analysis methods and associated timing properties used for such an assessment can depend on the kind of real-time architecture under consideration (e.g. time-triggered or event-triggered architecture). Chapter [9](#page-147-0) details this aspect. Timing analysis can be introduced at the system level as a prediction instrument for the refinement of system functions toward their implementation [\[5\]](#page-10-4). Although timing analysis in early development phases requires to make assumptions about the resources of the implementation platform, it constitutes a sound guideline for the decomposition

From the application point of view the following two timing properties are particularly

30 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-29-1"></span>**2.2.1 Real Time Architecture Definition**

<span id="page-30-1"></span>• *Execution and transmission times*;

sification of these notions is provided in Chapter [9.](#page-147-0)

<span id="page-30-0"></span>**2.2.2 Execution and Transmission Times**

First introduction of these terms is given below. A more detailed description and clas-

The execution time of a schedulable entity is the duration taken by the schedulable entity to complete its execution on a computing resource (e.g. ECU). When referring to execution time we mean the net execution time. It only includes the duration a schedulable entity is actually executed on the computing resource. Not included is the time where it may be suspended or preempted due to other schedulable entities sharing the same computing resource, the setup time required to prepare the computing resource

Similarly, the transmission time of a signal/message/frame on a communication resource (e.g. bus, network) is the duration taken by the signal/message/frame to transit from its source to its destination without any consideration of other signals/mes-

An execution/transmission time is a quantitative property that can be described with

• A *statistical qualifier* (worst, best, mean/average) representing the bounds of execution/transmission time. This bound could be the upper bound which corresponds to the worst-case execution/transmission time (WCET/WCTT), the lower bound corresponding to the best-case execution/transmission time (BCET/BCTT), or the average-case execution/transmission time (ACET/ACTT) which could be useful for performance analysis. Among these three qualifiers, the WCET is the most commonly used for timing properties verification/validation

• A *method* (estimation (e.g. simulation), measurement, calculation (static analysis)) denoting the way an execution/transmission time is obtained. The precision of an execution time is highly dependent on its source. For instance, input data used for measurements triggers specific branches of the function/program which impacts the measured execution time value. For that reason, measurements can only provide average execution time or a distribution of execution times. To obtain execution time upper bound, static analysis techniques are employed (abstract

• An *Accuracy* (see ). The accuracy of the evaluated WCET/WCTT depends on many factors among which the level of details of the software (instruction level) as well as the level of details of the execution/communication resource (like cache mechanisms). This latter could provide elements of unpredictability like branch prediction mechanisms that could affect the WCET analysis by making it more

31 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

on the start or when resuming the execution of a schedulable entity.

sages/frames transiting on the same communication resource.

• *Response times*.

the following characteristics:

of real-time systems.

interpretation, model checking ...).

<span id="page-31-2"></span>complex to achieve and too pessimistic. In order to avoid overdesigning execution platforms, and in order to allow accurate response time analysis (see the following subsection) WCET/WCTT analysis should provide safe but accurate

Sometimes, a WCET/WCTT can be a requirement to satisfy, especially at the very low levels of abstraction once the ECUs, network and deployment are fixed. However, in the very upper levels of abstraction, timing requirements usually refer to end-to-end

The response time of a schedulable entity is the time duration taken by the schedulable entity to complete its execution. Unlike for execution time, the response time takes into account other schedulable entities that are sharing the same execution/ communication resource. Hence, the response time of a schedulable entity comprises its execution time and additional terms induced by the concurrent access to shared

An end-to-end response time is a response time in which several schedulable entities are involved. These schedulable entities form a chain. First schedulable entity of the chain is called the *source* schedulable entity and the last one is called the *sink* schedulable entity. The end-to-end response time is the elapsed time until the sink

Like an execution time, a response time is a quantitative property that can be described

• A *statistical qualifier* (worst, best and mean/average). The worst-case response time (WCRT) is the upper bound usually computed by timing analyses to assess timing requirements fulfillment. A more detailed definition of statistical qualifier is

• A *method* (estimation, measurement, calculation (static analysis)) denoting the way a response time is obtained. Methods for response time determination are

• An *Accuracy* (see ). The accuracy of a WCRT is highly dependent on the accuracy of the Worst Case Executions Times of the executable entities that are

The functional behavior of a real-time system can not only be affected by its end-to-end timing behavior but also by its internal data flow. A **cause-effect chain** represents the data flow among communicating components, by relating read events of a consumer

32 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

response time bounds defined in the following subsection.

resources (blocking times, jitters...). See Chapter [9](#page-147-0) for more details.

schedulable entity of the chain terminates its execution.

<span id="page-31-1"></span>**2.3 Relation between Timing and Data Flow**

with the following characteristics:

given in Chapter [9.](#page-147-0)

given in Chapter [9.](#page-147-0)

involved in the chain.

WCETs/WCTTs.

<span id="page-31-0"></span>**2.2.3 Response Time**

component to the corresponding write events of a producer component. Depending on the abstraction level, a component might be a functional block, a software component,

It is important to mention that the specific data flow is observed on job-level. Take Figure [2.2](#page-32-0) as an example. It shows a cause-effect chain of three periodic real-time tasks (schedulable entities). The different execution instances of schedulable entities are called **jobs**. With implicit communication, each job reads its input at the beginning of its execution, executes on that data, and writes (publishes) the results after completion. This behavior varies for every job, because the physical execution times of schedulable entities are affected by a multitude of influences. Typical reasons are: input data, execution cycle, hardware platform, and scheduling design. Each dependency on the job level is covered in the cause-effect chain (it can be represented as an "instance" of a cause-effect chain). In the given example in Figure [2.2,](#page-32-0) every third job of the 5ms task within each 20ms hyperperiod may read from different producer jobs, depending on the response time of the prior jobs in the cause-effect chain. As a result, the data

General remark: An **event chain** (TimingDescriptionEventChain in [\[2\]](#page-10-1)) in AUTOSAR is used to *specify* the causal relationship between two timing events. An example would be "Event *BrakeAcutated* occurs if, and only if, event *BrakePedalPressed* occurred before" This is not done on job-level but allows to constrain the relation, e.g., with a

<span id="page-32-0"></span>hyperperiod hyperperiod hyperperiod

**Figure 2.2: Missing data-flow determinism due to execution time variations[\[6\]](#page-10-5)**

How specific the data flow needs to be described depends on the function that shall be implemented. While for some functions it is sufficient to know, that a sensor value will be processed within a given deadline, more complex functions incorporate fork and join points, where different input data shall be combined. An example is given in Figure [2.3.](#page-33-0) It shows a coarse-grained functional model of a perception and object detection pipeline. Different types of sensors are triggered periodically, while some of the processing is done in a pipelining fashion. The images of a front and a rear camera are combined by an image stitching to generate a 360-degree image. The Lidar data can be classified in ground points (static objects such as the road, trees or buildings) and non-ground points (moving objects such as vehicles, pedestrians, ...). The non-ground points allow to define regions of interest (ROIs), where the image based classification can provide additional information about the type of objects. Those

33 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

moving objects are then tracked in the model of the environment.

or a schedulable entity.

flow is not deterministic.

latency constraint.

**Hyperperiod**

**β10ms**

 **Task 1 10ms Task 2 20ms**

**Core 0**

**Core 1**

**β20ms**

**β5ms**

**Task 3 5ms**

Perception Fusion

class information

detected objects

<span id="page-33-0"></span>Radar

**cessing pipelines**

because:

covered in the model.

dispersion accumulates the non-determinism.

Lidar 3D

Image Stitching

Camera Filter

Camera Filter

Radar Object Detection

Lidar

Perception

2D Classifier

Classifier moving objects

ROI

**Figure 2.3: Dependent cause-effect chains including data fusion after event-driven pro-**

The question is how the data flow within this model can be specified. One approach might be to specify time budgets as upper latency bounds for each processing pipeline. This does not guarantee a deterministic data flow here, since jitter propagates independently in each pipeline path. As a result, the relative data age of the different inputs that shall be combined varies. This *data-age dispersion* becomes problematic e.g., when one path observes a worst-case latency while the other one observes a bestcase latency. Consequently, the lower and upper bound for the relative data age can be calculated by comparing the best- and worst-case latency of the two cause-effect chains. Although such a behavior may be sufficient for some functions, it is problematic

1. The latency of the individual cause-effect chains likely exceeds the sampling period at the beginning of the chains. As a result, a large data-age dispersion means

2. The data-age dispersion is the result of the different cause-effect chain latencies, which are a result of implementation and run-time jitter and cannot be determined a priori. Such a specification would be beneficial for use-cases where the requirement "both inputs of a functional block have the same data age resp. are originated in the same input sample" should be expressed. Especially when dealing with a larger number of cause-effect chains, this becomes unintuitive since the dispersion depends not only on the longest latency but also on the shortest one.

3. The behavior of each cause-effect chain is implementation dependent and may change with every modification. Especially correlations between the latencies of cause-effect chains are the result of a specific implementation and can not be

As soon as the cause-effect chains comprise loops, like the tracking of moving objects, the problem is amplified. Combining an output data sample, which originates in an uncertain data-age dispersion, again with new input data of uncertain data-age

There are different options how such a model can be further constrained to reduce the non-determinism. The first important aspect is to define communication semantics and execution order constraints. For the model in Figure [2.3,](#page-33-0) one might ask the questions:

34 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

that the join point combines samples from different sampling times.

Object list

Ground points

Non-Ground points

Rear Camera

Front Camera

30Hz

30Hz

10Hz

10Hz

AUTOSAR FO R24-11

Moving Object Tracking

1. What is the **communication semantic** of an edge between two components?

(a) **FIFO semantics**: Buffering, optionally with maximum queue size (non-

(b) **Register semantics**: Only the most recent data sample is available and can

(c) **other semantics** such as destructive-write/destructive-read or last-in-first-

(b) **Event-based** and on what kind of event? A particular trigger input, or when all input data is available, or when at least one input is available, or a combi-

(a) Is it forced to produce an output at all, or may it internally decide if an output

(b) If camera frames are available with 30Hz and a new ROI arrives with 10Hz, does it produce an output for every ROI or for every camera frame?

Depending on how those questions are answered, it is possible to enforce a *deterministic data flow*. As a result of determinism, confidence in the functional behavior can be increased and costs for testing and validation decreased. There are different approaches available how to specify a deterministic data flow, either directly by using data flow graphs (e.g., synchronous data flow graphs (SDFs), which have their specific semantics), or indirectly by using time programming paradigms that combine a timing specification with specific communication semantics. One example, the Logical

Response times are statistical qualifiers in the sense of Section [2.2.3,](#page-31-0) meaning that the time that a schedulable entity takes for completion may jitter. Consequently, the times when schedulable entities read and write data may also jitter. A cause-effect chain is a chain in which the outcome of one entity influences the behavior of the next entity in the chain. The motivation of a *logical timing abstraction* is the observation that the relevant behavior of real-time programs is determined by the data flow within a causeeffect chain. For this data flow, it is only important when inputs are read and outputs

35 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Execution Time (LET) paradigm, is described in the following Section [2.3.1.](#page-34-0)

<span id="page-34-0"></span>**2.3.1 Logical Execution Time and data-flow determinism**

are written, and not when programs complete code execution.

3. What is the **input-output relation** of a component? Take as an example the 2D

be read multiple times (destructive write, non-destructive read)?

out (stack)? What is applicable depends on the intended function.

Does it mean:

classifier:

is needed?

destructive write, destructive read)?

(a) **Time-based** with a given period and offset?

2. When is a component **activated**:

nation of inputs, or...?

The concept of a cause-effect chain allows specifying a unique data flow between the entities of a chain. Such a unique data flow is called a deterministic data flow and the related property is data-flow determinism. Data-flow determinism guarantees that the behavior of a chain is preserved under any platform execution. Data-flow determinism is an important basic concept of real-time architectures, because it increases design

While data-flow determinism is an established concept in event-driven chains, where an output triggers the execution of the next entity in a chain, data flow is generally not preserved in cause-effect chains where the entities are triggered periodically (time

One way to guarantee data-flow determinism is to specify the timing of read and write operations of an entity in a chain. This principle is the basis of the Logical Execution Time (LET) paradigm. Despite its name, LET can be applied to both computation and communication . Unlike the response time described in the previous section [2.2.3,](#page-31-0) with LET the response time and data flow is fixed and independent of the actual scheduling behavior. This allows simpler specification and implementation of deterministic end-to-

Figure [2.2](#page-32-0) already shows an example of the missing data-flow determinism when response times are considered as a baseline to define the availability of outputs. As a consequence, the latency of a cause-effect chain which includes these schedulable entities, can not be composed as a simple addition of timing budgets, nor can the timing requirements for this behavior be simply decomposed from high level requirements (see Section [3.1\)](#page-40-1). Modifications in such designs likely affects the data flow and a reuse of existing components requires significant analysis/testing effort. Such situations

In contrast, LET provides a *timing abstraction of the physical execution* of a real-time program. This is accomplished by specifying explicit points in time when input data is read (release point) and output data is published/written (termination point). The *constant time* interval in-between is referred to as the LET. When the actual physical execution terminates, the outputs are not made immediately available but are published at the end of the LET (e.g. with means of buffering). Reading inputs and publishing outputs takes place at the LET events in logically zero time. Figure [2.4](#page-35-0) shows this

relation between the physical execution and a logical timing abstraction in detail.

Activate Start Terminate

<span id="page-35-0"></span>Execution Suspended

Logical Execution Time

**Figure 2.4: Logical Execution Time Abstraction**

36 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Release Terminate

Period

Reading/Writing Data Filling/Flushing Buffer

predictability, robustness, and portability.

end behavior of cause-effect chains.

typically occur in multi-core designs.

Offset

Logical

Physical

based activation).

hyperperiod hyperperiod hyperperiod

<span id="page-36-1"></span>**Figure 2.5: Deterministic data flow with LET [\[6\]](#page-10-5)**

As a consequence, LET enforces a deterministic input/output timing with a constant response time and zero jitter. Figure [2.5](#page-36-1) provides an example of the data flow when LET is applied to the cause effect chain from Figure [2.2.](#page-32-0) The new data flow depends only on the LET events and is not affected by the physical execution timing. In Figure [2.5,](#page-36-1) the duration of tasks' LET intervals is assigned equal to their periods. However, LET does not imply such a constraint and tighter LETs (LET < period) as well as offsets can be used to reduce the end-to-end latency. On the other hand, overdimensioning of the duration of an LET interval can be used as a design instrument to improve dataflow robustness, in case that future system modifications affect the WCRT negatively (reducing the margin between WCRT and LET interval length). Of course this is a

Even though not explicitly discussed nor even mentioned in the original LET literature [\[7\]](#page-10-6) [\[8\]](#page-10-7), there is a conceptual bound of LET ≤ period. Beyond that bound, overlapping execution is possible and some of the fundamental assumptions of the classical LET including data-flow determinism do not hold any more. This validity bound is essential, because of two aspects. First, the specification of LET intervals (by means of AUTOSAR Timing Extensions for the classic platform) does not enforce such a bound and it is crucial because in practical AUTOSAR applications, LET > period is an important use case. As an example, the runnables that are involved in a cause-effect chain may be deployed to different ECUs, extending the problem of deterministic data flow to distributed systems with significant communication delays. Second, the concept of a logical timing abstraction can also be beneficially used as a specification technique in early stages of the design. On the functional level for example, this may cover the composition and decomposition of LET intervals that are used to specify the data flow among multiple functional blocks. Again, it is likely that a end-to-end latency of a composition of functional blocks exceeds the triggering period. To close that gap,

trade-off with the total end-to-end latency of the cause-effect chain.

<span id="page-36-0"></span>**2.4 Languages for Timing Requirements Specification**

The AUTOSAR methodology is based on the AUTOSAR language and its timing extensions. AUTOSAR is the language for the software implementation levels but not applicable at the functional levels (analysis and design). Therefore, in order to ensure a complete model-based approach for timing requirements decomposition, a complementary modeling language for functional levels has to be used. EAST-ADL2 [\[9\]](#page-10-8) and its timing extension TADL2 [\[10\]](#page-10-9) allow functional levels specification with precise timing

37 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

an extension of the LET semantics is required.

**λ10ms**

 **Task 1 10ms Task 2 20ms**

**Core 0**

**Core 1**

**λ20ms**

**λ5ms**

**Hyperperiod**

**Task 3 5ms**

models. Moreover, TADL2 and AUTOSAR Timing extensions are sharing the same base concepts which may facilitate the translation of timing requirements from the functional level to the AUTOSAR level (where timing requirements are expressed with

Therefore, EAST-ADL / TADL is briefly presented as an example of modeling language for the support of the functional levels of a methodology for timing requirements de-

EAST-ADL is an Architecture Description Language (ADL) for automotive embedded systems, developed in several European research projects. It is designed to complement AUTOSAR with descriptions at higher level of abstractions. Aspects covered by EAST-ADL include vehicle features, functions, requirements, variability, software com-

TADL2 (Timing Augmented Description Language) language concepts can be used in specific steps of the GMP (Generic Methodology Pattern, see section [3.3.2\)](#page-49-0) methodology to describe timing information. TADL2 allows the specification of timing constraints

TADL2 base concepts are quite equivalent to those of AUTOSAR TIMEX presented in

According to [\[2\]](#page-10-1), the primary purpose of the timing extensions is to support constructing embedded real-time systems that satisfy given timing requirements and to perform

38 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

timing analysis/validations of those systems once they have been built.

TIMEX).

composition.

<span id="page-37-0"></span>**2.4.1 EAST-ADL / TADL**

• End-to-end Latency

• Sampling Rates

• Response Time

• Repetition pattern

• Synchronization

the following section.

• Communication Delay

<span id="page-37-1"></span>**2.4.2 Basic concepts of AUTOSAR TIMEX**

• Time Budget

• Slack

• ...

ponents, hardware components and communication.

that may express the following timing properties/requirements:

• Execution Time (Worst-case, Best-case, Simulated, Measured)

The AUTOSAR Timing Extensions provide a timing model as specification basis for a contract based development process, in which the development is carried out by different organizations in different locations and time frames. The constraints entered in the early phase of the project (when corresponding solutions are not developed yet) shall be seen as extra-functional requirements agreed upon by the development

This way the timing specification supports a top-down design methodology. However, due to the fact that a pure top-down design is not feasible in most of the cases (e.g. because of legacy code), the timing specification allows the bottom-up design method-

The resulting overall specification (AUTOSAR Model and Timing Extensions) shall enable the analysis of a system's timing behavior and the validation of the analysis results against timing constraints. Thus, timing properties required for the analysis must be contained in the timing augmented system model (such as the priority of a task, the activation behavior of an interrupt, the sender timing of a PDU and frame etc.). Such timing properties can be found all across AUTOSAR. For example the System Template provides means to configure and specify the timing behavior of the communication stack. Furthermore the execution time of executable entities can be specified. In addition, the overall specification must provide means to describe timing constraints. A timing constraint defines a restriction for the timing behavior of the system (e.g. bound-

Timing constraints are added to the system model using the AUTOSAR Timing Extensions. Constraints, together with the result of timing analysis, are considered during the validation of a system's timing behavior, when a nominal/actual value comparison

The AUTOSAR Timing Extensions provide some basic means to describe and specify timing information: timing descriptions, expressed by events and event chains, and timing constraints that are imposed on these events and event chains. Both means, timing descriptions and timing constraints, are organized in timing views for specific purposes. By and large, the Timing Extensions serve two different purposes. The first is to provide timing requirements that guide the construction of systems which eventually will satisfy those timing requirements. The second purpose is to provide sufficient timing information to analyze and validate the temporal behavior of a system.

The remainder of this section describes the main concepts defined in the AUTOSAR

The following part decribes the different TIMEX Work Products to provide a general overview on them. Further, much more detailed descriptions are given in [\[2\]](#page-10-1) Chapter 2

39 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

ing the maximum latency from sensor sampling to actuator access).

partners.

ology as well.

is performed.

Timing Extensions.

**2.4.2.1 TIMEX Work Products**

(Timing Extensions Overview)

**Events**. The notion of Event is used to describe that specific observable events occur in a system and also at which locations in this system the occurrences are observed. These are related to predefined Event types and are used to specify different actions (eg. Read/Write data to ports, Send/Receive data via network, Start/Terminate exe-

**Event Chains** specify a causal relationship between two Events. For example Event B

**Timing Constraints imposed on Events.** Event Triggering Constraint imposes a constraint on the occurrences of an Event in a temporal space (periodic, sporadic, specific

**Timing Constraints imposed on Event Chains.** Event Triggering Constraints are used to specify a reaction or age, e.g the maximum distance of two following events. Latency and synchronization timing constraints specify that a stimuli or response event must occur within a given time interval (tolerance) to be said to occur simultaneous and

**Additional Timing Constraints.** AUTOSAR Timing Extensions provide Timing Constraints which are imposed on Executable Entities, namely the Execution Order Con-

40 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

cutables ...).

pattern).

synchronous respectively.

straint and Execution Time Constraint.

occurs if and only if Event A occurred before.

<span id="page-40-2"></span><span id="page-40-0"></span>**3 Timing Requirements on Design Levels**

<span id="page-40-1"></span>**3.1 Timing Requirements Decomposition Problem**

the decomposition of timing requirements.

system integration can be read in bottom up order.

level.

The decomposition of timing requirements is a primary concern for the design and analysis of a real-time system. At the beginning of the system design process, timing requirements are expressed at the level of the customer functionality identified in the specification. The development of the customer functionality requires its decomposition into small and manageable components. This decomposition activity called architecting implies also a decomposition of timing requirements attached to the decomposed functionality. This chapter gives an overview of the proposed approach for

Mastering timing requirements is one key success factor for the development and integration of state of the art automotive E/E-systems. Timing requirements should be monitored continuously during the complex development process of a vehicle, and further shall be reused and communicated for the re-use of functions or components to other vehicle projects: timing requirements have to be described systematically and carefully. The required level of detail can vary from timing constraints for high level customer related features at the vehicle level, over timing requirements for the control of a power amplifier for a particular actuator, to ECU-internal timing for data synchronicity of software functions on a multi-core microcontroller at the operational

As illustrated in Figure [3.1,](#page-41-0) the development process follows the well-known Vmodel, which describes a systematic and staggered top-down approach from system specifications to system integration. On the left branch process steps of specification are described, implementing decomposition from an entire E/E-system to single components. The base of the V describes implementation and associated test procedures. Following the right branch of the V testing and integration procedures up to vehicle

41 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-41-1"></span><span id="page-41-0"></span>**Figure 3.1: Application of timing analysis in a development process according to the**

According to these basic steps of an automotive OEM development process, requirements shall be traceable in any process step. This means that timing requirements shall be identifiable and traceable from a requirements specification via a supplier's performance specification to a test and integration documentation (protocols). As far as E/E-processes are concerned this means that timing requirements shall resist the process transformation between two companies like OEM an tier1-supplier and further down to tier2 and 3 suppliers. This can only be achieved by using a standardized system of description and methodology, referencing the model artifacts that are

The AUTOSAR Timing Extensions (TIMEX) [\[2\]](#page-10-1) based on the AUTOSAR System Template, represents the standardized format for exchange of a system description within an AUTOSAR compliant software development process. In addition TIMEX is an optional component which does not imply changes in the AUTOSAR System Template. The concept of the observable event, which occurs or can be observed in a referenced modeling artifact e.g. a RTE-port, allows specifying observation points and sequences of events in causal order (event chains) with additional timing constraints on them. The TIMEX concept is assumed to meet all use-cases of describing temporal

Unfortunately the OEM development process does not start with AUTOSAR. AUTOSAR only represents an implementation view for some software components, but not a view on higher level functional concepts that can comprise non software

42 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

generally exchanged between development partners.

behavior in an AUTOSAR system by means of timing requirements.

**V-model**

<span id="page-42-0"></span>functions. Currently requirements are described in natural language at the very beginning of the process. These requirements have to be "formalized" in a non-natural language in order to assess them and allow their decomposition. The assessment of timing requirements should be done as early as possible in the development process. To enable this at system/functional level, a system/functional modeling language is needed. This language must provide concepts for functions design modeling and must also provide a formal way to capture and decompose timing requirements during the

Several approaches based on Architecture Description Languages (ADLs) could be used to fill the gap between requirements specification in natural language and the implementation phase modeled in AUTOSAR. We can cite UML-based [\[11\]](#page-10-10) Architecture Description Languages: SysML [\[12\]](#page-10-11) (UML specialization for System Modeling) and MARTE [\[13\]](#page-10-12) (UML specialization for Modeling and Analysis of Real-Time end Embedded systems). Other approaches that are more domain specific like AADL [\[14\]](#page-10-13) for aerospace or EAST-ADL [\[9\]](#page-10-8) for automotive also exist. The choice of the appropriate system/functional level modeling language depends on the internal OEMs' processes. However, there are some general timing related criteria that are important

• The ease of mapping the decomposed timing requirements to AUTOSAR TIMEX model artifacts that constitutes today the exchange format between the OEM and

In the process of *decomposing* timing requirements, particularly the timing of dataflow is challenging. Achieving a *deterministic* timing along multiple cause-effect chains, such that the desired functional behavior is retained, requires special care in the design process. While in higher level specification, timing can be coarsely decomposed into timing budgets for different (sub)functions, this becomes challenging on the implementation level of AUTOSAR, if not sufficiently well-structured. As an example, consider the initial timing decomposition shown in Figure [1.5](#page-17-1) for the yellow and the red causeeffect chain. These budgets can be refined and hierarchically decomposed along the V-model process from Figure [3.1.](#page-41-0) However, at the implementation level of AUTOSAR this reaches a point, where timing is not generally composable. Meaning that if the behavior of a cause-effect chain, among others factors, depends on the timing of the data, no simple "composition" like adding maximum response-times is possible. This is already illustrated in the example from Figure [2.2:](#page-32-0) Due to the implementation dependent response time including a possible response time jitter at run time, it remains open from which previous job the third job of the 5ms task within the 20ms hyperperiod may read data. Even worse, this can change with any software update and with hardware operation, such as thermal processor management. As a consequence, the latency of a cause-effect which includes this task, can not be composed as a simple addition of timing budgets (cf. Figure [1.5\)](#page-17-1), nor can the timing requirements for this behavior be simply decomposed from high level requirements. Abstractions such as

43 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• A support for hierarchical timing requirements process;

functional design.

to consider:

its suppliers.

SL-LET, supported by suitable implementation of basic software, RTE and OS, however can avoid this "decomposition gap", such that timing of cause-effect chains can

In the following section an approach based on all these ideas and concepts is drawn which shall give orientation to implement a hierarchical timing requirements process in the own organization and also, in the end, enables the exchange of AUTOSAR TIMEX

During the early design phase of an automotive development process the architecture discussion is about high level customer related functions. These functions can be detailed in functional "cause and effect" or "activity" chains, which from a temporal view can be budgeted - justified by customer's experience. The functional quality and thus technical effort dedicated to the customer's experience is a business decision of

In the AFS example this is the reaction time from the detection by the yaw rate sensor to the motor control of the steering system. This avoids instable behavior

An other example is a powertrain or chassis control function which can cause incon-

From methodological and technical view timing analysis is a tool to assure the desired temporal behavior during the mapping of a functional network to a component network

<span id="page-43-1"></span>**Figure 3.2: Mapping of a function network to a component network**

44 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

be designed composable.

compliant model artifacts.

a company.

during driving in curves.

as depicted on Figure [3.2.](#page-43-1)

<span id="page-43-0"></span>**3.2 Hierarchical Timing Description**

veniences like bucking during shifting or braking.

, a more detailed temporal

Once the major timing budgets for customer related functions are defined and a distri-

view of a networking architecture can be made. This allows a first assessment of the feasibility of the function distribution in terms of performance and timing. This process can iteratively be refined during further process steps to obtain more precise analysis

For further understanding, it can be assumed that each function in Figure [3.3](#page-44-1) is contained in the compositional scope of an AUTOSAR SW-C, where it is represented as an AUTOSAR runnable entity, shortly often named "Runnable". Other mapping strategies can also be considered. Regardless of the chosen strategy, the mapping is usually constrained by the functional design choices made at the functional level for timing requirements assessment. For instance, a feasibility test based on the computation of the load (utilization) of each hardware resource (ECUs, buses), is based on a given allocation of functions on hardware resources. This allocation has to be taken into account for the mapping of functions to AUTOSAR SW-Cs in order to avoid the mapping of two functions that are allocated on distinct ECUs on the same

<span id="page-44-1"></span>**Figure 3.3: Iterative and hierarchical top down budgeting of timing requirements corre-**

Moreover, in many cases timing demands of physical processes, e.g. the start-up and transient oscillation behavior of electrical actuators, consume more than a

45 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

In an AUTOSAR development process a software component (SW-C) is defined with a scope local to the hardware component it is mapped on. It contains a functional contribution to the vehicle function

bution of functional parts to hardware components is done [1](#page-44-0)

results.

AUTOSAR SW-C.

**sponding to response times**

with a system wide scope.

<span id="page-44-0"></span>1

few microseconds and thus have to be considered carefully. In a first step the overall timing budget can be split in component-internal and networking parts. As soon as the entire network communication and the type of network are known, the WCRT-analysis of a network can quantify the worst case timing demand for network communication. As shown in the picture above, this divides the overall timing budget in networking budgets and timing budgets for allocation in components (usually ECUs).

This can be enough for an OEM if the development and integration of the component is entirely done by a supplier. In practice a more detailed view considering the timing behavior of a basic software stack and the functions itself is required. Likewise functional relations are more complex, which induces a more complex analysis. During further analysis steps the end to end timing path or chain of functions can be refined following the concepts of Figure [3.3.](#page-44-1) In the following section we introduce

methodologies that provide support for the general process described.

<span id="page-45-0"></span>**3.3 Methodologies for Timing Requirements Decomposition**

As previously stated, the AUTOSAR methodology covers the implementation phase of the process of E/E systems development. However, timing requirements are introduced at the very beginning of the development cycle in the form of textual descriptions by OEMs. An extension of the AUTOSAR methodology is then needed to cover the system/functional architecture design phases where the first functional decompositions and timing requirements decomposition must occur. In fact, one of the most challenging activities in the development of systems is determining a system's dimensioning in early phases of the development - and the most difficult one is the phase before transitioning from the functional domain to the hard and software domain.

Primarily, two questions must be answered. Firstly, how much bandwidth shall the networks provide in order to ensure proper and timely transmission of data between electronic control units; and secondly, how much processing performance is required on an electronic control unit to process the received data and to execute the corresponding functions. As a matter of fact, these questions can only be completely answered when the system is implemented, including a mapping of signals to network frames and first implementations of functions that are executed on the electronic control units. The reason for this is that one needs to know how many bits per second

An important aspect that impacts the decisions taken during the task of specifying system dimensions is timing. Especially, information about data transmission periods, execution rates of functions, as well as tolerated latencies and required response times provide a framework for performing a first approximation of network and ECU dimensions. This framework allows to continuously refine the system dimensioning during system development when more details about the system's implementation are becoming available. The basic idea is to abstract from operational parameters obtained during the implementation phase, like for example measured or

46 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

have to be transmitted and how many instructions shall be executed.

<span id="page-46-1"></span>simulated execution times of functions, and use them on higher levels of abstraction respectively earlier development phases. And, for new functions as a workaround for missing execution time, an activity called Time Budgeting allows the specification of

The remainder of this section defines the levels that will be considered for timing requirements decomposition. Then, some generic methodological guidelines will

Prior to the AUTOSAR software architecture levels, we can consider two functional architecture modeling levels defined in [\[9\]](#page-10-8) that are of interest for timing requirements:

• The *Functional Analysis level* which is centered on a logical representation of the system's functional units to be developed. Typically based on the inputs of automatic control engineering, system design at this level refines the vehicle level system feature specification by identifying the individual functional units necessary for system boundary (e.g., sensing and actuating functions for the interaction with electromechanical subsystems) and internal computation (e.g. feedback control functions for regulating the dynamics of these subsystems). The design focuses on the abstract functional logic, while abstracting any SW/HW based implementation details. Through an analysis level system model, such abstract functional units are defined and linked to the corresponding specifications of requirements (which are either satisfied or emergent) as well as the corresponding verification

• The *Function Design level* provides a logical representation of the system functional units that are now structured for their realizations through computer hardware and software. It refines the analysis level model by capturing the bindings of system functions to I/O devices, basic software, operating systems, communication systems, memories and processing units, and other hardware devices. Again, through a design level system model, the system functions, together with the expected software and hardware resources for their realizations, are defined and linked to the corresponding specifications of requirements (which are either satisfied or emergent) as well as the corresponding verification and validation cases. Moreover, the creation of an explicit design level system model promotes efficient and reusable architectures, i.e. sets of (structured) HW/SW components and their interfaces, hardware architecture, for different functions. The architecture must satisfy the constraints of a particular development project in automotive

47 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

be given for conducting timing requirements refinement between these levels.

<span id="page-46-0"></span>**3.3.1 Functional and Software Architectures Modeling Levels**

so called time budgets to functions.

and validation cases.

series production.

<span id="page-47-0"></span>The AUTOSAR methodology (see [\[1\]](#page-10-0) for a general introduction) provides several well defined process steps, and furthermore artifacts that are provided or needed by these steps. Figure [3.4](#page-48-0) provides a simplified overview of the AUTOSAR methodology, using the Software & Systems Process Engineering Metamodel notation (SPEM) [\[4\]](#page-10-3), focusing on the process phases which are of interest for the use of the timing extensions. These represented steps and artifacts are grouped by boundaries in the five following

• *VfbTiming* deals with timing information related to the interaction of SwCompo-

• *SwcTiming* deals with timing information related to the SwcInternalBehavior

• *SystemTiming* deals with timing information related to a System, utilizing infor-

• *BswModuleTiming* deals with timing information related to the BswInternal-

• *EcuTiming* deals with timing information related to the EcucValueCollection,

Further details of these timing views are given in [\[2\]](#page-10-1). For each of these views a special focus of timing specification can be applied, depending on the availability of necessary information, the role a certain artifact is playing and the development phase, which is

48 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

mation about topology, software deployment, and signal mapping.

particularly with the EcucModuleConfigurationValues.

Behavior of a single BswModuleDescription.

views:

nentTypes at VFB level.

associated with the view.

of AtomicSwComponentTypes.

<span id="page-48-0"></span>**Figure 3.4: SPEM Process model from AUTOSAR Methodology for system design pro-**

49 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**cess**

<span id="page-49-0"></span>**3.3.2 Guidelines for Timing Requirements Decomposition**

timing constraint attached to events or event chains.

merged in the following short description:

creation or revision of a solution.

found.

next level.

requirements decomposition.

comparison is performed.

<span id="page-49-1"></span>**3.4 Conclusions**

tions have to be fulfilled:

The Generic Methodology Pattern (GMP) developed in the TIMMO-2-USE project [\[15\]](#page-10-14) is an example of a process that defines generic steps for timing requirements refinement. Theoretically, those generic steps are applicable at every level defined in the previous section (including the AUTOSAR levels). Basically, at each abstraction level, GMP takes as input timing requirements and after a sequence of steps gives as output refined timing requirements. GMP defines six main steps. Some of them have been

• *Step1 - Create Solution*: describes the definition of the architecture without any timing information. This step can consist in a refinement of an already existing architecture coming from the upper level. Timing requirements shall guide the

• *Step2 - Attach Timing Requirements to Solution*: describes the formulation of timing requirements in terms of the current architecture. This can imply a transformation of timing requirements coming from the previous level, in order to be compliant with the timing model of the current level of abstraction. For instance in the AUTOSAR SwcTiming view a timing requirement can be modeled with a

• *Step 3 - Create, Analyze and Verify Timing Model*: describes the definition of a formalized model for the calculation of specific timing properties of the current architecture. In this step relevant timing analysis methods can be applied to verify timing requirements against calculated timing properties (e.g. maximal load for a bus). If timing requirements are not verified by timing properties resulting from the analysis, the previous steps shall be iterated until a satisfactory solution is

• *Step 4 - Specify and Validate Timing Requirements*: describes the identification of mandatory timing properties and their promotion to timing requirements for the

Chapter [9](#page-147-0) contains timing properties and methods of interest for each use-cases described in chapter [4,](#page-51-0) chapter [5,](#page-63-0) chapter [6](#page-79-0) and chapter [7](#page-101-0) to ensure correct timing

Timing constraints are added to the system model using the AUTOSAR Timing Extensions. Constraints, together with the result of timing analysis, are considered during the validation of a system's timing behavior, when a nominal/actual value

To apply timing requirements decomposition in a comprehensive way several condi-

50 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• All basic terms shall be unified. This means a term like WCRT has the same

• The structure of describing timing aspects shall be unified. For this need AUTOSAR TIMEX delivers an appropriate approach for the implementation driven perspective of AUTOSAR. It does not apply to higher levels of abstraction, because as soon as no AUTOSAR concepts like Software Components and

• The methodological approach for introducing timing analysis in a timing aware development process shall not be reduced to the definition of TIMEX artifacts referring to AUTOSAR system template artifacts. Additionally information of higher abstraction levels in earlier design phases shall be transferred to AUTOSAR modeling without loosing exactness. This requires reference points valid within all

• The methodology shall meet the needs of large scale organizations. This means the methodology shall be applicable tailor-made to the processes ruling a partic-

The elements presented in this chapter allow a formal timing requirement decomposi-

51 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

tion described in the top level active steering example introduced in Chapter [1.](#page-12-0)

meaning and comprehensive understanding all over the industry.

Runnable exist, there is no meaning.

phases and levels of abstraction.

ular large scale organization.

<span id="page-51-0"></span>**4 Timing on Functional Level**

Functional timing is specified at the Functional Level as defined in section [2.1.1.](#page-27-2) It consists in specifying timing requirements on an abstract architecture of the system

• **Functional Architecture Model Elements** are modeling concepts to capture the

• **Functional Timing Model Elements** are modeling concepts to capture timing requirements on observable elements of the functional architecture. In order to be consistent with AUTOSAR timing extensions, these timing model elements

<span id="page-51-3"></span>**Figure 4.1: Functional Architecture Models and Functional Timing Models**

The following sections presents key model elements for the Functional Architecture

To capture the functional architecture, some generic model elements are needed. To support the definition of the Functional Architecture Model, Figure [4.2](#page-52-0) gives an informal

52 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

functions. As illustrated on figure [4.1,](#page-51-3) two kinds of model elements are needed:

vehicle functions, their inputs, their outputs and their connections.

make references to the functional architecture model elements.

<span id="page-51-1"></span>**4.1 Introduction**

and the Functional Timing.

<span id="page-51-2"></span>**4.1.1 Functional Architecture Model Elements**

metamodel of these model elements and their relationships.

<span id="page-52-0"></span>**Figure 4.2: Generic Functional Architecture Concepts**

• A vehicle function can be decomposed into **FunctionComponentType**s. A FunctionComponentType can be shared between different vehicle functions. In other words, a FunctionComponentType can contribute to the realization of different

• A **FunctionComponentType** is equivalent to a *ComponentType* in Autosar. It defines a function type that can be decomposed into **subFunctionComponents**. Like in Autosar, this decomposition is achieved in two steps: (1) a FunctionComponentType of the subfunction is created, and (2) a **FunctionComponentPrototype** corresponding to the role played by the subfunction is created in the composite FunctionComponentType. A **FunctionComponentType** can have connec-

• A **FunctionConnector** is a connection link connecting the **PortPrototype**s of **FunctionComponentTypes**. A connection semantic may be defined, as either

• A **PortPrototype** defines the input or output of a **FunctionComponentType**.

53 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• A **FunctionalArchitecture** is recursively composed of **FunctionComponent-**

• A **Vehicle** provides a set of high-level **vehicle functions**.

vehicle functions.

tion points called **PortPrototype**s.

**Prototype**s and their connections.

**Last-is-best** or **Queue**.

<span id="page-53-0"></span>**4.1.2 Functional Timing Model Elements**

or **inter arrival time** of one repeating event.

nected **FunctionComponentType**s.

<span id="page-53-1"></span>**4.1.3 From Functional Level to Autosar**

stract, classic and adaptive platforms.

<span id="page-53-2"></span>**4.1.4 Functional Modeling Languages**

TIMEX.

TIMEX.

TIMEX.

tional modeling.

**timing constraints**. Examples are:

communication time.

gets by referencing the PortPrototypes in the functional model.

A timing model at the functional level consists in specifying timing constraints and bud-

Timing constraints can be related to either one or two PortPrototypes in the functional model. Constraining a single PortPrototype can be used to define a **period**, **frequency**

By relating two PortPrototypes with a timing constraint, it is possible to define **latency**

• A **Function response time budget** is a timing budget for gross response time.

• A **Function connector communication time budget** is a timing budget for gross

• An **End-to-end time budget** is a combination of **function response time budgets** and **function connector communication time budgets** in a chain of con-

This section presents transitions from Timed Functional Architectures to Autosar ab-

• The transition from the timed functional architecture to the Autosar abstract platform is done through a one-to-one transformation from FunctionComponentPrototypes to Autosar Abstract Components. Timing constraints are mapped using

• The transition from the timed functional architecture to the Autosar classic platform is done through a one-to-one transformation from FunctionComponentPrototypes to Autosar Software Components. Timing constraints are mapped using

• The transition from the timed functional architecture to the Autosar adaptive platform is done through a one-to-one transformation from FunctionComponentPrototypes to Autosar Adaptive Applications. Timing constraints are mapped using

Table [4.1](#page-53-3) presents the mapping of functional timing concepts presented in sections [4.1.1](#page-51-2) and [4.1.2](#page-53-0) to some existing modeling languages that can be used for func-

<span id="page-53-3"></span>*Functional Timing Concept EAST-ADL2 / TADL2 Concept UML / SysML / MARTE Concept*

54 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

UML:: Class or SysML:: Block, or a specific Feature stereotype.

Class, Block, or a specific Func-

UML:: Property or SysML:: Part

UML:: Port or SysML:: FullPort

UML:: Class or SysML:: Block or specific FunctionalArchitec-

MARTE:: Time:: TimedConstraint between MARTE:: Time:: TimedInstantObservations corresponding to the reception of inputs and production of outputs

MARTE:: Time:: TimedConstraint with interpretation = Duration between MARTE:: Time:: TimedInstantObservations corresponding to the start and the

MARTE:: Time:: TimedConstraint between MARTE:: Time:: TimedInstantObservations corresponding to the end-to-end flow or use MARTE:: SAM::

MARTE\_Library:: Basic-NFP\_Types:: ArrivalPattern::

MARTE\_Library:: Basic-NFP\_Types:: ArrivalPattern::

MARTE\_Library:: Basic-NFP\_Types:: ArrivalPattern::

end of a communication.

SaEndToEndFlow

Periodic

Periodic

Sporadic

tionType stereotype.

UML:: Connector

ture stereotype.

of the function.

**Vehicle Function** EAST-ADL:: Structure:: Fea-

**FunctionComponentType** EAST-ADL ::Structure:: Func-

**FunctionComponentPrototype** EAST-ADL:: Structure:: Func-

**PortPrototype** instanceRefs of EAST-ADL::

**FunctionConnector** EAST-ADL:: Structure:: Func-

**FunctionalArchitecture** EAST-ADL:: Structure:: System-

**End-to-end time budget** EAST-ADL:: Timing:: Timing-

**Period** EAST-ADL:: Timing:: Timing-

**Frequency** EAST-ADL:: Timing:: Timing-

**Inter arrival time** EAST-ADL:: Timing:: Tim-

Constraint

flow.

**Function response time bud-**

**Function connector commu-**

**nication time budget**

**get**

tor

tureModeling:: Feature

DesignFunctionType

tionModeling ::AnalysisFunctionType or EAST-ADL:: Structure:: FunctionModeling::

tionModeling:: AnalysisFunctionPrototype or EAST-ADL:: Structure:: FunctionModeling:: DesignFunctionPrototype

Structure:: FunctionModeling:: FunctionFlowPort or EAST-ADL:: Structure:: FunctionModeling:: FunctionClientServerPort

tionModeling:: FunctionConnec-

EAST-ADL:: Timing:: Timing-Constraints:: ExecutionTime-Constraint on an EAST-ADL:: Timing:: EventChain corresponding to the reception of inputs and production of outputs

No specific constraint for communication time budget. The execution time constraint can be

Constraints:: ExecutionTime-Constraint on an EAST-ADL:: Timing:: EventChain corresponding to the end-to-end

Constraints:: PeriodicConstraint

Constraints:: PeriodicConstraint

ingConstraints:: Sporadic-

**Table 4.1: Functional Modeling Languages**

55 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Modeling:: SystemModel

of the function.

used as a workaround.

<span id="page-55-1"></span>**4.1.5 Design at the Functional Level**

because of safety constraints,

cution nodes and networks,

that have more communication with each other,

This early design exploration requires to have at the functional level:

nodes as well as FunctionConnectors to networks.

<span id="page-55-0"></span>**4.2 Overview of Function-level Use Cases**

functional level to the implementation level.

can for example include:

budgets),

tions),

levels.

designer choice.

The functional level can be used to take some early design decisions. These decisions

• separation of functions (allocate functions on different hardware components)

• optimization of timing or performance of the overall system by grouping functions

• exploring the best hardware architectures to support the functional architecture.

• modeling elements abstracting hardware platforms alternatives in terms of exe-

• modeling elements to capture allocation alternatives of FunctionComponents to

• a more precise timing budgets estimation for functions and communication (because these elements are hardware dependent, so considering allocation of functions to hardware nodes let the designer specify more precisely functions timing

• some early timing validation at the functional level is possible (at least to discard unfeasible designs due to allocation scenarios leading to overloaded configura-

• comparison of different functions to hardware allocation scenarios to guide the

These early design decisions are further refined on the lower Autosar implementation

This chapter describes timing-related use cases for system function analysis and design on functional level. Some use cases are covering the high-level timing in an early stage of the development while others are dealing with the transition from the

The design of a functionality requires its decomposition into function blocks. This decomposition must include an activity of decomposition of its timing requirements

Timing and load requirements are further split up when the function blocks are assigned to actual hardware and the communication technology is chosen. At this level all hardware is still abstract and detailed analysis considering e.g. priorities and

56 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

ending with an assignment of coherent timing requirements to function blocks.

Moreover this early design activities at the functional level can be used to have:

Functional

Level

Analysis

Level

Function Design

scheduling are not yet possible. On the other hand it is possible to assign functions to abstract hardware resources and perform first analyses for load and latency. This allows to explore feasible partitioning solutions to be more confident with the timing requirements. Finally the requirements have to be considered when runnables/triggers are designed on the implementation level and verified when the hardware specification

Functionality 1 Functionality 2

f1 f2 f3 f4 f5

f1 f2\_1 f2\_2 f3\_1 f3\_2 f4 f5

ECU 1 ECU 2

<span id="page-56-0"></span>**Figure 4.3: Decomposition of functions**

The main goal during modeling and decomposition of functions from a timing perspective is to define the timing requirements on a functional analysis level and to refine and

The following use cases partly refer to the active steering example from chapter [1.4,](#page-14-0) see also figure [1.2](#page-15-0) for an example overview and figure [1.3](#page-16-0) for the Software

Relation to other chapters Chapter [3](#page-40-0) describes the decomposition of Timing Requirements in more detail. Chapter [5,](#page-63-0) [6](#page-79-0) and [7](#page-101-0) contain use cases for E2E, Network and ECU use cases. Chapter [9](#page-147-0) contains timing properties and methods of interest for

• Functional Analysis Level and Function Design Level, see section [3.3.1](#page-46-0)

57 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

meet the requirements on the design and implementation levels.

Links to explanations of the used timing expressions

is known.

Architecture.

all use cases.

• Load, see section [9.6](#page-161-0)

**Section Use case Page**

**Table 4.2: List of Function-level specific use cases**

**Identify timing requirements for a new vehicle function**

**Map a Functional Architecture to a hardware components network**

<span id="page-57-0"></span>**Figure 4.4: Use case Diagram: Function-level**

58 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**Partition a vehicle function into a Functional Architecture**

Function level

[4.3](#page-58-0) [Function-level use case "Identify timing requirements for a new vehicle](#page-58-0)

[4.4](#page-59-0) [Function-level use case "Partition a vehicle function into a Functional](#page-59-0)

[4.5](#page-61-0) [Function-level use case "Map a Functional Architecture to a hardware](#page-61-0)

<span id="page-57-1"></span>List of use cases:

**:Function Architect**

**:E/E Architect**

**:Function Engineer**

[function"](#page-58-0)

This diagramshow the function level uses-cases

[Architecture"](#page-59-0)

[components network"](#page-61-0)

AUTOSAR FO R24-11

[59](#page-58-0)

[60](#page-59-0)

[62](#page-61-0)

**:Timing Engineer**

<span id="page-58-0"></span>**4.3 Function-level use case "Identify timing requirements for a**

In the following use case, a vehicle function, is introduced to an existing functional

In this use case, a vehicle function is considered as black box and is not decomposed. Timing requirements on this level are typically derived from customer requiments, legal requirements, physics, etc. An example in the timing reference platform is the identification of a 150ms end-to-end requirement. (see "Identification of Timing Re-

Brief Description: A new vehicle function is introduced. The objective of this use case is to

motor stimulus is changed must be below 30ms"'

Precondition: The vehicle function is sufficiently specified to allow reasoning about accept-

Failed End Condition: Some timing requirements could not be established, therefore not being testable later, opening the risk of integration problems.

**Table 4.3: Characteristic Information of "Identify timing requirements for a new vehicle**

A systematic approach for this use case is depicted in figure [4.5.](#page-59-1) The following steps

1. The [Function Architect](#page-23-0) verifies the description of the new vehicle function to ensure that all relevant details of the vehicle function are described and that there

59 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Success End Condition: All timing requirements related to this vehicle function are known.

identify timing requirements of the new vehicle function. The purpose of timing requirements is to be able to verify that the timing of the vehicle function fulfills

For this the vehicle function is investigated thoroughly to identify timing critical

Timing requirements could be for example the maximum tolerable delay from changes in the sensor values to changed stimulus to actors. In example [1.4](#page-14-0) the vehicle function "'active steering"' would come with a timing constraint that "'the maximum delay between changes in the yaw rate sensor until electric

Ideally these timing constraints are formulated in a formal fashion (like in [Definition and Classification of Timing Properties\)](#page-161-0), they should refer to observable events as precisely as possible, and they should be independent of any actual implementation (i.e. do not refer to specific runnables or frames).

able timing, ideally through experiments or meaningful modeling or functional

event chains and establish constraints/bounds on acceptable timing.

quirements" in [Figure](#page-206-0) [A.3](#page-206-0) ["Design of TRP on Functional Level"](#page-206-0))

its functional needs.

Scope: Functional Architecture - Functional Analysis Level

Frequency: During function development

Actor(s): ["Function Architect"](#page-23-0)

**function" use case**

<span id="page-58-1"></span>**4.3.1 Main Scenario**

are no open questions.

typically apply:

simulation.

<span id="page-58-2"></span>Goal In Context: Identify timing requirements related to a new vehicle function.

**new vehicle function"**

architecture.

Timing Requirements Vehicle Function

«output»

2. The [Function Architect](#page-23-0) performs preliminary analysis of the vehicle function. He then investigates the vehicle function with regards to user experience, technical limitations and safety goals or regulations. Based on the results of the investigation the [Function Architect](#page-23-0) formulates timing requirements in the form of timing

DefineTiming Vehicle

**Figure 4.5: SPEM process model for Function-level use case "Identify timing require-**

<span id="page-59-0"></span>**4.4 Function-level use case "Partition a vehicle function into a**

In the following use case the vehicle function is refined and represented as a Functional Architecture which is a set of function blocks and their interfaces. The Functional Architecture represents all parts of the vehicle function that need to be executed on the vehicle's E/E-platform. Timing requirements associated with the vehicle function need to be decomposed as well and associated to the parts of the Functional Architecture. An example in the timing reference platform is the functional decomposition. (see "Partition into Functional Architecture" in [Figure](#page-206-0) [A.3](#page-206-0) ["Design of TRP on Functional](#page-206-0)

<span id="page-59-2"></span>Goal In Context: Refine a vehicle function into a Functional Architecture with timing require-

Brief Description: A vehicle function is usually a rather high-level specification of the intended

function blocks and interfaces wherever possible.

Frequency: When integrating a new vehicle function or re-designing an existing vehicle

Precondition: The vehicle function and its timing requirements are fully described. The prin-

cipal logic of the vehicle function is known.

60 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

more formal specification is required.

called the Functional Architecture.

Scope: Functional Architecture - Functional Analysis Level

behavior. In order to facilitate an efficient work on the following work steps, a

For this the vehicle function is partitioned into function blocks and their interfaces (i.e. later implemented as intra- or inter-ECU communication). This is

The timing requirements identified in Use Case [4.3](#page-58-0) are associated with the

Function

constraints(e.g. duration, latency, data age, period, jitter, ... ).

«input»

<span id="page-59-1"></span>Vehicle Function

[Level"](#page-206-0))

**ments for a new vehicle function"**

**Functional Architecture"**

ments.

function.

Success End Condition: Vehicle function is successfully decomposed in function blocks. Interfaces

associated with the function blocks and interfaces. Failed End Condition: Vehicle function cannot be decomposed in function blocks consistently.

**Table 4.4: Characteristic Information of "Partition a vehicle function into a Functional**

A systematic approach for this use case is depicted in figure [4.6.](#page-60-1) The following steps

1. The [E/E Architect](#page-22-2) analyses the description and requirements of the vehicle function and formalizes it, by describing function blocks and there interactions through

2. The [Function Architect](#page-23-0) takes the timing requirements specified for the vehicle function and associates these requirements to the function blocks and interfaces

3. The [Timing Engineer](#page-24-0) verifies the timing requirements of the vehicle function against the timing requirements of the Functional Architecture(e.g. duration, latency, data age, period, jitter, ... ), to ensure consistency between those requirements. E.g. the overall latency of the vehicle function has to be consistent with

> Timing Requirements Functional Architecture

<span id="page-60-1"></span>**Figure 4.6: SPEM process model for Function-level use case "Partition a vehicle function**

61 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

1

Verify Timing

«input»

«input»

Timing Verification Report

«output» 1

Functional Architecture

the latency, period, jitter, ... of the decomposed function blocks.

«output»

«output» 1

1

Actor(s): [Timing Engineer,](#page-24-0) [Function Architect,](#page-23-0) [E/E Architect](#page-22-2)

from the decomposition of the vechicle funtion.

Decompose

**Architecture" use case**

<span id="page-60-0"></span>**4.4.1 Main Scenario**

interfaces.

Vehicle Function

Timing Requirements Vehicle Function

1

**into a Functional Architecture"**

1

1

«input»

«input»

typically apply:

between function blocks are defined and consistent. Timing requirements are

<span id="page-61-0"></span>**4.5 Function-level use case "Map a Functional Architecture to a**

An example in the timing reference platform is the mapping to virtual hardware. (see

In the following use case an abstraction of the vehicle's E/E architecture in the form of a network of hardware components is added to the functional architecture model.

<span id="page-61-2"></span>Goal In Context: Specify a mapping of a Functional Architecture to a virtual hardware compo-

Brief Description: This use case consists in finding a mapping of the Functional Architecture

Precondition: A Functional Architecture with timing requirements for each function is spec-

Failed End Condition: Some functions could not be mapped to hardware components, or the map-

**Table 4.5: Characteristic Information of "Map a Functional Architecture to a hardware**

A systematic approach for this use case is depicted in figure [4.7.](#page-62-0) The following steps

1. The [E/E Architect](#page-22-2) checks that the functional architecture description is complete, all timing requirements for each function and function chain is specified and if available, that the E/E architecture model is consistent with the functional archi-

2. With the assistance of the [Function Engineer,](#page-23-1) the [E/E Architect](#page-22-2) tries to find suitable virtual hardware components to map the function blocks on to. It needs to be ensured that all required hardware resources for a function block are available and that the interfaces between the function blocks can be connected, while also

62 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

hardware component's main characteristics). Success End Condition: Each function block and its interfaces are mapped to hardware components.

and decissions for suppliers in an early stage.

to the hardware network, and the goal is that this mapping is compliant with timing requirements of the vehicle function. This allows CPU load balancing

Function blocks that already exist as part of other functions, or whose interfaces are reused shall be checked for consistency and may need to be revised. A meaningful constraint is to assume that a function block is mapped to exactly

ified. A hardware network is available (ideally in the form of a model with

The early evaluation of the mapping satisfies timing and load requirements.

ping evaluation does not satisfy timing and load requirements, opening the risk

"Map to Virtual Hardware" in [Figure](#page-206-0) [A.3](#page-206-0) ["Design of TRP on Functional Level"](#page-206-0))

**hardware components network"**

nents network

Frequency: During function partitioning

satisfying the timing and load constraints.

**components network" use case**

<span id="page-61-1"></span>**4.5.1 Main Scenario**

typically apply:

tecture.

one hardware component. Scope: Functional Architecture - Functional Design Level

of overload problems. Actor(s): [Timing Engineer,](#page-24-0) [Function Engineer,](#page-23-1) [E/E Architect](#page-22-2)

3. The [Timing Engineer](#page-24-0) verifies the function to ECU mapping against the timing requirements from the functional architecture timing description(e.g. budgets, period, jitter, ....) and documents the results in the timing verification report.

4. If the timing verification report reveals any deficiencies, the [E/E Architect](#page-22-2) needs to find another mapping solution that resolves the timing violations. In case a feasible mapping cannot be found, it may be required to upgrade the virtual hardware

<span id="page-62-0"></span>**Figure 4.7: SPEM process model for Function-level use case "Map a Functional Archi-**

63 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

components network to meet the timing requirements.

**tecture to a hardware components network"**

<span id="page-63-4"></span><span id="page-63-0"></span>**5 End-to-End Timing for Distributed Functions**

often exist with overall latency or periodicity constraints.

This chapter is related to the other parts of this document as follows:

Most automotive functions today are distributed functions.

• Chapter [4](#page-51-0) contains use cases on function level.

functions. As a distributed function, we consider

about the maximum age of the data or

<span id="page-63-1"></span>**5.1 Relation to other chapters**

level are treated in this chapter.

[Classification of Timing Properties.](#page-161-0)

<span id="page-63-2"></span>**5.2 Overview of End-to-End Use Cases**

[requirements"](#page-65-0)

[implementation"](#page-67-0)

<span id="page-63-3"></span>This chapter describes the following use cases listed in Table [5.1.](#page-63-3)

sources.

therein.

This chapter introduces use cases to reason about the end-to-end timing of distributed

• a function that executes locally but requires data from sensors or functions communicated over the network. In this case there exists at least an assumption

• a function that consists of several computation steps that are performed on different ECUs, connected via dedicated or shared buses. In this case event chains

• Chapter [3](#page-40-0) introduces the terminology of a function, what a function is, and informally discusses how an end-to-end timing requirement can be decomposed into timing requirements for each involved resource. Further, use cases on function

• Chapter [6](#page-79-0) and [7](#page-101-0) discuss use cases related to timing analysis on individual re-

• Chapter [9](#page-147-0) defines timing properties and how to derive these for individual resources and schedulables. The relevant timing properties (in particular the load of a resource and the latency of a schedulable) are introduced in [Definition and](#page-161-0)

Furthermore, the chapter (and the other chapters) is related to the AUTOSAR Timing Extensions [\[2\]](#page-10-1), as it allows to derive the guarantees or assert the constraints specified

**Section Use-case Page**

64 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[5.3](#page-65-0) [E2E use case "Derive per-hop time budgets from End-to-End timing](#page-65-0)

[5.4](#page-67-0) [E2E use case "Deriving timing requirements from an existing](#page-67-0)

AUTOSAR FO R24-11

[66](#page-65-0)

[68](#page-67-0)

**:NW Data Engineer**

**:E/E Architect**

**:Timing Engineer**

**:ECU Integrator**

**:Timing Engineer**

**Section Use-case Page**

[5.7](#page-71-1) [E2E use case "Verify guarantees against timing requirements"](#page-71-1) [72](#page-71-1)

[5.9](#page-75-0) [E2E use-case "Introduction of Service-Oriented Communication"](#page-75-0) [76](#page-75-0)

**Table 5.1: List of use cases related to end-to-end timing**

End-to-End Timing Analysis for Distributed Functions

«e2e» **Introduction of Service-Oriented Communication**

> «e2e» **Derive per-hop time budgets fromEnd-to-End timing requirements**

«e2e» **Verify guarantees against timing requirements**

<span id="page-64-0"></span>**Figure 5.1: Use case diagram: E2E**

65 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

«e2e» **Aggregate E2E timing guarantees from per-hop timing guarantees**

[5.5](#page-68-0) [E2E use case "Specify Timing Requirements for functional interfaces](#page-68-0)

[5.8](#page-73-0) [E2E use case "Trace-based timing verification of a distributed](#page-73-0)

«e2e» **Deriving timing requirements from an existing implementation**

«e2e» **Trace-based timing verification of a distributedimplementation**

«e2e» **Specify Timing Requirements for functional interfaces based on Signals/Parameters**

[based on Signals/Parameters"](#page-68-0)

[implementation"](#page-73-0)

This diagramcontains allrelevant end-to-end uses-cases

**:Function Engineer**

**:Test Engineer**

AUTOSAR FO R24-11

[69](#page-68-0)

[74](#page-73-0)

<span id="page-65-0"></span>**5.3 E2E use case "Derive per-hop time budgets from End-to-End**

This use case specifies the work flow for function(s) owners on how to decompose endto-end timing requirements in order to derive and specify per hop time budgets (e.g. define local time budgets for functions(s) for each execution node and communication

This use case becomes relevant when a customer functionality is identified in the specification. This functionality is decomposed into a set of functions that have to be integrated into an existing E/E network. An end-to-end timing requirement is identified for these functions and time budgets for each segment of the end-to-end chain have to be derived. A suitable syntax to store this and related properties is provided by the

<span id="page-65-2"></span>Goal In Context: Specify time budgets for each ECU and communication network on which

Brief Description: This use case requires that an end-to-end timing chain of a function or a set

cated to an ECU and each involved network segment.

Precondition: An end-to-end timing chain (with a function decomposition) with an end-to-end

Success End Condition: A time budget has been found for each sub-function (segment) of the end-to-

Failed End Condition: Some time budgets could not be derived or the sum of the found time budgets exceeds the end-to-end timing requirement. Actor(s): [Timing Engineer,](#page-24-0) [Function Engineer,](#page-23-1) [Network Data Engineer,](#page-23-2) [ECU Integrator.](#page-22-3)

**Table 5.2: Characteristic Information of E2E use case "Derive per-hop time budgets from**

A systematic approach for this use case is depicted in figure [5.2.](#page-66-0) The following steps

1. A distributed functionality is identified and decomposed into a set of manageable functional components (functions). An end-to-end timing requirement is identified from the specification (or established from experiments). A suitable property to describe the end-to-end timing requirement is given by [GENERIC PROPERTY](#page-166-0) [Latency](#page-166-0) which can be determined in the context of [Task "Collect Timing Require-](#page-197-2)

66 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Frequency: Whenever a new distributed function has to be implemented

timing requirement is available.

timing requirement.

function(s) participating in an end-to-end timing requirement are distributed.

of functions with an end-to-end timing requirement is specified. Moreover, functions participating in the end-to-end timing chain are decomposed in subfunctions that are allocated to ECUs interconnected with communication networks. Based on end-to-end timing requirements, this use case derives time budgets for each sub-function (segment of the end-to-end timing chain) allo-

end timing chain and the sum of the budgets are not exceeding the end-to-end

**timing requirements"**

bus they are distributed).

AUTOSAR Timing Extensions [\[2\]](#page-10-1).

Scope: E2E

**End-to-End time requirements"**

<span id="page-65-1"></span>**5.3.1 Main Scenario**

typically apply:

[ments".](#page-197-2)

2. The [Function Engineer](#page-23-1) decomposes the function and distributes the subfunctions (functional contributions of components) on a network of ECUs. This results in an allocation of functions on computation and communication resources. In case an end-to-end timing requirement spans across different networks, segments for routing between networks should be included in the time budget plan-

3. Optionally, the [ECU Integrator](#page-22-3) and the [Network Data Engineer](#page-23-2) are asked for an estimation of the required processing time (estimated timing guarantees). A suitable method is [GENERIC METHOD Determine Latency](#page-187-0) either via implementation-based timing analysis (Table [10.10\)](#page-199-0) or model-based timing anal-

4. Time budgets for each sub-function are derived from the end-to-end timing re-

5. A verification of the found time budgets with respect to the end-to-end timing

Timing Requirements

**Figure 5.2: SPEM process model for E2E use case "Derive per-hop time budgets from**

67 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

1..\* «input»

«input»

Segment

«output» 1..\*

1..\*

«output»

E2E Segment Timing

Verify Timing

Verification Report

«output» 1

See also related sub-use-case: [NW use case "Integration of new communication".](#page-82-1)

quirement, if possible respecting the estimated per hop timing.

requirement is performed by the [Timing Engineer.](#page-24-0)

Measured timings from reference project.

Decompose

ing.

Timing Requirements E2E

Chain

Timing Analysis Report (Reference)

Expert Knowledge

1

0..\*

0..\*

1

<span id="page-66-0"></span>1

**End-to-End timing requirements"**

«input»

«input»

«input»

«input»

ysis (Table [10.9\)](#page-199-1).

<span id="page-67-0"></span>**5.4 E2E use case "Deriving timing requirements from an existing**

This use case specifies the work flow for [Function Engineers](#page-23-1) to derive timing requirements (e.g. deadlines, end-to-end timing) for a system under development from a previous implementation-based timing analysis of an existing implementation. This may be applied at early phases in the design process for a new build system where timing requirements can not be derived by the implementation-based/model-based timing analysis due to e.g. an incomplete system / missing functions, a not existing/specified hardware platform or a missing setup for timing analysis. Moreover this use case may be applied in case of the migration from a single-core platform to a multi-core platform to where as the timing requirements derived from an existing single-core implementation may be applied to the multi-core implementation of this system. Further possible application are the migration from one network type to another or replacement of an old hardware by a new one. The goal of this use case is that the timing behavior of the system under development sufficiently corresponds to the timing behavior of the

The AUTOSAR Timing Extensions (TIMEX) [\[2\]](#page-10-1) represent a suited grammar to formalize

<span id="page-67-2"></span>Goal In Context: Specification of timing requirements for systems under development based on

Brief Description: This use case describes the deriving of timing requirements for a system under

Success End Condition: The timing requirements derived from a timing analysis of an existing imple-

Failed End Condition: The timing requirements derived from a timing analysis of an existing imple-

**Table 5.3: Characteristic Information of this E2E use case**

A systematic approach for this use case is depicted in figure [5.3.](#page-68-1) The following steps

1. If a timing analysis is not available, the [Timing Engineer](#page-24-0) and [Test Engineer](#page-24-1) need to perform a timing analysis of an existing implementation of the system. A suitable property to describe the end-to-end timing requirement is given by [GENERIC](#page-166-0)

68 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Frequency: Whenever an existing function has to be implemented on a new system. Precondition: A timing analysis of an existing implementation of a function for the system

a timing analysis of existing implementations (early in the design process without knowledge and access of the final and complete system implementation

development from timing of an existing implementation of this system or parts

under development is available or can be performed on a similar system.

mentation could not be accessed, mapped and/or applied to a system under

mentation are mapped and applied to a system under development

**implementation"**

the description of timing constraints.

Scope: E2E, NW, ECU

<span id="page-67-1"></span>**5.4.1 Main Scenario**

typically apply:

existing implementation (i.e. timing is identical or better).

and behavior).

of this system.

development

Actor(s): [Timing Engineer,](#page-24-0) [Function Engineer,](#page-23-1) [Test Engineer.](#page-24-1)

[PROPERTY Latency,](#page-166-0) which can be determined using [GENERIC METHOD De](#page-187-0)[termine Latency](#page-187-0) (for timing analysis of the existing implementation) in the context of [Task "Perform Implementation-Based Timing Analysis".](#page-199-0) In case an endto-end timing requirement spans across different networks, the timing property [SPECIFIC PROPERTY Response Time \(Routing\)](#page-169-0) can be relevant and can be obtained using timing method [SPECIFIC METHOD Determine Response Time](#page-188-0)

2. The [Function Engineer](#page-23-1) derives the timing requirement and maps/applies it to the

See also related sub-use-cases: [NW use case "Remapping of an existing communi](#page-89-1)[cation link",](#page-89-1) [ECU use case "Collect Timing Information of a SWE"](#page-108-1) and [ECU use case](#page-105-0)

<span id="page-68-1"></span>Implementation Timing Requirements

(Implementation Based)

**Figure 5.3: SPEM process model for E2E use case "Deriving timing requirements from**

<span id="page-68-0"></span>**5.5 E2E use case "Specify Timing Requirements for functional in-**

This use case specifies the work flow for [Function Engineer](#page-23-1) (e.g. of a distributed function), to derive and specify the relevant timing-related properties and requirements

<span id="page-68-2"></span>Goal In Context: To specify precisely the requirements of a function with respect to the required data communication over the vehicle network. Brief Description: This use case requires dedicated reasoning about the timing requirements of

Precondition: The end-to-end timing constraints for the involved signals into ECU-internal

Success End Condition: The function's timing requirements have been considered in an explicit signal/-

Failed End Condition: The function's timing requirements could not be translated to a signal/parameter request (e.g. because they are not known).

69 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Frequency: Whenever the communication requirements of a function changes

titioned.(see also Use Case [6.3\)](#page-82-1)

parameter request.

Actor(s): [Function Engineer,](#page-23-1) [Network Data Engineer.](#page-23-2)

requirements are reviewed by the [Network Data Engineer.](#page-23-2)

1 «input» «output» 1 1 «input» «output» 1

Timing Analysis Timing Analysis Report

**terfaces based on Signals/Parameters"**

in order to consider its communication in the vehicle networking.

Collect Timing Requirements

a specific function. The [Function Engineer](#page-23-1) identifies for each signal/parameter (i.e. the data to be communicated over the network) the expected cycle time, jitter and latency. To ensure that the requirement is not over-specified the

timing requirements and network-related timing requirements have been par-

system under development. See [Task "Collect Timing Requirements".](#page-197-2)

[\(Routing\).](#page-188-0)

**an existing implementation"**

Scope: E2E, NW

["Create Timing Model of the entire ECU".](#page-105-0)

Perform Implementation-Based

**Table 5.4: Characteristic Information of this E2E use case**

• the receivers of the signal/parameter as a list of ECUs and/or software compo-

• the maximum tolerated age of the signal when transmission is completed on the

From these values, typically, a signal-to-frame (parameter-to-package) mapping will be derived. In case of designing a CAN configuration, the requesting function owner

1. The [Function Engineer](#page-23-1) specifies a signal/parameter request that (if so imple-

2. The [Network Data Engineer](#page-23-2) investigates the signal/parameter request and reviews its content for completeness and adequacy. Indications for non-adequate signal/parameter requests may be if the maximum tolerated age is smaller than the update frequency or if an update frequency of less than the period of the involved tasks is requested. In case of such irritations, the [Network Data Engineer](#page-23-2) and the [Function Engineer](#page-23-1) iterate until an adequate request has been identified. Related to this step are the methods listed in Table [9.40](#page-182-1) and the properties listed

3. The [Network Data Engineer](#page-23-2) documents and files the signal/parameter request.

70 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

The signal/parameter request shall contain the following information

• the expected update frequency of the signal/parameter

• a short description of the related functionality

• the transmission property (e.g. periodic)

This use case typically consists of the following steps:

mented) enables a correct operation of the function.

• the frames cycle time (if relevant)

• the accepted jitter for the transmission of the signal/parameter

receives the following parameters for consideration in ECU development:

This information then becomes part of the AUTOSAR System Description.

• the name of the signal/parameter

• the size of the signal/parameter

nents

target network.

• the name of the frame

<span id="page-69-0"></span>**5.5.1 Main Scenario**

in Table [9.12.](#page-161-4)

Timing Requirements Implementation

4. (in the following, the [Network Data Engineer](#page-23-2) will consider the signal/parameter request to find a suitable signal-to-frame (parameter-to-package) mapping and

> Collect Timing Requirements

1..\* «input» «output» 1

**Figure 5.4: SPEM process model for E2E use case "Specify Timing Requirements for**

<span id="page-70-0"></span>**5.6 E2E use case "Aggregate E2E timing guarantees from per-hop**

This use case aggregates latency property values derived by analysis of the actual implementation ("guarantees") of a segment to timing guarantees of an end-to-end

For the verification of an end-to-end timing requirement of a distributed function it may be required to aggregate the latency property values measured for individual segments of the end-to-end timing chain. This can be due to an early stage of development where only individual parts of the system exist or that the timing analysis is only possible for

In the trivial case the aggregation can be as easy as the sum of the latency property values of the segments. But latency property values are usually influenced by the operating conditions and can have varying impacts on each segment. If for example you are interested in the worst-case latency of an end-to-end timing chain, the worstcase latency of two segments of this chain may never occur under the same operating conditions. So the actual worst-case latency can be lower then the sum of the worstcase latencies of the two segments. If the latency property values are represented by a probability distribution, there are analytical methods or a Monte-Carlo simulation based

<span id="page-70-2"></span>Goal In Context: Aggregate a latency property values for an end-to-end timing chain from the

Brief Description: This use case is applicable if timing properties derived by analysis of the ac-

property values for an end-to-end timing chain.

71 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

tual implementation of segments need to be aggregated to determine latency

timing properties of each of its segments.

approaches to combine the probability distribution of two segments.

Frequency: Whenever timing guarantees change.

See also related sub-use-case: [NW use case "Integration of new communication"](#page-82-1)

routing entry for the signal)

<span id="page-70-1"></span>Timing Requirements E2E Segment

**timing guarantees"**

Scope: System

timing chain.

**functional interfaces based on Signals/Parameters"**

individual parts, because of technical limitations.

Timing Analysis Report (Chain)

Precondition: The timing guarantees for all segments of an end-to-end timing chain are

**Table 5.5: Characteristic Information of this E2E use case**

A systematic approach for this use case is depicted in figure [5.5.](#page-71-2) The following steps

1. The [Timing Engineer](#page-24-0) checks, that Timing Analysis Reports (see table [Timing](#page-201-1) [Analysis Report](#page-201-1)) for all segments are available and cover all relevant operat-

2. The [Timing Engineer](#page-24-0) extracts the latency property values for the same operating conditions from the Timing Analysis Reports of each segment. Segment by segment the latency property values are aggregated until the timing properties of the complete chain have been determined. The [Timing Engineer](#page-24-0) has to pay attention that the end point and start point of two neighboring segments match. E.g. for [GENERIC PROPERTY Latency,](#page-166-0) if the segments overlap or there is a gap between the segments the aggregated value will be too long or too short.

3. The [Timing Engineer](#page-24-0) composes a new Timing Analysis Report for the end-to-end

Compose

2..\* «input» «output» 1

**Figure 5.5: SPEM process model for E2E use case "Aggregate E2E timing guarantees**

<span id="page-71-1"></span>**5.7 E2E use case "Verify guarantees against timing requirements"**

This use case compares the timing properties derived by analysis of the actual imple-

Since the development of the different parts of an E2E chain is split across different departments and organizations collecting and verifying guarantees regularly helps to ensure that the timing requirements can be achieved and issues can be corrected early

72 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

mentation ("guarantees") to the system's specification ("requirements").

timing chain with the aggregated latency property values.

Success End Condition: A guarantee for the end-to-end timing chain is determined.

Failed End Condition: -

<span id="page-71-0"></span>**5.6.1 Main Scenario**

ing conditions.

typically apply:

Actor(s): [Timing Engineer](#page-24-0)

<span id="page-71-2"></span>Timing Analysis Report (Segment)

**from per-hop timing guarantees"**

known. The timing guarantees are available for all relevant operating con-

ditions. There is no gap or overlap, between neighboring segments.

on. This should be started as early as possible during development. First guarantees can be acquired from estimates for the initial implementation of a component, getting reference values from an existing project, measurements of reused software on the previous hardware or performing simulations once a first configuration for a communication link is known. As the development progresses the accuracy of the guarantees improves as the timing-models mature with every iteration and the measured software

The best outcome of this use case is if the requirements are fulfilled by the guarantees. Otherwise, either requirements need to be relaxed or the guarantees have to be

<span id="page-72-1"></span>Goal In Context: Verify whether the timing of a specific implementation adheres to the timing

Brief Description: This use case establishes the comparison of the analysis results of the actual

Precondition: All relevant timing requirements and timing guarantees must be known, any

Success End Condition: It is known whether all timing requirements are fulfilled by the current imple-

**Table 5.6: Characteristic Information of this E2E use case**

A systematic approach for this use case is depicted in figure [5.6.](#page-73-1) The following steps

1. Depending on the progress of the development, guarantees will only be available for segments of an E2E chain. In this case the individual guarantees can be asserted against the timing requirements from [E2E use case "Derive per-hop](#page-65-0) [time budgets from End-to-End timing requirements"](#page-65-0) Once the guarantees can be acquired end-to-end, they can be directly verified against the E2E timing require-

2. Establish best known guarantees provided by evaluation of the implementation by performing [Task "Perform Model-Based Timing Analysis"](#page-199-1) or [Task "Perform](#page-199-0) [Implementation-Based Timing Analysis".](#page-199-0) Related to this steps are the methods listed in Table [9.40,](#page-182-1) the generic methods described in Section [9.7](#page-176-0) and the prop-

73 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Frequency: Whenever timing requirements or timing guarantees change.

be considered in the evaluation.

Failed End Condition: At least one guarantee causes a violation of a timing requirement.

implementation ("guarantees") to the intended behavior as specified ("require-

timing requirement that has not been quantified and listed specifically will not

mentation. Best outcome is if the requirements are fulfilled by the guarantees. Otherwise, either requirements need to be relaxed or the guarantees have to

and hardware gets closer to the final product.

improved (e.g. by reconfiguration of the system).

Scope: ECU, NW, E2E

<span id="page-72-0"></span>**5.7.1 Main Scenario**

typically apply:

ment.

erties listed in Table [9.12.](#page-161-4)

requirements.

be improved.

Actor(s): [Timing Engineer,](#page-24-0) [Test Engineer.](#page-24-1)

ments").

Timing Verification Report

«output» 1

3. The guarantees of the individual segments have to be aggregated as described by [E2E use case "Aggregate E2E timing guarantees from per-hop timing guaran-](#page-70-0)

4. The guarantees, requirements and the comparison of the two are reported [\(Task](#page-200-1)

Verify Timing

**Figure 5.6: SPEM process model for E2E use case "Verify guarantees against timing**

<span id="page-73-0"></span>**5.8 E2E use case "Trace-based timing verification of a distributed**

Whether for understanding, debugging or verifying the timing behavior of a distributed system, tracing of the relevant buses and ECUs (hereafter referred to as subsystems)

This is even more true if the traces from the various subsystems can be aligned (i.e. synchronized) in order to show cross-subsystem timing effects of event chains such as cross-core communication in a multi-core system, data-buffering-effects when an ECU send/receives data to/from a communication network or even complete end-to-

<span id="page-73-2"></span>Goal In Context: Understand, debug and verify the timing behavior of a distributed implemen-

Brief Description: Tracing observes the real system. For dedicated events such as a start of a

Frequency: Whenever timing information about the actual implementation are needed

74 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

to synchronize the traces from all of the relevant subsystems.

task or the presence of a certain message on a bus, timestamps together with event information is placed in a trace buffer which can later be used to reconstruct and analyze the observed scenario. For details, see [Measurement and](#page-181-1) [Tracing.](#page-181-1) For analyzing cross-subsystem timing effects, it becomes necessary

[tees".](#page-70-0)

**requirements"**

["Verify Timing"\)](#page-200-1).

Timing Requirements

1

1..\*

«input»

«input»

<span id="page-73-1"></span>Timing Analysis Report

**implementation"**

significantly simplifies timing analysis.

Scope: E2E, ECU, NW

tation.

end timing scenarios.

Precondition: Existing and executable system, accessible subsystems. Tracing tools have

Success End Condition: Tracing performed and data (=traces) ready for analysis; if necessary, traces

Failed End Condition: No or not all relevant scheduling entities could be traced or traces could not

**Table 5.7: Characteristic Information of this E2E use case**

A systematic approach for this use case is depicted in figure [5.7.](#page-75-1) The following steps

1. The [Timing Engineer](#page-24-0) and [Test Engineer](#page-24-1) prepares the measurement and the sys-

2. The [Test Engineer](#page-24-1) performs a correlated (i.e. synchronized) tracing of an existing implementation of the system under consideration. See [Task "Perform](#page-199-0) [Implementation-Based Timing Analysis".](#page-199-0) Related methods and properties are [GENERIC METHOD Determine Latency,](#page-187-0) [GENERIC METHOD Determine Load,](#page-182-0) [GENERIC PROPERTY Latency](#page-166-0) and [GENERIC PROPERTY Load.](#page-161-3) In case an end-to-end timing requirement spans across different networks, the timing property [SPECIFIC PROPERTY Response Time \(Routing\)](#page-169-0) can be relevant and can be obtained using timing method [SPECIFIC METHOD Determine Response](#page-188-0)

3. The [Timing Engineer](#page-24-0) checks the quality of the traces and if quality is sufficient. Add time compensation to traces for synchronization if required. Compose Tim-

4. With the Timing Analysis Report it is possible for the [Timing Engineer](#page-24-0) to verify

See also related sub-use-cases: [ECU use case "Collect Timing Information of a SWE",](#page-108-1) [ECU use case "Collect Timing Information of a SWE"](#page-108-1) and [ECU use case "Verification](#page-111-2)

75 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

be aligned (i.e. synchronized)

use.

nized.

Actor(s): [Timing Engineer,](#page-24-0) [Test Engineer.](#page-24-1)

tem under test (tools, software...).

ing Analysis Report from the collected trace data.

the timing behavior against the Timing Requirements.

<span id="page-74-0"></span>**5.8.1 Main Scenario**

[Time \(Routing\).](#page-188-0)

[of Timing".](#page-111-2)

typically apply:

to be in place, licensed and integrated into the system for the test engineer to

from different subsystems (cores, ECUs, buses) are aligned, i.e. synchro-

Timing Verification Report

<span id="page-75-1"></span>Perform Implementation-Based Timing Analysis Implementation Timing Analysis

(SOME/IP, DDS, ...) will be discussed in a network use case.

**distributed implementation"**

considered in E2E timing analysis.

**tion"**

Report

<sup>1</sup> «output» <sup>1</sup> «input» <sup>1</sup> «input»

**Figure 5.7: SPEM process model for E2E use case "Trace-based timing verification of a**

<span id="page-75-0"></span>**5.9 E2E use-case "Introduction of Service-Oriented Communica-**

Distributed systems based on Classic Platform use sender/receiver or client/server communication between SWCs. On buses signal based communication is used in many cases, but with SOME/IP Transformer first steps towards service-oriented communication are possible. The Adaptive Platform is completely based on serviceoriented communication. When new ECUs based on Adaptive Platform are introduced into the distributed system, service-oriented communication has to be integrated and

This use case covers two aspects that are relevant for E2E timing: On the one hand service discovery is relevant for initial delays. One the other hand the kind of communication has strong impact on E2E latency. The general impact of these two aspects is discussed in this E2E use case, while details of the underlying network protocol

Service-oriented communication allows adaptive changes in the communication matrix: A service provider can start and stop publishing the services at any point in time and the subscriber can subscribe and unsubscribe at any time. To perform a subscription to a service the service has to be found. This process is called service discovery. The service discovery can be performed at start up of the system, at start of an application or when a function needs the service. Details of the service discovery process are implementation specific: e.g. a service can be announced periodically or just by adding it to a central registry. In the latter case the time that is needed for service discovery has to be considered for E2E latency of a distributed functions. If service discovery is performed at startup or if the services are statically configured at design time, service discovery is not part of E2E latency. Each client that subscribes to a service introduces

The kind of communication is the most relevant factor in E2E latency of serviceoriented communication: Events that are sent periodically by the service provider will arrive at the subscriber at a point in time that is hard to predict exactly due to high jitter introduced by stack and network. Especially in case of periodic processing of the received data this can introduce additional latencies. If method calls are used instead

76 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

additional load on the service provider. This also impacts the E2E latency.

«output» 1

Timing Requirements 1

«input»

Verify Timing

of events, the execution of the method call is hard to predict from the servers point of

Brief Description: Define timing relevant parameters for service-oriented communication.

<span id="page-76-1"></span>Goal In Context: Model based design, analysis and verification E2E timing of service-oriented

Frequency: Whenever service-oriented communication is designed, modified or has to be

Precondition: Interfaces of servers and clients have to be specified. Model of remaining

Success End Condition: Specification of service-oriented communication that fulfills the requirements. Failed End Condition: Specification of service-oriented communication that does not fulfills at least

**Table 5.8: Characteristic Information of this E2E use case**

A systematic approach for this use case is depicted in figure [5.8.](#page-77-1) A common way to analyze the impact of introduction of service-oriented communication on E2E latencies

1. The [Function Engineer](#page-23-1) collects information between which components service-

2. The [Timing Engineer](#page-24-0) creates a timing model of the system which covers the

3. The [Timing Engineer](#page-24-0) performs model based timing analysis with focus on service

4. The [Timing Engineer](#page-24-0) creates a timing model of the system which covers the

5. The [Timing Engineer](#page-24-0) performs model based timing analysis with focus on kinds

6. The [Timing Engineer](#page-24-0) verifies the result of the timing analysis against the timing

7. [E/E Architect](#page-22-2) and [Function Engineer](#page-23-1) optimize the service-oriented communica-

77 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

view, that can also cause longer latencies.

Scope: ECU, NW, E2E

<span id="page-76-0"></span>**5.9.1 Main Scenario**

discovery.

of communication.

requirements.

communication.

system, if available.

one requirement. Actor(s): [Timing Engineer,](#page-24-0) [E/E Architect,](#page-22-2) [Function Engineer.](#page-23-1)

is model based timing analysis. The following steps typically apply:

oriented communication shall be introduced

planned service discovery.

planned kinds of communication.

tion until all E2E requirements are fulfilled.

verified.

Verify Timing

Timing Analysis Report (Model Based)

1

«input»

1 «input»

Timing Requirements

1

1

«output»

«output»

**Figure 5.8: SPEM process model for E2E use-case "Introduction of Service-Oriented**

The use case "Introduction of Service-Oriented Communication" is the first one that is focused on Adaptive Platform. For Adaptive Platform a demonstrator is available that is the base for the Timing Reference Platform (TRP). It will be used for validation of this use case and to gather experiences for new use cases. For this first step, a system of two ECUs based on Adaptive Platform is required. One ECU runs an application that provides a service, the other ECU runs an Application that subscribes to the service. The communication shall consist of events and method calls. With this setup the latencies for service discovery and different communication types can be

78 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Timing Model (existing)

Create Timing Model (with Service Discovery)

1

«output»

1 «input»

Timing Model (with Service Discovery)

1

«input»

**Communication (SOC)"**

1 «input»

Perform Model-Based Timing Analysis (of Service Discovery)

Perform Model-Based Timing Analysis (of Detailed S.O.C.)

analyzed. For details on Timing Reference Platform see [Appendix](#page-204-0) [A.](#page-204-0)

Create Timing Model (with Detailed Service Oriented Communication)

<span id="page-77-1"></span>Timing Model (with Detailed Service-Oriented Communication)

1 «input»

<span id="page-77-0"></span>**5.9.2 Validation in Timing Reference Platform**

1 «output»

AUTOSAR FO R24-11

«output» 1

Timing Verification Report

24 July 2019 << subline >> 1

Service Subscirber Based on AP Demonstrator R 19-03

AP

R-Car H3 Raspberry Pi

Service Provider Based on AP Demonstrator R 19-03

R-Car H3 Raspberry Pi

**Reference Platform**

SOME/IP Ethernet

<span id="page-78-0"></span>**Figure 5.9: E2E use-case "Introduction of Service-Oriented Communication" in Timing**

79 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Offer Service Subscribe to Service Send Events Call Method

AP

<span id="page-79-2"></span><span id="page-79-0"></span>**6 Timing for Networks**

impact on the network timing.

• Load, see section [9.6](#page-161-0)

<span id="page-79-1"></span>**6.1 Example**

example.

• Latency, see section [9.6](#page-161-0)

• Response Time, see section [9.6](#page-161-0)

parameters).

fulfilled.

This chapter outlines timing use cases related to automotive network communication. The ECU related timing aspects covered by Chapter [7](#page-101-0) may have direct or indirect

In an automotive communication network the timing behavior is mainly described by the communication matrix which contains the communication frames/package with the protocol and timing specific parameters (e.g. payload, IDs, frame triggering

Depending on the amount of traffic to be transmitted on the network and the communication protocol, a network may or may not satisfy given timing requirements such as maximum latency of frames or a given bus load threshold. In general, the network architect must define the parameters such that the timing requirements are

The use cases described in this chapter present problems and solutions related

In Chapter [1,](#page-12-0) an example of a system with end-to-end timing requirements was given, see figure [1.2](#page-15-0) on page [16.](#page-15-0) On the network, the end-to-end timing requirements are influenced by the network configuration and the scheduling of the network components, mainly buses and gateways, see figure [6.1.](#page-80-0) The use cases in this chapter refer to this

80 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

to the design of communication networks. Typical terms used in this chapter are:

T4

T<sup>3</sup> required

**ASA**

Ä angle **Flexray**

yaw rate sensor

T1

T2

raw yaw rate

**ICM**

**C**

**A**

**N**

T motor control <sup>5</sup>

<span id="page-80-0"></span>Frame transmission over time

**Figure 6.1: Focus of this chapter: bus timing in networks**

1. Introducing new communication into an existing network (which already has a

2. Establishing a new communication network (where the topology is not yet de-

The use cases require understanding the timing properties as a first step. A common example for such a property is the response time of a network message. Properties

Based on the identified timing properties, the timing requirements of the existing (or to

81 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

3. Remapping of an existing communication link of an existing network

are defined as either a constraint or requirement as described in chapter [9.3.5.](#page-156-0)

4. Optimizing the timing properties of a communication network

be designed) network have to be collected and assessed.

**CAN**

T + T+ T+ T+ T 1 2 3 4 5 **< 30ms !**

<span id="page-80-2"></span>angle sensor

electric motor

Fra

stable topology)

fined)

<span id="page-80-1"></span>**6.2 Overview of Network Use-cases**

The network use cases cover four cases:

m

e

s

Next step is to use these properties in order to build or extend a timing model. The timing model is required in order to verify the timing properties before start of implementation and to compare the implementation against the specification. Collected results

This process can and should be executed iteratively to advance from verification to

**Section Use Case Page** [6.3](#page-82-1) [NW use case "Integration of new communication"](#page-82-1) [83](#page-82-1) [6.4](#page-86-0) [NW use case "Design and configuration of a new network"](#page-86-0) [87](#page-86-0) [6.5](#page-89-1) [NW use case "Remapping of an existing communication link"](#page-89-1) [90](#page-89-1) [6.6](#page-92-1) [NW use case "Changes of the E/E-Topology"](#page-92-1) [93](#page-92-1) [6.7](#page-96-1) [NW use case "Optimizing the communication timings"](#page-96-1) [97](#page-96-1)

**Table 6.1: List of network specific use cases**

82 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[6.8](#page-99-0) [NW use case "Derive timing properties of a message on a network](#page-99-0)

from this step form the timing verification report.

<span id="page-81-0"></span>The detailed use cases are listed in Table [6.1.](#page-81-0)

[segment"](#page-99-0)

validation.

AUTOSAR FO R24-11

[100](#page-99-0)

Network

«network» **Design a configuration of a new network**

> «network» **Changes of the E/E-Topology**

<span id="page-82-0"></span>**Figure 6.2: Use case Diagram: Timing Analysis for Network**

This use case focuses on integrating new communication into an existing automotive

83 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-82-2"></span>Goal In Context: Feasible integration of new communication into an existing networked archi-

<span id="page-82-1"></span>**6.3 NW use case "Integration of new communication"**

tecture.

«network» **Remapping of an existing communication link**

«network»

**Integration of new communication**

«network» **Optimizing the communication timings**

«network» **Derive timing properties of a message on a network segment**

**:Timing Engineer**

**:NW Data Engineer**

network.

<span id="page-82-3"></span>This diagramcontains all relevant network uses-cases

AUTOSAR FO R24-11

**:NW Data Engineer**

**:E/E Architect**

Brief Description: Considering an E/E automotive architecture consisting of several ECUs con-

rameters).

is known:

Frame

the timing requirements.

are satisfied.

requirement. Actor(s): [Timing Engineer,](#page-24-0) [Network Data Engineer](#page-23-2)

Precondition: For the new communication following properties are defined:

• The PDU/Frame timing/triggering

• Maximum bus load on each bus

Success End Condition: The new communication was completely defined and the timing requirements

Failed End Condition: The new communication cannot be defined without violating at least one timing

**Table 6.2: Characteristic Information of NW UC "Integration of new communication"**

For the sake of clarity following notations are used: the existing E/E architecture consists of several ECUs (ECU1, ECU2, etc.) connected via multiple communication buses (denoted Bus1, Bus2, etc.) and one or multiple gateways. The new communication that has to be integrated into the existing network is assigned to a distributed function denoted F. F consists of multiple Software Components (SW-Cs) which are mapped on

84 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

tureTemplate).

• Required bandwidth

Scope: System Frequency: Regular

<span id="page-83-0"></span>**6.3.1 Main Scenario**

nected via buses, it is required to integrate additional communication into the network, such that the legacy communication and the new communication fulfil the timing requirements. For example, the new communication is additional sensor data transmitted over the network from the *yaw rate sensor* to the *ASA*-ECU, as shown in figure [1.2](#page-15-0) on page [16.](#page-15-0) The maximum latency of the new sensor data on the network bus must not exceed 10ms. The buses on which the new communication must be integrated may implement different communication protocols (e.g. CAN, LIN, Flexray, etc.). The communication on each bus is specified by a communication matrix containing the PDUs/frames with their protocol specific parameters and the communication behavior (timing pa-

• The size of the communication signals (SW-C Template / GenericStruc-

Additionally, for the communication on the network a set of timing requirements

• Maximum latency (e.g. response times, routing times) for each PDU/

Furthermore, a specification of the communication paradigm for the existing bus controllers is available, e.g. the CAN controller sends CAN-frames with different identifiers via a queue (priority ordered or FIFO), while different instances of the same frame are send via a register (always send the newest frame instance). It is assumed that the current network configuration satisfies

• The transmitter and receiver nodes / system mapping

<span id="page-84-0"></span>one or multiple ECUs. Each SW-C has its own communication interfaces through which it sends or receives information, i.e. communication signals packet in PDUs/frames.

A systematic approach for this use case is depicted in figure [6.3.](#page-85-2) This use case typically

1. The [Network Data Engineer](#page-23-2) maps the new communication to the existing PDUs/frames according to the timing parameters defined in the specification of F

2. Depending on the links between the SW-Cs of F it might be necessary to additionally route PDUs/frames between different buses within the network. This happens when the SW-Cs of F are mapped to ECUs that are connected to different buses, e.g. on ECU1 on Bus1 and on ECU2 on Bus2, see also [Task "Create](#page-197-3)

(a) Analysis 1: The bus load analysis describes the average use of the bus bandwidth. It therefore has to consider the additional traffic generated by the new communication. The bus load analysis must be applied to each bus affected by the new communication and requires the data size and the average timing of the PDUs/frames. The output of the analysis is the timing property [GENERIC PROPERTY Load](#page-161-3) obtained with the timing method [GENERIC METHOD Determine Load](#page-182-0) or specific for CAN buses the timing property [SPECIFIC PROPERTY Load \(CAN\)](#page-163-0) obtained with the timing method [SPECIFIC METHOD Determine Load \(CAN\).](#page-183-0) The bus load property is used to initially approve the traffic on each communication bus. The present value of the timing property load obtained for every single bus is compared to the maximum acceptable load on that bus. For typical requirements for the bus load see section [6.3.3.](#page-85-1) If the bus load exceeds, the com-

(b) Analysis 2: In order to validate the network after integrating the new communication, latency requirements have to be also verified on each bus for all PDUs/frames of the legacy and of the new traffic. The latency analysis applies timing methods to compute the timing properties of the PDUs/frames under the resource sharing protocol. The results of the analysis are timing

• response times (including the blocking times due to arbitration) of the PDUs/frames [GENERIC PROPERTY Latency](#page-166-0) obtained with the timing method [GENERIC METHOD Determine Latency](#page-187-0) or specific for CAN buses the timing property [SPECIFIC PROPERTY Response Time](#page-170-0) [\(CAN\)](#page-170-0) obtained with the timing method [SPECIFIC METHOD Determine](#page-191-0)

85 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

and the sender-receiver relation between the SW-Cs of F.

3. The [Timing Engineer](#page-24-0) carries out the following analysis steps:

munication is not schedulable.

[Response Time \(CAN\)](#page-191-0) or

• the jitter of the PDUs/frames.

properties such as:

consists of the following steps:

[Implementation".](#page-197-3)

Verify Timing

T Report

iming Analysis Report

«input»

«input»

Timing Requirements

1

1 1..\*

Timing Verification

«output» 1

The values of the timing properties are compared to the defined requirements and to the previous values of the timing properties. For typical re-

(c) Analysis 3: In case that the PDUs/frames associated to the new communication are routed by one or more gateways, the routing times are relevant for the end-to-end timing. The timing method [SPECIFIC METHOD Determine](#page-188-0) [Response Time \(Routing\)](#page-188-0) applied to the routed PDUs/frames provides the timing properties [SPECIFIC PROPERTY Response Time \(Routing\)](#page-169-0) due to routing engine. The routing response time is strongly connected to the memory resource requirements for buffering, which need to be considered, but are outside the scope of this document. The values obtained for these properties are compared to the defined requirements. For typical requirements

> Perform Timing Analysis

«output»

quirements of the PDU/frame response times see section [6.3.3.](#page-85-1)

of the routing times see section [6.3.3.](#page-85-1)

«output» 1

«output» 1

Create Implementation

Implementation

1 «input»

1«input»

«input»

<span id="page-85-2"></span>1 «input»

<span id="page-85-0"></span>**6.3.2 Alternative Scenario**

Functional Requirements 1

Functional Requirements with the new communication requirements

Timing Model

Main Scenario.

Create Timing Model

<span id="page-85-1"></span>**6.3.3 Performance/Timing Requirements**

Timing Model (updated)

The maximum load on each bus shall not exceed a certain bound.

0..1

0..1

«input»

**Figure 6.3: SPEM process model for ECU use case "Integration of new communication"**

At step #1 of the main scenario, if the new communication exceeds the size of the unused space in the existing PDUs/frames, new PDUs/frames are defined according to the timing parameters of the signals. The impact of the new traffic on the existing communication must be minimized. The methodology continues with Step 2 in the

86 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

«input»

Implementation (updated)

<span id="page-86-2"></span>For each frame/PDU, the worst-case response time shall not exceed a certain bound, for example given by the timing requirements. Typically, the cycle time of the frame is used as a bound on the worst-case response time. Otherwise there is a risk for data

Routing times in gateways have to be short. Typically, for each frame/PDU the routing time shall only contribute a minor part to the overall delay. The concrete value depends

<span id="page-86-0"></span>**6.4 NW use case "Design and configuration of a new network"**

way.

eters).

Scope: System Frequency: Rarely

<span id="page-86-1"></span>Goal In Context: Design and feasible integration of a (domain specific) network into existing automotive platform architecture. Possible variants:

Brief Description: Regarding an existing E/E automotive architecture consisting of several ECUs

87 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• New design of the (on-board network) (total automotive network)

connected via several legacy networks, it is required to design and to integrate a new designed network (e.g. our active steering example, compare see figure [1.2\)](#page-15-0). The new designed network shall be connected to the residual on-board network via a gateway (for instance to the body or the infotainment domain). Therefore the intra-communication within the new network and the inter-communication between different networks have to be considered. Further, this new network shall be stable extensible in a-priori predictable way, i.e. it shall be possible to analyze the network with respect to all present and future timing requirements. The new network implements communication protocols (e.g. CAN, LIN, Flexray, etc.) and possesses sufficient bandwidth to cover all communication requirements. The communication on the network is specified by a communication matrix containing the PDUs/frames/packages with their protocol specific parameters and the communication behavior (timing param-

• Replacement of an existing partial network by a new partial network under use of unaltered legacy ECUs (beside the network connectors). This network is connected to the residual on-board network by a gate-

loss.

on the specific functional requirements.

• The size of the communication signals (SW-C Template / GenericStruc-

• The residual on-board network including gateways and communication

• Maximum latency (e.g. response times, routing times) for each

Furthermore, a specification of the communication paradigm for the existing network controllers is defined, e.g. the CAN controller sends PDUs/frames with different identifiers via a queue (priority ordered or FIFO), while different instances of the same PDU/frame are sending via a register (always send the newest PDU instance). It is assumed that the current (residual) on-board

Additionally, a set of timing requirements is defined for the communication on

• The transmitter and receiver nodes / system mapping

• The PDU/frame/package timing/triggering

network configuration satisfies the timing requirements. Success End Condition: The communication on the new (partial) network was completely defined and

Failed End Condition: The new communication cannot be defined without violating at least one timing

**Table 6.3: Characteristic Information of NW UC "Design and configuration of a new net-**

A systematic approach for this use case is depicted in figure [6.4.](#page-89-2) This use case typically

1. The [E/E Architect](#page-22-2) chooses an appropriate network technology to fulfil the communication requirements of the new functions. The consequences for the residual system have to be considered because many ECUs should not be altered if

2. The [E/E Architect](#page-22-2) defines and/or designs the connection point(s) to the residual

3. The [E/E Architect](#page-22-2) connects the ECUs to the new network and partitions the func-

4. The [Network Data Engineer](#page-23-2) collects the data size and the timing requirement for

88 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

the communication according [Task "Collect Timing Requirements".](#page-197-2)

requirement of the on-board network.

Actor(s): [Timing Engineer,](#page-24-0) [Network Data Engineer,](#page-23-2) [E/E Architect](#page-22-2)

on-board network (via transparent gateways).

**work"**

<span id="page-87-0"></span>**6.4.1 Main Scenario**

possible.

consists of the following steps:

tions onto these ECUs.

the timing requirements of the on-board network are satisfied.

• Maximum load on each network

PDU/frame/package

Precondition: For the new communication following properties are defined:

tureTemplate).

• Required bandwidth

matrix

the network:

5. The [Network Data Engineer](#page-23-2) maps the new traffic according to the timing informa-

6. Depending on the sender/receiver relation it might be necessary to additionally

7. The [Timing Engineer](#page-24-0) creates an analyzable timing model using [Task "Create Tim-](#page-198-0)

8. Different types of model-based analysis [Task "Perform Model-Based Timing Anal-](#page-199-1)

(a) Analysis 1: Load analysis determines the average and the maximum use of the network bandwidth and the input buffers of the ECUs. The load analysis must consider the total traffic on the new partial network and on the legacy on-board network as well. Thus, the result of a load analysis, which applies a timing method [GENERIC METHOD Determine Load,](#page-182-0) is the timing property load [GENERIC PROPERTY Load.](#page-161-3) Specifically for CAN buses, the timing method [SPECIFIC METHOD Determine Load \(CAN\)](#page-183-0) provides as a result the timing property [SPECIFIC PROPERTY Load \(CAN\).](#page-163-0) The timing property load is used to initially approve the chosen function mapping and architecture and if the new infrastructure is sufficient to cover the communication requirements in general. The present value of the timing property load for every single network is compared to the maximum acceptable load

(b) Analysis 2: A detailed latency analysis of all PDUs/frames/packages and every communication relations on the networks is necessary. A timing method such as [GENERIC METHOD Determine Latency](#page-187-0) yields timing properties such as [GENERIC PROPERTY Latency](#page-166-0) and [GENERIC PROP-](#page-168-0)[ERTY Response Time](#page-168-0) or, specifically for CAN buses the timing property [SPECIFIC PROPERTY Response Time \(CAN\)](#page-170-0) obtained with the timing method [SPECIFIC METHOD Determine Response Time \(CAN\).](#page-191-0) Other timing properties such as the jitter or the blocking time are of interest and require corresponding timing methods. Every communication relation has to

(c) Analysis 3: For network traffic that is exchanged with other networks, the response time requirements for the complete communication event chain have to be considered. For all routers/gateways connected to the network the routing response times may be effected by the routing requirements for the new network. The timing method [SPECIFIC METHOD Determine Re](#page-188-0)[sponse Time \(Routing\)](#page-188-0) can be use to obtain the timing properties [SPECIFIC](#page-169-0)

[PROPERTY Response Time \(Routing\)](#page-169-0) to verify the network design.

9. Optimization of the design of the new network subject to the requirement to reduce resource needs, to increase system stability and robustness and to allow easily future extensions. A detailed description of the optimization process can

89 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

be found in [NW use case "Optimizing the communication timings".](#page-96-1)

tion and the transmitter/receiver relation.

[ing Model".](#page-198-0)

[ysis"](#page-199-1) shall be carried out:

for this network.

route PDUs/frame on several networks and gateways.

fulfil its corresponding latency requirement.

Verify Timing

Timing Requirements 1

Timing Analysis Report

«output» 1

1..\* «input»

«input»

Create Implementation

«output» 1

«output» 1

<span id="page-89-0"></span>**6.4.2 Performance/Timing Requirements**

used as a bound on the worst-case response time.

time shall not exceed 10% of the cycle time of the frame.

Functional Requirements

**network"**

network.

Scope: System Frequency: Regular

1

«input»

«input»

Implementation

Perform Timing Analysis

**Figure 6.4: SPEM process model for ECU use case "Design and configuration of a new**

For each frame/PDU, the worst-case response time shall not exceed a certain bound, for example given by the timing requirements. Typically, the cycle time of the frame is

Routing times in gateways have to be short. Typically, for each frame/PDU the routing

<span id="page-89-1"></span>**6.5 NW use case "Remapping of an existing communication link"**

This use case focuses on remapping an existing communication link within an existing

of an existing communication link.

<span id="page-89-3"></span>Goal In Context: Validate the communication on the network after reconsidering the mapping

Brief Description: Assuming an E/E automotive architecture that contains ECUs connected via

90 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

one or more buses, it is required to remap an existing communication link to a new resource within the network (e.g.mapping the motor control signal from CAN to FlexRay assuming that the electric motor is directly connected to FlexRay, see figure [1.2\)](#page-15-0). The buses within the network may implement different communication protocols (e.g. CAN, LIN, Flexray). The communication on each bus is specified by a communication matrix containing the PDUs/frames with their protocol specific parameters and the communication behavior (timing parameters, e.g. 10ms maximum latency for the motor control signal).

Timing Model

0..1

The maximum load on each bus shall not exceed a certain bound.

0..1

«input»

«input»

<span id="page-89-2"></span>Create Timing Model

AUTOSAR FO R24-11

Follow up with multiple optimization iterations until the design goals are meet.

«output» 1

Timing Verification Report

Precondition: The signals describing the communication link is known and included in the

defined a set of timing requirements:

munication frame.

quirements.

Actor(s): [Timing Engineer,](#page-24-0) [Network Data Engineer](#page-23-2)

**tion link"**

<span id="page-90-0"></span>**6.5.1 Main Scenario**

consists of the following steps:

communication link.

cation link after remapping is denoted Bus2.

• Maximum bus load on each bus

send the newest instance of the frame).

Success End Condition: The communication on the network after function remapping fulfils the timing

Failed End Condition: The communication on the network after function remapping cannot be defined without violating at least one timing requirement.

**Table 6.4: Characteristic Information of NW UC "Remapping of an existing communica-**

For the sake of clarity following notations are used: the communication link to be remapped is currently assigned to Bus1. The resource that will host the communi-

A systematic approach for this use case is depicted in figure [6.5.](#page-92-2) This use case typically

1. The [Network Data Engineer](#page-23-2) identifies the PDUs/frames on Bus1 assigned to the communication link. These must be transmitted on Bus2 after remapping the

2. The PDUs/frames assigned to the communication link and additionally required by other links on Bus1 must be routed on Bus2 after remapping the communication link to Bus2. Otherwise, in case that these PDU/frame are not required by

3. The PDU/frames moved or copied to Bus2 should preserve the parameters of the communication protocol defined for Bus1, in order to ensure the function

4. PDUs/frames required by the communication link at Bus2 and that are not originally sent by another sender on the Bus2 need to be routed/transmitted to Bus2.

91 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

other nodes at Bus1, one may decide to remove them from Bus1.

compatibility with the different architecture variants.

5. The [Timing Engineer](#page-24-0) carries out the following analysis steps:

requirements. The communication matrix needs to be updated.

communication matrix. Additionally, for the communication on the network is

• Maximum latency (e.g. response times, routing times) for each com-

Furthermore, the specification of the communication paradigm for the existing bus controllers is available. For example, the CAN controller sends CAN message frames with different identifiers via a queue (priority ordered or FIFO), while different instances of the same frame are sent via a register (always

It is assumed that the current network configuration satisfies the timing re-

<span id="page-91-0"></span>(a) Analysis 1: The bus load analysis describes the average use of the bus bandwidth. The analysis has to consider the additional traffic on Bus2 after remapping the communication link to Bus2. The analysis requires the data size and the average timing of the PDUs. The output of the analysis which applies a method [GENERIC METHOD Determine Load](#page-182-0) or, [SPECIFIC](#page-183-0) [METHOD Determine Load \(CAN\)](#page-183-0) for CAN buses, is the static bus load captured by a timing property [GENERIC PROPERTY Load](#page-161-3) or, [SPECIFIC](#page-163-0) [PROPERTY Load \(CAN\).](#page-163-0) The bus load property is used to initially approve the traffic on Bus2. Optionally, one can carry out bus load analysis on Bus1 to determine the freed performance slack after remapping the communication link to Bus2. The value of the timing property load obtained for every single bus is compared to the maximum acceptable load on that bus. For typical requirements for the bus load see section [6.5.2.](#page-92-0) If the bus load ex-

(b) Analysis 2: In order to validate the communication on the network after remapping the communication link to Bus2, the latency requirements of the PDUs/frames on Bus2 must be verified. The latency analysis of the PDUs/frames computes the timing properties of the PDUs/frames under the resource sharing protocol. The results of the analysis, which applies a timing method [GENERIC METHOD Determine Latency](#page-187-0) or [SPECIFIC METHOD](#page-191-0) [Determine Response Time \(CAN\)](#page-191-0) for CAN buses, are timing properties response times of the PDUs/frames such as [GENERIC PROPERTY Latency](#page-166-0) / [GENERIC PROPERTY Response Time](#page-168-0) or [SPECIFIC PROPERTY Re](#page-170-0)[sponse Time \(CAN\)](#page-170-0) in case of CAN buses. Other timing properties such as the jitter of the PDUs/frames or the blocking times due to arbitration are of interest and require corresponding timing methods. The values of the timing properties are compared to the specified requirements. For typical

requirements of the PDU/frame response times see section [6.5.2.](#page-92-0)

92 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

(c) Analysis 3: In case that the PDUs/frames required at Bus2 are routed by one or more gateways, the routing times are relevant for the end-to-end timing. The timing method [SPECIFIC METHOD Determine Response Time](#page-188-0) [\(Routing\)](#page-188-0) applied to the routed PDUs/frames provides the timing properties [SPECIFIC PROPERTY Response Time \(Routing\)](#page-169-0) due to routing engine. The routing response time is strongly connected to the memory resource requirements for buffering, which need to be considered, but are outside the scope of this document. The values obtained for these properties are compared to the specified requirements. For typical requirements of routing

ceeds the communication is not schedulable.

times see section [6.5.2.](#page-92-0)

Verify Timing

Perform Timing

**Figure 6.5: SPEM process model for ECU use case "Remapping of an existing commu-**

For each frame/PDU, the worst-case response time shall not exceed a certain bound, for example given by the timing requirements. Typically, the cycle time of the frame is

Routing times in gateways have to be short. Typically, for each frame/PDU the routing

This use case becomes applicable, if it becomes necessary to change the E/E-Topology or different options for E/E-Topologies need to be evaluated. The E/E-Topology impacts the timing behavior and it has to be verified with a timing analysis of the E/E-Topology, that all communication links affected by the topology change still

Since it can be difficult and costly to change the E/E-Topology at a late stage during development, especially if already produced hardware has to be replaced, it is good practice to use model-based timing analysis for the evaluation of E/E-Topology design options. Later on for the verification of small optimizations of an E/E-Topology, the

For defining the scope of the timing analysis and setting focal points for the timing model, it is important to understand how different topology changes impact the timing

93 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Timing Model

**nication link"**

<span id="page-92-2"></span>Create Timing Model

<span id="page-92-0"></span>**6.5.2 Performance/Timing Requirements**

used as a bound on the worst-case response time.

1 «input» «output» 1

fulfill their timing requirements.

behavior:

Create Implementation

«output» 1

Performe remapping of a communication link.

Implementation (updated)

0..1

0..1

The maximum load on each bus shall not exceed a certain bound.

time shall not exceed for example 10% of the cycle time of the frame.

<span id="page-92-1"></span>**6.6 NW use case "Changes of the E/E-Topology"**

timing analysis may be directly performed on the implementation.

«input»

«input»

Timing Model (updated)

Implementation

1 «input»

Analysis Timing Analysis

Report

«output» 1 1..\*

Timing Requirements 1

«input»

«input»

AUTOSAR FO R24-11

«output» 1

Timing Verification Report

<span id="page-93-0"></span>**6.6.1 Moving a single ECU**

ing all messages routed by the gateway.

<span id="page-93-1"></span>**6.6.2 Moving multiple ECUs**

<span id="page-93-2"></span>**6.6.3 Adding a network**

by the new routing requirements.

The simplest modification to the E/E-Topology is moving an ECU to another network. Motivation for this could be to move the ECU closer to a time critical communication partner or to reduce the routing requirements by placing the ECU on the same networks as most of its communication heavy communication partners. By move the ECU some communication path become shorter, but other will become longer. So it is important that all messages exchanged with this ECU still fulfill the latency timing requirements. On the other network the load can be increased by additional messages from the ECU routed through these networks, this can negatively impact the response time of already existing messages on these networks. The changed location can also impact routing paths, resulting in the traffic being routed through a previously unrelated network affecting it load and timings. The new routing paths can also affect the routing performance of gateways. It may increase the blocking time of message routed through the same ports and worst case can impact the routing performance of the whole gateway, affect-

Moving multiple ECUs to another network. The goal of this change can be to rebalanced the load of two networks. If there is a group of ECUs with heavy communication and on another network the load is still low. It can be on option to move the ECUs to this network. It has to be taken into account that the load will not only be increased by the communication between these ECUs but also the communication to other ECUs that now has to get routed through this network. The additional messages will impact the latency timing, jitter and blocking time for existing messages. And as described for

Adding a new network to the E/E-Topology. If the network load of one or more networks exceeds the maximum acceptable load or the load negatively impacts the response times on these networks, it may be required add an additional network to the E/E-Topology and move suitable ECU from these networks to the new network. The suitability of ECUs is determined by the communication requirements. The goal should be to place ECUs which exchange time critical or a lot of data on the same network. Assuming the new network is connected to the same gateway and the gateway is able to handle the additional routing effort easily, the overall timing performance will increase for the previously overloaded networks. This is the case, if the additional routing time at the gateways is smaller, than the blocking time was on the previously overloaded network. If the routing performance of the gateway is heavily affected by the change or the new network is located further away, requiring routing through other networks, the timing analysis will be more complex. It will need to be performed for all parts affected

94 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

the single ECU impact the timing from the new routing requirements.

<span id="page-94-0"></span>**6.6.4 Removing a network**

described above.

Scope: System Frequency: Rarely

<span id="page-94-1"></span>**6.6.5 Main Scenario**

consists of the following steps:

Removing a network from the E/E-Topology. If the currently available network resources are heavily under utilized, it can be an option to reduce the complexity and costs of the E/E-Topology by removing a network. The ECUs connected to this network need than to be connected to other networks. For ECUs with multiple network connections it may also be an option to re-route it traffic through the another network connection. If the removal of the network is done by merging one network into the other, the only impact on the routing will be the blocking time at the gateway port connecting the combined network. It can even decrease, if a lot of the traffic was between the merged networks. A part from this, only the combined network needs to be analyzed, to verify that all timing requirements are still met. If the ECUs from the removed are distributed to other networks or the traffic is routed through other connections, the new routing requirements can have a wide ranging impacts on the timing behavior as

Brief Description: Changing the E/E-Topology can have a wide influence on the timing behavior

Precondition: Description of the changed E/E-Topology with all ECUs and the networks

(always send the newest PDU instance).

• Maximum load all relevant networks

Failed End Condition: At least one timing requirement is violated by the changed E/E-Topology.

A systematic approach for this use case is depicted in figure [6.6.](#page-96-2) This use case typically

95 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

1. The [E/E Architect](#page-22-2) provides a design for the changed E/E-Topology.

**Table 6.5: Characteristic Information of NW UC "Changes of the E/E-Topology"**

changed E/E-Topology still fulfills all timing requirements.

of the communication. It has to be confirm through timing analysis, that the

connecting the ECUs. A specification of the routing strategies for the gateways connecting the networks is available. The communication paradigms for the used network controllers are specified, e.g. the CAN controller sends PDUs/frames with different identifiers via a queue (priority ordered or FIFO), while different instances of the same PDU/frame are sending via a register

Additionally, for the communication on the network a set of timing requirements

• Maximum latency (e.g. response times, routing times) for all relevant

<span id="page-94-2"></span>Goal In Context: Verify the feasibility of changes of the E/E-Topology.

is defined:

messages.

Success End Condition: The changed E/E-Topology fulfills all timing requirements.

Actor(s): [Timing Engineer,](#page-24-0) [Network Data Engineer,](#page-23-2) [E/E Architect](#page-22-2)

<span id="page-95-0"></span>2. The [Network Data Engineer](#page-23-2) maps the traffic according to the timing information

3. Depending on the sender/receiver relation it might be necessary to additionally

4. The [Network Data Engineer](#page-23-2) updates the routing tables for the changed E/E-

5. The [Timing Engineer](#page-24-0) updates timing model to match the changed E/E-Topology

(a) Analysis 1: The network load analysis describes the average use of the network bandwidth. The analysis has to consider the traffic on the networks affected by the changes to the E/E-Topology. The analysis requires the data size and the average timing of the messages. The output of the analysis which applies a method [GENERIC METHOD Determine Load,](#page-182-0) is the static network load captured by a timing property [GENERIC PROPERTY Load.](#page-161-3) The network load property is used to initially approve the traffic on the affected networks. It allows to verify that the maximum acceptable load is not exceeded on the changed networks or can show freed up resources on the networks. For typical requirements for the bus load see section [6.6.6.](#page-96-0) If the network load exceeds the constrains the changes to the E/E-Topology are

(b) Analysis 2: In order to validate the communication on the network after changes of the E/E-Topology, the latency requirements of all affected messages must be verified. The latency analysis of the messages computes the timing properties of the messages under the resource sharing protocol. The results of the analysis, which applies a timing method [GENERIC](#page-187-0) [METHOD Determine Latency,](#page-187-0) are timing properties of the messages such as [GENERIC PROPERTY Latency](#page-166-0) or [GENERIC PROPERTY Response](#page-168-0) [Time.](#page-168-0) Other timing properties such as the jitter of the messages or the blocking times due to arbitration are of interest and require corresponding timing methods. The values of the timing properties are compared to the specified requirements. For typical requirements of the messages response

(c) Analysis 3: Changes of the E/E-Topology impact the routing. The routing time analysis of the routed messages provides the delay values due to routing engines. These usually consist of buffering delay and arbitration delay. The results of the routing time analysis are the routing response times, the blocking times due to buffering and arbitration, or the memory requirements for buffering. The values obtained for these properties are compared to the specified requirements. For typical requirements of routing times see sec-

96 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

and the sender/receiver relation.

using [Task "Create Timing Model".](#page-198-0)

Topology.

not viable.

times see section [6.6.6.](#page-96-0)

tion [6.6.6.](#page-96-0)

route messages on several networks and gateways.

6. The [Timing Engineer](#page-24-0) carries out the following analysis steps:

Verify Timing

T Report

«input»

iming Analysis Report

1 «input»

1

Timing Requirements

Timing Verification

«output» 1

7. The [E/E Architect](#page-22-2) decides, if further optimizations of the design of the E/E-Topology are required. The optimization should be subject to the requirement to reduce resource needs, to increase system stability and robustness and to allow easily future extensions. A detailed description of the optimization process

> Perform Timing Analysis

«output» 1

can be found in [NW use case "Optimizing the communication timings".](#page-96-1)

Create Implementation

Implementation

Functional Requirements 1

1

Requirementsfor the changes of the E/E-Topology

Timing Model

Create Timing Model

<span id="page-96-0"></span>**6.6.6 Performance/Timing Requirements**

used as a bound on the worst-case response time.

«input»

<span id="page-96-2"></span>1 «input»

«input»

1 «input»

Timing Model (updated)

The maximum load on each bus shall not exceed a certain bound.

time shall not exceed for example 10% of the cycle time of the frame.

use cases in chapter [End-to-End Timing for Distributed Functions.](#page-63-0)

<span id="page-96-1"></span>**6.7 NW use case "Optimizing the communication timings"**

«output» 1

«output» 1

0..1

0..1

«input»

**Figure 6.6: SPEM process model for NW use case "Changes of the E/E-Topology"**

For each frame/PDU, the worst-case response time shall not exceed a certain bound, for example given by the timing requirements. Typically, the cycle time of the frame is

Routing times in gateways have to be short. Typically, for each frame/PDU the routing

Changing the E/E topology has a direct impact on the end-to-end timings. For more details on the verification of end-to-end timing requirements refer to the appropriate

The optimization of the communication timing properties is a generic use case, that can come up frequently during the design or maintenance of a communication network. It may be required within the context of other use cases (e.g. [NW use case "Remapping](#page-89-1) [of an existing communication link"\)](#page-89-1), if a new or updated design does not meet the timing

97 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

«input»

Implementation (updated)

<span id="page-97-2"></span>requirements, after identifying a timing violation or as a prerequisite to free up design

Based on the motivation to perform the optimization quantifiable goals must be defined. These optimization goals allow to measure the success of the changes performed for optimization. E.g. if the responsiveness of the system shall be increased, a lower

Brief Description: Based on timing requirements, while taking all timing constraints into account

Precondition: A set of timing requirements is defined for the communication on the network:

Optionally: Additional timing optimization goals are defined.

Success End Condition: The communication fulfils the timing requirements and optimization goals. Failed End Condition: The communication on the network is violating at least one timing requirement

**Table 6.6: Characteristic Information of NW UC "Optimizing the communication timings"**

A systematic approach for this use case is depicted in figure [6.7.](#page-98-1) This use case typically

1. The use case begins when the [Network Data Engineer](#page-23-2) becomes aware of timing violations or the need to add more functionality into an already heavily loaded

2. The [Timing Engineer](#page-24-0) analyzes the current system under the condition that lead to the timing violation or analyzes the current system and to find hot-spots. These are situations in the schedule, where either timing requirements (e.g. worst case response time or jitter) or resource consumption constraints (e.g. bus load limit)

3. Exploration of available options in order to relax the hot-spots. Often there are multiple option available to resolve an issue. E.g. if for a frame the worst-case response time is exceeded, a possible solution could be to increase the priority

98 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

or any optimization goal is not fulfilled.

• Maximum load on each network

the overall timing properties for a communication network is optimized.

• Maximum latency (e.g. response times, routing times) for each

Furthermore, a specification of the communication paradigm for the existing network controllers is defined, e.g. the CAN controller sends PDUs/frames with different identifiers via a queue (priority ordered or FIFO), while different instances of the same PDU/frame are sending via a register (always send the

response time for a certain message can be the optimization goal.

<span id="page-97-1"></span>Goal In Context: Remove timing violations or fulfilling timing optimization goals

PDU/frame/package

newest PDU instance).

are violated already or would be if more load was added.

Actor(s): [Network Data Engineer,](#page-23-2) [Timing Engineer](#page-24-0)

space for a modification.

Scope: System Frequency: Regular

<span id="page-97-0"></span>**6.7.1 Main Scenario**

system.

consists of the following steps:

Create Implementation

Create Timing Model

Timing Model (optimized)

Implementation (optimized)

«output» 1

«output» 1

<span id="page-98-2"></span>of the frame. Another option may be to improve the response time by reducing the bus load, if communication can be remapped to another communication link.

4. The [Network Data Engineer](#page-23-2) performs a trade-off analysis, to weight the different possibilities for the optimization of the timing and its impact on the system. Usually a modification comes with a cost attached. E.g. increasing the priority of a frame, results in decreased priority of other frames, which can causes an

5. The [Network Data Engineer](#page-23-2) decides for a modification and changes the timingmodel/the network configuration. The analysis may reveal timing issues due to the performance of the router/gateway, which may require the replacement with a more potent hardware or an optimization of the routing configuration (see:

6. The [Timing Engineer](#page-24-0) verifies the timing of the communication network by per-

7. The verification may reveals that the timing violations were not resolved, or that new timing violations were introduced. In this case, a new optimization iteration

can be started from step 3 using the Timing Analysis Report from step 6.

Verify Timing

**Figure 6.7: SPEM process model for ECU use case "Optimizing the communication tim-**

For each frame/PDU, the worst-case response time shall not exceed a certain bound, for example given by the timing requirements. Typically, the cycle time of the frame is

Routing times in gateways have to be short. Typically, for each frame/PDU the routing

99 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Timing Verification Report (for Optimization)

«output»

0..1

0..1

«input»

«input»

Timing Analysis Report (for Optimization)

«output» 1

<span id="page-98-0"></span>**6.7.2 Performance/Timing Requirements**

used as a bound on the worst-case response time.

Timing Requirements 1

«input»

1 «input»

«input»

«input»

The maximum load on each bus shall not exceed a certain bound.

time shall not exceed for example 10% of the cycle time of the frame.

increase in their response time.

[Scheduling and Sporadic Events\)](#page-119-0)

forming [Task "Verify Timing"](#page-200-1)

Perform Timing Analysis

Timing Model

**ings"**

0..1

1

<span id="page-98-1"></span>1

«input»

0..1 «input»

Implementation

<span id="page-99-0"></span>**6.8 NW use case "Derive timing properties of a message on a net-**

Timing properties of a message are of interest when creating a timing model or for

The timing properties can be acquired through timing analysis of an implementation of the network for which the timing model shall be created or by analyzing the timing of an implementation that is very similar. When acquiring timing properties from a reference implementation, it is important to note that the timing properties are usually influenced by other messages send on the same network segment. So not only the reference message of the analyzed implementation need to be similar, but also the other messages on the network segment. For messages with time deterministic behavior, for example frames from the static segment from the Flexray protocol or unconditional frames from the LIN protocol, the timing properties can be derived directly from the

verification of timing requirements for early design decisions.

Communication Matrix (see table [Communication Matrix](#page-201-2)).

[trix](#page-201-2)).

ties of a message on a network segment.

Scope: Network Segment Frequency: On request

**on a network segment"**

<span id="page-99-1"></span>**6.8.1 Main Scenario**

consists of the following steps:

<span id="page-99-2"></span>Goal In Context: Derive timing properties of a message on a network segment.

Success End Condition: All required timing properties of the message are known.

Actor(s): [Network Data Engineer,](#page-23-2) [Timing Engineer,](#page-24-0) [E/E Architect](#page-22-2)

2. Depending on wether the message is time deterministic or not:

Report (see table [Timing Analysis Report](#page-201-1)).

nication Matrix (see table [Communication Matrix](#page-201-2)).

Failed End Condition: At least one required timing property of the message is unknown.

Brief Description: Derive timing properties of a message from a timing analysis of a reference

Precondition: A Communication Matrix (see table [Communication Matrix](#page-201-2)) with all relevant information of the message is available.

**Table 6.7: Characteristic Information of NW UC "Derive timing properties of a message**

A systematic approach for this use case is depicted in figure [6.8.](#page-100-0) This use case typically

1. The [E/E Architect](#page-22-2) or [Timing Engineer](#page-24-0) requires information on the timing proper-

(a) The [Network Data Engineer](#page-23-2) derives the timing properties from the Commu-

(b) The [Timing Engineer](#page-24-0) derives the timing properties from the Timing Analysis

100 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

relevant scenarios for the message of interest.

implementation or Communication Matrix (see table [Communication Ma-](#page-201-2)

A Timing Analysis Report (see table [Timing Analysis Report](#page-201-1)) over all

**work segment"**

Timing Requirements (Message)

3. Optionally: The [Network Data Engineer](#page-23-2) adjusts the timing properties (e.g. add safety margins) to compensate for difference between the reference implemen-

> Derive Timing Properties

**Figure 6.8: SPEM process model for NW use case "Derive timing properties of a mes-**

101 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

«output»

1..\*

tation and the target system.

0..1

0..1

«input»

«input»

Timing Analysis Report (Network Segment)

> <span id="page-100-0"></span>Communication Matrix

**sage on a network segment"**

<span id="page-101-3"></span><span id="page-101-0"></span>**7 Timing for SW-Integration on ECU Level**

related to scheduling and/or execution times.

Typical terms used in this chapter are:

• CPU-Load , see section [9.6.](#page-161-0)

• Latency, see section [9.6.](#page-161-0)

• Interrupt Load, see section [9.6.](#page-161-0)

• Response Time, see section [9.6.](#page-161-0)

<span id="page-101-1"></span>**7.1 Platform Specific Terminology**

entity" (=core).

<span id="page-101-2"></span>this chapter.

This chapter outlines use cases relevant for software integration into a single ECU with respect to timing issues. Network related aspects are covered by chapter [6](#page-79-0) and have only an indirect impact on the timing on the ECU level. On the ECU level, the scheduling of tasks and interrupts together with the execution times of the various code fragments define the timing behavior of the overall software for this specific ECU. Depending on the scheduling and the execution times, given deadlines are met or missed. The use cases in this chapter help to solve problems or tasks which are

Although speaking of "ECU-level", it is important to bear in mind a single ECU can come with multiple processors each of which comes with its own scheduling. Even multiple cores on one processor are seen more and more often [\[16\]](#page-10-15). However, the principles in this chapter still remain valid and can be reflected on each "scheduling

Pending on the AUTOSAR platform used on the ECU the terminology to describe the software is different. To avoid doubled description for the Classic- and Adaptive Platform, we use generic terms as much as possible to describe the different use-cases. Table [7.1](#page-101-2) provides a mapping from generic term to platform specific term to help users of the different platforms understand the meaning behind the generic terms used in

BSW Module, SWC, CDD

Exclusive Area

**Generic Adaptive Classic** ECU Machine ECU

Schedulable Entity Thread Task, Interrupt

implementation will also contain code sections that are protected against parallel execution)

**Table 7.1: Mapping of generic terms to platform specific terms**

102 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Software Entity (SWE) Adaptive Application, Functional Cluster

Exclusive Area n.a. (not specified for AP, but the

• Execution Time (e.g.: CET, BCET, WCET..), see section [2.2](#page-29-0) and [9.6.](#page-161-0)

In the introduction a top-level-example for timing is given in figure [1.2](#page-15-0) on page [16.](#page-15-0) The ECU-level deals with a fragment of the top-level-example, namely the scheduling aspects and code execution aspects of the ECUs involved, see figure [7.1.](#page-102-0) The use

The example shows the scheduling and code execution of a CP ECU, but does not limit

**ICM**

**C**

**A**

**N**

T motor control <sup>5</sup>

TASK / ISR states over time

<span id="page-102-0"></span>**Figure 7.1: Focus of this chapter: scheduling and code execution time inside ECUs**

103 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**CAN**

T + T+ T+ T+ T 1 2 3 4 5 **< 30ms !**

yaw rate sensor

T1

T2

raw yaw rate

**Flexray**

T<sup>3</sup> required Ä angle

T4

**ASA**

the generality of tracing the usage of any compute resource on any platform.

<span id="page-102-2"></span><span id="page-102-1"></span>**7.2 Example**

TA

S

K

s / IS

R

s

cases of this chapter will refer to this example.

angle sensor electric motor

<span id="page-103-2"></span><span id="page-103-0"></span>**7.3 Overview of ECU Use Cases**

<span id="page-103-1"></span>which are listed in Table [7.2.](#page-103-1) Figure [7.2](#page-104-0) gives an overview.

Different phases/use cases in the development of a vehicle system shall be considered,

**Section Use Case Page** [7.4](#page-105-0) [ECU use case "Create Timing Model of the entire ECU"](#page-105-0) [106](#page-105-0) [7.5](#page-108-1) [ECU use case "Collect Timing Information of a SWE"](#page-108-1) [109](#page-108-1) [7.6](#page-110-1) [ECU use case "Derive timing properties of an executable entity"](#page-110-1) [111](#page-110-1) [7.7](#page-111-2) [ECU use case "Verification of Timing"](#page-111-2) [112](#page-111-2) [7.8](#page-113-0) [ECU use case "Debug Timing"](#page-113-0) [114](#page-113-0) [7.9](#page-116-0) [ECU use case "Optimize Timing of an ECU"](#page-116-0) [117](#page-116-0) [7.10](#page-118-0) [ECU use case "Optimize Scheduling"](#page-118-0) [119](#page-118-0) [7.11](#page-121-0) [ECU use case "Optimize Code"](#page-121-0) [122](#page-121-0) [7.12](#page-122-0) [ECU use case "Integrate a new function"](#page-122-0) [123](#page-122-0)

**Table 7.2: List of ECU specific use cases**

104 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

ECU

«ecu» **Verification of Timing**

«extend»

«ecu» **Optimize Code**

<span id="page-104-0"></span>**Figure 7.2: Use case diagram: Timing Analysis for ECU**

If not otherwise stated the following assumptions hold true for all use cases described

105 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

«ecu» **Optimize timing of an ECU**

«extend»

«ecu» **Debug Timing**

«extend»

«ecu» **Integrate a new function**

«ecu» **Derive timing properties of an executable entity**

«include»

«ecu» **Optimize Scheduling**

**:Software Component Developer**

<span id="page-104-1"></span>**7.3.1 Assumptions**

in this chapter:

For CP ECUs:

**:ECU Integrator**

**:Software Architect**

**:Timing Engineer**

«ecu» **Create Timing Model of the entire ECU**

«ecu» **Collect Timing Information of a SWE**

«includes»

This diagramcontains all relevant ECU uses-cases

AUTOSAR FO R24-11

**:Software Architect**

**:ECU Integrator**

**:Timing Engineer**

<span id="page-105-1"></span>1. The ECU Extract for a specific ECU is available including the ECU Extract con-

2. The VFB View (SW-C Template, hierarchy of SW-Cs) of all SW-Cs mapped onto

6. All required BSW modules are available including C source code, object files and

8. The contents of this chapter deal solely with the subject matter timing analysis. The assumption made is that any "system" subject to timing analysis is valid from

2. The Execution Manifest with all execution constrains described for all Adaptive Applications and Functional Clusters mapped onto the specific ECU is available.

3. All Adaptive Executables for the Adaptive Applications included in the ECU are

5. All Adaptive Applications the required Service Instance Manifests are available.

This section describes how to generate a timing model for a complete ECU. The difficulties to describe the use case in a unique manner are justified by the fact that since the OEM and the Tier1 use different abstraction levels and semantics, their views on this use case differ. Especially if they work during different phases in the development

Nevertheless, some basic assumptions are valid for all levels of granularity and all

In the context of the example shown in figure [7.1](#page-102-0) on page [103,](#page-102-0) the creation of timing model means to build up an abstract representation of the timing behavior of the ECU

As a matter of fact, the creation of a timing model of the entire ECU is one of the important steps to gain a complete system understanding. All other use cases can be

106 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-105-0"></span>**7.4 ECU use case "Create Timing Model of the entire ECU"**

4. The interaction takes place between one OEM and one tier1 supplier

5. All SW-Cs including C source code and object files are available.

1. The Machine Manifest for a specific ECU is available.

4. All Functional Clusters are fully configured.

tent for System Timing.

ECU configuration.

7. RTE can be generated

For AP ECUs:

available.

process, this effect is reinforced.

as the system under observation.

development phases.

the functional point of view.

the specific ECU is available.

3. SW-C descriptions are available

<span id="page-106-3"></span>seen as somehow connected use cases, since the existence of a timing model is a

A timing model of an ECU collects all timing data such as timing requirements [\(Task](#page-197-2) ["Collect Timing Requirements"\)](#page-197-2), timing measurements [\(SPECIFIC PROPERTY Execu](#page-175-1)[tion Time,](#page-175-1) [GENERIC PROPERTY Latency\)](#page-166-0) and also timing relevant configuration data (such as RTE or BSW configuration) and can be used in other use cases as well. Or in other words: Without the existence of a timing model it is hardly possible to handle

Depending on the development phase, the timing model can be based mainly on assumptions and requirements (requirement timing model) or mainly based on measurements and existing configuration information. Ideally, both views are accessible in one

<span id="page-106-2"></span>Goal In Context: Collect all relevant timing information for a selected ECU or rather

Brief Description: Collect all relevant timing information for an ECU and create a timing model of the entire ECU

Precondition: Knowledge about basic functionality of the ECU and basic un-

**Table 7.3: Characteristic Information of ECU UC "Create Timing Model of the entire ECU"**

A systematic approach for this use case is depicted in figure [7.3](#page-107-0) for the classic platform

1. The [ECU Integrator](#page-22-3) and [Software Architect](#page-23-3) provide all available timing data for the specific ECU [\(Task "Collect Timing Requirements",](#page-197-2) [SPECIFIC PROPERTY](#page-175-1)

3. The [Timing Engineer](#page-24-0) adds the retrieved timing data to timing model [\(Task "Create](#page-198-0)

4. The use case ends with ECU timing model. The timing information will be usable

107 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

for further work, e.g. [Task "Perform Model-Based Timing Analysis".](#page-199-1)

the application domain

Actor(s): [ECU Integrator,](#page-22-3) [Software Architect,](#page-23-3) [Timing Engineer](#page-24-0)

and in figure [7.4](#page-107-1) for the adaptive platform. The following steps typically apply:

Failed End Condition: E.g. timing information cannot be collected

2. The [Timing Engineer](#page-24-0) checks the collected data.

Success End Condition: Timing Model is created and reflects all timing information

derstanding about the functional requirements of the ECU and

timing model

precondition in order to execute the steps in other use cases.

the following use cases.

<span id="page-106-0"></span>**7.4.1 Characteristic Information**

Scope: ECU Frequency: On request

<span id="page-106-1"></span>**7.4.2 Main Scenario**

[Execution Time\)](#page-175-1).

[Timing Model"\)](#page-198-0).

model.

Create Timing Model

Create Timing Model

<span id="page-107-0"></span>*(from UC Timing Analysis for ECU)*

<span id="page-107-1"></span>*(from UC Timing Analysis for ECU)*

**ECU AP"**

«ecu» **Collect Timing Information of a SWE**

**ECU CP"**

Timing Model SWE

Timing Requirements

Machine Manifest

1

1..\*

1..\*

1

«input»

«input»

**Figure 7.4: SPEM process model for ECU use case "Create Timing Model of the entire**

108 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

«input»

«input»

Execution Manifest

Timing Model SWE

ECU Extract

1

1..\*

1

1

«input»

«input»

**Figure 7.3: SPEM process model for ECU use case "Create Timing Model of the entire**

«input»

«input»

ECUConfiguration Values

Timing Requirements

«ecu» **Collect Timing Information of a SWE** AUTOSAR FO R24-11

Timing Model ECU

Timing Model ECU

«output» 1

«output» 1

<span id="page-108-5"></span>An appropriate tool chain is required. Such a tool chain must be able to import and export the artifacts generated from different tools during the complete development

Due to the different levels of granularity and different phases different scenario extensions are possible. In concrete cases the [Timing Engineer](#page-24-0) must choose the matching

In section [7.4,](#page-105-0) the creation of a timing model is described. Collecting timing information is required in order to build up a timing model. In this use case, collecting timing information of a specific SWE is described. For the example shown in figure [7.1](#page-102-0) on page [103,](#page-102-0) this could mean getting information about a specific SWE inside the ECU "ASA", e.g. its maximum execution time [\(SPECIFIC PROPERTY Execution Time\)](#page-175-1).

<span id="page-108-1"></span>**7.5 ECU use case "Collect Timing Information of a SWE"**

<span id="page-108-4"></span>Goal In Context: Collect all relevant timing information of a selected SWE

Success End Condition: Timing Model is created and reflects all timing information

**Table 7.4: Characteristic Information of ECU UC "Collect Timing Information of a SW**

A systematic approach for this use case is depicted in figure [7.5.](#page-109-0) The following steps

1. The use case begins when the responsible [Software Architect](#page-23-3) begins the collection of timing information which is usually triggered by the request of the [ECU](#page-22-3)

2. The [Software Architect](#page-23-3) collects all available timing data for the specific SWE.

109 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• Some estimation about previous and similar project, methods, see section

Brief Description: Collect all relevant timing information for a SWE

Precondition: Knowledge about basic functionality of the SWE

Failed End Condition: E.g. timing information cannot be collected Actor(s): [Software Architect,](#page-23-3) [Timing Engineer](#page-24-0)

Scope: SWE for a specific target

cycle.

scenario.

**Entity"**

<span id="page-108-3"></span>**7.5.2 Main Scenario**

[Integrator](#page-22-3)

[9.7](#page-176-0)

typically apply:

<span id="page-108-0"></span>**7.4.3 Alternative Scenario**

<span id="page-108-2"></span>**7.5.1 Characteristic Information**

Frequency: On request

<span id="page-109-1"></span>• Runtime measurements on runnable level and below, methods, such as Processor-In-The-Loop Simulation (PIL) or Static Worst Case Execution

• Timing requirements for this SWE [\(Task "Collect Timing Requirements"\)](#page-197-2)

• The following methods can be used to collect relevant properties (e.g. [GENERIC PROPERTY Load,](#page-161-3) Interrupt Load, [SPECIFIC PROPERTY Ex-](#page-175-1)

3. The [Timing Engineer](#page-24-0) adds the retrieved timing data to timing model (part of [Task](#page-198-0)

4. The use-case ends with SWE timing information. The timing information will be

0..1

«input»

«input»

Timing Analysis Report

0..1

**Figure 7.5: SPEM process model for ECU use case "Collect Timing Information of a**

110 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

«output»

«output»

1

1

Functional Requirements SWE

Timing Requirements SWE

Time Analysis see section [9.7](#page-176-0)

**–** Trigger events

**–** Execution orders

**–** Scheduling Analysis

**–** Scheduling Simulation

Perform Model-Based Timing Analysis

Perform Implementation-Based Timing Analysis

usable for SWE integration in the overall system.

**–** Latencies

**–** Jitters

**–** Tracing

["Create Timing Model"\)](#page-198-0).

Timing Model

**SWE"**

<span id="page-109-0"></span>1 «input»

1 «input»

Implementation

based on functional requirements, for instance

**–** Relations to safety-relevant requirements

[ecution Time,](#page-175-1) [GENERIC METHOD Determine Latency\)](#page-187-0)

AUTOSAR FO R24-11

Timing Model SWE

Create Timing Model (SWE)

1 «input» «output» 1

<span id="page-110-0"></span>**7.5.3 Alternative #1 Scenario**

specific phase in time.

**tity"**

**cutable entity"**

<span id="page-110-3"></span>**7.6.2 Main Scenario**

consists of the following steps:

At step #2 of the main scenario the sub-steps can be carried out in arbitrary order or might be skipped. The justification for skipping can be missing information at this

<span id="page-110-1"></span>**7.6 ECU use case "Derive timing properties of an executable en-**

In section [7.4,](#page-105-0) the creation of a timing model is described. Collecting timing information is required in order to build up a timing model. Obtaining timing properties of an executable entity poses many challenges. The timing properties can be strongly influenced by the target platform and the compiler, which can make it difficult to reuse measurements. Additionally increasing complexity in CPU architectures make it difficult to measure or calculate the timing properties. E.g. features like branch prediction cause the same code to have varying runtimes or because of pipelining the instruction

Brief Description: Derive timing properties of an executable entity from a Timing

Precondition: A working implementation containing the executable entity of in-

**Table 7.5: Characteristic Information of ECU UC "Derive timing properties of an exe-**

A systematic approach for this use case is depicted in figure [7.6.](#page-111-4) This use case typically

1. The use case begins when the responsible [Software Architect](#page-23-3) begins the collection of timing information. E.g. for the creation of a timing model of the ECU.

2. The [Software Architect](#page-23-3) determines the test conditions under which the required timing properties of the executable entity can be observed. E.g. for acquiring the

111 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Report (see table [Timing Analysis Report](#page-201-1))

Success End Condition: Timing properties of the executable entity have been obtained Failed End Condition: Timing properties cannot be derived from the Timing Analysis

Analysis Report (see table [Timing Analysis Report](#page-201-1)).

order has to be considered when calculating the runtime.

<span id="page-110-4"></span>Goal In Context: Derive timing properties of an executable entity

Scope: Executable entity on a specific target platform

terest.

Actor(s): [Software Architect,](#page-23-3) [Timing Engineer](#page-24-0)

<span id="page-110-2"></span>**7.6.1 Characteristic Information**

Frequency: On request

<span id="page-111-6"></span>WCET of an executable entity, the [Software Architect](#page-23-3) needs to determine the test

3. The [Timing Engineer](#page-24-0) uses the test conditions to execute [Task "Perform](#page-199-0)

4. With the Timing Analysis Report (see table [Timing Analysis Report](#page-201-1)) the [Software Architect](#page-23-3) can perform [Task "Derive Timing Properties"](#page-198-1) to obtain the tim-

Report

**Figure 7.6: SPEM process model for ECU use case "Derive timing properties of an exe-**

It may not be feasible to determine the test conditions under which the required timing properties can be observed. In this case it is an option to use Fuzzing during the timing analysis. This does not guaranty that the correct test conditions are meet and

In the early stages of development for a new target platform, the hardware or an emulator for the hardware may not be available. In this case an alternative platform can be used for the timing analysis and a correction factor can be applied to acquire estimates

In this use case the objective is that this system satisfies a given set of timing con-

112 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

the derived timing properties should only be seen as estimates.

<span id="page-111-2"></span>**7.7 ECU use case "Verification of Timing"**

<span id="page-111-5"></span>Goal In Context: Verify the timing of a defined system

straints, for example "from sensor to actuator".

<span id="page-111-3"></span>**7.7.1 Characteristic Information**

<span id="page-111-4"></span>«output» <sup>1</sup> «output» <sup>1</sup> <sup>1</sup> «input» <sup>1</sup> «input»

Derive Timing Properties

conditions, which cause the executable entity to execute its critical path.

[Implementation-Based Timing Analysis".](#page-199-0)

ing properties of the executable entity.

Implementation Timing Analysis

**cutable entity"**

<span id="page-111-0"></span>**7.6.3 Alternative Scenario 1**

<span id="page-111-1"></span>**7.6.4 Alternative Scenario 2**

of the timing properties.

Perform Implementation-Based Timing Analysis

AUTOSAR FO R24-11

ECU Timing

Brief Description: Verify the timing to ensure the functionality of the system and that

• response time analysis • schedulability analysis

the system model granularity.

cess priorities

tion in chapter [6](#page-79-0)

satisfied.

Actor(s): [ECU Integrator,](#page-22-3) [Timing Engineer](#page-24-0)

<span id="page-112-0"></span>**7.7.2 Main Scenario**

typically apply:

system model.

Precondition: The following preconditions must be fulfilled to execute the described use-case on the level of ECU:

description is available.

of timing analysis are valid.

Success End Condition: Timing analysis indicates that the timing constraints are fulfilled in

Failed End Condition: Neither of the applied timing analysis methodologies indicate that

**Table 7.6: Characteristic Information of ECU UC "Verification of timing"**

A systematic approach for this use case is depicted in figure [7.7.](#page-113-1) The following steps

113 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Frequency: Whenever the decision has been taken to verify the timing of the

• runtime measurement comparison

e.g.:

can be:

Scope: ECU

all given timing constraints are fulfilled. The verification of the timing can be conducted via various timing analysis methodologies,

The selection of timing analysis method depends on the demanded level of accuracy and the type of timing constraint that should be verified. The timing model, describing the necessary timing behavior of a functionality, can vary as well depending on

existing system. Exemplary triggers to start the timing verification

• modification of the internal behavior of a SWE

• adding, removing or modifying the SWE to ECU mapping

• reconfiguration of the system schedule e.g. changing pro-

• updating the bus communication, see for further informa-

• The the software configuration of the ECU is valid and its

• The SWE that are mapped to the ECU which is the subject

• Definition of relevant timing constraints, which should be

• Timing model adapted to the granularity of the available

all system states. All relevant documentation has been updated.

all timing constraint are satisfied. Timing measurement comparison indicates that at least one timing constraint is violated.

<span id="page-113-2"></span>1. The use-case begins with the decision to execute [Task "Perform Model-Based](#page-199-1) [Timing Analysis"](#page-199-1) or [Task "Perform Implementation-Based Timing Analysis"](#page-199-0) for a specific system. This is usually done after modifying the SWE behavior or

2. The [Timing Engineer](#page-24-0) of the UC conducts timing analysis as described in section

3. The [Timing Engineerr](#page-24-0) executes the [Task "Verify Timing"](#page-200-1) and concludes whether all timing constraints are fulfilled (e.g [GENERIC PROPERTY Load,](#page-161-3) [SPECIFIC](#page-175-1) [PROPERTY Execution Time,](#page-175-1) [GENERIC METHOD Determine Latency,](#page-187-0) Interrupt

4. If all constraints are fulfilled, the [ECU Integrator](#page-22-3) approves the work products as

• the Timing Analysis Report (see table [Timing Analysis Report](#page-201-1))

Timing Requirements

**Figure 7.7: SPEM process model for ECU use-case "Verification of Timing"**

Whenever an ECU shows sporadic system crashes, data inconsistencies or unexpected overload scenarios, delays or jitters, a timing issue could be the cause of the problem. Tracking the problem down with conventional debug methods can be very painful and time consuming. This is also true even if a certain problem is very obvi-

Before any problem can be *solved*, it has to be understood. This is what timing debugging is about: understanding a timing problem that is present on a real ECU. Once

114 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

«output»

«output»

1

1

In case at least one constraint is violated, the typical procedure is described in

1

«input»

Verify Timing

1..\* 1 «input»

Timing Analysis Report Timing Verification Report

«output»

• the Timing Model and Timing Requirements Document (TIMEX extract) (see

changing the system configuration.

Load) or at least one is violated.

valid. Approved work products are:

table [Timing Model](#page-201-3))

[ECU use case "Debug Timing".](#page-113-0)

Perform Implementation-Based Timing Analysis

> <span id="page-113-1"></span>Perform Model-Based Timing Analysis

<span id="page-113-0"></span>**7.8 ECU use case "Debug Timing"**

[9.7](#page-176-0)

Implementation

1 «input»

1 «input»

ously related to timing.

Timing Model

the problem is understood, the solution finding and solving follows, see section [7.9](#page-116-0) [ECU use case "Optimize Timing of an ECU"](#page-116-0) on page [117.](#page-116-0) This use case focuses on debugging the timing of a single ECU, e.g. the ASA shown in figure [7.1](#page-102-0) on page [103.](#page-102-0)

<span id="page-114-2"></span>Goal In Context: Understand a (timing) problem and isolate the cause of the prob-

Brief Description: Using dedicated timing debugging methods (see chapter [9\)](#page-147-0), de-

Success End Condition: Problem understood, cause of the problem isolated. Artifacts: set

• problem not understood or

**Table 7.7: Characteristic Information of ECU UC "Debug Timing"**

A systematic approach for this use case is depicted in figure [7.8.](#page-115-0) The following steps

1. The use case begins when the [ECU Integrator](#page-22-3) is confronted with a timing problem or a problem that directly affects the timing behavior on a real ECU [\(Task "Create](#page-197-3)

2. The [Test Engineer](#page-24-1) sets up a test environment in which timing debugging can take

115 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

(a) If the failure cause can be provoked in a reliable manner use the real system

• Obtain as much information about the environment and circumstances of the timing problem from the original reporter, e.g. log files, telemetry,

describing the problem, e.g. schedule traces

• problem is not caused by faulty timing or

ous occurrences not sufficiently analyzable.

Frequency: Whenever a not trivial problem is detected in the ECU.

Actor(s): [Timing Engineer,](#page-24-0) [ECU Integrator,](#page-22-3) [Test Engineer](#page-24-1)

for timing debugging (step [DTdudtam](#page-115-1)).

(b) If it can't an iterative approach is necessary:

HW and SW data sheets.

bug a problem and find out, if it is a timing problem. If so, track down the cause of the problem so that it is completely understood. This makes solving the problem possible in a next step.

of test conditions that can reproduce the problem, documentation

• problem is not reproducible or based on the data of previ-

<span id="page-114-0"></span>**7.8.1 Characteristic Information**

Scope: ECU

Failed End Condition:

<span id="page-114-1"></span>**7.8.2 Main Scenario**

[Implementation"\)](#page-197-3).

typically apply:

place.

Precondition: A running system

lem.

• Build a test setup and define the set of test conditions based on this

• Run tests to provoke the failure cause. If this succeeds, continue with

• If the failure cause could not (yet) be provoked, get more information

• Analyze and minimize the differences between your test setup and the

• If time, money or other budgets for the analysis are depleted exit the use case and either report 'could not reproduce (CNR)' or continue with step Ishikawa diagram (see step [Ishikawa diagram](#page-115-2), not recommended).

• Otherwise continue with step 'Run tests to provoke the failure cause'.

3. If the iterative approach fails but CNR is not accepted by one or more stakeholders create theoretical failure models using the data of previous occurrences [\(Task](#page-199-0) ["Perform Implementation-Based Timing Analysis"\)](#page-199-0) and techniques like Ishikawa diagrams (also called fishbone diagrams). This approach incurs a huge amount of work and little focus on the (as yet unknown) failure cause. It should be con-

4. The [Timing Engineer](#page-24-0) and [ECU Integrator](#page-22-3) debug and analyze the timing behavior to identify the cause of the problem. Dedicated timing analysis methods (e.g. trace-based, see [Task "Perform Implementation-Based Timing Analysis"\)](#page-199-0)

6. In a next step, the problem can be fixed using the set of test conditions that can

Timing Analysis Report

*(from UC Timing Analysis for ECU)*

«ecu» **Optimize timing of an ECU**

reproduce the failure (see [ECU use case "Optimize Timing of an ECU"\)](#page-116-0).

«output» 1

**Figure 7.8: SPEM process model for ECU use case "Debug Timing"**

116 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

real environment in which the timing problem occured.

information.

step [DTdudtam](#page-115-1).

from the original reporter.

sidered a last resort if CNR is not acceptable.

<span id="page-115-1"></span>and section [9.7\)](#page-176-0) can be used for this purpose.

Perform Implementation-Based Timing Analysis

<span id="page-115-2"></span>modify the conditions for timing analysis until timing problem can be observed

5. Isolate the problem.

Implementation

Set of Test Conditions

<span id="page-115-0"></span>1

1 «input»

«input»

<span id="page-116-3"></span><span id="page-116-0"></span>**7.9 ECU use case "Optimize Timing of an ECU"**

have been identified and now need to be patched.

Different performance key indicators are possible:

• reduce number of scheduling interrupts

load)

[Code".](#page-121-0)

• reduce waiting times

See also chapter timing properties [9.](#page-147-0)

<span id="page-116-1"></span>**7.9.1 Characteristic Information**

Scope: ECU

• minimize systematically response times, jitters etc.

mized

fied

(timing-model)

• reduce number of preemptions (and thus reduce OS overhead)

• reduce number of migration (and thus reduce migration overhead)

The main idea behind this use-case is to optimize the timing behavior of a working ECU. Sometimes the resource consumption is higher than expected or it is required to integrate further SW-C into the ECU. Optimization is also requiered if timing problems

• load balancing (distribute load on time axis, load balancing over different cores)

• reduce resource consumption (inter-core communication, memory (buffer sizes),

Sub-use-case(s): [ECU use case "Optimize Scheduling"](#page-118-0) and [ECU use case "Optimize](#page-121-0)

<span id="page-116-2"></span>Goal In Context: Remove timing violations (optimize resource consumption, data

Brief Description: Based on timing requirements, while taking all timing constraints

Frequency: Whenever a timing violation is detected in the ECU, an additional

Precondition: A running system and/or ideally a useful system description

117 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

consistency, reduce jitter,..) or minimize resource consumption

into account the overall timing architecture for an ECU is opti-

functionality is added/expected or existing functionality is modi-

<span id="page-117-1"></span>Success End Condition: Found a better solution which fulfills all timing and resource re-

• Updated Timing model

• New Schedule

• Optimized code

• New memory layout

• New compiler options

• New code generator options

**Table 7.8: Characteristic Information of ECU UC "Optimize Timing of an ECU"**

A systematic approach for this use case is depicted in figure [7.9.](#page-118-3) The following steps

1. The use case begins when the [ECU Integrator](#page-22-3) becomes aware of timing violations or the need to add more functionality into an already heavily loaded system. This can be conducted after executing [Task "Perform Implementation-Based Tim-](#page-199-0)

2. Analyze the current system (verify the timing of the system, see [ECU use case](#page-113-0) ["Debug Timing"\)](#page-113-0) and find hot-spots . These are situations in the schedule, where either timing requirements or resource consumption constraints are violated al-

4. Analysis of available options in order to relax the hot-spots. These options can include modification of the scheduling configuration by [ECU use case "Optimize](#page-118-0) [Scheduling"](#page-118-0) and/or code optimization in [ECU use case "Optimize Code".](#page-121-0) For

5. The [ECU Integrator](#page-22-3) performs a trade-off analysis to weight the different possibil-

6. The [ECU Integrator](#page-22-3) decides for a modification and changes the timing-model/the

7. The [Timing Engineer](#page-24-0) validates the timing of the ECU by doing [Task "Verify Timing"](#page-200-1)

118 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

ities for the optimization of the timing and its impact on the system

facts:

Actor(s): [Timing Engineer,](#page-24-0) [ECU Integrator](#page-22-3)

Failed End Condition: No solution found

[ing Analysis"](#page-199-0) and [Task "Verify Timing".](#page-200-1)

ready or would be if more load was added.

3. Definition of the optimization goal(s) on a per hot-spot basis.

each option, continue with the corresponding use case.

<span id="page-117-0"></span>**7.9.2 Main Scenario**

code of the system.

8. Verification against optimization goal

typically apply:

quirements (even with additional functionality if applicable). Arti-

Create Implementation

Create Timing Model

Timing Model (optimized)

«output» 1

«output» 1

Implementation (optimized)

Verify Timing

**Figure 7.9: SPEM process model for ECU use-case "Optimize Timing of an ECU"**

The main idea behind this use case is the optimization of an existing schedule of a working ECU with a defined goal such as "remove local overload" or "reduce response

Brief Description: Find a modified schedule configuration which fulfills the goal with-

Frequency: Whenever a timing violation is detected in the ECU, an additional

Precondition: A running system and/or ideally a useful system description

Success End Condition: Found a modified schedule configuration which fulfills the goal

• Updated Timing model

**Table 7.9: Characteristic Information of ECU UC "Optimize Scheduling"**

119 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

without causing new timing violations. Artifacts:

out causing new timing violations or violates resource constraints

functionality is added/expected or existing functionality is modi-

• New Schedule, better than the original schedules with respect to a specific timing properties, see chapter [9.6](#page-161-0)

«input»

«input»

1 «input»

Timing Verification Report (for Optimization)

«output»

0..1

0..1

«input»

«input»

Timing Analysis Report (for Optimization)

<span id="page-118-0"></span>**7.10 ECU use case "Optimize Scheduling"**

<span id="page-118-4"></span>Goal In Context: Fulfill predefined optimization goal

fied

Actor(s): [Timing Engineer,](#page-24-0) [ECU Integrator](#page-22-3)

This use-case typically consists of the following steps:

Failed End Condition: No solution found

<span id="page-118-2"></span>**7.10.2 Main Scenario**

(timing-model)

1

1

Timing Requirements «input»

1

Perform Implementation-Based Timing Analysis

<span id="page-118-3"></span>Perform Model-Based

<span id="page-118-1"></span>**7.10.1 Characteristic Information**

Scope: ECU

«output»

«output»

Timing Analysis Timing Model

1 «input»

time of task xyz".

1

1 «input»

Implementation

<span id="page-118-5"></span>1

1. The use-case begins when the [ECU Integrator](#page-22-3) is confronted with a certain opti-

2. Analysis of available options. Depending on the platform different options to mod-

• For CP e.g. modification of the runnable to task mapping, the runnable sequence/order inside tasks, the allocation of task to different cores, the partitioning of tasks into smaller entities for load balancing, the change of

• For AP e.g. the constrains in the Execution Manifest for a Thread can be relaxed to give the Scheduler more freedom on using the computational resources or add additional constrains to the Execution Manifest to guaranty computational resources for a Thread to achieve a desired response time. For multi-threaded Applications adjusting the scheduling may require

3. The [ECU Integrator](#page-22-3) performs a trade-off analysis to weight the different possibilities for the optimization of the schedule and its impact on the system [\(Task "Verify](#page-200-1)

4. The [ECU Integrator](#page-22-3) decides for a solution and modifies the timing-model/code of

5. The [Timing Engineer](#page-24-0) verifies the timing of the ECU by conducting response time analysis, scheduling analysis or measurements [\(Task "Perform Model-Based](#page-199-1) [Timing Analysis"](#page-199-1) or [Task "Perform Implementation-Based Timing Analysis"\)](#page-199-0)

A challenge when optimizing the scheduling strategy is dealing with sporadic events. This is especially challenging for ECU that need to handle large numbers of sporadic event and also implement functions requiring real time behavior with high timing accuracy (e.g. a gateway that needs to process large numbers of reception event and transmission confirmation events from various networks and also implement a time

A the beginning the timing relevant properties of the sporadic events need to be ana-

• Maximum number of sporadic events in certain time intervals. Since for periodic sampling the time interval is an optimization parameter, it is advantages to have

120 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• Execution time of schedulable entities triggered by sporadic events

• Inter-Arrival Time of sporadic events (average and worst-case)

6. Verification against optimization goal [\(Task "Verify Timing"\)](#page-200-1)

mization goal regarding the scheduling

priorities/offsets/recurrences of tasks

to change its implementation.

<span id="page-119-0"></span>**7.10.3 Scheduling and Sporadic Events**

lyzed. The following properties should be determined:

[Timing"\)](#page-200-1)

the system.

synchronization master).

ify the scheduling are available:

an analysis function that can determine the number of event for any given time

In general interrupt service routines should have minimal execution time, to reduce the impact on the schedulers behavior. For functions that require a very high timing accuracy, it may be required to disable interrupts for its execution. The interrupt lock

Rare sporadic events can be handled by polling the event status from a periodic function, in case the response time requirement is not very strict. If a faster response time is required, the scheduler can be notified about the occurrence of the event in the interrupt service routine and then schedule schedulable entities for processing the event. In both cases processing of the event can be incorporated in the scheduling strategy and optimized by assigning priorities. Only if very fast reactions to events are required, should the reaction be implemented in the interrupt service routine. In this case it has to be verified, that the timings of the other schedulable entities are not

A general approach to deal with bursts of sporadic events, is to buffer the events and process the events deferred in periodic schedulable entities. The timing behavior is impacted by the buffer size, buffering strategy and the processing period. It should be noted, that buffer size is also limited by the available memory resources, which need to be considered, but are outside the scope of this document. If only the latest event is relevant and it is acceptable to miss some events, a last-is-best buffering strategy can be used, which requires only a single buffer entry. If all events are important, the buffer needs to be able to hold all events that can occur during a processing period. Increasing the processing period reduces the CPU load, but increases duration of processing blocking schedulable entities with lower priority and increases the response time for processing the events. For low priority events it is possible to schedule the processing with low priority with and a long period, to minimize the impact on other

Buffering of events also allows to implement more sophisticated priority schemes. Technical limitations cause interrupts to always be executed with a defined order. Even if the interrupts have the same priority configured, will the order be fixed, in which these interrupts are processed. This can result in long response times for interrupts, that come late in the processing order. By buffering the interrupt events, it is possible to implement other priority schemes like round robin, to achieve more equally distributed

121 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

time should be very short and only be used for critical section.

invalidated by the occurrence of such an interrupt event.

interval.

schedulable entities.

response times for different interrupt events.

<span id="page-121-4"></span><span id="page-121-0"></span>**7.11 ECU use case "Optimize Code"**

<span id="page-121-1"></span>**7.11.1 Characteristic Information**

Scope: ECU

Failed End Condition: No solution found

This use-case typically consists of the following steps:

of time spent time spend in an Exclusive Area.

implementing a different algorithm

<span id="page-121-2"></span>**7.11.2 Main Scenario**

aspects

Since the code and the deployment of code has a huge impact on timing, different optimization activities can be performed. The scope of the optimization can be different (memory, run-time, safety, re-usability, easy to understand, etc.), however in the scope of this document, the optimization scope is limited to timing effects. But it has to take into account, that such timing optimization influence other aspects of the system, such as memory or re-usability and that such optimization is constrained by safety or security

<span id="page-121-3"></span>Goal In Context: Optimize the code with respect to timing. Typically: minimize the WCET, the average execution time or both. Brief Description: Based on timing requirements optimize the overall timing archi-

Precondition: Code available (ideally compilable, linkable and executable on

• New code generator options

**Table 7.10: Characteristic Information of ECU UC "Optimize Code"**

1. The use case begins when the [Software Component Developer](#page-24-2) determines to optimize a certain code fragment (a schedulable entity, a function or part of a function) usually after doing either [Task "Perform Model-Based Timing Analysis"](#page-199-1)

2. Definition of optimization goals, e.g. reduction of core execution time or reduction

3. Analysis of available options, e.g. different compiler options, code refactoring or

122 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Success End Condition: Found a better code with respect to timing. Possible artifacts:

tecture for an ECU

the target platform)

Frequency: Whenever a timing optimization in the ECU is needed.

• Optimized code

Actor(s): [Software Component Developer,](#page-24-2) [Timing Engineer](#page-24-0)

or [Task "Perform Implementation-Based Timing Analysis"](#page-199-0)

4. Modification, pick at least one of the options and implement it

• New memory layout

• New compiler options

5. Verification of the functional behavior, e.g. run unit test

[form Implementation-Based Timing Analysis"](#page-199-0)

represented by one or more SWEs.

<span id="page-122-1"></span>**7.12.1 Characteristic Information**

Scope: ECU

<span id="page-122-2"></span>**7.12.2 Main Scenario**

typically consists of the following steps:

<span id="page-122-0"></span>**7.12 ECU use case "Integrate a new function"**

function.

are satisfied.

Actor(s): [ECU Integrator,](#page-22-3) [Timing Engineer](#page-24-0)

and gets a quick overview on the integration items.

2. Integrate implementation of new function:

one timing requirement.

6. The [Timing Engineer](#page-24-0) verifies the timing optimization goal by executing [Task "Per-](#page-199-0)

The use case describes the integration of a new function on to an ECU, with a focus on the timing aspect of the integration. For a general description of the ECU integration use case refer to AUTOSAR Methodology [\[1\]](#page-10-0) or Methodology for Adaptive Platform [\[17\]](#page-10-16) respectively. A new function may be fully or partially implemented on an ECU and

<span id="page-122-3"></span>Goal In Context: Integrate a new function on to an ECU while maintaining exist-

Brief Description: A new function is integrate on to the ECU, while taking all timing

Precondition: The current working implementation or timing model of the ECU

Success End Condition: The new function is fully integrated and the timing requirements

Failed End Condition: The new function cannot be integrated without violating at least

**Table 7.11: Characteristic Information of ECU UC "Integrate a new function"**

A systematic approach for this use case is depicted in figure [7.10.](#page-124-0) This use-case

1. The [ECU Integrator](#page-22-3) checks the required input for availability and completeness

123 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• For CP: The integration shall be performed as described in AUTOSAR Methodology [\[1\]](#page-10-0) (e.g. configuration of BSW to fulfil SW-C service needs,

mation including the new function is available.

constraints into account.

Frequency: Every time a new feature or vehicle function is added.

ing timing constrains and fulfilling timing constrains of the new

as starting point. The SWE implementing the new function are available, with all input data required for SWE integration according to AUTOSAR Methodology [\[1\]](#page-10-0) or Methodology for Adaptive Platform [\[17\]](#page-10-16). The ECU Timing (see table [ECU Timing](#page-201-4)) infor-

<span id="page-123-0"></span>mapping SW-C to a partition according to ASIL classification). For the timing behavior the main focus during integration is definition of task and their scheduling and the mapping of the runnables to these tasks. For the runnable mapping the [ECU Integrator](#page-22-3) shall consider the priority of time critical runnables, event chains between runnables, runtime of the tasks and grouping of runnables with the same period or periods where the shortest

• For AP: The integartion shall be performed as described in Methodology for Adaptive Platform [\[17\]](#page-10-16) (e.g. perform communication and diagnostic mapping, if required by the new function, update the Execution Manifest to include the new Adaptive Executables or update Function Group definitions to

3. Analysis of the system with the new function and verification of the timing constraints. For this the [Timing Engineer](#page-24-0) needs to perform the task [Task "Perform](#page-199-1) [Model-Based Timing Analysis"](#page-199-1) or [Task "Perform Implementation-Based Timing](#page-199-0)

(a) Analyze the load on the CPU core(s) of the ECU. For a specific scenario and time frame, the CPU load shall not exceed a predefined limit. The output of the analysis is the timing property [GENERIC PROPERTY Load](#page-161-3) obtained

(b) Analyze the latency for time critical event chains. The response times for event chains from an input event (e.g. sensor measurement or frame reception) to an output event (e.g. frame transmission or actuator control) [GENERIC PROPERTY Latency](#page-166-0) are obtained with the timing method [GENERIC METHOD Determine Latency.](#page-187-0) The values of the timing properties are compared to the defined requirements. It can be useful to compare the results to the previous timing properties. This can help to understand the impact of the changes and help with future decisions, if additional optimiza-

(c) Analyze the jitter of periodic schedulable entities requiring accurate cycle

(a) From Timing Analysis Report (see table [Timing Analysis Report](#page-201-1)) hot

(b) Based on the identified hot spots possible improvements to the scheduling

(c) The [ECU Integrator](#page-22-3) performs a trade-off analysis , to weight the different possibilities for the optimization of the timing and its impact on the ECU.

(d) The [Timing Engineer](#page-24-0) then verifies if the ECU meets all timing requirements

124 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

4. If the timing verification failed, multiple iterations on optimizing the scheduling can

spots can be identified and the optimization goals can be defined.

with the timing method [GENERIC METHOD Determine Load.](#page-182-0)

period is a common denominator for the other runnables.

include the new Function)

tion steps are required.

timing.

be performed.

can be derived.

after updating the scheduling.

[Analysis"](#page-199-0) followed by [Task "Verify Timing"](#page-200-1)

iterations may be required until timing requirements are fulfilled.

«output» 1

Verify Timing

Timing Verification Report

5. If it is not possible to create a scheduling that fulfils the timing requirements, an optimization of the code by the [Software Component Developer](#page-24-2) or remapping of the SWEs by the [Function Architect](#page-23-0) can provide a solution. Afterwards a new

function. Additional optimization

Perform Timing Analysis

**Figure 7.10: SPEM process model for ECU use-case "Integrate a new function"**

125 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Timing Analysis Report

«output» 1

Timing Requirements 1

1..\*

«input»

«input»

integration attempt can be started by the [ECU Integrator.](#page-22-3)

Timing Model (updated)

«output» 1

«output» 1

0..1

0..1

«input»

«input»

Implementation (updated)

<span id="page-124-0"></span>Create Timing Model

Timing Model (existing)

Implementation (existing)

0..1 «input»

«input»

0..1 «input»

«input»

Functional Requirements 1

Create Implementation

Requirementsfor the new

<span id="page-125-0"></span>**8 System Level Logical Execution Time**

with LET.

formulated.

<span id="page-125-1"></span>**8.1 Basic concepts of System Level Logical Execution Time**

The LET paradigm can be used to abstract physical execution and communication as long as there is a common time base and all periods of a cause-effect chain are less than the corresponding LET intervals, LET ≤ period. The AUTOSAR Timing Extensions for the classic platform provide specification means for LET intervals, where a LET interval references a group of executable entities. (Also called *runnable entities*, or short *runnables*, for the implementation of software components.) LET in AUTOSAR therefore provides the ability to specify an abstraction of computation and is not able to express communication latencies. For the important class of cases where one of the two assumptions does not hold, the LET paradigm has been extended to a *System Level Logical Execution Time (SL-LET)*. In general, this extension allows to cover two main problems in the design process, without altering the properties of programming

First, SL-LET intervals provide a logical timing abstraction for executable entities that are implemented on different clocks and/or are distributed. As an example, executable entities of a cause effect chain may be deployed to different ECUs with significant communication delays as well as different clock sources. Beside the implementation, SL-LET Intervals can also be used for specification means in earlier design stages, such as for specifying a deterministic data flow among coarse grained functional blocks. This includes the possibility to decompose and refine SL-LET intervals in the process of design concretization, unifying the timing abstraction from the functional level down to the software integration on ECU level. In the following, necessary requirements are

The assumption of instantaneous LET events for read and write actions implies that those actions take place in zero time. A correct implementation of LET, which is used for data exchange between executable entities deployed in the same ECU, must preserve the data flow semantics of LET. Note that within one ECU, executable entities

In contrast to that, a distributed cause-effect chain, e.g. including two ECUs and a

• First, LET events imply a *common understanding of time* that has to be enabled

• second, we cannot keep the requirement that the latency must not exceed the period. It is likely that the distributed communication via bus/network involves *significant communication latencies* and a timing model utilizing LET has to cope

Therefore, SL-LET provides three major extensions that are necessary to also apply

126 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

the LET approach to larger cause-effect chains and distributed systems.

can exchange data via shared memory and can execute on different cores.

bus/network, raises two major challenges:

with large latencies.

on the different computation resources and

**Extension 1) Permitted Pipelining Property (PPP):** Without SL-LET, the upper bound for an LET interval (LET ≤ period) was necessary to ensure that no schedulable entity is re-executed before an ongoing execution of that entity has finished and has written all its data. This is no specific requirement of a system using LET, but is a typical assumption in periodic real-time systems. If this bound is exceeded, overlapping executions of a schedulable entity (i.e. overlapping jobs) are possible. This is like reexecuting a finite state machine before it has created its output. The result is generally incorrect, implementation dependent, and possibly violates the assumption of dataflow determinism. The cause for incorrectness is the access to data that are written in an unfinished preceding LET interval. If that cause can be removed, overlapping execution is possible. The term "pipelined" is borrowed from computer and software technology to enhance the concept of SL-LET with LET intervals that have duration

The *Permitted Pipelining Property (PPP)* is a property of a schedulable entity, stating that pipelined execution of schedulable entities in an LET interval with LET > period is permitted. That holds if no data from schedulable entities in an unfinished preceding LET interval is accessed. The PPP enables a possible overlapping of executions in case of LET > period, thereby ensuring a deterministic data flow. This is shown in Appendix [C.2](#page-224-2) including an example. The definition is chosen, such that it not only extends classical LET as introduced in Section [2.3.1,](#page-34-0) but is a generalization of classical LET scheduling. The PPP extension allows to capture systems with LET > period. Since pipelining alone is not sufficient for distributed systems, also extensions 2 and 3

**Extension 2) Logical Execution Time Zones (LET Zones):** To support the meaning of LET events in a distributed system, a common understanding of time and timing events has to be enabled. This can be done by providing a sufficient time synchronization of the different local clocks (e.g. on different ECUs). One example approach is to use a clock synchronization protocol like PTP, to synchronize the local clocks to a master clock. An LET zone in SL-LET is a subsystem with a local time base that has a bounded clock deviation to other LET zones. Within a LET zone, the assumption of zero-time communication can be fulfilled while communication between time zones

**Extension 3) Interconnect LET:** Communication between two LET zones can be ab-

An interconnect LET is a specialized LET interval where data is read at an LET event in one LET zone and written at an LET event in another LET zone. As a consequence, the interconnect LET does not solely represent an execution/computation latency (e.g., within the COM stack), but also comprises a transmission/communication latency.

An interconnect LET may consist of a sequence (i.e. a unique chain) of schedulable entities. To enable communication times larger than communication periods, interconnect

127 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

.

greater than the period.

are necessary.

has a non-negligible but bounded delay.

LETs are subject to the following two conditions:

<span id="page-126-0"></span><sup>1</sup>Also referred as *interconnect task* in [\[6\]](#page-10-5)

stracted with an interconnect LET[1](#page-126-0)

• If the interconnect LET consists of a sequence of schedulable entities, this se-

• Two executions of an interconnect LET must be functionally independent in the sense that no schedulable entity of an interconnect LET must access data from an unfinished earlier execution. This requirement follows the same argument as

The first property is needed to make the interconnect LET compatible to the LET paradigm, the second condition naturally holds for communication tasks, where data are transported as net payload, rather than being modified. Together, the conditions

**ECU 1 ECU 2 ECU 3**

**SWC1 SWC2 SWC3 SWC4**

**BUS A**

**LET Zone Z<sup>1</sup> Z<sup>2</sup> Z<sup>3</sup>**

<span id="page-127-0"></span>**Figure 8.1: SL-LET model: LET Zones and Interconnect LETs**

Figure [8.1](#page-127-0) shows an example for a given mapping of software components to ECUs. The local communication on ECU1 can be specified with LET (by means of the Timing Extensions) and can be implemented, e.g., with shared memory communication. A *LET task*, as denoted in Figure [8.1,](#page-127-0) represents a group of executable entities (implementing the software components) which are assigned to a common LET interval. SL-LET enables to use the LET abstraction for remote communication to ECU2 and ECU3. Comparable to the abstraction of computation time with local LET, SL-LET provides an abstraction for communication times by the means of interconnect LETs. This is not restricted to the transmission time on a bus or network but allows also to cover the required basic software that is involved. As with LET, the SL-LET specification makes no assumption about the underlying network or bus technology as well as no assumption about completeness, meaning that it can be combined with non-LET tasks

Again, the extensions made by SL-LET are not restricted to inter-ECU communication. This is only used as an illustrative example here. The use-cases in the following

128 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**BUS B**

**LET Task 4**

**LET Task 3**

**Interconnect LET 2**

**Clock Deviation ±ε**

quence must have a deterministic data flow.

extension 1 and is elaborated in Appendix [C.2.](#page-224-2)

are sufficient to permit LET > period for interconnect LETs.

**LET Task 1**

in a cause-effect chain.

sections provide examples

**LET Task 2**

**Interconnect LET 1**

• Section [8.2:](#page-128-0) how to specify SL-LET for function timings, derive budgets for function networks and abstract event-driven cause-effect chains with periodic activa-

• Section [8.3:](#page-131-0) how to specify a deterministic data flow with LET and SL-LET for

• Section [8.4:](#page-134-1) how to decompose a SL-LET specification to an LET specification.

• Section [8.5:](#page-137-0) how to compose a SL-LET specification from an existing LET speci-

Implications of an LET interval that is specified larger than the period on the implemen-

<span id="page-128-0"></span>**8.2 SL-LET in early design stages: Specification and budgeting**

Use-case [4.4](#page-59-0) has already motivated the partitioning of a vehicle function into a functional architecture (consisting of functional blocks and their interfaces). Decomposing the timing requirements in a consistent way is a non-trivial task as soon as a deterministic data-flow shall be enforced. As discussed in Section [3.1,](#page-40-1) SL-LET introduces a composable timing of functional blocks. The timing requirements identified in use-case [4.3](#page-58-0) can be decomposed in smaller timing budgets which are associated to functional blocks as shown in use-case [4.4.](#page-59-0) The decomposed timing budget can be applied as the SL-LET interval for a functional block. The SL-LET semantics constrain a later implementation in a way that there will not be a propagation of execution time jitter across

The benefits can be discussed based on an abstract functional model of a sensor

Section [2.3](#page-31-1) already outlined the challenges regarding data-flow determinism and dataage dispersion, when for example a sensor fusion function comprises dependent cause-effect chains. Only specifying time budgets as upper latency bounds does not guarantee a deterministic data flow in this scenario, since jitter propagates independently in each pipeline path. As a result, the relative data age of the different inputs that shall be combined varies. This data-age dispersion becomes problematic e.g.,

129 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

fusion and perception pipeline, which is shown in figure [2.3.](#page-33-0) It comprises

• multiple event driven cause-effect chains with periodic activation,

• dependent cause-effect chains including fork and join points,

• cyclic dependencies in cause-effect chains

• Section [8.6:](#page-138-0) how to ensure robustness against timing changes.

• Section [8.7:](#page-142-0) how to decompose the system in LET zones.

tion

fication.

SWCs without a given mapping.

tation are discussed in Appendix [C.2.](#page-224-2)

**on functional level**

the borders of functional blocks.

when one path observes a worst-case latency while the other one observes a bestcase latency. As soon as the cause-effect chains comprise loops, the problem is amplified. Combining an output data sample, which originates in an uncertain data-age dispersion, again with new input data of uncertain data-age dispersion accumulates

One option would be to annotate each data sample with a timestamp. This raises the question how timestamps are processed, propagated and inherited in the pipeline. First, processing timestamps depends on the timestamp granularity. It requires comparison of the timestamps to select samples from the input queues that shall be combined. As an example, even when the two cameras are triggered synchronously, their timestamps may slightly differ and a granularity has to be specified when two samples have the "same" time of origin. If multiple inputs with different sampling periods shall be combined, this becomes more complex. Next, the question remains how those timestamps are propagated resp. inherited when multiple inputs are combined, e.g., what timestamp is annotated to the outputs of the perception fusion in Figure [2.3.](#page-33-0) To ensure composability for later software updates, the existing timestamp information has to be preserved, which means that an output sample is annotated with all timestamps of the input samples it consists of. On the other hand, this impacts implementation, since the

timestamp interpretation is tightly coupled to the function implementation.

their adherence to the timing specification.

SL-LET Interval 1

Camera Filter

Camera Filter

SL-LET Interval 1a

SL-LET Interval 1b

SL-LET Interval 2a

**ing different types of decomposition**

Radar Object Detection

Lidar

Lidar 3D

SL-LET Interval 2

Image Stitching

<span id="page-129-0"></span>Radar

Rear Camera

Front Camera

30Hz

30Hz

10Hz

10Hz

Specifying SL-LET intervals for the different pipeline paths, as shown in Figure [8.2,](#page-129-0) allows to decouple timing aspects from the function implementation and to constrain a deterministic data flow. It enforces a fixed relative data age when multiple inputs (e.g., by the perception fusion) are combined and intercepts jitter propagation. Note that Figure [8.2](#page-129-0) only provides a few SL-LET intervals for illustration. Implementing the SL-LET specification of one pipeline path is separated from its function implementation. As an example, a different Lidar classifier can be developed in isolation and can replace the existing Lidar pipeline. The SL-LET implementation is then responsible for providing the different processing jobs with their corresponding data samples and monitoring

ROI

**Figure 8.2: Exemplary SL-LET specification of event-driven processing pipelines includ-**

130 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Object list

Ground points

SL-LET Interval 2b

Non-Ground points

SL-LET Interval 1c

Perception

2D Classifier

Classifier moving objects

SL-LET Interval 2c

Perception Fusion

Moving Object Tracking

class information

detected objects

the non-determinism.

Applying SL-LET already on the functional level makes no assumptions on the granularity. As shown in section [4.1,](#page-51-1) a generic functional architecture comprises the required

• **FunctionConnector** (connecting an output port of one functional block to an

• a **Function connector communication time budget** (for the connection be-

SL-LET intervals can be formulated as timing constraints ranging between ports in form

• **PortPrototype** (the input and output ports of a functional block) and

• a **Function response time budget** (for a single functional block),

• an **End-to-end time budget** for a coarse grained (mixed) specification.

**Paradigm** TimingDescriptionEventChain.category=SL\_LET\_INTERVAL **PermittedPipelining** TimingDescriptionEventChain.isPipeliningPermitted

In addition, a **Paradigm** has to be specified for each budget, to distinguish if it is an SL-LET interval or not, and optionally the **PermittedPipelining** has to be annotated, to allow for SL-LET intervals larger than their period. Table [8.1](#page-0-0) shows the relation between the functional timing concept elements and TIMEX constraints for SL-LET.

LatencyTimingConstraint.maximum

**Table 8.1: Transformation from Functional Timing Concept to TIMEX Constraints for SL-**

An overall time budget such as "SL-LET Interval 2" may be de-composed in smaller

The first case already shows how data-flow determinism can be specified for event driven processing pipelines that have an initial periodic activation. Further examples regarding the decomposition of SL-LET intervals as well as pipelining are discussed in

131 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• a set of connected functional blocks representing a portion of the processing

• **FunctionComponentType** (a functional block),

input port of another functional block).

tween two functional blocks), or

*Functional Timing Concept TIMEX Constraint*

pipeline ("SL-LET Interval 2a"),

• a specific functional block ("SL-LET Interval 2c"), or

• connections between two functional blocks ("SL-LET Interval 2b")

**Function response time budget Function connector communication**

**End-to-end time budget**

the following sections.

**time budget**

budgets for

**LET**

model elements

of

Swc03

R5

R4

T=10ms

tde03

<span id="page-131-0"></span>**8.3 Specify a deterministic data flow by using SL-LET intervals for**

LET and SL-LET allow to specify a deterministic data flow among cause-effect chains by prohibiting, resp. masking, implementation specific execution and communication time jitter. This becomes of particular importance since cause-effect chains typically

tde02

Swc02 R2

tdec07

R3

tdec05 tdec06

T=5ms Trig.

tdec08

tdec04

tdec03

tdec01

TimingDescriptionEvent TimingDescriptionEventChain

**Figure 8.3: Cause effect chains comprising fork and join points, annotated by means of**

The example in Figure [8.3](#page-131-2) includes TimingDescriptionEvents for the activation of SWCs. By specifying EventTriggeringConstraints, the three SWCs result in a periodic system with two sampling rates, 10ms and 5ms. TimingDescription-EventChains (*tdec01* to *tdec08*) are included to relate read and write events on the ports of the SWCs to each other. To each TimingDescriptionEventChain, a LatencyTimingConstraint can be annotated, e.g., specifying the minimum and

If only upper latency bounds instead of SL-LET intervals are specified, the relative data ages at the input of Swc03 can only be predicted to stay within a given interval (called the data-age dispersion). This is due to the join point at the input of Swc03, where one cause-effect chain may observe the best case (shortest) latency, while the other one observes the worst case (longest) latency. The resulting challenges have already been

132 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

EventTriggeringConstraint

<span id="page-131-1"></span>**8.3.1 Problem: Data-age dispersion without LET and SL-LET**

**SWC without given mapping**

comprise fork and join points as shown in Figure [8.3.](#page-131-2)

Trig.

Swc01 R1

R0

tdec02

<span id="page-131-2"></span>Runnable

maximum latency of the chain.

outlined in section [2.3.](#page-31-1)

**the AUTOSAR TIMEX**

tde01

Trig. T=10ms

Swc03

R4

SL-LET<sup>4</sup> = 5ms

R5

<span id="page-132-0"></span>**8.3.2 Specifying Deterministic data-age dispersion with SL-LET**

hardware mapping is discussed in Section [8.4.](#page-134-1)

Swc01

R1

R0

SL-LET<sup>1</sup> = 5ms

<span id="page-132-1"></span>Runnable SL-LET Interval

in [\[2\]](#page-10-1).

<span id="page-132-2"></span>**vals**

LET intervals as well as SL-LET intervals can be specified by means of the AUTOSAR Timing Extensions. There is one important conceptual difference between the specification of LET and SL-LET intervals. SL-LET intervals describe the timing of a data flow, wherefore they refer to input and output ports of functional blocks or software components. LET intervals on the other hand provide a skeleton for the execution times of executable entities, wherefore a LET interval in AUTOSAR references a group of executable entities. This use-case focuses on the hardware agnostic specification of SL-LET intervals while the decomposition from SL-LET to LET intervals for a given

A SL-LET interval can be specified by adding a TimingDescriptionEventChain with the category=SL\_LET\_INTERVAL as indicated in Figure [8.4.](#page-132-1) The TimingDescriptionEventChain references the release and terminate event of the SL-LET interval, both of type TDEventVfb. More specifically, the subclass TDEventVfbPort allows to reference the SWC ports. The SL-LET interval length is expressed with a LatencyTimingConstraint, while a PeriodicEventTriggering constraint specifies the beginning of the SL-LET interval (optionally with an offset). Table [8.2](#page-132-2) lists the parameters period, interval length, and the offset related to a global hyperperiod for each SL-LET interval shown in Figure [8.4.](#page-132-1) It further references the corresponding TimingDescriptionEventChains from Figure [8.3](#page-131-2) which are omitted for readability in Figure [8.4.](#page-132-1) Further details regarding the Timex specification of SL-LET are described

Swc02

R2

SL-LET<sup>3</sup> = 15ms

SL-LET<sup>0</sup> = 25ms

**Figure 8.4: Cause effect chains comprising fork and join points including SL-LET inter-**

**SL-LET Interval Corresponding Chain Period Interval Length Offset** SL-LET<sup>0</sup> *tdec01* 10ms 25ms 0ms SL-LET<sup>1</sup> *tdec02* 10ms 5ms 0ms SL-LET<sup>2</sup> *tdec03* 10ms 15ms 5ms SL-LET<sup>3</sup> *tdec04* 10ms 15ms 5ms SL-LET<sup>4</sup> *tdec05* 10ms 5ms 20ms SL-LET<sup>21</sup> *tdec06* 10ms 4ms 5ms SL-LET<sup>22</sup> *tdec07* 5ms 5ms 9ms SL-LET<sup>23</sup> *tdec08* 5ms 6ms 14ms

133 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

SL-LET2 = 15ms

SL-LET21= 4ms SL-LET23= 6ms

SL-LET22= 5ms

R3

**Table 8.2: parameters of the SL-LET intervals in Figure**

As a consequence, an end-to-end deadline (e.g., a maximum latency associated with *tdec01*) can be partitioned in multiple SL-LET intervals. Multiple parallel cause-effect chains that lead to a join point may even be specified with an equal SL-LET interval (such as *tdec03* and *tdec04*), enforcing a deterministic and pre-defined data-age dispersion at the input ports of Swc03. SL-LET intervals can be further de-composed in smaller SL-LET intervals. In this example (see Figure [8.4\)](#page-132-1), SL-LET<sup>0</sup> is a composition of SL-LET1−<sup>4</sup> and SL-LET<sup>2</sup> is further decomposed into SL-LET21−23. This is important in the design process as it allows to specify time budgets on the highest hierarchy level (in this example *tdec01* resp. SL-LET0) and then concretize them during later phases of development. A decomposition of SL-LET intervals therefore corresponds to the

It also does not matter if a SL-LET interval comprises computation or not, since SL-LET intervals are used on here to specify the timing of the data-flow between ports of software components. This covers both, an input-to-output-port relation (where a SwC and therefore computation is involved) as well as an output-to-input-port relation (where only abstract communication is specified). For the latter case, communication between SwCs can be specified in an early phase of the development to have a time budget available during implementation. In Figure [8.4,](#page-132-1) SL-LET2,21,23,<sup>3</sup> are examples for

SL-LET<sup>1</sup> Swc01 Swc01 Swc01 Swc01

0 5 10 15 20 25 30 t [ms]

<span id="page-133-0"></span>SL-LET<sup>4</sup> Swc03 Swc03

**Figure 8.5: Representation of SL-LET intervals including their hierarchy (left boxes) and**

Figure [8.5](#page-133-0) provides a graphical representation of the data flow that is the result of the SL-LET intervals and their offsets. The colors blue, orange, grey and green are used to differentiate the first four executions of the cause-effect chain. All SL-LET intervals can therefore be associated with exactly one color. The partitioning of SL-LET intervals is

134 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Swc02 Swc02 SL-LET<sup>22</sup>

Swc02 Swc02 Swc02

decomposition of event-chains.

such communication budgets.

SL-LET<sup>21</sup>

**SL-LET<sup>2</sup>**

**SL-LET<sup>0</sup>**

SL-LET<sup>23</sup>

SL-LET<sup>3</sup>

denoted at the left side.

**the resulting data flow (colored boxes)**

*tdec01*, *tdec03*, *tedec04*, and *tdec08* in Figure [8.4](#page-132-1) already provide examples where the SL-LET interval is larger than the input period, which can be easily identified by overlapping instances of SL-LET intervals in Figure [8.5.](#page-133-0) As further discussed in Appendix [C.2,](#page-224-2) this specification is allowed if the *Permitted Pipelining Property (PPP)* (ref.

• **tdec04:** The SL-LET interval abstracts a communication that has no internal state

• **tdec03:** If the SL-LET interval comprises computation which is potentially stateful (such as Swc02), it has to be partitioned in smaller intervals (*tdec06*-*tdec08*).

This use-case does not incorporate any mapping of SWCs and communication to hard-

• Section [8.4:](#page-134-1) Decomposition of SL-LET intervals to LET intervals for a given hard-

• Section [8.5:](#page-137-0) Composition of SL-LET intervals from an existing LET specification.

• Section [8.6:](#page-138-0) Robustness of cause-effect chains against modified execution and communication times with LET. Ensuring composability in case of changing net-

In an early stage in the development process, exact timings of SWCs are not available due to the lack of concrete implementations of executable entities. Decomposing a SL-LET interval to LET intervals allows to derive timing requirements for executable entities or groups of executable entities (more precisely, for their implementation). In such a way, fulfilling the derived LET intervals ensures compliance with the overall SL-LET interval and thus meeting the superordinate timing requirements of the cause-effect

This use-case combines the SL-LET specification from the use-case in Section [8.3](#page-131-0) with an exemplary hardware mapping, which is shown in Figure [8.6.](#page-135-0) The executable entities (more precisely the runnable entities) from Swc01 and Swc02 are executed on ECU1 while Swc03 is implemented on ECU2. As a consequence, the SL-LET intervals SL-LET<sup>23</sup> and SL-LET<sup>3</sup> refer to distributed communication, e.g. via a bus or network between both ECUs, while the SL-LET interval SL-LET<sup>21</sup> refers to intra-ECU communication. Based on the initial SL-LET specification and the given Swc mapping, SL-LET intervals for computation can be decomposed to LET intervals. In contrast to SL-LET intervals, LET intervals reference a group of executable entities (runnables). The decomposition of SL-LET intervals to LET intervals again follows the needs of the

135 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-134-1"></span>**8.4 Decomposition of SL-LET intervals to LET intervals**

(ref. interconnect LET in SL-LET, Section [8.1\)](#page-125-1).

ware yet. Instead it acts as a baseline for further use-cases:

Section [8.1\)](#page-125-1) is met, e.g.:

<span id="page-134-0"></span>**8.3.3 Subsequent use-cases**

ware mapping.

chain.

work latencies with SL-LET.

Swc03

R5

R4

SL-LET<sup>4</sup> = 5ms

development process. In an early stage in the development process, the VFB is used to specify communication relations between SwCs. At this point, there is no definition of the implementation of executable entities yet, wherefore the SL-LET intervals are used here. Later in the development, during SWC development phase, runnables are defined, and it is as well known which runnables read which inputs and provide which outputs. Therefore, in this phase, the SL-LET intervals can be decomposed in concrete LET intervals, such that the initial event-chains and dataflow (or data ages) are

ECU 1 ECU 2

Swc02

R2

SL-LET<sup>3</sup> = 15ms

SL-LET<sup>0</sup> = 25ms

**Figure 8.6: Mapping of SWCs to processing resources with SL-LET specification**

The decomposition from SL-LET intervals to LET intervals is indicated in Figure [8.7.](#page-136-0) Just as with SL-LET intervals, LET intervals can be specified by adding a TimingDescriptionEventChain of the category LET\_INTERVAL. Likewise the LET interval length is expressed with a LatencyTimingConstraint and a PeriodicEvent-Triggering constraint is used to specify the periodicity of the LET interval. Offsets between the release points of two LET intervals can be described by specifying an OffsetTimingConstraint. Other decompositions than displayed in Figure [8.7](#page-136-0) are possible, as long as timing requirements and dataflow are fulfilled. Runnables from the same software component may use inter-runnable communication, wherefore the LET interval LET<sup>2</sup> specifies the input/output behavior of the group of runnables R<sup>2</sup> and R3, which corresponds to the input/output behavior of Swc02. Table [8.2](#page-132-2) lists the LET interval parameters for Figure [8.7,](#page-136-0) while the offsets are given with respect to the release point of LET1. Figure [8.8](#page-136-1) shows an example how an implementation may look like. As already described at Figure [8.4,](#page-132-1) SL-LET<sup>2</sup> is a composition of SL-LET21, SL-LET<sup>22</sup> and

The resulting LET specification has to provide the same data flow that is demanded by the superordinate SL-LET specification. A straight forward approach is to derive LET intervals that match the properties of the corresponding SL-LET intervals. This is for example the case with LET<sup>2</sup> and SL-LET22. On the other hand, the specification of LET<sup>1</sup> also provides the same data flow for those two cause-effect chains as it is demanded by SL-LET1, although the interval length of LET<sup>1</sup> is shorter. As an example, the output of LET<sup>1</sup> may be used in a third cause-effect chain directly after the end of

136 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Processing Resource

SL-LET2 = 15ms

SL-LET21= 4ms SL-LET<sup>23</sup> = 6ms

R3

SL-LET22= 5ms

guaranteed.

Swc01

R1

R0

SL-LET<sup>1</sup> = 5ms

SL-LET23. SL-LET<sup>0</sup> is composed of SL-LET1−4.

<span id="page-135-0"></span>Runnable

SL-LET Interval

ECU 2

SL-LET<sup>4</sup> = 5ms

LET<sup>3</sup> = 5ms

R<sup>5</sup>

R<sup>4</sup>

the 3ms LET interval. This is always subject to the specific setup and the involved

**Figure 8.7: Decomposition of SL-LET intervals to LET intervals**

<span id="page-136-2"></span>**LET Int. SL-LET Int. Runnables Period Interval Length Offset to** LET<sup>1</sup> LET<sup>1</sup> SL-LET<sup>1</sup> R<sup>1</sup> 10ms 3ms — LET<sup>2</sup> SL-LET<sup>22</sup> R2, R<sup>3</sup> 5ms 5ms 9ms LET<sup>3</sup> SL-LET<sup>4</sup> R4, R<sup>5</sup> 10ms 5ms 20ms

**Table 8.3: parameters of the LET intervals in Figure**

For the inter-ECU communication, the example in Figure [8.8](#page-136-1) assumes a time-triggered bus, where the messages between Swc02 and Swc03, as well as between Swc01 and Swc03, can be mapped to specific timeslots. The SL-LET specification ensures that the data is published for Swc03 irrespectively of the chosen time slot at the end of the corresponding SL-LET intervals, here SL-LET<sup>2</sup> and SL-LET3. On the other hand, the SL-LET interval SL-LET<sup>21</sup> also remains valid in case of non-distributed communication (intra-ECU and based on the same clock), as the output of Swc01 has to be buffered before Swc02 may read it. This can be seen in Figure [8.8,](#page-136-1) where the offset of the LET interval LET<sup>2</sup> is a result of the decomposition from SL-LET to LET intervals. Although this is an intra-ECU delay for the given mapping, the SL-LET specification provides a

20

R<sup>1</sup>

7 8

R<sup>2</sup> R<sup>3</sup> LET<sup>2</sup>

LET3=5ms

R<sup>4</sup> R<sup>5</sup>

Ry

Runnable executed

**5**

4 6 Available Network Timeslots

(SL-)LET Interval (specification view)

LET<sup>x</sup>

WCRT of container task

Slot selected for data transfer

SL-LET23=6ms

**Figure 8.8: Decomposition of SL-LET intervals to LET intervals**

137 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

R<sup>2</sup> R<sup>3</sup>

LET<sup>1</sup> LET<sup>1</sup>

SL-LET<sup>21</sup>

**5**

4 6

degree of robustness for the case that Swc02 is mapped to a third ECU.

LET2=5ms LET<sup>2</sup>

0 5 10 15 t [ms]

R<sup>2</sup> R<sup>3</sup>

SL-LET3=15ms

SL-LET2=15ms

R<sup>1</sup>

<span id="page-136-1"></span>**3**

SL-LET21=4ms

1

2

Swc02

R<sup>2</sup>

SL-LET21= 4ms SL-LET<sup>23</sup> = 6ms

LET<sup>2</sup> = 5ms

R<sup>3</sup>

SL-LET22= 5ms

Swc03 SL-LET<sup>1</sup> = 5ms

<span id="page-136-0"></span>SL-LET<sup>0</sup> = 25ms

SL-LET<sup>3</sup> = 15ms SL-LET<sup>2</sup> = 15ms

cause-effect chains.

Swc01

R<sup>1</sup>

R<sup>0</sup>

LET<sup>1</sup> = 3ms

ECU 1

R<sup>1</sup>

LET1=3ms

**BUS** 

**ECU 2**

**1**

**ECU 1**

0

AUTOSAR FO R24-11

SL-LET Interval LET Interval

Runnable

<span id="page-137-0"></span>**8.5 Composition of SL-LET intervals from existing LET specifica-**

This use-case describes how a SL-LET specification can be derived for a system that already has a LET specification, and under which constraints this is possible. LET intervals demand zero-time communication and therefore do not cover the communication of distributed SWCs, where communication takes a significant amount of time. A SL-LET interval can be composed of LET intervals to achieve independence of communication ideally, thus ensuring a deterministic timing of the data flow among distributed

Figure [8.9](#page-138-1) shows an example of three software components and their runnables, which are mapped to LET intervals. A LET interval in AUTOSAR specifies, that the associated executable entities are executed within the boundaries of the LET interval. This allows two different interpretations of the existing system, which are shown on the top of

**Figure** [8.9,](#page-138-1) **left side**: LET was solely used to specify the execution boundaries of a executable entities or a group of executable entities. Runnables read/write outputs according the LET semantics and the timing of the LET interval they are mapped to. The communication in-between has not been covered by the LET specification and there may be implicit assumptions resp. additional timing constraints. Examples are the zero-time communication assumption for shared memory on the local ECU or there exists a dedicated latency constraint for the remote communication. By reducing the focus of LET on the pure execution of executable entities, the initial specification does not guarantee a deterministic data flow without additional constraints for the communication. SL-LET can be used to close this gap and extend the specification, by explicitly modeling interconnect SL-LET intervals. A SL-LET interval for each software component can be directly derived from the existing LET intervals. The black arrows between the software components may lead to different types of communication during the design process, e.g. depending on the ECU mapping and the RTE generation. Therefore it is affordable to provide a dedicated SL-LET specification for those communication

138 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**tion**

SWCs.

Figure [8.9.](#page-138-1)

dependencies.

ECU 2

ECU 2

ECU 1

LET<sup>1</sup>

R<sup>1</sup>

LET is used solely for specification of computation time, communication may be constrained by additional timing requirements

> Specify interconnect SL-LET intervals based on existing system model

use-case [8.4.](#page-134-1)

effect chain.

Swc01 Swc02

**?**

**?**

Swc03

R<sup>3</sup>

LET<sup>2</sup>

R<sup>2</sup>

LET<sup>3</sup>

ECU 1

Swc01 Swc02

LET<sup>1</sup>

R<sup>1</sup>

Swc01 Swc02

R<sup>1</sup> R<sup>2</sup>

<span id="page-138-1"></span>**Figure 8.9: Composition of a SL-LET specification from an existing LET specification**

**Figure** [8.9,](#page-138-1) **right side**: On the right side, a different view on a LET specification is denoted. It uses the explicit assumption that any form of data propagation to all subscribers is part of the publishers LET interval. Such a broadcast semantic is already known from synchronous systems but it has the drawback, that the LET interval comprises both, computation **and** communication. This specification provides a deterministic data flow but is very restrictive in terms of possible requirements on communication latencies. It requires a tight coupling of the runnable integration and the communication integration, since both share the same latency budget provided by the LET interval. However, this is can be handled in two ways, either by specifying the interconnect LET intervals to zero, which is very restrictive, or by re-designing the LET intervals. The first approach works for local communication that can already be implemented by shared memory, zero-time communication. A more efficient way is to create a SL-LET specification from the existing design (e.g., existing time budgets used for execution and communication), and then de-compose it to a new LET specification as discussed in

<span id="page-138-0"></span>**8.6 Robustness of cause-effect chains against modified execution**

(SL-)LET provides a logical timing abstraction for computation as well as for communication. Based on an initial timing specification such as discussed in Section [8.3,](#page-131-0) the system may evolve and the timing behavior of an implementation may change. There

• Software updates that lead to modified response times in a cause-effect chain due to a modified scheduling, although the updates belong to another cause-

139 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**and communication times with (SL-)LET**

are different sources for such changes, while prominent examples are:

SL-LET<sup>1</sup> SL-LET<sup>2</sup>

SL-LET<sup>12</sup>

LET intervals specify execution of runnables as well as all output data propagation

Swc03

R<sup>3</sup>

SL-LET<sup>3</sup>

AUTOSAR FO R24-11

LET<sup>2</sup>

LET<sup>3</sup>

Swc03

Set interconnect SL-LET intervals to zero or re-design SL-LET specification

R<sup>3</sup>

R<sup>2</sup>

ECU 2

SL-LET Interval LET Interval

Runnable

SL-LET<sup>4</sup> = 5ms

LET<sup>4</sup> = 5ms

R5

R4

• Additional or modified network load that increases latencies for communication packets or even leads to a complete new network schedule in case of time trig-

• Design modifications affecting the cause-effect chain such as a modified hard-

This use-case discusses the comparison of new timing requirements or a change of the timing behavior (e.g., due to a modified hardware platform) to the intended timing

Figure [8.10](#page-139-1) provides the SL-LET specification for the use-case as well as the exemplary hardware mapping known from Section [8.4.](#page-134-1) The runnable entities from Swc01 and Swc02 are executed on ECU1 while Swc03 is implemented on ECU2. This usecase focuses only on the timing up to the input of Swc03, more precisely on the adher-

**Figure 8.10: SL-LET specification combined with ECU Mapping and decomposed LET**

SL-LET allows to explicitly identify the robustness of the data flow to a modified timing behavior. Figure [8.11](#page-140-1) shows a combined timing diagram of specified SL-LET intervals (blue boxes) and LET intervals (red boxes) as well an exemplary schedule of runnables (green boxes) and network packets (grey boxes). For a container task, the *robustness margin* is the difference between the worst-case response time of the task and end of

140 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

ence to the specification of the SL-LET intervals SL-LET1, SL-LET<sup>2</sup> and SL-LET3.

Swc02

R2

SL-LET21= 4ms SL-LET<sup>23</sup> = 6ms

LET<sup>2</sup> = 5ms

R3

SL-LET22= 5ms

<span id="page-139-1"></span>Swc03 SL-LET<sup>1</sup> = 5ms

SL-LET<sup>0</sup> = 25ms

the corresponding (SL-)LET interval and is highlighted in yellow.

SL-LET<sup>3</sup> = 15ms

SL-LET<sup>2</sup> = 15ms

ware platform or a new decomposition of timing budgets.

gered networks.

<span id="page-139-0"></span>**8.6.1 Main Scenario**

ECU 1

**intervals**

Swc01

R1

R0

LET<sup>1</sup> = 3ms

behavior as specified in the SL-LET interval.

(SL-)LET Interval (specification view)

LET<sup>x</sup>

**5** 4 6 Available Network Timeslots

WCRT of container task

> Slot selected for data transfer

Remaining robustness in (SL-)LET interval

Ry

Runnable executed

20

t [ms]

SL-LET23=6ms

**5**

• As an example, the container task that executes runnable R<sup>1</sup> has a worst-case response time of 1.5ms, which gives 50% robustness margin (relative) or 1.5ms (absolutely) compared to the 3ms interval SL-LET1. The data flow is not affected

• The exemplary BUS0 is time-triggered and has time slots for packets each 2.5ms. The network designer in this case has to decide about a mapping of messages to time slots. For the interval SL-LET3, slot 3 is used, which results in about 60% robustness margin. The robustness margin does not state anything about the bus

• On the other hand, the interval SL-LET<sup>21</sup> is not utilized at all, since the communication between Swc01 and Swc02 can be realized on shared memory without any message passing. Nevertheless, SL-LET<sup>21</sup> provides a slight degree of platform independence since the specification takes a possible communication

• The hierarchical decomposition of the SL-LET interval SL-LET<sup>2</sup> into SL-LET21, SL-LET<sup>22</sup> and SL-LET<sup>23</sup> shows that a robustness margin in this case equals the last robustness margin in the sub-chain, namely SL-LET23. The robustness margin of a composition of SL-LET intervals is not the sum of the robustness margins

<span id="page-140-0"></span>**8.6.2 Modified network schedule, intra-ECU communication and WCRTs**

Figure [8.12](#page-141-1) shows a scenario where the implementation changed in multiple ways. First, Swc01 and Swc02 on ECU1 are not able to use shared memory communication anymore, but the intra-ECU communication is realized by message passing. This can be for example the case when Swc01 and Swc02 are mapped to different processors or when the RTE does not implement shared memory communication. This consumes a non-negligible time for the processing of the RTE/ COM stack (orange box) and exploits the robustness that has been introduced a priori by the SL-LET interval SL-LET21. Also

141 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**Figure 8.11: Exemplary timing of runnable execution and bus transfers with remaining**

4 6

0 5 10 15

SL-LET21=4ms

1

or processor utilization here.

latency into account a priori.

of the sub-intervals.

2

R<sup>2</sup> R<sup>3</sup>

LET2=5ms

**3**

as long as the response time does not exceed 5ms.

SL-LET3=15ms

SL-LET2=15ms

R1

LET1=3ms

**BUS** 

**1**

**ECU 1**

<span id="page-140-1"></span>0

**robustness margins**

changes in the WCRT of the container task that implements runnables R<sup>2</sup> and R<sup>3</sup> can be compensated by the robustness margin of LET2, as long as the WCRT is still smaller than LET2. Moreover, the network schedule is changed, since the network packets are

• The data flow is not affected in this case, since there is a time-slot available for

• This does not only comprise increased latencies such as for SL-LET23. SL-LET also preserves the data flow if the latency is decreased (SL-LET3). This is for example important when the network schedule is the output of an optimization algorithm that may produce completely different results for changed input requirements. Without SL-LET, an upper latency bound therefore might be fulfilled but

> SL-LET23=6ms **6**

20

Ry

Runnable executed

(SL-)LET Interval (specification view)

LET<sup>x</sup>

**5** 4 6 Available Network Timeslots

WCRT of container task

Intra-ECU message passing

Slot selected for data transfer

Remaining robustness in (SL-)LET interval

the messages in both sub-chains that fits in the SL-LET intervals.

the data flow may change if the sample is provided to early on ECU2.

0 5 10 15 t [ms]

R<sup>2</sup> R<sup>3</sup>

LET2=5ms

SL-LET3=15ms

SL-LET2=15ms

4 5

**Figure 8.12: Modified timing on network due to changed network schedule with updated**

Figure [8.13](#page-142-1) shows an example where the timing specification is modified and adapted to the non-distributed communication between Swc01 and Swc02. Table [8.4](#page-141-2) and Table [8.5](#page-142-2) highlight the modified SL-LET specification as well as the decomposed LET intervals. This shows the strength of hierarchical compositions of SL-LET intervals, since the updated specification only affects the data flow inside of SL-LET2. As a result, the runnables R<sup>2</sup> and R<sup>3</sup> can be executed earlier, exploiting the shared memory communication between Swc01 and Swc02. The message from Swc02 fits in an early time slot on the bus, effectively increasing the robustness-margin of SL-LET2. For Swc03, the

**SL-LET Interval Corresponding Chain Period Interval Length Offset** SL-LET<sup>0</sup> *tdec01* 10ms 25ms 0ms SL-LET<sup>1</sup> *tdec02* 10ms 5ms 0ms SL-LET<sup>2</sup> *tdec03* 10ms 15ms 5ms SL-LET<sup>3</sup> *tdec04* 10ms 15ms 5ms SL-LET<sup>4</sup> *tdec05* 10ms 5ms 20ms

142 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

3

SL-LET21=4ms

1

**2**

mapped to different time slots:

R1

LET1=3ms

**BUS** 

**1**

**ECU 1**

<span id="page-141-1"></span>0

**robustness margins**

<span id="page-141-0"></span>**8.6.3 Updated specification**

<span id="page-141-2"></span>observable behavior remains unchanged.

SL-LET<sup>21</sup> *tdec06* 10ms (4ms) → **0ms** 5ms SL-LET<sup>22</sup> *tdec07* 5ms 5ms (9ms) → **5ms** SL-LET<sup>23</sup> *tdec08* 5ms (6ms) → **15ms** (14ms) → **10ms**

**Table 8.4: Parameters of the SL-LET intervals in Figure**

<span id="page-142-2"></span>**LET Int. SL-LET Int. Runnables Period Interval Length Offset to** LET<sup>1</sup> LET<sup>1</sup> SL-LET<sup>1</sup> R<sup>1</sup> 10ms 3ms — LET<sup>2</sup> SL-LET<sup>22</sup> R2, R<sup>3</sup> 5ms 5ms (9ms) → **5ms** LET<sup>3</sup> SL-LET<sup>4</sup> R4, R<sup>5</sup> 10ms 5ms 20ms

**Table 8.5: Parameters of the decomposed LET intervals in Figure**

SL-LET23=10ms

**Figure 8.13: Updated SL-LET specification with new decomposition for sub-intervals**

<span id="page-142-0"></span>**8.7 Decompose system in LET Zones with hierarchical clocks**

The release and terminate event of an SL-LET interval require a synchronized time base. In contrast to the idealistic assumption, the clock of distributed ECUs might exhibit a bounded deviation, represented by a **synchronization accuracy** > 0. Taking a system with two synchronized ECUs as an example, the time instant t on ECU<sup>1</sup> can be approximated by a time interval [t − , t + ] on ECU2. Therefore, this use-case introduces hierarchical LET Zones to deal with this issue of imperfect synchronized

This use-case describes how *LET zones* (also called *time zones*) can be specified during the development of a distributed system. The release and termination event of an SL-LET interval provide an abstraction of physical time instances and therefore reference an abstract model clock. This clock has been assumed as a global clock in the pervious use-cases from Section [8.3](#page-131-0) on, which means that all SL-LET intervals have been specified related to an idealistic global time base. However, synchronized time bases in a distributed system are always derivatives of a global time base and subject to a (bounded) synchronization accuracy. AUTOSAR therefore provides specification means for synchronized time bases in both, the Classic and the Adaptive Platform as

143 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

4 5

6

20

t [ms]

Ry

Runnable executed

(SL-)LET Interval (specification view)

LET<sup>x</sup>

**5** 4 6 Available Network Timeslots

WCRT of container task

> Slot selected for data transfer

Remaining robustness in (SL-)LET interval

0 5 10 15

R<sup>2</sup> R<sup>3</sup>

LET2=5ms

1

<span id="page-142-1"></span>**2**

**3**

SL-LET3=15ms

SL-LET2=15ms

R1

LET1=3ms

**BUS** 

clocks.

**1**

**ECU 1**

0

well as a specification for time synchronization protocols. This enables to implement synchronized physical clocks in a distributed system, which can act, e.g., as a basis for scheduling. LET zones on the other hand comprise abstract zone clocks, which in turn may represent a physical time base. LET zones can be specified in a hierarchical manner and provide the notion of an idealistic model time with bounded synchronization accuracy. This synchronization accuracy has to be taken into account when specifying an SL-LET interval, as it has to be covered within the SL-LET interval length. Figure [8.14](#page-143-0) shows a straight forward example with only two hierarchical levels. Two ECUs within a vehicle are connected with Ethernet and synchronized to a global time base. Each ECU may have an individual synchronization accuracy with respect to the global time master and each ECU is represented by a LET zone in the SL-LET model. The

**TZ<sup>1</sup>**

**Figure 8.14: Simple notion of time zones for two ECUs within a vehicle**

1. The synchronization accuracy can be specified between each pair of two LET zones. While this approach is obviously simple for two ECUs, it suffers from quadratic growth of the number of zone synchronization relations in a real-world system where a large number of devices resp. LET zones has to be covered.

2. SL-LET therefore enables a hierarchical decomposition of LET zones, as it provides a tree based structure. The synchronization accuracy between ZC<sup>2</sup> and ZC<sup>3</sup> in Figure [8.14](#page-143-0) can be calculated with a walk in the LET zone hierarchy and the release and terminate event can be associated with the respective LET zone. This is comparable to a white-box approach, as it takes into account the whole

3. A black-box approach on the other hand allows to specify SL-LET events on a higher hierarchy level. Without specifying the LET zones for both ECUs in detail, a global synchronization accuracy for the zone clock ZC<sup>1</sup> (which represents the vehicle-wide time base) can be specified. A lower bound for such a global

accuracy is the worst case accuracy between any two sub-LET-zones.

The third approach also reflects the situation when there is no specification of hierarchical LET zones and all SL-LET events reference a global time base (resp. a global zone clock). This can be seen as a global default LET zone. Since this global zone clock

144 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**ZC<sup>1</sup>**

**TZ<sup>2</sup> TZ<sup>3</sup>**

**ZC<sup>2</sup> ZC<sup>3</sup>**

, = µ , = µ

**SL-LET-1**

**SL-LET-1**

= =

= µ

= , + , = µ

= = µ

synchronization accuracy is denoted as .

ECU 2

<span id="page-143-0"></span>**Architecture Model**

Vehicle 1

There are three options when specifying an SL-LET interval.

Therefore this is not explicitly denoted in Figure [8.14.](#page-143-0)

TSN

LET zone hierarchy.

ECU 1

AUTOSAR FO R24-11

**TZ**: LET Zone **ZC**: Zone Clock

, =

= , + , =

**SL-LET-2**

"inherits" the system-wide worst-case accuracy, it may lead to inefficiency when SL-LET events are only specified with regard to this global zone clock. Such an example

**TZ<sup>1</sup>**

, = µ

**ZC<sup>1</sup>**

**SL-LET-1**

**TZ<sup>2</sup> TZ<sup>3</sup>**

**Figure 8.15: Nested LET zones with inheritance of synchronization accuracy**

Within a multi-processor ECU, different processor cores are connected to an on-chip network. Each processor comprises its own time base, which is also subject to time synchronization. The synchronization within an ECU may be much better than between different ECUs and also the communication latencies over the on-chip network are

The interval *SL-LET-2* can be specified with respect to three different hierarchical levels. Between the zone clocks ZC<sup>4</sup> and ZC5, the actual synchronization accuracy of 200ns provides the most accurate specification. One level above, the LET zone T Z<sup>3</sup> has an internal accuracy of 300ns, which is the worst-case accuracy between any of its sub-zone clocks ZC4, ZC5, ZC6. *SL-LET-2* can therefore also be specified in relation to the overall LET zone T Z<sup>3</sup> without much penalty. ZC<sup>3</sup> does not necessarily represent a physical clock within ECU 2. The model time of ZC<sup>3</sup> can still be used to associate SL-LET events and track the worst-case synchronization accuracy within the ECU. In contrast to that, the top-level LET zone T Z<sup>1</sup> has a larger synchronization error. It would also be possible to specify *SL-LET-2* with respect to ZC1, but the large synchronization error within T Z<sup>1</sup> would have significant impact on the SL-LET interval length, assuming that intra-ECU communication imposes small latencies compared to inter-ECU com-

A zone clock also has a synchronization accuracy with respect to foreign LET zones, which is the worst-case accuracy to any sub-clock. This for example has to be added for the interval *SL-LET-1*, which must take into account the accuracy between ZC2, ZC<sup>1</sup> and ZC<sup>3</sup> as well as the worst-case accuracy to any sub-zone of T Z3. This allows to specify an SL-LET interval between two LET zones that have an internal hierarchy, without unfolding this hierarchy. The number of hierarchy levels and the clocks that are represented by the model clocks is not limited. One can easily extend the example in

145 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

=

**ZC<sup>2</sup> ZC<sup>3</sup>**

= , µ

**SL-LET-1**

**ZC<sup>4</sup>**

, = µ

= = , µ

**TZ<sup>4</sup> TZ<sup>5</sup> ZC<sup>6</sup> ZC TZ<sup>6</sup> <sup>5</sup>** , <sup>=</sup> , <sup>=</sup>

**SL-LET-2**

= = =

=

=

is given in Figure [8.15.](#page-144-0)

ECU 1

**TZ**: LET Zone **ZC**: Zone Clock

munication.

**CPU 0**

**Architecture Model**

lower compared to the inter-ECU network.

ECU 2

TSN

PCIe **CPU 1 CPU 2**

Vehicle 1

<span id="page-144-0"></span>= , + , + = , µ

AUTOSAR FO R24-11

= =

Figure [8.15](#page-144-0) to a V2X scenario, where infrastructure devices form their own LET zones and communication ranges between an infrastructure device and an in-vehicle ECU.

The synchronization accuracy can be used in two ways. First, as denoted in Figure [8.15,](#page-144-0) it may act as a representation of the actual system, where the internal accuracy of a zone clock is derived from its sub-zones (bottom-up). With respect to the specification means in AUTOSAR, the opposite direction is the most important aspect, since it follows the top-down development process. For the top-down approach, a demanded synchronization accuracy in the whole system can be specified in advance and any

A SL-LET specification can already be given on the functional level, but in the early development steps there is no hardware platform specified yet. Therefore, intuitively, all SL-LET events are related to a single global LET zone. Now there are different

**A)** The global LET zone for the functional model is specified assuming a perfect clock synchronization. This is an idealistic clock model with = 0. Two consecutive SL-LET intervals in a cause-effect chain may be specified back-to-back, meaning that the terminate event of the producer falls together with the release event of the consumer. The data-flow within this idealistic model is unambiguous, since the data will be provided to the consumer right at the release event of the consumer. Now imagine that the producer and the consumer are mapped to different ECUs and therefore in different LET zones in the ongoing development process. With the introduction of the hardware platform, the idealistic model of = 0 does not hold anymore and both, the terminate event of the producer as well as the release event of the consumer might have a bounded jitter of ± > 0. Due to the bounded synchronization accuracy, it becomes obvious that the given SL-LET specification may lead to an non-deterministic data flow. As a result, the SL-LET specification needs to be refined, ensuring sufficient clearance between the terminate event of the producer and the release event of the consumer (at least 2 ·). This clearance can be seen as a robustness against limited synchronization accuracy. A consistency check can easily detect such a violation, by comparing the SL-LET specification of the functional model (with = 0) with the SL-LET specification

that incorporates the hardware platform (with different LET zones and > 0).

**B)** The global LET zone for the functional model can already be specified with an upper bound for the synchronization accuracy > 0 in mind. This can act as a constraint for a later platform specification and circumvents the refinement of the SL-LET specification.

**C)** The functional model is not limited to comprise only one LET zone with a global synchronization accuracy. If the functional chain is already known to span over different hierarchical platform levels, this can also be reflected by multiple LET zones, which can later be refined for a specific hardware platform. An example would be V2X function that comprises sub-chains where a coarse clock synchronization can be assumed (e.g.,

146 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-145-0"></span>**8.7.1 The Role of LET Zones in the Development Process**

decomposition must follow this specification.

options:

on the infrastructure level) and sub-chains where a tight clock synchronization can be

147 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

assumed (e.g., within the vehicle).

<span id="page-147-0"></span>**9 Properties and Methods for Timing Analysis**

steps "timing related tasks" and outline them in more detail in Section [10.1.](#page-197-1)

to solve this task, i.e. through simulation or static analysis.

pleted in less than 10ms) during the timing task [Task "Verify Timing".](#page-200-1)

This section describes the general relations between timing use-cases (see chapters [4,](#page-51-0) [5,](#page-63-0) [6](#page-79-0) and [7\)](#page-101-0) and timing tasks [\(10\)](#page-197-0). The timing properties and the timing methods are

The timing use-cases (for example [Section](#page-86-0) [6.4\)](#page-86-0) presented in the former chapters (related to function level, ECU, network, or end-to-end views) usually consist of several smaller steps (listed under "main scenario" in each use case). Some of these steps are fundamentally related to timing and reappear in several use cases. We call these

One particularly important timing-related task is *Perform Timing Analysis*, which can be performed based on the design configuration (as in [Task "Perform Model-Based](#page-199-1) [Timing Analysis"\)](#page-199-1) or based on an observation of the actual implementation (as in [Task "Perform Implementation-Based Timing Analysis"\)](#page-199-0). These timing related task can again comprise a "timing method" (see Section [9.7,](#page-176-0) which specifies in more detail how

The inputs (e.g. "the communication matrix" or "measured core execution times") for the timing methods arise from the system specification or from observing the real system. Some of the methods deliver timing properties as an output (e.g. "worst case response time of the transmitted message") which can be evaluated against timing constraints (for example the function may require that the frame transmission is com-

Important, but out of scope in this document is the implementation of timing methods and timing properties in tools. The approach and the timing terminology are illustrated

Also important, but out of scope in this document is the concept of Logical Execution Time (LET). If an application uses the LET paradigm, each Executable Entity - which shall execute within a LET interval - has to be mapped with help of TIMEX [\[2\]](#page-10-1) correspondingly. Further, timing analysis techniques have to be employed to ensure that all Executable Entities - which are mapped to a LET interval - terminate within the LET

148 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-147-1"></span>**9.1 General Introduction**

specified in details in this chapter.

in Figure [9.1](#page-148-0) and [9.2.](#page-148-1)

interval.

Use Case

Timing Task: **Perform Timing Analysis** (for a CAN bus)

Timing Method 1 Timing Method 2

<span id="page-148-0"></span>**Figure 9.1: Illustration of hierarchy between use cases, timing properties, and timing**

Option1: Derive the *Load* by measuring on bus

Inputs

**Timing Model** containing size and cycle time of all

required work product

Analysis

Analysis Target

Trace

Task "Perform Timing Analysis" Work Product: "Timing Report"

**Figure 9.2: The interplay between different timing methods, timing properties and con-**

149 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Method Property

Simulation

Measure ment

frames.

Timing Task

Timing Property

Option 2: Compute the *Load* based on frame configuration

Load

Latency

Load

Latency

Timing Work Product Timing Task

**Timing Report**

produced work product

> the *Load* of the CAN segment

> > Timing Verification Report

Task "Verify Timing"

Timing Requirements

Task

Preceding task, e.g. **Create Timing Model** by collecting cycle time and size for all signals

**methods (and related sections).**

Timing Model

Imple mentation

<span id="page-148-1"></span>Inputs to Timing Task

**straints**

\* size and cycle time of all frames. \* Parameters of load definition

Use-case: Assess the quality of a network configuration

Chapters "Use-cases" (Ch. 5, 6, and 7)

Chapter "Properties & Methods for Timing Analysis" (Ch. 8)

AUTOSAR FO R24-11

Task

Succeeding Task, e.g. **Verify Timing** by comparing the *Load* to a *constraint* such as 80%

<span id="page-149-2"></span>**9.2 AUTOSAR Classic Platform Operating System**

AUTOSAR OS uses the scheduling concept as defined by OSEK (see "Operating System Specification 2.2.3" for details). OSEK defines task-states for two different conformance classes, BCC (Basic Conformance Class) and ECC (Extended Conformance

<span id="page-149-3"></span>**Figure 9.3: Task states and transitions as defined by AUTOSAR OS BCC**

<span id="page-149-4"></span>**Figure 9.4: Task states and transitions as defined by AUTOSAR OS ECC**

Figure [9.5](#page-150-0) shows the principle timing parameters of a task that determine its real-time behavior within a system and table [9.2.2](#page-150-0) defines the symbols used. Note that the color used to indicate a task's current state at a given point in time corresponds to the color

150 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Class). The corresponding task-state diagrams are shown in figures [9.3](#page-149-3) and [9.4.](#page-149-4)

<span id="page-149-0"></span>**9.2.1 OSEK/AUTOSAR CP OS task states**

<span id="page-149-1"></span>**9.2.2 Timing parameters**

used for this state in figure [9.4.](#page-149-4)

**Figure 9.5: Timing parameters visualised in a trace (all related to TASK B)**

3 GET gross execution time execution time including all preemp-

6 DT delta time from start to start ("measured period") 7 PER period from activation to activation (period not

8 ST slack time "remaining" run-time: from termination

9 NST net slack time "potential additional" run-time: the ST

10 JIT jitter deviation of delta time from period *(not*

11 PRE Preemption time time a task is preemted by higher pri-

12 CPU CPU load fraction of CPU time spent non-

**Timing information**

151 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

4 RT response time from activation to termination 5 DL dead line max. allowed response time

execution time not including any pre-

emptions or "waiting" time

as measured but as configured)

to activation (tasks) or start (interrupts)

minus all CET blocks of any TASKs or ISRs with higher priority during the ST

ority task(s) *(not shown in the figure)*

idle (usually reported in percent) *(not*

tions and "waiting" time

*shown in the figure)*

*shown in the figure)*

<span id="page-150-0"></span>**ID Abr. Name Description**

(computation time)

2 CET core execution time

1 IPT initial pending time from activation to start

<span id="page-151-0"></span>**9.2.3 Comments on AUTOSAR OS ECC**

(ECC) tasks.

<sup>2</sup> {

<sup>6</sup> {

4

9

11

14

20

<sup>16</sup> {

<sup>19</sup> }

<sup>22</sup> {

<sup>25</sup> } <sup>26</sup> } <sup>27</sup> }

terminate.

<span id="page-151-1"></span><sup>1</sup> TASK(Main\_Task)

<sup>5</sup> for(;;)

<sup>3</sup> EventMaskType ev;

<sup>10</sup> (void)GetEvent(Main\_Task, &ev);

<sup>17</sup> CanNm\_MainFunction(); <sup>18</sup> CanSM\_MainFunction();

<sup>23</sup> CanTp\_MainFunction(); <sup>24</sup> CanXcp\_MainFunction();

Typically, AUTOSAR OS tasks get started and then terminate at some point in time. This is absolutely mandatory for tasks of the AUTOSAR OS basic conformance class (BCC) and should also be the case for AUTOSAR OS extended conformance class

However, there *are* set-ups with tasks that do *not* terminate but rather loop, using WaitEvent for scheduling. This is often true for RTE tasks being generated by the RTE configuration environment. See listing [9.1](#page-151-1) for an example. Rather than having two periodical BCC tasks – e.g. Main\_Task\_5ms calling CanTp\_MainFunction and CanXcp\_MainFunction as well as Main\_Task\_10ms calling CanNm\_MainFunction and CanSM\_MainFunction – the RTE configurator generates a non terminating ECC task and adds a second level of scheduling being controlled by WaitEvent and SetEvent.

<sup>7</sup> (void)WaitEvent( Rte\_Ev\_Cyclic2\_Main\_Task\_0\_10ms | <sup>8</sup> Rte\_Ev\_Cyclic2\_Main\_Task\_0\_5ms );

<sup>12</sup> (void)ClearEvent(ev & ( Rte\_Ev\_Cyclic2\_Main\_Task\_0\_10ms |

<sup>13</sup> Rte\_Ev\_Cyclic2\_Main\_Task\_0\_5ms ));

<sup>15</sup> if ((ev & Rte\_Ev\_Cyclic2\_Main\_Task\_0\_10ms) != (EventMaskType)0)

<sup>21</sup> if ((ev & Rte\_Ev\_Cyclic2\_Main\_Task\_0\_5ms) != (EventMaskType)0)

**Listing 9.1: Non terminating ECC task using events for scheduling**

We will not elaborate on all the disadvantages of this approach at this point but we have to address non-terminating ECC tasks and allow timing analysis also for this case. The previous definition of the CET e.g. fails. For terminating tasks (BCC as well as ECC), the CET was defined as the sum of all "running" states between the start and the termination of the task. Obviously, the CET becomes infinite if the task does not

152 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Figure [9.6](#page-152-0) resembles figure [9.5](#page-150-0) but now Task B is a non-terminating ECC task. Whoever implemented the task would expect the timing properties to be computed for one "round" of the endless-loop. The gap between two subsequent rounds reflects a pseudo suspended state for Task B and thus is visualized with transparency added

Since the loop might include the usage of "regular" events, we now have to distinguish such "regular" events and their corresponding WaitEvent call from the events used for

<span id="page-152-0"></span>**Figure 9.6: Timing parameters related to TASK B (here a non-terminating ECC task)**

Listing [9.2](#page-152-1) is derived from listing [9.1.](#page-151-1) Comments have been added for explanation and to indicate when the task changes its state. Additionally, the task now also has a "regular" event Can\_Ev\_TriggerSM\_Main\_Task. The scheduling situation shown in

<sup>8</sup> // Task "ends" here (in fact it will switch to waiting) <sup>9</sup> // the following WaitEvent call is a "scheduling" WaitEvent

153 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

to the waiting state in figure [9.6.](#page-152-0)

figure [9.6](#page-152-0) corresponds to listing [9.2.](#page-152-1)

<sup>6</sup> for(;;) // non-terminating ECC task

<sup>3</sup> // Task starts here <sup>4</sup> EventMaskType ev;

<span id="page-152-1"></span><sup>1</sup> TASK(Main\_Task)

<sup>2</sup> {

<sup>7</sup> {

5

scheduling and *their* corresponding WaitEvent call.

 (void)WaitEvent( Rte\_Ev\_Cyclic2\_Main\_Task\_0\_10ms | Rte\_Ev\_Cyclic2\_Main\_Task\_0\_5ms ); // Task "starts" here again (in fact it returned from waiting)

 (void)ClearEvent(ev & ( Rte\_Ev\_Cyclic2\_Main\_Task\_0\_10ms | Rte\_Ev\_Cyclic2\_Main\_Task\_0\_5ms | Can\_Ev\_TriggerSM\_Main\_Task ));

// the following WaitEvent call is a "regular" WaitEvent

(void)WaitEvent( Can\_Ev\_TriggerSM\_Main\_Task );

if ((ev & Rte\_Ev\_Cyclic2\_Main\_Task\_0\_10ms) != (EventMaskType)0)

if ((ev & Rte\_Ev\_Cyclic2\_Main\_Task\_0\_5ms) != (EventMaskType)0)

**Listing 9.2: Non terminating ECC task using events for scheduling**

The recommended task configuration for the same set-up is shown in listing [9.3.](#page-153-0) For each period – here 5ms and 10ms – it uses a dedicated task. Whenever possible, the

**Listing 9.3: Recommended configuration using a separate task per period**

154 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

// the following WaitEvent call is a "regular" WaitEvent

(void)WaitEvent( Can\_Ev\_TriggerSM\_Main\_Task );

(void)GetEvent(Main\_Task, &ev);

CanNm\_MainFunction();

CanSM\_MainFunction();

 CanTp\_MainFunction(); CanXcp\_MainFunction();

<span id="page-153-0"></span>task should be a BCC1 task. All tasks terminate.

TASK(Main\_Task\_10ms) // ECC

CanNm\_MainFunction();

 CanSM\_MainFunction(); TerminateTask();

TASK(Main\_Task\_5ms) // BCC1

 CanTp\_MainFunction(); CanXcp\_MainFunction();

TerminateTask();

{

}

{

 } } }

{

 } 

{

}

<span id="page-154-4"></span><span id="page-154-0"></span>**9.3 A Simple Grammar of Timing Properties**

In order to avoid repeating similar definition of timing properties and methods in the following sections, this document follows a generic approach. Timing properties are described with supporting placeholders, such as for example "<schedulable>" and "<resource>". A "<resource>" can be e.g. a "CPU" or a "CAN bus", and a "<schedulable>" can be e.g. the corresponding "RunnableEntity", "BswSchedulableEntity" or

Not all combinations of such terms lead to relevant/valid definitions. Therefore the actual instances are listed with the definitions. For reasons of practicality, the document however presently does not formalize the placeholder structure into a complete and

<Resources> are needed to execute <schedulables>. They can schedule between several <schedulables> over time, based on an online or offline scheduling scheme. <Resources> have the capability to compute, store, transmit or receive information.

<Resources> can be divided in two categories: <unary resources>, which can execute only one <schedulable> at any given time and <multi resources> which can execute

A <schedulable> computes, stores, or transmits information on a <resource>. In order

**<Unary Resource> Allowed <Schedulable>**

<span id="page-154-3"></span>to make progress it must be assigned the <resource> in the scheduling process.

CAN bus segment CAN frame Single-Core CPU Task and ISR FlexRay Segment FlexRay frame Ethernet Link Ethernet message

LIN bus LIN frame

Switched Ethernet-Network Ethernet message Multi-Core CPU Task and ISR

**Table 9.1: Resource Overview**

**Note: <Multi Resources> are not covered by any of the present definitions in the**

The timing of a schedulable is defined by its <activate> and its <terminate> events. The <activate> is the moment in time at which the <schedulable> becomes ready to perform its operation, and the <terminate> is the moment in time when it is finished.

155 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

consistent grammar (but such refinement may be possible in future releases).

<span id="page-154-1"></span>**9.3.1 Introduction of the Grammar**

<span id="page-154-2"></span>**9.3.2 Resources and Schedulables**

multiple <schedulables> in parallel.

**<Resource>**

**<Multi Resource>**

"frame".

**document.**

<span id="page-155-5"></span>A <schedulable> may contain <subschedulables> to differentiate between different op-

OS-Function RunnableEntity, BswSchedulableEntity

**Table 9.2: Allowed Schedulable**

The different timing properties can be derived with various methods, while not every property can be properly derived with every method (but often approximated). For example, during simulation, the message load can be observed, but it is difficult to derive the real worst-case latency. For the purpose of this document, we differentiate

Analysis Computation or theoretical estimation

Simulation Simulation of a system to determine

of the timing property Measurement Measurement of a target to determine

of the timing property

**Table 9.3: Method of Derivation**

Many timing properties can be tailored to different <Statistical Qualifiers>. For example, one may be interested in the average latency of a message in one case and in the maximum latency in another (for example if it is a time critical message as e.g. the total time in the active steering example). Base to do this is to determine the temporal development of the latency over the time by means of e.g. the simulation and to derive the relevant quantities like the average latency. This can be more generalized to the determination of the temporal development of an arbitrary quantity ("'x-over-Time"')

Method **<Statistical Qualifier> <Statistical Qualifier>**

156 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

derived quantity

of the value of the timing property

the temporal development of the value

the temporal development of the value

**<Schedulable> Allowed <Subschedulable>** Processor Task (equivalent: ISR) Runnable, BSW function

CAN frame PDU, Signal FlexRay frame PDU, Signal Ethernet Parameters

<span id="page-155-3"></span>between the following methods (see for more details in [Section](#page-176-0) [9.7](#page-176-0) :

**<TimingMethod>** Explanation

and to derivation of the distribution and its momenta.

Analysis Best-Case

<span id="page-155-4"></span>For this reason, the following <Statistical Qualifiers> are introduced:

Worst-Case

<span id="page-155-2"></span>erations.

<span id="page-155-0"></span>**9.3.3 Method of Derivation**

<span id="page-155-1"></span>**9.3.4 Statistical Qualifier**

Simulation / Measurement

<span id="page-156-0"></span>**9.3.5 Constraint Type**

Distribution / X-over-time Minimum

**Table 9.4: Different Types of Timing Methods and the resulting Statistical Qualifiers**

The x-over-time and the distribution depend on the related timing method, the input parameters and the boundary conditions. In contrast, the analysis approach delivers the timing property as a single value (e.g. worst-case). The (best-)worst-case denotes the state of the system with the (minimum) maximum system requirement, sometimes overestimated by the applied algorithm. However, the (minimum) maximum represents

<span id="page-156-1"></span>Finally, in accordance with the definition in TIMEX, the actual value of the timing property can be interpreted as a requirement (a priori to an analysis) or the worst-case can be regarded as a guarantee for the system specification (a posteriori to an analysis).

> **<ConstraintType>** Requirement Guarantee

**Table 9.5: ConstraintType**

Figure [9.7](#page-157-2) sketches the interplay between the value of the timing property (and its development over time and its distribution) and the constraints. The value of the timing property results from the timing method. Some of the Statistical Qualifiers are indicated on the left hand side of the distribution. Here, the guarantee results from the worst case analysis of the timing property of interest (in more general case defined in the performance specification) whereas the external requirement (defined in the re-

157 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

quirement specification) for this timing property cannot be fulfilled in this case.

the actual observed value of the timing property here in this context.

Maximum Average

Standard deviation

Requirement

Constraint

Guarantee

Frequency

BC

Time

<span id="page-157-4"></span>In order to define properties for the CAN bus the following definitions are used:

Header Standard addressing CAN 19 bit

Payload CAN 0..8 byte

Stuff bits Standard addressing CAN 0..19 bit

Footer CAN 25 bit

Inter frame space CAN/CAN-FD 3 bit

<span id="page-157-3"></span>Thus,the general CAN properties and parameters are given by:

**Table 9.6: Definition length parameter for a CAN**

Summing up all parameters together yields the frame length/time (lframe/tframe).

Scheduling Static Priority Non-Preemptive Activation Periodic and/or event triggered

158 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

A CAN frame consists of

Extended addressing CAN 37 bit Standard addressing CAN-FD 22 bit

CAN-FD 0..64 byte

Extended addressing CAN 0..25 bit Standard addressing CAN-FD 0..140 bit

CAN-FD 35 bit

**mentation does not fulfill the requirement.**

<span id="page-157-0"></span>**9.4 Protocol Specifica**

<span id="page-157-1"></span>**9.4.1 CAN**

<span id="page-157-2"></span>**Figure 9.7: The figure illustrates the relation between the timing method, the timing property, the constraint and qualifiers (see text for more details). Here, the actual imple-**

MIN

WC

**Property over Time Frequency Property**

MAX

AVERAGE

Timing Method

Value Timing Property

ID (priority) Std. CAN/CAN-FD 0..0x7FF Speed CAN 100.. 1000 KBaud

Frame length Standard CAN 47..130 bit

<activate> Event TDEventFrame.frameQueued for Transmission on sender ECU

applied:

<span id="page-158-1"></span>**Generic parameter Actual value** <resource> CAN bus segment

<schedulable> CAN frame

Frame Definition

Furthermore, OEM specific transmission modes exist.

<span id="page-158-2"></span><span id="page-158-0"></span>**9.4.2 Activation**

**Table 9.7: Definition general parameter for a CAN**

For the application of the generic description to the CAN bus the following relations are

<terminate> Event TDEventFrame.frameTransmittedOnBus between network and receiver ECU

**Table 9.8: Relation between the general and the CAN specific parameters**

Periodic Frame A frame that is activated periodically with period defined by the "cycle time" Event-Triggered Frame A frame that is activated sporadically by an external

Mixed Frame A frame that is activated by the passing of the period

**Table 9.9: Definitions of the frame activation**

More complex activation pattern for frames in the scope of Autosar can be defined.

159 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

timer on arrival of sporadic events).

or an external event. Different concepts on treating the periodic part exist (i.e. resetting of the periodic

event.

CAN-FD 1..10 MBaud

Standard CAN-FD 62..678 bit

<span id="page-159-0"></span>**9.5 Relations between Use Cases, Tasks, Properties and Methods**

Task "Collect Timing

x

x x

Task "Create

x x x

Task "Create [Timing](#page-198-0) Model"

> Task "Perform

x x x

x x x x

x x x

Task "Perform

x (x)

[Implementation-Based](#page-199-0)

 Timing Analysis" Task "Verify [Timing"](#page-200-1)

[Model-Based](#page-199-1)

 Timing Analysis"

[Implementation"](#page-197-3)

[Requirements"](#page-197-2)

**UC Task**

[Function-level use case "Identify timing requirements for a new vehicle function"](#page-58-0)

[ECU use case "Create Timing Model of the entire ECU"](#page-105-0) [\(106\)](#page-105-0) x x

[ECU use case "Collect Timing Information of a SWE"](#page-108-1) [\(109\)](#page-108-1) x x x x

[ECU use case "Verification of Timing"](#page-111-2) [\(112\)](#page-111-2) x x x [ECU use case "Debug Timing"](#page-113-0) [\(114\)](#page-113-0) x x x x [ECU use case "Optimize Timing of an ECU"](#page-116-0) [\(117\)](#page-116-0) x x x [ECU use case "Optimize Scheduling"](#page-118-0) [\(119\)](#page-118-0) x x x x x [ECU use case "Optimize Code"](#page-121-0) [\(122\)](#page-121-0) x x x [NW use case "Integration of new communication"](#page-82-1) [\(83\)](#page-82-1) x x x x x [NW use case "Design and configuration of a new network"](#page-86-0) [\(87\)](#page-86-0) x x x x x x [NW use case "Remapping of an existing communication link"](#page-89-1) [\(90\)](#page-89-1) x x x x x x

[E2E use case "Verify guarantees against timing requirements"](#page-71-1) [\(72\)](#page-71-1) x x x

**Table 9.10: Overview about Relation between UCs and Tasks**

160 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[Function-level use case "Partition a vehicle function into a Functional](#page-59-0)

[Function-level use case "Map a Functional Architecture to a hardware](#page-61-0)

[E2E use case "Derive per-hop time budgets from End-to-End timing](#page-65-0)

[E2E use case "Deriving timing requirements from an existing implementation"](#page-67-0) [\(](#page-67-0)

[E2E use case "Specify Timing Requirements for functional interfaces based on](#page-68-0)

[E2E use case "Trace-based timing verification of a distributed implementation"](#page-73-0) [\(](#page-73-0)

[\(59\)](#page-58-0)

[Architecture"](#page-59-0) [\(60\)](#page-59-0)

[requirements"](#page-65-0) [\(66\)](#page-65-0)

[Signals/Parameters"](#page-68-0) [\(69\)](#page-68-0)

[68\)](#page-67-0)

[74\)](#page-73-0)

[components network"](#page-61-0) [\(62\)](#page-61-0)

GENERIC

GENERIC

SPECIFIC

[GENERIC](#page-182-0)

x x x

x x x

x x x x x

x x

x x x

x x x x

x x x x x x x

[SPECIFIC](#page-183-0)

 METHOD

[GENERIC](#page-187-0)

SPECIFIC

 METHOD

 Determine

 [Response](#page-191-0)

 Time (CAN)

 METHOD

 Determine

 Latency

 Determine

 Load (CAN)

 METHOD

 Determine

 Load

[PROPERTY](#page-175-1)

 Execution

 Time

[PROPERTY](#page-166-0)

 Latency

[PROPERTY](#page-161-3)

 Load

**UC Property Method**

[Function-level use case "Identify timing requirements for a new vehicle function"](#page-58-0)

[ECU use case "Create Timing Model of the entire ECU"](#page-105-0) [\(106\)](#page-105-0) x [ECU use case "Collect Timing Information of a SWE"](#page-108-1) [\(109\)](#page-108-1) x x x

[ECU use case "Optimize Code"](#page-121-0) [\(122\)](#page-121-0) x

[ECU use case "Verification of Timing"](#page-111-2) [\(112\)](#page-111-2) x x x [ECU use case "Debug Timing"](#page-113-0) [\(114\)](#page-113-0) x x x x x [ECU use case "Optimize Timing of an ECU"](#page-116-0) [\(117\)](#page-116-0) x x [ECU use case "Optimize Scheduling"](#page-118-0) [\(119\)](#page-118-0) x x x x

[NW use case "Integration of new communication"](#page-82-1) [\(83\)](#page-82-1) x x x x x x [NW use case "Design and configuration of a new network"](#page-86-0) [\(87\)](#page-86-0) x x x x x x [NW use case "Remapping of an existing communication link"](#page-89-1) [\(90\)](#page-89-1) x x x x x x

[E2E use case "Verify guarantees against timing requirements"](#page-71-1) [\(72\)](#page-71-1) x x x x x x x

**Table 9.11: Overview about Relation between UCs, used Properties and applied Methods**

161 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[Function-level use case "Partition a vehicle function into a Functional](#page-59-0)

[Function-level use case "Map a Functional Architecture to a hardware](#page-61-0)

[E2E use case "Derive per-hop time budgets from End-to-End timing](#page-65-0)

[E2E use case "Deriving timing requirements from an existing implementation"](#page-67-0) [\(](#page-67-0)

[E2E use case "Specify Timing Requirements for functional interfaces based on](#page-68-0)

[E2E use case "Trace-based timing verification of a distributed implementation"](#page-73-0) [\(](#page-73-0)

[\(59\)](#page-58-0)

[Architecture"](#page-59-0) [\(60\)](#page-59-0)

[requirements"](#page-65-0) [\(66\)](#page-65-0)

[Signals/Parameters"](#page-68-0) [\(69\)](#page-68-0)

[68\)](#page-67-0)

[74\)](#page-73-0)

[components network"](#page-61-0) [\(62\)](#page-61-0)

<span id="page-161-6"></span><span id="page-161-0"></span>**9.6 Definition and Classification of Timing Properties**

The properties can be grouped in two main fields: capacitive (<resource> capacity) and latency property (<schedulable> latency). Capacitive properties are the ratio of the capacity requirement by the <schedulables> to the capacity of the <resource>. Latency properties are the delays of <schedulables> due to the schedule (priority schema) on

> Generic Capacity [GENERIC PROPERTY Load](#page-161-3) NW Capacity [SPECIFIC PROPERTY Load \(CAN\)](#page-163-0) Generic Latency [GENERIC PROPERTY Latency](#page-166-0) Generic Latency [GENERIC PROPERTY Response](#page-168-0)

> > [Time](#page-168-0)

[Time](#page-174-0)

[Time](#page-175-1)

NW Latency [SPECIFIC PROPERTY Response](#page-170-0) [Time \(CAN\)](#page-170-0) Generic Latency [GENERIC PROPERTY Transmission](#page-174-0)

Generic Latency [SPECIFIC PROPERTY Transmission](#page-175-0) [Time \(CAN\)](#page-175-0) ECU Latency [SPECIFIC PROPERTY Execution](#page-175-1)

**Table 9.12: Overview about the here described Timing Properties**

**Description** The load is the total share of time that a set of <schedulables> oc-

**Application** The property supports the estimation of the resource needs in

162 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

ble> is known.

cupies a <single resource>. If the time for the occupation is calculated it can exceed the available resource time (overload). In the practical realization using simulation or measurement this scenario cannot occur. But, if the transmission load of all <schedulables> exceeding 100% (amount of send requests) is not buffered the required to transmit information can be lost or overridden.

• The time of the occupation for every individual <schedula-

• The partition for the total communication amount in indi-

ECUs and gateways and of the network, respectively.

vidual <schedulables> is done.

<span id="page-161-1"></span>**9.6.1 Classification and Relation of Properties**

<span id="page-161-4"></span><span id="page-161-2"></span>**9.6.2 Overview of regarded Timing Properties**

**NW/ECU Group Name**

the common used <resource>.

<span id="page-161-3"></span>**9.6.3 GENERIC PROPERTY Load**

<span id="page-161-5"></span>**Name** Load

**9.6.3.1 Scope and Application**

**Assumptions and Preconditions**

System Template and BSW Module Description by specifying ExecutionTime of an ExecutableEntity with the class Re-

Recommended value: large but finite value

load is determined. This parameter is re-

twindow Time t

t The end of the time interval over which the

quired for load-over-time analysis. Default value: not specified

**Relation to AUTOSAR specifications** There is no reference in TIMEX; indirect reference to AUTOSAR

sourceConsumption.

**Table 9.13: Scope, Application and Relation**

load is determined.

Notation L(t, twindow, ...)

Possible<Statistical Qualifiers> All which were mentioned in the introduction Parameters twindow The size of the time interval over which the

Range 0 to 100% (0.. infinity for calculation)

**Table 9.14: Interface**

twindow twindow

<span id="page-162-0"></span>**Figure 9.8: Illustration of the relation of the actual occupation and the load over time. The load** L(t, twindow) **is the average of the occupation over the interval** twindow **till the**

The "load" indicates the overall utilization of a given <single resource>. A small load is better for stable operations due to safety and extensibility reasons. However, it shows that the <single resource> is not fully utilized, possibly missing opportunities for costoptimization. On the other hand the remaining free resources can be used for future

163 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-162-1"></span>**9.6.3.2 Interface**

<Resource>

100%

0%

Load

Actual

<Resource> Occupation

**point in time** t**.**

**9.6.3.3 Expressiveness**

extension and therefor are intentionally reserved.

From perspective of real-time applications and schedulable with timing constraints, the expressiveness of load is limited. A load value below 100% allows deducing the guarantee that eventually every instance of each <schedulable> will be scheduled and executed on the <resource>. However, the completion time of a schedulable may be larger

Actually, the correlation to the <schedulable's> worst-case response time is small. Depending on the schedule there are examples with high load and small over-all response times and with low (but highly variable) load and high over-all response time. (compare

In [\[18\]](#page-10-17), it was shown that given only periodic <schedulables> with deadlines equal to their periods, all <schedulable> will be serviced before their deadline if the load is smaller than 69% (independent <schedulables>). However, in practice, the presence of sporadically activated <schedulables> avoids a direct applicability of this statement.

**Table 9.15: Scope, Application, and Relation**

The share of time can be calculated from the <activate> and <terminate> for the target measurement/simulation and from the frame length (see [CAN\)](#page-157-1) for analysis and the

The Bus load (CAN) is an instance of the property [GENERIC PROPERTY Load](#page-161-3) with

Periodic load The share of time that the set of periodic frames occupies the

Total load The share of time that all frames (periodic and event-triggered, including the mixed-triggered frames) occupy the bus.

**Table 9.16: Different kinds of Bus Load of a CAN Segment depending on the frame**

164 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-163-2"></span>Depending on the activation patterns, the following CAN loads are differentiated:

latency, timing property worst-case response/execution time).

than its period or any given deadline.

<span id="page-163-0"></span>**9.6.4 SPECIFIC PROPERTY Load (CAN)**

**Name** Bus Load (CAN)

the parameters described in Table [9.7](#page-157-3) and [9.8.](#page-158-1)

bus.

**Super Property** [GENERIC PROPERTY Load](#page-161-3)

**Belonging Methods** [SPECIFIC METHOD Determine Load \(CAN\)](#page-183-0)

<span id="page-163-1"></span>**9.6.4.1 Scope, Application**

activation pattern (see [Activation\)](#page-158-0).

**9.6.4.2 Interface**

**activation**

**9.6.4.3 Expressiveness**

behavior:

sion

dynamism.

During run time, the CAN bus and the transmitted frames typically exhibit dynamic

• the number of stuff bits depend on the actual payload

<span id="page-164-0"></span>**9.6.5 SPECIFIC PROPERTY Load (CPU)**

<span id="page-164-1"></span>**Name** CPU Load

**9.6.5.1 Scope and Application**

• frame periods may slightly fluctuate from the specified cycle time (jitter and drift)

• the frame may not always carry the same amount of payload with each transmis-

**Description** The general CPU load is the total share of time a CPU does

load across all cores.

**Application** The property supports the estimation of the computational re-

165 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

not spend in an idle state over an observed time window. For a multi-core CPU, the CPU load is determined by the average

The CPU load can also be measured on individual code parts or classes of code parts. In this case the contributions to the CPU load are calculated by the total share of time a CPU spends executing the defined code parts over an observed time window. Examples for this would be measuring the CPU resource consumption of a SW-C or AA or determining the load distribution

sources required to execute a software on an ECU. During development it can help to track the utilization of the CPU to ensure extensibility of with new software functions or modifications of existing software functions. Estimate the required CPU resource consumption of a SWC. Justify optimization decisions to use a cheaper micro-controller or reduce the CPU frequency for lower power consumption. Detect imbalances in the software design by comparing the CPU load of system and application software

between different tasks and servicing interrupts.

or analyzing CPU load required to service interrupts.

Depending on the selected <Statistical Qualifier> (i.e. average, maximum, ...) the properties of the CAN configuration may need to be interpreted differently due to this

idle state conditions and be able to record the entry- and exit times of the idle state. What denotes the idle state depends on the implementation. The OS may have an idle task, that is active if nothing needs to be processed, the software may be actively waiting in an endless loop for an event that requires processing or the CPU may be in a "halt" state waiting for an interrupt to trig-

For the load contribution of individual code parts, it may not be sufficient to be able to record the entry and exit times for the code parts. If a code part can be interrupt by the execution of an ISR or a task, the entry- and exit times of ISRs and activation- and

If the CPU load shall be determined by class, code parts of inter-

AUTOSAR System Template and BSW Module Description by specifying ExecutionTime of an ExecutableEntity with the

load is determined. Recommended value:

load is determined. This parameter is required for load-over-time analysis. Default

t The end of the time interval over which the

X Definition of the idle state for the load mea-

C Information on the classification of different

deactivation times of task have to be recorded as well.

**Assumptions & Preconditions** For determining the general CPU load it is sufficient to know the

ger a processing event.

est need to be classified. **Relation to AUTOSAR specifications** There is no reference in TIMEX; indirect reference in CP to

**Table 9.17: Scope, Application, and Relation**

Notation L(t, twindow, X, C)

Possible<Statistical Qualifiers> All which were mentioned in the introduction Parameters twindow The size of the time interval over which the

Range 0 to 100% (0 .. infinity for calculation)

may not be possible to integrate a function with strict latency requirements.

**Table 9.18: Interface**

As described for [GENERIC PROPERTY Load,](#page-161-3) the CPU load can only serve as a first indication for the availability of resources. Since even if the load is still relatively low it

Measurements from an implementation can include a measurement fault due to technical limitations. It may be required to insert code for the trace points or trace points cannot be added at the exact point of the event intended to be recorded. Since the CPU load is usually not required with an accuracy of more than two decimal places

166 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-165-0"></span>**9.6.5.2 Interface**

**9.6.5.3 Expressiveness**

class ResourceConsumption.

large but finite value

value: not specified

surement.

code parts.

the first <schedulable> (it is ready to transmit on/occupy a <resource> ) in a sequence of <schedulables> and the <end> of the last <schedulable> (freed from the occupation) in the list. This

If not noted otherwise, the latency refers to the processing time for one single event or one complete traversal of all <schedula-

Depending on the timing property of interest and the nature of an application, two types of latency (also called "'semantics"') can be distinguished: the reaction time latency, which is the amount of time of the first reaction to a change in the input, and the data age latency, which is the amount of time that a certain input data may be processed before updated input values are available. See AUTOSAR Timing Extensions (TIMEX) [\[2\]](#page-10-1) Latency-

the rescheduling in ECUs, gateways and of the network, respectively. The property can be used for computation of the real-time

• The access schema/arbitration strategy like bus protocol

• All occupation of a <resource> is error free, i.e. every utilization by the <schedulable> takes place exactly once.

• The triggering/activation schema including any send delay

and is calculated over twindow, where some of the faults can cancel each other out, the

**Description** The latency is the amount of time between the <activate> of

Constraint for details.

**Application** The property supports the estimation of the resource needs and

slack of the system.

or OS scheduling

• The repsonse times

**Relation to AUTOSAR specifications** TIMEX defines the LatencyTimingConstraint of a TimingDescriptionEventChain.

**Table 9.19: Scope, Application, and Relation**

167 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

For each individual <schedulable> is known

• The priority of the <schedulables>

**Assumptions & Preconditions** For each <resource> is known:

bles> ones.

includes scheduling effects.

impact of measurement faults on the result can be neglected.

<span id="page-166-0"></span>**9.6.6 GENERIC PROPERTY Latency**

<span id="page-166-1"></span>**Name** Latency

**9.6.6.1 Scope and Application**

<span id="page-167-0"></span>**9.6.6.2 Interface**

**9.6.6.3 Expressiveness**

the latency.

Notation T(t, twindow, X...)

Range 0 to infinity

not enough capacity or the schedule is not sufficiently good.

values is an optimistic approximation of the worst-case latency.

ing only one element of the sequential <schedulable> list:

Possible<Statistical Qualifiers> All in the introduction mentioned

Parameters *X* The information package for which to com-

**Table 9.20: Interface**

For every hop (element) of the sequential <schedulable> list the latency per hop of the <schedulable> measures the temporal delay for its utilizations of related <single resource>. A small latency is better for stable functional operations due to safety and extensibility reasons. However, it shows that at least a part of the <resources> are not fully utilized if the latency is too small against the end-to-end deadline, possibly missing opportunities for cost-optimization. Nevertheless the latency must be smaller than the end-to-end deadline, otherwise information loss may occur. If a considerable part of <schedulables> misses their deadlines for one of the <single resource> it has

Errors during a transmission or an execution of <schedulable> may lead to a retransmission/re-execution of specific <schedulable> which increases both the load and

The worst-case of the latency can be derived by model based formal analysis methods such as presented in [\[19\]](#page-11-0). By this, the latency property is conservatively computed.

The worst-case of the latency can be approximated by simulation, albeit only optimistically. The related transmission/execution requests and transmission/ execution complete events can be randomly generated and observed. The maximum of the observed

When the property is derived using different methods (especially simulation/analysis and measurement) the following must be true (W C abbreviates worst case) consider-

168 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

W C LatencyAnalysis(<Schedulable>) ≥ W C LatencySimulation(<Schedulable>) and W C LatencyAnalysis(<Schedulable>) ≥ W C LatencyMeasurement(<Schedulable>)

pute the response time

Default value: INF

twindow The size of the time interval over which the la-

t The beginning or end of the time interval over

Default value: not specified

tency is determined, i.e. the temporal interval of a trace in which the latency is determined.

which the latency is determined. This parameter is required for X-over-time analysis.

only one single <schedulable>, i.e. is the amount of time between the <activate> of the <schedulable> and the <end> of the <schedulable>.This includes scheduling effects of a concurrent access to a shared <resource>. One can distinguish between a static priority pre-emptive access (in case of OSEK and other operating systems) and a static priority non-pre-emptive access (in

The response time of a <schedulable> is equal to its [GENERIC](#page-174-0) [PROPERTY Transmission Time](#page-174-0) or [SPECIFIC PROPERTY Exe](#page-175-1)[cution Time](#page-175-1) in the case where the resource is exclusively available to this <schedulable>. In the presence of multiple <schedulables> that are ready at the same time, the resulting response

For each event triggered and for each mixed activation the follow-

• Event model of sporadic events including minimum arrival

case of CAN and most other networking systems).

times are defined by the actual schedule.

• Reference clock (optional) • Offset to reference (optional)

of a TimingDescriptionEventChain.

<span id="page-168-0"></span>**9.6.7 GENERIC PROPERTY Response Time**

<span id="page-168-1"></span>**Name** Response Time

**Description** The response time is the special case of the latency concerning

**Assumption and Precondition** For each periodic and for each mixed activation the following is

• Period

ing is known:

time

**Relation to AUTOSAR specifications** TIMEX defines the Response Time as LatencyTimingConstraint

**Table 9.21: Scope, Application, and Relation**

The is a part of the property [GENERIC PROPERTY Latency](#page-166-0) with the following param-

**Table 9.22: Relation between the general latency and the response time**

169 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**Generic parameter Actual value** <resource> Single <resource> <schedulable> Single <schedulable>

known:

**9.6.7.1 Scope and Application**

**9.6.7.2 Interface**

<span id="page-168-2"></span>eters:

<span id="page-169-1"></span>Notation TResponse(t, twindow, <schedulable X>, <schedulables>) Parameter *<schedulable X>* The <schedulable> for which to compute the response time.

**Table 9.23: Interface**

1. In the case of a large number of non-harmonic time bases, analysis time can grow beyond acceptable times. In this case, some offset relations can be ignored

**Description** The routing response time is the amount of time between the

**Application** The property supports the measurement of the routing perfor-

**Relation to AUTOSAR specifications** TIMEX defines the LatencyTimingConstraint of a TimingDescriptionEventChain.

**Table 9.24: Scope, Application, and Relation**

170 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Notation T(t, twindow, X...)

reception of a message/signal from the source network until the message/signal is ready for transmission on the target network.

mance of a router/gateway. This can help with the planning of time budgets for an end-to-end response time requirement or to

• The average communication scenarios are fully described. • The worst-case communication scenario is fully described. • The impact of other functions implemented on the gateway

• Buffers are sufficiently large, no buffer overflows occur

verify the timing requirements of a router/gateway.

on the routing are fully known.

• The routing protocol is fully described. • The buffering strategies are known.

The expression of the response time as defined is limited in some sense:

during analysis which may slightly decrease accuracy.

<span id="page-169-0"></span>**9.6.8 SPECIFIC PROPERTY Response Time (Routing)**

<span id="page-169-2"></span>**Name** Routing Response Time

**9.6.7.3 Expressiveness**

**9.6.8.1 Scope and Application**

**Assumptions & Preconditions**

<span id="page-169-3"></span>**9.6.8.2 Interface**

*<schedulables>* The remaining <schedulables> interacting with <schedulable X>.

Possible<Statistical Qualifiers> All in the introduction mentioned

Range 0 to infinity

an optimistic approximation of the worst-case routing response time.

<span id="page-170-0"></span>**9.6.9 SPECIFIC PROPERTY Response Time (CAN)**

<span id="page-170-1"></span>**Name** Frame response time (CAN)

**9.6.8.3 Expressiveness**

quirement, that involves a router/gateway.

**9.6.9.1 Scope and Application**

gateway.

Parameters *X* The information package for which to com-

**Table 9.25: Interface**

The routing response time for the different routing paths of a router/gateway alone, does not provide any meaningful indication on the resource utilization of the router/ gateway. A better indication for this is provided by the processing load on a router/-

The routing response time analysis can be used to verify if the router/gateway fulfills the timing requirements or helps to define time budgets for an end-to-end timing re-

If a worst-case scenario cannot be defined, model based formal analysis methods can be applied to determine an upper bound for the worst-case routing response time. Alternatively a measurement or simulation over a long time period can be used to find

**Description** The property provides the total time from when a frame is ready

on a receiving ECU). **Application** The property allows assessing the communication delay of a tim-

171 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

pute the response time

tency is determined. Default value: INF

over-time analysis.

Default value: not specified

twindow The size of the time interval over which the

t The beginning or end of the time interval

routing response time is determined, i.e. the temporal interval of a trace in which the la-

over which the routing response time is determined. This parameter is required for X-

to send (<activate>, i.e. placement of the frame in an output message buffer of the CAN driver) until a frame is completely transmitted over a bus (<end>, i.e. usually leading to a Rx IRQ

ing critical frame. The property can be used for computation of the real-time slack (available bandwidth after accommodating all

frames specified in the communication matrix).

• all communication on the bus is error free, i.e. every trans-

• of all frames in a network that are ready to send, the CAN bus always selects the one with the lowest CAN-ID for

ingDescriptionEventChain. The TimingDescription-EventChain for the response time of a CAN frame can be de-

Frame(TDEventType=frameTransmittedOnBus).

• stimulus event: TDEvent-Frame(TDEventType=frameQueuedForTransmission) • response event: TDEvent-

mission takes place exactly once.

For each frame on the bus, the following is known:

• Frame length including stuff bits

transmission.

• activation pattern

• CAN-ID

• offsets

fined as follows:

**Relation to AUTOSAR specifications** TIMEX defines the LatencyTimingConstraint of a Tim-

**Table 9.26: Scope, Application and Relation**

The Response Time (CAN) is an instance of the property [GENERIC PROPERTY Re-](#page-168-0)

Parameter *frame X* The frame for which to compute the response

**Table 9.27: Interface**

The expression of the response time for CAN as defined is limited in some sense:

response times than as defined by this property.

1. Due to internal buffer structure, some CAN controllers may not be able to always provide the frame with the lowest CAN-ID (highest priority) that is ready to send to the bus arbitration. This can lead to a priority inversion with potentially larger

172 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

*stuff bits* The number of stuff bits to be assumed during

Notation TResponse(t, twindow, frame X)

time.

analysis.

**Assumptions and Precondition** It is assumed, that

**9.6.9.2 Interface**

**9.6.9.3 Expressiveness**

<span id="page-171-0"></span>[sponse Time.](#page-168-0)

2. It is difficult to measure latency in target setups. While it is easy to identify the transmission complete events by probing the bus, the point in time when a frame becomes ready to send is more difficult (black box measurement). One option is to estimate the time by checking the bus busy time before the transmission complete event. Another option is to combine an ECU internal trace with the

These constraints are in part relaxed by current research such as [\[20\]](#page-11-1), [\[21\]](#page-11-2).

173 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

network trace using a reference time base.

runnable entity through termination of this runnable entity occurrence. That time span includes all times when the state is active (<running>) or passive (<ready>) until the execution is com-

runnable executions are inside of an allowed time frame. This time frame usually contains a minimum and maximum border defined by a multi-dimensional time, which is the AUTOSAR element to annotate time in various units. From the response time

• full AUTOSAR name including namespace for every

runnable entities in the SW-C timing view. In the following a way to analyze the reaction time, which is the notation in AUTOSAR TIMEX for what is called response time in this document, is pre-

• stimulus event: TDEvent-Frame(TDEventType=runnableEntityActivated) - refer-

• response event: TDEvent-Frame(TDEventType=runnableEntityTerminated) - ref-

no additionally information, such as load, can be derived.

• all runnable state transitions can be analyzed.

encing the runnable entity of interest

erencing the runnable entity of interest

<span id="page-173-0"></span>**9.6.10 SPECIFIC PROPERTY Response Time (ECU)**

**Assumptions and Precondition** It is assumed, that

<span id="page-173-1"></span>**Name** Response time of a runnable entity (ECU)

pleted.

sented:

**Description** The property provides the total time between activating a

**Application** The property allows assessing whether the reaction times of

runnable of interest

**Relation to AUTOSAR specifications** TIMEX does provide timing description events for the element of

**Table 9.28: Scope, Application and Relation**

The Response Time (ECU) is an instance of the property [GENERIC PROPERTY Re-](#page-168-0)

Parameter *runnable entity X* The runnable entity for which to compute the response time.

tion time.

**Table 9.29: Interface**

174 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

*event chain* The event chain used for analyzing the reac-

Notation TResponse(t, twindow, runnable entity X)

**9.6.10.1 Scope and Application**

**9.6.10.2 Interface**

<span id="page-173-2"></span>[sponse Time.](#page-168-0)

**9.6.10.3 Expressiveness**

tain further information:

mapped to.

performed.

**9.6.11.2 Interface**

**9.6.11.1 Scope and Application**

<span id="page-174-2"></span>[Time](#page-168-0) with the following parameters:

The expression of the response time for runnable entites in ECUs as defined can con-

1. It provides information about the point in time of activating the execution context,

2. Using the reaction time for runnable entities enables to analyze the reaction time

3. To describe the reaction time of an OsTask, the above mentioned event can be used as well. By referencing the last called runnable entity of a task the reaction time of the runnable entity becomes equivalent to the OsTask reaction time it is

4. The reaction time is highly depending on the task scheduling inside of the ECU. In order to find the reason for a certain reaction time further analysis have to be

**Description** The property is the special case of the response time without con-

**Relation to AUTOSAR specifications** There is no direct constraint related to transmission times defined

**Table 9.30: Scope, Application, and Relation**

The Transmission Time is a part of the property [GENERIC PROPERTY Response](#page-168-0)

**Table 9.31: Relation between the general latency and the transmission time**

175 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**Generic parameter Actual value** <resource> Single <resource> <schedulable> Single <schedulable>

referenced ExecutableEntity.

cerning any scheduling effects. The property provides the pure time for transmitting a <schedulable> on a single <resource> without considering any other <schedulable> on this <resource>.

in TIMEX. However the transmission time could be defined similar to the ExecutionTimeConstraint by using Frame or PDU as

usually the OsTask, until the runnable entity itself is executed.

of server runnables inside of client server interfaces.

<span id="page-174-0"></span>**9.6.11 GENERIC PROPERTY Transmission Time**

<span id="page-174-1"></span>**Name** Transmission time

<span id="page-175-2"></span>Notation TResponse(t, twindow, <schedulable X>)

<span id="page-175-0"></span>**9.6.12 SPECIFIC PROPERTY Transmission Time (CAN)**

<span id="page-175-3"></span>**Name** Transmission time (CAN)

<span id="page-175-4"></span>[Transmission Time](#page-174-0) with the parameters described in Table [9.8.](#page-158-1)

<span id="page-175-1"></span>**9.6.13 SPECIFIC PROPERTY Execution Time**

**Name** Execution Time (ET)

<span id="page-175-5"></span>**9.6.13.1 Scope and Application**

**Assumptions** n/a

**9.6.12.1 Scope and Application**

**9.6.12.2 Interface**

Parameter *<schedulable X>* The <schedulable> for which to compute the transmission time.

**Table 9.32: Interface**

**Assumptions and Precondition** For each frame on the bus, the following is known:

**Relation to AUTOSAR specifications** There is no specific property for the transmission time in TIMEX.

**Table 9.33: Scope, Application, and Relation**

be applied directly.

The Transmission time (CAN) is an instance of the property [GENERIC PROPERTY](#page-174-0)

Parameter *frame X* The frame for which to compute the transmis-

**Table 9.34: Interface**

**Description** The execution time indicates a time required for a certain com-

function or just a sequence of commands. **Goal** This property is a required input information for run time budgeting and the ECUs schedule feasibility.

176 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

putation. In this context a computation can be a runnable, a sub-

*stuff bits* The number of stuff bits to be assumed during

Notation TT ransmission(t, twindow, frame X)

sion time.

analysis.

• Frame length including stuff bits

The definition of [GENERIC PROPERTY Transmission Time](#page-174-0) can

**Relation to TIMEX** TIMEX defines an ExecutionTimeConstraint of an Exe-

**Table 9.35: Scope, Application, and Relation**

<span id="page-176-2"></span>The Execution Time is a part of the property [GENERIC PROPERTY Response Time.](#page-168-0)

Output The scalar result value is usually stated in micro-, milli- or

**Table 9.36: Interface**

For hard real-time systems an important statistical qualifier (also see [Section](#page-156-0) [9.3.5\)](#page-156-0) is the worst case execution time (WCET) that is required to complete a certain computation. The WCET is an indicator for resource consumption usually a predefined value must be reached or derived. To predict and proof the correct software execution the WCET is an important property. In practice it is recommended to use different timing methods to determine the WCET in order to gain the confidence of the result. These methods are static, dynamic and hybrid approaches. If it is not possible to determine the WCET in the field an upper safe limit needs to be used as equivalent. Based on the worst case execution time of several computations one or more WCRT (worst-case

response time) might be determined which in most cases are more relevant.

time and the maximum execution time usually indicate optimization potential.

For [ECU use case "Optimize Code"](#page-121-0) next to the WCET the average execution time can be interesting. Huge differences between the both of them or the average execution

<span id="page-176-0"></span>**9.7 Definition, Description and Classification of Timing Methods**

Roughly, the methods can be grouped in three main fields: simulation, analytical calculation and measurement. Another criterion to distinguish methods is to consider the origin of the data: model-based or measurement-based. This classification is closely related to the moment in which stage of the timing process the method can carry out

177 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

nanoseconds.

<span id="page-176-1"></span>**9.7.1 Classification and Relation of Methods**

(in the specification phase or verification phase).

Range 0 to infinity

**9.6.13.2 Interface**

**9.6.13.3 Expressiveness**

"'gross"', i.e. calls to external functions are included.

cutableEntity. The [SPECIFIC PROPERTY Execution](#page-175-1) [Time](#page-175-1) as defined above corresponds to the executionTimeType

<span id="page-177-1"></span><span id="page-177-0"></span>**9.7.1.1 Analytical calculation**

methods described in [Section](#page-176-0) [9.7.](#page-176-0)

surements.

for concept verification or solution space exploration.

**Static Code Analysis** works on the source code or binary code level of an executable software or part of it. A distribution of [SPECIFIC PROPERTY Execution Time](#page-175-1) is determined. Therefore the call graph and the instruction sequence is reconstructed and analyzed. A lower limit for the BCET (best case execution time) and the upper bound for the WCET (worst case execution time) is calculated for a given code fragment (e.g. a function) by applying [Statistical Qualifier.](#page-155-1) Beside the software that should be analyzed, symbol information and annotations for additional constraints (e.g. build options, range of input values, integration/hardware specific constraints) must be provided. Any real core execution time is guaranteed to be within this interval, as long as this fragment is not interrupted. Furthermore, any data present only at run-time (e.g. upper bounds on the loop iterations and the content of dynamic function pointers) has to be provided manually in the form of additional annotations. For a proper static code analysis the target hardware behavior must be known in detail (e.g. access time for different memory areas, caching, and so forth). In modern systems the behavior model can be quite complex and therefore limitations regarding the results precision may occur. The results of static code analysis should be validated with the results from alternative

**Scheduling analysis** Based on the model of a certain scheduler (e.g. a certain RTOS), scheduling analysis tools take minimum/maximum core execution times and an application model as input and provide e.g. the guaranteed WCRT. This allows checking whether any deadlines will be missed under the given conditions. For each task's and interrupt's worst case, a trace is generated allowing to analyze the run time situation under which it occurs. The execution times fed into the analysis can be either budgets, estimations, or outputs from other tools, e.g. statically analyzed BCET/WCET or traced/measured data. Thus, scheduling analysis allows to verify new concepts without implementing them as an advandage. Furthermore existing concepts can be amended

**Network analysis** Network analysis for a single network segment computes the worstcase response time for each frame/package transferred via the network. This is usually possible based on the same type of design data that is needed to configure the connected ECUs (e.g. AUTOSAR System Extracts). The main information is the (gross) size of each frame/package (e.g. based on the size of the contained signals/parameters and the protocol header), the frame's transfer properties (i.e. its cycle time or debounce time of external triggers), and of course the transmission speed of the network. The analysis takes conflicts on the networks and synchronization between frames into account when computing the worst-case response times. This basic result can be aggregated into a complete timing profile for a bus or gated network. In case of highly dynamic timing behavior network analysis can be mixed with measurement-based approaches by replacing model-based design data with event traces from actual mea-

**Compositional analysis** Compositional analysis allows to consider an activity chain consisting of different <schedulable> on different <resources>. It adds the chained response time of different <schedulable> on one <resource> in a first step and then

178 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-178-0"></span>the response time of the resources. If a worst case consideration is made, this method can be very conservative as in reality the probability of a worst case response time on several chained resources is by far lower than the probability of a single resource worst

In general, a simulation needs enough runs (simulation time) to ensure a statistical relevance of the results and to cover the parameter space of all degrees of freedom

**Code simulation** Code simulators simulate the execution of given binary code for a certain processor. A wide variety of code simulators exist. Simple instruction set simulators provide very limited information about the execution time whereas complex simulators consider also pipeline- and cache-effects. To achieve reliable WCET information from a code simulator, it has to be embedded into a test environment which actually

**Scheduling simulation** Scheduling simulators provide similar functionality as the scheduling analysis. Instead of calculating the results, they simulate run time behavior. The observed timing information and generated traces are the main output. If the worst case scenarios are simulated, the observed response times will equal the WCRTs. Some simulators allow task definitions in C language so that complex applications models are supported while offering a specification language well known to

**Network simulation** Network simulation is the technique of predicting the actual timing of a bus segment or network of segments based on models of the actual configurations. These models are typically derived from the same design data is needed to configure the connected ECUs (e.g. AUTOSAR System Extracts). The main information is the size of each frame/package (e.g. based on the size of the contained signals/parameters and the protocol header), the frame's transfer properties (i.e. its cycle time or debounce time of external triggers), and of course the transmission speed of the network. The network simulator is specific to a particular network protocol and will typically create random traffic within the bounds specified by the model data and unroll specific schedules. These schedules can be investigated with respect to resulting frame response times, network load and so on. As another kind of network simulation the remaining bus simulation is not a timing specific method, but many timing issues like arbitration latency, jitter, high load behaviour, etc. can be carried out on a real physical layer for experimental purposes. As a result other simulation methods can be verified.

**Processor-In-The-Loop Simulation (PIL)** is used to determine timing properties like [SPECIFIC PROPERTY Execution Time](#page-175-1) or [GENERIC PROPERTY Load](#page-161-3) of a specific software system. Therefore the compiled software will be executed in the embedded target processor on an evaluation board, a prototype hardware or the actual ECU. In order to be able to execute the software correctly the required run-time environment

179 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

(e.g. the jitter of the send requests, the sending arrangement of the frames).

case, which by itself is conservative.

causes the worst case to be simulated.

**9.7.1.2 Simulation**

automotive engineers.

<span id="page-179-1"></span>will be simulated. The simulation platform stimulates and calls the software under investigation. During the execution the required output data is captured. The output data is analyzed to derive the required timing properties. To carry out a PIL the analyzable executable (e.g. elf file) and input vectors for stimulation must be provided. The results of the PIL simulation should be validated with the results from alternative

The input stimuli vector which will be used for the PIL needs to stimulate the software in a way that the highest physically possible code coverage is reached. The quality of the input stimuli vector shall be shown in a separate "input stimuli vector acceptance test" which proofs an appropriate coverage. The accuracy of the result strongly depends on

The tracing solution which captures the output data must have the capability to measure the execution time between defined profiling points. Profiling points define the

• [ECU use case "Collect Timing Information of a SWE"](#page-108-1)

• [ECU use case "Verification of Timing"](#page-111-2)

• [ECU use case "Optimize Scheduling"](#page-118-0)

• [SPECIFIC PROPERTY Execution Time](#page-175-1)

• [GENERIC PROPERTY Response Time](#page-168-0)

• [ECU use case "Optimize Code"](#page-121-0)

• [GENERIC PROPERTY Load](#page-161-3)

**Table 9.37: Relation**

**Discrete-Event-Simulation (DES)** is used to simulate the dynamic behavior of the system. It models the operation of a system as a discrete sequence of events in time. Each event occurs at a particular instant in time and marks a change of state in the system. The method can be applied whenever a timing model of the system is available. The results of this method are timing properties of the system. A [Timing Model](#page-201-3) of the system must be available and the accuracy of the result strongly depends on the

180 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• [ECU use case "Optimize Timing of an ECU"](#page-116-0)

methods described in [Section](#page-176-0) [9.7.](#page-176-0)

the quality of the input stimuli vector.

<span id="page-179-0"></span>Referencing Use-cases

Referencing Timing Properties

quality of the input model.

start and end point for the measurement.

• [ECU use case "Collect Timing Information of a SWE"](#page-108-1) • [ECU use case "Create Timing Model of the entire ECU"](#page-105-0)

• [ECU use case "Verification of Timing"](#page-111-2) • [ECU use case "Optimize Scheduling"](#page-118-0)

• [GENERIC PROPERTY Response Time](#page-168-0)

• [SPECIFIC PROPERTY Execution Time](#page-175-1)

• [GENERIC PROPERTY Load](#page-161-3)

**Table 9.38: Relation**

**Hardware-In-The-Loop Simulation (HIL)** can be used to determine timing properties like [GENERIC PROPERTY Response Time](#page-168-0) or [GENERIC PROPERTY Load](#page-161-3) of a spe-

To carry out a HIL simulation the software must be integrated to the actual ECU. The ECU is connected to a so called Hardware-In-The-Loop simulator which is able to simulate car's environment that is required for the proper functionality of the ECU. During the simulation the desired output data is captured. The output data is analyzed

The input stimuli vector needs to stimulate the ECU software in a way that the highest physically possible code coverage is reached. The accuracy of the result strongly

The tracing solution must have the capability to measure the execution time between defined profiling points. Profiling points define the start and end point for the measure-

• [ECU use case "Collect Timing Information of a SWE"](#page-108-1)

• [ECU use case "Verification of Timing"](#page-111-2)

• [GENERIC PROPERTY Response Time](#page-168-0)

• [SPECIFIC PROPERTY Execution Time](#page-175-1)

• [GENERIC PROPERTY Load](#page-161-3)

**Table 9.39: Relation**

181 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-180-0"></span>Referencing Use-case

Referencing Timing Properties

cific ECU software.

ment.

<span id="page-180-1"></span>Referencing Use-case

Referencing Timing Properties

to derive the required timing properties.

depends on the quality of the input stimuli vector.

<span id="page-181-2"></span><span id="page-181-1"></span>**9.7.1.3 Measurement and Tracing**

device and shall fulfill the sampling theorem.

information is provided.

recommended.

<span id="page-181-0"></span>**9.7.2 Overview of regarded Methods**

**Measurement on ECU level** Timing measurement is often based on hook routines which are invoked by the RTOS. The real system is analyzed and the observed timing

**Measurement on Network level** The timing measurement is done by special hardware connected to the hardware of the real network. Depending on the protocol and the applied measurement device the time stamp is imprinted at different point in time during the transmission of the relevant <schedulable>. The accuracy is given by the tracing

**Tracing** observes the real system. Tracing means persistent recording of measurement data streams. This can be recording of discrete events or sampled and quantized data from time contiguous sources in combination with a time stamp. For dedicated events, time stamps together with event information is placed in a trace buffer. The selection of events can be very fine grained like for flow traces which allow reconstructing the execution of each machine instruction or coarse grained like when tracing scheduling related events only. Tracing can base on instrumentation (i.e. software modification) or on special tracing hardware. Traces can be visualized and analyzed offline, e.g. for debugging purposes. Different kinds of timing information can be extracted from a trace. Sometimes an implicit protocol overhead has to be included for

the correct computation (e.g. stuff bits for load computation on CAN).

**9.7.1.4 Determination of the Comparability of the Different Methods**

manner depending on the sample/probe size (measurement/simulation time).

The fields for all methods are analysis, simulation and measurement.

Comparing analysis on one hand and simulation/measurement on the other hand the loads shall be coincident in the long-time limit (under identical boundary conditions). The difference vanishes if all parameters are chosen in the same manner. In general, the simulation and the observation yield an optimistic approximation in the same

In order to compare the results of different methods (especially simulation/analysis and measurement) a check that all <schedulables> are contained in the output is highly

182 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-182-1"></span>**NW/ECU Group Name**

<span id="page-182-0"></span>**9.7.3 GENERIC METHOD Determine Load**

System NW / ECU

**9.7.3.1 Scope and Application**

<span id="page-182-3"></span>**9.7.3.2 Classification**

**9.7.3.3 Relation**

Generic Load [GENERIC METHOD Determine Load](#page-182-0) NW Load [SPECIFIC METHOD Determine Load \(CAN\)](#page-183-0) Generic Latency [GENERIC METHOD Determine Latency](#page-187-0)

[\(CAN\)](#page-191-0)

terval.

Applied Protocol CAN / FlexRay / OSEK / AUTOSAR etc. Approach Analysis / Simulation / Measurement

NW Latency [SPECIFIC METHOD Determine Response Time](#page-191-0)

**Table 9.40: Overview of regarded Methods**

<span id="page-182-2"></span>Description The method yields the load (distribution) over a defined time in-

Reasoning The method supports the estimation of the resource needs in

**Table 9.41: Scope and Application**

**Table 9.42: Classification**

<span id="page-182-4"></span>Requirements Interface input and boundary conditions (see Table [9.44\)](#page-183-1)

Process Steps The method shall be applied during the following process steps:

183 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• Verification of a software implementation / of data definition and of the configuration of communication networks

• Requirement analysis for further development • Resource optimization during development phase

ECUs, gateways and of the network, respectively.

(Pre) Timing Property Depending on implementation this method requires the tim-

**Table 9.43: Relation**

[ecution Time\)](#page-175-1)

<span id="page-183-1"></span>Input The method requires parameters such as:

munication)

condition • Environmental states (like driving states)

Belonging Post Timing Property [GENERIC PROPERTY Load](#page-161-3)

**9.7.3.4 Interface**

Boundary condition, Settings and Variants, Pre-

**9.7.3.5 Implementation**

**9.7.4.1 Scope and Application**

ing properties transmission time and/or execution time of all <Schedulables> on the considered <Resource> (e.g. [GENERIC](#page-174-0) [PROPERTY Transmission Time](#page-174-0) and [SPECIFIC PROPERTY Ex-](#page-175-1)

• <Schedulables> (e.g. tasks/frame/PDUs) with their overall times (transmission time, execution time), their activation pattern (e.g. periodic/cyclic, sporadic) and potentially other parameters (e.g. stuff-bits in case of CAN Bus com-

• Transmission/execution speed of the regarded <single resource> (e.g. CAN bus speed or processor speed)

• Model of the spontaneous occurrence of <schedulable> (e.g.event-triggered frames) / approximation of the occur-

captured by the timing property [GENERIC PROPERTY Load.](#page-161-3)

rence of the spontaneous events

Output The result of this method is the load on a <resource> (NW/ECU)

**Table 9.44: Interface**

The implementation of the method for deriving the load of a network or of an ECU depends on the considered approach, namely analysis, simulation or measurement.

<span id="page-183-2"></span>Brief Description The method yields the load (distribution) on a CAN bus over a

Reasoning The method supports the determination of the resource needs of

**Table 9.45: Scope and Application**

184 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Implementation details can be found in the corresponding specific methods.

defined time interval.

a CAN network.

<span id="page-183-0"></span>**9.7.4 SPECIFIC METHOD Determine Load (CAN)**

<span id="page-184-1"></span>**9.7.4.2 Classification**

**9.7.4.3 Relation**

**9.7.4.4 Interface**

<span id="page-184-0"></span>[Determine Load.](#page-182-0)

**9.7.4.5 Limitation in Application**

average and a maximal number of stuff-bits.

different configurations.

System NW Applied Protocol CAN

Approach Analysis / Simulation / Measurement

<span id="page-184-2"></span>Requirements Interface input (see Table [9.48\)](#page-184-0)

Belonging Post Timing Property [SPECIFIC PROPERTY Load \(CAN\)](#page-163-0)

**Table 9.46: Classification**

Process Steps The method shall be applied during the following process steps:

(Pre) Timing Property The method requires the [SPECIFIC PROPERTY Transmission](#page-175-0)

**Table 9.47: Relation**

The specific method Determine Load (CAN) is an instance of the [GENERIC METHOD](#page-182-0)

Input The method requires the CAN parameters defined in [9.7](#page-157-3) and [9.8.](#page-158-1) Output The result of this method is the load on a CAN bus captured by the [SPECIFIC PROPERTY Load \(CAN\).](#page-163-0)

**Table 9.48: Interface**

At the moment, there is no established treatment for the spontaneous occurrence of event-triggered frames. Therefore, a unified model or activation pattern for the spontaneous occurrence has to be applied in order to achieve comparable results between

A general treatment for the calculation of stuff-bits is missed. Therefore, different assumptions regarding the number of stuff bits shall be considered, i.e. a minimal, an

185 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

CAN bus

• Verification of data definition and of the configuration of a

• Requirement analysis for further development • Resource optimization during development phase

[Time \(CAN\)](#page-175-0) of all frames on the considered CAN bus.

**9.7.4.6 Implementation**

period or with a specified period for the latter one.

L(tframe, tcycle(frame)

Bit is the high data rate of the bus.

stuff bits. The event-triggered frames are neglected.

The method for deriving the bus load for a CAN bus by analysis is based on mathematical formulas. These formulas can be implemented in a tool which supports the import of input parameters, the calculation of the load values and the export of the results.

The method has to enable the calculation of optimistic (best-case), average and pessimistic (worst-case) bus load values. For that purpose, different assumptions regarding the number of stuff-bits shall be implemented, i.e. a minimum number (for the optimistic approach), an average number, and a maximum number (for the pessimistic approach). Furthermore, different models of the event-triggered frame activation patterns shall be supported. The derivation of the load by analysis takes into the consideration the cyclic events with their periods and the spontaneous events with an event model. For example, the spontaneous events can be modeled with their debounce times as a "cycle" or with their maximum occurrence rate. Depending of the pessimistic or optimistic approach the calculation can estimate the upper bound with the lower limit of the

The formula to calculate the bus load includes the pessimistic/optimistic approach depending on estimation of the stuff-bits for the analysis (see the formula for the stuff bits below, for CAN frames with 29-Bit Identifier there are deviations). The CAN parameters

stuff bits(frame) + (47 + 8 ∗ payloadlength(frame)[Byte]) ∗ τBit (9.1)

frame

tframe tcycle(frame)

(9.2)

high Bit (9.3)

, payloadlength(frame)) = X

Whereas payload length (in Byte) is the length of the data part of the CAN frame, tbit is

stuff bits(frame)+30∗τBit+(30+8∗payloadlength(frame)[Byte])∗τ

This approach estimates the bus load generated by the periodic messages on a bus during an infinitely long time window (twindow is infinity, the present point in time t does not play any role). The time for a frame is maximized due to a conclusion of all possible

For CAN, different assumptions for stuff bits shall be implemented (minimal, average, maximal). Depending on the implemented approach, the calculation shall include a

186 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

the time for the transmission of one bit, tcycle is the specified period.

Alternatively, it follows for CAN-FD (for frame length larger than 16 Byte)

**9.7.4.6.1 Analysis**

are given in [9.6.](#page-157-4)

tframe = t

high

where τ

tframe = t

%

minimum (optimistic approach), an average or a maximum (pessimistic approach) number of stuff-bits. For each frame the following calculation formula for the maximal stuffbit time shall be used. The average number of stuff-bit time can be derived by dividing

Every frame is simulated with its individual activation pattern (periodic, event triggered or mixed activation). Furthermore even for event triggered frames, different models for their activation patterns shall be supported. Different payloads may lead to different numbers of stuff bits which have to be considered for the computation of the frame time. In the simulation all frames try to access the network at their trigger points in time, but only the frame with the highest priority (lowest ID) gains the access to the bus. Regarding a temporal averaging interval twindow the bus load is given as a ratio of

The formula to calculate the bus load for CAN from a measurement is equal to the

tframe is again the time for each individual frame. The result is strongly dependent on the averaging (measurement) interval tW indow. In the short time the limes of the load can reach 100%. Important is to include the stuff bit overhead for the correct

187 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

frame∈twindow

frame∈twindow

tframe twindow

tframe twindow

34 + 8 ∗ payloadlength(frame)[Byte] 4

> 5 + 8 ∗ payloadlength(frame)[Byte] 4

by 2.

t

t

**9.7.4.6.2 Simulation**

**9.7.4.6.3 Measurement**

formula of the simulation and given by:

stuff bits(frame) = 4 ∗ τBit +

stuff bits(frame) =

\$

" 7 + \$

the time for the sending of all frames to this interval:

where tframe is the time for each individual frame.

computation of the frame time and therefor of the load.

The equivalent formula for CAN-FD (for frame length larger than 16 Byte) is

L(tframe, twindow, t) = X

L(tframe, twindow, t) = X

AUTOSAR FO R24-11

∗ τBit (9.4)

high Bit (9.5)

(9.6)

(9.7)

%# <sup>∗</sup> <sup>τ</sup>

<span id="page-187-0"></span>**9.7.5 GENERIC METHOD Determine Latency**

System ECU / Network

<span id="page-187-1"></span>Brief Description The method yields the latency of <schedulables> when executed

Reasoning The method supports the estimation of the resource needs in

**Table 9.49: Scope and Application**

**Table 9.50: Classification**

Process Steps The method shall be applied during the following process steps:

(Pre) Property Depending on implementation this method requires the tim-

**Table 9.51: Relation**

188 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• Verification of an software implementation / of data definition and of the configuration of communication networks

ing properties transmission time and/or execution time of all <Schedulables> on the considered <Resource> (e.g. [GENERIC](#page-174-0) [PROPERTY Transmission Time](#page-174-0) and [SPECIFIC PROPERTY Ex-](#page-175-1)

• Requirement analysis for further development • Resource optimization during development phase

ECUs and gateways and of the network, respectively.

on <resources>.

Applied Protocol CAN / FlexRay / OSEK / AUTOSAR etc. Approach Analysis / Simulation / Measurement

[ecution Time\)](#page-175-1).

Belonging Post Property [GENERIC PROPERTY Latency](#page-166-0)

<span id="page-187-3"></span>Requirements Interface input, see Table [9.52.](#page-188-1)

**9.7.5.1 Scope and Application**

<span id="page-187-2"></span>**9.7.5.2 Classification**

**9.7.5.3 Relation**

• Implementation of the software, analyzable executable

• <Schedulables> (e.g. tasks/frame/PDUs) with their overall times (transmission time, execution time), their activation pattern (e.g. periodic/cyclic, sporadic) and other parameters (e.g. stuff-bits in case of CAN communication) • Scheduling/priority rules (e.g. preemptive, nonpreemptive, mixed-preemptive) on the <resource>

• Transmission/execution speed of the regarded <resource>

• Model of the spontaneous occurrence of <schedulables> (e.g. event triggered frames) / Approximation of the occur-

[PROPERTY Latency](#page-166-0) for all <schedulables> (frames/tasks) on a

significantly impacted by the delay caused by routing a message from one network to another.The method supports the determination of the delay caused by routing messages or to measure

(e.g. CAN bus, processor speed)

rence of the spontaneous events

Output The result of this method are timing properties of type [GENERIC](#page-166-0)

**Table 9.52: Interface**

The implementation of the method for deriving the latencies of <schedulables> on <resource> (i.e. networks or ECUs) depends on the considered approach, namely analysis, simulation or measurement. Implementation details can be found in the corre-

<span id="page-188-2"></span>Brief Description The method yields the response time for routing a message from

Reasoning The response time for an event chain across networks can be

**Table 9.53: Scope and Application**

189 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

the routing performance of a router/gateway.

one network to another.

(e.g. elf file), input vectors for stimulation a.s.o.

**9.7.5.4 Interface**

Boundary condition, Settings and Variants, Pre-

**9.7.5.5 Implementation**

sponding specific methods.

**9.7.6.1 Scope and Application**

<span id="page-188-1"></span>Input The method requires parameters such as:

condition • Environmental states (like driving states)

<span id="page-188-0"></span>**9.7.6 SPECIFIC METHOD Determine Response Time (Routing)**

<resource> (NW/ECU).

<span id="page-189-1"></span>**9.7.6.2 Classification**

**9.7.6.3 Relation**

**9.7.6.4 Interface**

Boundary condition, Settings and Variants, Pre-

System Network Applied Protocol Unspecific

Approach Analysis / Simulation / Measurement

<span id="page-189-2"></span>Requirements Interface input, see Table [9.56.](#page-189-0)

[ecution Time\)](#page-175-1).

<span id="page-189-0"></span>Input The method requires parameters such as:

condition • Environmental states (like driving states)

Belonging Post Property [SPECIFIC PROPERTY Response Time \(Routing\)](#page-169-0)

**Table 9.54: Classification**

Process Steps The method shall be applied during the following process steps:

(Pre) Property Depending on implementation this method requires the tim-

**Table 9.55: Relation**

• Verification of an software implementation / of data definition and of the configuration of communication networks

ing properties transmission time and/or execution time of all <Schedulables> on the considered <Resource> (e.g. [GENERIC](#page-174-0) [PROPERTY Transmission Time](#page-174-0) and [SPECIFIC PROPERTY Ex-](#page-175-1)

• Implementation of the router/gateway software, analyzable executable (e.g. elf file), input vectors for stimulation a.s.o. • <Schedulables> (e.g. tasks/frame/PDUs) with their overall times (transmission time, execution time), their activation pattern (e.g. periodic/cyclic, sporadic) and other parameters (e.g. stuff-bits in case of CAN communication) • Scheduling/priority rules (e.g. preemptive, nonpreemptive, mixed-preemptive) on the <resource>

• Transmission/execution speed of the regarded <resource>

• Model of the spontaneous occurrence of <schedulables> (e.g. event triggered frames) / Approximation of the occur-

(e.g. CAN bus, processor speed)

rence of the spontaneous events

190 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• Routing protocol/buffering strategy description

• Requirement analysis for further development • Resource optimization during development phase

Output The result of this method are timing properties of type [SPECIFIC](#page-169-0)

**Table 9.56: Interface**

At the moment, there is no established treatment for the spontaneous occurrence of event-triggered frames. Therefore, a unified model or activation pattern for the spontaneous occurrence has to be applied in order to achieve comparable results between different configurations and between the applied approaches i.e. analysis/simula-

The implementation of the method for deriving the routing latencies depends on the

In case of using an analytical approach the routing latency derivation is based on mathematical formulas. These formulas can be implemented in a tool which supports the import of input parameters, the calculation of the routing response time values and the

From the network side only frames from the source networks need to be simulated, that are processed by the router/gateway. This include messages that have to be actively filtered by the router/gateway and messages processed by a function on the gateway, if it takes away from the processing time for routing messages. From the gateway side message generated by the gateway need to be simulated, if they can delay the transmission of a routed message. Usually the ECUs of the networks connected by the router/gateway run asynchronous, so the simulation should support

For the routing the simulation needs to have a model of the network controllers, with there internal buffers. A model of the implementation of the routing protocol and the buffering strategies. A model of the schedulable entities implementing the routing and other schedulable entities running on the gateway, that can impact the scheduling of

191 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

considered approach, namely analysis, simulation or measurement.

path(s).

**9.7.6.5 Limitation in Application**

tion/measurement.

**9.7.6.6.1 Analysis**

export of the results.

**9.7.6.6.2 Simulation**

varying the start times for the frame transmissions.

**9.7.6.6 Implementation**

[PROPERTY Response Time \(Routing\)](#page-169-0) for one or more routing

the routing related schedulable entities.

**9.7.6.6.3 Measurement**

message on the target network.

**9.7.7.1 Scope and Application**

Advantages of the simulation are, that time of events can be determined at any point in the model. If the simulation is very performant, it can run faster than real-time, which makes it easier to observe longer time periods. The quality of results depend on the quality of the model. It is very challenging to create a model for the accurate generation of sporadic event messages. It may also be challenging to get an accurate model of a network controller, since they are intellectual property of the controller supplier and he

There are some challenges when measuring the routing latency. For a router without any trace access, timing event can only be recorded on the source- and target network. The recording needs to be done in a way that allows to synchronize the traces from the source- and target network. To avoid faults when measuring the routing latency, the target network should be idle during the measurement. Otherwise routing latency may include the time the router/gateway is waiting for the network to allow the transmission. This time is not part of the routing latency. It is part of the transmission time of the

For a gateway with trace access, the routing latency can be measured on the gateway without the difficulty to synchronize traces from different networks. But this method comes with other downsides. Depending on the trace capabilities the measurements may impact the timing behavior. Usually the exact event time of reception and ready for transmission cannot be measured. For reception the measurement may only be possible on interrupt notification of the reception, missing the processing time of message by the network controller and the time until the interrupt gets asserted by the CPU. For the transmission the latest possible measurement will be after the handover of the message to the network controller, missing the time the message is processed by the controller and may be waiting in the internal buffer of the network controller, before it is ready for transmission. For certain use cases, it may be possible to neglect these time values, since they are small compared to the overall routing latency. Or a time delta can be added to the routing response time to compensate for the measurement error.

<span id="page-191-1"></span>Brief Description The method yields the response time of a frame when transmitted

Reasoning The method supports the determination of the resource needs of

192 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

may not be willing to share all required implementation details.

<span id="page-191-0"></span>**9.7.7 SPECIFIC METHOD Determine Response Time (CAN)**

on a CAN bus.

a CAN bus.

**Table 9.57: Scope and Application**

193 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-193-1"></span>**9.7.7.2 Classification**

**9.7.7.3 Relation**

**9.7.7.4 Interface**

<span id="page-193-0"></span>[METHOD Determine Latency.](#page-187-0)

Boundary condition, Settings and Variants, Pre-

System Network Applied Protocol CAN

Approach Analysis / Simulation / Measurement

<span id="page-193-2"></span>Requirements Interface input, see Table [9.60.](#page-193-0)

Belonging Post Property [GENERIC PROPERTY Latency](#page-166-0)

[9.8,](#page-158-1) i.e.:

frames

condition • Environmental states (like driving states)

[sponse Time \(CAN\).](#page-170-0)

**Table 9.58: Classification**

Process Steps The method shall be applied during the following process steps:

(Pre) Property Depending on implementation this method requires the timing

**Table 9.59: Relation**

The specific method Determine Response Time (CAN) is an instance of the [GENERIC](#page-187-0)

Input The method requires parameters such as defined in [9.6,](#page-157-4) [9.7](#page-157-3) and

Output The result of this method is the response time of an individual

**Table 9.60: Interface**

194 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

• CAN-ID (i.e. priority) of all CAN frames

• Execution speed of the CAN bus

• The length / transmission time of all frames, their activation pattern (e.g. periodic/cyclic, sporadic) and stuff-bits

• Model of the spontaneous occurrence of event triggered

frame on a CAN bus captured by the [SPECIFIC PROPERTY Re-](#page-170-0)

CAN bus

• Verification of data definition and of the configuration of the

properties transmission time of all frames on the considered CAN

• Requirement analysis for further development • Resource optimization during development phase

bus [\(SPECIFIC PROPERTY Transmission Time \(CAN\).](#page-175-0))

**9.7.7.5 Limitation in Application**

tion/measurement.

**9.7.7.6.1 Analysis**

the export of the results.

**9.7.7.6 Implementation**

At the moment, there is no established treatment for the spontaneous occurrence of event-triggered frames. Therefore, a unified model or activation pattern for the spontaneous occurrence has to be applied in order to achieve comparable results between different configurations and between the applied approaches i.e. analysis/simula-

The implementation of the method for deriving the response time for CAN depends on

The method for deriving response times for a CAN bus by analysis is based on mathematical formulas. These formulas can be implemented in a tool which supports the import of input parameters, the calculation of the individual frame response times and

The method has to enable the calculation of optimistic (best-case), average and pessimistic (worst-case) response time values. For that purpose, different assumptions regarding the number of stuff-bits shall be implemented, i.e. a minimum number (for the optimistic approach), an average number, and a maximum number (for the pessimistic approach). Furthermore, different models of the event-triggered frame activation patterns shall be supported. The derivation of the response times by analysis takes into the consideration the cyclic events with their periods and the spontaneous events with an event model. For example, the spontaneous events can be modeled with their debounce times as a "cycle" or with their maximum occurrence rate. Depending of the pessimistic or optimistic approach the calculation can estimate the upper bound with

Typical model elementes required for deriving response times for CAN buses by analysis are: (i) the underlying scheduling policy, for CAN buses this being SPNP (Static Priority Non-Preemptive), (ii) for each CAN frame, the priority given by the CAN frame identifier, the frame length (see [9.6](#page-157-4) , [9.7\)](#page-157-3) and the activation pattern (see [9.9\)](#page-158-2) and (iii)

Based on these elements a formal analysis method, as for example presented in [\[19\]](#page-11-0),

195 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

the considered approach, namely analysis, simulation or measurement.

the lower limit of the period or with a specified period for the latter one.

the CAN bus speed (e.g. 100kBaud)( see table [9.7\)](#page-157-3).

computes response times for frames transmitted on CAN buses.

Every frame will simulate with its activation (periodic, event triggered or mixed). In the simulation all frames try to access the network at their trigger points in time. If the simulated network is occupied by another frame the frame in question is delayed at least as long the virtual occupation lasts. Further, the blocking time is so long as the frame in question has a lower priority than all other frames tried to transmit at the same time. The response time is given by the difference of the point in time of the completed

The measurement of the response time of the individual frame is only possible if the actual point in time for the send request is known. Thus, a correlated measurement with a common time base of the internal processes inside the ECU and on the network

The analysis, the simulation and the measurement should be implemented in a similar way. All boundary condition shall be revealed. Different algorithms can be applied as long as the results are identical under identical conditions. Any approximation shall be

The frames shall be implemented with different deviation from the specified period in case of cyclic activation. Different possibilities for modeling event-triggered activation patterns shall be supported. For the response time analysis, one has to take into consideration the cyclic events with their periods and the spontaneous events with an event model. E.g. the spontaneous events can be modeled with their debounce times as a "cycle" or with their maximum occurrence rate. Depending of the pessimistic or optimistic approach the calculation of the response time can estimate the upper bound

Comparing analysis on one hand and simulation/measurement on the other hand the values of simulation/measurement for the response time shall be approach the analysis results in the long-time limit (under identical boundary conditions). Depending on the analysis method the difference should be small. In general, the simulation and the observation yield an optimistic approximation in the same manner depending on the

196 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

with the lower limit of the period or with a specified period for the latter one.

**9.7.7.7 Determination of the Comparability of the Different Methods**

is necessary. One gets a distribution of the response time for each frame.

transmission and of the point in time of the send request.

signalized and the parameter for the cut-off shall be open.

sample/probe size (measurement/simulation time).

**9.7.7.6.2 Simulation**

**9.7.7.6.3 Measurement**

**9.7.7.6.4 General remarks**

In order to compare the results of different methods (especially simulation/analysis and measurement) a check that all frames are contained in the output is highly recom-

197 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

mended.

<span id="page-197-0"></span>**10 Artifacts for Timing Analysis**

<span id="page-197-1"></span>**10.1 Description of Timing Tasks**

<span id="page-197-2"></span>*Activity* **Collect Timing Requirements** *Brief Description* Collect Timing Requirements

ments and experiments.

an individual software component).

*Relation Type Related Element*

<span id="page-197-4"></span>*Activity* **Compose**

*Relation Type Related Element*

<span id="page-197-3"></span>*Activity* **Create Implementation**

*Relation Type Related Element*

Produces Implementation

*Brief Description* Create implementation of actual system

work products are described.

This chapter gives an overview of the artefacts (e.g. timing tasks, work products) from the use-cases. Additionally common elements for a timing model and timing-related

This section introduces timing tasks that have to be performed in order to accomplish the use-cases described in chapter [4,](#page-51-0) [5,](#page-63-0) [6](#page-79-0) and [7.](#page-101-0) Timing tasks are generic descriptions of typical operations that can be performed with different scope (i.e. an entire ECU or

*Description* Collect the known timing requirement from the specification documents. If nec-

Produces Timing Requirements Document (TIMEX Extract) (see table [Timing Re-](#page-202-0)

**Table 10.1: Task "Collect Timing Requirements"**

*Description* Compose lower level architecture elements (e.g. function) into a higher level

**Table 10.2: Task "Compose"**

*Description* The system is implemented according to the specification. If an existing imple-

198 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

segments into a timing property value for the complete chain.

Consumes Function specification document, timing analysis report (optional)

[quirements Document \(TIMEX Extract\)](#page-202-0))

*Brief Description* Compose fine-graind elements into more coarse-grained structures.

Performed by E/E architect, function architect, software architect, timing engineer

Performed by Timing engineer, function engineer and system engineer

Consumes Low-level architecture elements, Timing Analysis Report

Produces High level architecture element, Timing Analysis Report

be considered as soon as possible.

Consumes Existing implementation (optional), timing requirements Performed by Timing engineer, network engineer, system engineer

essary, find timing requirements in discussions/interviews with function owners and system architects. Derive new timing requirements from traces, measure-

architecture element (e.g. component) or timing property values of individual

mentation is available, this task can also be a manipulation or extension of the existing implementation. In both cases available timing requirements should

**Table 10.3: Task "Create Implementation"**

*Description* The model parameters are derived from timing-related information. Incom-

timing requirements should be considered if possible.

**Table 10.4: Task "Create Timing Model"**

*Brief Description* Decompose a higher level architecture element into lower level architecture

*Description* Decompose a higher level architecture element (e.g. feature) into lower level

**Table 10.5: Task "Decompose"**

*Description* In this task, the relevant timing parameters (e.g. latency) are identified for the

**Table 10.6: Task "Define Timing"**

*Description* Timing properties can be derived from a Timing Analysis Report from an ex-

199 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

isting implementation or for some messages directly from the communication

Performed by Timing engineer, network engineer, function engineer, function architect Produces Timing Requirement (see table [Timing Requirements Document](#page-202-0)

*Brief Description* Derive timing properties by analyzing an existing implementation.

considered level (e.g. feature) and requirement are defined for those.

Consumes Existing timing model (optional), timing requirements (optional)

architecture elements (e.g. functions).

Performed by E/E architect, function architect, software architect

*Brief Description* Define timing parameters and requirements

[\(TIMEX Extract\)](#page-202-0))

Predecessor Perform Implementation-Based Timing Analysis

Performed by Timing engineer, network engineer, system engineer

Produces Timing Model (see table [Timing Model](#page-201-3))

elements

Consumes High level architecture element

Produces Low-level architecture elements

plete information is estimated or generated based on synthesis-rules. Additional assumptions/operation scenarios/boundary conditions are documented. If an existing timing model is available, this task can also be a manipulation or extension of the existing timing model. In a model based development environment, the creation of a timing model can be used to elaborate different realization alternatives before taking the effort of implementation. In this case,

<span id="page-198-0"></span>*Activity* **Create Timing Model**

*Relation Type Related Element*

<span id="page-198-2"></span>*Activity* **Decompose**

*Relation Type Related Element*

<span id="page-198-3"></span>*Activity* **Define Timing**

*Relation Type Related Element* Consumes Architecture element

<span id="page-198-1"></span>*Activity* **Derive Timing Properties**

matrix.

*Relation Type Related Element*

*Brief Description* Create analyzable timing-model

Consumes Timing Analysis Report (see table [Timing Analysis Report](#page-201-1)) or Communication Matrix (see table [Communication Matrix](#page-201-2))

Produces ECU Timing (see table [ECU Timing](#page-201-4)) or Timing Requirements (see table [Timing Requirements Document \(TIMEX Extract\)](#page-202-0))

**Table 10.7: Task "Derive Timing Properties"**

*Description* Map an element (like a function or a task) to a hardware or software compo-

**Table 10.8: Task "Map"**

*Brief Description* Derive timing properties by performing timing analysis of the timing model *Description* Based on the timing model, analyze the timing (e.g. by simulation or static

Produces Timing Analysis Report (see table [Timing Analysis Report](#page-201-1)) with timing

**Table 10.9: Task "Perform Model-Based Timing Analysis"**

*Description* Set up the environment (e.g. HIL or car) for the device to be analyzed. As the

Produces Timing Analysis Report (see table [Timing Analysis Report](#page-201-1)) with timing

**Table 10.10: Task "Perform Implementation-Based Timing Analysis"**

200 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

analysis; see [Analytical calculation](#page-177-0) on page [178\)](#page-177-0) and derive the timing prop-

properties according to [Definition and Classification of Timing Properties](#page-161-0) on

set of test conditions (stimulation model) can strongly influence the timing behavior, it is an essential part of the test environment and it has to be described precisely if reproducibility is required. Measure/trace the observable events and derive the timing properties. See [Measurement and Tracing](#page-181-1) on page [182.](#page-181-1)

properties according to [Definition and Classification of Timing Properties](#page-161-0) on

Performed by Software architect, Network data engineer

Performed by Software architect, E/E architect, Function architect

<span id="page-199-0"></span>*Activity* **Perform Implementation-Based Timing Analysis**

*Brief Description* Gain timing properties by observing the actual implementation

Consumes Implementation, set of test conditions (stimulation model)

<span id="page-199-1"></span>*Activity* **Perform Model-Based Timing Analysis**

*Brief Description* Map an element to component

nent.

erties.

Performed by Timing engineer or test engineer

page [162](#page-161-0)

*Relation Type Related Element* Predecessor Create Timing Model

*Relation Type Related Element* Predecessor Create Implementation

Performed by Timing engineer or test engineer

page [162](#page-161-0)

Consumes Timing model

*Relation Type Related Element*

<span id="page-199-2"></span>*Activity* **Map**

Consumes Element

Produces Mapping

PDU -name, size

Core-n name speed

INTERRUPT-n: name prio scheduling

> Runnable-2 Runnable-n

> Runnable-1

prio scheduling

<span id="page-200-1"></span>*Activity* **Verify Timing**

*Relation Type Related Element*

Performed by Timing engineer

<span id="page-200-0"></span>**10.2 Timing Model Elements**

Interrupt Mapping INTERRUPT-1:

name prio scheduling

TASK-1: name prio scheduling

> Core-2 name speed

ECU

clock

name resources

Core-1

name speed

Task Mapping

NETWORK

config.

-type, transmission rate,

*Brief Description* Verify adherence of timing requirements against timing properties

fulfilled and which not.

graphic shows common artefacts on ECU and network level.

FRAME -name, ID (prio)

Runnable-2 Runnable-n

Predecessor Collect Timing Requirements, Perform Timing Analysis

table [Timing Analysis Report](#page-201-1))

*Description* Compare the timing requirements to the results of the timing analysis (timing

Consumes Timing Requirements Document (TIMEX Extract) (see table [Timing Re-](#page-202-0)

Produces Timing Verification Report (see table [Timing Verification Report](#page-202-1))

**Table 10.11: Task "Verify Timing"**

This section gives an overview of typical information necessary for a timing model. In general the type of information depends on the target architecture and different model elements, e.g. an ECU needs different artefacts to be configurable. The following

Runnable-1 TASK-n: name

<span id="page-200-2"></span>**Figure 10.1: Overview of common elements relevant for a timing model**

201 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

properties). Generate a report that documents which timing requirements are

[quirements Document \(TIMEX Extract\)](#page-202-0)),Timing Analysis Report (see

<span id="page-201-0"></span>**10.3 Work Products**

ECU Configuration Val-

ues

<span id="page-201-5"></span>**Name of Work Product Description**

to the use-cases described in chapter [4,](#page-51-0) [5,](#page-63-0) [6](#page-79-0) and [7.](#page-101-0)

Feature Feature is a customer vehicle function

*edge*.

Implementation A realization of the specification.

component.

Set of Test Conditions Test parameters generally used to provoke a failure

This section introduces timing-related work products that are the outcome of or input

Communication Matrix The Communication Matrix describes the sender and receiver of messages

Chain A chain defines a functional dependency between a start point(input) and an

Functional Architecture A model representation of the set of interconnected function blocks (function network). It is a result of the feature decomposition.

ECU Extract A document that describes the ECU specific view on the System Descrip-

<span id="page-201-4"></span>ECU Timing TimingDescription and TimingConstraints defined for a concrete ECU taking

Execution Manifest The execution manifest defines the process with all its properties. It is defined

One execution manifest is defined per process. Expert Knowledge In early stages of the development when measurements are not available yet,

Machine Manifest Description of deployment content for the configuration of the machine, independent of any service instances or applications. Mapping Assignment of an element (like a function or a task) to a hardware or software

Segment A segment is a part of a chain. A segment can be a sub function mapped onto

<span id="page-201-3"></span>Timing Model A model representation of the system that is sufficiently complete to analyze

Timing Analysis Report A document summarizing the timing properties of the system. It can consoli-

202 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Functional Requirements A functional requirement is a specification of a behavior of a system.

plementation) into account.

E/E Architecture Model A model representation of the networks, gateways and ECUs

the communication links connecting these sub function.

<span id="page-201-2"></span>exchanged on a network and the properties of these messages. E.g. the length of the messages, the interpretation of the message data, the cycle time of a message, debounce time of messages or number of message repetitions.

end point(output) of a function. If a function is implemented as a distributed function, the chain is composed of segments in the form of sub functions and

tion. Among other information it contains the Atomic Software Components mapped to the ECU and a description of the network interfaces of the ECU.

the ECU configuration and the ECU Software Composition (including their im-

They are a collection of all configuration values for an ECU. This includes the configuration settings of the RTE with the runnable to task mapping and the configuration settings of the OS with the description of tasks and interrupts.

for a specific machine by referencing its modes in the startup configuration.

still decision have to be made to progress the development. These decisions are made based on estimates or best guesses from an experienced engineer. In the SPEM diagrams this is represented by this work product *Expert Knowl-*

a computation resource or a communication link connecting two sub functions.

<span id="page-201-1"></span>the timing properties of the system e.g. through simulation or formal methods.

date both measurement-based as well as model-based timing properties.

A document containing an explicit set of timing-related requirements. This document may be included e.g. in a specification document handed from an

**a)** timing-requirements related to the functionality (e.g. reaction time to driver

**b)** timing-requirements related to the platform (e.g. load constraints for all

in the system and in how far they are fulfilled by the current implementation.

OEM or Tier-1 to a supplier. The document includes:

ECUs to meet safety margins)

<span id="page-202-1"></span>Timing Verification Report A document that contains an overview over all timing requirements contained

**Table 10.12: Timing-related Work Products**

203 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

action)

Timing Requirements Document (TIMEX Ex-

<span id="page-202-0"></span>tract)

<span id="page-203-0"></span>**11 Limitations**

No limitations in this release.

204 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-204-0"></span>**A Timing Reference Platform**

be implemented on AP and CP based ECUs.

Setup with both parts implemented on AP:

The AUTOSAR AP Demonstrator does not consider timing aspects and there is no publicly available CP part, so a Timing Reference Platform (TRP) is built. It is required to gather experiences with unified timing and tracing on AP and CP and to validate the

<span id="page-204-2"></span>**A.2 Relation and Extensions to general AUTOSAR Demonstrator**

The TRP is based on AUTOSAR Demonstrator R23-11 (AP demonstrator) and uses the OS and FC components (esp. ara::com, ara::log). Because none of the provided applications is optimal for timing analyses, the TRP uses an own dedicated application. The TRP is built in the same way as the AP demonstrator is built, so the build process is not described in this document. If future releases of the AP demonstrator provide functions that are relevant for timing and tracing, the TRP will be upgraded to those

The reference application consists of an AP part that subscribes to a service and a second part that provides the required service. The service provider application can

Service

AP

R 23-11

R-Car H3

<span id="page-204-3"></span>**Figure A.1: Setup AP - AP**

205 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

SOME/IP

Offer Service Subscribe to Service

Call Method

Send Events

Service Subscriber Based on AP

Demonstrator

Raspberry Pi

R 23-11

AP

R-Car H3

Ethernet

Provider

Based on AP Demonstrator

Raspberry Pi

<span id="page-204-1"></span>**A.1 Introduction**

newly developed methods.

releases.

SOME/IP

Offer Service Subscribe to Service

Call Method

Send Events

Ethernet

Setup with one part on AP and one part on CP:

Service

CP

AURIX

<span id="page-205-1"></span>**Figure A.2: Setup AP - CP**

The application of TRP is designed on functional level to demonstrate, how timing can be considered in this early stage of the development process. A simple sensor/actuator system is used with an end-to-end timing constraint 150ms. Complex processing between sensor and actuator is required, but as the focus is on timing and not not functionality, details of processing are not considered. As shown in figure [A.3](#page-206-0) the processing is decomposed into multiple blocks and the end-to-end timing requirement is broken down accordingly: If a budget of 10ms for sensor and and 15ms for actuator is given, the remaining 125ms used as budgets for decomposed processing functions.

206 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

STM32

Stack

Provider

Based on CP

<span id="page-205-0"></span>**A.3 Design of TRP on Functional Level**

Additionally a frequency of 100Hz for the sensor data is specified.

AUTOSAR FO R24-11

Service Subscriber

Based on AP Demonstrator

Raspberry Pi

R 23-11

AP

R-Car H3

Pre-

10ms

Decomposition

Virtual Smart Sensor

<span id="page-206-0"></span>**Figure A.3: Design of TRP on Functional Level**

Before the software components for CP and AP can be designed and implemented, the blocks from functional level are transformed to abstract platform and the budgets are broken down fit the new structure of abstract software components. Additionally the budgets are decomposed into processing time and communication time. The result

> Processor main-

Processor post-

10ms 25ms 9ms 40ms 20ms 15ms

5ms 10ms 1ms 10ms 5ms

Communication Budgets contain network, but also RTE, BSW, Driver, ...

Processor

Functional

Architecture

Hardware

sensor sensor-

Sensor

Processor data-

Required/Provided Port Prototype

<span id="page-206-1"></span>**Figure A.4: Design of TRP for Abstract Platform**

207 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

S

Requirements

Identification of Timing

Partition into Functional

Map to Virtual

is shown figure [A.4.](#page-206-1)

100Hz

Sensor

Pre Processing

> Virtual High Performance

Hardware

Processing

Post-

20ms 20ms 60ms 25ms

Hardware

Sensing Processing Actuating

150ms

Main Processing

> Virtual Smart Actuator

Processing

Hardware

15ms

action

Actuator

A

The components from XP are transformed into software components for CP and AP. The budgets from XP are inherited by the software components and can be further decomposed together with the components. If the basic software is modeled in details, especially on CP, the communication budgets from XP have to be decomposed into

The software for TRP consists of an AdaptiveApplicationSoftwareComponent hpProcessingApp that subscribes to a service. It implements the blocks DataProcessor and MainProcessor. The service can be provided either by a classic SWC SmartSensorActuator, that implements the blocks SensorProcessor and PostProcessor, or by an other A-SWC. The classic SWC is used to build a distributed system with one AP ECU and

The service interface consists of an Event that provides the sensor data as uint\_32 and a method that can be called to invoke an action at the provider. The sensor data is incremented periodically (internally by using an internal abstract sensor) and reset to 0 after reaching a value of 26. If the sensor data is greater than 25, the method action from service interface is called by hpProcessingApp to trigger the actuator. The

Classic Platform

<span id="page-207-1"></span>**Figure A.5: VFB View on CP - AP variant**

208 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

S/R Interface: SensorDataInterface S/R Data Element: SensorData

C/S Operation: Action( intensity, return\_value )

C/S Interface: ActuatorInterface

functionality is intentionally kept simple, because the focus is on timing.

Virtual connector created/established during

Service Provider on

SmartSensorActuator

Service interface

SensorDataPort ActuatorPort

service discovery and registration

budgets for BSW components and network.

<span id="page-207-0"></span>**A.4 Software Application of TRP**

one CP ECU.

AUTOSAR FO R24-11

Service Subscriber

Event: sensorData

cpapservicePort

hpProcessingApp

Method: action( IN intensity, OUT return\_value )

Service Interface SensorActuatorService

on Adaptive Platform

AP

\_service cb\_wgres\_sensor

\_trigger

wgres \_periodic

wgres

Kernel incl. EthDriver, TCP/IP SOME/IP Daemon

Explicitly created thread Implicitly created thread

<span id="page-208-0"></span>**A.4.1 Software Application of AP Subscriber**

ing to SOME/IP.

The application HpProcessingApp comprises implicitly and explicitly created threads. The complex internal structure is needed to show different types of thread creation and activation. When the application is started, it starts service discovery and registers a callback, that is called when the service is available. The generator of AUTOSAR demonstrator is used to generate C++ code for service interface and for network bind-

A callback(cb\_wegres\_sensor) is registered for the event with sensor data. The callback is executed in a dedicated, implicitly created thread, when new sensor data is received. This is managed by ara::com in a way that is transparent for the application. For each received event 8 worker threads are created(extra\_worker\_X) and the

A periodic thread (wgres\_periodic) checks for availability of new data. In case of new data, it activates thread (wgres\_trigger), that finally calls the action method.

processed data is prepared next step after all worker threads have finished.

tra\_main

cb\_wgres

<span id="page-208-1"></span>**A.4.2 Software Application of CP Provider**

cessor from above.

<span id="page-208-2"></span>**Figure A.6: Internal strucure of AP subscriber**

As there is no public AUTOSAR demonstrator for the classic platform, the implementation of service provider for CP is vendor specific. ARXML files with SWCs are provided; the contained SWC RootComposition can be used to implement the SWC DataPrepro-

209 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

The service provider consists of two SWCs: SensorProcessor provides the sensor data via a sender/receiver port and PostProcessor with a client/server port to process data and trigger final (brake) action. Both ports have to be made avaliable as a

SWC SensorProcessor is composed of two SWCs: Filter reads and filters the sensor data and Adjustment sends the sensor data periodically after adjustment.

SWC PostProcessor directly implements the action in three Runnalbes. Depending on the implementation stack and hardware the performed action can be visualized (e.g.

SWC SensorProcessor

SWC Filter SWC Adjustment

Runnable FilterData

ECU

I/O

<span id="page-209-2"></span>**Figure A.7: Internal strucure of CP provider**

The implementation of service provider for AP is very simple and straight forward: The service is offered immediately at startup. When sending of sensor data is started a new thread is created that sends the incremented sensor data and sleeps for 250ms before sending next value. If the action method is called, a message is written to logger.

As the TRP is based on the AP demonstrator the hardware support is the same for AP part (tested with Renesas H3 and Rasperry Pi 3). For CP part different commercial

210 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

SWC SmartSensorActuator (RootComposition)

Runnable AdjustData

Runnable SendData

SOME/IP Transformer makes these ports

SOME/IP service e.g. with a SOME/IP-Transformer.

LED on evaluation board).

The RTE Events that activate the Runnalbes are not shown here.

Runnable ReadSensor

Abstraction Software

Sensor

Component

<span id="page-209-0"></span>**A.4.3 Software Application of AP Provider**

<span id="page-209-1"></span>**A.5 Hardware Setup of TRP**

AUTOSAR FO R24-11

SWC PostProcessor

ActionHandler

available as service

DriveActuator

PostProcessing

Actuator

Component

ECU

I/O

Abstraction Software

solutions were used, so HW support depends on vendor. Additionally an Ethernet

The service subscriber application uses the ara::log tracing API to insert user based trace events. The ara::com FC implements trace events of the ara::log API for subscribing to the service and for sending and receiving messages of the service. On

On CP, VFB Trace and ARTI Hooks are used to trace the application. On OS level, either vendor specific hooks are mapped to ARTI hooks, or the ARTI hooks are written directly into the OS code. The OS hooks trace task switches and task state changes. On VFB level, the RTE VFB Tracing Hooks are mapped to according ARTI hooks.

In order to guide the development and integration regarding temporal characteristics of components and systems, the Timing Reference Platform (TRP) highlights the capabilities of specifying timing requirements imposed on a system and its components. This enables the conduct of timing analysis and exploration as well as the comparison of results against timing requirements. The necessary tools to do so are specified within the document AUTOSAR\_TPS\_TimingExtensions. In order to evaluate end-2 end requirements on a distributed system, an event chain has to be constructed. The following example is focused on the section starting at the availability of sensor data after preprocessing (Runnable SendData) on CP part and ending at the reaction in the actuator (Runnalbe ActionHandler). For the whole event chains a timing requirement

211 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

switch is necessary and a monitoring port is highly recommended.

<span id="page-210-0"></span>**A.6 Tracing and Measurement on TRP**

OS level, Linux lttng hooks are used to call ARTI hooks.

<span id="page-210-3"></span>**A.7 Evaluation of requirements on TRP**

of 70ms is applied.

<span id="page-210-1"></span>**A.6.1 Tracing and Measurement on AP**

<span id="page-210-2"></span>**A.6.2 Tracing and Measurement on CP**

TDE Operation

Operation Call Response Sent

Operation Call Received

AUTOSAR FO R24-11

cpapservicePort

TDE

Method

Adaptive Method Called

Response Received

Observable Location

Adaptive Method

Service Instance

TDE Chain

TDE Timing Description Event

SmartSensorActuator

Virtual connector created/established during service discovery and registration

<span id="page-211-0"></span>**Figure A.8: Event chain covering an CP - AP communication**

Starting point are events, which specify observable locations within the system at which something happens, i.e., an internal state is changed. As depicted in Figure [A.8,](#page-211-0) in case of the Timing Reference Platform (TRP), such events are, for example, Operation Call Received, Operation Call Response Sent on the Classic Plattform and Adaptive Method Called and Adaptive Method Response Received on the Adaptive Platform. With the help of an event chain, then, a cause-effect relationship between the Classic and the Adaptive Platform is created. In other words, a port access on the one platform plays the role of a stimulus event and another port access on the other platform plays the role of a response event. Finally, this event chain can be referenced by a timing constraint, e.g., Latency Timing Constraint that allows one to make a specific timing demand which can be measured and evaluated on the actual system. For reaction on

sensor data a Latency Timing Constraint of 70ms is used (see Figure [A.9\)](#page-212-0).

212 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Service interface

hpProcessingApp

cpapservicePort

Method

TDE

TDE

TDE Operation

70 ms

TDE

Prototype

Service Instance

<sup>1</sup> 10 ms 50 ms 10 ms <sup>2</sup> <sup>3</sup> <sup>4</sup>

Service Instance Event Variable Data Prototype Sent Adaptive Event Received

Operation Call Received Adaptive Method Called

TDE Chain 4 3

TDE Chain 1 2

SmartSensorActuator

Variable Data

<span id="page-212-0"></span>**Figure A.9: End-2-end Event Chain with Segments**

The cross-platform communication might not only imply cross-core but also network communication and the processing on the CP part takes some time. As a consequence, execution time constraints one the Runnables are required. For example a minimum (100us) and maximum (500us) time boundary for the net execution of Run-

The tracing itself as well as the trace analysis process is out of scope of AUTOSAR. There are various commercial and non-commercial tools available that are able to perform the necessary tracing and analysis. Ideally, the related ASAM ARTI standard should be used for tracing. However, the output of the analysis shall serve as input for the validation against the AUTOSAR timing constraints. In case of the TRP, the measurements shall evaluate the timings defined in the TIMEX constraints and show a

213 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

nalbe ActionHandler entity is added.

valid timing.

AUTOSAR FO R24-11

hpProcessingApp

time

<span id="page-213-0"></span>**B TIMEX ARTI Mapping**

cannot be mapped easily to the TIMEX events.

TIMEX specifies timing behavior and timing constraints on specific events that happen in the AUTOSAR application. The so called Timing Description Events of TIMEX (TDEs) are defined on the system model level. In order to verify the requirements set with TIMEX, the actual system behavior needs to be measured. Measuring the timing behavior is usually done by collecting the events in a trace with timestamps with a consecutive analysis of the times elapsed between the events. To trace the events, the application has to implement so called trace points, where the desired event is written

As TDEs are defined on system level, they are not directly related to the executed code. Depending on the further detailing of the model, the actual implementation may look different on various systems. As a consequence, the existing tracing hooks of AUTOSAR (VFB tracing, ara::log tracing, ARTI), which focus on implementation level,

This chapter is a guideline how Timing Description Events can be mapped to implementation level tracing mechanisms. It is not normative, only explanatory. It is not exhaustive, especially as some TDEs are hard to map to any code in the application,

The following tables show how Timing Description Events of the AUTOSAR Classic Platform map to VFB Trace events of the RTE and further to ARTI tracing hooks, if

invocation/return of Rte\_Dread\_<port>\_<vdp>() invocation/return of Rte\_Iread\_<re>\_<port>\_<vdp>() invocation/return of Rte\_Receive\_<port>\_<vdp>(<data) VFB Trace Event Rte\_Arti\_ReadHook\_<cts>\_<port>\_<vdp>\_Start/Return(<data>)

> Rte\_Arti\_DreadHook\_<cts>\_<port>\_<vdp>\_Start/Return() Rte\_Arti\_IreadHook\_<cts>\_<re>\_<port>\_<vdp>\_Start/Return()

Rte\_Arti\_ReceiveHook\_<cts>\_<port>\_<vdp>\_Start/

214 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

or are implementation specific in a way that there is no guidance possible.

Code Location invocation/return of Rte\_Read\_<port>\_<vdp>(<data>)

<span id="page-213-2"></span>**B.2 Mapping on AUTOSAR Classic Platform**

<span id="page-213-3"></span>**TIMEX Event TDEventVariableDataPrototype Event Type VariableDataPrototypeReceived**

Return(<data>)

<span id="page-213-1"></span>**B.1 Introduction**

to the trace.

available.

ARTI ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>), <instance\_ptr|0>, Read\_Start/Return, numberOf(<data>)+1, idOf(<ap>), <data>)

> <instance\_ptr|0>, DRead\_Start/Return, numberOf(<data>)+1, idOf(<ap>), <data>)

> <instance\_ptr|0>, IRead\_Start/Return, numberOf(<data>)+1, idOf(<ap>), <data>)

<instance\_ptr|0>, Receive\_Start/Return, numberOf(<data>)+1, idOf(<ap>), <data>) Remarks Depending on the use case, the Start or Return VFB Trace Hook should

**Table B.1: Mapping of VariableDataPrototypeReceived**

invocation/return of Rte\_Iwrite\_<re>\_<port>\_<vdp>() invocation/return of Rte\_Send\_<port>\_<vdp>(<data) VFB Trace Event Rte\_Arti\_WriteHook\_<cts>\_<port>\_<vdp>\_Start/Return(<data>)

ARTI ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>), <instance\_ptr|0>, Write\_Start/Return, numberOf(<data>)+1, idOf(<ap>), <data>)

> <instance\_ptr|0>, IWrite\_Start/Return, numberOf(<data>)+1, idOf(<ap>), <data>)

<instance\_ptr|0>, Send\_Start/Return, numberOf(<data>)+1, idOf(<ap>), <data>) Remarks Depending on the use case, the Start or Return VFB Trace Hook should

**Table B.2: Mapping of VariableDataPrototypeSent**

Code Location invocation/return of Rte\_Write\_<port>\_<vdp>(<data>)

be used.

<span id="page-214-0"></span>**TIMEX Event TDEventVariableDataPrototype Event Type VariableDataPrototypeSent**

be used.

Code Location invocation of Rte\_Call\_<port>\_<op>(<data>)

VFB Trace Event Rte\_Arti\_CallHook\_<cts>\_<port>\_<op>\_Start(<data>)

<instance\_ptr|0>, Call\_Start,

ARTI ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

numberOf(<data>)+1, idOf(<ap>), <data>)

**Table B.3: Mapping of OperationCalled**

215 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-214-1"></span>**TIMEX Event TDEventOperation Event Type OperationCalled**

<span id="page-214-2"></span>**TIMEX Event TDEventOperation**

**Event Type OperationCallResponseReceived**

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

Rte\_Arti\_IwriteHook\_<cts>\_<re>\_<port>\_<vdp>\_Start/Return() Rte\_Arti\_SendHook\_<cts>\_<port>\_<vdp>\_Start/Return(<data>)

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

Code Location synchronous: return of Rte\_Call\_<port>\_<op>(<data>)

<instance\_ptr|0>, Call\_Return,

(see SWS\_RTE, OperationInvokedEvent)

(see SWS\_RTE, OperationInvokedEvent)

VFB Trace Event Rte\_Arti\_Runnable\_<cts>\_<op>\_Return() ARTI ARTI\_TRACE(USER,AR\_CP\_RTE\_RUNNABLE,

Code Location invocation of Rte\_Switch\_<port>\_<md>(<mode>))

ARTI ARTI\_TRACE\_N(USER,AR\_CP\_RTE\_API,

VFB Trace Event Rte\_Arti\_Runnable\_<cts>\_<op>\_Start() ARTI ARTI\_TRACE(USER,AR\_CP\_RTE\_RUNNABLE,

<instance\_ptr|0>, Response\_Return, numberOf(<data>)+1, idOf(<ap>), <data>) Remarks In case of asynchronous calls, all Rte\_Response events should be traced

numberOf(<data>)+1, idOf(<ap>), <data>)

**Table B.4: Mapping of OperationCallResponseReceived**

shortNameOf(<cts>),0,RteRunnable\_Start,idOf<op>)

shortNameOf(<cts>),0,RteRunnable\_Return,idOf<op>)

**Table B.6: Mapping of OperationCallResponseSent**

VFB Trace Event Rte\_Arti\_SwitchHook\_<cts>\_<port>\_<md>\_Start(<mode>)

shortNameOf(<cts>),<instance\_ptr|0>, Switch\_Start,2,idOf(<ap>),idOf(<mode>))

**Table B.7: Mapping of ModeDeclarationSwitchInitiated**

<span id="page-215-3"></span>216 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**Table B.5: Mapping of OperationCallReceived**

VFB Trace Event synchronous:

ARTI synchronous:

asynchronous:

aynchronous:

event.

<span id="page-215-0"></span>**TIMEX Event TDEventOperation Event Type OperationCallReceived** Code Location invocation of <op>(<data>)

<span id="page-215-1"></span>**TIMEX Event TDEventOperation**

**Event Type OperationCallResponseSent** Code Location return of <op>(<data>)

<span id="page-215-2"></span>**TIMEX Event TDEventModeDeclaration Event Type ModeDeclarationSwitchInitiated**

asynchronous: return of Rte\_Result\_<port>\_<op>(<data>)

Rte\_Arti\_CallHook\_<cts>\_<port>\_<op>\_Return(<data>)

Rte\_Arti\_ResultHook\_<cts>\_<port>\_<op>\_Return(<data>)

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

to ARTI. Only the ones returning RTE\_E\_OK shall be mapped to the TIMEX

**TIMEX Event TDEventModeDeclaration**

Code Location internal to RTE

<span id="page-216-0"></span>**TIMEX Event TDEventTrigger Event Type TriggerActivated** Code Location invocation of <re>()

<span id="page-216-1"></span>**TIMEX Event TDEventTrigger Event Type TriggerReleased**

**Event Type ModeDeclarationSwitchCompleted**

ARTI ARTI\_TRACE\_N(USER,AR\_CP\_RTE\_API,

VFB Trace Event Rte\_Arti\_Runnable\_<cts>\_<re>\_Start() ARTI ARTI\_TRACE(USER,AR\_CP\_RTE\_RUNNABLE,

Code Location invocation of Rte\_Trigger\_<port>\_<trigger>()

1, idOf(<port>\_<trigger>))

1, idOf(<re>\_<trigger>))

ARTI ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API,

ARTI ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API,

<span id="page-216-2"></span>**TIMEX Event TDEventSwcInternalBehavior Event Type RunnableEntityActivated** Code Location (implementation specific)

<span id="page-216-3"></span>**TIMEX Event TDEventSwcInternalBehavior Event Type RunnableEntityStarted** Code Location invocation of <re>(<data>))

observable/traceable.

VFB Trace Event Rte\_Arti\_Runnable\_<cts>\_<re>\_Start() ARTI ARTI\_TRACE(USER,AR\_CP\_RTE\_RUNNABLE,

VFB Trace Event n/a ARTI n/a

VFB Trace Event Rte\_Arti\_SwitchHook\_<cts>\_<md>\_Terminate(<mode>)

shortNameOf(<cts>),<instance\_ptr|0>,

Switch\_Terminate,2,idOf(<ap>),idOf(<mode>))

**Table B.8: Mapping of ModeDeclarationSwitchCompleted**

(see SWS\_RTE, External/InternalTriggerOccurredEvent)

**Table B.9: Mapping of TriggerActivated**

invocation of Rte\_IrTrigger\_<re>\_<trigger>() VFB Trace Event Rte\_Arti\_TriggerHook\_<cts>\_<port>\_<trigger>\_Start()

**Table B.10: Mapping of TriggerReleased**

Remark The activation of runnables is very implementation specific and may not be

**Table B.11: Mapping of RunnableEntityActivated**

shortNameOf(<cts>),0,RteRunnable\_Start,idOf<re>)

217 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

shortNameOf(<cts>),0,RteRunnable\_Start,idOf(<re>))

Rte\_Arti\_IrTriggerHook\_<cts>\_<re>\_<trigger>\_Start()

shortNameOf(<cts>), <instance\_ptr|0>, Trigger\_Start,

shortNameOf(<cts>), <instance\_ptr|0>, IrTrigger\_Start,

**Table B.12: Mapping of RunnableEntityStarted**

218 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-218-0"></span>**TIMEX Event TDEventSwcInternalBehavior Event Type RunnableEntityTerminated** Code Location return of <re>(<data>))

<span id="page-218-1"></span>**TIMEX Event TDEventSwcInternalBehavior Event Type RunnableEntityVariableAccess**

Return(<data>)

Return(<data>)

VFB Trace Event Rte\_Arti\_Runnable\_<cts>\_<re>\_Return() ARTI ARTI\_TRACE(USER,AR\_CP\_RTE\_RUNNABLE,

Code Location invocation/return of Rte\_Read\_<port>\_<vdp>(<data>)

shortNameOf(<cts>),0,RteRunnable\_Return,idOf<re>)

invocation/return of Rte\_IrvWrite\_<re>\_<irvdp>(<data>) invocation/return of Rte\_IrvIwrite\_<re>\_<irvdp>() VFB Trace Event Rte\_Arti\_ReadHook\_<cts>\_<port>\_<vdp>\_Start/Return(<data>)

Rte\_Arti\_ReceiveHook\_<cts>\_<port>\_<vdp>\_Start/

Rte\_Arti\_IrvWriteHook\_<cts>\_<re>\_<irvdp>\_Start/

219 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Rte\_Arti\_DreadHook\_<cts>\_<port>\_<vdp>\_Start/Return() Rte\_Arti\_IreadHook\_<cts>\_<re>\_<port>\_<vdp>\_Start/Return()

Rte\_Arti\_WriteHook\_<cts>\_<port>\_<vdp>\_Start/Return(<data>) Rte\_Arti\_IwriteHook\_<cts>\_<re>\_<port>\_<vdp>\_Start/Return() Rte\_Arti\_SendHook\_<cts>\_<port>\_<vdp>\_Start/Return(<data>) Rte\_Arti\_IrvReadHook\_<cts>\_<re>\_<irvdp>\_Start/Return() Rte\_Arti\_IrvIreadHook\_<cts>\_<re>\_<irvdp>\_Start/Return()

Rte\_Arti\_IrvIwriteHook\_<cts>\_<re>\_<irvdp>\_Start/Return()

**Table B.13: Mapping of RunnableEntityTerminated**

invocation/return of Rte\_Dread\_<port>\_<vdp>() invocation/return of Rte\_Iread\_<re>\_<port>\_<vdp>() invocation/return of Rte\_Receive\_<port>\_<vdp>(<data>) invocation/return of Rte\_Write\_<port>\_<vdp>(<data>) invocation/return of Rte\_Iwrite\_<re>\_<port>\_<vdp>() invocation/return of Rte\_Send\_<port>\_<vdp>(<data>) invocation/return of Rte\_IrvRead\_<re>\_<irvdp>() invocation/return of Rte\_IrvIread\_<re>\_<irvdp>()

ARTI ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, shortNameOf(<cts>),

<instance\_ptr|0>, Receive\_Start/Return, numberOf(<data>)+1 , idOf(<ap>), <data>)

<instance\_ptr|0>, Write\_Start/Return, numberOf(<data>)+1 , idOf(<ap>), <data>)

<instance\_ptr|0>, IWrite\_Start/Return, numberOf(<data>)+1 , idOf(<ap>), <data>)

<instance\_ptr|0>, Send\_Start/Return, numberOf(<data>)+1 , idOf(<ap>), <data>)

<instance\_ptr|0>, IrvRead\_Start/Return, numberOf(<data>)+1 , idOf(<ap>), <data>)

<instance\_ptr|0>, IrvIRead\_Start/Return,

<instance\_ptr|0>, IrvWrite\_Start/Return, numberOf(<data>)+1 , idOf(<ap>), <data>)

<instance\_ptr|0>, IrvIWrite\_Start/Return, numberOf(<data>)+1 , idOf(<ap>), <data>) Remarks Depending on the use case, the Start or Return VFB Trace Hook should

**Table B.14: Mapping of RunnableEntityVariableAccess**

Remarks The activation of a BswModuleEntity is very implementation specific and usu-

**Table B.15: Mapping of BswModuleEntityActivated**

if BswInterruptEntity(CAT1): invocation of CAT-1 interrupt if BswInterruptEntity(CAT2): invocation of CAT-2 ISR

220 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

if BswCalledEntity: invocation of <entity>(<data>) called by SchM\_Call()

idOf(<ap>), <data>)

1 , idOf(<ap>))

be used.

<span id="page-219-0"></span>**TIMEX Event TDEventBswInternalBehavior Event Type BswModuleEntityActivated** Code Location (implementation specific)

<span id="page-219-1"></span>**TIMEX Event TDEventBswInternalBehavior Event Type BswModuleEntityStarted**

ally not observable/traceable.

Code Location if BswSchedulableEntity: invocation of <entity>()

VFB Trace Event n/a ARTI n/a

<instance\_ptr|0>, Read\_Start/Return, numberOf(<data>)+1,

ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, shortNameOf(<cts>), <instance\_ptr|0>, DRead\_Start/Return, 1 , idOf(<ap>)) ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, shortNameOf(<cts>), <instance\_ptr|0>, IRead\_Start/Return, 1 , idOf(<ap>)) ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, shortNameOf(<cts>),

VFB Trace Event SchM\_Arti\_Schedulable\_<bsnp>\_<entity>\_Start()

SchM\_Arti\_CallHook\_<bsnp>\_<entity>\_Start(<data>)

<bsnp>,0,SchMSchedulable\_Start,idOf<entity>)

<os>,<core>,OsCat1Isr\_Start,idOf<cat1isr>)

<os>,<core>,OsCat2Isr\_Start,idOf<cat2isr>)

**Table B.16: Mapping of BswModuleEntityStarted**

if BswInterruptEntity(CAT1): return of CAT-1 interrupt if BswInterruptEntity(CAT2): return of CAT-2 ISR

ARTI\_TRACE(NOSUSP,AR\_CP\_ARTI\_CAT1ISR,

ARTI\_TRACE(NOSUSP,AR\_CP\_OS\_CAT2ISR,

n/a (no tracepoint for SchM called entity)

VFB Trace Event SchM\_Arti\_Schedulable\_<bsnp>\_<entity>\_Return()

if BswCalledEntity: return of <entity>(<data>) called by SchM\_Call()

SchM\_Arti\_CallHook\_<bsnp>\_<entity>\_Return(<data>)

<bsnp>,0,SchMSchedulable\_Return,idOf<entity>)

<os>,<core>,OsCat1Isr\_Stop,idOf<cat1isr>)

<os>,<core>,OsCat2Isr\_Stop,idOf<cat2isr>)

**Table B.17: Mapping of BswModuleEntityTerminated**

ARTI ARTI\_TRACE\_N(USER, AR\_CP\_BSW\_API, <mip>, 0, Bsw\_Start,

**Table B.18: Mapping of BswMEntryCalled**

221 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

numberOf(param...)+1 , idOf(<service>), <param...>)

ARTI\_TRACE(NOSUSP,AR\_CP\_ARTI\_CAT1ISR,

ARTI\_TRACE(NOSUSP,AR\_CP\_OS\_CAT2ISR,

n/a (no tracepoint for SchM called entity)

n/a (no event for CAT-1 interrupt) n/a (no event for CAT-2 ISR)

ARTI ARTI\_TRACE(USER,AR\_CP\_SCHM\_SCHEDULABLE,

<span id="page-220-0"></span>**TIMEX Event TDEventBswInternalBehavior Event Type BswModuleEntityTerminated**

<span id="page-220-1"></span>**TIMEX Event TDEventBswModule Event Type BswMEntryCalled**

VFB Trace Event n/a

Code Location invocation of <entity>()

Code Location if BswSchedulableEntity: return of <entity>()

n/a (no event for CAT-1 interrupt) n/a (no event for CAT-2 ISR)

ARTI ARTI\_TRACE(USER,AR\_CP\_SCHM\_SCHEDULABLE,

(only if synchronous!)

<span id="page-221-0"></span>**TIMEX Event TDEventBswModule Event Type BswMEntryCallReturned** Code Location return of <entity>()

<span id="page-221-1"></span>**TIMEX Event TDEventBswModeDeclaration Event Type ModeDeclarationRequested**

<span id="page-221-2"></span>**TIMEX Event TDEventBswModeDeclaration Event Type ModeDeclarationSwitchInitiated** Code Location Sending Bsw\_modeSwitchPort

<span id="page-221-3"></span>**TIMEX Event TDEventBswModeDeclaration Event Type ModeDeclarationSwitchCompleted**

Code Location return from Com\_ReceiveSignal()

VFB Trace Event Rte\_Arti\_ComHook\_<signal>\_SigTx(<data>)

Code Location Switch done (OS internal)

<span id="page-221-4"></span>**TIMEX Event TDEventISignal Event Type ISignalSentToCOM**

requested\_mode)

idOf(<ap>), <data>)

ARTI ARTI\_TRACE\_N(USER, AR\_CP\_BSW\_API, <mip>, 0, Bsw\_Return,

**Table B.19: Mapping of BswMEntryCallReturned**

invocation of Rte\_Write\_<port>\_<vdp>(<data>)

ARTI ARTI\_TRACE\_N(USER, AR\_CP\_BSW\_API, BswM, 0, Bsw\_Start, 3, 0x02, requesting\_user, requested\_mode)

**Table B.20: Mapping of ModeDeclarationRequested**

**Table B.21: Mapping of ModeDeclarationSwitchInitiated**

**Table B.22: Mapping of ModeDeclarationSwitchCompleted**

**Table B.23: Mapping of ISignalSentToCOM**

<span id="page-221-5"></span>222 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Rte\_Arti\_WriteHook\_<cts><port><vdp>\_Start(<data>)

ARTI\_TRACE\_N(USER, AR\_CP\_RTE\_API, shortNameOf(cts), <instance\_ptr | 0>, Write\_Start, numberOf(<data>)+1,

Code Location invocation of BswM\_RequestMode (requesting\_user,

numberOf(param...)+1 , idOf(<service>), <param...>)

VFB Trace Event n/a

VFB Trace Event n/a

VFB Trace Event n/a ARTI n/a

VFB Trace Event n/a ARTI n/a

ARTI n/a

**TIMEX Event TDEventISignal**

ARTI n/a

described in Appendix A.

DltMessage n/a

DltMessage n/a

DltMessage n/a

Example Code Location in APD

Example Code Location in APD

Example Code Location in APD

**Event Type ISignalAvailableForRTE**

Code Location invocation of Com\_SendSignal()

<span id="page-222-1"></span>**TIMEX Event TDEventServiceInstanceEvent**

<span id="page-222-2"></span>**TIMEX Event TDEventServiceInstanceEvent**

<span id="page-222-3"></span>**TIMEX Event TDEventServiceInstanceMethod**

**Event Type adaptiveMethodCalled**

**Event Type adaptiveEventSent**

(SWS\_CM\_00181)

data\_Callback\_();

Remarks The example code location refers to DDS binding

Code Location invocation of the Event::Send() method (SWS\_CM\_00162)

skeleton/event\_dispatcher.h EventDispatcher::Send();

Code Location invocation of the ServiceInterface method (SWS\_CM\_00196)

Remarks The example code location refers to SOME/IP binding

**Event Type adaptiveEventReceived**

VFB Trace Event Rte\_Arti\_ComHook\_<signal>\_SigRx(<data>)

<span id="page-222-0"></span>**B.3 Mapping on AUTOSAR Adaptive Platform**

**Table B.24: Mapping of ISignalAvailableForRTE**

The following tables show how Timing Description Events of the AUTOSAR Adaptive Platform map to ara::log trace events and further to ARTI trace events, if available. The code location in APD is an example referring to the timing reference platform as

Code Location invocation of the handler registered with Event::SetReceiveHandler()

**Table B.25: Mapping of adaptiveEventReceived**

ara-api/com/include/public/ara/com/internal/

**Table B.26: Mapping of adaptiveEventSent**

ara-api/com/include/public/ara/com/internal/

vsomeip/proxy/vsomeip\_method\_impl.h ara::core::Future<> operator()()

**Table B.27: Mapping of adaptiveMethodCalled**

223 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

dds\_idl/event\_data\_reader\_listener.h

ara-api/com/include/public/ara/com/internal/

EventDataReaderListener::on\_data\_available():

<span id="page-223-0"></span>**TIMEX Event TDEventServiceInstanceMethod Event Type adaptiveMethodCallReceived**

<span id="page-223-1"></span>**TIMEX Event TDEventServiceInstanceMethod Event Type adaptiveMethodResponseReceived** Code Location return of the ServiceInterface method

<span id="page-223-2"></span>**TIMEX Event TDEventServiceInstanceMethod Event Type adaptiveMethodResponseSent** Code Location return of the method of the service

Example Code Location in APD

Example Code Location in APD

Example Code Location in APD

DltMessage n/a

DltMessage n/a

DltMessage n/a

Code Location invocation of the method of the service

Remarks The example code location refers to SOME/IP binding

ara-api/com/include/public/ara/com/internal/ vsomeip/skeleton/vsomeip\_service\_impl\_base.h

void HandleCall(): UnmarshalAndCall()

**Table B.28: Mapping of adaptiveMethodCallReceived**

T get(): return GetResult().ValueOrThrow();

ara-api/com/include/public/ara/com/internal/ vsomeip/skeleton/vsomeip\_service\_impl\_base.h

void HandleCall(): future.GetResult()

**Table B.30: Mapping of adaptiveMethodResponseSent**

224 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Remarks Besides the Example Code Location, there are other return paths to consider.

**Table B.29: Mapping of adaptiveMethodResponseReceived**

ara-api/core/core-types/include/public/ara/core/future.h

<span id="page-224-0"></span>**C LET Interval Constraints**

<span id="page-224-2"></span>**C.2 Upper Bound for the LET interval**

The LET interval is an important specification mechanism, as the LET paradigm allows to decouple the data flow of an application from its implementation (ref. Section [2.3.1\)](#page-34-0). Beside ensuring data-flow determinism, LET also allows to design composable timing, which means that the timing behavior of data inputs and data outputs is preserved (i.e. takes place exactly at the LET events) during composition, as long as there is an implementation that satisfies the latency constraints. Since the LET paradigm can be applied already in early design stages (ref. use-case [8.2,](#page-128-0) platform independent) down to the software and network integration, it provides a powerful tool to unify the

Consequently, it is important to discuss the implications and implicit assumptions that have been made on the conceptual bounds of LET intervals. This section therefore focuses on the upper and lower bound of an LET interval and different assumptions in

Depending on the referenced literature, different implicit assumptions exist regarding the upper bound of an LET interval. Typically, the period is used as an upper bound, leading to LET < period or LET = period. On the other hand, the use-case in Section [8.2](#page-128-0) already outlined the importance of LET for the timing specification on functional

Originated in synchronous-reactive systems [\[22\]](#page-11-3), the period has been a consistent bound for the LET, fulfilling the synchrony hypothesis by enforcing that there is only one job running at a time. The running job finishes (constrained by the LET) before the consecutive one is started (constrained by the period). This implies a close relation between the design model and the implementation model and has been inherited in

225 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

specification of timing behavior in an AUTOSAR development process.

level, where the latency of functional blocks likely exceeds the period.

the Giotto language [\[8\]](#page-10-7), describing the semantics of LET.

<span id="page-224-1"></span>**C.1 Introduction**

the related literature.

timingDescriptionEventChain LET = …

**u** G(x) **y**

x

F(x,u)

**y(1)**

<span id="page-225-0"></span>**Figure C.1: Pseudo-Code of LET according to [\[7\]](#page-10-6) with relation to AUTOSAR SWC speci-**

Figure [C.1](#page-225-0) shows a pseudo code of an AUTOSAR SWC that shall follow the LET paradigm, adapted from [\[7\]](#page-10-6). The LET specification is associated with the input and output ports of a SWC by means of a TimingDescriptionEventChain. For this input-output relation, the LET interval may be an arbitrary time duration. Unfortunately, a common SWC may also consist of an internal state machine, which is modeled as a Moore machine in Figure [C.1.](#page-225-0) This internal state machine is hidden behind the LET, leading to an ambiguity during integration. As a consequence, the original LET

**LET Interval Job 1**

<span id="page-225-1"></span>**Figure C.2: Unprotected state machine for** LET > period

Figure [C.2](#page-225-1) shows the ambiguity for the example from Figure [C.1](#page-224-1) in case LET > period. Multiple jobs of a SWC may be active concurrently, meaning that the next state x is used as an input for F(x) and G(x), before it is available. The output port still provides new samples periodically at the end of each LET interval, but without deeper insight into the SWC, the internal state and therefore the meaning of the output remains ambiguous. The output has to be assumed as generally incorrect, implementation dependent,

This inconsistency can be avoided by considering one of the two following

1. A LET specification with LET > period is consistent, if the schedulable entity implementing the LET interval does not comprise an internal state that can influence the current or future outputs. This holds for many communication scenarios

2. If such an internal state can not be completely avoided, the LET interval has to be partitioned in smaller sub LET intervals, such that the requirement LET ≤ period

226 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**y(0)**

paradigm is not simply applicable for LET > period.

**Period**

**LET Interval Job 0**

and possibly violates the assumption of data-flow determinism.

where data is transferred without preserving an internal state.

**fication**

workarounds:

**Schedulable Entitites implementing the LET** 

**LET intervals**

**Permitted data access according to PPP** 

**Examples for invalid data accesses that would cause unpredictable behavior and that are therefore prohibited** 

**interval**

**by PPP**

is met for each element containing a state. This is a concept well known from processing pipelines, where an early read on an incomplete write operation is

The *Permitted Pipelining Property (PPP)* is a property of a schedulable entity in SL-LET

*"pipelined execution of schedulable entities in an LET interval with* LET > period *is permitted, if no data from schedulable entities in an unfinished preceding LET interval*

This also covers cases where an LET interval abstracts a whole chain of schedulable entities (pipelining). An example is the interconnect LET, which may require schedulable entities representing basic software on the sender and the receiver ECU, as well as schedulable entities representing packets on the network. Figure [C.3](#page-226-1) provides an example to highlight the difference between permitted and prohibited data access in such a case. If the implementation would allow a data flow following one of the red dashed arrows, the data-flow determinism gained by using LET would be completely jeopardized. Therefore such cases have to be prohibited by design, selectively enabling the

**LET Interval Job 2**

**SE**

**Figure C.3: Permitted and prohibited pipelining for** LET > period

The partitioning challenge is to decompose the chain into subchains that follow either the Permitted Pipelining Property (PPP) or meet the LET ≤ period requirement. This also holds for the decomposition of function chains as shown in use-case [8.2](#page-128-0) and [8.3,](#page-131-0) where an end-to-end LET interval can be partitioned in communication LET intervals (without internal state) and computation LET intervals (e.g. addressing a dedicated

Analogous to the upper bound of an LET interval, there may also be different motivations affecting the lower bound of an LET interval. In general, the physical execution resp. physical communication (response time) has to be able to complete during the

227 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**SE SE**

**time**

called a data hazard.

intended green data accesses.

**Period**

**SE**

**LET Interval Job 0**

**SE SE**

<span id="page-226-1"></span>**SE**

SWC which potentially has an internal state).

<span id="page-226-0"></span>**C.3 Lower Bound for the LET interval**

**SE SE**

*is accessed"*.

(ref. Section [8.1\)](#page-125-1), that condenses both statements:

**LET Interval Job 1**

**SE SE**

**SE SE**

**SE**

**SE**

LET interval. Consequently this can be expressed as a formally derived WCRT. On the other hand, there are use-cases where an analytical upper bound for the response time is not feasible such as high-performance processor architectures including complex cache and execution level hierarchies. In that case, LET is even more a valuable paradigm, as the specification of LET intervals can also be done based on measured or simulated response times as well as empirical values, while the adherence to the

An important aspect is that LET allows to explicitly weight shorter latencies against higher robustness to system modifications. While an LET interval close to the WCRT can be used to reduce the end-to-end latency of a cause-effect chain, a later system modification may increase the WCRT. Such modifications, for example due to software updates, may originate in other functions that have a timing dependency but not a functional relationship (e.g. two SWCs from different vendors that are integrated on the same processor core). This would require an additional and potential costly design iteration to re-formulate an adapted LET interval which may have an effect on the original data flow. In contrast to that, increasing the robustness margin - namely the difference between LET interval length and the WCRT - allows the designer to introduce robustness to system modifications already in an early design stage. The remaining robustness margin can be checked for each system modification and as long as the WCRT does not violate the LET interval, the initially specified data flow is not affected.

228 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

specified behavior can be monitored with minimal overhead.

<span id="page-228-0"></span>**D Composability of different implementations of**

(SL-)LET serves as a specification tool in AUTOSAR. It describes an abstract time interval where data is processed (in case of LET) or processed/transferred (in case of SL-LET).[1](#page-228-1) The interval is bounded by two time instants where communication takes place in logically zero time. The LET specification model is an *engineering model*, in the sense, that it aims to provide the maximum degree of freedom for the implementation. A "zero-time communication" can not be implemented directly, but different implementations of LET exist, which reproduce the behavior of the LET specification. To be valid, an implementation of LET has to follow two constraints. First, execution/ computation is restricted to stay within the borders of the LET interval (execution time abstraction) and second, the implementation has to provide the same data flow among

From the specification perspective, LET fulfills the requirements of a composable and platform independent timing and data flow. However, different implementations of LET have different properties with respect to composability and interoperability. This becomes problematic as soon as one LET specification is realized by different implementation styles, e.g., different suppliers. To be able to assess the composability of two implementation styles, each implementation style has to be characterized in detail (in contrast to the LET specification, the description of an implementation style is a

In general, LET implementations can be characterized by borrowing terms known from synchronous digital circuit technology, namely the use of *edge-triggered flip-flops* and *level-triggered latches*. Flip-flops and latches are basic elements in synchronous digital circuits and their application allows the designer to validate the consistency of a digital circuit with simple rules. Such design rules (which are related to a scientific model) enable the scalability, portability and proven reliability of digital circuit elements in billions of components. Due to the close relation between the LET concept and synchronous digital circuit design, it is beneficial to adapt the well-known concepts when assessing LET implementations. An edge-triggered flip-flop samples the input value at an edge of a clock signal, which is, for idealistic rectangular clock signals, done exactly at a specific time instant. In contrast to that, a latch samples the input during an interval where the latch gate is open, and preserves the state when the latch gate is closed. Both have in common that there exist non-zero setup- and hold-times, during which a state change has to be prohibited. [D.1](#page-229-0) provides an example how this analogy can be applied to an implementation model of LET. A label (which is stored in a memory) can be seen as a digital wire, where consumers may be attached. Each read or write access to the wire is gated, either by a flip-flop or by a latch. The main difference to synchronous digital circuit technology is, that each gate has its individual clock signal which reflects the periodic LET events for that gate. Beside uniform implementation styles, that only apply latches or flip-flops on both sides, hybrid approaches may be

possible and one have to take care how different implementations may interact.

229 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-228-1"></span>In the following, only LET is referred, but the idea applies to both, LET and SL-LET.

**(System Level-)LET**

jobs, as it is demanded by the LET model.

*scientific model*).

1

Label

**<sup>D</sup> <sup>Q</sup> <sup>D</sup> <sup>Q</sup>**

<span id="page-229-0"></span>**Figure D.1: Different LET implementation styles: Access to a shared label (digital wire)**

A scientific model of a LET implementation style covers at least the following points:

2. How is the data access related to the LET interval? May it actually take place

3. What is the time/clock reference? Is there a synchronization accuracy that has to

5. Are there any additional synchronization mechanisms involved (e.g., spinlocks)?

6. Which type of communication (explicit or implicit) is assumed by the application?

Figure [D.2](#page-230-0) provides an example what might happen if a LET specification is realized by two LET implementation styles. In this example, one core of a multicore ECU uses a dedicated LET implementation style, e.g., provided by a different supplier. The LET intervals in the specification are placed back-to-back, meaning that LET2,3,<sup>4</sup> will read from LET1. Therefore the LET events fall to the same time instant and the write-beforeread consistency needs to be guaranteed. In an implementation, those time instants are typically represented by a timer interrupt. In the example in Figure [D.2,](#page-230-0) this interrupt triggers all processor cores, but the first implementation style then starts to process first all write and then all read operations. Although the write operation W<sup>1</sup> now takes place outside the borders of the LET interval LET1, the implementation ensures consistency by synchronizing the processor cores with a spinlock. If the second implementation of LET does not participate in this synchronization mechanism, the consistency might be violated. Without touching the implementation, an option would be to adapt the LET specification. This can be either by adding an offset to the LET<sup>4</sup> interval or by enforcing that the write operation W<sup>1</sup> actually takes place within the borders of the LET interval

230 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Read Gates

> **D Q E**

…

Write Gate

FlipFlop

1. When is the data accessed (when is the logical gate open)?

4. How much clearance (setup- and hold-time) is required?

outside the borders of the LET interval?

**with flip-flops or latches**

be covered?

LET1.

Latch

LET<sup>1</sup> LET<sup>2</sup>

LET<sup>3</sup> LET<sup>4</sup> Core 2 LET Impl. 2

violated!

Modified configuration: Distinct read and write events with early writes

**OK <sup>W</sup>**

**Figure D.2: Ensuring consistency between different implementations of LET**

231 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

ensured by implementation (e.g. Spinlock)

Core 0 Core 1

LET Impl. 1

Write-Before-Read

Write-Before-Read ensured by offset

Write-Before-Read

**OK**

**OK**

<sup>1</sup> <sup>2</sup>

<sup>4</sup>

<sup>3</sup> <sup>4</sup>

<span id="page-230-0"></span><sup>1</sup> <sup>2</sup>

Timer

IRQ

<sup>3</sup>

<sup>4</sup>

Sync

<span id="page-231-0"></span>**E History of Constraints and Specification Items**

**R4.1.3**

<span id="page-231-2"></span>**E.1.1 Changed Constraints in R4.1.3**

<span id="page-231-3"></span>**E.1.2 Added Constraints in R4.1.3**

No constraints were added in this release.

<span id="page-231-4"></span>**E.1.3 Deleted Constraints in R4.1.3**

**AUTOSAR R4.1.3**

No constraints were deleted in this release.

<span id="page-231-6"></span>**E.2.1 Changed Specification Items in R4.1.3**

<span id="page-231-7"></span>**E.2.2 Added Specification Items in R4.1.3**

No specification items were added in this release.

<span id="page-231-8"></span>**E.2.3 Deleted Specification Items in R4.1.3**

No specification items were deleted in this release.

No specification items were changed in this release.

No constraints were changed in this release.

<span id="page-231-1"></span>**E.1 Constraint History of this Document related to AUTOSAR**

<span id="page-231-5"></span>**E.2 Specification Items History of this Document related to**

232 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

<span id="page-232-0"></span>**F List of figures, list of tables, and index**

[1.1 Overview of aspects for timing analysis](#page-13-1) . . . . . . . . . . . . . . . . . . 14

[steering project.](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [1.3 Software architecture of the above introduced active steering project.](#page-16-0) . . 17 [1.4 ISO 3888-2 "elk test" schematic overview](#page-16-1) . . . . . . . . . . . . . . . . . 17

[\(AUTOSAR Adaptive Platform\).](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18 [1.6 Software architecture of the above introduced active steering project.](#page-17-2) . . 18 [2.1 Timing Requirements Abstraction Levels and Decompositions](#page-28-0) . . . . . . 29 [2.2 Missing data-flow determinism due to execution time variations\[6\]](#page-32-0) . . . . 33

[processing pipelines](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [2.4 Logical Execution Time Abstraction](#page-35-0) . . . . . . . . . . . . . . . . . . . . . 36 [2.5 Deterministic data flow with LET \[6\]](#page-36-1) . . . . . . . . . . . . . . . . . . . . . 37

[V-model](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [3.2 Mapping of a function network to a component network](#page-43-1) . . . . . . . . . 44

[responding to response times](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . 45

[process](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [4.1 Functional Architecture Models and Functional Timing Models](#page-51-3) . . . . . 52 [4.2 Generic Functional Architecture Concepts](#page-52-0) . . . . . . . . . . . . . . . . . 53 [4.3 Decomposition of functions](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [4.4 Use case Diagram: Function-level](#page-57-0) . . . . . . . . . . . . . . . . . . . . . 58

[quirements for a new vehicle function"](#page-59-1) . . . . . . . . . . . . . . . . . . . 60

[function into a Functional Architecture"](#page-60-1) . . . . . . . . . . . . . . . . . . . 61

[Architecture to a hardware components network"](#page-62-0) . . . . . . . . . . . . . 63 [5.1 Use case diagram: E2E](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[from End-to-End timing requirements"](#page-66-0) . . . . . . . . . . . . . . . . . . . 67

[from an existing implementation"](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . 69

[for functional interfaces based on Signals/Parameters"](#page-70-1) . . . . . . . . . . 71

[tees from per-hop timing guarantees"](#page-71-2) . . . . . . . . . . . . . . . . . . . 72

[1.2 Set-up and end-to-end-timing requirement \(red line\) from an active](#page-15-0)

[1.5 Active steering project augmented by camera based obstacle avoidance](#page-17-1)

[2.3 Dependent cause-effect chains including data fusion after event-driven](#page-33-0)

[3.1 Application of timing analysis in a development process according to the](#page-41-0)

[3.3 Iterative and hierarchical top down budgeting of timing requirements cor-](#page-44-1)

[3.4 SPEM Process model from AUTOSAR Methodology for system design](#page-48-0)

[4.5 SPEM process model for Function-level use case "Identify timing re-](#page-59-1)

[4.6 SPEM process model for Function-level use case "Partition a vehicle](#page-60-1)

[4.7 SPEM process model for Function-level use case "Map a Functional](#page-62-0)

[5.2 SPEM process model for E2E use case "Derive per-hop time budgets](#page-66-0)

[5.3 SPEM process model for E2E use case "Deriving timing requirements](#page-68-1)

[5.4 SPEM process model for E2E use case "Specify Timing Requirements](#page-70-1)

[5.5 SPEM process model for E2E use case "Aggregate E2E timing guaran-](#page-71-2)

233 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**List of Figures**

[5.6 SPEM process model for E2E use case "Verify guarantees against tim-](#page-73-1)

[5.7 SPEM process model for E2E use case "Trace-based timing verification](#page-75-1)

[5.8 SPEM process model for E2E use-case "Introduction of Service-](#page-77-1)

[5.9 E2E use-case "Introduction of Service-Oriented Communication" in Tim-](#page-78-0)

[6.3 SPEM process model for ECU use case "Integration of new communi-](#page-85-2)

[6.4 SPEM process model for ECU use case "Design and configuration of a](#page-89-2)

[6.5 SPEM process model for ECU use case "Remapping of an existing com-](#page-92-2)

[6.7 SPEM process model for ECU use case "Optimizing the communication](#page-98-1)

[6.8 SPEM process model for NW use case "Derive timing properties of a](#page-100-0)

[7.3 SPEM process model for ECU use case "Create Timing Model of the](#page-107-0)

[7.4 SPEM process model for ECU use case "Create Timing Model of the](#page-107-1)

[7.5 SPEM process model for ECU use case "Collect Timing Information of](#page-109-0)

[7.6 SPEM process model for ECU use case "Derive timing properties of an](#page-111-4)

[8.2 Exemplary SL-LET specification of event-driven processing pipelines in-](#page-129-0)

[8.3 Cause effect chains comprising fork and join points, annotated by means](#page-131-2)

[8.4 Cause effect chains comprising fork and join points including SL-LET](#page-132-1)

[8.5 Representation of SL-LET intervals including their hierarchy \(left boxes\)](#page-133-0)

234 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[ing requirements"](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74

[of a distributed implementation"](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . 76

[Oriented Communication \(SOC\)"](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . 78

[ing Reference Platform](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [6.1 Focus of this chapter: bus timing in networks](#page-80-0) . . . . . . . . . . . . . . . 81 [6.2 Use case Diagram: Timing Analysis for Network](#page-82-0) . . . . . . . . . . . . . 83

[cation"](#page-85-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86

[new network"](#page-89-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90

[munication link"](#page-92-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [6.6 SPEM process model for NW use case "Changes of the E/E-Topology"](#page-96-2) 97

[timings"](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99

[message on a network segment"](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . 101 [7.1 Focus of this chapter: scheduling and code execution time inside ECUs](#page-102-0) 103 [7.2 Use case diagram: Timing Analysis for ECU](#page-104-0) . . . . . . . . . . . . . . . . 105

[entire ECU CP"](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108

[entire ECU AP"](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108

[a SWE"](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110

[executable entity"](#page-111-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [7.7 SPEM process model for ECU use-case "Verification of Timing"](#page-113-1) . . . . . 114 [7.8 SPEM process model for ECU use case "Debug Timing"](#page-115-0) . . . . . . . . . 116 [7.9 SPEM process model for ECU use-case "Optimize Timing of an ECU"](#page-118-3) . 119 [7.10 SPEM process model for ECU use-case "Integrate a new function"](#page-124-0) . . . 125 [8.1 SL-LET model: LET Zones and Interconnect LETs](#page-127-0) . . . . . . . . . . . . 128

[cluding different types of decomposition](#page-129-0) . . . . . . . . . . . . . . . . . . 130

[of the AUTOSAR TIMEX](#page-131-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 132

[intervals](#page-132-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133

[and the resulting data flow \(colored boxes\)](#page-133-0) . . . . . . . . . . . . . . . . 134 [8.6 Mapping of SWCs to processing resources with SL-LET specification](#page-135-0) . 136 [8.7 Decomposition of SL-LET intervals to LET intervals](#page-136-0) . . . . . . . . . . . . 137

[8.8 Decomposition of SL-LET intervals to LET intervals](#page-136-1) . . . . . . . . . . . . 137 [8.9 Composition of a SL-LET specification from an existing LET specification](#page-138-1) 139

[LET intervals](#page-139-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 140

[robustness margins](#page-140-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141

[dated robustness margins](#page-141-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [8.13 Updated SL-LET specification with new decomposition for sub-intervals](#page-142-1) 143 [8.14 Simple notion of time zones for two ECUs within a vehicle](#page-143-0) . . . . . . . . 144 [8.15 Nested LET zones with inheritance of synchronization accuracy](#page-144-0) . . . . . 145

[methods \(and related sections\).](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . 149

[constraints](#page-148-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 149 [9.3 Task states and transitions as defined by AUTOSAR OS BCC](#page-149-3) . . . . . . 150 [9.4 Task states and transitions as defined by AUTOSAR OS ECC](#page-149-4) . . . . . . 150 [9.5 Timing parameters visualised in a trace \(all related to TASK B\)](#page-150-0) . . . . . 151 [9.6 Timing parameters related to TASK B \(here a non-terminating ECC task\)](#page-152-0) 153

[the actual implementation does not fulfill the requirement.](#page-157-2) . . . . . . . . 158

twindow [till the point in time](#page-162-0) t. . . . . . . . . . . . . . . . . . . . . . . . . . 163 [10.1 Overview of common elements relevant for a timing model](#page-200-2) . . . . . . . . 201 [A.1 Setup AP - AP](#page-204-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 205 [A.2 Setup AP - CP](#page-205-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 206 [A.3 Design of TRP on Functional Level](#page-206-0) . . . . . . . . . . . . . . . . . . . . . 207 [A.4 Design of TRP for Abstract Platform](#page-206-1) . . . . . . . . . . . . . . . . . . . . 207 [A.5 VFB View on CP - AP variant](#page-207-1) . . . . . . . . . . . . . . . . . . . . . . . . 208 [A.6 Internal strucure of AP subscriber](#page-208-2) . . . . . . . . . . . . . . . . . . . . . 209 [A.7 Internal strucure of CP provider](#page-209-2) . . . . . . . . . . . . . . . . . . . . . . . 210 [A.8 Event chain covering an CP - AP communication](#page-211-0) . . . . . . . . . . . . . 212 [A.9 End-2-end Event Chain with Segments](#page-212-0) . . . . . . . . . . . . . . . . . . . 213

[8.10 SL-LET specification combined with ECU Mapping and decomposed](#page-139-1)

[8.11 Exemplary timing of runnable execution and bus transfers with remaining](#page-140-1)

[8.12 Modified timing on network due to changed network schedule with up-](#page-141-1)

[9.1 Illustration of hierarchy between use cases, timing properties, and timing](#page-148-0)

[9.2 The interplay between different timing methods, timing properties and](#page-148-1)

[9.7 The figure illustrates the relation between the timing method, the timing](#page-157-2) [property, the constraint and qualifiers \(see text for more details\). Here,](#page-157-2)

[9.8 Illustration of the relation of the actual occupation and the load over time.](#page-162-0)

[C.1 Pseudo-Code of LET according to \[7\] with relation to AUTOSAR SWC](#page-225-0)

[D.1 Different LET implementation styles: Access to a shared label \(digital](#page-229-0)

235 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[specification](#page-225-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 226 [C.2 Unprotected state machine for](#page-225-1) LET > period . . . . . . . . . . . . . . . 226 [C.3 Permitted and prohibited pipelining for](#page-226-1) LET > period . . . . . . . . . . . 227

[wire\) with flip-flops or latches](#page-229-0) . . . . . . . . . . . . . . . . . . . . . . . . 230 [D.2 Ensuring consistency between different implementations of LET](#page-230-0) . . . . 231

The load L(t, twindow) [is the average of the occupation over the interval](#page-162-0)

[1.1 Acronyms and Abbreviations](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . 20 [1.2 Glossary of Terms](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [1.3 List of all use-cases in this document](#page-22-4) . . . . . . . . . . . . . . . . . . . . 23 [1.4 ECU Integrator](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [1.5 E/E Architect](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [1.6 Function Architect](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [1.7 Function Engineer](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [1.8 Network Data Engineer](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [1.9 Software Architect](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [1.10 Software Component Developer](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . 25 [1.11 Test Engineer](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [1.12 Timing Engineer](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.1 Functional Modeling Languages](#page-53-3) . . . . . . . . . . . . . . . . . . . . . . 55 [4.2 List of Function-level specific use cases](#page-57-1) . . . . . . . . . . . . . . . . . . 58

[4.3 Characteristic Information of "Identify timing requirements for a new ve-](#page-58-2)

[4.4 Characteristic Information of "Partition a vehicle function into a Func-](#page-59-2)

[4.5 Characteristic Information of "Map a Functional Architecture to a hard-](#page-61-2)

[5.2 Characteristic Information of E2E use case "Derive per-hop time bud-](#page-65-2)

[6.3 Characteristic Information of NW UC "Design and configuration of a new](#page-86-1)

[6.4 Characteristic Information of NW UC "Remapping of an existing commu-](#page-89-3)

[6.6 Characteristic Information of NW UC "Optimizing the communication](#page-97-1)

[6.7 Characteristic Information of NW UC "Derive timing properties of a mes-](#page-99-2)

[7.3 Characteristic Information of ECU UC "Create Timing Model of the entire](#page-106-2)

236 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[hicle function" use case](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59

[tional Architecture" use case](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . 61

[ware components network" use case](#page-61-2) . . . . . . . . . . . . . . . . . . . 62 [5.1 List of use cases related to end-to-end timing](#page-63-3) . . . . . . . . . . . . . . . 65

[gets from End-to-End time requirements"](#page-65-2) . . . . . . . . . . . . . . . . . 66 [5.3 Characteristic Information of this E2E use case](#page-67-2) . . . . . . . . . . . . . . 68 [5.4 Characteristic Information of this E2E use case](#page-68-2) . . . . . . . . . . . . . . 70 [5.5 Characteristic Information of this E2E use case](#page-70-2) . . . . . . . . . . . . . . 72 [5.6 Characteristic Information of this E2E use case](#page-72-1) . . . . . . . . . . . . . . 73 [5.7 Characteristic Information of this E2E use case](#page-73-2) . . . . . . . . . . . . . . 75 [5.8 Characteristic Information of this E2E use case](#page-76-1) . . . . . . . . . . . . . . 77 [6.1 List of network specific use cases](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . 82 [6.2 Characteristic Information of NW UC "Integration of new communication"](#page-82-2) 84

[network"](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88

[nication link"](#page-89-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [6.5 Characteristic Information of NW UC "Changes of the E/E-Topology"](#page-94-2) . . 95

[timings"](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98

[sage on a network segment"](#page-99-2) . . . . . . . . . . . . . . . . . . . . . . . . 100 [7.1 Mapping of generic terms to platform specific terms](#page-101-2) . . . . . . . . . . . 102 [7.2 List of ECU specific use cases](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . 104

[ECU"](#page-106-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107

**List of Tables**

[7.4 Characteristic Information of ECU UC "Collect Timing Information of a](#page-108-4)

[7.5 Characteristic Information of ECU UC "Derive timing properties of an](#page-110-4)

[8.1 Transformation from Functional Timing Concept to TIMEX Constraints](#page-0-0)

[9.11 Overview about Relation between UCs, used Properties and applied](#page-0-0)

[9.16 Different kinds of Bus Load of a CAN Segment depending on the frame](#page-163-2)

237 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[Methods](#page-0-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [9.12 Overview about the here described Timing Properties](#page-161-4) . . . . . . . . . . 162 [9.13 Scope, Application and Relation](#page-161-5) . . . . . . . . . . . . . . . . . . . . . . 163 [9.14 Interface](#page-162-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [9.15 Scope, Application, and Relation](#page-163-1) . . . . . . . . . . . . . . . . . . . . . . 164

[activation](#page-163-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [9.17 Scope, Application, and Relation](#page-164-1) . . . . . . . . . . . . . . . . . . . . . . 166 [9.18 Interface](#page-165-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 166 [9.19 Scope, Application, and Relation](#page-166-1) . . . . . . . . . . . . . . . . . . . . . . 167 [9.20 Interface](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 168 [9.21 Scope, Application, and Relation](#page-168-1) . . . . . . . . . . . . . . . . . . . . . . 169 [9.22 Relation between the general latency and the response time](#page-168-2) . . . . . . 169 [9.23 Interface](#page-169-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 170 [9.24 Scope, Application, and Relation](#page-169-2) . . . . . . . . . . . . . . . . . . . . . . 170 [9.25 Interface](#page-169-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [9.26 Scope, Application and Relation](#page-170-1) . . . . . . . . . . . . . . . . . . . . . . 172 [9.27 Interface](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [9.28 Scope, Application and Relation](#page-173-1) . . . . . . . . . . . . . . . . . . . . . . 174

[SW Entity"](#page-108-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109

[executable entity"](#page-110-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [7.6 Characteristic Information of ECU UC "Verification of timing"](#page-111-5) . . . . . . . 113 [7.7 Characteristic Information of ECU UC "Debug Timing"](#page-114-2) . . . . . . . . . . 115 [7.8 Characteristic Information of ECU UC "Optimize Timing of an ECU"](#page-116-2) . . 118 [7.9 Characteristic Information of ECU UC "Optimize Scheduling"](#page-118-4) . . . . . . 119 [7.10 Characteristic Information of ECU UC "Optimize Code"](#page-121-3) . . . . . . . . . . 122 [7.11 Characteristic Information of ECU UC "Integrate a new function"](#page-122-3) . . . . 123

[for SL-LET](#page-0-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [8.2 parameters of the SL-LET intervals in Figure](#page-132-2) . . . . . . . . . . . . . . . 134 [8.3 parameters of the LET intervals in Figure](#page-136-2) . . . . . . . . . . . . . . . . . 137 [8.4 Parameters of the SL-LET intervals in Figure](#page-141-2) . . . . . . . . . . . . . . . 143 [8.5 Parameters of the decomposed LET intervals in Figure](#page-142-2) . . . . . . . . . . 143 [9.1 Resource Overview](#page-154-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 155 [9.2 Allowed Schedulable](#page-155-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.3 Method of Derivation](#page-155-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.4 Different Types of Timing Methods and the resulting Statistical Qualifiers](#page-155-4) 157 [9.5 ConstraintType](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [9.6 Definition length parameter for a CAN](#page-157-4) . . . . . . . . . . . . . . . . . . . 158 [9.7 Definition general parameter for a CAN](#page-157-3) . . . . . . . . . . . . . . . . . . 159 [9.8 Relation between the general and the CAN specific parameters](#page-158-1) . . . . . 159 [9.9 Definitions of the frame activation](#page-158-2) . . . . . . . . . . . . . . . . . . . . . . 159 [9.10 Overview about Relation between UCs and Tasks](#page-0-0) . . . . . . . . . . . . 160

[9.29 Interface](#page-173-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 174 [9.30 Scope, Application, and Relation](#page-174-1) . . . . . . . . . . . . . . . . . . . . . . 175 [9.31 Relation between the general latency and the transmission time](#page-174-2) . . . . . 175 [9.32 Interface](#page-175-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 [9.33 Scope, Application, and Relation](#page-175-3) . . . . . . . . . . . . . . . . . . . . . . 176 [9.34 Interface](#page-175-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 [9.35 Scope, Application, and Relation](#page-175-5) . . . . . . . . . . . . . . . . . . . . . . 177 [9.36 Interface](#page-176-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 177 [9.37 Relation](#page-179-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 180 [9.38 Relation](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 181 [9.39 Relation](#page-180-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 181 [9.40 Overview of regarded Methods](#page-182-1) . . . . . . . . . . . . . . . . . . . . . . . 183 [9.41 Scope and Application](#page-182-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 183 [9.42 Classification](#page-182-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 183 [9.43 Relation](#page-182-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 184 [9.44 Interface](#page-183-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 184 [9.45 Scope and Application](#page-183-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 184 [9.46 Classification](#page-184-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 185 [9.47 Relation](#page-184-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 185 [9.48 Interface](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 185 [9.49 Scope and Application](#page-187-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 188 [9.50 Classification](#page-187-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 188 [9.51 Relation](#page-187-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 188 [9.52 Interface](#page-188-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 189 [9.53 Scope and Application](#page-188-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 189 [9.54 Classification](#page-189-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 190 [9.55 Relation](#page-189-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 190 [9.56 Interface](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 191 [9.57 Scope and Application](#page-191-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 193 [9.58 Classification](#page-193-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 194 [9.59 Relation](#page-193-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 194 [9.60 Interface](#page-193-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 194 [10.1 Task "Collect Timing Requirements"](#page-197-2) . . . . . . . . . . . . . . . . . . . . 198 [10.2 Task "Compose"](#page-197-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 198 [10.3 Task "Create Implementation"](#page-197-3) . . . . . . . . . . . . . . . . . . . . . . . . 199 [10.4 Task "Create Timing Model"](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . . . 199 [10.5 Task "Decompose"](#page-198-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 199 [10.6 Task "Define Timing"](#page-198-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 199 [10.7 Task "Derive Timing Properties"](#page-198-1) . . . . . . . . . . . . . . . . . . . . . . . 200 [10.8 Task "Map"](#page-199-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 200 [10.9 Task "Perform Model-Based Timing Analysis"](#page-199-1) . . . . . . . . . . . . . . . 200 [10.10Task "Perform Implementation-Based Timing Analysis"](#page-199-0) . . . . . . . . . . 200 [10.11Task "Verify Timing"](#page-200-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 201 [10.12Timing-related Work Products](#page-201-5) . . . . . . . . . . . . . . . . . . . . . . . . 203 [B.1 Mapping of VariableDataPrototypeReceived](#page-213-3) . . . . . . . . . . . . . . . . 215 [B.2 Mapping of VariableDataPrototypeSent](#page-214-0) . . . . . . . . . . . . . . . . . . 215

238 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

[B.3 Mapping of OperationCalled](#page-214-1) . . . . . . . . . . . . . . . . . . . . . . . . . 215 [B.4 Mapping of OperationCallResponseReceived](#page-214-2) . . . . . . . . . . . . . . . 216 [B.5 Mapping of OperationCallReceived](#page-215-0) . . . . . . . . . . . . . . . . . . . . . 216 [B.6 Mapping of OperationCallResponseSent](#page-215-1) . . . . . . . . . . . . . . . . . . 216 [B.7 Mapping of ModeDeclarationSwitchInitiated](#page-215-2) . . . . . . . . . . . . . . . . 216 [B.8 Mapping of ModeDeclarationSwitchCompleted](#page-215-3) . . . . . . . . . . . . . . 217 [B.9 Mapping of TriggerActivated](#page-216-0) . . . . . . . . . . . . . . . . . . . . . . . . . 217 [B.10 Mapping of TriggerReleased](#page-216-1) . . . . . . . . . . . . . . . . . . . . . . . . . 217 [B.11 Mapping of RunnableEntityActivated](#page-216-2) . . . . . . . . . . . . . . . . . . . . 217 [B.12 Mapping of RunnableEntityStarted](#page-216-3) . . . . . . . . . . . . . . . . . . . . . 218 [B.13 Mapping of RunnableEntityTerminated](#page-218-0) . . . . . . . . . . . . . . . . . . . 219 [B.14 Mapping of RunnableEntityVariableAccess](#page-218-1) . . . . . . . . . . . . . . . . 220 [B.15 Mapping of BswModuleEntityActivated](#page-219-0) . . . . . . . . . . . . . . . . . . . 220 [B.16 Mapping of BswModuleEntityStarted](#page-219-1) . . . . . . . . . . . . . . . . . . . . 221 [B.17 Mapping of BswModuleEntityTerminated](#page-220-0) . . . . . . . . . . . . . . . . . . 221 [B.18 Mapping of BswMEntryCalled](#page-220-1) . . . . . . . . . . . . . . . . . . . . . . . . 221 [B.19 Mapping of BswMEntryCallReturned](#page-221-0) . . . . . . . . . . . . . . . . . . . . 222 [B.20 Mapping of ModeDeclarationRequested](#page-221-1) . . . . . . . . . . . . . . . . . . 222 [B.21 Mapping of ModeDeclarationSwitchInitiated](#page-221-2) . . . . . . . . . . . . . . . . 222 [B.22 Mapping of ModeDeclarationSwitchCompleted](#page-221-3) . . . . . . . . . . . . . . 222 [B.23 Mapping of ISignalSentToCOM](#page-221-4) . . . . . . . . . . . . . . . . . . . . . . . 222 [B.24 Mapping of ISignalAvailableForRTE](#page-221-5) . . . . . . . . . . . . . . . . . . . . 223 [B.25 Mapping of adaptiveEventReceived](#page-222-1) . . . . . . . . . . . . . . . . . . . . 223 [B.26 Mapping of adaptiveEventSent](#page-222-2) . . . . . . . . . . . . . . . . . . . . . . . 223 [B.27 Mapping of adaptiveMethodCalled](#page-222-3) . . . . . . . . . . . . . . . . . . . . . 223 [B.28 Mapping of adaptiveMethodCallReceived](#page-223-0) . . . . . . . . . . . . . . . . . 224 [B.29 Mapping of adaptiveMethodResponseReceived](#page-223-1) . . . . . . . . . . . . . . 224 [B.30 Mapping of adaptiveMethodResponseSent](#page-223-2) . . . . . . . . . . . . . . . . 224

239 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

**Index**

Analysis

ASA, [19](#page-18-2)

BSW, [19](#page-18-2)

CAN, [19](#page-18-2)

Code

COM, [19](#page-18-2)

CPU, [19](#page-18-2)

DES, [19](#page-18-2)

E2E, [20](#page-19-2)

ECU, [20](#page-19-2)

EAST-ADL, [43](#page-42-0)

Data

AUTOSAR, [19](#page-18-2)

Accuracy, [20,](#page-19-2) [31,](#page-30-1) [32](#page-31-2)

Arbitration delay, [96](#page-95-0) Architecture, [30](#page-29-2)

BSW Modules, [106](#page-105-1)

Bus load analysis, [85,](#page-84-0) [92](#page-91-0)

Capacitive Property, [162](#page-161-6) Cause-Effect Chain, [20](#page-19-2)

Execution, [103](#page-102-2)

Communication matrix, [80](#page-79-2) Compositional Analysis, [178](#page-177-1)

Inconsistencies, [114](#page-113-2)

Configuration, [106](#page-105-1)

Extract, [106](#page-105-1) ECU-level, [102](#page-101-3) Event Chain, [20](#page-19-2)

Discrete-Event-Simulation, [19,](#page-18-2) [180](#page-179-1)

Bus load, [85,](#page-84-0) [92](#page-91-0) Compositional, [178](#page-177-1) Functional, [47](#page-46-1) Routing time, [96](#page-95-0) Scheduling, [178](#page-177-1) Static Code, [178](#page-177-1)

Event-triggered Frame, [20](#page-19-2) Execution Time, [20,](#page-19-2) [31](#page-30-1)

Extract

Frame, [20](#page-19-2)

Gateway, [87](#page-86-2)

I/O, [20](#page-19-2) ICM, [20](#page-19-2) ID, [20](#page-19-2)

hyperperiod, [20](#page-19-2)

Inconsistencies Data, [114](#page-113-2)

Integration

ECU, [106](#page-105-1)

Function Design, [47](#page-46-1) Functional Analysis, [47](#page-46-1)

Hot-spots, [98,](#page-97-2) [118,](#page-117-1) [124](#page-123-0)

Information Packages, [20](#page-19-2)

New communication, [83](#page-82-3)

ECU-level, [102](#page-101-3) Network-level, [80](#page-79-2)

Software, [102](#page-101-3) InterconnectLET, [20](#page-19-2) Interrupt Load, [20](#page-19-2)

Latency Property, [162](#page-161-6)

Load balancing, [117](#page-116-3)

Measurement, [182](#page-181-2) Measurements

Runtime, [110](#page-109-1)

Timing, [107](#page-106-3)

LETTask, [21](#page-20-0)

Logging, [21](#page-20-0)

MARTE, [43](#page-42-0)

Model

240

LIN, [20](#page-19-2) Load, [21](#page-20-0)

Trade-off, [99,](#page-98-2) [118,](#page-117-1) [124](#page-123-0)

Behavior, [106](#page-105-1) BswModule, [48](#page-47-0) Constraint, [21](#page-20-0) Debugging, [114](#page-113-2)

Model, [21,](#page-20-0) [106,](#page-105-1) [107](#page-106-3) Optimization, [117](#page-116-3)

ECU, [48](#page-47-0) Method, [21](#page-20-0)

Property, [22](#page-21-1) SW-C, [48,](#page-47-0) [109](#page-108-5) System, [48](#page-47-0) Task, [21](#page-20-0)

Validation, [112](#page-111-6)

Transmission Time, [31](#page-30-1)

Network, [81](#page-80-2)

V-model, [41](#page-40-2) Validation, [112](#page-111-6) VFB, [20,](#page-19-2) [106](#page-105-1)

WCET, [20,](#page-19-2) [110](#page-109-1) WCRT, [20](#page-19-2)

241 of 241 Document ID 645: AUTOSAR\_FO\_TR\_TimingAnalysis

Work Product, [22](#page-21-1) Worst case, [22](#page-21-1)

Trade-off Analysis, [99,](#page-98-2) [118,](#page-117-1) [124](#page-123-0)

End-to-End Timing, [64](#page-63-4)

Worst-Case Execution Time, [32](#page-31-2) Worst-Case Response Time, [32](#page-31-2) Worst-Case Transmission Time, [32](#page-31-2)

VFB, [48](#page-47-0) Tool chain, [109](#page-108-5) Tracing, [22,](#page-21-1) [182](#page-181-2)

UC, [20](#page-19-2) UML, [20](#page-19-2) Use-case, [22](#page-21-1) Use-cases, [23](#page-22-5) ECU, [104](#page-103-2)

Modules

NW, [20](#page-19-2)

PDU, [20](#page-19-2) Period, [21](#page-20-0) PIL, [20](#page-19-2)

RE, [20](#page-19-2)

Role, [23](#page-22-5)

RTE, [20](#page-19-2) Runtime

Software

SPEM, [20](#page-19-2) Sporadic

Stuff bit, [21](#page-20-0) SW-C, [20,](#page-19-2) [109](#page-108-5) SysML, [43](#page-42-0)

TD, [20](#page-19-2)

Timing

TIMEX, [20,](#page-19-2) [42](#page-41-1)

BSW, [106](#page-105-1)

Object file, [106](#page-105-1) Optimization

Code, [122](#page-121-4)

Scheduling, [119](#page-118-5) Timing, [117](#page-116-3)

[110,](#page-109-1) [179](#page-178-0)

Real-time Architecture, [30](#page-29-2) Response Time, [21,](#page-20-0) [32](#page-31-2)

Routing time analysis, [96](#page-95-0)

Measurements, [110](#page-109-1)

Schedulable, [155](#page-154-4) Schedulable Entity, [21](#page-20-0)

Scheduling, [119](#page-118-5) Analysis, [178](#page-177-1) Simulation, [179](#page-178-0)

Integration, [102](#page-101-3)

System crashes, [114](#page-113-2) System Parameter, [21](#page-20-0)

System crashes, [114](#page-113-2) Static Code Analysis, [178](#page-177-1) Statistical Qualifier, [156](#page-155-5)

Processor-In-The-Loop Simulation, [20,](#page-19-2)

Network Simulation, [179](#page-178-0)