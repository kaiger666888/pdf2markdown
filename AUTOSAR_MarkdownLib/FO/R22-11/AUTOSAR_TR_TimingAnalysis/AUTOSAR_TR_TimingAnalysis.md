Recommended Methods and

Design within the AUTOSAR

Development Process

**Document Change History**

Practices for Timing Analysis and

• New introduction of timing on

• Added description of Timing

level(TRP) in appendix [A](#page-161-0)

Reference Platform on functional

• Reworked end-to-end, network and

• Minor updates and improvements

• Added "Timing Requirements and Abstraction Levels" in section [2.1](#page-26-0) • Extended description of Timing Reference Platform (TRP) in

• Added TIMEX to ARTI mapping in

• Minor updates and improvements

–Migration of document to standard

• Minor updates and improvements

• Added description of Timing Reference Platform (TRP) in

functional level in [4](#page-45-0)

ECU use-cases.

appendix [A](#page-161-0)

appendix [B](#page-170-0)

"Foundation"–

appendix [A.](#page-161-0)

1 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

• Editorial changes

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Document Identification No** 645

Analysis and Design within the AUTOSAR

2019-11-28 R19-11

2018-09-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Analysis and Design within the AUTOSAR

• Added section [5.8](#page-70-0) on introduction of service oriented communication • Minor updates and improvements

• Changed Document Status from

• Extended section [1.4](#page-13-0) to show

• Reworked chapter structure for

interaction of AUTOSAR CP and AP

• Added description of AUTOSAR CP task states and extended timing parameter table in section [8.1.1.1](#page-114-0)

• Added chapter [9](#page-154-0) including timing

• Section [1.10](#page-21-0) added roles and their benefits from reading this document • Section [4.2](#page-50-0) introduced function-level

• Some ECU UCs are consolidated in

Use-cases is improved (figures [5.1\)](#page-61-0) • Improved timing tasks in section [9.1](#page-154-1)

• Section [9.1:](#page-154-1) introduced basic timing

Requirement" or "Create Timing Model". Adapted introduction of

properties described in section [8.4](#page-125-0) to

• New figures for improved overview of use-cases (figures [7.2](#page-92-0) and [6.2\)](#page-76-0)

• New figure for overview of E2E

• References to methods and properties are consolidated in

tasks like "Collect Timing

chapter [8](#page-112-0) accordingly. • Clarified relation of the timing

AUTOSAR TIMEX.

• improved glossary and index

• Editorial changes

concepts

Final to published

better readability

and section [8.1.1.2](#page-114-1)

tasks and elements

• Editorial changes

Use-cases

chapter [7](#page-89-0)

chapter [8](#page-112-0)

2014-10-31 4.2.1

2014-03-31 4.1.3

AUTOSAR Release Management

AUTOSAR Release Management Analysis and Design within the AUTOSAR

Editorial changes only: improvements,

• New chapter [End-to-End Timing for](#page-60-0)

• Chapter [Properties and Methods for](#page-112-0)

• Added examples, see figures [1.2,](#page-14-0) [7.1](#page-90-0)

corrections and additions.

[Distributed Functions;](#page-60-0)

• Added further use-cases;

and [6.1;](#page-75-0)

document;

Initial version

3 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[Timing Analysis:](#page-112-0) additional information and restructuring;

• Added index at the end of the

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Analysis and Design within the AUTOSAR

[1 Introduction](#page-11-0) 12

[2 Basic Concepts of Timing](#page-26-1) 27

[3 Timing Requirements on Design Levels](#page-34-0) 35

[4 Timing on Functional Level](#page-45-0) 46

[4.3 Function-level use case "Identify timing requirements for a new feature](#page-52-0)

5 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[\(vehicle function\)"](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [4.3.1 Main Scenario](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[4.1 Introduction](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [4.1.1 Functional Architecture Model Elements](#page-45-2) . . . . . . . . . . . . 46 [4.1.2 Functional Timing Model Elements](#page-47-0) . . . . . . . . . . . . . . . 48 [4.1.3 From Functional Level to Autosar](#page-47-1) . . . . . . . . . . . . . . . . 48 [4.1.4 Functional Modeling Languages](#page-48-0) . . . . . . . . . . . . . . . . 49 [4.1.5 Design at the Functional Level](#page-49-0) . . . . . . . . . . . . . . . . . 50 [4.2 Overview of Function-level Use Cases](#page-50-0) . . . . . . . . . . . . . . . . . . 51

[3.1 Timing Requirements Decomposition Problem](#page-34-1) . . . . . . . . . . . . . . 35 [3.2 Hierarchical Timing Description](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37 [3.3 Methodologies for Timing Requirements Decomposition](#page-38-0) . . . . . . . . 39 [3.3.1 Functional and Software Architectures Modeling Levels](#page-39-0) . . . 40 [3.3.2 Guidelines for Timing Requirements Decomposition](#page-43-0) . . . . . 44 [3.4 Conclusions](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[2.1 Timing Requirements and Abstraction Levels](#page-26-0) . . . . . . . . . . . . . . 27 [2.1.1 Timing Abstraction Levels](#page-26-2) . . . . . . . . . . . . . . . . . . . . 27 [2.1.2 Chaining Decompositions and Transformations](#page-26-3) . . . . . . . . 27 [2.2 Basic Concepts of Real Time Architectures](#page-28-0) . . . . . . . . . . . . . . . 29 [2.2.1 Real Time Architecture Definition](#page-28-1) . . . . . . . . . . . . . . . . 29 [2.2.2 Execution and Transmission Times](#page-29-0) . . . . . . . . . . . . . . . 30 [2.2.3 Response Time](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [2.3 Languages for Timing Requirements Specification](#page-30-1) . . . . . . . . . . . 31 [2.3.1 EAST-ADL / TADL](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [2.3.2 Basic concepts of AUTOSAR TIMEX](#page-32-0) . . . . . . . . . . . . . . 33

[1.1 Objective](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.2 Overview](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.3 Motivation](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.4 Example](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.5 Scope](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [1.6 Acronyms and Abbreviations](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [1.7 Glossary of Terms](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [1.8 Limitations](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [1.9 Use Cases](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [1.10 Methodology Roles](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [1.11 Document Structure and Chapter Overview](#page-23-0) . . . . . . . . . . . . . . . 24

**Contents**

Analysis and Design within the AUTOSAR

[4.4 Function-level use case "Partition a feature \(vehicle function\) into a](#page-54-0)

[4.5 Function-level use case "Map a Functional Architecture to a hardware](#page-55-1)

[5 End-to-End Timing for Distributed Functions](#page-60-0) 61

[5.3 E2E use case "Derive per-hop time budgets from End-to-End timing](#page-62-0)

[5.4 E2E use case "Deriving timing requirements from an existing imple-](#page-64-0)

[5.5 E2E use case "Specify Timing Requirements for functional interfaces](#page-65-0)

[5.7 E2E use case "Trace-based timing verification of a distributed imple-](#page-68-1)

[6 Timing for Networks](#page-74-0) 75

6 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[6.1 Example](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [6.2 Overview of Network Use-cases](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . 76 [6.3 NW use case "Integration of new communication"](#page-77-0) . . . . . . . . . . . . 78 [6.3.1 Main Scenario](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [6.3.2 Alternative Scenario](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . 80 [6.3.3 Performance/Timing Requirements](#page-80-0) . . . . . . . . . . . . . . 81 [6.4 NW use case "Design and configuration of a new network"](#page-80-1) . . . . . . . 81 [6.4.1 Main Scenario](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [6.4.2 Performance/Timing Requirements](#page-83-0) . . . . . . . . . . . . . . 84 [6.5 NW use case "Remapping of an existing communication link"](#page-83-1) . . . . . 84 [6.5.1 Main Scenario](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [6.5.2 Performance/Timing Requirements](#page-86-0) . . . . . . . . . . . . . . 87 [6.6 NW use case "Optimizing the communication timings"](#page-86-1) . . . . . . . . . 87 [6.6.1 Main Scenario](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [6.6.2 Performance/Timing Requirements](#page-88-0) . . . . . . . . . . . . . . 89

[5.1 Relation to other chapters](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . 61 [5.2 Overview of End-to-End Use Cases](#page-60-2) . . . . . . . . . . . . . . . . . . . . 61

[Functional Architecture"](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [4.4.1 Main Scenario](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 56

[components network"](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [4.5.1 Main Scenario](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [4.6 Function-level use case "From function-level events to observable events"](#page-57-0) 58 [4.6.1 Main Scenario](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 59

[requirements"](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [5.3.1 Main Scenario](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[mentation"](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [5.4.1 Main Scenario](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[based on Signals/Parameters"](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . 66 [5.5.1 Main Scenario](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [5.6 E2E use case "Verify guarantees against timing requirements"](#page-67-0) . . . . . 68 [5.6.1 Main Scenario](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 69

[mentation"](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [5.7.1 Main Scenario](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [5.8 E2E use-case "Introduction of Service-Oriented Communication"](#page-70-0) . . . 71 [5.8.1 Main Scenario](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [5.8.2 Validation in Timing Reference Platform](#page-72-0) . . . . . . . . . . . . 73

Analysis and Design within the AUTOSAR

[7 Timing for SW-Integration on ECU Level](#page-89-0) 90

[8 Properties and Methods for Timing Analysis](#page-112-0) 113

7 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[8.1 General Introduction](#page-112-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [8.1.1 AUTOSAR Classic Platform Operating System](#page-114-2) . . . . . . . . 115 [8.2 A Simple Grammar of Timing Properties](#page-118-0) . . . . . . . . . . . . . . . . . 119 [8.2.1 Protocol Specifica](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . 123 [8.3 Relations between Use Cases, Tasks, Properties and Methods](#page-124-0) . . . . 125 [8.4 Definition and Classification of Timing Properties](#page-125-0) . . . . . . . . . . . . 126 [8.4.1 Classification and Relation of Properties](#page-125-1) . . . . . . . . . . . 126 [8.4.2 Overview of regarded Timing Properties](#page-125-2) . . . . . . . . . . . . 126

[7.1 Platform Specific Terminology](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . 90 [7.2 Example](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [7.3 Overview of ECU Use Cases](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . 92 [7.3.1 Assumptions](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [7.4 ECU use case "Create Timing Model of the entire ECU"](#page-93-0) . . . . . . . . 94 [7.4.1 Characteristic Information](#page-94-0) . . . . . . . . . . . . . . . . . . . . 95 [7.4.2 Main Scenario](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [7.4.3 Alternative Scenario](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . 97 [7.5 ECU use case "Collect Timing Information of a SWE"](#page-96-1) . . . . . . . . . . 97 [7.5.1 Characteristic Information](#page-96-2) . . . . . . . . . . . . . . . . . . . . 97 [7.5.2 Main Scenario](#page-96-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [7.5.3 Alternative #1 Scenario](#page-98-0) . . . . . . . . . . . . . . . . . . . . . 99 [7.6 ECU use case "Derive timing properties of an executable entity"](#page-98-1) . . . . 99 [7.6.1 Characteristic Information](#page-98-2) . . . . . . . . . . . . . . . . . . . . 99 [7.6.2 Main Scenario](#page-98-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [7.6.3 Alternative Scenario 1](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . 100 [7.6.4 Alternative Scenario 2](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . 100 [7.7 ECU use case "Verification of Timing"](#page-99-2) . . . . . . . . . . . . . . . . . . 100 [7.7.1 Characteristic Information](#page-99-3) . . . . . . . . . . . . . . . . . . . . 100 [7.7.2 Main Scenario](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [7.8 ECU use case "Debug Timing"](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . 102 [7.8.1 Characteristic Information](#page-102-0) . . . . . . . . . . . . . . . . . . . . 103 [7.8.2 Main Scenario](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [7.9 ECU use case "Optimize Timing of an ECU"](#page-104-0) . . . . . . . . . . . . . . . 105 [7.9.1 Characteristic Information](#page-104-1) . . . . . . . . . . . . . . . . . . . . 105 [7.9.2 Main Scenario](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [7.10 ECU use case "Optimize Scheduling"](#page-106-0) . . . . . . . . . . . . . . . . . . . 107 [7.10.1 Characteristic Information](#page-106-1) . . . . . . . . . . . . . . . . . . . . 107 [7.10.2 Main Scenario](#page-106-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [7.11 ECU use case "Optimize Code"](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . 108 [7.11.1 Characteristic Information](#page-107-1) . . . . . . . . . . . . . . . . . . . . 108 [7.11.2 Main Scenario](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [7.12 ECU use case "Integrate a new function"](#page-108-1) . . . . . . . . . . . . . . . . . 109 [7.12.1 Characteristic Information](#page-108-2) . . . . . . . . . . . . . . . . . . . . 109 [7.12.2 Main Scenario](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 110

Analysis and Design within the AUTOSAR

[8.4.3 GENERIC PROPERTY Load](#page-126-0) . . . . . . . . . . . . . . . . . . 127 [8.4.4 SPECIFIC PROPERTY Load \(CAN\)](#page-128-0) . . . . . . . . . . . . . . 129 [8.4.5 GENERIC PROPERTY Latency](#page-129-0) . . . . . . . . . . . . . . . . 130 [8.4.6 GENERIC PROPERTY Response Time](#page-131-0) . . . . . . . . . . . . 132 [8.4.7 SPECIFIC PROPERTY Response Time \(CAN\)](#page-132-0) . . . . . . . . 133 [8.4.8 SPECIFIC PROPERTY Response Time \(ECU\)](#page-134-0) . . . . . . . . 135 [8.4.9 GENERIC PROPERTY Transmission Time](#page-135-0) . . . . . . . . . . 136 [8.4.10 SPECIFIC PROPERTY Transmission Time \(CAN\)](#page-136-0) . . . . . . 137 [8.4.11 SPECIFIC PROPERTY Execution Time](#page-136-1) . . . . . . . . . . . . 137 [8.5 Definition, Description and Classification of Timing Methods](#page-137-0) . . . . . . 138 [8.5.1 Classification and Relation of Methods](#page-137-1) . . . . . . . . . . . . 138 [8.5.2 Overview of regarded Methods](#page-142-0) . . . . . . . . . . . . . . . . . 143 [8.5.3 GENERIC METHOD Determine Load](#page-143-0) . . . . . . . . . . . . . 144 [8.5.4 SPECIFIC METHOD Determine Load \(CAN\)](#page-144-0) . . . . . . . . . 145 [8.5.5 GENERIC METHOD Determine Latency](#page-148-0) . . . . . . . . . . . 149 [8.5.6 SPECIFIC METHOD Determine Response Time \(CAN\)](#page-149-0) . . . 150

[9 Artifacts for Timing Analysis](#page-154-0) 155

[10 Limitations](#page-160-0) 161

[A Timing Reference Platform](#page-161-0) 162

[B TIMEX ARTI Mapping](#page-170-0) 171

[C History of Constraints and Specification Items](#page-179-0) 180

8 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[C.1 Constraint History of this Document related to AUTOSAR R4.1.3](#page-179-1) . . . 180 [C.1.1 Changed Constraints in R4.1.3](#page-179-2) . . . . . . . . . . . . . . . . . 180 [C.1.2 Added Constraints in R4.1.3](#page-179-3) . . . . . . . . . . . . . . . . . . 180

[B.1 Introduction](#page-170-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [B.2 Mapping on AUTOSAR Classic Platform](#page-170-2) . . . . . . . . . . . . . . . . . 171 [B.3 Mapping on AUTOSAR Adaptive Platform](#page-177-0) . . . . . . . . . . . . . . . . 178

[A.1 Introduction](#page-161-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [A.2 Relation and Extensions to general AUTOSAR Demonstrator](#page-161-2) . . . . . 162 [A.3 Design of TRP on Functional Level](#page-162-0) . . . . . . . . . . . . . . . . . . . . 163 [A.4 Software Application of TRP](#page-164-0) . . . . . . . . . . . . . . . . . . . . . . . . 165 [A.4.1 Software Application of AP Subscriber](#page-164-1) . . . . . . . . . . . . . 165 [A.4.2 Software Application of CP Provider](#page-165-0) . . . . . . . . . . . . . . 166 [A.4.3 Software Application of AP Provider](#page-166-0) . . . . . . . . . . . . . . 167 [A.5 Hardware Setup of TRP](#page-166-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [A.6 Tracing and Measurement on TRP](#page-167-0) . . . . . . . . . . . . . . . . . . . . 168 [A.6.1 Tracing and Measurement on AP](#page-167-1) . . . . . . . . . . . . . . . . 168 [A.6.2 Tracing and Measurement on CP](#page-167-2) . . . . . . . . . . . . . . . . 168 [A.7 Evaluation of requirements on TRP](#page-167-3) . . . . . . . . . . . . . . . . . . . . 168

[9.1 Description of Timing Tasks](#page-154-1) . . . . . . . . . . . . . . . . . . . . . . . . 155 [9.2 Timing Model Elements](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [9.3 Work Products](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158

Analysis and Design within the AUTOSAR

[C.1.3 Deleted Constraints in R4.1.3](#page-179-4) . . . . . . . . . . . . . . . . . . 180 [C.2 Specification Items History of this Document related to AUTOSAR R4.1.31](#page-179-5)80 [C.2.1 Changed Specification Items in R4.1.3](#page-179-6) . . . . . . . . . . . . 180 [C.2.2 Added Specification Items in R4.1.3](#page-179-7) . . . . . . . . . . . . . . 180 [C.2.3 Deleted Specification Items in R4.1.3](#page-179-8) . . . . . . . . . . . . . 180

[D List of figures, list of tables, and index](#page-180-0) 181

9 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Analysis and Design within the AUTOSAR

**References**

<span id="page-9-0"></span>[1] Methodology for Classic Platform AUTOSAR\_TR\_Methodology

<span id="page-9-1"></span>[2] Specification of Timing Extensions AUTOSAR\_TPS\_TimingExtensions

<span id="page-9-2"></span>[3] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<http://www.omg.org/spec/SPEM/2.0/>

[6] EAST-ADL - Model Domain Specification <http://www.east-adl.info/Specification.html>

<span id="page-9-8"></span>[9] System Modeling Language (SysML) <http://www.omg.org/spec/SysML/1.3/>

<http://www.omg.org/spec/MARTE/1.1/>

<http://standards.sae.org/as5506a/>

[13] Specification of Operating System

<span id="page-9-13"></span>[14] Methodology for Adaptive Platform

AUTOSAR\_TR\_AdaptiveMethodology

[gorithms for Multiprogramming in a Hard-.pdf](http://cn.el.yuntech.edu.tw/course/95/real_time_os/present paper/Scheduling Algorithms for Multiprogramming in a Hard-.pdf)

<http://dl.acm.org/citation.cfm?id=1227696>

AUTOSAR\_SWS\_OS

cation, ptc/05-07-04

(MARTE)

<span id="page-9-12"></span><span id="page-9-11"></span>[12] TIMMO-2-USE

Revised

<span id="page-9-3"></span>[4] Software Process Engineering Meta-Model Specification

<http://hal.inria.fr/docs/00/85/06/73/PDF/paper.pdf>

<http://www.omg.org/cgi-bin/apps/doc?formal/05-07-04>

<span id="page-9-10"></span>[11] Architecture Analysis and Design Language (AADL) AS-5506A

<span id="page-9-5"></span><span id="page-9-4"></span>[5] Embedded Systems Development, from Functional Models to Implementations

<span id="page-9-6"></span>[7] Tool Support for the Analysis of TADL2 Timing Constraints using TimeSquare

<span id="page-9-7"></span>[8] Unified Modeling Language: Superstructure, Version 2.0, OMG Available Specifi-

<span id="page-9-9"></span>[10] UML Profile for Modelling and Analysis of Real-Time and Embedded systems

<span id="page-9-14"></span>[15] Scheduling algorithms for multiprogramming in a hard real-time environment

[http://cn.el.yuntech.edu.tw/course/95/real\\_time\\_os/present paper/Scheduling Al-](http://cn.el.yuntech.edu.tw/course/95/real_time_os/present paper/Scheduling Algorithms for Multiprogramming in a Hard-.pdf)

<span id="page-9-15"></span>[16] Controller Area Network (CAN) Schedulability Analysis: Refuted, Revisited and

<span id="page-9-16"></span>[17] Pushing the limits of CAN-Scheduling frames with offsets provides a major perfor-

10 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Analysis and Design within the AUTOSAR

mance

[http://www.loria.fr/ nnavet/publi/erts2008\\_offsets.pdf](http://www.loria.fr/~nnavet/publi/erts2008_offsets.pdf)

<span id="page-10-0"></span>[18] Probabilistic response time bound for CAN messages with arbitrary deadlines <http://ieeexplore.ieee.org/xpl/abstractAuthors.jsp?arnumber=6176662>

11 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Analysis and Design within the AUTOSAR

This document represents recommended methods and practices for timing analysis and design within the AUTOSAR development process. It is intended for different kinds

• system, development and test engineers with no or little knowledge of timing

• engineers with general knowledge of timing analysis who want to enhance their

During the development of AUTOSAR based systems, a common technical approach for timing analysis is needed to fulfill the AUTOSAR main requirement RS\_Main\_00340. This document describes all major steps of timing analysis needed from the definition and validation of functional timing requirements to the verification of timing requirements on component and system level. Figure [1.1](#page-12-1) illustrates the different aspects for timing analysis. Basis for the described methods are AUTOSAR

12 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-11-0"></span>**1 Introduction**

of readers:

analysis

<span id="page-11-1"></span>**1.1 Objective**

understanding of AUTOSAR methodology

Methodology [\[1\]](#page-9-0) and AUTOSAR timing extensions [\[2\]](#page-9-1).

• further stakeholders (listed under [1.10\)](#page-21-0)

Analysis and Design within the AUTOSAR

**Example Use Cases:**

• …

• Derive per hop timing requirements

based on Signals/Parameters

**Example Use Cases:** • Derive network timing

• …

<span id="page-12-1"></span>**Figure 1.1: Overview of aspects for timing analysis**

• Decomposition of timing requirements and levels, timing analysis on the func-

For each part, a proposed methodology is presented based using a number of typical real world use-cases. A complete overview of all use-cases is given in section [1.9](#page-20-1) on

13 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

The AUTOSAR timing analysis methodology is divided in following parts:

• End-to-end timing analysis for distributed functions

• Timing properties and methods for timing analysis

• Specify Timing Requirements for functional interfaces

• Remapping of an existing communication link

• Identify timing requirements • Map events to implementation

Function Architecture (Chapter 2)

Implementation of Distributed Functions (Chapter 5)

**Example Use Cases:**

ECU Implementation (Chapter 3) Network Implementation (Chapter 4)

**Example Use Cases:**

<span id="page-12-0"></span>**1.2 Overview**

tional level

• Timing analysis on function level

• Timing analysis on the network level

• Timing analysis on the ECU level

• …

page [21.](#page-20-1)

• Validate Timing after SW-C integration

• Optimize Timing of an ECU

• …

Analysis and Design within the AUTOSAR

The increasing number of functions, complexity in E/E Architectures and the resulting requirements on ECUs and communication networks imply increasing requirements on the development process. A central part of the development process is the design of

In the development of ECUs complexity is introduced through the integration of multiple SW-Cs (constituting various functions) executed in schedulable tasks. The design and verification of the task schedules becomes difficult due to their dependencies on shared

On the network level heterogeneous network types such as CAN, LIN, FlexRay, MOST and Ethernet are used. This makes it hard to ensure robustness, especially when routing between protocols over a gateway takes place. The design of an efficient and robust network architecture and configuration is increasingly difficult. This creates the

These aspects must be addressed in the E/E development process together with additional requirements regarding quality, testability, ability to perform diagnostic services and so on. The overall goal is to achieve sufficient reliability and performance at optimum cost under the requirement of scalability over several vehicle classes. In order to enable integration of additional functions over the life-cycle of a vehicle, the extensibility

To make optimal technical decisions during the development of E/E architectures and their components it is necessary to have suitable criteria to decide how to implement a

One of the most important criteria in the development of current E/E architectures is timing. Many functions are time critical due to their safety requirements. Other functions have certain timing requirements in order to guarantee a high quality (customer) function. These functions often have certain latency and jitter constrains. For distributed functions these constraints consist of several segments of which ECU and network are the two main categories. In order to specify and analyze these timing requirements functional timing chains are important. These are described in more detail

The active steering shown in the figure [1.2](#page-14-0) demonstrates an end-to-end timing constraint with a real-world AUTOSAR Classic Platform (CP) example. The system consists of sensors, ECUs, buses and an actuator. With the vehicle dynamics model of the car and the active steering function the functional developer defined a maximum reaction time for the outlined chain: 30ms. This becomes a top level end-to-end timing

14 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

robust and extendible ECUs and network architectures.

resources such as processing cores and memory.

of an E/E architecture is also very important.

need for a systematic approach.

function.

in Chapter [3.](#page-34-0)

<span id="page-13-0"></span>**1.4 Example**

requirement for the system.

<span id="page-13-1"></span>**1.3 Motivation**

Analysis and Design within the AUTOSAR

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

<span id="page-14-0"></span>**Figure 1.2: Set-up and end-to-end-timing requirement (red line) from an active steering**

In this example, the embedded software is developed independently from the later allocation on concrete ECUs, i.e. ICM and ASA in Figure [1.2.](#page-14-0) First the functionalities that should be covered by the system are defined and subsequently transfered into a software architecture. A possible AUTOSAR software architecture representing the

The example consist of seven AUTOSAR software components communicating via sender receiver ports. First, the system determines data about the vehicle and environment such as vehicle speed, steering angle, and environmental disturbance (such as yaw rate). This information is provided to the motion arbiter that rates the situation and deduces further activities of the vehicle actuators accordingly. Depending on the input data a deceleration command, an acceleration request, and/or an updated

The executed commands directly influence the wheel speeds and the steering angle. Thereby, the driving program (actuating variable) and the environmental disturbance, e.g. the yaw rate, is controlled. Altogether, software, hardware and environment form a feedback control system. AUTOSAR Classic Platform caters specifically to hard real-

15 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

angle sensor

electric motor

active steering example can be found in Figure [1.3.](#page-15-0)

steering direction can be sent to further components.

time systems like this one.

**project.**

Analysis and Design within the AUTOSAR

T4

**ASA**

T<sup>3</sup> required Ä angle

Motion Brake Controller

Deceleration

Arbiter

Steering Angle

Environment

Vehicle Speed

**Figure 1.3: Software architecture of the above introduced active steering project.**

When considering modern assisted-driving functions, the example above can be extended by adding a collision avoidance system which uses computer vision to recognize obstacles and directs the steering to circumvent them. Recognizing objects from camera images and planning appropriate avoidance trajectories are computationally demanding requirements which are very hard to implement using only AUTOSAR CP. This kind of application is specifically targeted by AUTOSAR Adaptive Platform (AP). This extension adds a second top level end-to-end timing requirement for the system. The collision avoidance system needs to recognize an obstacle and a clear path around it, plan an appropriate trajectory and issue required angle commands to the

<span id="page-15-1"></span>**Figure 1.4: ISO 3888-2 "elk test" schematic overview**

Based on the ISO 3888-2 evasive maneuver (Figure [1.4\)](#page-15-1) this results in a TA1-TA2-TA3- T4-T5 decomposition with the TAx components taking place in the AP domain (See Figure [1.5\)](#page-16-1). At 14m/s (roughly 50kph) TA1...TA3 will have a budget of 860ms (12m at 50kph) for object detection, trajectory planning and communication of the first required angle adjustment to the ASA. The requirement of the duration of T4+T5 is 10ms, based on maximum safe steering gradient and vehicle dynamics, in order to fulfill the lane change requirement of ISO 3888-2 within 13.5m of longitudinal movement. Note that both the CP and AP requirements share the same T4 and T5 due to both control loops

16 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Steering

Acceleration

Deceleration

Vehicle Speed Determination

Wheel Speeds

Vehicle Speed

Virtual Function Bus

<span id="page-15-0"></span>Observable Location of Event

ASA quickly enough to avoid collision.

sharing the same actuator path.

Steering Angle

Environment Detector (Yaw rate)

Environment

Steering Angle

Analysis and Design within the AUTOSAR

Brake Forces

Development Process AUTOSAR FO R22-11

Engine

Acceleration

Steering Actuator

Steering

Motion Brake Controller

<span id="page-16-1"></span>**Figure 1.5: Active steering project augmented by camera based obstacle avoidance**

The possible AUTOSAR software architecture representing the extended active steering example can be found in Figure [1.6.](#page-16-2) A more thorough discussion of the integration of AUTOSAR CP and AP ECUs can be found in Explanation of Adaptive Platform De-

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

This document describes how to implement timing analysis during the development of E/E systems. Similar to [\[1\]](#page-9-0), this does not include a complete process description but rather a set of practical methods to define timing requirements and how to ensure that

17 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

C C C A C C C C

Trajectory

**(AUTOSAR Adaptive Platform).**

Steering Angle

Yaw rate Detector

Collision avoidance trajectory planning

Trajectory

Yaw rate

Steering Angle

Virtual Function Bus

<span id="page-16-2"></span>Observable Location of Event

sign [\[3\]](#page-9-2).

Vehicle Speed Determination

4x Wheel Speeds

Vehicle Speed

<span id="page-16-0"></span>**1.5 Scope**

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

> Steering Actuator

> > Steering

Engine

Acceleration

<span id="page-17-2"></span>these requirements are met. As stated in [\[1\]](#page-9-0), the methodology is designed to cover the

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

18 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

needs of various AUTOSAR stakeholders:

support.

The following topics are addressed:

of appropriate tools.

use-cases.

and tier1.

Delimitation:

company confidential information.

ECU/software) with relevant use-cases.

of the AUTOSAR timing extensions [\[2\]](#page-9-1)

<span id="page-17-0"></span>**1.6 Acronyms and Abbreviations**

BSW Basic Software

ASA Active Steering Actuator

CAN Controller Area Network COM Communication module CPU Central Processing Unit DES Discrete Event Simulation

AUTOSAR AUTomotive Open System ARchitecture

<span id="page-17-1"></span>*Abbreviation Meaning*

Analysis and Design within the AUTOSAR

<span id="page-18-2"></span>E2E End to end

ID Identifier I/O Input/Output

NW Network

ECU Electrical Control Unit

LIN Local Interconnect Network

SPEM Software Process Engineering Meta-Model

**Table 1.1: Acronyms and Abbreviations**

two occurrences. Accuracy The accuracy is the closeness to the true value. For the

overestimation. Execution Time The execution time is the total time that the function needs

Frame A frame is a data package sent over a communication

Load Utilization The load is the total share of time that a resource is used.

19 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

frame).

Interrupt Load The load of the CPU for servicing interrupts.

Sporadic Frame A frame that is sent on an event triggered by the application

independent from a communication schedule. The eventtriggered sending is limited by a debounce time which specifies the shortest allowed temporal distance between

worst case of a timing property it describes the maximum

medium. This element describes the structure of data (OSI layer 2) sent on a channel. For example, a frame on CAN and FlexRay. A commonly used synonym is "message".

Smallest transmittable information unit on a resource (e.g.

Please note that within the context of this document the terms load and utilization are used synonymously. The term load as in the number of users waiting for a resource to become available, is not considered in this document.

to be assigned the resource in order to complete.

TIMEX AUTOSAR Timing Extensions [\[2\]](#page-9-1)

UML Unified Modeling Language WCET Worst case execution time WCRT Worst case response time VFB Virtual Functional Bus

PIL Processor-In-The-Loop PDU Protocol Data Unit RE Runnable Entities RTE Runtime Environment SW-C Software Component

TD Timing Description

<span id="page-18-1"></span>*Term Synonym Definition*

UC Use-Case

<span id="page-18-0"></span>**1.7 Glossary of Terms**

Event-triggered

Information Pack-

ages

Frame

Analysis and Design within the AUTOSAR

Logging collects information to understand the behavior of one or multiple programs running on a real system. In contrast to Tracing, the focus is on collecting information explicitly added by a software developer on source code

Based on the requested Log Level, logging may have an timing and/or load impact on the system, which has to be

event until it is processed. E.g. The time between the transmission request of a message until its reception or the time between activation of a function and its completion.

cupy time on a CPU or on a network resource. The order of execution is decided by scheduling algorithms. Schedulable entities are for example tasks, processes and frames.

alternatives. On the one hand, it may define a restriction for the timing behavior of the system (e.g. minimum (maximum) latency bound for a certain event sequence). In this case, a timing constraint is a requirement which the system must fulfill. On the other hand, a timing constraint may define a guarantee for the timing behavior of the system. In this case, the system developer guarantees that the system has a certain behavior with respect to timing (e.g. a timing event is guaranteed to occur periodically with a certain maximum variation). Compare AUTOSAR Timing Ex-

timing related work products (e.g. timing property, timing

one single place, typically tool-based. The model can be used to describe the timing behavior or it can be used to

evant aspect within the system (e.g. the execution time bounds for a RunnableEntity or the priority of a task). Thus, a property does not represent a constraint for the system, but a somehow gathered (e.g. measured, estimated or determined) or defined attribute of the system.

generate timing related configuration files.

ily correlated, informational data by software.

Examples: Error logging, Printf output, ara::log

five consecutive bits of the same polarity.

["Description of Timing Tasks"](#page-154-1)).

considered during further analysis.

frame(network) or task(ECU).

<span id="page-19-0"></span>Logging Logging is the activity of providing arbitrary, not necessar-

Period The time period between two activation events of the same

Response Time Latency Response time is the time between the occurrence of an

Schedulable Entity A schedulable entity is defining an execution that can oc-

Stuff Bit In CAN frames, a bit of opposite polarity is inserted after

System Parameter A quantity influencing the timing behavior of the system. Timing Task A number of steps to accomplish a specific goal (see [8](#page-112-0)

Timing Constraint A timing constraint may have two different interpretation

tension [\[2\]](#page-9-1) Timing Method Technique Defines an ordered number of steps to derive particular

Timing Property A timing property defines the state or value of a timing rel-

20 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

model) Timing Model A timing model collects all relevant timing information in

level.

Analysis and Design within the AUTOSAR

over a certain period of time by observing a real system. Tracing collects events of selected types over time and stores the information persistently in a so called "trace buffer". For proper timing measurement, the events may be stored together with a time stamp. Depending on the tracing method, the trace buffer may be on-board or offboard. Depending on the trace method, tracing may or may not have a timing impact on the system. If it has, the impact has to be considered when doing further analysis. The recording may be done by software solutions (e.g. code instrumentation), hardware assisted solutions (e.g. CPU instruction flow tracing, Ethernet sniffers) or a combination of them. The trace buffer may be analyzed and visualized offline, providing information about the in-

value a certain property can take during run-time. This is usually different from and may never be smaller than the maximum value observed in the actual system. Typically worst-case values are derived using static analyses based

<span id="page-20-2"></span>Tracing Tracing is the activity of recording run-time information

Use-case Scenario Typical problem, broken down into tasks

Work Product See SPEM [\[4\]](#page-9-3).

timing for all possible operating conditions.

world use-cases are included in the document.

• Timing analysis on the function level (chapter [4\)](#page-45-0)

AUTOSAR Adaptive Platform.

<span id="page-20-1"></span>**1.9 Use Cases**

<span id="page-20-0"></span>**1.8 Limitations**

Worst case The term "worst case" denotes an upper bound on any

**Table 1.2: Glossary of Terms**

One of the key features of the AUTOSAR Adaptive Platform is adaptability. Applications can be started and stopped on-the-fly. Existing applications updated or even new applications installed over-the-air. This results in the possibility of operation conditions changing rapidly and unpredictably. It is no longer possible to predict and analyze the

Currently the scope of this document is limited to analysis and design of a well-known system until its delivered. Future extensions will cover possibilities for timing analysis of systems with a high levels of uncertainty introduces by the adaptability of the

In order to show the proposed usage of timing analysis methodology a number of real-

The use-cases are divided into categories using the same structure as the chapters:

21 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

ternal behaviour of the system. Examples: ARTI, VFB Tracing, L&T

on models of the system.

Analysis and Design within the AUTOSAR

<span id="page-21-5"></span>• End-to-end timing analysis for distributed functions (interface between ECU and

**Section Use-case Page** [4.2](#page-50-0) [Overview of Function-level Use Cases](#page-50-0) [51](#page-50-0) [5.2](#page-60-2) [Overview of End-to-End Use Cases](#page-60-2) [61](#page-60-2) [6.2](#page-75-1) [Overview of Network Use-cases](#page-75-1) [76](#page-75-1) [7.3](#page-91-0) [Overview of ECU Use Cases](#page-91-0) [92](#page-91-0)

**Table 1.3: List of all use-cases in this document**

This section introduces roles that can benefit from knowledge about the methods pre-

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Ele-

*Description* Integrates the complete software on an ECU, which includes generating nec-

*Benefit* Receives information about how to define standardized timing requirements

**Table 1.4: ECU Integrator**

*Package* Not in the AUTOSAR methodology yet. A part of AUTOSAR System Engineer

*Benefit* Receives information about how to evaluate the timing quality of the E/E archi-

**Table 1.5: E/E Architect**

22 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

(related to the function) and how to verify them.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

*Brief Description* Defines (high level) timing requirements for the function. *Description* Defines (high level) timing requirements for the function.

essary code and completing the configuration of all software components and

tecture under timing requirements (resources and timing budgets, high level).

sented in this document and will be used in the Timing Analysis Methodology.

network level) (chapter [5\)](#page-60-0)

<span id="page-21-0"></span>**1.10 Methodology Roles**

<span id="page-21-3"></span>*Role* **ECU Integrator**

<span id="page-21-1"></span>*Role* **E/E Architect**

Role. *Brief Description* Defines E/E topology. *Description* Defines E/E topology.

<span id="page-21-2"></span>*Role* **Function Architect**

*Package* Not in the AUTOSAR methodology yet.

ments::Roles

*Brief Description* Integrates the complete software on an ECU.

basic software modules.

• Timing analysis on the network level (chapter [6\)](#page-74-0)

<span id="page-21-4"></span>• Timing analysis on the ECU level (chapter [7\)](#page-89-0)

Analysis and Design within the AUTOSAR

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

*Benefit* Learns how to consider timing and use time budgeting on SW-Cs when map-

**Table 1.9: Software Architect**

23 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

timing requirements down to the implementation

timing requirements down to the implementation

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

resp. content of the transferred data, makes partition. *Benefit* Receives information on how to define, refine and decompose timing require-

quirements into local timing requirements and function can be implemented,

ment related to the function, E2E etc. under condition of a correct implementation and test, can reason about the implications of integrating a subsystem

communication matrix on networks under timing and resource aspects (Use

(related to the function) and how to verify them.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

ment, Routing Matrix, content -> data

ment, Routing Matrix, content -> data

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

System Engineer Role. *Brief Description* Defines and decomposes timing requirements.

into a vehicle.

*Package* Not in the AUTOSAR methodology yet.

cases chapter 4).

*Package* Not in the AUTOSAR methodology yet.

ping runnables to tasks.

<span id="page-22-3"></span>*Role* **Software Component Developer**

<span id="page-22-1"></span>*Role* **Network Data Engineer**

<span id="page-22-2"></span>*Role* **Software Architect**

<span id="page-22-0"></span>*Role* **Function Engineer**

Analysis and Design within the AUTOSAR

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Ele-

*Description* Develops the SW-C internal behavior, which means the code executing the

*Benefit* Gets in contact what the requirements given for developing the SW-C inter-

**Table 1.10: Software Component Developer**

*Benefit* Receives information how to carry out timing analysis and verification on the system, Information about methods and properties.

**Table 1.11: Test Engineer**

*Description* Creates timing model, performs timing analysis, proves the timing results against the timing constraints, resp. tools, models. *Benefit* Receives information on how to model a system and how to carry out timing

**Table 1.12: Timing Engineer**

This section contains an overview of the document and the chapter contents. Figure [1.1](#page-12-1) on page [13](#page-12-1) illustrates the different aspects for timing analysis and indicates the chapters in which these will be addressed. In order to show relevance in real world systems, each aspect is described based on one or more typical use-cases, which are linked to [Methodology Roles](#page-21-0) in Chapter [1.10.](#page-21-0) These use-cases are split into smaller timing tasks. For each of these tasks the necessary timing properties and the corresponding timing methods are presented. These are used to validate the timing and

24 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

analysis and verification on the model (using different methods).

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

*Relation Type Related Element Mul. Note* Performs TBC 1 n.A.

<span id="page-23-0"></span>**1.11 Document Structure and Chapter Overview**

performance constraints typical for the corresponding use-case.

edge he can enhance the requirement set and consult other roles.

function of a SW-C. He respects the interfaces to other SW-Cs and knows about functional and timing requirements for the function he engineers.

nal behavior are used for. With this knowledge he can develop the code more verification-friendly and identify requirement conflicts. Using his system knowl-

ments::Roles

<span id="page-23-2"></span>*Role* **Test Engineer**

<span id="page-23-1"></span>*Role* **Timing Engineer**

*Brief Description* Developer of the software component code.

*Package* Not in the AUTOSAR methodology yet.

*Package* Not in the AUTOSAR methodology yet. *Brief Description* Performes timing analysis and verification.

*Brief Description* Performs measurements and timing related tests. *Description* Performs measurements and timing related tests.

Analysis and Design within the AUTOSAR

Chapter [1](#page-11-0) ["Introduction"](#page-11-0) contains the objective, motivation, scope of the document abbreviations and glossary of terms. Additionally, a list of the use-cases is contained in

Chapter [2](#page-26-1) ["Basic Concepts of Timing"](#page-26-1) gives a general overview of timing analyses and

Chapter [3](#page-34-0) ["Timing Requirements on Design Levels"](#page-34-0) contains a short introduction about the challenge of breaking down functional timing requirements from an abstract user's view to the implementation view of AUTOSAR timing extensions. The problem definition, different approaches and concepts for methodological solutions are introduced.

Chapter [4](#page-45-0) ["Timing on Functional Level"](#page-45-0) describes timing-related use-cases for system function analysis and design on functional level. Some use-cases are covering the high-level timing in an early stage of the development while others are dealing with the transition from the functional level to the implementation level. This chapter is intended

Chapter [5](#page-60-0) ["End-to-End Timing for Distributed Functions"](#page-60-0) introduces the techniques and methodology to reason about the end-to-end timing of distributed functions. They can consist of a locally executed function that uses data from distributed sources (e.g. sensor data) or the computation itself can be distributed. Typical constraints are latency, period and data age. This chapter is intended for [E/E Architects](#page-21-1), [Function Architects](#page-21-2)

Chapter [6](#page-74-0) ["Timing for Networks"](#page-74-0) contains use-cases for applying timing analysis at network level, covering scenarios such as extension of an existing network, design of a new network or redesign/reconfiguration of existing network architectures. This chapter

Chapter [7](#page-89-0) ["Timing for SW-Integration on ECU Level"](#page-89-0) contains use-cases for applying timing analysis at ECU level. The chapter covers several use-cases with different levels of abstraction covering the complete development workflow of an ECU ranging from creating a timing model of the entire ECU up to timing optimization. For every usecase the corresponding methods and timing properties are linked. This chapter is

Chapter [8](#page-112-0) ["Properties and Methods for Timing Analysis"](#page-112-0) covers the timing tasks, timing properties and the methods derived from the use-cases. Every single method is presented in detail including its classification, description, relation to use-cases, requirements, timing properties, inputs, boundary conditions and its implementation. Some of the methods deliver timing properties as output which can be evaluated by means of timing constraints to check the fulfillment of the timing requirement. Every single timing property is characterized by its classification, description, relation to use-cases, requirements, timing methods, format, (valid) range and implementation. The methods can be grouped in three main groups: simulation, analytical calculation and measurement; whereas the properties can be separated in two main groups: latency-like and bandwidth-like. An overview of the relation between the single methods and the sin-

25 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

is addressed mainly to [Network Data Engineers](#page-22-1) and [ECU Integrators](#page-21-3).

addressed mainly to [Software Architects](#page-22-2) and [ECU Integrators](#page-21-3).

section [1.9.](#page-20-1)

introduces the relevant elements and concepts.

for [E/E Architects](#page-21-1) and [Function Architects](#page-21-2).

and [Function Engineers](#page-22-0).

Analysis and Design within the AUTOSAR

gle timing properties respectively is given, but also the interaction between the two is

In chapter [9](#page-154-0) ["Artifacts for Timing Analysis"](#page-154-0) the artifacts (e.g. timing tasks, work products) from the use-cases are collected. Additionally common elements for a timing

26 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

model and timing-related work products are described.

outlined.

Analysis and Design within the AUTOSAR

<span id="page-26-1"></span>**2 Basic Concepts of Timing**

<span id="page-26-2"></span>**2.1.1 Timing Abstraction Levels**

transformation.

sponding to different levels of abstraction of platforms:

platform (AUTOSAR or non AUTOSAR platforms).

a non AUTOSAR concrete platform (e.g. GENIVI).

<span id="page-26-3"></span>**2.1.2 Chaining Decompositions and Transformations**

position. These are used in the following context and definitions.

<span id="page-26-0"></span>**2.1 Timing Requirements and Abstraction Levels**

timing requirements decomposition throughout these abstraction levels.

Timing properties described in the previous section have to be taken into account all along the specification and design process. In the specification phase, these timing properties are expressed as timing requirements on the system functions and decomposed during the system specification and design phases. In order to achieve this decomposition, it is better to follow some methodological principles. The following chapters of this document will present in more details these principles through the description of use cases. This section gives the definitions of the main timing abstraction levels considered in this document. It also gives some preliminary rules for applying

In this document, we will consider the following main timing abstraction levels corre-

phases. It consists in an abstract architecture of the system functions.

• **Functional Level** This abstraction level is out of AUTOSAR modeling scope but is of primary importance to capture timing requirements from the early specification

• **Abstract Platform Level** This abstraction level is in the AUTOSAR modeling scope. It consists in a description of an architecture of abstract components. These components are platform agnostic and can be mapped to any concrete

• **Concrete Platform Level** This abstraction level corresponds, in the scope of AUTOSAR, to Classic Platform or Adaptive Platform, and can also correspond to

Timing requirements decomposition has to be coherent between these levels of abstraction. A minimal set of guidelines shall be followed to ensure this coherence. Among these guidelines, it is important to distinguish concepts of decomposition and

In this document, we will consider two kinds of transitions: transformation and decom-

27 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

• **Decomposition** A decomposition consists in splitting a component or a timing requirement (more generally an artifact) at a given level of abstraction (either

Analysis and Design within the AUTOSAR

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

<span id="page-27-0"></span>**Figure 2.1: Timing Requirements Abstraction Levels and Decompositions**

28 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

AP

XC XC XC XC XC XC

PostProcessor

AA

A Atomic SWC

AA

C SWC Composition Adaptive Application

XC Abstract Component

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

Analysis and Design within the AUTOSAR

<span id="page-28-2"></span><span id="page-28-0"></span>**2.2 Basic Concepts of Real Time Architectures**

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

• The chosen *partitioning* (e.g. assigment (split/group) of entities to schedable

• The chosen *scheduling* (e.g. priority assignment of schedulable entities or shared

In order to assess these architectural choices with regard to timing requirements, timing analysis is necessary. Analysis methods and associated timing properties used for such an assessment can depend on the kind of real-time architecture under consideration (e.g. time-triggered or event-triggered architecture). Chapter [8](#page-112-0) details this aspect. Timing analysis can be introduced at the system level as a prediction instrument for the refinement of system functions toward their implementation [\[5\]](#page-9-4). Although timing analysis in early development phases requires to make assumptions about the resources of the implementation platform, it constitutes a sound guideline for the decomposition

From the application point of view the following two timing properties are particularly

29 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-28-1"></span>**2.2.1 Real Time Architecture Definition**

Analysis and Design within the AUTOSAR

First introduction of these terms is given below. A more detailed description and clas-

The execution time of a schedulable entity is the duration taken by the schedulable entity to complete its execution on a computing resource (e.g. ECU). When referring to execution time we mean the net execution time. It only includes the duration a schedulable entity is actually executed on the computing resource. Not included is the time where it may be suspended or preempted due to other schedulable entities sharing the same computing resource, the setup time required to prepare the computing resource

Similarly, the transmission time of a signal/message/frame on a communication resource (e.g. bus, network) is the duration taken by the signal/message/frame to transit from its source to its destination without any consideration of other signals/mes-

An execution/transmission time is a quantitative property that can be described with

• A *statistical qualifier* (worst, best, mean/average) representing the bounds of execution/transmission time. This bound could be the upper bound which corresponds to the worst-case execution/transmission time (WCET/WCTT), the lower bound corresponding to the best-case execution/transmission time (BCET/BCTT), or the average-case execution/transmission time (ACET/ACTT) which could be useful for performance analysis. Among these three qualifiers, the WCET is the most commonly used for timing properties verification/validation

• A *method* (estimation (e.g. simulation), measurement, calculation (static analysis)) denoting the way an execution/transmission time is obtained. The precision of an execution time is highly dependent on its source. For instance, input data used for measurements triggers specific branches of the function/program which impacts the measured execution time value. For that reason, measurements can only provide average execution time or a distribution of execution times. To obtain execution time upper bound, static analysis techniques are employed (abstract

• An *Accuracy* (see [Glossary of Terms\)](#page-18-1). The accuracy of the evaluated WCET/WCTT depends on many factors among which the level of details of the software (instruction level) as well as the level of details of the execution/communication resource (like cache mechanisms). This latter could provide elements of unpredictability like branch prediction mechanisms that could affect the WCET

30 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

on the start or when resuming the execution of a schedulable entity.

sages/frames transiting on the same communication resource.

<span id="page-29-1"></span>• *Execution and transmission times*;

sification of these notions is provided in Chapter [8.](#page-112-0)

<span id="page-29-0"></span>**2.2.2 Execution and Transmission Times**

• *Response times*.

the following characteristics:

of real-time systems.

interpretation, model checking ...).

Analysis and Design within the AUTOSAR

<span id="page-30-2"></span>analysis by making it more complex to achieve and too pessimistic. In order to avoid overdesigning execution platforms, and in order to allow accurate response time analysis (see the following subsection) WCET/WCTT analysis should pro-

Sometimes, a WCET/WCTT can be a requirement to satisfy, especially at the very low levels of abstraction once the ECUs, network and deployment are fixed. However, in the very upper levels of abstraction, timing requirements usually refer to end-to-end

The response time of a schedulable entity is the time duration taken by the schedulable entity to complete its execution. Unlike for execution time, the response time takes into account other schedulable entities that are sharing the same execution/ communication resource. Hence, the response time of a schedulable entity comprises its execution time and additional terms induced by the concurrent access to shared

An end-to-end response time is a response time in which several schedulable entities are involved. These schedulable entities form a chain. First schedulable entity of the chain is called the *source* schedulable entity and the last one is called the *sink* schedulable entity. The end-to-end response time is the elapsed time until the sink

Like an execution time, a response time is a quantitative property that can be described

• A *statistical qualifier* (worst, best and mean/average). The worst-case response time (WCRT) is the upper bound usually computed by timing analyses to assess timing requirements fulfillment. A more detailed definition of statistical qualifier is

• A *method* (estimation, measurement, calculation (static analysis)) denoting the way a response time is obtained. Methods for response time determination are

• An *Accuracy* (see [Glossary of Terms\)](#page-18-1). The accuracy of a WCRT is highly dependent on the accuracy of the Worst Case Executions Times of the executable

The AUTOSAR methodology is based on the AUTOSAR language and its timing extensions. AUTOSAR is the language for the software implementation levels but not applicable at the functional levels (analysis and design). Therefore, in order to ensure

31 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-30-1"></span>**2.3 Languages for Timing Requirements Specification**

vide safe but accurate WCETs/WCTTs.

<span id="page-30-0"></span>**2.2.3 Response Time**

response time bounds defined in the following subsection.

resources (blocking times, jitters...). See Chapter [8](#page-112-0) for more details.

schedulable entity of the chain terminates its execution.

with the following characteristics:

given in Chapter [8.](#page-112-0)

given in Chapter [8.](#page-112-0)

entities that are involved in the chain.

Analysis and Design within the AUTOSAR

a complete model-based approach for timing requirements decomposition, a complementary modeling language for functional levels has to be used. EAST-ADL2 [\[6\]](#page-9-5) and its timing extension TADL2 [\[7\]](#page-9-6) allow functional levels specification with precise timing models. Moreover, TADL2 and AUTOSAR Timing extensions are sharing the same base concepts which may facilitate the translation of timing requirements from the functional level to the AUTOSAR level (where timing requirements are expressed

Therefore, EAST-ADL / TADL is briefly presented as an example of modeling language for the support of the functional levels of a methodology for timing requirements de-

EAST-ADL is an Architecture Description Language (ADL) for automotive embedded systems, developed in several European research projects. It is designed to complement AUTOSAR with descriptions at higher level of abstractions. Aspects covered by EAST-ADL include vehicle features, functions, requirements, variability, software com-

TADL2 (Timing Augmented Description Language) language concepts can be used in specific steps of the GMP (Generic Methodology Pattern) methodology to describe timing information. TADL2 allows the specification of timing constraints that may express

TADL2 base concepts are quite equivalent to those of AUTOSAR TIMEX presented in

32 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

• Execution time (Worst-case, Best-case, Simulated, Measured)

with TIMEX).

composition.

<span id="page-31-0"></span>**2.3.1 EAST-ADL / TADL**

• End-to-end Latency

• Sampling Rates

• Response Time

• Repetition pattern

• Synchronization

the following section.

• Communication Delay

• Time Budget

• Slack

• ...

ponents, hardware components and communication.

the following timing properties/requirements:

Analysis and Design within the AUTOSAR

<span id="page-32-0"></span>**2.3.2 Basic concepts of AUTOSAR TIMEX**

partners.

ology as well.

is performed.

Timing Extensions.

According to [\[2\]](#page-9-1), the primary purpose of the timing extensions is to support constructing embedded real-time systems that satisfy given timing requirements and to perform

The AUTOSAR Timing Extensions provide a timing model as specification basis for a contract based development process, in which the development is carried out by different organizations in different locations and time frames. The constraints entered in the early phase of the project (when corresponding solutions are not developed yet) shall be seen as extra-functional requirements agreed upon by the development

This way the timing specification supports a top-down design methodology. However, due to the fact that a pure top-down design is not feasible in most of the cases (e.g. because of legacy code), the timing specification allows the bottom-up design method-

The resulting overall specification (AUTOSAR Model and Timing Extensions) shall enable the analysis of a system's timing behavior and the validation of the analysis results against timing constraints. Thus, timing properties required for the analysis must be contained in the timing augmented system model (such as the priority of a task, the activation behavior of an interrupt, the sender timing of a PDU and frame etc.). Such timing properties can be found all across AUTOSAR. For example the System Template provides means to configure and specify the timing behavior of the communication stack. Furthermore the execution time of executable entities can be specified. In addition, the overall specification must provide means to describe timing constraints. A timing constraint defines a restriction for the timing behavior of the system (e.g. bound-

Timing constraints are added to the system model using the AUTOSAR Timing Extensions. Constraints, together with the result of timing analysis, are considered during the validation of a system's timing behavior, when a nominal/actual value comparison

The AUTOSAR Timing Extensions provide some basic means to describe and specify timing information: timing descriptions, expressed by events and event chains, and timing constraints that are imposed on these events and event chains. Both means, timing descriptions and timing constraints, are organized in timing views for specific purposes. By and large, the Timing Extensions serve two different purposes. The first is to provide timing requirements that guide the construction of systems which eventually will satisfy those timing requirements. The second purpose is to provide sufficient timing information to analyze and validate the temporal behavior of a system.

The remainder of this section describes the main concepts defined in the AUTOSAR

33 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

timing analysis/validations of those systems once they have been built.

ing the maximum latency from sensor sampling to actuator access).

Analysis and Design within the AUTOSAR

The following part decribes the different TIMEX Work Products to provide a general overview on them. Further, much more detailed descriptions are given in [\[2\]](#page-9-1) Chapter 2

**Events**. The notion of Event is used to describe that specific observable events occur in a system and also at which locations in this system the occurrences are observed. These are related to predefined Event types and are used to specify different actions (eg. Read/Write data to ports, Send/Receive data via network, Start/Terminate exe-

**Event Chains** specify a causal relationship between two Events. For example Event B

**Timing Constraints imposed on Events.** Event Triggering Constraint imposes a constraint on the occurrences of an Event in a temporal space (periodic, sporadic, specific

**Timing Constraints imposed on Event Chains.** Event triggering constraints are used to specify a reaction or age, e.g the maximum distance of two following events. Latency and synchronization timing constraints specify that a stimuli or response event must occur within a given time interval (tolerance) to be said to occur simultaneous and

**Additional Timing Constraints.** AUTOSAR Timing Extensions provide Timing Constraints which are imposed on Executable Entities, namely the Execution Order Con-

34 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

**2.3.2.1 TIMEX Work Products**

(Timing Extensions Overview)

synchronous respectively.

straint and Execution Time Constraint.

occurs if and only if Event A occurred before.

cutables ...).

pattern).

Analysis and Design within the AUTOSAR

<span id="page-34-2"></span><span id="page-34-0"></span>**3 Timing Requirements on Design Levels**

<span id="page-34-1"></span>**3.1 Timing Requirements Decomposition Problem**

the decomposition of timing requirements.

system integration can be read in bottom up order.

level.

The decomposition of timing requirements is a primary concern for the design and analysis of a real-time system. At the beginning of the system design process, timing requirements are expressed at the level of the customer functionality identified in the specification. The development of the customer functionality requires its decomposition into small and manageable components. This decomposition activity called architecting implies also a decomposition of timing requirements attached to the decomposed functionality. This chapter gives an overview of the proposed approach for

Mastering timing requirements is one key success factor for the development and integration of state of the art automotive E/E-systems. Timing requirements should be monitored continuously during the complex development process of a vehicle, and further shall be reused and communicated for the re-use of functions or components to other vehicle projects: timing requirements have to be described systematically and carefully. The required level of detail can vary from timing constraints for high level customer related features at the vehicle level, over timing requirements for the control of a power amplifier for a particular actuator, to ECU-internal timing for data synchronicity of software functions on a multi-core microcontroller at the operational

As illustrated in Figure [3.1,](#page-35-0) the development process follows the well-known Vmodel, which describes a systematic and staggered top-down approach from system specifications to system integration. On the left branch process steps of specification are described, implementing decomposition from an entire E/E-system to single components. The base of the V describes implementation and associated test procedures. Following the right branch of the V testing and integration procedures up to vehicle

35 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Analysis and Design within the AUTOSAR

<span id="page-35-0"></span>**Figure 3.1: Application of timing analysis in a development process according to the**

According to these basic steps of an automotive OEM development process, requirements shall be traceable in any process step. This means that timing requirements shall be identifiable and traceable from a requirements specification via a supplier's performance specification to a test and integration documentation (protocols). As far as E/E-processes are concerned this means that timing requirements shall resist the process transformation between two companies like OEM an tier1-supplier and further down to tier2 and 3 suppliers. This can only be achieved by using a standardized system of description and methodology, referencing the model artifacts that are

The AUTOSAR Timing Extensions (TIMEX) [\[2\]](#page-9-1) based on the AUTOSAR System Template, represents the standardized format for exchange of a system description within an AUTOSAR compliant software development process. In addition TIMEX is an optional component which does not imply changes in the AUTOSAR System Template. The concept of the observable event, which occurs or can be observed in a referenced modeling artifact e.g. a RTE-port, allows specifying observation points and sequences of events in causal order (event chains) with additional timing constraints on them. The TIMEX concept is assumed to meet all use-cases of describing temporal

Unfortunately the OEM development process does not start with AUTOSAR. AUTOSAR only represents an implementation view for some software components, but not a view on higher level functional concepts that can comprise non software

36 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

generally exchanged between development partners.

behavior in an AUTOSAR system by means of timing requirements.

**V-model**

<span id="page-35-1"></span>Analysis and Design within the AUTOSAR

<span id="page-36-1"></span>functions. Currently requirements are described in natural language at the very beginning of the process. These requirements have to be "formalized" in a non-natural language in order to assess them and allow their decomposition. The assessment of timing requirements should be done as early as possible in the development process. To enable this at system/functional level, a system/functional modeling language is needed. This language must provide concepts for functions design modeling and must also provide a formal way to capture and decompose timing requirements during the

Several approaches based on Architecture Description Languages (ADLs) could be used to fill the gap between requirements specification in natural language and the implementation phase modeled in AUTOSAR. We can cite UML-based [\[8\]](#page-9-7) Architecture Description Languages: SysML [\[9\]](#page-9-8) (UML specialization for System Modeling) and MARTE [\[10\]](#page-9-9) (UML specialization for Modeling and Analysis of Real-Time end Embedded systems). Other approaches that are more domain specific like AADL [\[11\]](#page-9-10) for aerospace or EAST-ADL [\[6\]](#page-9-5) for automotive also exist. The choice of the appropriate system/functional level modeling language depends on the internal OEMs' processes. However, there are some general timing related criteria that are important to consider:

• The ease of mapping the decomposed timing requirements to AUTOSAR TIMEX model artifacts that constitutes today the exchange format between the OEM and

In the following section an approach based on all these ideas and concepts is drawn which shall give orientation to implement a hierarchical timing requirements process in the own organization and also, in the end, enables the exchange of AUTOSAR TIMEX

During the early design phase of an automotive development process the architecture discussion is about high level customer related functions. These functions can be detailed in functional "cause and effect" or "activity" chains, which from a temporal view can be budgeted - justified by customer's experience. The functional quality and thus technical effort dedicated to the customer's experience is a business decision of

In the AFS example this is the reaction time from the detection by the yaw rate sensor to the motor control of the steering system. This avoids instable behavior

An other example is a powertrain or chassis control function which can cause incon-

37 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

• A support for hierarchical timing requirements process;

functional design.

its suppliers.

compliant model artifacts.

a company.

during driving in curves.

<span id="page-36-0"></span>**3.2 Hierarchical Timing Description**

veniences like bucking during shifting or braking.

Analysis and Design within the AUTOSAR

From methodological and technical view timing analysis is a tool to assure the desired temporal behavior during the mapping of a functional network to a component network

<span id="page-37-0"></span>**Figure 3.2: Mapping of a function network to a component network**

Once the major timing budgets for customer related functions are defined and a distri-

view of a networking architecture can be made. This allows a first assessment of the feasibility of the function distribution in terms of performance and timing. This process can iteratively be refined during further process steps to obtain more precise analysis

For further understanding, it can be assumed that each function in Figure [3.3](#page-38-1) is contained in the compositional scope of an AUTOSAR SW-C, where it is represented as an AUTOSAR runnable entity, shortly often named "Runnable". Other mapping strategies can also be considered. Regardless of the chosen strategy, the mapping is usually constrained by the functional design choices made at the functional level for timing requirements assessment. For instance, a feasibility test based on the computation of the load (utilization) of each hardware resource (ECUs, buses), is based on a given allocation of functions on hardware resources. This allocation has to be taken into account for the mapping of functions to AUTOSAR SW-Cs in order to avoid the mapping of two functions that are allocated on distinct ECUs on the same

In an AUTOSAR development process a software component (SW-C) is defined with a scope local to the hardware component it is mapped on. It contains a functional contribution to the vehicle function

38 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

bution of functional parts to hardware components is done [1](#page-37-1)

as depicted on Figure [3.2.](#page-37-0)

results.

AUTOSAR SW-C.

with a system wide scope.

<span id="page-37-1"></span>1

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

, a more detailed temporal

<span id="page-38-1"></span>**Figure 3.3: Iterative and hierarchical top down budgeting of timing requirements corre-**

Moreover, in many cases timing demands of physical processes, e.g. the start-up and transient oscillation behavior of electrical actuators, consume more than a few microseconds and thus have to be considered carefully. In a first step the overall timing budget can be split in component-internal and networking parts. As soon as the entire network communication and the type of network are known, the WCRT-analysis of a network can quantify the worst case timing demand for network communication. As shown in the picture above, this divides the overall timing budget in networking budgets and timing budgets for allocation in components (usually ECUs).

This can be enough for an OEM if the development and integration of the component is entirely done by a supplier. In practice a more detailed view considering the timing behavior of a basic software stack and the functions itself is required. Likewise functional relations are more complex, which induces a more complex analysis. During further analysis steps the end to end timing path or chain of functions can be refined following the concepts of Figure [3.3.](#page-38-1) In the following section we introduce

methodologies that provide support for the general process described.

<span id="page-38-0"></span>**3.3 Methodologies for Timing Requirements Decomposition**

As previously stated, the AUTOSAR methodology covers the implementation phase of the process of E/E systems development. However, timing requirements are introduced at the very beginning of the development cycle in the form of textual

39 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

**sponding to response times**

Analysis and Design within the AUTOSAR

descriptions by OEMs. An extension of the AUTOSAR methodology is then needed to cover the system/functional architecture design phases where the first functional decompositions and timing requirements decomposition must occur. In fact, one of the most challenging activities in the development of systems is determining a system's dimensioning in early phases of the development - and the most difficult one is the phase before transitioning from the functional domain to the hard and software domain.

Primarily, two questions must be answered. Firstly, how much bandwidth shall the networks provide in order to ensure proper and timely transmission of data between electronic control units; and secondly, how much processing performance is required on an electronic control unit to process the received data and to execute the corresponding functions. As a matter of fact, these questions can only be completely answered when the system is implemented, including a mapping of signals to network frames and first implementations of functions that are executed on the electronic control units. The reason for this is that one needs to know how many bits per second

An important aspect that impacts the decisions taken during the task of specifying system dimensions is timing. Especially, information about data transmission periods, execution rates of functions, as well as tolerated latencies and required response times provide a framework for performing a first approximation of network and ECU dimensions. This framework allows to continuously refine the system dimensioning during system development when more details about the system's implementation are becoming available. The basic idea is to abstract from operational parameters obtained during the implementation phase, like for example measured or simulated execution times of functions, and use them on higher levels of abstraction respectively earlier development phases. And, for new functions as a workaround for missing execution time, an activity called Time Budgeting allows the specification of

The remainder of this section defines the levels that will be considered for timing requirements decomposition. Then, some generic methodological guidelines will

Prior to the AUTOSAR software architecture levels, we can consider two functional architecture modeling levels defined in [\[6\]](#page-9-5) that are of interest for timing requirements:

• The *Functional Analysis level* which is centered on a logical representation of the system's functional units to be developed. Typically based on the inputs of automatic control engineering, system design at this level refines the vehicle level sys-

40 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

be given for conducting timing requirements refinement between these levels.

<span id="page-39-0"></span>**3.3.1 Functional and Software Architectures Modeling Levels**

have to be transmitted and how many instructions shall be executed.

so called time budgets to functions.

Analysis and Design within the AUTOSAR

<span id="page-40-0"></span>tem feature specification by identifying the individual functional units necessary for system boundary (e.g., sensing and actuating functions for the interaction with electromechanical subsystems) and internal computation (e.g. feedback control functions for regulating the dynamics of these subsystems). The design focuses on the abstract functional logic, while abstracting any SW/HW based implementation details. Through an analysis level system model, such abstract functional units are defined and linked to the corresponding specifications of requirements (which are either satisfied or emergent) as well as the corresponding verification

• The *Function Design level* provides a logical representation of the system functional units that are now structured for their realizations through computer hardware and software. It refines the analysis level model by capturing the bindings of system functions to I/O devices, basic software, operating systems, communication systems, memories and processing units, and other hardware devices. Again, through a design level system model, the system functions, together with the expected software and hardware resources for their realizations, are defined and linked to the corresponding specifications of requirements (which are either satisfied or emergent) as well as the corresponding verification and validation cases. Moreover, the creation of an explicit design level system model promotes efficient and reusable architectures, i.e. sets of (structured) HW/SW components and their interfaces, hardware architecture, for different functions. The architecture must satisfy the constraints of a particular development project in automotive

The AUTOSAR methodology (see [\[1\]](#page-9-0) for a general introduction) provides several well defined process steps, and furthermore artifacts that are provided or needed by these steps. Figure [3.4](#page-42-0) provides a simplified overview of the AUTOSAR methodology, using the Software & Systems Process Engineering Metamodel notation (SPEM) [\[4\]](#page-9-3), focusing on the process phases which are of interest for the use of the timing extensions. These represented steps and artifacts are grouped by boundaries in the five following

• *VfbTiming* deals with timing information related to the interaction of SwCompo-

• *SwcTiming* deals with timing information related to the SwcInternalBehavior

• *SystemTiming* deals with timing information related to a System, utilizing infor-

• *BswModuleTiming* deals with timing information related to the BswInternal-

• *EcuTiming* deals with timing information related to the EcucValueCollection,

41 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

mation about topology, software deployment, and signal mapping.

particularly with the EcucModuleConfigurationValues.

Behavior of a single BswModuleDescription.

and validation cases.

series production.

nentTypes at VFB level.

of AtomicSwComponentTypes.

views:

Analysis and Design within the AUTOSAR

Further details of these timing views are given in [\[2\]](#page-9-1). For each of these views a special focus of timing specification can be applied, depending on the availability of necessary information, the role a certain artifact is playing and the development phase, which is

42 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

associated with the view.

Analysis and Design within the AUTOSAR

<span id="page-42-0"></span>**Figure 3.4: SPEM Process model from AUTOSAR Methodology for system design pro-**

43 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

**cess**

Analysis and Design within the AUTOSAR

<span id="page-43-0"></span>**3.3.2 Guidelines for Timing Requirements Decomposition**

timing constraint attached to events or event chains.

merged in the following short description:

creation or revision of a solution.

found.

next level.

requirements decomposition.

comparison is performed.

<span id="page-43-1"></span>**3.4 Conclusions**

tions have to be fulfilled:

The Generic Methodology Pattern (GMP) developed in the TIMMO-2-USE project [\[12\]](#page-9-11) is an example of a process that defines generic steps for timing requirements refinement. Theoretically, those generic steps are applicable at every level defined in the previous section (including the AUTOSAR levels). Basically, at each abstraction level, GMP takes as input timing requirements and after a sequence of steps gives as output refined timing requirements. GMP defines six main steps. Some of them have been

• *Step1 - Create Solution*: describes the definition of the architecture without any timing information. This step can consist in a refinement of an already existing architecture coming from the upper level. Timing requirements shall guide the

• *Step2 - Attach Timing Requirements to Solution*: describes the formulation of timing requirements in terms of the current architecture. This can imply a transformation of timing requirements coming from the previous level, in order to be compliant with the timing model of the current level of abstraction. For instance in the AUTOSAR SwcTiming view a timing requirement can be modeled with a

• *Step 3 - Create, Analyze and Verify Timing Model*: describes the definition of a formalized model for the calculation of specific timing properties of the current architecture. In this step relevant timing analysis methods can be applied to verify timing requirements against calculated timing properties (e.g. maximal load for a bus). If timing requirements are not verified by timing properties resulting from the analysis, the previous steps shall be iterated until a satisfactory solution is

• *Step 4 - Specify and Validate Timing Requirements*: describes the identification of mandatory timing properties and their promotion to timing requirements for the

Chapter [8](#page-112-0) contains timing properties and methods of interest for each use-cases described in chapter [4,](#page-45-0) chapter [5,](#page-60-0) chapter [6](#page-74-0) and chapter [7](#page-89-0) to ensure correct timing

Timing constraints are added to the system model using the AUTOSAR Timing Extensions. Constraints, together with the result of timing analysis, are considered during the validation of a system's timing behavior, when a nominal/actual value

To apply timing requirements decomposition in a comprehensive way several condi-

44 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Analysis and Design within the AUTOSAR

• All basic terms shall be unified. This means a term like WCRT has the same

• The structure of describing timing aspects shall be unified. For this need AUTOSAR TIMEX delivers an appropriate approach for the implementation driven perspective of AUTOSAR. It does not apply to higher levels of abstraction, because as soon as no AUTOSAR concepts like Software Components and

• The methodological approach for introducing timing analysis in a timing aware development process shall not be reduced to the definition of TIMEX artifacts referring to AUTOSAR system template artifacts. Additionally information of higher abstraction levels in earlier design phases shall be transferred to AUTOSAR modeling without loosing exactness. This requires reference points valid within all

• The methodology shall meet the needs of large scale organizations. This means the methodology shall be applicable tailor-made to the processes ruling a partic-

The elements presented in this chapter allow a formal timing requirement decomposi-

45 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

tion described in the top level active steering example introduced in Chapter [1.](#page-11-0)

meaning and comprehensive understanding all over the industry.

Runnable exist, there is no meaning.

phases and levels of abstraction.

ular large scale organization.

Analysis and Design within the AUTOSAR

<span id="page-45-0"></span>**4 Timing on Functional Level**

Functional timing is specified at the Functional Level as defined in section [2.1.1.](#page-26-2) It consists in specifying timing requirements on an abstract architecture of the system

• **Functional Architecture Model Elements** are modeling concepts to capture the

• **Functional Timing Model Elements** are modeling concepts to capture timing requirements on observable elements of the functional architecture. In order to be consistent with AUTOSAR timing extensions, these timing model elements

<span id="page-45-3"></span>**Figure 4.1: Functional Architecture Models and Functional Timing Models**

The following sections presents key model elements for the Functional Architecture

To capture the functional architecture, some generic model elements are needed. To support the definition of the Functional Architecture Model, Figure [4.2](#page-46-0) gives an informal

46 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

functions. As illustrated on figure [4.1,](#page-45-3) two kinds of model elements are needed:

vehicle functions, their inputs, their outputs and their connections.

make references to the functional architecture model elements.

<span id="page-45-1"></span>**4.1 Introduction**

and the Functional Timing.

<span id="page-45-2"></span>**4.1.1 Functional Architecture Model Elements**

metamodel of these model elements and their relationships.

Analysis and Design within the AUTOSAR

<span id="page-46-0"></span>**Figure 4.2: Generic Functional Architecture Concepts**

• A **Feature** can be decomposed into **FunctionComponentType**s. A Function-ComponentType can be shared between different Features. In other words, a FunctionComponentType can contribute to the realization of different Features of

• A **FunctionComponentType** is equivalent to a *ComponentType* in Autosar. It defines a function type that can be decomposed into **subfunctioncomponents**. Like in Autosar, this decomposition is achieved in two steps: (1) a FunctionComponentType of the subfunction is created, and (2) a **FunctionComponentPrototype** corresponding to the role played by the subfunction is created in the composite FunctionComponentType. A **FunctionComponentType** can have input,

• A **FunctionComponentPrototype** is equivalent to a *ComponentPrototype* in Autosar. It defines a usage of a **FunctionComponentType** (its type) in the context of a **FunctionalArchitecture**. A **FunctionComponentPrototype** owns ports typed by its typing **FunctionDefinition** ports. Ports of a **FunctionComponent-**

• A **FunctionConnector** is a connection link connecting **FunctionComponent-**

• A **FunctionalArchitecture** is recursively composed of **FunctionComponent-**

47 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

• A **Vehicle** provides a set of high-level functionalities called **Feature**.

output or inout connection points called **PortType**s.

**Prototype**s or **FunctionComponentPrototypes**' ports.

**Prototype** are called **PortPrototype**.

**Prototype**s and their connections.

a Vehicle.

Analysis and Design within the AUTOSAR

<span id="page-47-0"></span>**4.1.2 Functional Timing Model Elements**

time of a chain of function components.

those used in the Functional Architecture specification:

constraints can be:

frequency.

communication time.

reciprocal of a period.

• FunctionComponentPrototype

<span id="page-47-1"></span>**4.1.3 From Functional Level to Autosar**

stract, classic and adaptive platforms.

• FunctionConnector

• PortPrototype

TIMEX.

TIMEX.

A timing model at the functional level consists in specifying timing constraints and budgets by referencing some of the previously defined functional model elements. Timing

• A **Function execution time budget** is a timing budget for gross execution time.

• A **Function response time budget** is a timing budget for gross response time.

• A **Function connector communication time budget** is a timing budget for gross

• An **End-to-end time budget** is a timing budget for an end-to-end gross response

• A **Period** is the time duration of one repeating event. It is the reciprocal of the

• A **Frequency** is a the number of occurrences of an event per unit of time. It is the

• An **Inter arrival time** is the duration between two occurrences of an event.

Functional model elements that can be referenced for timing constraints definitions are

This section presents transitions from Timed Functional Architectures to Autosar ab-

• The transition from the timed functional architecture to the Autosar abstract platform is done through a one-to-one transformation from FunctionComponentPrototypes to Autosar Abstract Components. Timing constraints are mapped using

• The transition from the timed functional architecture to the Autosar classic platform is done through a one-to-one transformation from FunctionComponentPrototypes to Autosar Software Components. Timing constraints are mapped using

• The transition from the timed functional architecture to the Autosar classic platform is done through a one-to-one transformation from FunctionComponentPro-

48 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Analysis and Design within the AUTOSAR

totypes to Autosar Adaptive Applications. Timing constraints are mapped using

Table [4.1](#page-48-1) presents the mapping of functional timing concepts presented in sections [4.1.1](#page-45-2) and [4.1.2](#page-47-0) to some existing modeling languages that can be used for func-

<span id="page-48-1"></span>*Functional Timing Concept EAST-ADL2 / TADL2 Concept UML / SysML / MARTE Concept*

tionModeling ::AnalysisFunctionType or EAST-ADL:: Structure:: FunctionModeling::

tionModeling:: FunctionFlow-Port or EAST-ADL:: Structure:: FunctionModeling:: Function-

tionModeling:: AnalysisFunctionPrototype or EAST-ADL:: Structure:: FunctionModeling:: DesignFunctionPrototype

Port or FunctionClientServer-

tionModeling:: FunctionConnec-

EAST-ADL:: Timing:: TimingConstraints:: ExecutionTime-

EAST-ADL:: Timing:: Timing-Constraints:: ExecutionTime-Constraint on an EAST-ADL:: Timing:: EventChain corresponding to the reception of inputs and production of outputs

No specific constraint for communication time budget. The execution time constraint can be

49 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Modeling:: SystemModel

tureModeling:: Feature

DesignFunctionType

ClientServerPort

TIMEX.

tional modeling.

<span id="page-48-0"></span>**4.1.4 Functional Modeling Languages**

**Feature** EAST-ADL:: Structure:: Fea-

**FunctionComponentType** EAST-ADL ::Structure:: Func-

**PortType** EAST-ADL:: Structure:: Func-

**FunctionComponentPrototype** EAST-ADL:: Structure:: Func-

**PortPrototype** instanceRefs of FunctionFlow-

**FunctionConnector** EAST-ADL:: Structure:: Func-

**FunctionalArchitecture** EAST-ADL:: Structure:: System-

**Function execution time bud-**

**Function response time bud-**

**Function connector commu-**

**nication time budget**

**get**

**get**

Port

tor

Constraint

of the function.

used as a workaround.

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

UML:: Class or SysML:: Block, or a specific Feature stereotype.

Class, Block, or a specific Func-

UML:: Port or SysML:: FullPort

UML:: Property or SysML:: Part

UML:: Port or SysML:: FullPort

UML:: Class or SysML:: Block or specific FunctionalArchitec-

MARTE:: Time:: TimedConstraint with interpretation = Du-

MARTE:: Time:: TimedConstraint between MARTE:: Time:: TimedInstantObservations corresponding to the reception of inputs and production of outputs

MARTE:: Time:: TimedConstraint with interpretation = Duration between MARTE:: Time:: TimedInstantObservations corresponding to the start and the

end of a communication.

UML:: Connector

ture stereotype.

of the function.

ration

tionType stereotype.

**End-to-end time budget** EAST-ADL:: Timing:: Timing-

**Period** EAST-ADL:: Timing:: Timing-

**Frequency** EAST-ADL:: Timing:: Timing-

**Inter arrival time** EAST-ADL:: Timing:: Tim-

that have more communication with each other,

This early design exploration requires to have at the functional level:

nodes as well as FunctionConnectors to networks.

<span id="page-49-0"></span>**4.1.5 Design at the Functional Level**

because of safety constraints,

cution nodes and networks,

can for example include:

budgets),

tions),

Constraint

flow.

Constraints:: ExecutionTime-Constraint on an EAST-ADL:: Timing:: EventChain corresponding to the end-to-end

Constraints:: PeriodicConstraint

Constraints:: PeriodicConstraint

ingConstraints:: Sporadic-

**Table 4.1: Functional Modeling Languages**

The functional level can be used to take some early design decisions. These decisions

• separation of functions (allocate functions on different hardware components)

• optimization of timing or performance of the overall system by grouping functions

• exploring the best hardware architectures to support the functional architecture.

• modeling elements abstracting hardware platforms alternatives in terms of exe-

• modeling elements to capture allocation alternatives of FunctionComponents to

• a more precise timing budgets estimation for functions and communication (because these elements are hardware dependent, so considering allocation of functions to hardware nodes let the designer specify more precisely functions timing

• some early timing validation at the functional level is possible (at least to discard unfeasible designs due to allocation scenarios leading to overloaded configura-

50 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Moreover this early design activities at the functional level can be used to have:

Analysis and Design within the AUTOSAR

SaEndToEndFlow

Periodic

Periodic

Sporadic

Development Process AUTOSAR FO R22-11

MARTE:: Time:: TimedConstraint between MARTE:: Time:: TimedInstantObservations corresponding to the end-to-end flow or use MARTE:: SAM::

MARTE\_Library:: Basic-NFP\_Types:: ArrivalPattern::

MARTE\_Library:: Basic-NFP\_Types:: ArrivalPattern::

MARTE\_Library:: Basic-NFP\_Types:: ArrivalPattern::

Functional Analysis Level

> Function Design Level

• comparison of different functions to hardware allocation scenarios to guide the

These early design decisions are further refined on the lower Autosar implementation

This chapter describes timing-related use cases for system function analysis and design on functional level. Some use cases are covering the high-level timing in an early stage of the development while others are dealing with the transition from the

The design of a functionality requires its decomposition into function blocks. This decomposition must include an activity of decomposition of its timing requirements

Timing and load requirements are further split up when the function blocks are assigned to actual hardware and the communication technology is chosen. Finally the requirements have to be considered when runnables/triggers are designed on the

<span id="page-50-1"></span>**Figure 4.3: Decomposition of functions**

The main goal during modeling and decomposition of functions from a timing perspective is to define the timing requirements on a functional analysis level and to refine and

The following use cases partly refer to the active steering example from chapter [1.4,](#page-13-0) see also figure [1.2](#page-14-0) for an example overview and figure [1.3](#page-15-0) for the Software

51 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

ending with an assignment of coherent timing requirements to function blocks.

implementation level and verified when the hardware specification is known.

designer choice.

<span id="page-50-0"></span>**4.2 Overview of Function-level Use Cases**

**Functionality 1 Functionality 2**

**f1 f2 f3 f4 f5**

**f1 F2\_1 F2\_2 F3\_1 F3\_2 f4 f5**

**ECU 1 ECU 2**

meet the requirements on the design and implementation levels.

functional level to the implementation level.

levels.

Analysis and Design within the AUTOSAR

Relation to other chapters Chapter [3](#page-34-0) describes the decomposition of Timing Requirements in more detail. Chapter [5,](#page-60-0) [6](#page-74-0) and [7](#page-89-0) contain use cases for E2E, Network and ECU use cases. Chapter [8](#page-112-0) contains timing properties and methods of interest for

• Functional Analysis Level and Function Design Level, see section [3.3.1](#page-39-0)

[4.3](#page-52-0) [Function-level use case "Identify timing requirements for a new feature](#page-52-0)

[4.4](#page-54-0) [Function-level use case "Partition a feature \(vehicle function\) into a](#page-54-0)

[4.6](#page-57-0) [Function-level use case "From function-level events to observable](#page-57-0)

[4.5](#page-55-1) [Function-level use case "Map a Functional Architecture to a hardware](#page-55-1)

**Section Use case Page**

**Table 4.2: List of Function-level specific use cases**

52 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Links to explanations of the used timing expressions

[\(vehicle function\)"](#page-52-0)

[Functional Architecture"](#page-54-0)

[components network"](#page-55-1)

[events"](#page-57-0)

Architecture.

all use cases.

<span id="page-51-0"></span>List of use cases:

• Load, see section [8.4](#page-125-0)

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

[53](#page-52-0)

[55](#page-54-0)

[56](#page-55-1)

[58](#page-57-0)

**Identify timing requirements for a new function**

**:Function Architect**

This diagramshow the function level uses-cases

**:E/E Architect**

**Map a Functional Architecture to a hardware components network**

**Partition a feature (vehicle function) into a Functional Architecture**

> **From function-level events to observable events**

<span id="page-52-1"></span>**Figure 4.4: Use case Diagram: Function-level**

<span id="page-52-0"></span>**4.3 Function-level use case "Identify timing requirements for a**

In the following use case, a new feature, which is a vehicle function, is introduced to an

53 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

**new feature (vehicle function)"**

<span id="page-52-2"></span>existing functional architecture.

**:Function Engineer :Software Architect**

Function level

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

**:Timing Engineer**

is to identify timing requirements of the new feature (vehicle function). The purpose of timing requirements is to be able to verify that the timing of the

For this the feature (vehicle function) is investigated thoroughly to identify timing critical event chains and establish constraints/bounds on acceptable tim-

Timing requirements could be for example the maximum tolerable delay from changes in the sensor values to changed stimulus to actors. In example [1.4](#page-13-0) the feature (vehicle function) "'active steering"' would come with a timing constraint that "'the maximum delay between changes in the yaw rate sensor until

Ideally these timing constraints are formulated in a formal fashion (like in [Definition and Classification of Timing Properties\)](#page-125-0), they should refer to observable events as precisely as possible, and they should be independent of any actual implementation (i.e. do not refer to specific runnables or frames).

able timing, ideally through experiments or meaningful modeling or functional

electric motor stimulus is changed must be below 30ms"'

Precondition: The vehicle function is sufficiently specified to allow reasoning about accept-

Failed End Condition: Some timing requirements could not be established, therefore not being testable later, opening the risk of integration problems.

**Table 4.3: Characteristic Information of "Identify timing requirements for a new feature**

A systematic approach for this use case is depicted in figure [4.5.](#page-54-1) The following steps

1. The [Function Architect](#page-21-2) verifies the description of the new feature to ensure that all relevant details of the feature are described and that there are no open questions.

2. The [Function Architect](#page-21-2) performs preliminary analysis of the feature and its impact on the system. He then investigates the feature with regards to user experience, technical limitations and safety goals or regulations. Based on the results of the investigation the [Function Architect](#page-21-2) formulates timing requirements in the form of

3. The [Timing Engineer](#page-23-1) verifies the timing requirements of the new feature, within the context of the timing description of the complete functional architecture. This shall ensure that timing requirements are feasible when the feature is integrated in the functional architecture and that they will not conflict with other timing re-

54 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Success End Condition: All timing requirements related to this vehicle function are known.

Goal In Context: Identify timing requirements related to a new feature (vehicle function). Brief Description: A new feature (vehicle function) is introduced. The objective of this use case

feature fulfills its functional needs.

Scope: Functional Architecture - Functional Analysis Level

ing.

Frequency: During function development

**(vehicle function)" use case**

timing constraints.

<span id="page-53-0"></span>**4.3.1 Main Scenario**

typically apply:

simulation.

Actor(s): [Timing Engineer,](#page-23-1) ["Function Architect"](#page-21-2)

quirements of the functional architecture.

Analysis and Design within the AUTOSAR

Analysis and Design within the AUTOSAR

Report

<span id="page-54-1"></span>**Figure 4.5: SPEM process model for Function-level use case "Identify timing require-**

<span id="page-54-0"></span>**4.4 Function-level use case "Partition a feature (vehicle function)**

In the following use case the feature (vehicle function) is refined and represented as a Functional Architecture which is a set of function blocks and their interfaces. The Functional Architecture represents all parts of the feature (vehicle function) that need to be executed on the vehicle's E/E-platform. Timing requirements associated with the feature need to be decomposed as well and associated to the parts of the Functional

<span id="page-54-2"></span>Goal In Context: Refine a feature (vehicle function) into a Functional Architecture with timing

Brief Description: A feature (vehicle function) is usually a rather high-level specification of the

steps, a more formal specification is required.

function blocks and interfaces wherever possible.

Precondition: The feature (vehicle function) and its timing requirements are fully described.

Success End Condition: Feature is successfully decomposed in function blocks. Interfaces between

This is called the Functional Architecture.

Frequency: When integrating a new feature or re-designing an existing feature.

The principal logic of the feature is known.

ated with the function blocks and interfaces.

55 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Failed End Condition: Feature cannot be decomposed in function blocks consistently.

intended behavior. In order to facilitate an efficient work on the following work

For this the feature (vehicle function) is partitioned into function blocks and their interfaces (i.e. later implemented as intra- or inter-ECU communication).

The timing requirements identified in Use Case [4.3](#page-52-0) are associated with the

function blocks are defined and consistent. Timing requirements are associ-

**ments for a new feature (vehicle function)"**

Architecture.

**into a Functional Architecture"**

requirements.

Scope: Functional Architecture - Functional Analysis Level

Actor(s): [Timing Engineer,](#page-23-1) [Function Engineer,](#page-22-0) [E/E Architect](#page-21-1)

**Table 4.4: Characteristic Information of "Partition a feature (vehicle function) into a Func-**

A systematic approach for this use case is depicted in figure [4.6.](#page-55-2) The following steps

1. The [E/E Architect](#page-21-1) analysis the description and requirements of the feature and formalizes it, by describing function blocks and there interactions through inter-

2. The [Function Engineer](#page-22-0) takes the timing requirements specified for the feature and associates these requirements to the function blocks and interfaces from the

3. The [Timing Engineer](#page-23-1) verifies the timing requirements of the feature against the timing requirements of the Functional Architecture, to ensure consistency be-

> Timing Requirements Functional Architecture

<span id="page-55-2"></span>**Figure 4.6: SPEM process model for Function-level use case "Partition a feature (vehicle**

<span id="page-55-1"></span>**4.5 Function-level use case "Map a Functional Architecture to a**

<span id="page-55-3"></span>In the following use case an abstraction of the vehicle's E/E architecture in the form of a network of hardware components is added to the functional architecture model.

56 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

1

1

1

Verify Timing

«input»

«input»

Timing Verification Report

«output» 1

Architecture

**tional Architecture" use case**

decomposition of the feature.

tween those requirements.

«input»

«input»

**function) into a Functional Architecture"**

Timing Requirements Feature

1

1

1

Feature Functional

«output»

«output»

Decompose

**hardware components network"**

<span id="page-55-0"></span>**4.4.1 Main Scenario**

typically apply:

faces.

Analysis and Design within the AUTOSAR

A hardware network (network of hardware components such as ECUs and their interconnection) specification abstracting the E/E architecture is avail-

This use case consists in finding a mapping of the Functional Architecture to the hardware network, and the goal is that this mapping is compliant with

Function blocks that already exist as part of other functions, or whose interfaces are reused shall be checked for consistency and may need to be revised. A meaningful constraint is to assume that a function block is mapped to exactly

ified. A hardware network is available (ideally in the form of a model with

The early evaluation of the mapping satisfies timing and load requirements.

ping evaluation does not satisfy timing and load requirements, opening the risk

Goal In Context: Specify a mapping of a Functional Architecture to a hardware components

Brief Description: A Functional Architecture is specified. Timing requirements for each function

timing requirements of the feature (vehicle function).

Precondition: A Functional Architecture with timing requirements for each function is spec-

Failed End Condition: Some functions could not be mapped to hardware components, or the map-

**Table 4.5: Characteristic Information of "Map a Functional Architecture to a hardware**

A systematic approach for this use case is depicted in figure [4.7.](#page-57-1) The following steps

1. The [E/E Architect](#page-21-1) checks that the functional architecture description is complete, all timing requirements for each function and function chain is specified and if available, that the E/E architecture model is consistent with the functional archi-

2. With the assistance of the [Function Engineer,](#page-22-0) the [E/E Architect](#page-21-1) tries to find suitable hardware components to map the function blocks on to. It needs to be ensured that all required hardware resources for a function block are available and that the interfaces between the function blocks can be connected, while also

3. The [Timing Engineer](#page-23-1) verifies the function to ECU mapping against the timing requirements from the functional architecture timing description and documents

4. If the timing verification report reveals any deficiencies, the [E/E Architect](#page-21-1) needs to find another mapping solution that resolves the timing violations. In case a

57 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

hardware component's main characteristics). Success End Condition: Each function block and its interfaces are mapped to hardware components.

and function chains are also specified.

one hardware component. Scope: Functional Architecture - Functional Design Level

of overload problems. Actor(s): [Timing Engineer,](#page-23-1) [Function Engineer,](#page-22-0) [E/E Architect](#page-21-1)

network

able.

Frequency: During function partitioning

satisfying the timing and load constraints.

the results in the timing verification report.

**components network" use case**

<span id="page-56-0"></span>**4.5.1 Main Scenario**

typically apply:

tecture.

Analysis and Design within the AUTOSAR

feasible mapping cannot be found, it may be required to upgrade the hardware

<span id="page-57-1"></span>**Figure 4.7: SPEM process model for Function-level use case "Map a Functional Archi-**

<span id="page-57-0"></span>**4.6 Function-level use case "From function-level events to ob-**

The following use case deals with the transition from the vehicle's functional level to

Brief Description: This use case deals with the transition from a functional / logical architecture

During this transition, an activity consisting in mapping function blocks (functions that are not further decomposed at the functional level) to AUTOSAR runnables must be achieved. There are multiple mapping scenarios: a function block can be mapped to one or several runnables, and one runnable can be the "host" of several functions. This mapping must satisfy function communication, triggering and timing specifications. All these specification elements must be mapped to the software (AUTOSAR) level. Each function must be mapped to a runnable, each runnable must have an RTE event that conforms to the triggering events of the function(s) it hosts. Aditionally the resulting

Observable events in the implementation are identified that correspond to the

Typically, function blocks will be implemented by runnables and function interfaces will be implemented by RTE ports or network frames. Thus, the runnable

graph of runnables must satisfy functions communication needs.

start will correspond to the start of the respective function block.

constraints defined for function blocks in their interfaces.

58 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-57-2"></span>Goal In Context: From functional architecture to software architecture.

Scope: Functional Design Level - Software level.

Frequency: During transition from functional level to software level.

to an implementation architecture.

components network to meet the timing requirements.

**tecture to a hardware components network"**

the implementation-level of software functions.

**servable events"**

Analysis and Design within the AUTOSAR

blocks. A functional graph made of function blocks is available. Triggering

runnables conforms to the functional graph in terms of reachability. RTE events are specified for each runnable consistent with their mapped functions

of runnables is incompatible with the functional graph which can cause func-

events with their timing requirements are specified for each function.

Precondition: A functional architecture is specified. Functions are decomposed in function

Success End Condition: Each function block is mapped to a runnable and the resulting graph of

Failed End Condition: Some functions could not be mapped to runnables, and/or the resulting graph

**Table 4.6: Characteristic Information of "From function-level events to observable**

tions communication implementation problems.

A systematic approach for this use case is depicted in figure [4.8.](#page-59-0) The following steps

1. The [Software Architect](#page-22-2) has created an implementation architecture from a functional architecture by describing AUTOSAR SWCs with their runnables and port interfaces. The SWCs have been mapped onto ECUs and the data elements or

2. To verify the implementation architecture the [Function Engineer](#page-22-0) and [Software](#page-22-2) [Architect](#page-22-2) try to find observable events in the implementation architecture, that

3. With the information of the observable events the [Timing Engineer](#page-23-1) can analyze the implementation architecture to verify, if the timing requirements can be ful-

59 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

match with function-level events, that have timing requirements attached.

triggering events.

**events" use case**

<span id="page-58-0"></span>**4.6.1 Main Scenario**

typically apply:

filled.

Actor(s): [Timing Engineer,](#page-23-1) [Function Engineer,](#page-22-0) [Software Architect](#page-22-2)

operation arguments have been mapped onto signals.

Analysis and Design within the AUTOSAR

SWC Architecture Timing Description

<span id="page-59-0"></span>**Figure 4.8: SPEM process model for Function-level use case "From function-level events**

60 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Functional Architecture Timing Description

**to observable events"**

Analysis and Design within the AUTOSAR

<span id="page-60-4"></span><span id="page-60-0"></span>**5 End-to-End Timing for Distributed Functions**

often exist with overall latency or periodicity constraints.

This chapter is related to the other parts of this document as follows:

Most automotive functions today are distributed functions.

• Chapter [4](#page-45-0) contains use cases on function level.

functions. As a distributed function, we consider

about the maximum age of the data or

<span id="page-60-1"></span>**5.1 Relation to other chapters**

level are treated in this chapter.

[Classification of Timing Properties.](#page-125-0)

<span id="page-60-2"></span>**5.2 Overview of End-to-End Use Cases**

[requirements"](#page-62-0)

[implementation"](#page-64-0)

<span id="page-60-3"></span>This chapter describes the following use cases listed in Table [5.1.](#page-60-3)

sources.

therein.

This chapter introduces use cases to reason about the end-to-end timing of distributed

• a function that executes locally but requires data from sensors or functions communicated over the network. In this case there exists at least an assumption

• a function that consists of several computation steps that are performed on different ECUs, connected via dedicated or shared buses. In this case event chains

• Chapter [3](#page-34-0) introduces the terminology of a function, what a function is, and informally discusses how an end-to-end timing requirement can be decomposed into timing requirements for each involved resource. Further, use cases on function

• Chapter [6](#page-74-0) and [7](#page-89-0) discuss use cases related to timing analysis on individual re-

• Chapter [8](#page-112-0) defines timing properties and how to derive these for individual resources and schedulables. The relevant timing properties (in particular the load of a resource and the latency of a schedulable) are introduced in [Definition and](#page-125-0)

Furthermore, the chapter (and the other chapters) is related to the AUTOSAR Timing Extensions [\[2\]](#page-9-1), as it allows to derive the guarantees or assert the constraints specified

**Section Use-case Page**

61 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[5.3](#page-62-0) [E2E use case "Derive per-hop time budgets from End-to-End timing](#page-62-0)

[5.4](#page-64-0) [E2E use case "Deriving timing requirements from an existing](#page-64-0)

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

[63](#page-62-0)

[65](#page-64-0)

**Section Use-case Page**

[5.6](#page-67-0) [E2E use case "Verify guarantees against timing requirements"](#page-67-0) [68](#page-67-0)

[5.8](#page-70-0) [E2E use-case "Introduction of Service-Oriented Communication"](#page-70-0) [71](#page-70-0)

**Table 5.1: List of use cases related to end-to-end timing**

End-to-End Timing Analysis for Distributed Functions

«e2e» **Introduction of Service-Oriented Communication**

«e2e» **Derive per-hop time budgets from End-to-End timing requirements**

«e2e» **Verify guarantees against timing requirements**

«e2e» **Specify Timing Requirements for functional interfaces based on Signals/Parameters**

> «e2e» **Deriving timing requirements from an existing implementation**

«e2e» **Trace-based timing verification of a distributed implementation**

<span id="page-61-0"></span>**Figure 5.1: Use case diagram: E2E**

62 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[5.5](#page-65-0) [E2E use case "Specify Timing Requirements for functional interfaces](#page-65-0)

[5.7](#page-68-1) [E2E use case "Trace-based timing verification of a distributed](#page-68-1)

[based on Signals/Parameters"](#page-65-0)

[implementation"](#page-68-1)

This diagram contains all relevant end-to-end uses-cases

**:Function Engineer**

**:Test Engineer**

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

**:NW Data Engineer**

**:E/E Architect**

**:Timing Engineer**

**:ECU Integrator**

**:Timing Engineer**

[66](#page-65-0)

[69](#page-68-1)

<span id="page-62-0"></span>**5.3 E2E use case "Derive per-hop time budgets from End-to-End**

This use case specifies the work flow for function(s) owners on how to decompose endto-end timing requirements in order to derive and specify per hop time budgets (e.g. define local time budgets for functions(s) for each execution node and communication

This use case becomes relevant when a customer functionality is identified in the specification. This functionality is decomposed into a set of functions that have to be integrated into an existing E/E network. An end-to-end timing requirement is identified for these functions and time budgets for each segment of the end-to-end chain have to be derived. A suitable syntax to store this and related properties is provided by the

<span id="page-62-2"></span>Goal In Context: Specify time budgets for each ECU and communication network on which

Brief Description: This use case requires that an end-to-end timing chain of a function or a set

cated to an ECU and each involved network segment.

Precondition: An end-to-end timing chain (with a function decomposition) with an end-to-end

Success End Condition: A time budget has been found for each sub-function (segment) of the end-to-

Failed End Condition: Some time budgets could not be derived or the sum of the found time budgets exceeds the end-to-end timing requirement. Actor(s): [Timing Engineer,](#page-23-1) [Function Engineer,](#page-22-0) [Network Data Engineer,](#page-22-1) [ECU Integrator.](#page-21-3)

**Table 5.2: Characteristic Information of E2E use case "Derive per-hop time budgets from**

A systematic approach for this use case is depicted in figure [5.2.](#page-63-0) The following steps

1. A distributed functionality is identified and decomposed into a set of manageable functional components (functions). An end-to-end timing requirement is identified from the specification (or established from experiments). A suitable property to describe the end-to-end timing requirement is given by [GENERIC PROPERTY](#page-129-0) [Latency](#page-129-0) which can be determined in the context of [Task "Collect Timing Require-](#page-154-2)

63 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Frequency: Whenever a new distributed function has to be implemented

timing requirement is available.

timing requirement.

function(s) participating in an end-to-end timing requirement are distributed.

of functions with an end-to-end timing requirement is specified. Moreover, functions participating in the end-to-end timing chain are decomposed in subfunctions that are allocated to ECUs interconnected with communication networks. Based on end-to-end timing requirements, this use case derives time budgets for each sub-function (segment of the end-to-end timing chain) allo-

end timing chain and the sum of the budgets are not exceeding the end-to-end

**timing requirements"**

bus they are distributed).

AUTOSAR Timing Extensions [\[2\]](#page-9-1).

Scope: E2E

**End-to-End time requirements"**

<span id="page-62-1"></span>**5.3.1 Main Scenario**

typically apply:

[ments".](#page-154-2)

Analysis and Design within the AUTOSAR

2. The [Function Engineer](#page-22-0) decomposes the function and distributes the subfunctions (functional contributions of components) on a network of ECUs. This results in an allocation of functions on computation and communication resources.

3. Optionally, the [ECU Integrator](#page-21-3) and the [Network Data Engineer](#page-22-1) are asked for an estimation of the required processing time (estimated timing guarantees). A suitable method is [GENERIC METHOD Determine Latency](#page-148-0) either via implementation-based timing analysis (Table [9.9\)](#page-156-1) or model-based timing analysis

4. Time budgets for each sub-function are derived from the end-to-end timing re-

5. A verification of the found time budgets with respect to the end-to-end timing

Timing Requirements

**Figure 5.2: SPEM process model for E2E use case "Derive per-hop time budgets from**

64 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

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

See also related sub-use-case: [NW use case "Integration of new communication".](#page-77-0)

quirement, if possible respecting the estimated per hop timing.

requirement is performed by the [Timing Engineer.](#page-23-1)

Measured timings from reference project.

Decompose

(Table [9.8\)](#page-156-2).

Timing Requirements E2E

Chain

Timing Analysis Report (Reference)

Expert Knowledge

1

0..\*

0..\*

1

<span id="page-63-0"></span>1

**End-to-End timing requirements"**

«input»

«input»

«input»

«input»

Analysis and Design within the AUTOSAR

<span id="page-64-0"></span>**5.4 E2E use case "Deriving timing requirements from an existing**

This use case specifies the work flow for [Function Engineers](#page-22-0) to derive timing requirements (e.g. deadlines, end-to-end timing) for a system under development from a previous implementation-based timing analysis of an existing implementation. This may be applied at early phases in the design process for a new build system where timing requirements can not be derived by the implementation-based/model-based timing analysis due to e.g. an incomplete system / missing functions, a not existing/specified hardware platform or a missing setup for timing analysis. Moreover this use case may be applied in case of the migration from a single-core platform to a multi-core platform to where as the timing requirements derived from an existing single-core implementation may be applied to the multi-core implementation of this system. Further possible application are the migration from one network type to another or replacement of an old hardware by a new one. The goal of this use case is that the timing behavior of the system under development sufficiently corresponds to the timing behavior of the

The AUTOSAR Timing Extensions (TIMEX) [\[2\]](#page-9-1) represent a suited grammar to formalize

<span id="page-64-2"></span>Goal In Context: Specification of timing requirements for systems under development based on

Brief Description: This use case describes the deriving of timing requirements for a system under

Success End Condition: The timing requirements derived from a timing analysis of an existing imple-

Failed End Condition: The timing requirements derived from a timing analysis of an existing imple-

**Table 5.3: Characteristic Information of this E2E use case**

A systematic approach for this use case is depicted in figure [5.3.](#page-65-1) The following steps

1. If a timing analysis is not available, the [Timing Engineer](#page-23-1) and [Test Engineer](#page-23-2) need to perform a timing analysis of an existing implementation of the system. A suitable property to describe the end-to-end timing requirement is given by [GENERIC](#page-129-0)

65 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Frequency: Whenever an existing function has to be implemented on a new system. Precondition: A timing analysis of an existing implementation of a function for the system

a timing analysis of existing implementations (early in the design process without knowledge and access of the final and complete system implementation

development from timing of an existing implementation of this system or parts

under development is available or can be performed on a similar system.

mentation could not be accessed, mapped and/or applied to a system under

mentation are mapped and applied to a system under development

**implementation"**

the description of timing constraints.

Scope: E2E, NW, ECU

<span id="page-64-1"></span>**5.4.1 Main Scenario**

typically apply:

existing implementation (i.e. timing is identical or better).

and behavior).

of this system.

development

Actor(s): [Timing Engineer,](#page-23-1) [Function Engineer,](#page-22-0) [Test Engineer.](#page-23-2)

Analysis and Design within the AUTOSAR

Collect Timing Requirements

a specific function. The [Function Engineer](#page-22-0) identifies for each signal/parameter (i.e. the data to be communicated over the network) the expected cycle time, jitter and latency. To ensure that the requirement is not over-specified the

timing requirements and network-related timing requirements have been par-

[PROPERTY Latency,](#page-129-0) which can be determined using [GENERIC METHOD De](#page-148-0)[termine Latency](#page-148-0) (for timing analysis of the existing implementation) in the context

2. The [Function Engineer](#page-22-0) derives the timing requirement and maps/applies it to the

See also related sub-use-cases: [NW use case "Remapping of an existing communi](#page-83-1)[cation link",](#page-83-1) [ECU use case "Collect Timing Information of a SWE"](#page-96-1) and [ECU use case](#page-93-0)

<span id="page-65-1"></span>Implementation Timing Requirements

(Implementation Based)

**Figure 5.3: SPEM process model for E2E use case "Deriving timing requirements from**

<span id="page-65-0"></span>**5.5 E2E use case "Specify Timing Requirements for functional in-**

This use case specifies the work flow for [Function Engineer](#page-22-0) (e.g. of a distributed function), to derive and specify the relevant timing-related properties and requirements

<span id="page-65-2"></span>Goal In Context: To specify precisely the requirements of a function with respect to the required data communication over the vehicle network. Brief Description: This use case requires dedicated reasoning about the timing requirements of

Precondition: The end-to-end timing constraints for the involved signals into ECU-internal

Success End Condition: The function's timing requirements have been considered in an explicit signal/-

Failed End Condition: The function's timing requirements could not be translated to a signal/parameter request (e.g. because they are not known).

**Table 5.4: Characteristic Information of this E2E use case**

66 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Frequency: Whenever the communication requirements of a function changes

titioned.(see also Use Case [6.3\)](#page-77-0)

parameter request.

Actor(s): [Function Engineer,](#page-22-0) [Network Data Engineer.](#page-22-1)

The signal/parameter request shall contain the following information

requirements are reviewed by the [Network Data Engineer.](#page-22-1)

1 «input» «output» 1 1 «input» «output» 1

system under development. See [Task "Collect Timing Requirements".](#page-154-2)

of [Task "Perform Implementation-Based Timing Analysis".](#page-156-1)

Timing Analysis Timing Analysis Report

**terfaces based on Signals/Parameters"**

in order to consider its communication in the vehicle networking.

["Create Timing Model of the entire ECU".](#page-93-0)

**an existing implementation"**

Scope: E2E, NW

Perform Implementation-Based Analysis and Design within the AUTOSAR

• the receivers of the signal/parameter as a list of ECUs and/or software compo-

• the maximum tolerated age of the signal when transmission is completed on the

From these values, typically, a signal-to-frame (parameter-to-package) mapping will be derived. In case of designing a CAN configuration, the requesting function owner

1. The [Function Engineer](#page-22-0) specifies a signal/parameter request that (if so imple-

2. The [Network Data Engineer](#page-22-1) investigates the signal/parameter request and reviews its content for completeness and adequacy. Indications for non-adequate signal/parameter requests may be if the maximum tolerated age is smaller than the update frequency or if an update frequency of less than the period of the involved tasks is requested. In case of such irritations, the [Network Data Engineer](#page-22-1) and the [Function Engineer](#page-22-0) iterate until an adequate request has been identified. Related to this step are the methods listed in Table [8.36](#page-143-1) and the properties listed

3. The [Network Data Engineer](#page-22-1) documents and files the signal/parameter request.

4. (in the following, the [Network Data Engineer](#page-22-1) will consider the signal/parameter request to find a suitable signal-to-frame (parameter-to-package) mapping and

See also related sub-use-case: [NW use case "Integration of new communication"](#page-77-0)

67 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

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

<span id="page-66-0"></span>**5.5.1 Main Scenario**

in Table [8.12.](#page-125-3)

routing entry for the signal)

Analysis and Design within the AUTOSAR

Collect Timing Requirements

1..\* «input» «output» 1

**Figure 5.4: SPEM process model for E2E use case "Specify Timing Requirements for**

<span id="page-67-0"></span>**5.6 E2E use case "Verify guarantees against timing requirements"**

This use case compares the timing properties derived by analysis of the actual imple-

Since the development of the different parts of an E2E chain is split across different departments and organizations collecting and verifying guarantees regularly helps to ensure that the timing requirements can be achieved and issues can be corrected early on. This should be started as early as possible during development. First guarantees can be acquired from estimates for the initial implementation of a component, getting reference values from an existing project, measurements of reused software on the previous hardware or performing simulations once a first configuration for a communication link is known. As the development progresses the accuracy of the guarantees improves as the timing-models mature with every iteration and the measured software

The best outcome of this use case is if the requirements are fulfilled by the guarantees. Otherwise, either requirements need to be relaxed or the guarantees have to be

<span id="page-67-2"></span>Goal In Context: Verify whether the timing of a specific implementation adheres to the timing

Brief Description: This use case establishes the comparison of the analysis results of the actual

Precondition: All relevant timing requirements and timing guarantees must be known, any

Success End Condition: It is known whether all timing requirements are fulfilled by the current imple-

**Table 5.5: Characteristic Information of this E2E use case**

68 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Frequency: Whenever timing requirements or timing guarantees change.

be considered in the evaluation.

Failed End Condition: At least one guarantee causes a violation of a timing requirement.

implementation ("guarantees") to the intended behavior as specified ("require-

timing requirement that has not been quantified and listed specifically will not

mentation. Best outcome is if the requirements are fulfilled by the guarantees. Otherwise, either requirements need to be relaxed or the guarantees have to

mentation ("guarantees") to the system's specification ("requirements").

<span id="page-67-1"></span>Timing Requirements E2E Segment

**functional interfaces based on Signals/Parameters"**

and hardware gets closer to the final product.

improved (e.g. by reconfiguration of the system).

Scope: ECU, NW, E2E

requirements.

be improved.

Actor(s): [Timing Engineer,](#page-23-1) [Test Engineer.](#page-23-2)

ments").

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

Timing Requirements Implementation

A systematic approach for this use case is depicted in figure [5.5.](#page-68-2) The following steps

1. Depending on the progress of the development, guarantees will only be available for segments of an E2E chain. In this case the individual guarantees can be asserted against the timing requirements from [E2E use case "Derive per-hop](#page-62-0) [time budgets from End-to-End timing requirements"](#page-62-0) Once the guarantees can be acquired end-to-end, they can be directly verified against the E2E timing require-

2. Establish best known guarantees provided by evaluation of the implementation by performing [Task "Perform Model-Based Timing Analysis"](#page-156-2) or [Task "Perform](#page-156-1) [Implementation-Based Timing Analysis".](#page-156-1) Related to this steps are the methods listed in Table [8.36,](#page-143-1) the generic methods described in Section [8.5](#page-137-0) and the prop-

3. The guarantees, requirements and the comparison of the two are reported [\(Task](#page-156-3)

Verify Timing

**Figure 5.5: SPEM process model for E2E use case "Verify timing requirements against**

<span id="page-68-1"></span>**5.7 E2E use case "Trace-based timing verification of a distributed**

Whether for understanding, debugging or verifying the timing behavior of a distributed system, tracing of the relevant buses and ECUs (hereafter referred to as subsystems)

This is even more true if the traces from the various subsystems can be aligned (i.e. synchronized) in order to show cross-subsystem timing effects of event chains such as cross-core communication in a multi-core system, data-buffering-effects when an

69 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-68-0"></span>**5.6.1 Main Scenario**

typically apply:

ment.

erties listed in Table [8.12.](#page-125-3)

Timing Requirements

1

1..\*

«input»

«input»

<span id="page-68-2"></span>Timing Analysis Report

**implementation"**

significantly simplifies timing analysis.

**guarantees"**

["Verify Timing"\)](#page-156-3).

Analysis and Design within the AUTOSAR

Timing Verification Report

«output» 1

task or the presence of a certain message on a bus, timestamps together with event information is placed in a trace buffer which can later be used to reconstruct and analyze the observed scenario. For details, see [Measurement and](#page-142-1) [Tracing.](#page-142-1) For analyzing cross-subsystem timing effects, it becomes necessary

to be in place, licensed and integrated into the system for the test engineer to

from different subsystems (cores, ECUs, buses) are aligned, i.e. synchro-

ECU send/receives data to/from a communication network or even complete end-to-

<span id="page-69-1"></span>Goal In Context: Understand, debug and verify the timing behavior of a distributed implemen-

Brief Description: Tracing observes the real system. For dedicated events such as a start of a

Frequency: Whenever timing information about the actual implementation are needed Precondition: Existing and executable system, accessible subsystems. Tracing tools have

Success End Condition: Tracing performed and data (=traces) ready for analysis; if necessary, traces

Failed End Condition: No or not all relevant scheduling entities could be traced or traces could not

**Table 5.6: Characteristic Information of this E2E use case**

A systematic approach for this use case is depicted in figure [5.6.](#page-70-1) The following steps

1. The [Timing Engineer](#page-23-1) and [Test Engineer](#page-23-2) prepares the measurement and the sys-

2. The [Test Engineer](#page-23-2) performs a correlated (i.e. synchronized) tracing of an existing implementation of the system under consideration. See [Task "Perform](#page-156-1) [Implementation-Based Timing Analysis".](#page-156-1) Related methods and properties are [GENERIC METHOD Determine Latency,](#page-148-0) [GENERIC METHOD Determine Load,](#page-143-0)

3. The [Timing Engineer](#page-23-1) checks the quality of the traces and if quality is sufficient. Add time compensation to traces for synchronization if required. Compose Tim-

4. With the Timing Analysis Report it is possible for the [Timing Engineer](#page-23-1) to verify

See also related sub-use-cases: [ECU use case "Collect Timing Information of a SWE",](#page-96-1) [ECU use case "Collect Timing Information of a SWE"](#page-96-1) and [ECU use case "Verification](#page-99-2)

70 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[GENERIC PROPERTY Latency](#page-129-0) and [GENERIC PROPERTY Load.](#page-126-0)

ing Analysis Report from the collected trace data.

the timing behavior against the Timing Requirements.

be aligned (i.e. synchronized)

to synchronize the traces from all of the relevant subsystems.

end timing scenarios.

<span id="page-69-0"></span>**5.7.1 Main Scenario**

typically apply:

[of Timing".](#page-99-2)

tation.

use.

nized.

Actor(s): [Timing Engineer,](#page-23-1) [Test Engineer.](#page-23-2)

tem under test (tools, software...).

Scope: E2E, ECU, NW

Analysis and Design within the AUTOSAR

<span id="page-70-1"></span>Perform Implementation-Based Timing Analysis Implementation Timing Analysis

(SOME/IP, DDS, ...) will be discussed in a network use case.

**distributed implementation"**

considered in E2E timing analysis.

**tion"**

Report

<sup>1</sup> «output» <sup>1</sup> «input» <sup>1</sup> «input»

**Figure 5.6: SPEM process model for E2E use case "Trace-based timing verification of a**

<span id="page-70-0"></span>**5.8 E2E use-case "Introduction of Service-Oriented Communica-**

Distributed systems based on Classic Platform use sender/receiver or client/server communication between SWCs. On buses signal based communication is used in many cases, but with SOME/IP Transformer first steps towards service-oriented communication are possible. The Adaptive Platform is completely based on serviceoriented communication. When new ECUs based on Adaptive Platform are introduced into the distributed system, service-oriented communication has to be integrated and

This use case covers two aspects that are relevant for E2E timing: On the one hand service discovery is relevant for initial delays. One the other hand the kind of communication has strong impact on E2E latency. The general impact of these two aspects is discussed in this E2E use case, while details of the underlying network protocol

Service-oriented communication allows adaptive changes in the communication matrix: A service provider can start and stop publishing the services at any point in time and the subscriber can subscribe and unsubscribe at any time. To perform a subscription to a service the service has to be found. This process is called service discovery. The service discovery can be performed at start up of the system, at start of an application or when a function needs the service. Details of the service discovery process are implementation specific: e.g. a service can be announced periodically or just by adding it to a central registry. In the latter case the time that is needed for service discovery has to be considered for E2E latency of a distributed functions. If service discovery is performed at startup or if the services are statically configured at design time, service discovery is not part of E2E latency. Each client that subscribes to a service introduces

The kind of communication is the most relevant factor in E2E latency of serviceoriented communication: Events that are sent periodically by the service provider will arrive at the subscriber at a point in time that is hard to predict exactly due to high jitter introduced by stack and network. Especially in case of periodic processing of the received data this can introduce additional latencies. If method calls are used instead

71 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

additional load on the service provider. This also impacts the E2E latency.

«output» 1

Timing Requirements 1

«input»

Verify Timing

Analysis and Design within the AUTOSAR

Timing Verification Report

of events, the execution of the method call is hard to predict from the servers point of

Brief Description: Define timing relevant parameters for service-oriented communication.

<span id="page-71-1"></span>Goal In Context: Model based design, analysis and verification E2E timing of service-oriented

Frequency: Whenever service-oriented communication is designed, modified or has to be

Precondition: Interfaces of servers and clients have to be specified. Model of remaining

Success End Condition: Specification of service-oriented communication that fulfills the requirements. Failed End Condition: Specification of service-oriented communication that does not fulfills at least

**Table 5.7: Characteristic Information of this E2E use case**

A systematic approach for this use case is depicted in figure [5.7.](#page-72-1) A common way to analyze the impact of introduction of service-oriented communication on E2E latencies

1. The [Function Engineer](#page-22-0) collects information between which components service-

2. The [Timing Engineer](#page-23-1) creates a timing model of the system which covers the

3. The [Timing Engineer](#page-23-1) performs model based timing analysis with focus on service

4. The [Timing Engineer](#page-23-1) creates a timing model of the system which covers the

5. The [Timing Engineer](#page-23-1) performs model based timing analysis with focus on kinds

6. The [Timing Engineer](#page-23-1) verifies the result of the timing analysis against the timing

7. [E/E Architect](#page-21-1) and [Function Engineer](#page-22-0) optimize the service-oriented communica-

72 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

view, that can also cause longer latencies.

Scope: ECU, NW, E2E

<span id="page-71-0"></span>**5.8.1 Main Scenario**

discovery.

of communication.

requirements.

communication.

system, if available.

one requirement. Actor(s): [Timing Engineer,](#page-23-1) [E/E Architect,](#page-21-1) [Function Engineer.](#page-22-0)

is model based timing analysis. The following steps typically apply:

oriented communication shall be introduced

planned service discovery.

planned kinds of communication.

tion until all E2E requirements are fulfilled.

verified.

Analysis and Design within the AUTOSAR

Timing Analysis Report (Model Based)

1

«input»

1 «input»

Timing Requirements

1

1

«output»

«output»

**Figure 5.7: SPEM process model for E2E use-case "Introduction of Service-Oriented**

The use case "Introduction of Service-Oriented Communication" is the first one that is focused on Adaptive Platform. For Adaptive Platform a demonstrator is available that is the base for the Timing Reference Platform (TRP). It will be used for validation of this use case and to gather experiences for new use cases. For this first step, a system of two ECUs based on Adaptive Platform is required. One ECU runs an application that provides a service, the other ECU runs an Application that subscribes to the service. The communication shall consist of events and method calls. With this setup the latencies for service discovery and different communication types can be

73 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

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

analyzed. For details on Timing Reference Platform see [Appendix](#page-161-0) [A.](#page-161-0)

Create Timing Model (with Detailed Service Oriented Communication)

<span id="page-72-1"></span>Timing Model (with Detailed Service-Oriented Communication)

1 «input»

<span id="page-72-0"></span>**5.8.2 Validation in Timing Reference Platform**

1 «output»

Analysis and Design within the AUTOSAR

Verify Timing

Development Process AUTOSAR FO R22-11

> Timing Verification Report

«output» 1

24 July 2019 << subline >> 1

Service Subscirber Based on AP Demonstrator R 19-03

AP

R-Car H3 Raspberry Pi

Service Provider Based on AP Demonstrator R 19-03

R-Car H3 Raspberry Pi

**Reference Platform**

SOME/IP Ethernet

<span id="page-73-0"></span>**Figure 5.8: E2E use-case "Introduction of Service-Oriented Communication" in Timing**

74 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Offer Service Subscribe to Service Send Events Call Method

AP

Analysis and Design within the AUTOSAR

This chapter outlines timing use cases related to automotive network communication. The ECU related timing aspects covered by Chapter [7](#page-89-0) may have direct or indirect

In an automotive communication network the timing behavior is mainly described by the communication matrix which contains the communication frames/package with the protocol and timing specific parameters (e.g. payload, IDs, frame triggering

Depending on the amount of traffic to be transmitted on the network and the communication protocol, a network may or may not satisfy given timing requirements such as maximum latency of frames or a given bus load threshold. In general, the network architect must define the parameters such that the timing requirements are

The use cases described in this chapter present problems and solutions related

In Chapter [1,](#page-11-0) an example of a system with end-to-end timing requirements was given, see figure [1.2](#page-14-0) on page [15.](#page-14-0) On the network, the end-to-end timing requirements are influenced by the network configuration and the scheduling of the network components, mainly buses and gateways, see figure [6.1.](#page-75-0) The use cases in this chapter refer to this

75 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

to the design of communication networks. Typical terms used in this chapter are:

<span id="page-74-2"></span><span id="page-74-0"></span>**6 Timing for Networks**

impact on the network timing.

• Load, see section [8.4](#page-125-0)

<span id="page-74-1"></span>**6.1 Example**

example.

• Latency, see section [8.4](#page-125-0)

• Response Time, see section [8.4](#page-125-0)

parameters).

fulfilled.

Analysis and Design within the AUTOSAR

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

<span id="page-75-0"></span>Frame transmission over time

**Figure 6.1: Focus of this chapter: bus timing in networks**

1. Introducing new communication into an existing network (which already has a

2. Establishing a new communication network (where the topology is not yet de-

The use cases require understanding the timing properties as a first step. A common example for such a property is the response time of a network message. Properties

Based on the identified timing properties, the timing requirements of the existing (or to

76 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

are defined as either a constraint or requirement as described in chapter [8.2.0.4.](#page-121-0)

3. Remapping of an existing communication link of an existing network

4. Optimizing the timing properties of a communication network

be designed) network have to be collected and assessed.

**CAN**

T + T+ T+ T+ T 1 2 3 4 5 **< 30ms !**

<span id="page-75-2"></span>angle sensor

electric motor

Fra

stable topology)

fined)

<span id="page-75-1"></span>**6.2 Overview of Network Use-cases**

The network use cases cover four cases:

m

e

s

Analysis and Design within the AUTOSAR

Next step is to use these properties in order to build or extend a timing model. The timing model is required in order to verify the timing properties before start of implementation and to compare the implementation against the specification. Collected results

This process can and should be executed iteratively to advance from verification to

**Section Use Case Page** [6.3](#page-77-0) [NW use case "Integration of new communication"](#page-77-0) [78](#page-77-0) [6.4](#page-80-1) [NW use case "Design and configuration of a new network"](#page-80-1) [81](#page-80-1) [6.5](#page-83-1) [NW use case "Remapping of an existing communication link"](#page-83-1) [84](#page-83-1) [6.6](#page-86-1) [NW use case "Optimizing the communication timings"](#page-86-1) [87](#page-86-1)

**Table 6.1: List of network specific use cases**

Network

«network» **Integration of new communication**

> «network» **Remapping of an existing communication link**

«network» **Optimizing the communication timings**

«network» **Design a configuration of a new network**

<span id="page-76-0"></span>**Figure 6.2: Use case Diagram: Timing Analysis for Network**

77 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

from this step form the timing verification report.

<span id="page-76-1"></span>The detailed use cases are listed in Table [6.1.](#page-76-1)

This diagram contains all relevant network uses-cases

validation.

**:Timing Engineer**

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

**:NW Data Engineer**

**:E/E Architect**

<span id="page-77-2"></span><span id="page-77-0"></span>**6.3 NW use case "Integration of new communication"**

tecture.

rameters).

is known:

Frame

the timing requirements.

are satisfied.

requirement. Actor(s): [Timing Engineer,](#page-23-1) [Network Data Engineer](#page-22-1)

Precondition: For the new communication following properties are defined:

• The PDU/Frame timing/triggering

• Maximum bus load on each bus

Success End Condition: The new communication was completely defined and the timing requirements

Failed End Condition: The new communication cannot be defined without violating at least one timing

**Table 6.2: Characteristic Information of NW UC "Integration of new communication"**

78 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

tureTemplate).

• Required bandwidth

Scope: System Frequency: Regular

network.

This use case focuses on integrating new communication into an existing automotive

<span id="page-77-1"></span>Goal In Context: Feasible integration of new communication into an existing networked archi-

Brief Description: Considering an E/E automotive architecture consisting of several ECUs con-

nected via buses, it is required to integrate additional communication into the network, such that the legacy communication and the new communication fulfil the timing requirements. For example, the new communication is additional sensor data transmitted over the network from the *yaw rate sensor* to the *ASA*-ECU, as shown in figure [1.2](#page-14-0) on page [15.](#page-14-0) The maximum latency of the new sensor data on the network bus must not exceed 100ms. The buses on which the new communication must be integrated may implement different communication protocols (e.g. CAN, LIN, Flexray, etc.). The communication on each bus is specified by a communication matrix containing the PDUs/frames with their protocol specific parameters and the communication behavior (timing pa-

• The size of the communication signals (SW-C Template / GenericStruc-

Additionally, for the communication on the network a set of timing requirements

• Maximum latency (e.g. response times, routing times) for each PDU/

Furthermore, a specification of the communication paradigm for the existing bus controllers is available, e.g. the CAN controller sends CAN-frames with different identifiers via a queue (priority ordered or FIFO), while different instances of the same frame are send via a register (always send the newest frame instance). It is assumed that the current network configuration satisfies

• The transmitter and receiver nodes / system mapping

Analysis and Design within the AUTOSAR

For the sake of clarity following notations are used: the existing E/E architecture consists of several ECUs (ECU1, ECU2, etc.) connected via multiple communication buses (denoted Bus1, Bus2, etc.) and one or multiple gateways. The new communication that has to be integrated into the existing network is assigned to a distributed function denoted F. F consists of multiple Software Components (SW-Cs) which are mapped on one or multiple ECUs. Each SW-C has its own communication interfaces through which it sends or receives information, i.e. communication signals packet in PDUs/frames.

A systematic approach for this use case is depicted in figure [6.3.](#page-79-1) This use case typically

1. The [Network Data Engineer](#page-22-1) maps the new communication to the existing PDUs/frames according to the timing parameters defined in the specification of F

2. Depending on the links between the SW-Cs of F it might be necessary to additionally route PDUs/frames between different buses within the network. This happens when the SW-Cs of F are mapped to ECUs that are connected to different buses, e.g. on ECU1 on Bus1 and on ECU2 on Bus2, see also [Task "Create](#page-154-3)

(a) Analysis 1: The bus load analysis describes the average use of the bus bandwidth. It therefore has to consider the additional traffic generated by the new communication. The bus load analysis must be applied to each bus affected by the new communication and requires the data size and the average timing of the PDUs/frames. The output of the analysis is the timing property [GENERIC PROPERTY Load](#page-126-0) obtained with the timing method [GENERIC METHOD Determine Load](#page-143-0) or specific for CAN buses the timing property [SPECIFIC PROPERTY Load \(CAN\)](#page-128-0) obtained with the timing method [SPECIFIC METHOD Determine Load \(CAN\).](#page-144-0) The bus load property is used to initially approve the traffic on each communication bus. The present value of the timing property load obtained for every single bus is compared to the maximum acceptable load on that bus. For typical requirements for the bus load see section [6.3.3.](#page-80-0) If the bus load exceeds the com-

(b) Analysis 2: In order to validate the network after integrating the new communication, latency requirements have to be also verified on each bus for all PDUs/frames of the legacy and of the new traffic. The latency analysis applies timing methods to compute the timing properties of the PDUs/frames under the resource sharing protocol. The results of the analysis are timing

79 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

and the sender-receiver relation between the SW-Cs of F.

3. The [Timing Engineer](#page-23-1) carries out the following analysis steps:

munication is not schedulable.

properties such as:

<span id="page-78-1"></span><span id="page-78-0"></span>**6.3.1 Main Scenario**

consists of the following steps:

[Implementation".](#page-154-3)

Analysis and Design within the AUTOSAR

<span id="page-79-2"></span>• response times (including the blocking times due to arbitration) of the PDUs/frames [GENERIC PROPERTY Latency](#page-129-0) obtained with the timing method [GENERIC METHOD Determine Latency](#page-148-0) or specific for CAN buses the timing property [SPECIFIC PROPERTY Response Time](#page-132-0) [\(CAN\)](#page-132-0) obtained with the timing method [SPECIFIC METHOD Determine](#page-149-0)

The values of the timing properties are compared to the defined requirements and to the previous values of the timing properties. For typical re-

(c) Analysis 3: In case that the PDUs/frames associated to the new communication are routed by one or more gateways, the routing times are relevant for the end-to-end timing. The routing time analysis of the routed PDUs/frames provides the delay values due to routing engine. These usually consist of buffering delay and arbitration delay. The results of the routing time analysis are the routing response times, the blocking times due to buffering and arbitration, or the memory requirements for buffering. The values obtained for these properties are compared to the defined requirements. For typical

> Perform Timing Analysis

«output»

quirements of the PDU/frame response times see section [6.3.3.](#page-80-0)

requirements of the routing times see section [6.3.3.](#page-80-0)

Timing Model (updated)

0..1

0..1

«input»

**Figure 6.3: SPEM process model for ECU use case "Integration of new communication"**

At step #1 of the main scenario, if the new communication exceeds the size of the unused space in the existing PDUs/frames, new PDUs/frames are defined according to the timing parameters of the signals. The impact of the new traffic on the existing

80 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

«input»

Implementation (updated)

«output» 1

«output» 1

[Response Time \(CAN\)](#page-149-0) or

• the jitter of the PDUs/frames.

Create Implementation

Implementation

1 «input»

«input»

<span id="page-79-1"></span>1 «input»

<span id="page-79-0"></span>**6.3.2 Alternative Scenario**

«input»

Functional Requirements 1

1

Functional Requirements with the new communication requirements

Timing Model

Create Timing Model

Analysis and Design within the AUTOSAR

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

<span id="page-80-3"></span>communication must be minimized. The methodology continues with Step 2 in the

For each frame/PDU, the worst-case response time shall not exceed a certain bound, for example given by the timing requirements. Typically, the cycle time of the frame is used as a bound on the worst-case response time. Otherwise there is a risk for data

Routing times in gateways have to be short. Typically, for each frame/PDU the routing time shall only contribute a minor part to the overall delay. The concrete value depends

<span id="page-80-1"></span>**6.4 NW use case "Design and configuration of a new network"**

<span id="page-80-2"></span>Goal In Context: Design and feasible integration of a (domain specific) network into existing automotive platform architecture. Possible variants:

Brief Description: Regarding an existing E/E automotive architecture consisting of several ECUs

81 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

• New design of the (on-board network) (total automotive network)

connected via several legacy networks, it is required to design and to integrate a new designed network (e.g. our active steering example, compare see figure [1.2\)](#page-14-0). The new designed network shall be connected to the residual on-board network via a gateway (for instance to the body or the infotainment domain). Therefore the intra-communication within the new network and the inter-communication between different networks have to be considered. Further, this new network shall be stable extensible in a-priori predictable way, i.e. it shall be possible to analyze the network with respect to all present and future timing requirements. The new network implements communication protocols (e.g. CAN, LIN, Flexray, etc.) and possesses sufficient bandwidth to cover all communication requirements. The communication on the network is specified by a communication matrix containing the PDUs/frames/packages with their protocol specific parameters and the communication behavior (timing param-

• Replacement of an existing partial network by a new partial network under use of unaltered legacy ECUs (beside the network connectors). This network is connected to the residual on-board network by a gate-

Main Scenario.

loss.

<span id="page-80-0"></span>**6.3.3 Performance/Timing Requirements**

on the specific functional requirements.

The maximum load on each bus shall not exceed a certain bound.

way.

eters).

Scope: System Frequency: Rarely

Analysis and Design within the AUTOSAR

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

A systematic approach for this use case is depicted in figure [6.4.](#page-83-2) This use case typically

1. The [E/E Architect](#page-21-1) chooses an appropriate network technology to fulfil the communication requirements of the new functions. The consequences for the residual system have to be considered because many ECUs should not be altered if

2. The [E/E Architect](#page-21-1) defines and/or designs the connection point(s) to the residual

3. The [E/E Architect](#page-21-1) connects the ECUs to the new network and partitions the func-

4. The [Network Data Engineer](#page-22-1) collects the data size and the timing requirement for

82 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

the communication according [Task "Collect Timing Requirements".](#page-154-2)

requirement of the on-board network.

Actor(s): [Timing Engineer,](#page-23-1) [Network Data Engineer,](#page-22-1) [E/E Architect](#page-21-1)

on-board network (via transparent gateways).

**work"**

<span id="page-81-0"></span>**6.4.1 Main Scenario**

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

Analysis and Design within the AUTOSAR

5. The [Network Data Engineer](#page-22-1) maps the new traffic according to the timing informa-

6. Depending on the sender/receiver relation it might be necessary to additionally

7. The [Timing Engineer](#page-23-1) creates an analyzable timing model using [Task "Create Tim-](#page-154-4)

8. Different types of model-based analysis [Task "Perform Model-Based Timing Anal-](#page-156-2)

(a) Analysis 1: Load analysis determines the average and the maximum use of the network bandwidth and the input buffers of the ECUs. The load analysis must consider the total traffic on the new partial network and on the legacy on-board network as well. Thus, the result of a load analysis, which applies a timing method [GENERIC METHOD Determine Load,](#page-143-0) is the timing property load [GENERIC PROPERTY Load.](#page-126-0) Specifically for CAN buses, the timing method [SPECIFIC METHOD Determine Load \(CAN\)](#page-144-0) provides as a result the timing property [SPECIFIC PROPERTY Load \(CAN\).](#page-128-0) The timing property load is used to initially approve the chosen function mapping and architecture and if the new infrastructure is sufficient to cover the communication requirements in general. The present value of the timing property load for every single network is compared to the maximum acceptable load

(b) Analysis 2: A detailed latency analysis of all PDUs/frames/packages and every communication relations on the networks is necessary. A timing method such as [GENERIC METHOD Determine Latency](#page-148-0) yields timing properties such as [GENERIC PROPERTY Latency](#page-129-0) and [GENERIC PROP-](#page-131-0)[ERTY Response Time](#page-131-0) or, specifically for CAN buses the timing property [SPECIFIC PROPERTY Response Time \(CAN\)](#page-132-0) obtained with the timing method [SPECIFIC METHOD Determine Response Time \(CAN\).](#page-149-0) Other timing properties such as the jitter or the blocking time are of interest and require corresponding timing methods. Every communication relation has to

(c) Analysis 3: In order to consider the ECU influence and the total communication the event chain / the routing time analysis of the PDUs/frames/package has to be considered. This leads to the new timing properties which have to be investigated, e.g. routing response times, blocking times and buffer

9. Optimization of the design of the new network subject to the requirement to reduce resource needs, to increase system stability and robustness and to allow easily future extensions. A detailed description of the optimization process can

83 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

be found in [NW use case "Optimizing the communication timings".](#page-86-1)

tion and the transmitter/receiver relation.

[ing Model".](#page-154-4)

[ysis"](#page-156-2) shall be carried out:

for this network.

requirements.

route PDUs/frame on several networks and gateways.

fulfil its corresponding latency requirement.

Analysis and Design within the AUTOSAR

Timing Requirements 1

Timing Analysis Report

«output» 1

1..\* «input»

«input»

Create Implementation

«output» 1

«output» 1

<span id="page-83-0"></span>**6.4.2 Performance/Timing Requirements**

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

<span id="page-83-1"></span>**6.5 NW use case "Remapping of an existing communication link"**

This use case focuses on remapping an existing communication link within an existing

of an existing communication link.

<span id="page-83-3"></span>Goal In Context: Validate the communication on the network after reconsidering the mapping

Brief Description: Assuming an E/E automotive architecture that contains ECUs connected via

84 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

one or more buses, it is required to remap an existing communication link to a new resource within the network (e.g.mapping the motor control signal from CAN to FlexRay assuming that the electric motor is directly connected to FlexRay, see figure [1.2\)](#page-14-0). The buses within the network may implement different communication protocols (e.g. CAN, LIN, Flexray). The communication on each bus is specified by a communication matrix containing the PDUs/frames with their protocol specific parameters and the communication behavior (timing parameters, e.g. 10ms maximum latency for the motor control signal).

Timing Model

0..1

The maximum load on each bus shall not exceed a certain bound.

0..1

«input»

«input»

<span id="page-83-2"></span>Create Timing Model

Analysis and Design within the AUTOSAR

Verify Timing

Development Process AUTOSAR FO R22-11

> Follow up with multiple optimization iterations until the design goals are meet.

«output» 1

Timing Verification Report

communication matrix. Additionally, for the communication on the network is

• Maximum latency (e.g. response times, routing times) for each com-

Furthermore, the specification of the communication paradigm for the existing bus controllers is available. For example, the CAN controller sends CAN message frames with different identifiers via a queue (priority ordered or FIFO), while different instances of the same frame are sent via a register (always

It is assumed that the current network configuration satisfies the timing re-

Precondition: The signals describing the communication link is known and included in the

defined a set of timing requirements:

munication frame.

quirements.

Actor(s): [Timing Engineer,](#page-23-1) [Network Data Engineer](#page-22-1)

**tion link"**

<span id="page-84-0"></span>**6.5.1 Main Scenario**

consists of the following steps:

communication link.

cation link after remapping is denoted Bus2.

• Maximum bus load on each bus

send the newest instance of the frame).

Success End Condition: The communication on the network after function remapping fulfils the timing

Failed End Condition: The communication on the network after function remapping cannot be defined without violating at least one timing requirement.

**Table 6.4: Characteristic Information of NW UC "Remapping of an existing communica-**

For the sake of clarity following notations are used: the communication link to be remapped is currently assigned to Bus1. The resource that will host the communi-

A systematic approach for this use case is depicted in figure [6.5.](#page-86-2) This use case typically

1. The [Network Data Engineer](#page-22-1) identifies the PDUs/frames on Bus1 assigned to the communication link. These must be transmitted on Bus2 after remapping the

2. The PDUs/frames assigned to the communication link and additionally required by other links on Bus1 must be routed on Bus2 after remapping the communication link to Bus2. Otherwise, in case that these PDU/frame are not required by

3. The PDU/frames moved or copied to Bus2 should preserve the parameters of the communication protocol defined for Bus1, in order to ensure the function

4. PDUs/frames required by the communication link at Bus2 and that are not originally sent by another sender on the Bus2 need to be routed/transmitted to Bus2.

85 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

other nodes at Bus1, one may decide to remove them from Bus1.

compatibility with the different architecture variants.

5. The [Timing Engineer](#page-23-1) carries out the following analysis steps:

requirements. The communication matrix needs to be updated.

Analysis and Design within the AUTOSAR

<span id="page-85-0"></span>(a) Analysis 1: The bus load analysis describes the average use of the bus bandwidth. The analysis has to consider the additional traffic on Bus2 after remapping the communication link to Bus2. The analysis requires the data size and the average timing of the PDUs. The output of the analysis which applies a method [GENERIC METHOD Determine Load](#page-143-0) or, [SPECIFIC](#page-144-0) [METHOD Determine Load \(CAN\)](#page-144-0) for CAN buses, is the static bus load captured by a timing property [GENERIC PROPERTY Load](#page-126-0) or, [SPECIFIC](#page-128-0) [PROPERTY Load \(CAN\).](#page-128-0) The bus load property is used to initially approve the traffic on Bus2. Optionally, one can carry out bus load analysis on Bus1 to determine the freed performance slack after remapping the communication link to Bus2. The value of the timing property load obtained for every single bus is compared to the maximum acceptable load on that bus. For typical requirements for the bus load see section [6.5.2.](#page-86-0) If the bus load ex-

(b) Analysis 2: In order to validate the communication on the network after remapping the communication link to Bus2, the latency requirements of the PDUs/frames on Bus2 must be verified. The latency analysis of the PDUs/frames computes the timing properties of the PDUs/frames under the resource sharing protocol. The results of the analysis, which applies a timing method [GENERIC METHOD Determine Latency](#page-148-0) or [SPECIFIC METHOD](#page-149-0) [Determine Response Time \(CAN\)](#page-149-0) for CAN buses, are timing properties response times of the PDUs/frames such as [GENERIC PROPERTY Latency](#page-129-0) / [GENERIC PROPERTY Response Time](#page-131-0) or [SPECIFIC PROPERTY Re](#page-132-0)[sponse Time \(CAN\)](#page-132-0) in case of CAN buses. Other timing properties such as the jitter of the PDUs/frames or the blocking times due to arbitration are of interest and require corresponding timing methods. The values of the timing properties are compared to the specified requirements. For typical

requirements of the PDU/frame response times see section [6.5.2.](#page-86-0)

86 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

(c) Analysis 3: In case that the PDUs/frames required at Bus2 are routed by one or more gateways, the routing times are relevant for the end-to-end timing. The routing time analysis of the routed PDUs/frames provides the delay values due to routing engine. These usually consist of buffering delay and arbitration delay. The results of the routing time analysis are the routing response times, the blocking times due to buffering and arbitration, or the memory requirements for buffering. The values obtained for these properties are compared to the specified requirements. For typical requirements of

ceeds the communication is not schedulable.

routing times see section [6.5.2.](#page-86-0)

Analysis and Design within the AUTOSAR

Perform Timing

**Figure 6.5: SPEM process model for ECU use case "Remapping of an existing commu-**

For each frame/PDU, the worst-case response time shall not exceed a certain bound, for example given by the timing requirements. Typically, the cycle time of the frame is

Routing times in gateways have to be short. Typically, for each frame/PDU the routing

The optimization of the communication timing properties is a generic use case, that can come up frequently during the design or maintenance of a communication network. It may be required within the context of other use cases (e.g. [NW use case "Remapping](#page-83-1) [of an existing communication link"\)](#page-83-1), if a new or updated design does not meet the timing requirements, after identifying a timing violation or as a prerequisite to free up design

Based on the motivation to perform the optimization quantifiable goals must be defined. These optimization goals allow to measure the success of the changes performed for optimization. E.g. if the responsiveness of the system shall be increased, a lower

Brief Description: Based on timing requirements, while taking all timing constraints into account

87 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

the overall timing properties for a communication network is optimized.

Timing Model

**nication link"**

space for a modification.

Scope: System Frequency: Regular

<span id="page-86-2"></span>Create Timing Model

<span id="page-86-0"></span>**6.5.2 Performance/Timing Requirements**

used as a bound on the worst-case response time.

1 «input» «output» 1

Create Implementation

«output» 1

Performe remapping of a communication link.

Implementation (updated)

0..1

0..1

The maximum load on each bus shall not exceed a certain bound.

time shall not exceed for example 10% of the cycle time of the frame.

response time for a certain message can be the optimization goal.

<span id="page-86-3"></span>Goal In Context: Remove timing violations or fulfilling timing optimization goals

<span id="page-86-1"></span>**6.6 NW use case "Optimizing the communication timings"**

«input»

«input»

Timing Model (updated)

Implementation

1 «input»

Analysis Timing Analysis

Report

«output» 1 1..\*

Timing Requirements 1

Analysis and Design within the AUTOSAR

«input»

«input»

Verify Timing

Development Process AUTOSAR FO R22-11

«output» 1

Timing Verification Report

• Maximum latency (e.g. response times, routing times) for each

Furthermore, a specification of the communication paradigm for the existing network controllers is defined, e.g. the CAN controller sends PDUs/frames with different identifiers via a queue (priority ordered or FIFO), while different instances of the same PDU/frame are sending via a register (always send the

<span id="page-87-1"></span>Precondition: A set of timing requirements is defined for the communication on the network:

Optionally: Additional timing optimization goals are defined.

Success End Condition: The communication fulfils the timing requirements and optimization goals. Failed End Condition: The communication on the network is violating at least one timing requirement

**Table 6.5: Characteristic Information of NW UC "Optimizing the communication timings"**

A systematic approach for this use case is depicted in figure [6.6.](#page-88-1) This use case typically

1. The use case begins when the [Network Data Engineer](#page-22-1) becomes aware of timing violations or the need to add more functionality into an already heavily loaded

2. The [Timing Engineer](#page-23-1) analyzes the current system under the condition that lead to the timing violation or analyzes the current system and to find hot-spots. These are situations in the schedule, where either timing requirements (e.g. worst case response time or jitter) or resource consumption constraints (e.g. bus load limit)

3. Exploration of available options in order to relax the hot-spots. Often there are multiple option available to resolve an issue. E.g. if for a frame the worst-case response time is exceeded, a possible solution could be to increase the priority of the frame. Another option may be to improve the response time by reducing the bus load, if communication can be remapped to another communication link.

4. The [Network Data Engineer](#page-22-1) performs a trade-off analysis, to weight the different possibilities for the optimization of the timing and its impact on the system. Usually a modification comes with a cost attached. E.g. increasing the priority of a frame, results in decreased priority of other frames, which can causes an

5. The [Network Data Engineer](#page-22-1) decides for a modification and changes the timing-

88 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

or any optimization goal is not fulfilled.

• Maximum load on each network

PDU/frame/package

newest PDU instance).

are violated already or would be if more load was added.

Actor(s): [Network Data Engineer,](#page-22-1) [Timing Engineer](#page-23-1)

<span id="page-87-0"></span>**6.6.1 Main Scenario**

system.

consists of the following steps:

increase in their response time.

model/the network configuration.

Analysis and Design within the AUTOSAR

6. The [Timing Engineer](#page-23-1) verifies the timing of the communication network by per-

7. The verification may reveals that the timing violations were not resolved, or that new timing violations were introduced. In this case, a new optimization iteration

can be started from step 3 using the Timing Analysis Report from step 6.

Verify Timing

**Figure 6.6: SPEM process model for ECU use case "Optimizing the communication tim-**

For each frame/PDU, the worst-case response time shall not exceed a certain bound, for example given by the timing requirements. Typically, the cycle time of the frame is

Routing times in gateways have to be short. Typically, for each frame/PDU the routing

89 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Timing Verification Report (for Optimization)

«output»

0..1

0..1

«input»

«input»

Timing Analysis Report (for Optimization)

«output» 1

<span id="page-88-0"></span>**6.6.2 Performance/Timing Requirements**

used as a bound on the worst-case response time.

Timing Requirements 1

«input»

1 «input»

«input»

«input»

The maximum load on each bus shall not exceed a certain bound.

time shall not exceed for example 10% of the cycle time of the frame.

forming [Task "Verify Timing"](#page-156-3)

Perform Timing Analysis

Timing Model

**ings"**

0..1

1

<span id="page-88-1"></span>1

«input»

0..1 «input»

Implementation

Analysis and Design within the AUTOSAR

Create Implementation

Create Timing Model

Timing Model (optimized)

Implementation (optimized)

«output» 1

«output» 1

<span id="page-89-3"></span><span id="page-89-0"></span>**7 Timing for SW-Integration on ECU Level**

related to scheduling and/or execution times.

Typical terms used in this chapter are:

• CPU-Load , see section [8.4.](#page-125-0)

• Latency, see section [8.4.](#page-125-0)

• Interrupt Load, see section [8.4.](#page-125-0)

• Response Time, see section [8.4.](#page-125-0)

<span id="page-89-1"></span>**7.1 Platform Specific Terminology**

entity" (=core).

<span id="page-89-2"></span>this chapter.

This chapter outlines use cases relevant for software integration into a single ECU with respect to timing issues. Network related aspects are covered by chapter [6](#page-74-0) and have only an indirect impact on the timing on the ECU level. On the ECU level, the scheduling of tasks and interrupts together with the execution times of the various code fragments define the timing behavior of the overall software for this specific ECU. Depending on the scheduling and the execution times, given deadlines are met or missed. The use cases in this chapter help to solve problems or tasks which are

Although speaking of "ECU-level", it is important to bear in mind a single ECU can come with multiple processors each of which comes with its own scheduling. Even multiple cores on one processor are seen more and more often [\[13\]](#page-9-12). However, the principles in this chapter still remain valid and can be reflected on each "scheduling

Pending on the AUTOSAR platform used on the ECU the terminology to describe the software is different. To avoid doubled description for the Classic- and Adaptive Platform, we use generic terms as much as possible to describe the different use-cases. Table [7.1](#page-89-2) provides a mapping from generic term to platform specific term to help users of the different platforms understand the meaning behind the generic terms used in

**Generic Adaptive Classic** ECU Machine ECU

Schedulable Entity Thread Task, Interrupt

implementation will also contain code sections that are protected against parallel execution)

**Table 7.1: Mapping of generic terms to platform specific terms**

90 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Software Entity (SWE) Adaptive Application, Functional Cluster

Exclusive Area n.a. (not specified for AP, but the

• Execution Time (e.g.: CET, BCET, WCET..), see section [2.2](#page-28-0) and [8.4.](#page-125-0)

Analysis and Design within the AUTOSAR

BSW Module, SWC, CDD

Exclusive Area

In the introduction a top-level-example for timing is given in figure [1.2](#page-14-0) on page [15.](#page-14-0) The ECU-level deals with a fragment of the top-level-example, namely the scheduling aspects and code execution aspects of the ECUs involved, see figure [7.1.](#page-90-0) The use

The example shows the scheduling and code execution of a CP ECU, but does not limit

**ICM**

**C**

**A**

**N**

T motor control <sup>5</sup>

TASK / ISR states over time

<span id="page-90-0"></span>**Figure 7.1: Focus of this chapter: scheduling and code execution time inside ECUs**

91 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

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

<span id="page-90-2"></span><span id="page-90-1"></span>**7.2 Example**

TA

S

K

s / IS

R

s

cases of this chapter will refer to this example.

angle sensor electric motor

Analysis and Design within the AUTOSAR

Different phases/use cases in the development of a vehicle system shall be considered,

**Section Use Case Page** [7.4](#page-93-0) [ECU use case "Create Timing Model of the entire ECU"](#page-93-0) [94](#page-93-0) [7.5](#page-96-1) [ECU use case "Collect Timing Information of a SWE"](#page-96-1) [97](#page-96-1) [7.6](#page-98-1) [ECU use case "Derive timing properties of an executable entity"](#page-98-1) [99](#page-98-1) [7.7](#page-99-2) [ECU use case "Verification of Timing"](#page-99-2) [100](#page-99-2) [7.8](#page-101-0) [ECU use case "Debug Timing"](#page-101-0) [102](#page-101-0) [7.9](#page-104-0) [ECU use case "Optimize Timing of an ECU"](#page-104-0) [105](#page-104-0) [7.10](#page-106-0) [ECU use case "Optimize Scheduling"](#page-106-0) [107](#page-106-0) [7.11](#page-107-0) [ECU use case "Optimize Code"](#page-107-0) [108](#page-107-0) [7.12](#page-108-1) [ECU use case "Integrate a new function"](#page-108-1) [109](#page-108-1)

**Table 7.2: List of ECU specific use cases**

92 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-91-2"></span><span id="page-91-0"></span>**7.3 Overview of ECU Use Cases**

<span id="page-91-1"></span>which are listed in Table [7.2.](#page-91-1) Figure [7.2](#page-92-0) gives an overview.

Analysis and Design within the AUTOSAR

ECU

«ecu» **Verification of Timing**

«extend»

«ecu» **Optimize Code**

<span id="page-92-0"></span>**Figure 7.2: Use case diagram: Timing Analysis for ECU**

If not otherwise stated the following assumptions hold true for all use cases described

93 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

«ecu» **Optimize timing of an ECU**

«extend»

«ecu» **Debug Timing**

«extend»

«ecu» **Integrate a new function**

«ecu» **Derive timing properties of an executable entity**

«include»

«ecu» **Optimize Scheduling**

**:Software Component Developer**

<span id="page-92-1"></span>**7.3.1 Assumptions**

in this chapter:

For CP ECUs:

**:ECU Integrator**

**:Software Architect**

**:Timing Engineer**

«ecu» **Create Timing Model of the entire ECU**

«include»

«ecu» **Collect Timing Information of a SWE**

«includes»

This diagramcontains all relevant ECU uses-cases

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

**:Software Architect**

**:ECU Integrator**

**:Timing Engineer**

<span id="page-93-1"></span>1. The ECU Extract for a specific ECU is available including the ECU Extract con-

2. The VFB View (SW-C Template, hierarchy of SW-Cs) of all SW-Cs mapped onto

6. All required BSW modules are available including C source code, object files and

8. The contents of this chapter deal solely with the subject matter timing analysis. The assumption made is that any "system" subject to timing analysis is valid from

2. The Execution Manifest with all execution constrains described for all Adaptive Applications and Functional Clusters mapped onto the specific ECU is available.

3. All Adaptive Executables for the Adaptive Applications included in the ECU are

5. All Adaptive Applications the required Service Instance Manifests are available.

This section describes how to generate a timing model for a complete ECU. The difficulties to describe the use case in a unique manner are justified by the fact that since the OEM and the Tier1 use different abstraction levels and semantics, their views on this use case differ. Especially if they work during different phases in the development

Nevertheless, some basic assumptions are valid for all levels of granularity and all

In the context of the example shown in figure [7.1](#page-90-0) on page [91,](#page-90-0) the creation of timing model means to build up an abstract representation of the timing behavior of the ECU

As a matter of fact, the creation of a timing model of the entire ECU is one of the important steps to gain a complete system understanding. All other use cases can be

94 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-93-0"></span>**7.4 ECU use case "Create Timing Model of the entire ECU"**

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

Analysis and Design within the AUTOSAR

<span id="page-94-3"></span>seen as somehow connected use cases, since the existence of a timing model is a

A timing model of an ECU collects all timing data such as timing requirements [\(Task](#page-154-2) ["Collect Timing Requirements"\)](#page-154-2), timing measurements [\(SPECIFIC PROPERTY Execu](#page-136-1)[tion Time,](#page-136-1) [GENERIC PROPERTY Latency\)](#page-129-0) and also timing relevant configuration data (such as RTE or BSW configuration) and can be used in other use cases as well. Or in other words: Without the existence of a timing model it is hardly possible to handle

Depending on the development phase, the timing model can be based mainly on assumptions and requirements (requirement timing model) or mainly based on measurements and existing configuration information. Ideally, both views are accessible in one

<span id="page-94-2"></span>Goal In Context: Collect all relevant timing information for a selected ECU or rather

Brief Description: Collect all relevant timing information for an ECU and create a timing model of the entire ECU

Precondition: Knowledge about basic functionality of the ECU and basic un-

**Table 7.3: Characteristic Information of ECU UC "Create Timing Model of the entire ECU"**

A systematic approach for this use case is depicted in figure [7.3](#page-95-0) for the classic platform

1. The [ECU Integrator](#page-21-3) and [Software Architect](#page-22-2) provide all available timing data for the specific ECU [\(Task "Collect Timing Requirements",](#page-154-2) [SPECIFIC PROPERTY](#page-136-1)

3. The [Timing Engineer](#page-23-1) adds the retrieved timing data to timing model [\(Task "Create](#page-154-4)

4. The use case ends with ECU timing model. The timing information will be usable

95 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

for further work, e.g. [Task "Perform Model-Based Timing Analysis".](#page-156-2)

the application domain

Actor(s): [ECU Integrator,](#page-21-3) [Software Architect,](#page-22-2) [Timing Engineer](#page-23-1)

and in figure [7.4](#page-95-1) for the adaptive platform. The following steps typically apply:

Failed End Condition: E.g. timing information cannot be collected

2. The [Timing Engineer](#page-23-1) checks of the collected data.

Success End Condition: Timing Model is created and reflects all timing information

derstanding about the functional requirements of the ECU and

timing model

precondition in order to execute the steps in other use cases.

the following use cases.

<span id="page-94-0"></span>**7.4.1 Characteristic Information**

Scope: ECU Frequency: On request

<span id="page-94-1"></span>**7.4.2 Main Scenario**

[Execution Time\)](#page-136-1).

[Timing Model"\)](#page-154-4).

model.

Analysis and Design within the AUTOSAR

Create Timing Model

Create Timing Model

<span id="page-95-0"></span>*(from UC Timing Analysis for ECU)*

<span id="page-95-1"></span>*(from UC Timing Analysis for ECU)*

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

96 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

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

«ecu» **Collect Timing Information of a SWE** Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

Timing Model ECU

Timing Model ECU

«output» 1

«output» 1

<span id="page-96-5"></span>An appropriate tool chain is required. Such a tool chain must be able to import and export the artifacts generated from different tools during the complete development

Due to the different levels of granularity and different phases different scenario extensions are possible. In concrete cases the [Timing Engineer](#page-23-1) must choose the matching

In section [7.4,](#page-93-0) the creation of a timing model is described. Collecting timing information is required in order to build up a timing model. In this use case, collecting timing information of a specific SWE is described. For the example shown in figure [7.1](#page-90-0) on page [91,](#page-90-0) this could mean getting information about a specific SWE inside the ECU "ASA", e.g. its maximum execution time [\(SPECIFIC PROPERTY Execution Time\)](#page-136-1).

<span id="page-96-1"></span>**7.5 ECU use case "Collect Timing Information of a SWE"**

<span id="page-96-4"></span>Goal In Context: Collect all relevant timing information of a selected SWE

Success End Condition: Timing Model is created and reflects all timing information

**Table 7.4: Characteristic Information of ECU UC "Collect Timing Information of a SW**

A systematic approach for this use case is depicted in figure [7.5.](#page-97-0) The following steps

1. The use case begins when the responsible [Software Architect](#page-22-2) begins the collection of timing information which is usually triggered by the request of the [ECU](#page-21-3)

2. The [Software Architect](#page-22-2) collects all available timing data for the specific SWE.

97 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

• Some estimation about previous and similar project, methods, see sec-

Brief Description: Collect all relevant timing information for a SWE

Precondition: Knowledge about basic functionality of the SWE

Failed End Condition: E.g. timing information cannot be collected Actor(s): [Software Architect,](#page-22-2) [Timing Engineer](#page-23-1)

Scope: SWE for a specific target

cycle.

scenario.

**Entity"**

<span id="page-96-3"></span>**7.5.2 Main Scenario**

[Integrator](#page-21-3)

tion [8.5](#page-137-0)

typically apply:

<span id="page-96-0"></span>**7.4.3 Alternative Scenario**

<span id="page-96-2"></span>**7.5.1 Characteristic Information**

Frequency: On request

Analysis and Design within the AUTOSAR

<span id="page-97-1"></span>• Runtime measurements on runnable level and below, methods, such as Processor-In-The-Loop Simulation (PIL) or Static Worst Case Execution

• Timing requirements for this SWE [\(Task "Collect Timing Requirements"\)](#page-154-2)

• The following methods can be used to collect relevant properties (e.g. [GENERIC PROPERTY Load,](#page-126-0) Interrupt Load, [SPECIFIC PROPERTY Ex-](#page-136-1)

3. The [Timing Engineer](#page-23-1) adds the retrieved timing data to timing model (part of [Task](#page-154-4)

4. The use-case ends with SWE timing information. The timing information will be

0..1

«input»

«input»

Timing Analysis Report

0..1

**Figure 7.5: SPEM process model for ECU use case "Collect Timing Information of a**

98 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

«output»

«output»

1

1

Functional Requirements SWE

Timing Requirements SWE

Time Analysis see section [8.5](#page-137-0)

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

["Create Timing Model"\)](#page-154-4).

Timing Model

**SWE"**

<span id="page-97-0"></span>1 «input»

1 «input»

Implementation

based on functional requirements, for instance

**–** Relations to safety-relevant requirements

[ecution Time,](#page-136-1) [GENERIC METHOD Determine Latency\)](#page-148-0)

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

Timing Model SWE

Create Timing Model (SWE)

1 «input» «output» 1

At step #2 of the main scenario the sub-steps can be carried out in arbitrary order or might be skipped. The justification for skipping can be missing information at this

<span id="page-98-1"></span>**7.6 ECU use case "Derive timing properties of an executable en-**

In section [7.4,](#page-93-0) the creation of a timing model is described. Collecting timing information is required in order to build up a timing model. Obtaining timing properties of an executable entity poses many challenges. The timing properties can be strongly influenced by the target platform and the compiler, which can make it difficult to reuse measurements. Additionally increasing complexity in CPU architectures make it difficult to measure or calculate the timing properties. E.g. features like branch prediction cause the same code to have varying runtimes or because of pipelining the instruction

Brief Description: Derive timing properties of an executable entity from a Timing Analysis Report (see table [9.11\)](#page-157-1).

Precondition: A working implementation containing the executable entity of in-

**Table 7.5: Characteristic Information of ECU UC "Derive timing properties of an exe-**

A systematic approach for this use case is depicted in figure [7.6.](#page-99-4) This use case typically

1. The use case begins when the responsible [Software Architect](#page-22-2) begins the collection of timing information. E.g. for the creation of a timing model of the ECU.

2. The [Software Architect](#page-22-2) determines the test conditions under which the required timing properties of the executable entity can be observed. E.g. for acquiring the

99 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Success End Condition: Timing properties of the executable entity have been obtained Failed End Condition: Timing properties cannot be derived from the Timing Analysis

order has to be considered when calculating the runtime.

<span id="page-98-4"></span>Goal In Context: Derive timing properties of an executable entity

Scope: Executable entity on a specific target platform

Report (see table [9.11\)](#page-157-1)

terest.

Actor(s): [Software Architect,](#page-22-2) [Timing Engineer](#page-23-1)

<span id="page-98-2"></span>**7.6.1 Characteristic Information**

Frequency: On request

<span id="page-98-0"></span>**7.5.3 Alternative #1 Scenario**

specific phase in time.

**tity"**

**cutable entity"**

<span id="page-98-3"></span>**7.6.2 Main Scenario**

consists of the following steps:

Analysis and Design within the AUTOSAR

Derive Timing Properties

<span id="page-99-6"></span>WCET of an executable entity, the [Software Architect](#page-22-2) needs to determine the test

3. The [Timing Engineer](#page-23-1) uses the test conditions to execute [Task "Perform](#page-156-1)

4. With the Timing Analysis Report (see table [9.11\)](#page-157-1) the [Software Architect](#page-22-2) can perform [Task "Derive Timing Properties"](#page-155-0) to obtain the timing properties of the exe-

Report

**Figure 7.6: SPEM process model for ECU use case "Derive timing properties of an exe-**

It may not be feasible to determine the test conditions under which the required timing properties can be observed. In this case it is an option to use Fuzzing during the timing analysis. This does not guaranty that the correct test conditions are meet and

In the early stages of development for a new target platform, the hardware or an emulator for the hardware may not be available. In this case an alternative platform can be used for the timing analysis and a correction factor can be applied to acquire estimates

In this use case the objective is that this system satisfies a given set of timing con-

100 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

the derived timing properties should only be seen as estimates.

<span id="page-99-2"></span>**7.7 ECU use case "Verification of Timing"**

<span id="page-99-5"></span>Goal In Context: Verify the timing of a defined system

straints, for example "from sensor to actuator".

<span id="page-99-3"></span>**7.7.1 Characteristic Information**

<span id="page-99-4"></span>«output» <sup>1</sup> «output» <sup>1</sup> <sup>1</sup> «input» <sup>1</sup> «input»

conditions, which cause the executable entity to execute its critical path.

[Implementation-Based Timing Analysis".](#page-156-1)

Implementation Timing Analysis

Perform Implementation-Based Timing Analysis

cutable entity.

<span id="page-99-0"></span>**7.6.3 Alternative Scenario 1**

<span id="page-99-1"></span>**7.6.4 Alternative Scenario 2**

of the timing properties.

**cutable entity"**

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

ECU Timing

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

Brief Description: Verify the timing to ensure the functionality of the system and that

• response time analysis • schedulability analysis

the system model granularity.

cess priorities

tion in chapter [6](#page-74-0)

satisfied.

Actor(s): [ECU Integrator,](#page-21-3) [Timing Engineer](#page-23-1)

<span id="page-100-0"></span>**7.7.2 Main Scenario**

typically apply:

system model.

Precondition: The following preconditions must be fulfilled to execute the described use-case on the level of ECU:

description is available.

of timing analysis are valid.

Success End Condition: Timing analysis indicates that the timing constraints are fulfilled in

Failed End Condition: Neither of the applied timing analysis methodologies indicate that

**Table 7.6: Characteristic Information of ECU UC "Verification of timing"**

A systematic approach for this use case is depicted in figure [7.7.](#page-101-1) The following steps

101 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Frequency: Whenever the decision has been taken to verify the timing of the

• runtime measurement comparison

e.g.:

can be:

Scope: ECU

Analysis and Design within the AUTOSAR

<span id="page-101-2"></span>1. The use-case begins with the decision to execute [Task "Perform Model-Based](#page-156-2) [Timing Analysis"](#page-156-2) or [Task "Perform Implementation-Based Timing Analysis"](#page-156-1) for a specific system. This is usually done after modifying the SWE behavior or

2. The [Timing Engineer](#page-23-1) of the UC conducts timing analysis as described in sec-

3. The [Timing Engineerr](#page-23-1) executes the [Task "Verify Timing"](#page-156-3) and concludes whether all timing constraints are fulfilled (e.g [GENERIC PROPERTY Load,](#page-126-0) [SPECIFIC](#page-136-1) [PROPERTY Execution Time,](#page-136-1) [GENERIC METHOD Determine Latency,](#page-148-0) Interrupt

4. If all constraints are fulfilled, the [ECU Integrator](#page-21-3) approves the work products as

• the Timing Analysis Report (see table [Work Products\)](#page-157-1)

«output»

«output»

1

1

• the Timing Model and Timing Requirements Document (TIMEX extract) (see

In case at least one constraint is violated, the typical procedure is described in

1

«input»

Timing Requirements

**Figure 7.7: SPEM process model for ECU use-case "Verification of Timing"**

Whenever an ECU shows sporadic system crashes, data inconsistencies or unexpected overload scenarios, delays or jitters, a timing issue could be the cause of the problem. Tracking the problem down with conventional debug methods can be very painful and time consuming. This is also true even if a certain problem is very obvi-

Before any problem can be *solved*, it has to be understood. This is what timing debugging is about: understanding a timing problem that is present on a real ECU. Once

102 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Verify Timing

1..\* 1 «input»

Timing Analysis Report Timing Verification Report

«output»

changing the system configuration.

Load) or at least one is violated.

valid. Approved work products are:

table [Work Products\)](#page-157-1)

[ECU use case "Debug Timing".](#page-101-0)

Perform Implementation-Based Timing Analysis

> <span id="page-101-1"></span>Perform Model-Based Timing Analysis

<span id="page-101-0"></span>**7.8 ECU use case "Debug Timing"**

tion [8.5](#page-137-0)

Implementation

1 «input»

1 «input»

ously related to timing.

Timing Model

Analysis and Design within the AUTOSAR

the problem is understood, the solution finding and solving follows, see section [7.9](#page-104-0) [ECU use case "Optimize Timing of an ECU"](#page-104-0) on page [105.](#page-104-0) This use case focuses on debugging the timing of a single ECU, e.g. the ASA shown in figure [7.1](#page-90-0) on page [91.](#page-90-0)

<span id="page-102-2"></span>Goal In Context: Understand a (timing) problem and isolate the cause of the prob-

Brief Description: Using dedicated timing debugging methods (see chapter [8\)](#page-112-0), de-

Success End Condition: Problem understood, cause of the problem isolated. Artifacts: set

• problem not understood or

**Table 7.7: Characteristic Information of ECU UC "Debug Timing"**

A systematic approach for this use case is depicted in figure [7.8.](#page-103-0) The following steps

1. The use case begins when the [ECU Integrator](#page-21-3) is confronted with a timing problem or a problem that directly affects the timing behavior on a real ECU [\(Task "Create](#page-154-3)

2. The [Test Engineer](#page-23-2) set up a test environment in which timing debugging can take

103 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

(a) If the failure cause can be provoked in a reliable manner use the real system

• Obtain as much information about the environment and circumstances of the timing problem from the original reporter, e.g. log files, telemetry,

describing the problem, e.g. schedule traces

• problem is not caused by faulty timing or

ous occurrences not sufficiently analyzable.

Frequency: Whenever a not trivial problem is detected in the ECU.

Actor(s): [Timing Engineer,](#page-23-1) [ECU Integrator,](#page-21-3) [Test Engineer](#page-23-2)

bug a problem and find out, if it is a timing problem. If so, track down the cause of the problem so that it is completely understood. This makes solving the problem possible in a next step.

of test conditions that can reproduce the problem, documentation

• problem is not reproducible or based on the data of previ-

<span id="page-102-0"></span>**7.8.1 Characteristic Information**

Scope: ECU

Failed End Condition:

<span id="page-102-1"></span>**7.8.2 Main Scenario**

[Implementation"\)](#page-154-3).

for timing debugging (step [4\)](#page-103-1).

HW and SW data sheets.

(b) If it can't an iterative approach is necessary:

typically apply:

place.

Precondition: A running system

lem.

Analysis and Design within the AUTOSAR

• Build a test setup and define the set of test conditions based on this

• Run tests to provoke the failure cause. If this succeeds, continue with

• If the failure cause could not (yet) be provoked, get more information

• Analyze and minimize the differences between your test setup and the

• If time, money or other budgets for the analysis are depleted exit the use case and either report 'could not reproduce (CNR)' or continue with

• Otherwise continue with step 'Run tests to provoke the failure cause'.

<span id="page-103-2"></span>3. If the iterative approach fails but CNR is not accepted by one or more stakeholders create theoretical failure models using the data of previous occurrences [\(Task](#page-156-1) ["Perform Implementation-Based Timing Analysis"\)](#page-156-1) and techniques like Ishikawa diagrams (also called fishbone diagrams). This approach incurs a huge amount of work and little focus on the (as yet unknown) failure cause. It should be con-

<span id="page-103-1"></span>4. The [Timing Engineer](#page-23-1) and [ECU Integrator](#page-21-3) debug and analyze the timing behavior to identify the cause of the problem. Dedicated timing analysis methods (e.g. trace-based, see [Task "Perform Implementation-Based Timing Analysis"\)](#page-156-1)

6. In a next step, the problem can be fixed using the set of test conditions that can

Timing Analysis Report

*(from UC Timing Analysis for ECU)*

«ecu» **Optimize timing of an ECU**

reproduce the failure (see [ECU use case "Optimize Timing of an ECU"\)](#page-104-0).

«output» 1

**Figure 7.8: SPEM process model for ECU use case "Debug Timing"**

104 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

real environment in which the timing problem occured.

information.

from the original reporter.

step [3](#page-103-2) (not recommended).

sidered a last resort if CNR is not acceptable.

and section [8.5\)](#page-137-0) can be used for this purpose.

Perform Implementation-Based Timing Analysis

modify the conditions for timing analysis until timing problem can be observed

5. Isolate the problem.

Implementation

Set of Test Conditions

<span id="page-103-0"></span>1

1 «input»

«input»

step [4.](#page-103-1)

Analysis and Design within the AUTOSAR

<span id="page-104-3"></span><span id="page-104-0"></span>**7.9 ECU use case "Optimize Timing of an ECU"**

have been identified and now need to be patched.

Different performance key indicators are possible:

• reduce number of scheduling interrupts

load)

[Code".](#page-107-0)

• reduce waiting times

See also chapter timing properties [8.](#page-112-0)

<span id="page-104-1"></span>**7.9.1 Characteristic Information**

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

Sub-use-case(s): [ECU use case "Optimize Scheduling"](#page-106-0) and [ECU use case "Optimize](#page-107-0)

<span id="page-104-2"></span>Goal In Context: Remove timing violations (optimize resource consumption, data

Brief Description: Based on timing requirements, while taking all timing constraints

Frequency: Whenever a timing violation is detected in the ECU, an additional

Precondition: A running system and/or ideally a useful system description

105 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

consistency, reduce jitter,..) or minimize resource consumption

into account the overall timing architecture for an ECU is opti-

functionality is added/expected or existing functionality is modi-

Analysis and Design within the AUTOSAR

quirements (even with additional functionality if applicable). Arti-

<span id="page-105-1"></span>Success End Condition: Found a better solution which fulfills all timing and resource re-

• Updated Timing model

• New Schedule

• Optimized code

• New memory layout

• New compiler options

• New code generator options

**Table 7.8: Characteristic Information of ECU UC "Optimize Timing of an ECU"**

A systematic approach for this use case is depicted in figure [7.9.](#page-106-3) The following steps

1. The use case begins when the [ECU Integrator](#page-21-3) becomes aware of timing violations or the need to add more functionality into an already heavily loaded system. This can be conducted after executing [Task "Perform Implementation-Based Tim-](#page-156-1)

2. Analyze the current system (verify the timing of the system, see [ECU use case](#page-101-0) ["Debug Timing"\)](#page-101-0) and find hot-spots . These are situations in the schedule, where either timing requirements or resource consumption constraints are violated al-

4. Analysis of available options in order to relax the hot-spots. These options can include modification of the scheduling configuration by [ECU use case "Optimize](#page-106-0) [Scheduling"](#page-106-0) and/or code optimization in [ECU use case "Optimize Code".](#page-107-0) For

5. The [ECU Integrator](#page-21-3) performs a trade-off analysis to weight the different possibil-

6. The [ECU Integrator](#page-21-3) decides for a modification and changes the timing-model/the

7. The [Timing Engineer](#page-23-1) validates the timing of the ECU by doing [Task "Verify Timing"](#page-156-3)

106 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

ities for the optimization of the timing and its impact on the system

facts:

Actor(s): [Timing Engineer,](#page-23-1) [ECU Integrator](#page-21-3)

Failed End Condition: No solution found

[ing Analysis"](#page-156-1) and [Task "Verify Timing".](#page-156-3)

ready or would be if more load was added.

3. Definition of the optimization goal(s) on a per hot-spot basis.

each option, continue with the corresponding use case.

<span id="page-105-0"></span>**7.9.2 Main Scenario**

code of the system.

8. Verification against optimization goal

typically apply:

Analysis and Design within the AUTOSAR

Verify Timing

**Figure 7.9: SPEM process model for ECU use-case "Optimize Timing of an ECU"**

The main idea behind this use case is the optimization of an existing schedule of a working ECU with a defined goal such as "remove local overload" or "reduce response

Brief Description: Find a modified schedule configuration which fulfills the goal with-

Frequency: Whenever a timing violation is detected in the ECU, an additional

Precondition: A running system and/or ideally a useful system description

Success End Condition: Found a modified schedule configuration which fulfills the goal

• Updated Timing model

**Table 7.9: Characteristic Information of ECU UC "Optimize Scheduling"**

107 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

without causing new timing violations. Artifacts:

out causing new timing violations or violates resource constraints

functionality is added/expected or existing functionality is modi-

• New Schedule, better than the original schedules with respect to a specific timing properties, see chapter [8.4](#page-125-0)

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

<span id="page-106-0"></span>**7.10 ECU use case "Optimize Scheduling"**

<span id="page-106-4"></span>Goal In Context: Fulfill predefined optimization goal

fied

Actor(s): [Timing Engineer,](#page-23-1) [ECU Integrator](#page-21-3)

This use-case typically consists of the following steps:

Failed End Condition: No solution found

<span id="page-106-2"></span>**7.10.2 Main Scenario**

(timing-model)

1

1

Timing Requirements «input»

1

Perform Implementation-Based Timing Analysis

<span id="page-106-3"></span>Perform Model-Based

<span id="page-106-1"></span>**7.10.1 Characteristic Information**

Scope: ECU

«output»

«output»

Timing Analysis Timing Model

1 «input»

time of task xyz".

1

1 «input»

Implementation

<span id="page-106-5"></span>1

Analysis and Design within the AUTOSAR

Create Implementation

Create Timing Model

Timing Model (optimized)

«output» 1

«output» 1

Implementation (optimized)

<span id="page-107-3"></span>1. The use-case begins when the [ECU Integrator](#page-21-3) is confronted with a certain opti-

2. Analysis of available options. Depending on the platform different options to mod-

• For CP e.g. modification of the runnable to task mapping, the runnable sequence/order inside tasks, the allocation of task to different cores, the partitioning of tasks into smaller entities for load balancing, the change of

• For AP e.g. the constrains in the Execution Manifest for a Thread can be relaxed to give the Scheduler more freedom on using the computational resources or add additional constrains to the Execution Manifest to guaranty computational resources for a Thread to achieve a desired response time. For multi-threaded Applications adjusting the scheduling may require

3. The [ECU Integrator](#page-21-3) performs a trade-off analysis to weight the different possibilities for the optimization of the schedule and its impact on the system [\(Task "Verify](#page-156-3)

4. The [ECU Integrator](#page-21-3) decides for a solution and modifies the timing-model/code of

5. The [Timing Engineer](#page-23-1) verifies the timing of the ECU by conducting response time analysis, scheduling analysis or measurements [\(Task "Perform Model-Based](#page-156-2) [Timing Analysis"](#page-156-2) or [Task "Perform Implementation-Based Timing Analysis"\)](#page-156-1)

Since the code and the deployment of code has a huge impact on timing, different optimization activities can be performed. The scope of the optimization can be different (memory, run-time, safety, re-usability, easy to understand, etc.), however in the scope of this document, the optimization scope is limited to timing effects. But it has to take into account, that such timing optimization influence other aspects of the system, such as memory or re-usability and that such optimization is constrained by safety or security

<span id="page-107-2"></span>Goal In Context: Optimize the code with respect to timing. Typically: minimize the WCET, the average execution time or both. Brief Description: Based on timing requirements optimize the overall timing archi-

108 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

tecture for an ECU

6. Verification against optimization goal [\(Task "Verify Timing"\)](#page-156-3)

mization goal regarding the scheduling

priorities/offsets/recurrences of tasks

to change its implementation.

<span id="page-107-0"></span>**7.11 ECU use case "Optimize Code"**

<span id="page-107-1"></span>**7.11.1 Characteristic Information**

[Timing"\)](#page-156-3)

aspects

the system.

ify the scheduling are available:

Analysis and Design within the AUTOSAR

Scope: ECU

Failed End Condition: No solution found

This use-case typically consists of the following steps:

of time spent time spend in an Exclusive Area.

implementing a different algorithm

represented by one or more SWEs.

<span id="page-108-2"></span>**7.12.1 Characteristic Information**

<span id="page-108-0"></span>**7.11.2 Main Scenario**

Frequency: Whenever a timing optimization in the ECU is needed.

• Optimized code

Actor(s): [Software Component Developer,](#page-22-3) [Timing Engineer](#page-23-1)

or [Task "Perform Implementation-Based Timing Analysis"](#page-156-1)

4. Modification, pick at least one of the options and implement it

5. Verification of the functional behavior, e.g. run unit test

[form Implementation-Based Timing Analysis"](#page-156-1)

<span id="page-108-1"></span>**7.12 ECU use case "Integrate a new function"**

• New memory layout

• New compiler options

the target platform)

Precondition: Code available (ideally compilable, linkable and executable on

• New code generator options

**Table 7.10: Characteristic Information of ECU UC "Optimize Code"**

1. The use case begins when the [Software Component Developer](#page-22-3) determines to optimize a certain code fragment (a schedulable entity, a function or part of a function) usually after doing either [Task "Perform Model-Based Timing Analysis"](#page-156-2)

2. Definition of optimization goals, e.g. reduction of core execution time or reduction

3. Analysis of available options, e.g. different compiler options, code refactoring or

6. The [Timing Engineer](#page-23-1) verifies the timing optimization goal by executing [Task "Per-](#page-156-1)

The use case describes the integration of a new function on to an ECU, with a focus on the timing aspect of the integration. For a general description of the ECU integration use case refer to AUTOSAR Methodology [\[1\]](#page-9-0) or Methodology for Adaptive Platform [\[14\]](#page-9-13) respectively. A new function may be fully or partially implemented on an ECU and

109 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Success End Condition: Found a better code with respect to timing. Possible artifacts:

Analysis and Design within the AUTOSAR

ing timing constrains and fulfilling timing constrains of the new

as starting point. The SWE implementing the new function are available, with all input data required for SWE integration according to AUTOSAR Methodology [\[1\]](#page-9-0) or Methodology for Adaptive Platform [\[14\]](#page-9-13). The ECU Timing (see table [9.11\)](#page-157-1) information in-

<span id="page-109-1"></span>Goal In Context: Integrate a new function on to an ECU while maintaining exist-

Brief Description: A new function is integrate on to the ECU, while taking all timing

Precondition: The current working implementation or timing model of the ECU

cluding the new function is available. Success End Condition: The new function is fully integrated and the timing requirements

Failed End Condition: The new function cannot be integrated without violating at least

**Table 7.11: Characteristic Information of ECU UC "Integrate a new function"**

A systematic approach for this use case is depicted in figure [7.10.](#page-111-0) This use-case

1. The [ECU Integrator](#page-21-3) checks the required input for availability and completeness

period is a common denominator for the other runnables.

• For CP: The integration shall be performed as described in AUTOSAR Methodology [\[1\]](#page-9-0) (e.g. configuration of BSW to fulfil SW-C service needs, mapping SW-C to a partition according to ASIL classification). For the timing behavior the main focus during integration is definition of task and their scheduling and the mapping of the runnables to these tasks. For the runnable mapping the [ECU Integrator](#page-21-3) shall consider the priority of time critical runnables, event chains between runnables, runtime of the tasks and grouping of runnables with the same period or periods where the shortest

• For AP: The integartion shall be performed as described in Methodology for Adaptive Platform [\[14\]](#page-9-13) (e.g. perform communication and diagnostic mapping, if required by the new function, update the Execution Manifest to include the new Adaptive Executables or update Function Group definitions to

3. Analysis of the system with the new function and verification of the timing constraints. For this the [Timing Engineer](#page-23-1) needs to perform the task [Task "Perform](#page-156-2) [Model-Based Timing Analysis"](#page-156-2) or [Task "Perform Implementation-Based Timing](#page-156-1)

110 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

constraints into account.

Frequency: Every time a new feature or vehicle function is added.

function.

are satisfied.

Actor(s): [ECU Integrator,](#page-21-3) [Timing Engineer](#page-23-1)

and gets a quick overview on the integration items.

2. Integrate implementation of new function:

include the new Function)

[Analysis"](#page-156-1) followed by [Task "Verify Timing"](#page-156-3)

one timing requirement.

Scope: ECU

<span id="page-109-0"></span>**7.12.2 Main Scenario**

typically consists of the following steps:

Analysis and Design within the AUTOSAR

<span id="page-110-0"></span>(a) Analyze the load on the CPU core(s) of the ECU. For a specific scenario and time frame, the CPU load shall not exceed a predefined limit. The output of the analysis is the timing property [GENERIC PROPERTY Load](#page-126-0) obtained

(b) Analyze the latency for time critical event chains. The response times for event chains from an input event (e.g. sensor measurement or frame reception) to an output event (e.g. frame transmission or actuator control) [GENERIC PROPERTY Latency](#page-129-0) are obtained with the timing method [GENERIC METHOD Determine Latency.](#page-148-0) The values of the timing properties are compared to the defined requirements. It can be useful to compare the results to the previous timing properties. This can help to understand the impact of the changes and help with future decisions, if additional optimiza-

(c) Analyze the jitter of periodic schedulable entities requiring accurate cycle

(a) From Timing Analysis Report (see table [9.11\)](#page-157-1) hot spots can be identified

(b) Based on the identified hot spots possible improvements to the scheduling

(c) The [ECU Integrator](#page-21-3) performs a trade-off analysis , to weight the different possibilities for the optimization of the timing and its impact on the ECU.

(d) The [Timing Engineer](#page-23-1) then verifies if the ECU meets all timing requirements

5. If it is not possible to create a scheduling that fulfils the timing requirements, an optimization of the code by the [Software Component Developer](#page-22-3) or remapping of the SWEs by the [Function Architect](#page-21-2) can provide a solution. Afterwards a new

111 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

4. If the timing verification failed, multiple iterations on optimizing the scheduling can

with the timing method [GENERIC METHOD Determine Load.](#page-143-0)

tion steps are required.

and the optimization goals can be defined.

integration attempt can be started by the [ECU Integrator.](#page-21-3)

timing.

be performed.

can be derived.

after updating the scheduling.

Analysis and Design within the AUTOSAR

Timing Analysis Report

«output» 1

Timing Requirements 1

1..\*

«input»

«input»

<span id="page-111-0"></span>Create Timing Model

Timing Model (updated)

«output» 1

«output» 1

0..1

0..1

«input»

«input»

Implementation (updated)

> Perform Timing Analysis

**Figure 7.10: SPEM process model for ECU use-case "Integrate a new function"**

112 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

function. Additional optimization

Timing Model (existing)

Implementation (existing)

0..1 «input»

«input»

0..1 «input»

«input»

Functional Requirements 1

Create Implementation

Requirementsfor the new

Analysis and Design within the AUTOSAR

Verify Timing

iterations may be required until timing requirements are fulfilled.

Development Process AUTOSAR FO R22-11

«output» 1

Timing Verification Report

<span id="page-112-0"></span>**8 Properties and Methods for Timing Analysis**

steps "timing related tasks" and outline them in more detail in Section [9.1.](#page-154-1)

pleted in less than 10ms) during the timing task [Task "Verify Timing".](#page-156-3)

solve this task, i.e. through simulation or static analysis.

This section describes the general relations between timing use-cases (see chapters [4,](#page-45-0) [5,](#page-60-0) [6](#page-74-0) and [7\)](#page-89-0) and timing tasks [\(9\)](#page-154-0). The timing properties and the timing methods are

The timing use-cases (for example [section](#page-80-1) [6.4\)](#page-80-1) presented in the former chapters (related to function level, ECU, network, or end-to-end views) usually consist of several smaller steps (listed under "main scenario" in each use case). Some of these steps are fundamentally related to timing and reappear in several use cases. We call these

One particularly important timing-related task is *Perform Timing Analysis*, which can be performed based on the design configuration (as in [Task "Perform Model-Based Timing](#page-156-2) [Analysis"\)](#page-156-2) or based on an observation of the actual implementation (as in [Task "Per](#page-156-1)[form Implementation-Based Timing Analysis"\)](#page-156-1). These timing related task can again comprise a "timing method" (see Section [8.5,](#page-137-0) which specifies in more detail how to

The inputs (e.g. "the communication matrix" or "measured core execution times") for the timing methods arise from the system specification or from observing the real system. Some of the methods deliver timing properties as an output (e.g. "worst case response time of the transmitted message") which can be evaluated against timing constraints (for example the function may require that the frame transmission is com-

Important, but out of scope in this document is the implementation of timing methods and timing properties in tools. The approach and the timing terminology are illustrated

Also important, but out of scope in this document is the concept of Logical Execution Time (LET). If an application uses the LET paradigm, each Executable Entity - which shall execute within a LET interval - has to be mapped with help of TIMEX [\[2\]](#page-9-1) correspondingly. Further, timing analysis techniques have to be employed to ensure that all Executable Entities - which are mapped to a LET interval - terminate within the LET

113 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-112-1"></span>**8.1 General Introduction**

specified in details in this chapter.

in Figure [8.1](#page-113-0) and [8.2.](#page-113-1)

interval.

Analysis and Design within the AUTOSAR

**Timing Report**

produced work product

> the *Load* of the CAN segment

> > Timing Verification Report

Task "Verify Timing"

Timing Requirements

Use Case

Timing Task: **Perform Timing Analysis** (for a CAN bus)

Timing Method 1 Timing Method 2

<span id="page-113-0"></span>**Figure 8.1: Illustration of hierarchy between use cases, timing properties, and timing**

Option1: Derive the *Load* by measuring on bus

Inputs

**Timing Model** containing size and cycle time of all

required work product

Analysis

Analysis Target

Trace

Task "Perform Timing Analysis" Work Product: "Timing Report"

**Figure 8.2: The interplay between different timing methods, timing properties and con-**

114 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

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

Task

Preceding task, e.g. **Create Timing Model** by collecting cycle time and size for all signals

**methods (and related sections).**

Timing Model

Imple mentation

<span id="page-113-1"></span>Inputs to Timing Task

**straints**

\* size and cycle time of all frames. \* Parameters of load definition

Use-case: Assess the quality of a network configuration

Chapters "Use-cases" (Ch. 5, 6, and 7)

Chapter "Properties & Methods for Timing Analysis" (Ch. 8)

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

Task

Succeeding Task, e.g. **Verify Timing** by comparing the *Load* to a *constraint* such as 80%

<span id="page-114-2"></span>**8.1.1 AUTOSAR Classic Platform Operating System**

AUTOSAR OS uses the scheduling concept as defined by OSEK (see "Operating System Specification 2.2.3" for details). OSEK defines task-states for two different conformance classes, BCC (Basic Conformance Class) and ECC (Extended Conformance

<span id="page-114-3"></span>**Figure 8.3: Task states and transitions as defined by AUTOSAR OS BCC**

<span id="page-114-4"></span>**Figure 8.4: Task states and transitions as defined by AUTOSAR OS ECC**

Figure [8.5](#page-115-0) shows the principle timing parameters of a task that determine its real-time behavior within a system and table [8.1.1.2](#page-115-0) defines the symbols used. Note that the color used to indicate a task's current state at a given point in time corresponds to the

115 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Class). The corresponding task-state diagrams are shown in figures [8.3](#page-114-3) and [8.4.](#page-114-4)

<span id="page-114-0"></span>**8.1.1.1 OSEK/AUTOSAR CP OS task states**

<span id="page-114-1"></span>**8.1.1.2 Timing parameters**

color used for this state in figure [8.4.](#page-114-4)

Analysis and Design within the AUTOSAR

**Figure 8.5: Timing parameters visualised in a trace (all related to TASK B)**

3 GET gross execution time execution time including all preemp-

6 DT delta time from start to start ("measured period") 7 PER period from activation to activation (period not

8 ST slack time "remaining" run-time: from termination

9 NST net slack time "potential additional" run-time: the ST

10 JIT jitter deviation of delta time from period *(not*

11 PRE Preemption time time a task is preemted by higher pri-

12 CPU CPU load fraction of CPU time spent non-

**Timing information**

116 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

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

<span id="page-115-0"></span>**ID Abr. Name Description**

(computation time)

2 CET core execution time

1 IPT initial pending time from activation to start

Analysis and Design within the AUTOSAR

**8.1.1.3 Comments on AUTOSAR OS ECC**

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

<span id="page-116-0"></span><sup>1</sup> TASK(Main\_Task)

<sup>5</sup> for(;;)

<sup>3</sup> EventMaskType ev;

<sup>10</sup> (void)GetEvent(Main\_Task, &ev);

<sup>17</sup> CanNm\_MainFunction(); <sup>18</sup> CanSM\_MainFunction();

<sup>23</sup> CanTp\_MainFunction(); <sup>24</sup> CanXcp\_MainFunction();

Typically, AUTOSAR OS tasks get started and then terminate at some point in time. This is absolutely mandatory for tasks of the AUTOSAR OS basic conformance class (BCC) and should also be the case for AUTOSAR OS extended conformance class

However, there *are* set-ups with tasks that do *not* terminate but rather loop, using WaitEvent for scheduling. This is often true for RTE tasks being generated by the RTE configuration environment. See listing [8.1](#page-116-0) for an example. Rather than having two periodical BCC tasks – e.g. Main\_Task\_5ms calling CanTp\_MainFunction and CanXcp\_MainFunction as well as Main\_Task\_10ms calling CanNm\_MainFunction and CanSM\_MainFunction – the RTE configurator generates a non terminating ECC task and adds a second level of scheduling being controlled by WaitEvent and SetEvent.

<sup>7</sup> (void)WaitEvent( Rte\_Ev\_Cyclic2\_Main\_Task\_0\_10ms | <sup>8</sup> Rte\_Ev\_Cyclic2\_Main\_Task\_0\_5ms );

<sup>12</sup> (void)ClearEvent(ev & ( Rte\_Ev\_Cyclic2\_Main\_Task\_0\_10ms |

<sup>13</sup> Rte\_Ev\_Cyclic2\_Main\_Task\_0\_5ms ));

<sup>15</sup> if ((ev & Rte\_Ev\_Cyclic2\_Main\_Task\_0\_10ms) != (EventMaskType)0)

<sup>21</sup> if ((ev & Rte\_Ev\_Cyclic2\_Main\_Task\_0\_5ms) != (EventMaskType)0)

**Listing 8.1: Non terminating ECC task using events for scheduling**

We will not elaborate on all the disadvantages of this approach at this point but we have to address non-terminating ECC tasks and allow timing analysis also for this case. The previous definition of the CET e.g. fails. For terminating tasks (BCC as well as ECC), the CET was defined as the sum of all "running" states between the start and the termination of the task. Obviously, the CET becomes infinite if the task does not

117 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Analysis and Design within the AUTOSAR

Figure [8.6](#page-117-0) resembles figure [8.5](#page-115-0) but now Task B is a non-terminating ECC task. Whoever implemented the task would expect the timing properties to be computed for one "round" of the endless-loop. The gap between two subsequent rounds reflects a pseudo suspended state for Task B and thus is visualized with transparency added

Since the loop might include the usage of "regular" events, we now have to distinguish such "regular" events and their corresponding WaitEvent call from the events used for

<span id="page-117-0"></span>**Figure 8.6: Timing parameters related to TASK B (here a non-terminating ECC task)**

Listing [8.2](#page-117-1) is derived from listing [8.1.](#page-116-0) Comments have been added for explanation and to indicate when the task changes its state. Additionally, the task now also has a "regular" event Can\_Ev\_TriggerSM\_Main\_Task. The scheduling situation shown in

<sup>8</sup> // Task "ends" here (in fact it will switch to waiting) <sup>9</sup> // the following WaitEvent call is a "scheduling" WaitEvent

118 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

to the waiting state in figure [8.6.](#page-117-0)

figure [8.6](#page-117-0) corresponds to listing [8.2.](#page-117-1)

<sup>6</sup> for(;;) // non-terminating ECC task

<sup>3</sup> // Task starts here <sup>4</sup> EventMaskType ev;

<span id="page-117-1"></span><sup>1</sup> TASK(Main\_Task)

<sup>2</sup> {

<sup>7</sup> {

5

scheduling and *their* corresponding WaitEvent call.

Analysis and Design within the AUTOSAR

 (void)WaitEvent( Rte\_Ev\_Cyclic2\_Main\_Task\_0\_10ms | Rte\_Ev\_Cyclic2\_Main\_Task\_0\_5ms ); // Task "starts" here again (in fact it returned from waiting)

 (void)ClearEvent(ev & ( Rte\_Ev\_Cyclic2\_Main\_Task\_0\_10ms | Rte\_Ev\_Cyclic2\_Main\_Task\_0\_5ms | Can\_Ev\_TriggerSM\_Main\_Task ));

// the following WaitEvent call is a "regular" WaitEvent

(void)WaitEvent( Can\_Ev\_TriggerSM\_Main\_Task );

if ((ev & Rte\_Ev\_Cyclic2\_Main\_Task\_0\_10ms) != (EventMaskType)0)

if ((ev & Rte\_Ev\_Cyclic2\_Main\_Task\_0\_5ms) != (EventMaskType)0)

**Listing 8.2: Non terminating ECC task using events for scheduling**

// the following WaitEvent call is a "regular" WaitEvent

**Listing 8.3: Recommended configuration using a separate task per period**

In order to avoid repeating similar definition of timing properties and methods in the following sections, this document follows a generic approach. Timing properties are

119 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

(void)WaitEvent( Can\_Ev\_TriggerSM\_Main\_Task );

<span id="page-118-0"></span>**8.2 A Simple Grammar of Timing Properties**

The recommended task configuration for the same set-up is shown in listing [8.3.](#page-118-1) For each period – here 5ms and 10ms – it uses a dedicated task. Whenever possible, the

(void)GetEvent(Main\_Task, &ev);

CanNm\_MainFunction();

CanSM\_MainFunction();

 CanTp\_MainFunction(); CanXcp\_MainFunction();

<span id="page-118-1"></span>task should be a BCC1 task. All tasks terminate.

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

Analysis and Design within the AUTOSAR

<span id="page-119-2"></span>described with supporting placeholders, such as for example "<schedulable>" and "<resource>". A "<resource>" can be e.g. a "CPU" or a "CAN bus", and a "<schedulable>" can be e.g. the corresponding "RunnableEntity", "BswSchedulableEntity" or

Not all combinations of such terms lead to relevant/valid definitions. Therefore the actual instances are listed with the definitions. For reasons of practicality, the document however presently does not formalize the placeholder structure into a complete and

<Resources> are needed to execute <schedulables>. They can schedule between several <schedulables> over time, based on an online or offline scheduling scheme. <Resources> have the capability to compute, store, transmit or receive information.

<Resources> can be divided in two categories: <unary resources>, which can execute only one <schedulable> at any given time and <multi resources> which can execute

A <schedulable> computes, stores, or transmits information on a <resource>. In order

**<Unary Resource> Allowed <Schedulable>**

<span id="page-119-0"></span>to make progress it must be assigned the <resource> in the scheduling process.

CAN bus segment CAN frame Single-Core CPU Task and ISR FlexRay Segment FlexRay frame Ethernet Link Ethernet message

LIN bus LIN frame

Switched Ethernet-Network Ethernet message Multi-Core CPU Task and ISR

**Table 8.1: Resource Overview**

**Note: <Multi Resources> are not covered by any of the present definitions in the**

The timing of a schedulable is defined by its <activate> and its <terminate> events. The <activate> is the moment in time at which the <schedulable> becomes ready to perform its operation, and the <terminate> is the moment in time when it is finished.

A <schedulable> may contain <subschedulables> to differentiate between different op-

OS-Function RunnableEntity, BswSchedulableEntity

120 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

**<Schedulable> Allowed <Subschedulable>** Processor Task (equivalent: ISR) Runnable, BSW function

CAN frame PDU, Signal

consistent grammar (but such refinement may be possible in future releases).

**8.2.0.1 Resources and Schedulables**

multiple <schedulables> in parallel.

**<Resource>**

**<Multi Resource>**

"frame".

**document.**

<span id="page-119-1"></span>erations.

Analysis and Design within the AUTOSAR

<span id="page-120-3"></span>FlexRay frame PDU, Signal Ethernet Parameters

<span id="page-120-1"></span>between the following methods (see for more details in [section](#page-137-0) [8.5](#page-137-0) :

**<TimingMethod>** Explanation

**8.2.0.2 Method of Derivation**

<span id="page-120-0"></span>**8.2.0.3 Statistical Qualifier**

and to derivation of the distribution and its momenta.

Analysis Best-Case

Simulation / Measurement

<span id="page-120-2"></span>For this reason, the following <Statistical Qualifiers> are introduced:

Worst-Case

**Table 8.2: Allowed Schedulable**

The different timing properties can be derived with various methods, while not every property can be properly derived with every method (but often approximated). For example, during simulation, the message load can be observed, but it is difficult to derive the real worst-case latency. For the purpose of this document, we differentiate

Analysis Computation or theoretical estimation

Simulation Simulation of a system to determine

of the timing property Measurement Measurement of a target to determine

of the timing property

**Table 8.3: Method of Derivation**

Many timing properties can be tailored to different <Statistical Qualifiers>. For example, one may be interested in the average latency of a message in one case and in the maximum latency in another (for example if it is a time critical message as e.g. the total time in the active steering example). Base to do this is to determine the temporal development of the latency over the time by means of e.g. the simulation and to derive the relevant quantities like the average latency. This can be more generalized to the determination of the temporal development of an arbitrary quantity ("'x-over-Time"')

Method **<Statistical Qualifier> <Statistical Qualifier>**

Distribution / X-over-time Minimum

**Table 8.4: Different Types of Timing Methods and the resulting Statistical Qualifiers**

121 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

derived quantity

Standard deviation

Maximum Average

of the value of the timing property

the temporal development of the value

the temporal development of the value

Analysis and Design within the AUTOSAR

The x-over-time and the distribution depend on the related timing method, the input parameters and the boundary conditions. In contrast, the analysis approach delivers the timing property as a single value (e.g. worst-case). The (best-)worst-case denotes the state of the system with the (minimum) maximum system requirement, sometimes overestimated by the applied algorithm. However, the (minimum) maximum represents

<span id="page-121-1"></span>Finally, in accordance with the definition in TIMEX, the actual value of the timing property can be interpreted as a requirement (a priori to an analysis) or the worst-case can be regarded as a guarantee for the system specification (a posteriori to an analysis).

> **<ConstraintType>** Requirement Guarantee

**Table 8.5: ConstraintType**

Figure [8.7](#page-122-1) sketches the interplay between the value of the timing property (and its development over time and its distribution) and the constraints. The value of the timing property results from the timing method. Some of the Statistical Qualifiers are indicated on the left hand side of the distribution. Here, the guarantee results from the worst case analysis of the timing property of interest (in more general case defined in the performance specification) whereas the external requirement (defined in the re-

122 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

quirement specification) for this timing property cannot be fulfilled in this case.

the actual observed value of the timing property here in this context.

<span id="page-121-0"></span>**8.2.0.4 Constraint Type**

Analysis and Design within the AUTOSAR

Frequency

BC

Time

<span id="page-122-4"></span>In order to define properties for the CAN bus the following definitions are used:

Header Standard addressing CAN 19 bit

Payload CAN 0..8 byte

Stuff bits Standard addressing CAN 0..19 bit

Footer CAN 25 bit

Inter frame space CAN/CAN-FD 3 bit

<span id="page-122-3"></span>Thus,the general CAN properties and parameters are given by:

**Table 8.6: Definition length parameter for a CAN**

Summing up all parameters together yields the frame length/time (lframe/tframe).

Scheduling Static Priority Non-Preemptive Activation Periodic and/or event triggered

123 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

A CAN frame consists of

Extended addressing CAN 37 bit Standard addressing CAN-FD 22 bit

CAN-FD 0..64 byte

Extended addressing CAN 0..25 bit Standard addressing CAN-FD 0..140 bit

CAN-FD 35 bit

**mentation does not fulfill the requirement.**

<span id="page-122-0"></span>**8.2.1 Protocol Specifica**

<span id="page-122-2"></span>**8.2.1.1 CAN**

<span id="page-122-1"></span>**Figure 8.7: The figure illustrates the relation between the timing method, the timing property, the constraint and qualifiers (see text for more details). Here, the actual imple-**

MIN

WC

**Property over Time Frequency Property**

MAX

AVERAGE

Timing Method

Value Timing Property Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

Requirement

Constraint

Guarantee

CAN-FD 1..10 MBaud

Standard CAN-FD 62..678 bit

ID (priority) Std. CAN/CAN-FD 0..0x7FF Speed CAN 100.. 1000 KBaud

Frame length Standard CAN 47..130 bit

<activate> Event TDEventFrame.frameQueued for Transmission on sender ECU

applied:

<span id="page-123-1"></span>**Generic parameter Actual value** <resource> CAN bus segment

<schedulable> CAN frame

Frame Definition

Furthermore, OEM specific transmission modes exist.

<span id="page-123-2"></span><span id="page-123-0"></span>**8.2.1.2 Activation**

**Table 8.7: Definition general parameter for a CAN**

For the application of the generic description to the CAN bus the following relations are

<terminate> Event TDEventFrame.frameTransmittedOnBus between network and receiver ECU

**Table 8.8: Relation between the general and the CAN specific parameters**

Periodic Frame A frame that is activated periodically with period defined by the "cycle time" Event-Triggered Frame A frame that is activated sporadically by an external

Mixed Frame A frame that is activated by the passing of the period

**Table 8.9: Definitions of the frame activation**

More complex activation pattern for frames in the scope of Autosar can be defined.

124 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

timer on arrival of sporadic events).

or an external event. Different concepts on treating the periodic part exist (i.e. resetting of the periodic

event.

Analysis and Design within the AUTOSAR

<span id="page-124-0"></span>**8.3 Relations between Use Cases, Tasks, Properties and Methods**

[Function-level use case "From function-level events to observable events"](#page-57-0) [\(58\)](#page-57-0) x x x x

[ECU use case "Verification of Timing"](#page-99-2) [\(100\)](#page-99-2) x x x [ECU use case "Debug Timing"](#page-101-0) [\(102\)](#page-101-0) x x x x [ECU use case "Optimize Timing of an ECU"](#page-104-0) [\(105\)](#page-104-0) x x x [ECU use case "Optimize Scheduling"](#page-106-0) [\(107\)](#page-106-0) x x x x x [ECU use case "Optimize Code"](#page-107-0) [\(108\)](#page-107-0) x x x [NW use case "Integration of new communication"](#page-77-0) [\(78\)](#page-77-0) x x x x x [NW use case "Design and configuration of a new network"](#page-80-1) [\(81\)](#page-80-1) x x x x x x [NW use case "Remapping of an existing communication link"](#page-83-1) [\(84\)](#page-83-1) x x x x x x

[E2E use case "Verify guarantees against timing requirements"](#page-67-0) [\(68\)](#page-67-0) x x x

**Table 8.10: Overview about Relation between UCs and Tasks**

125 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[ECU use case "Collect Timing Information of a SWE"](#page-96-1) [\(97\)](#page-96-1) x x x x

<span id="page-124-1"></span>**UC Task**

[ECU use case "Create Timing Model of the entire ECU"](#page-93-0) [\(94\)](#page-93-0) x x

[Function-level use case "Identify timing requirements for a new feature \(vehicle](#page-52-0)

[Function-level use case "Partition a feature \(vehicle function\) into a Functional](#page-54-0)

[Function-level use case "Map a Functional Architecture to a hardware](#page-55-1)

[E2E use case "Derive per-hop time budgets from End-to-End timing](#page-62-0)

[E2E use case "Deriving timing requirements from an existing implementation"](#page-64-0)

[E2E use case "Specify Timing Requirements for functional interfaces based on](#page-65-0)

[E2E use case "Trace-based timing verification of a distributed implementation"](#page-68-1)

[function\)"](#page-52-0) [\(53\)](#page-52-0)

[Architecture"](#page-54-0) [\(55\)](#page-54-0)

[requirements"](#page-62-0) [\(63\)](#page-62-0)

[Signals/Parameters"](#page-65-0) [\(66\)](#page-65-0)

[\(65\)](#page-64-0)

[\(69\)](#page-68-1)

[components network"](#page-55-1) [\(56\)](#page-55-1)

Analysis and Design within the AUTOSAR

x x x

x

x x

x x x

x x x x

x x x

x (x)

<span id="page-125-5"></span><span id="page-125-4"></span>**UC Property Method**

[Function-level use case "From function-level events to observable events"](#page-57-0) [\(58\)](#page-57-0) x x

[ECU use case "Verification of Timing"](#page-99-2) [\(100\)](#page-99-2) x x x [ECU use case "Debug Timing"](#page-101-0) [\(102\)](#page-101-0) x x x x x [ECU use case "Optimize Timing of an ECU"](#page-104-0) [\(105\)](#page-104-0) x x [ECU use case "Optimize Scheduling"](#page-106-0) [\(107\)](#page-106-0) x x x x

[NW use case "Integration of new communication"](#page-77-0) [\(78\)](#page-77-0) x x x x x x [NW use case "Design and configuration of a new network"](#page-80-1) [\(81\)](#page-80-1) x x x x x x [NW use case "Remapping of an existing communication link"](#page-83-1) [\(84\)](#page-83-1) x x x x x x

[E2E use case "Verify guarantees against timing requirements"](#page-67-0) [\(68\)](#page-67-0) x x x x x x x

**Table 8.11: Overview about Relation between UCs, used Properties and applied Methods**

The properties can be grouped in two main fields: capacitive (<resource> capacity) and latency property (<schedulable> latency). Capacitive properties are the ratio of the capacity requirement by the <schedulables> to the capacity of the <resource>. Latency properties are the delays of <schedulables> due to the schedule (priority schema) on

Generic Capacity [GENERIC PROPERTY Load](#page-126-0)

126 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[ECU use case "Create Timing Model of the entire ECU"](#page-93-0) [\(94\)](#page-93-0) x [ECU use case "Collect Timing Information of a SWE"](#page-96-1) [\(97\)](#page-96-1) x x x

[ECU use case "Optimize Code"](#page-107-0) [\(108\)](#page-107-0) x

<span id="page-125-0"></span>**8.4 Definition and Classification of Timing Properties**

[Function-level use case "Identify timing requirements for a new feature \(vehicle](#page-52-0)

[Function-level use case "Partition a feature \(vehicle function\) into a Functional](#page-54-0)

[Function-level use case "Map a Functional Architecture to a hardware](#page-55-1)

[E2E use case "Derive per-hop time budgets from End-to-End timing](#page-62-0)

[E2E use case "Deriving timing requirements from an existing implementation"](#page-64-0)

[E2E use case "Specify Timing Requirements for functional interfaces based on](#page-65-0)

[E2E use case "Trace-based timing verification of a distributed implementation"](#page-68-1)

<span id="page-125-1"></span>**8.4.1 Classification and Relation of Properties**

<span id="page-125-3"></span><span id="page-125-2"></span>**8.4.2 Overview of regarded Timing Properties**

**NW/ECU Group Name**

the common used <resource>.

[function\)"](#page-52-0) [\(53\)](#page-52-0)

[Architecture"](#page-54-0) [\(55\)](#page-54-0)

[requirements"](#page-62-0) [\(63\)](#page-62-0)

[Signals/Parameters"](#page-65-0) [\(66\)](#page-65-0)

[\(65\)](#page-64-0)

[\(69\)](#page-68-1)

[components network"](#page-55-1) [\(56\)](#page-55-1)

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

x x x

x x x

x x x x x

x x

x x x

x x x x

x x x x x x x

NW Capacity [SPECIFIC PROPERTY Load \(CAN\)](#page-128-0) Generic Latency [GENERIC PROPERTY Latency](#page-129-0) Generic Latency [GENERIC PROPERTY Response](#page-131-0)

NW Latency [SPECIFIC PROPERTY Response](#page-132-0) [Time \(CAN\)](#page-132-0) Generic Latency [GENERIC PROPERTY Transmission](#page-135-0)

Generic Latency [SPECIFIC PROPERTY Transmission](#page-136-0) [Time \(CAN\)](#page-136-0) ECU Latency [SPECIFIC PROPERTY Execution](#page-136-1)

**Table 8.12: Overview about the here described Timing Properties**

**Description** The load is the total share of time that a set of <schedulables> oc-

**Application** The property supports the estimation of the resource needs in

**Relation to AUTOSAR specifications** There is no reference in TIMEX; indirect reference to AUTOSAR

sourceConsumption.

**Table 8.13: Scope, Application and Relation**

load is determined.

Notation L(t, twindow, ...)

Possible<Statistical Qualifiers> All which were mentioned in the introduction Parameters twindow The size of the time interval over which the

127 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

ble> is known.

[Time](#page-131-0)

[Time](#page-135-0)

[Time](#page-136-1)

<span id="page-126-0"></span>**8.4.3 GENERIC PROPERTY Load**

<span id="page-126-1"></span>**Name** Load

**8.4.3.1 Scope and Application**

**Assumptions and Preconditions**

<span id="page-126-2"></span>**8.4.3.2 Interface**

Analysis and Design within the AUTOSAR

cupies a <single resource>. If the time for the occupation is calculated it can exceed the available resource time (overload). In the practical realization using simulation or measurement this scenario cannot occur. But, if the transmission load of all <schedulables> exceeding 100% (amount of send requests) is not buffered the required to transmit information can be lost or overridden.

• The time of the occupation for every individual <schedula-

• The partition for the total communication amount in indi-

System Template and BSW Module Description by specifying ExecutionTime of an ExecutableEntity with the class Re-

Recommended value: large but finite value

ECUs and gateways and of the network, respectively.

vidual <schedulables> is done.

load is determined. This parameter is re-

t The end of the time interval over which the

quired for load-over-time analysis. Default value: not specified

Range 0 to 100% (0.. infinity for calculation)

<Resource>

100%

0%

Load

Actual

<Resource> Occupation

**point in time** t**.**

**8.4.3.3 Expressiveness**

extension and therefor are intentionally reserved.

latency, timing property worst-case response/execution time).

than its period or any given deadline.

**Table 8.14: Interface**

twindow twindow

<span id="page-127-0"></span>**Figure 8.8: Illustration of the relation of the actual occupation and the load over time. The load** L(t, twindow) **is the average of the occupation over the interval** twindow **till the**

The "load" indicates the overall utilization of a given <single resource>. A small load is better for stable operations due to safety and extensibility reasons. However, it shows that the <single resource> is not fully utilized, possibly missing opportunities for costoptimization. On the other hand the remaining free resources can be used for future

From perspective of real-time applications and schedulable with timing constraints, the expressiveness of load is limited. A load value below 100% allows deducing the guarantee that eventually every instance of each <schedulable> will be scheduled and executed on the <resource>. However, the completion time of a schedulable may be larger

Actually, the correlation to the <schedulable's> worst-case response time is small. Depending on the schedule there are examples with high load and small over-all response times and with low (but highly variable) load and high over-all response time. (compare

In [\[15\]](#page-9-14), it was shown that given only periodic <schedulables> with deadlines equal to their periods, all <schedulable> will be serviced before their deadline if the load is

128 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Analysis and Design within the AUTOSAR

twindow Time t

smaller than 69% (independent <schedulables>). However, in practice, the presence of sporadically activated <schedulables> avoids a direct applicability of this statement.

**Table 8.15: Scope, Application, and Relation**

The share of time can be calculated from the <activate> and <terminate> for the target measurement/simulation and from the frame length (see [CAN\)](#page-122-2) for analysis and the

The Bus load (CAN) is an instance of the property [GENERIC PROPERTY Load](#page-126-0) with

Periodic load The share of time that the set of periodic frames occupies the

Total load The share of time that all frames (periodic and event-triggered, including the mixed-triggered frames) occupy the bus.

**Table 8.16: Different kinds of Bus Load of a CAN Segment depending on the frame**

During run time, the CAN bus and the transmitted frames typically exhibit dynamic

• the number of stuff bits depend on the actual payload

• frame periods may slightly fluctuate from the specified cycle time (jitter and drift)

• the frame may not always carry the same amount of payload with each transmis-

129 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-128-2"></span>Depending on the activation patterns, the following CAN loads are differentiated:

<span id="page-128-0"></span>**8.4.4 SPECIFIC PROPERTY Load (CAN)**

**Name** Bus Load (CAN)

the parameters described in Table [8.7](#page-122-3) and [8.8.](#page-123-1)

bus.

**Super Property** [GENERIC PROPERTY Load](#page-126-0)

**Belonging Methods** [SPECIFIC METHOD Determine Load \(CAN\)](#page-144-0)

<span id="page-128-1"></span>**8.4.4.1 Scope, Application**

activation pattern (see [Activation\)](#page-123-0).

**8.4.4.2 Interface**

**activation**

behavior:

sion

**8.4.4.3 Expressiveness**

Analysis and Design within the AUTOSAR

Depending on the selected <Statistical Qualifier> (i.e. average, maximum, ...) the properties of the CAN configuration may need to be interpreted differently due to this

**Description** The latency is the amount of time between the <activate> of

Constraint for details.

**Application** The property supports the estimation of the resource needs and

slack of the system.

or OS scheduling

• The repsonse times

**Relation to AUTOSAR specifications** TIMEX defines the LatencyTimingConstraint of a TimingDescriptionEventChain.

**Table 8.17: Scope, Application, and Relation**

130 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

For each individual <schedulable> is known

• The priority of the <schedulables>

**Assumptions & Preconditions** For each <resource> is known:

bles> ones.

includes scheduling effects.

dynamism.

<span id="page-129-0"></span>**8.4.5 GENERIC PROPERTY Latency**

<span id="page-129-1"></span>**Name** Latency

**8.4.5.1 Scope and Application**

Analysis and Design within the AUTOSAR

the first <schedulable> (it is ready to transmit on/occupy a <resource> ) in a sequence of <schedulables> and the <end> of the last <schedulable> (freed from the occupation) in the list. This

If not noted otherwise, the latency refers to the processing time for one single event or one complete traversal of all <schedula-

Depending on the timing property of interest and the nature of an application, two types of latency (also called "'semantics"') can be distinguished: the reaction time latency, which is the amount of time of the first reaction to a change in the input, and the data age latency, which is the amount of time that a certain input data may be processed before updated input values are available. See AUTOSAR Timing Extensions (TIMEX) [\[2\]](#page-9-1) Latency-

the rescheduling in ECUs, gateways and of the network, respectively. The property can be used for computation of the real-time

• The access schema/arbitration strategy like bus protocol

• All occupation of a <resource> is error free, i.e. every utilization by the <schedulable> takes place exactly once.

• The triggering/activation schema including any send delay

<span id="page-130-0"></span>**8.4.5.2 Interface**

**8.4.5.3 Expressiveness**

the latency.

Notation T(t, twindow, X...)

Range 0 to infinity

not enough capacity or the schedule is not sufficiently good.

values is an optimistic approximation of the worst-case latency.

ing only one element of the sequential <schedulable> list:

Possible<Statistical Qualifiers> All in the introduction mentioned

Parameters *X* The information package for which to com-

**Table 8.18: Interface**

For every hop (element) of the sequential <schedulable> list the latency per hop of the <schedulable> measures the temporal delay for its utilizations of related <single resource>. A small latency is better for stable functional operations due to safety and extensibility reasons. However, it shows that at least a part of the <resources> are not fully utilized if the latency is too small against the end-to-end deadline, possibly missing opportunities for cost-optimization. Nevertheless the latency must be smaller than the end-to-end deadline, otherwise information loss may occur. If a considerable part of <schedulables> misses their deadlines for one of the <single resource> it has

Errors during a transmission or an execution of <schedulable> may lead to a retransmission/re-execution of specific <schedulable> which increases both the load and

The worst-case of the latency can be derived by model based formal analysis methods such as presented in [\[16\]](#page-9-15). By this, the latency property is conservatively computed.

The worst-case of the latency can be approximated by simulation, albeit only optimistically. The related transmission/execution requests and transmission/ execution complete events can be randomly generated and observed. The maximum of the observed

When the property is derived using different methods (especially simulation/analysis and measurement) the following must be true (W C abbreviates worst case) consider-

131 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

W C LatencyAnalysis(<Schedulable>) ≥ W C LatencySimulation(<Schedulable>) and W C LatencyAnalysis(<Schedulable>) ≥ W C LatencyMeasurement(<Schedulable>)

pute the response time

Default value: INF

twindow The size of the time interval over which the la-

t The beginning or end of the time interval over

Default value: not specified

tency is determined, i.e. the temporal interval of a trace in which the latency is determined.

which the latency is determined. This parameter is required for X-over-time analysis.

Analysis and Design within the AUTOSAR

<span id="page-131-0"></span>**8.4.6 GENERIC PROPERTY Response Time**

<span id="page-131-1"></span>**Name** Response Time

**Description** The response time is the special case of the latency concerning

**Assumption and Precondition** For each periodic and for each mixed activation the following is

• Period

ing is known:

time

**Relation to AUTOSAR specifications** TIMEX defines the Response Time as LatencyTimingConstraint

**Table 8.19: Scope, Application, and Relation**

The is a part of the property [GENERIC PROPERTY Latency](#page-129-0) with the following param-

**Table 8.20: Relation between the general latency and the response time**

132 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

**Generic parameter Actual value** <resource> Single <resource> <schedulable> Single <schedulable>

known:

**8.4.6.1 Scope and Application**

**8.4.6.2 Interface**

<span id="page-131-2"></span>eters:

Analysis and Design within the AUTOSAR

only one single <schedulable>, i.e. is the amount of time between the <activate> of the <schedulable> and the <end> of the <schedulable>.This includes scheduling effects of a concurrent access to a shared <resource>. One can distinguish between a static priority pre-emptive access (in case of OSEK and other operating systems) and a static priority non-pre-emptive access (in

The response time of a <schedulable> is equal to its [GENERIC](#page-135-0) [PROPERTY Transmission Time](#page-135-0) or [SPECIFIC PROPERTY Exe](#page-136-1)[cution Time](#page-136-1) in the case where the resource is exclusively available to this <schedulable>. In the presence of multiple <schedulables> that are ready at the same time, the resulting response

For each event triggered and for each mixed activation the follow-

• Event model of sporadic events including minimum arrival

case of CAN and most other networking systems).

times are defined by the actual schedule.

• Reference clock (optional) • Offset to reference (optional)

of a TimingDescriptionEventChain.

<span id="page-132-1"></span>Notation TResponse(t, twindow, <schedulable X>, <schedulables>) Parameter *<schedulable X>* The <schedulable> for which to compute the response time.

**Table 8.21: Interface**

1. In the case of a large number of non-harmonic time bases, analysis time can grow beyond acceptable times. In this case, some offset relations can be ignored

**Description** The property provides the total time from when a frame is ready

on a receiving ECU). **Application** The property allows assessing the communication delay of a tim-

transmission.

• activation pattern

• CAN-ID

• offsets

133 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

The expression of the response time as defined is limited in some sense:

during analysis which may slightly decrease accuracy.

<span id="page-132-0"></span>**8.4.7 SPECIFIC PROPERTY Response Time (CAN)**

**Assumptions and Precondition** It is assumed, that

<span id="page-132-2"></span>**Name** Frame response time (CAN)

**8.4.6.3 Expressiveness**

**8.4.7.1 Scope and Application**

*<schedulables>* The remaining <schedulables> interacting with <schedulable X>.

Analysis and Design within the AUTOSAR

to send (<activate>, i.e. placement of the frame in an output message buffer of the CAN driver) until a frame is completely transmitted over a bus (<end>, i.e. usually leading to a Rx IRQ

ing critical frame. The property can be used for computation of the real-time slack (available bandwidth after accommodating all

• all communication on the bus is error free, i.e. every trans-

• of all frames in a network that are ready to send, the CAN bus always selects the one with the lowest CAN-ID for

frames specified in the communication matrix).

mission takes place exactly once.

For each frame on the bus, the following is known:

• Frame length including stuff bits

**Relation to AUTOSAR specifications** TIMEX defines the LatencyTimingConstraint of a Tim-

**Table 8.22: Scope, Application and Relation**

The Response Time (CAN) is an instance of the property [GENERIC PROPERTY Re-](#page-131-0)

Parameter *frame X* The frame for which to compute the response

**Table 8.23: Interface**

The expression of the response time for CAN as defined is limited in some sense:

These constraints are in part relaxed by current research such as [\[17\]](#page-9-16), [\[18\]](#page-10-0).

134 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

response times than as defined by this property.

network trace using a reference time base.

1. Due to internal buffer structure, some CAN controllers may not be able to always provide the frame with the lowest CAN-ID (highest priority) that is ready to send to the bus arbitration. This can lead to a priority inversion with potentially larger

2. It is difficult to measure latency in target setups. While it is easy to identify the transmission complete events by probing the bus, the point in time when a frame becomes ready to send is more difficult (black box measurement). One option is to estimate the time by checking the bus busy time before the transmission complete event. Another option is to combine an ECU internal trace with the

*stuff bits* The number of stuff bits to be assumed during

Notation TResponse(t, twindow, frame X)

time.

analysis.

**8.4.7.2 Interface**

**8.4.7.3 Expressiveness**

<span id="page-133-0"></span>[sponse Time.](#page-131-0)

fined as follows:

Analysis and Design within the AUTOSAR

ingDescriptionEventChain. The TimingDescription-EventChain for the response time of a CAN frame can be de-

Frame(TDEventType=frameTransmittedOnBus).

• stimulus event: TDEvent-Frame(TDEventType=frameQueuedForTransmission) • response event: TDEvent-

<span id="page-134-0"></span>**8.4.8 SPECIFIC PROPERTY Response Time (ECU)**

**Assumptions and Precondition** It is assumed, that

<span id="page-134-1"></span>**Name** Response time of a runnable entity (ECU)

pleted.

sented:

**Description** The property provides the total time between activating a

**Application** The property allows assessing whether the reaction times of

runnable of interest

**Relation to AUTOSAR specifications** TIMEX does provide timing description events for the element of

**Table 8.24: Scope, Application and Relation**

The Response Time (ECU) is an instance of the property [GENERIC PROPERTY Re-](#page-131-0)

Parameter *runnable entity X* The runnable entity for which to compute the response time.

tion time.

**Table 8.25: Interface**

135 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

*event chain* The event chain used for analyzing the reac-

Notation TResponse(t, twindow, runnable entity X)

**8.4.8.1 Scope and Application**

**8.4.8.2 Interface**

<span id="page-134-2"></span>[sponse Time.](#page-131-0)

Analysis and Design within the AUTOSAR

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

The expression of the response time for runnable entites in ECUs as defined can con-

1. It provides information about the point in time of activating the execution context,

2. Using the reaction time for runnable entities enables to analyze the reaction time

3. To describe the reaction time of an OsTask, the above mentioned event can be used as well. By referencing the last called runnable entity of a task the reaction time of the runnable entity becomes equivalent to the OsTask reaction time it is

4. The reaction time is highly depending on the task scheduling inside of the ECU. In order to find the reason for a certain reaction time further analysis have to be

**Description** The property is the special case of the response time without con-

**Relation to AUTOSAR specifications** There is no direct constraint related to transmission times defined

**Table 8.26: Scope, Application, and Relation**

The Transmission Time is a part of the property [GENERIC PROPERTY Response](#page-131-0)

**Table 8.27: Relation between the general latency and the transmission time**

136 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

**Generic parameter Actual value** <resource> Single <resource> <schedulable> Single <schedulable>

referenced ExecutableEntity.

cerning any scheduling effects. The property provides the pure time for transmitting a <schedulable> on a single <resource> without considering any other <schedulable> on this <resource>.

in TIMEX. However the transmission time could be defined similar to the ExecutionTimeConstraint by using Frame or PDU as

usually the OsTask, until the runnable entity itself is executed.

of server runnables inside of client server interfaces.

<span id="page-135-0"></span>**8.4.9 GENERIC PROPERTY Transmission Time**

<span id="page-135-1"></span>**Name** Transmission time

**8.4.8.3 Expressiveness**

tain further information:

mapped to.

performed.

**8.4.9.2 Interface**

**8.4.9.1 Scope and Application**

<span id="page-135-2"></span>[Time](#page-131-0) with the following parameters:

Analysis and Design within the AUTOSAR

<span id="page-136-2"></span>Notation TResponse(t, twindow, <schedulable X>)

<span id="page-136-0"></span>**8.4.10 SPECIFIC PROPERTY Transmission Time (CAN)**

<span id="page-136-3"></span>**Name** Transmission time (CAN)

<span id="page-136-4"></span>[Transmission Time](#page-135-0) with the parameters described in Table [8.8.](#page-123-1)

<span id="page-136-1"></span>**8.4.11 SPECIFIC PROPERTY Execution Time**

**Name** Execution Time (ET)

<span id="page-136-5"></span>**8.4.11.1 Scope and Application**

**Assumptions** n/a

**8.4.10.1 Scope and Application**

**8.4.10.2 Interface**

Parameter *<schedulable X>* The <schedulable> for which to compute the transmission time.

**Table 8.28: Interface**

**Assumptions and Precondition** For each frame on the bus, the following is known:

**Relation to AUTOSAR specifications** There is no specific property for the transmission time in TIMEX.

**Table 8.29: Scope, Application, and Relation**

be applied directly.

The Transmission time (CAN) is an instance of the property [GENERIC PROPERTY](#page-135-0)

Parameter *frame X* The frame for which to compute the transmis-

**Table 8.30: Interface**

**Description** The execution time indicates a time required for a certain com-

function or just a sequence of commands. **Goal** This property is a required input information for run time budgeting and the ECUs schedule feasibility.

137 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

putation. In this context a computation can be a runnable, a sub-

*stuff bits* The number of stuff bits to be assumed during

Notation TT ransmission(t, twindow, frame X)

sion time.

analysis.

• Frame length including stuff bits

The definition of [GENERIC PROPERTY Transmission Time](#page-135-0) can

Analysis and Design within the AUTOSAR

**Relation to TIMEX** TIMEX defines an ExecutionTimeConstraint of an Exe-

**Table 8.31: Scope, Application, and Relation**

<span id="page-137-2"></span>The Execution Time is a part of the property [GENERIC PROPERTY Response Time.](#page-131-0)

Output The scalar result value is usually stated in micro-, milli- or

**Table 8.32: Interface**

For hard real-time systems an important statistical qualifier (also see [subsubsection](#page-121-0) [8.2.0.4\)](#page-121-0) is the worst case execution time (WCET) that is required to complete a certain computation. The WCET is an indicator for resource consumption usually a predefined value must be reached or derived. To predict and proof the correct software execution the WCET is an important property. In practice it is recommended to use different timing methods to determine the WCET in order to gain the confidence of the result. These methods are static, dynamic and hybrid approaches. If it is not possible to determine the WCET in the field an upper safe limit needs to be used as equivalent. Based on the worst case execution time of several computations one or more WCRT (worst-case response time) might be determined

For [ECU use case "Optimize Code"](#page-107-0) next to the WCET the average execution time can be interesting. Huge differences between the both of them or the average execution

<span id="page-137-0"></span>**8.5 Definition, Description and Classification of Timing Methods**

Roughly, the methods can be grouped in three main fields: simulation, analytical calculation and measurement. Another criterion to distinguish methods is to consider the origin of the data: model-based or measurement-based. This classification is closely related to the moment in which stage of the timing process the method can carry out

138 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

time and the maximum execution time usually indicate optimization potential.

nanoseconds.

Range 0 to infinity

which in most cases are more relevant.

<span id="page-137-1"></span>**8.5.1 Classification and Relation of Methods**

(in the specification phase or verification phase).

**8.4.11.2 Interface**

**8.4.11.3 Expressiveness**

"'gross"', i.e. calls to external functions are included.

cutableEntity. The [SPECIFIC PROPERTY Execution](#page-136-1) [Time](#page-136-1) as defined above corresponds to the executionTimeType

Analysis and Design within the AUTOSAR

**Static Code Analysis** works on the source code or binary code level of an executable software or part of it. A distribution of [SPECIFIC PROPERTY Execution Time](#page-136-1) is determined. Therefore the call graph and the instruction sequence is reconstructed and analyzed. A lower limit for the BCET (best case execution time) and the upper bound for the WCET (worst case execution time) is calculated for a given code fragment (e.g. a function) by applying [Statistical Qualifier.](#page-120-0) Beside the software that should be analyzed, symbol information and annotations for additional constraints (e.g. build options, range of input values, integration/hardware specific constraints) must be provided. Any real core execution time is guaranteed to be within this interval, as long as this fragment is not interrupted. Furthermore, any data present only at run-time (e.g. upper bounds on the loop iterations and the content of dynamic function pointers) has to be provided manually in the form of additional annotations. For a proper static code analysis the target hardware behavior must be known in detail (e.g. access time for different memory areas, caching, and so forth). In modern systems the behavior model can be quite complex and therefore limitations regarding the results precision may occur. The results of static code analysis should be validated with the results from alternative

**Scheduling analysis** Based on the model of a certain scheduler (e.g. a certain RTOS), scheduling analysis tools take minimum/maximum core execution times and an application model as input and provide e.g. the guaranteed WCRT. This allows checking whether any deadlines will be missed under the given conditions. For each task's and interrupt's worst case, a trace is generated allowing to analyze the run time situation under which it occurs. The execution times fed into the analysis can be either budgets, estimations, or outputs from other tools, e.g. statically analyzed BCET/WCET or traced/measured data. Thus, scheduling analysis allows to verify new concepts without implementing them as an advandage. Furthermore existing concepts can be amended

**Network analysis** Network analysis for a single network segment computes the worstcase response time for each frame/package transferred via the network. This is usually possible based on the same type of design data that is needed to configure the connected ECUs (e.g. AUTOSAR System Extracts). The main information is the (gross) size of each frame/package (e.g. based on the size of the contained signals/parameters and the protocol header), the frame's transfer properties (i.e. its cycle time or debounce time of external triggers), and of course the transmission speed of the network. The analysis takes conflicts on the networks and synchronization between frames into account when computing the worst-case response times. This basic result can be aggregated into a complete timing profile for a bus or gated network. In case of highly dynamic timing behavior network analysis can be mixed with measurement-based approaches by replacing model-based design data with event traces from actual mea-

**Compositional analysis** Compositional analysis allows to consider an activity chain consisting of different <schedulable> on different <resources>. It adds the chained response time of different <schedulable> on one <resource> in a first step and then

139 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-138-1"></span><span id="page-138-0"></span>**8.5.1.1 Analytical calculation**

methods described in [section](#page-137-0) [8.5.](#page-137-0)

surements.

for concept verification or solution space exploration.

Analysis and Design within the AUTOSAR

<span id="page-139-0"></span>the response time of the resources. If a worst case consideration is made, this method can be very conservative as in reality the probability of a worst case response time on several chained resources is by far lower than the probability of a single resource worst

In general, a simulation needs enough runs (simulation time) to ensure a statistical relevance of the results and to cover the parameter space of all degrees of freedom

**Code simulation** Code simulators simulate the execution of given binary code for a certain processor. A wide variety of code simulators exist. Simple instruction set simulators provide very limited information about the execution time whereas complex simulators consider also pipeline- and cache-effects. To achieve reliable WCET information from a code simulator, it has to be embedded into a test environment which actually

**Scheduling simulation** Scheduling simulators provide similar functionality as the scheduling analysis. Instead of calculating the results, they simulate run time behavior. The observed timing information and generated traces are the main output. If the worst case scenarios are simulated, the observed response times will equal the WCRTs. Some simulators allow task definitions in C language so that complex applications models are supported while offering a specification language well known to

**Network simulation** Network simulation is the technique of predicting the actual timing of a bus segment or network of segments based on models of the actual configurations. These models are typically derived from the same design data is needed to configure the connected ECUs (e.g. AUTOSAR System Extracts). The main information is the size of each frame/package (e.g. based on the size of the contained signals/parameters and the protocol header), the frame's transfer properties (i.e. its cycle time or debounce time of external triggers), and of course the transmission speed of the network. The network simulator is specific to a particular network protocol and will typically create random traffic within the bounds specified by the model data and unroll specific schedules. These schedules can be investigated with respect to resulting frame response times, network load and so on. As another kind of network simulation the remaining bus simulation is not a timing specific method, but many timing issues like arbitration latency, jitter, high load behaviour, etc. can be carried out on a real physical layer for experimental purposes. As a result other simulation methods can be verified.

**Processor-In-The-Loop Simulation (PIL)** is used to determine timing properties like [SPECIFIC PROPERTY Execution Time](#page-136-1) or [GENERIC PROPERTY Load](#page-126-0) of a specific software system. Therefore the compiled software will be executed in the embedded target processor on an evaluation board, a prototype hardware or the actual ECU. In order to be able to execute the software correctly the required run-time environment

140 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

(e.g. the jitter of the send requests, the sending arrangement of the frames).

case, which by itself is conservative.

causes the worst case to be simulated.

**8.5.1.2 Simulation**

automotive engineers.

Analysis and Design within the AUTOSAR

<span id="page-140-1"></span>will be simulated. The simulation platform stimulates and calls the software under investigation. During the execution the required output data is captured. The output data is analyzed to derive the required timing properties. To carry out a PIL the analyzable executable (e.g. elf file) and input vectors for stimulation must be provided. The results of the PIL simulation should be validated with the results from alternative

The input stimuli vector which will be used for the PIL needs to stimulate the software in a way that the highest physically possible code coverage is reached. The quality of the input stimuli vector shall be shown in a separate "input stimuli vector acceptance test" which proofs an appropriate coverage. The accuracy of the result strongly depends on

The tracing solution which captures the output data must have the capability to measure the execution time between defined profiling points. Profiling points define the

• [ECU use case "Collect Timing Information of a SWE"](#page-96-1)

• [ECU use case "Verification of Timing"](#page-99-2)

• [ECU use case "Optimize Scheduling"](#page-106-0)

• [SPECIFIC PROPERTY Execution Time](#page-136-1)

• [GENERIC PROPERTY Response Time](#page-131-0)

• [ECU use case "Optimize Code"](#page-107-0)

• [GENERIC PROPERTY Load](#page-126-0)

**Table 8.33: Relation**

**Discrete-Event-Simulation (DES)** is used to simulate the dynamic behavior of the system. It models the operation of a system as a discrete sequence of events in time. Each event occurs at a particular instant in time and marks a change of state in the system. The method can be applied whenever a timing model of the system is available. The results of this method are timing properties of the system. A [Table](#page-157-1) [9.11](#page-157-1) of the system must be available and the accuracy of the result strongly depends on the

141 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

• [ECU use case "Optimize Timing of an ECU"](#page-104-0)

methods described in [section](#page-137-0) [8.5.](#page-137-0)

the quality of the input stimuli vector.

<span id="page-140-0"></span>Referencing Use-cases

Referencing Timing Properties

quality of the input model.

start and end point for the measurement.

Analysis and Design within the AUTOSAR

• [ECU use case "Collect Timing Information of a SWE"](#page-96-1) • [ECU use case "Create Timing Model of the entire ECU"](#page-93-0)

• [ECU use case "Verification of Timing"](#page-99-2) • [ECU use case "Optimize Scheduling"](#page-106-0)

• [GENERIC PROPERTY Response Time](#page-131-0)

• [SPECIFIC PROPERTY Execution Time](#page-136-1)

• [GENERIC PROPERTY Load](#page-126-0)

**Table 8.34: Relation**

**Hardware-In-The-Loop Simulation (HIL)** can be used to determine timing properties like [GENERIC PROPERTY Response Time](#page-131-0) or [GENERIC PROPERTY Load](#page-126-0) of a spe-

To carry out a HIL simulation the software must be integrated to the actual ECU. The ECU is connected to a so called Hardware-In-The-Loop simulator which is able to simulate car's environment that is required for the proper functionality of the ECU. During the simulation the desired output data is captured. The output data is analyzed

The input stimuli vector needs to stimulate the ECU software in a way that the highest physically possible code coverage is reached. The accuracy of the result strongly

The tracing solution must have the capability to measure the execution time between defined profiling points. Profiling points define the start and end point for the measure-

• [ECU use case "Collect Timing Information of a SWE"](#page-96-1)

• [ECU use case "Verification of Timing"](#page-99-2)

• [GENERIC PROPERTY Response Time](#page-131-0)

• [SPECIFIC PROPERTY Execution Time](#page-136-1)

• [GENERIC PROPERTY Load](#page-126-0)

**Table 8.35: Relation**

142 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-141-0"></span>Referencing Use-case

Referencing Timing Properties

cific ECU software.

ment.

<span id="page-141-1"></span>Referencing Use-case

Referencing Timing Properties

to derive the required timing properties.

depends on the quality of the input stimuli vector.

Analysis and Design within the AUTOSAR

**Measurement on ECU level** Timing measurement is often based on hook routines which are invoked by the RTOS. The real system is analyzed and the observed timing

**Measurement on Network level** The timing measurement is done by special hardware connected to the hardware of the real network. Depending on the protocol and the applied measurement device the time stamp is imprinted at different point in time during the transmission of the relevant <schedulable>. The accuracy is given by the tracing

**Tracing** observes the real system. Tracing means persistent recording of measurement data streams. This can be recording of discrete events or sampled and quantized data from time contiguous sources in combination with a time stamp. For dedicated events, time stamps together with event information is placed in a trace buffer. The selection of events can be very fine grained like for flow traces which allow reconstructing the execution of each machine instruction or coarse grained like when tracing scheduling related events only. Tracing can base on instrumentation (i.e. software modification) or on special tracing hardware. Traces can be visualized and analyzed offline, e.g. for debugging purposes. Different kinds of timing information can be extracted from a trace. Sometimes an implicit protocol overhead has to be included for

the correct computation (e.g. stuff bits for load computation on CAN).

**8.5.1.4 Determination of the Comparability of the Different Methods**

manner depending on the sample/probe size (measurement/simulation time).

The fields for all methods are analysis, simulation and measurement.

Comparing analysis on one hand and simulation/measurement on the other hand the loads shall be coincident in the long-time limit (under identical boundary conditions). The difference vanishes if all parameters are chosen in the same manner. In general, the simulation and the observation yield an optimistic approximation in the same

In order to compare the results of different methods (especially simulation/analysis and measurement) a check that all <schedulables> are contained in the output is highly

143 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-142-2"></span><span id="page-142-1"></span>**8.5.1.3 Measurement and Tracing**

device and shall fulfill the sampling theorem.

information is provided.

recommended.

<span id="page-142-0"></span>**8.5.2 Overview of regarded Methods**

Analysis and Design within the AUTOSAR

<span id="page-143-1"></span>**NW/ECU Group Name**

<span id="page-143-0"></span>**8.5.3 GENERIC METHOD Determine Load**

System NW / ECU

**8.5.3.1 Scope and Application**

<span id="page-143-3"></span>**8.5.3.2 Classification**

**8.5.3.3 Relation**

Generic Load [GENERIC METHOD Determine Load](#page-143-0) NW Load [SPECIFIC METHOD Determine Load \(CAN\)](#page-144-0) Generic Latency [GENERIC METHOD Determine Latency](#page-148-0)

[\(CAN\)](#page-149-0)

terval.

Applied Protocol CAN / FlexRay / OSEK / AUTOSAR etc. Approach Analysis / Simulation / Measurement

NW Latency [SPECIFIC METHOD Determine Response Time](#page-149-0)

**Table 8.36: Overview of regarded Methods**

<span id="page-143-2"></span>Description The method yields the load (distribution) over a defined time in-

Reasoning The method supports the estimation of the resource needs in

**Table 8.37: Scope and Application**

**Table 8.38: Classification**

<span id="page-143-4"></span>Requirements Interface input and boundary conditions (see Table [8.40\)](#page-144-1)

Process Steps The method shall be applied during the following process steps:

144 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

• Verification of a software implementation / of data definition and of the configuration of communication networks

• Requirement analysis for further development • Resource optimization during development phase

ECUs, gateways and of the network, respectively.

Analysis and Design within the AUTOSAR

ing properties transmission time and/or execution time of all <Schedulables> on the considered <Resource> (e.g. [GENERIC](#page-135-0) [PROPERTY Transmission Time](#page-135-0) and [SPECIFIC PROPERTY Ex-](#page-136-1)

• <Schedulables> (e.g. tasks/frame/PDUs) with their overall times (transmission time, execution time), their activation pattern (e.g. periodic/cyclic, sporadic) and potentially other parameters (e.g. stuff-bits in case of CAN Bus com-

• Transmission/execution speed of the regarded <single resource> (e.g. CAN bus speed or processor speed)

• Model of the spontaneous occurrence of <schedulable> (e.g.event-triggered frames) / approximation of the occur-

captured by the timing property [GENERIC PROPERTY Load.](#page-126-0)

rence of the spontaneous events

Output The result of this method is the load on a <resource> (NW/ECU)

**Table 8.40: Interface**

The implementation of the method for deriving the load of a network or of an ECU depends on the considered approach, namely analysis, simulation or measurement.

<span id="page-144-2"></span>Brief Description The method yields the load (distribution) on a CAN bus over a

Reasoning The method supports the determination of the resource needs of

**Table 8.41: Scope and Application**

145 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Implementation details can be found in the corresponding specific methods.

defined time interval.

a CAN network.

<span id="page-144-0"></span>**8.5.4 SPECIFIC METHOD Determine Load (CAN)**

(Pre) Timing Property Depending on implementation this method requires the tim-

**Table 8.39: Relation**

[ecution Time\)](#page-136-1)

<span id="page-144-1"></span>Input The method requires parameters such as:

munication)

condition • Environmental states (like driving states)

Belonging Post Timing Property [GENERIC PROPERTY Load](#page-126-0)

**8.5.3.4 Interface**

Boundary condition, Settings and Variants, Pre-

**8.5.3.5 Implementation**

**8.5.4.1 Scope and Application**

Analysis and Design within the AUTOSAR

• Verification of data definition and of the configuration of a

• Requirement analysis for further development • Resource optimization during development phase

[Time \(CAN\)](#page-136-0) of all frames on the considered CAN bus.

<span id="page-145-1"></span>**8.5.4.2 Classification**

**8.5.4.3 Relation**

**8.5.4.4 Interface**

<span id="page-145-0"></span>[Determine Load.](#page-143-0)

**8.5.4.5 Limitation in Application**

average and a maximal number of stuff-bits.

different configurations.

System NW Applied Protocol CAN

Approach Analysis / Simulation / Measurement

<span id="page-145-2"></span>Requirements Interface input (see Table [8.44\)](#page-145-0)

Belonging Post Timing Property [SPECIFIC PROPERTY Load \(CAN\)](#page-128-0)

**Table 8.42: Classification**

Process Steps The method shall be applied during the following process steps:

(Pre) Timing Property The method requires the [SPECIFIC PROPERTY Transmission](#page-136-0)

**Table 8.43: Relation**

The specific method Determine Load (CAN) is an instance of the [GENERIC METHOD](#page-143-0)

Input The method requires the CAN parameters defined in [8.7](#page-122-3) and [8.8.](#page-123-1) Output The result of this method is the load on a CAN bus captured by the [SPECIFIC PROPERTY Load \(CAN\).](#page-128-0)

**Table 8.44: Interface**

At the moment, there is no established treatment for the spontaneous occurrence of event-triggered frames. Therefore, a unified model or activation pattern for the spontaneous occurrence has to be applied in order to achieve comparable results between

A general treatment for the calculation of stuff-bits is missed. Therefore, different assumptions regarding the number of stuff bits shall be considered, i.e. a minimal, an

146 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

CAN bus

Analysis and Design within the AUTOSAR

The method for deriving the bus load for a CAN bus by analysis is based on mathematical formulas. These formulas can be implemented in a tool which supports the import of input parameters, the calculation of the load values and the export of the results.

The method has to enable the calculation of optimistic (best-case), average and pessimistic (worst-case) bus load values. For that purpose, different assumptions regarding the number of stuff-bits shall be implemented, i.e. a minimum number (for the optimistic approach), an average number, and a maximum number (for the pessimistic approach). Furthermore, different models of the event-triggered frame activation patterns shall be supported. The derivation of the load by analysis takes into the consideration the cyclic events with their periods and the spontaneous events with an event model. For example, the spontaneous events can be modeled with their debounce times as a "cycle" or with their maximum occurrence rate. Depending of the pessimistic or optimistic approach the calculation can estimate the upper bound with the lower limit of the

The formula to calculate the bus load includes the pessimistic/optimistic approach depending on estimation of the stuff-bits for the analysis (see the formula for the stuff bits below, for CAN frames with 29-Bit Identifier there are deviations). The CAN parameters

stuff bits(frame) + (47 + 8 ∗ payloadlength(frame)[Byte]) ∗ τBit (8.1)

frame

tframe tcycle(frame)

(8.2)

high Bit (8.3)

, payloadlength(frame)) = X

Whereas payload length (in Byte) is the length of the data part of the CAN frame, tbit is

stuff bits(frame)+30∗τBit+(30+8∗payloadlength(frame)[Byte])∗τ

This approach estimates the bus load generated by the periodic messages on a bus during an infinitely long time window (twindow is infinity, the present point in time t does not play any role). The time for a frame is maximized due to a conclusion of all possible

For CAN, different assumptions for stuff bits shall be implemented (minimal, average, maximal). Depending on the implemented approach, the calculation shall include a

147 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

the time for the transmission of one bit, tcycle is the specified period.

Alternatively, it follows for CAN-FD (for frame length larger than 16 Byte)

**8.5.4.6 Implementation**

period or with a specified period for the latter one.

L(tframe, tcycle(frame)

Bit is the high data rate of the bus.

stuff bits. The event-triggered frames are neglected.

**8.5.4.6.1 Analysis**

are given in [8.6.](#page-122-4)

tframe = t

high

where τ

tframe = t

Analysis and Design within the AUTOSAR

minimum (optimistic approach), an average or a maximum (pessimistic approach) number of stuff-bits. For each frame the following calculation formula for the maximal stuffbit time shall be used. The average number of stuff-bit time can be derived by dividing

Every frame is simulated with its individual activation pattern (periodic, event triggered or mixed activation). Furthermore even for event triggered frames, different models for their activation patterns shall be supported. Different payloads may lead to different numbers of stuff bits which have to be considered for the computation of the frame time. In the simulation all frames try to access the network at their trigger points in time, but only the frame with the highest priority (lowest ID) gains the access to the bus. Regarding a temporal averaging interval twindow the bus load is given as a ratio of

The formula to calculate the bus load for CAN from a measurement is equal to the

tframe is again the time for each individual frame. The result is strongly dependent on the averaging (measurement) interval tW indow. In the short time the limes of the load can reach 100%. Important is to include the stuff bit overhead for the correct

148 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

frame∈twindow

frame∈twindow

tframe twindow

tframe twindow

34 + 8 ∗ payloadlength(frame)[Byte] 4

> 5 + 8 ∗ payloadlength(frame)[Byte] 4

by 2.

t

t

**8.5.4.6.2 Simulation**

**8.5.4.6.3 Measurement**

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

Analysis and Design within the AUTOSAR

%

Development Process AUTOSAR FO R22-11

∗ τBit (8.4)

high Bit (8.5)

(8.6)

(8.7)

%# <sup>∗</sup> <sup>τ</sup>

<span id="page-148-0"></span>**8.5.5 GENERIC METHOD Determine Latency**

System ECU / Network

<span id="page-148-1"></span>Brief Description The method yields the latency of <schedulables> when executed

Reasoning The method supports the estimation of the resource needs in

**Table 8.45: Scope and Application**

**Table 8.46: Classification**

Process Steps The method shall be applied during the following process steps:

(Pre) Property Depending on implementation this method requires the tim-

**Table 8.47: Relation**

149 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

• Verification of an software implementation / of data definition and of the configuration of communication networks

ing properties transmission time and/or execution time of all <Schedulables> on the considered <Resource> (e.g. [GENERIC](#page-135-0) [PROPERTY Transmission Time](#page-135-0) and [SPECIFIC PROPERTY Ex-](#page-136-1)

• Requirement analysis for further development • Resource optimization during development phase

ECUs and gateways and of the network, respectively.

on <resources>.

Applied Protocol CAN / FlexRay / OSEK / AUTOSAR etc. Approach Analysis / Simulation / Measurement

[ecution Time\)](#page-136-1).

Belonging Post Property [GENERIC PROPERTY Latency](#page-129-0)

<span id="page-148-3"></span>Requirements Interface input, see Table [8.48.](#page-149-1)

**8.5.5.1 Scope and Application**

<span id="page-148-2"></span>**8.5.5.2 Classification**

**8.5.5.3 Relation**

Analysis and Design within the AUTOSAR

• Implementation of the software, analyzable executable

• <Schedulables> (e.g. tasks/frame/PDUs) with their overall times (transmission time, execution time), their activation pattern (e.g. periodic/cyclic, sporadic) and other parameters (e.g. stuff-bits in case of CAN communication) • Scheduling/priority rules (e.g. preemptive, nonpreemptive, mixed-preemptive) on the <resource>

• Transmission/execution speed of the regarded <resource>

• Model of the spontaneous occurrence of <schedulables> (e.g. event triggered frames) / Approximation of the occur-

[PROPERTY Latency](#page-129-0) for all <schedulables> (frames/tasks) on a

(e.g. CAN bus, processor speed)

rence of the spontaneous events

Output The result of this method are timing properties of type [GENERIC](#page-129-0)

**Table 8.48: Interface**

The implementation of the method for deriving the latencies of <schedulables> on <resource> (i.e. networks or ECUs) depends on the considered approach, namely analysis, simulation or measurement. Implementation details can be found in the corre-

<span id="page-149-2"></span>Brief Description The method yields the response time of a frame when transmitted

Reasoning The method supports the determination of the resource needs of

**Table 8.49: Scope and Application**

150 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

(e.g. elf file), input vectors for stimulation a.s.o.

**8.5.5.4 Interface**

Boundary condition, Settings and Variants, Pre-

**8.5.5.5 Implementation**

sponding specific methods.

**8.5.6.1 Scope and Application**

<span id="page-149-1"></span>Input The method requires parameters such as:

condition • Environmental states (like driving states)

<span id="page-149-0"></span>**8.5.6 SPECIFIC METHOD Determine Response Time (CAN)**

on a CAN bus.

a CAN bus.

<resource> (NW/ECU).

Analysis and Design within the AUTOSAR

<span id="page-150-1"></span>**8.5.6.2 Classification**

**8.5.6.3 Relation**

**8.5.6.4 Interface**

<span id="page-150-0"></span>[METHOD Determine Latency.](#page-148-0)

Boundary condition, Settings and Variants, Pre-

System Network Applied Protocol CAN

Approach Analysis / Simulation / Measurement

<span id="page-150-2"></span>Requirements Interface input, see Table [8.52.](#page-150-0)

Belonging Post Property [GENERIC PROPERTY Latency](#page-129-0)

[8.8,](#page-123-1) i.e.:

frames

condition • Environmental states (like driving states)

[sponse Time \(CAN\).](#page-132-0)

**Table 8.50: Classification**

Process Steps The method shall be applied during the following process steps:

(Pre) Property Depending on implementation this method requires the timing

**Table 8.51: Relation**

The specific method Determine Response Time (CAN) is an instance of the [GENERIC](#page-148-0)

Input The method requires parameters such as defined in [8.6,](#page-122-4) [8.7](#page-122-3) and

Output The result of this method is the response time of an individual

**Table 8.52: Interface**

151 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

• CAN-ID (i.e. priority) of all CAN frames

• Execution speed of the CAN bus

• The length / transmission time of all frames, their activation pattern (e.g. periodic/cyclic, sporadic) and stuff-bits

• Model of the spontaneous occurrence of event triggered

frame on a CAN bus captured by the [SPECIFIC PROPERTY Re-](#page-132-0)

CAN bus

• Verification of data definition and of the configuration of the

properties transmission time of all frames on the considered CAN

• Requirement analysis for further development • Resource optimization during development phase

bus [\(SPECIFIC PROPERTY Transmission Time \(CAN\).](#page-136-0))

Analysis and Design within the AUTOSAR

At the moment, there is no established treatment for the spontaneous occurrence of event-triggered frames. Therefore, a unified model or activation pattern for the spontaneous occurrence has to be applied in order to achieve comparable results between different configurations and between the applied approaches i.e. analysis/simula-

The implementation of the method for deriving the response time for CAN depends on

The method for deriving response times for a CAN bus by analysis is based on mathematical formulas. These formulas can be implemented in a tool which supports the import of input parameters, the calculation of the individual frame response times and

The method has to enable the calculation of optimistic (best-case), average and pessimistic (worst-case) response time values. For that purpose, different assumptions regarding the number of stuff-bits shall be implemented, i.e. a minimum number (for the optimistic approach), an average number, and a maximum number (for the pessimistic approach). Furthermore, different models of the event-triggered frame activation patterns shall be supported. The derivation of the response times by analysis takes into the consideration the cyclic events with their periods and the spontaneous events with an event model. For example, the spontaneous events can be modeled with their debounce times as a "cycle" or with their maximum occurrence rate. Depending of the pessimistic or optimistic approach the calculation can estimate the upper bound with

Typical model elementes required for deriving response times for CAN buses by analysis are: (i) the underlying scheduling policy, for CAN buses this being SPNP (Static Priority Non-Preemptive), (ii) for each CAN frame, the priority given by the CAN frame identifier, the frame length (see [8.6](#page-122-4) , [8.7\)](#page-122-3) and the activation pattern (see [8.9\)](#page-123-2) and (iii)

Based on these elements a formal analysis method, as for example presented in [\[16\]](#page-9-15),

152 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

the considered approach, namely analysis, simulation or measurement.

the lower limit of the period or with a specified period for the latter one.

the CAN bus speed (e.g. 100kBaud)( see table [8.7\)](#page-122-3).

computes response times for frames transmitted on CAN buses.

**8.5.6.5 Limitation in Application**

tion/measurement.

**8.5.6.6.1 Analysis**

the export of the results.

**8.5.6.6 Implementation**

Analysis and Design within the AUTOSAR

Every frame will simulate with its activation (periodic, event triggered or mixed). In the simulation all frames try to access the network at their trigger points in time. If the simulated network is occupied by another frame the frame in question is delayed at least as long the virtual occupation lasts. Further, the blocking time is so long as the frame in question has a lower priority than all other frames tried to transmit at the same time. The response time is given by the difference of the point in time of the completed

The measurement of the response time of the individual frame is only possible if the actual point in time for the send request is known. Thus, a correlated measurement with a common time base of the internal processes inside the ECU and on the network

The analysis, the simulation and the measurement should be implemented in a similar way. All boundary condition shall be revealed. Different algorithms can be applied as long as the results are identical under identical conditions. Any approximation shall be

The frames shall be implemented with different deviation from the specified period in case of cyclic activation. Different possibilities for modeling event-triggered activation patterns shall be supported. For the response time analysis, one has to take into consideration the cyclic events with their periods and the spontaneous events with an event model. E.g. the spontaneous events can be modeled with their debounce times as a "cycle" or with their maximum occurrence rate. Depending of the pessimistic or optimistic approach the calculation of the response time can estimate the upper bound

Comparing analysis on one hand and simulation/measurement on the other hand the values of simulation/measurement for the response time shall be approach the analysis results in the long-time limit (under identical boundary conditions). Depending on the analysis method the difference should be small. In general, the simulation and the observation yield an optimistic approximation in the same manner depending on the

153 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

with the lower limit of the period or with a specified period for the latter one.

**8.5.6.7 Determination of the Comparability of the Different Methods**

is necessary. One gets a distribution of the response time for each frame.

transmission and of the point in time of the send request.

signalized and the parameter for the cut-off shall be open.

sample/probe size (measurement/simulation time).

**8.5.6.6.2 Simulation**

**8.5.6.6.3 Measurement**

**8.5.6.6.4 General remarks**

Analysis and Design within the AUTOSAR

In order to compare the results of different methods (especially simulation/analysis and measurement) a check that all frames are contained in the output is highly recom-

154 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

mended.

Analysis and Design within the AUTOSAR

<span id="page-154-0"></span>**9 Artifacts for Timing Analysis**

<span id="page-154-1"></span>**9.1 Description of Timing Tasks**

<span id="page-154-2"></span>*Activity* **Collect Timing Requirements** *Brief Description* Collect Timing Requirements

ments and experiments.

*Brief Description* Create implementation of actual system

an individual software component).

*Relation Type Related Element*

<span id="page-154-3"></span>*Activity* **Create Implementation**

*Relation Type Related Element*

Produces Implementation

<span id="page-154-4"></span>*Activity* **Create Timing Model**

*Brief Description* Create analyzable timing-model

work products are described.

This chapter gives an overview of the artefacts (e.g. timing tasks, work products) from the use-cases. Additionally common elements for a timing model and timing-related

This section introduces timing tasks that have to be performed in order to accomplish the use-cases described in chapter [5,](#page-60-0) [6](#page-74-0) and [7.](#page-89-0) Timing tasks are generic descriptions of typical operations that can be performed with different scope (i.e. an entire ECU or

*Description* Collect the known timing requirement from the specification documents. If nec-

**Table 9.1: Task "Collect Timing Requirements"**

*Description* The system is implemented according to the specification. If an existing imple-

**Table 9.2: Task "Create Implementation"**

*Description* The model parameters are derived from timing-related information. Incom-

timing requirements should be considered if possible.

155 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Consumes Function specification document, timing analysis report (optional)

Produces Timing Requirements Document (TIMEX Extract) (see table [9.11\)](#page-157-1)

Performed by Timing engineer, function engineer and system engineer

be considered as soon as possible.

Consumes Existing implementation (optional), timing requirements Performed by Timing engineer, network engineer, system engineer

essary, find timing requirements in discussions/interviews with function owners and system architects. Derive new timing requirements from traces, measure-

mentation is available, this task can also be a manipulation or extension of the existing implementation. In both cases available timing requirements should

plete information is estimated or generated based on synthesis-rules. Additional assumptions/operation scenarios/boundary conditions are documented. If an existing timing model is available, this task can also be a manipulation or extension of the existing timing model. In a model based development environment, the creation of a timing model can be used to elaborate different realization alternatives before taking the effort of implementation. In this case,

Analysis and Design within the AUTOSAR

*Relation Type Related Element*

<span id="page-155-1"></span>*Activity* **Decompose**

*Relation Type Related Element*

<span id="page-155-2"></span>*Activity* **Define Timing**

*Relation Type Related Element* Consumes Architecture element

*Relation Type Related Element*

Performed by Software architect

<span id="page-155-3"></span>*Activity* **Map**

Consumes Element

Produces Mapping

Produces Timing Model (see table [9.11\)](#page-157-1)

elements

Consumes High level architecture element

Produces Low-level architecture elements

Consumes Existing timing model (optional), timing requirements (optional)

architecture elements (e.g. functions).

Performed by E/E architect, function architect, software architect

*Brief Description* Define timing parameters and requirements

Produces Timing Requirement (see table [9.11\)](#page-157-1)

isting implementation.

Consumes Timing Analysis Report (see table [9.11\)](#page-157-1)

Predecessor Perform Implementation-Based Timing Analysis

Performed by Software architect, E/E architect, Function architect

<span id="page-155-0"></span>*Activity* **Derive Timing Properties**

Produces ECU Timing (see table [9.11\)](#page-157-1)

*Brief Description* Map an element to component

nent.

*Relation Type Related Element*

**Table 9.3: Task "Create Timing Model"**

*Brief Description* Decompose a higher level architecture element into lower level architecture

*Description* Decompose a higher level architecture element (e.g. feature) into lower level

**Table 9.4: Task "Decompose"**

*Description* In this task, the relevant timing parameters (e.g. latency) are identified for the

**Table 9.5: Task "Define Timing"**

*Description* Timing properties can be derived from a Timing Analysis Report from an ex-

**Table 9.6: Task "Derive Timing Properties"**

*Description* Map an element (like a function or a task) to a hardware or software compo-

**Table 9.7: Task "Map"**

156 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Performed by Timing engineer, network engineer, function engineer, function architect

*Brief Description* Derive timing properties by analyzing an existing implementation.

considered level (e.g. feature) and requirement are defined for those.

Performed by Timing engineer, network engineer, system engineer

Analysis and Design within the AUTOSAR

<span id="page-156-2"></span>*Activity* **Perform Model-Based Timing Analysis**

erties.

Performed by Timing engineer or test engineer

<span id="page-156-1"></span>*Activity* **Perform Implementation-Based Timing Analysis**

*Brief Description* Gain timing properties by observing the actual implementation

Consumes Implementation, set of test conditions (stimulation model)

*Relation Type Related Element* Predecessor Create Timing Model

*Relation Type Related Element* Predecessor Create Implementation

<span id="page-156-3"></span>*Activity* **Verify Timing**

*Relation Type Related Element*

Performed by Timing engineer

<span id="page-156-0"></span>**9.2 Timing Model Elements**

Performed by Timing engineer or test engineer

fulfilled and which not.

Produces Timing Verification Report (see table [9.11\)](#page-157-1)

Predecessor Collect Timing Requirements, Perform Timing Analysis

Analysis Report (see table [9.11\)](#page-157-1)

Consumes Timing model

*Brief Description* Derive timing properties by performing timing analysis of the timing model *Description* Based on the timing model, analyze the timing (e.g. by simulation or static

Produces Timing Analysis Report (see table [9.11\)](#page-157-1) with timing properties according to [Definition and Classification of Timing Properties](#page-125-0) on page [126](#page-125-0)

**Table 9.8: Task "Perform Model-Based Timing Analysis"**

*Description* Set up the environment (e.g. HIL or car) for the device to be analyzed. As the

Produces Timing Analysis Report (see table [9.11\)](#page-157-1) with timing properties according to [Definition and Classification of Timing Properties](#page-125-0) on page [126](#page-125-0)

**Table 9.9: Task "Perform Implementation-Based Timing Analysis"**

*Description* Compare the timing requirements to the results of the timing analysis (timing

Consumes Timing Requirements Document (TIMEX Extract) (see table [9.11\)](#page-157-1),Timing

**Table 9.10: Task "Verify Timing"**

This section gives an overview of typical information necessary for a timing model. In general the type of information depends on the target architecture and different model

157 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

*Brief Description* Verify adherence of timing requirements against timing properties

analysis; see [Analytical calculation](#page-138-0) on page [139\)](#page-138-0) and derive the timing prop-

set of test conditions (stimulation model) can strongly influence the timing behavior, it is an essential part of the test environment and it has to be described precisely if reproducibility is required. Measure/trace the observable events and derive the timing properties. See [Measurement and Tracing](#page-142-1) on page [143.](#page-142-1)

properties). Generate a report that documents which timing requirements are

Analysis and Design within the AUTOSAR

Core-n name speed

INTERRUPT-n: name prio scheduling

> Runnable-2 Runnable-n

> Runnable-1

prio scheduling

elements, e.g. an ECU needs different artefacts to be configurable. The following

Runnable-1 TASK-n: name

<span id="page-157-2"></span>**Figure 9.1: Overview of common elements relevant for a timing model**

This section introduces timing-related work products that are the outcome of or input

Chain A chain defines a functional dependency

Feature Feature is a customer vehicle function Functional Architecture A model representation of the set of intercon-

Functional Requirements A functional requirement is a specification of

158 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

graphic shows common artefacts on ECU and network level.

FRAME -name, ID (prio)

Runnable-2 Runnable-n

ECU

clock

name resources

Core-1

name speed

Task Mapping

Interrupt Mapping INTERRUPT-1:

name prio scheduling

TASK-1: name prio scheduling

> Core-2 name speed

to the use-cases described in chapter [5,](#page-60-0) [6](#page-74-0) and [7.](#page-89-0)

<span id="page-157-1"></span>**Name of Work Product Description**

NETWORK

config.

-type, transmission rate,

<span id="page-157-0"></span>**9.3 Work Products**

Analysis and Design within the AUTOSAR

PDU -name, size

between a start point(input) and an end point(output) of a function. If a function is implemented as a distributed function, the chain is composed of segments in the form of sub functions and the communication links con-

nected function blocks (function network). It is a result of the feature decomposition.

necting these sub function.

a behavior of a system.

ECU Extract A document that describes the ECU spe-

ECU Timing TimingDescription and TimingConstraints de-

ECU Configuration Values They are a collection of all configuration val-

Execution Manifest The execution manifest defines the process

Expert Knowledge In early stages of the development when

E/E Architecture Model A model representation of the networks, gate-

Machine Manifest Description of deployment content for the

Mapping Assignment of an element (like a function or

Segment A segment is a part of a chain. A segment

Set of Test Conditions Test parameters generally used to provoke a

Timing Model A model representation of the system that

Timing Analysis Report A document summarizing the timing proper-

159 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

failure

Implementation A realization of the specification.

ECU.

interrupts.

*Knowledge*.

ways and ECUs

Analysis and Design within the AUTOSAR

cific view on the System Description. Among other information it contains the Atomic Software Components mapped to the ECU and a description of the network interfaces of the

fined for a concrete ECU taking the ECU configuration and the ECU Software Composition (including their implementation) into account.

ues for an ECU. This includes the configuration settings of the RTE with the runnable to task mapping and the configuration settings of the OS with the description of tasks and

with all its properties. It is defined for a specific machine by referencing its modes in the startup configuration. One execution mani-

measurements are not available yet, still decision have to be made to progress the development. These decisions are made based on estimates or best guesses from an experienced engineer. In the SPEM diagrams this is represented by this work product *Expert*

configuration of the machine, independent of

a task) to a hardware or software component.

can be a sub function mapped onto a computation resource or a communication link con-

is sufficiently complete to analyze the timing properties of the system e.g. through simula-

ties of the system. It can consolidate both measurement-based as well as model-based

any service instances or applications.

necting two sub functions.

tion or formal methods.

timing properties.

fest is defined per process.

Timing Requirements Document (TIMEX Extract) A document containing an explicit set of

Timing Verification Report A document that contains an overview over all

**Table 9.11: Timing-related Work Products**

160 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

supplier.

The document includes:

tion)

implementation.

Analysis and Design within the AUTOSAR

timing-related requirements. This document may be included e.g. in a specification document handed from an OEM or Tier-1 to a

**a)** timing-requirements related to the functionality (e.g. reaction time to driver ac-

**b)** timing-requirements related to the platform (e.g. load constraints for all ECUs

timing requirements contained in the system and in how far they are fulfilled by the current

to meet safety margins)

Note that updated [Appendix](#page-161-0) [A](#page-161-0) Timing Reference Platform belongs to CONC\_655 part 3. As CONC\_655 part 3 was not validated for the AUTOSAR release R22-11, this

Note that [Appendix](#page-170-0) [B](#page-170-0) TIMEX ARTI Mapping belongs to CONC\_655 part 3. As CONC\_655 part 3 was not validated for the AUTOSAR release R22-11, this content is

Note that [section](#page-26-0) [2.1](#page-26-0) Timing Requirements and Abstraction Levels belongs to CONC\_655 part 3. As CONC\_655 part 3 was not validated for the AUTOSAR release

Note that [section](#page-45-1) [4.1](#page-45-1) Timing on Functional Level - Introduction belongs to CONC\_655 part 1. As CONC\_655 part 1 was not validated for the AUTOSAR release R22-11, this

Note that [section](#page-162-0) [A.3](#page-162-0) Design of TRP on Functional Level belongs to CONC\_655 part 1. As CONC\_655 part 1 was not validated for the AUTOSAR release R22-11, this content

161 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

R22-11, this content is added as draft to the current AUTOSAR release.

content is added as draft to the current AUTOSAR release.

content is added as draft to the current AUTOSAR release.

is added as draft to the current AUTOSAR release.

added as draft to the current AUTOSAR release.

<span id="page-160-0"></span>**10 Limitations**

Analysis and Design within the AUTOSAR

<span id="page-161-0"></span>**A Timing Reference Platform**

be implemented on AP and CP based ECUs.

Setup with both parts implemented on AP:

The AUTOSAR AP Demonstrator does not consider timing aspects and there is no publicly available CP part, so a Timing Reference Platform (TRP) is built. It is required to gather experiences with unified timing and tracing on AP and CP and to validate the

<span id="page-161-2"></span>**A.2 Relation and Extensions to general AUTOSAR Demonstrator**

The TRP is based on AUTOSAR Demonstrator R19-11 (AR demonstrator) and uses the OS and FC components (esp. ara::com, ara::log). Because none of the provided applications is optimal for timing analyses, the TRP uses an own dedicated application. The TRP is built in the same way as the AP demonstrator is built, so the build process is not described in this document. If future releases of the AR demonstrator provide functions that are relevant for timing and tracing, the TRP will be upgraded to those

The reference application consists of an AP part that subscribes to a service and a second part that provides the required service. The service provider application can

Service

AP

R 19-11

R-Car H3

<span id="page-161-3"></span>**Figure A.1: Setup AP - AP**

162 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Provider

Based on AP Demonstrator

Raspberry Pi

<span id="page-161-1"></span>**A.1 Introduction**

newly developed methods.

releases.

Analysis and Design within the AUTOSAR

SOME/IP

Offer Service Subscribe to Service

Send Events

Call Method

Service Subscriber

Demonstrator

Raspberry Pi

Based on AP

R 19-11

AP

R-Car H3

Ethernet

Offer Service Subscribe to Service

Send Events

Call Method

Setup with one part on AP and one part on CP:

Service

CP

AURIX

<span id="page-162-1"></span>**Figure A.2: Setup AP - CP**

The application of TRP is designed on functional level to demonstrate, how timing can be considered in this early stage of the development process. A simple sensor/actuator system is used with an end-to-end timing constraint 150ms. Complex processing between sensor and actuator is required, but as the focus is on timing and not not functionality, details of processing are not considered. As shown in figure [A.3](#page-163-0) the processing is decomposed into multiple blocks and the end-to-end timing requirement is broken down accordingly: If a budget of 10ms for sensor and and 15ms for actuator is given, the remaining 125ms used as budgets for decomposed processing functions.

163 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

STM32

Stack

Provider

Based on CP

<span id="page-162-0"></span>**A.3 Design of TRP on Functional Level**

Additionally a frequency of 100Hz for the sensor data is specified.

Analysis and Design within the AUTOSAR

SOME/IP

Ethernet

Development Process AUTOSAR FO R22-11

Service Subscriber

Based on AP Demonstrator

Raspberry Pi

R 19-11

AP

R-Car H3

Post- Processing

post- Processor action

**A** Actuator

Pre- Processing

Main Processing

main- Processor

Communication Budgets contain network, but also RTE, BSW, Driver, ...

10ms 14ms 20ms 40ms 20ms 15ms

5ms 1ms 10ms 10ms 5ms

<span id="page-163-1"></span>**Figure A.4: Design of TRP for Abstract Platform**

The components from XP are transformed into software components for CP and AP. The budgets from XP are inherited by the software components and can be further decomposed together with the components. If the basic software is modeled in details, especially on CP, the communication budgets from XP have to be decomposed into

164 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Sensing Processing Actuating

20ms 20ms 60ms 25ms

<span id="page-163-0"></span>**Figure A.3: Design of TRP on Functional Level**

Before the software components for CP and AP can be designed and implemented, the blocks from functional level are transformed to abstract platform and the budgets are broken down fit the new structure of abstract software components. Additionally the budgets are decomposed into processing time and communication time. The result

> data- Processor

150ms

Sensor Pre Processing

sensor sensor-

Required/Provided Port Prototype

budgets for BSW components and network.

**S** Sensor Processor

10ms

Functional Decomposition

is shown figure [A.4.](#page-163-1)

100Hz

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

15ms

The software for TRP consists of an AdaptiveApplicationSoftwareComponent hpProcessingApp that subscribes to a service. The service can be provided either by a classic SWC DataPreprocessor or by an other A-SWC. The classic SWC is used to

The service interface consists of an Event that provides the sensor data as uint\_32 and a method that can be called to invoke an action at the provider. The sensor data is incremented periodically (internally by using an internal abstract sensor) and reset to 0 after reaching a value of 26. If the sensor data is greater than 25, the method action from service interface is called by hpProcessingApp to trigger the actuator. The

Classic Platform

<span id="page-164-2"></span>**Figure A.5: VFB View on CP - AP variant**

The application HpProcessingApp comprises implicitly and explicitly created threads. The complex internal structure is needed to show different types of thread creation and activation. When the application is started, it starts service discovery and registers a callback, that is called when the service is available. The generator of AUTOSAR demonstrator is used to generate C++ code for service interface and for network bind-

A callback(cb\_wegres\_sensor) is registered for the event with sensor data. The callback is executed in a dedicated, implicitly created thread, when new sensor data is received. This is managed by ara::com in a way that is transparent for the application.

165 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

S/R Interface: SensorDataInterface S/R Data Element: SensorData

C/S Operation: Action( intensity, return\_value )

C/S Interface: ActuatorInterface

<span id="page-164-0"></span>**A.4 Software Application of TRP**

build a distributed system with one AP ECU and one CP ECU.

Virtual connector created/established during

<span id="page-164-1"></span>**A.4.1 Software Application of AP Subscriber**

ing to SOME/IP.

Service Provider on

DataPreprocessor

Service interface

SensorDataPort ActuatorPort

service discovery and registration

functionality is intentionally kept simple, because the focus is on timing.

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

Service Subscriber

cpapservicePort

hpProcessingApp

Service Interface SensorActuatorService

Method: action( IN intensity, OUT return\_value )

Event: sensorData

on Adaptive Platform

For each received event 8 worker threads are created(extra\_worker\_X) and the

A periodic thread thread(wgres\_periodic) checks for availability of new data. In case of new data, it activates thread (wgres\_trigger), that finally calls the action

processed data is prepared next step after all worker threads have finished.

tra\_main

cb\_wgres

<span id="page-165-0"></span>**A.4.2 Software Application of CP Provider**

SOME/IP service e.g. with a SOME/IP-Transformer.

The RTE Events that activate the Runnalbes are not shown here.

cessor from above.

<span id="page-165-1"></span>**Figure A.6: Internal strucure of AP subscriber**

As there is no public AUTOSAR demonstrator for the classic platform, the implementation of service provider for CP is vendor specific. ARXML files with SWCs are provided; the contained SWC RootComposition can be used to implement the SWC DataPrepro-

The service provider consists of two SWCs: SensorProcessor provides the sensor data via a sender/receiver port and PostProcessor with a client/server port to process data and trigger final (brake) action. Both ports have to be made avaliable as a

SWC SensorProcessor is composed of two SWCs: Filter reads and filters the sensor data and Adjustment sends the sensor data periodically after adjustment.

166 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

method.

Analysis and Design within the AUTOSAR

AP

\_service cb\_wgres\_sensor

\_trigger

wgres \_periodic

wgres

Kernel incl. EthDriver, TCP/IP SOME/IP Daemon

Explicitly created thread Implicitly created thread

SWC RootComposition

Runnable AdjustData

Runnable SendData

SOME/IP Transformer makes these ports

SWC PostProcessor directly implements the action in three Runnalbes. Depending on the implementation stack and hardware the performed action can be visualized (e.g.

SWC SensorProcessor

SWC Filter SWC Adjustment

Runnable FilterData

ECU

I/O

<span id="page-166-2"></span>**Figure A.7: Internal strucure of CP provider**

The implementation of service provider for AP is very simple and straight forward: The service is offered immediately at startup. When sending of sensor data is started a new thread is created that sends the incremented sensor data and sleeps for 250ms before sending next value. If the action method is called, a message is written to logger.

As the TRP is based on the AR demonstrator the hardware support is the same for AP part (tested with Renesas H3 and Rasperry Pi 3). For CP part different commercial solutions were used, so HW support depends on vendor. Additionally an Ethernet

167 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

switch is necessary and a monitoring port is highly recommended.

Runnable ReadSensor

Abstraction Software

Sensor

Component

<span id="page-166-0"></span>**A.4.3 Software Application of AP Provider**

<span id="page-166-1"></span>**A.5 Hardware Setup of TRP**

LED on evaluation board).

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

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

<span id="page-167-0"></span>**A.6 Tracing and Measurement on TRP**

OS level, Linux lttng hooks are used to call ARTI hooks.

<span id="page-167-3"></span>**A.7 Evaluation of requirements on TRP**

event chains a timing requirement of 100ms is applied.

Virtual connector created/established during service

Service interface TDE Timing Description Event

TDE Operation

> • Operation Call Received • Operation Call Response Sent

discovery and registration

DataPreprocessor

The service subscriber application uses the ara::log tracing API to insert user based trace events. The ara::com FC implements trace events of the ara::log API for subscribing to the service and for sending and receiving messages of the service. On

On CP, VFB Trace and ARTI Hooks are used to trace the application. On OS level, either vendor specific hooks are mapped to ARTI hooks, or the ARTI hooks are written directly into the OS code. The OS hooks trace task switches and task state changes. On VFB level, the RTE VFB Tracing Hooks are mapped to according ARTI hooks.

In order to guide the development and integration regarding temporal characteristics of components and systems, the Timing Reference Platform (TRP) highlights the capabilities of specifying timing requirements imposed on a system and its components. This enables the conduct of timing analysis and exploration as well as the comparison of results against timing requirements. The necessary tools to do so are specified within the document AUTOSAR\_TPS\_TimingExtensions. In order to evaluate end-2-end requirements on a distributed system, an event chain has to be constructed, that starts at the availability of sensor data and ends at the reaction in the actuator. For the whole

Observable location

<span id="page-167-4"></span>**Figure A.8: Event chain covering an CP - AP communication**

168 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

TDE Chain

<span id="page-167-1"></span>**A.6.1 Tracing and Measurement on AP**

<span id="page-167-2"></span>**A.6.2 Tracing and Measurement on CP**

Analysis and Design within the AUTOSAR

hpProcessingApp

cpapservicePort

TDE Service Instance Method

• Adaptive Method Called • Adaptive Method Response Received

Starting point are events, which specify observable locations within the system at which something happens, i.e., an internal state is changed. As depicted in Figure [A.8,](#page-167-4) in case of the Timing Reference Platform (TRP), such events are, for example, Operation Call Received, Operation Call Response Sent on the Classic Plattform and Adaptive Method Called and Adaptive Method Response Received on the Adaptive Platform. With the help of an event chain, then, a cause-effect relationship between the Classic and the Adaptive Platform is created. In other words, a port access on the one platform plays the role of a stimulus event and another port access on the other platform plays the role of a response event. Finally, this event chain can be referenced by a timing constraint, e.g., Latency Timing Constraint that allows one to make a specific timing demand which can be measured and evaluated on the actual system. For reaction on

sensor data a Latency Timing Constraint of 100ms is used (see Figure [A.9\)](#page-168-0).

Variable Data

<span id="page-168-0"></span>**Figure A.9: End-2-end Event Chain with Segments**

Because the cross-platform communication might not only imply cross-core but also network communication the execution of the calling runnable entity might take quite some time. As a consequence, an execution time constraint which specifies a minimum (10ms) and maximum (11ms) time boundary for the net or gross execution of this

The tracing itself as well as the trace analysis process is out of scope of AUTOSAR. There are various commercial and non-commercial tools available that are able to perform the necessary tracing and analysis. Ideally, the related ASAM ARTI standard should be used for tracing. However, the output of the analysis shall serve as input for the validation against the AUTOSAR timing constraints. In case of the TRP, the

169 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

runnable entity is added.

DataPreprocessor

Analysis and Design within the AUTOSAR

Development Process AUTOSAR FO R22-11

hpProcessingApp

time

cpapservicePort

Method

TDE

TDE

TDE Operation

100 ms

TDE

Prototype

2

Service Instance

1 3 4

Service Instance Event Variable Data Prototype Sent Adaptive Event Received

Operation Call Received Adaptive Method Called

TDE Chain 4 3

TDE Chain 1 2

measurements shall evaluate the timings defined in the TIMEX constraints and show a

170 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

valid timing.

Analysis and Design within the AUTOSAR

TIMEX specifies timing behavior and timing constraints on specific events that happen in the AUTOSAR application. The so called Timing Description Events of TIMEX (TDEs) are defined on the system model level. In order to verify the requirements set with TIMEX, the actual system behavior needs to be measured. Measuring the timing behavior is usually done by collecting the events in a trace with timestamps with a consecutive analysis of the times elapsed between the events. To trace the events, the application has to implement so called trace points, where the desired event is written

As TDEs are defined on system level, they are not directly related to the executed code. Depending on the further detailing of the model, the actual implementation may look different on various systems. As a consequence, the existing tracing hooks of AUTOSAR (VFB tracing, ara::log tracing, ARTI), which focus on implementation level,

This chapter is a guideline how Timing Description Events can be mapped to implementation level tracing mechanisms. It is not normative, only explanatory. It is not exhaustive, especially as some TDEs are hard to map to any code in the application,

The following tables show how Timing Description Events of the AUTOSAR Classic Platform map to VFB Trace events of the RTE and further to ARTI tracing hooks, if

invocation/return of Rte\_Dread\_<port>\_<vdp>() invocation/return of Rte\_Iread\_<re>\_<port>\_<vdp>() invocation/return of Rte\_Receive\_<port>\_<vdp>(<data) VFB Trace Event Rte\_Arti\_ReadHook\_<cts>\_<port>\_<vdp>\_Start/Return(<data>)

> Rte\_Arti\_DreadHook\_<cts>\_<port>\_<vdp>\_Start/Return() Rte\_Arti\_IreadHook\_<cts>\_<re>\_<port>\_<vdp>\_Start/Return()

Rte\_Arti\_ReceiveHook\_<cts>\_<port>\_<vdp>\_Start/

171 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

or are implementation specific in a way that there is no guidance possible.

Code Location invocation/return of Rte\_Read\_<port>\_<vdp>(<data>)

<span id="page-170-2"></span>**B.2 Mapping on AUTOSAR Classic Platform**

<span id="page-170-3"></span>**TIMEX Event TDEventVariableDataPrototype Event Type VariableDataPrototypeReceived**

Return(<data>)

<span id="page-170-0"></span>**B TIMEX ARTI Mapping**

cannot be mapped easily to the TIMEX events.

<span id="page-170-1"></span>**B.1 Introduction**

to the trace.

available.

Analysis and Design within the AUTOSAR

ARTI ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

Remarks Depending on the use case, the Start or Return VFB Trace Hook should

**Table B.1: Mapping of VariableDataPrototypeReceived**

invocation/return of Rte\_Iwrite\_<re>\_<port>\_<vdp>() invocation/return of Rte\_Send\_<port>\_<vdp>(<data) VFB Trace Event Rte\_Arti\_WriteHook\_<cts>\_<port>\_<vdp>\_Start/Return(<data>)

<instance\_ptr|0>, Write\_Start/Return, numberOf(

ARTI ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

Remarks Depending on the use case, the Start or Return VFB Trace Hook should

**Table B.2: Mapping of VariableDataPrototypeSent**

param... ) , <data>)

param... ) , <data>)

param... ) , <data>)

param... ) , <data>)

Code Location invocation/return of Rte\_Write\_<port>\_<vdp>(<data>)

param... ) , <data>)

param... ) , <data>)

param... ) , <data>)

Code Location invocation of Rte\_Call\_<port>\_<op>(<data>)

param... ) , <data>)

VFB Trace Event Rte\_Arti\_CallHook\_<cts>\_<port>\_<op>\_Start(<data>)

ARTI ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>), <instance\_ptr|0>, Call\_Start, numberOf(

**Table B.3: Mapping of OperationCalled**

172 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

be used.

<span id="page-171-0"></span>**TIMEX Event TDEventVariableDataPrototype Event Type VariableDataPrototypeSent**

be used.

<span id="page-171-1"></span>**TIMEX Event TDEventOperation Event Type OperationCalled**

<span id="page-171-2"></span>**TIMEX Event TDEventOperation**

**Event Type OperationCallResponseReceived**

<instance\_ptr|0>, Read\_Start/Return, numberOf(

<instance\_ptr|0>, DRead\_Start/Return, numberOf(

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>), <instance\_ptr|0>, IRead\_Start/Return, numberOf(

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>), <instance\_ptr|0>, Receive\_Start/Return, numberOf(

Rte\_Arti\_IwriteHook\_<cts>\_<re>\_<port>\_<vdp>\_Start/Return() Rte\_Arti\_SendHook\_<cts>\_<port>\_<vdp>\_Start/Return(<data>)

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>), <instance\_ptr|0>, IWrite\_Start/Return, numberOf(

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>), <instance\_ptr|0>, Send\_Start/Return, numberOf(

Analysis and Design within the AUTOSAR

Code Location synchronous: return of Rte\_Call\_<port>\_<op>(<data>)

param... ) , <data>)

param... ) , <data>)

(see SWS\_RTE, OperationInvokedEvent)

(see SWS\_RTE, OperationInvokedEvent)

VFB Trace Event Rte\_Arti\_Runnable\_<cts>\_<op>\_Return() ARTI ARTI\_TRACE(USER,AR\_CP\_RTE\_RUNNABLE,

Code Location invocation of Rte\_Switch\_<port>\_<md>(<mode>))

VFB Trace Event Rte\_Arti\_Runnable\_<cts>\_<op>\_Start() ARTI ARTI\_TRACE(USER,AR\_CP\_RTE\_RUNNABLE,

VFB Trace Event synchronous:

ARTI synchronous:

asynchronous:

aynchronous:

event.

<span id="page-172-0"></span>**TIMEX Event TDEventOperation Event Type OperationCallReceived** Code Location invocation of <op>(<data>)

<span id="page-172-1"></span>**TIMEX Event TDEventOperation**

**Event Type OperationCallResponseSent** Code Location return of <op>(<data>)

<span id="page-172-2"></span>**TIMEX Event TDEventModeDeclaration Event Type ModeDeclarationSwitchInitiated**

<span id="page-172-3"></span>**TIMEX Event TDEventModeDeclaration**

**Event Type ModeDeclarationSwitchCompleted**

ARTI n/a

asynchronous: return of Rte\_Result\_<port>\_<op>(<data>)

<instance\_ptr|0>, Call\_Return, numberOf(

Remarks In case of asynchronous calls, all Rte\_Response events should be traced

**Table B.4: Mapping of OperationCallResponseReceived**

shortNameOf(<cts>),0,RteRunnable\_Start,idOf<op>)

shortNameOf(<cts>),0,RteRunnable\_Return,idOf<op>)

**Table B.6: Mapping of OperationCallResponseSent**

**Table B.7: Mapping of ModeDeclarationSwitchInitiated**

173 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

VFB Trace Event Rte\_Arti\_SwitchHook\_<cts>\_<port>\_<md>\_Start(<mode>)

**Table B.5: Mapping of OperationCallReceived**

<instance\_ptr|0>, Response\_Return, numberOf(

Rte\_Arti\_CallHook\_<cts>\_<port>\_<op>\_Return(<data>)

Rte\_Arti\_ResultHook\_<cts>\_<port>\_<op>\_Return(<data>)

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

ARTI\_TRACE\_N(USER, ARTI\_CP\_RTE\_API, shortNameOf(<cts>),

to ARTI. Only the ones returning RTE\_E\_OK shall be mapped to the TIMEX

Analysis and Design within the AUTOSAR

Code Location invocation of Rte\_SwitchAck\_<port>\_<md>())

Code Location invocation of Rte\_Trigger\_<port>\_<trigger>())

VFB Trace Event Rte\_Arti\_Runnable\_<cts>\_<re>\_Start()

ARTI ARTI\_TRACE(USER,AR\_CP\_RTE\_RUNNABLE,

<span id="page-173-2"></span>**TIMEX Event TDEventSwcInternalBehavior Event Type RunnableEntityActivated** Code Location (implementation specific)

<span id="page-173-3"></span>**TIMEX Event TDEventSwcInternalBehavior Event Type RunnableEntityStarted** Code Location invocation of <re>(<data>))

VFB Trace Event Rte\_Arti\_Runnable\_<cts>\_<re>\_Start() ARTI ARTI\_TRACE(USER,AR\_CP\_RTE\_RUNNABLE,

ARTI n/a

ARTI n/a

VFB Trace Event n/a ARTI n/a

<span id="page-173-0"></span>**TIMEX Event TDEventTrigger Event Type TriggerActivated**

<span id="page-173-1"></span>**TIMEX Event TDEventTrigger Event Type TriggerReleased** Code Location invocation of <re>())

VFB Trace Event Rte\_Arti\_SwitchAckHook\_<cts>\_<port>\_<md>\_Start()

**Table B.8: Mapping of ModeDeclarationSwitchCompleted**

invocation of Rte\_IrTrigger\_<re>\_<trigger>()) VFB Trace Event Rte\_Arti\_TriggerHook\_<cts>\_<port>\_<trigger>\_Start()

**Table B.9: Mapping of TriggerActivated**

(see SWS\_RTE, External/InternalTriggerOccurredEvent)

**Table B.10: Mapping of TriggerReleased**

**Table B.11: Mapping of RunnableEntityActivated**

shortNameOf(<cts>),0,RteRunnable\_Start,idOf<re>)

**Table B.12: Mapping of RunnableEntityStarted**

174 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Rte\_Arti\_IrTriggerHook\_<cts>\_<re>\_<trigger>\_Start()

Rte\_Arti\_IrTriggerHook\_<cts>\_<re>\_<trigger>\_Start()

shortNameOf(<cts>),0,RteRunnable\_Start,idOf<re>)

Analysis and Design within the AUTOSAR

<span id="page-174-0"></span>**TIMEX Event TDEventSwcInternalBehavior Event Type RunnableEntityTerminated** Code Location return of <re>(<data>))

<span id="page-174-1"></span>**TIMEX Event TDEventSwcInternalBehavior Event Type RunnableEntityVariableAccess**

Return(<data>)

Return(<data>)

be used.

<span id="page-174-2"></span>**TIMEX Event TDEventBswInternalBehavior Event Type BswModuleEntityActivated** Code Location (implementation specific)

<span id="page-174-3"></span>**TIMEX Event TDEventBswInternalBehavior Event Type BswModuleEntityStarted**

ARTI n/a

VFB Trace Event n/a ARTI n/a

VFB Trace Event Rte\_Arti\_Runnable\_<cts>\_<re>\_Return() ARTI ARTI\_TRACE(USER,AR\_CP\_RTE\_RUNNABLE,

Code Location invocation/return of Rte\_Read\_<port>\_<vdp>(<data>)

shortNameOf(<cts>),0,RteRunnable\_Return,idOf<re>)

invocation/return of Rte\_IrvWrite\_<re>\_<irvdp>(<data>) invocation/return of Rte\_IrvIwrite\_<re>\_<irvdp>() VFB Trace Event Rte\_Arti\_ReadHook\_<cts>\_<port>\_<vdp>\_Start/Return(<data>)

Rte\_Arti\_ReceiveHook\_<cts>\_<port>\_<vdp>\_Start/

Rte\_Arti\_IrvWriteHook\_<cts>\_<re>\_<irvdp>\_Start/

Remarks Depending on the use case, the Start or Return VFB Trace Hook should

**Table B.14: Mapping of RunnableEntityVariableAccess**

**Table B.15: Mapping of BswModuleEntityActivated**

175 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Rte\_Arti\_DreadHook\_<cts>\_<port>\_<vdp>\_Start/Return() Rte\_Arti\_IreadHook\_<cts>\_<re>\_<port>\_<vdp>\_Start/Return()

Rte\_Arti\_WriteHook\_<cts>\_<port>\_<vdp>\_Start/Return(<data>) Rte\_Arti\_IwriteHook\_<cts>\_<re>\_<port>\_<vdp>\_Start/Return() Rte\_Arti\_SendHook\_<cts>\_<port>\_<vdp>\_Start/Return(<data>) Rte\_Arti\_IrvReadHook\_<cts>\_<re>\_<irvdp>\_Start/Return() Rte\_Arti\_IrvIreadHook\_<cts>\_<re>\_<irvdp>\_Start/Return()

Rte\_Arti\_IrvIwriteHook\_<cts>\_<re>\_<irvdp>\_Start/Return()

**Table B.13: Mapping of RunnableEntityTerminated**

invocation/return of Rte\_Dread\_<port>\_<vdp>() invocation/return of Rte\_Iread\_<re>\_<port>\_<vdp>() invocation/return of Rte\_Receive\_<port>\_<vdp>(<data) invocation/return of Rte\_Write\_<port>\_<vdp>(<data>) invocation/return of Rte\_Iwrite\_<re>\_<port>\_<vdp>() invocation/return of Rte\_Send\_<port>\_<vdp>(<data) invocation/return of Rte\_IrvRead\_<re>\_<irvdp>() invocation/return of Rte\_IrvIread\_<re>\_<irvdp>()

Analysis and Design within the AUTOSAR

Code Location if BswSchedulableEntity: invocation of <entity>()

n/a (no event for CAT-1 interrupt) n/a (no event for CAT-2 ISR)

ARTI ARTI\_TRACE(USER,AR\_CP\_SCHM\_SCHEDULABLE,

<span id="page-175-0"></span>**TIMEX Event TDEventBswInternalBehavior Event Type BswModuleEntityTerminated**

<span id="page-175-1"></span>**TIMEX Event TDEventBswModule Event Type BswMEntryCalled**

VFB Trace Event n/a ARTI n/a

Code Location invocation of <entity>()

Code Location if BswSchedulableEntity: return of <entity>()

n/a (no event for CAT-1 interrupt) n/a (no event for CAT-2 ISR)

ARTI ARTI\_TRACE(USER,AR\_CP\_SCHM\_SCHEDULABLE,

(only if synchronous!)

VFB Trace Event SchM\_Arti\_Schedulable\_<bsnp>\_<entity>\_Start()

if BswInterruptEntity(CAT1): invocation of CAT-1 interrupt if BswInterruptEntity(CAT2): invocation of CAT-2 ISR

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

**Table B.18: Mapping of BswMEntryCalled**

176 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

ARTI\_TRACE(NOSUSP,AR\_CP\_ARTI\_CAT1ISR,

ARTI\_TRACE(NOSUSP,AR\_CP\_OS\_CAT2ISR,

n/a (no tracepoint for SchM called entity)

if BswCalledEntity: invocation of <entity>(<data>) called by SchM\_Call()

Analysis and Design within the AUTOSAR

**Table B.19: Mapping of BswMEntryCallReturned**

**Table B.20: Mapping of ModeDeclarationRequested**

**Table B.21: Mapping of ModeDeclarationSwitchInitiated**

**Table B.22: Mapping of ModeDeclarationSwitchCompleted**

**Table B.23: Mapping of ISignalSentToCOM**

**Table B.24: Mapping of ISignalAvailableForRTE**

177 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

<span id="page-176-0"></span>**TIMEX Event TDEventBswModule Event Type BswMEntryCallReturned** Code Location return of <entity>()

<span id="page-176-1"></span>**TIMEX Event TDEventBswModeDeclaration Event Type ModeDeclarationRequested** Code Location Receiving Bsw\_modeRequestPort

<span id="page-176-2"></span>**TIMEX Event TDEventBswModeDeclaration Event Type ModeDeclarationSwitchInitiated** Code Location Sending Bsw\_modeSwitchPort

<span id="page-176-3"></span>**TIMEX Event TDEventBswModeDeclaration Event Type ModeDeclarationSwitchCompleted**

Code Location return from Com\_ReceiveSignal()

VFB Trace Event Rte\_Arti\_ComHook\_<signal>\_SigTx(<data>)

VFB Trace Event Rte\_Arti\_ComHook\_<signal>\_SigRx(<data>)

Code Location Switch done (OS internal)

<span id="page-176-4"></span>**TIMEX Event TDEventISignal Event Type ISignalSentToCOM**

<span id="page-176-5"></span>**TIMEX Event TDEventISignal**

**Event Type ISignalAvailableForRTE**

Code Location invocation of Com\_SendSignal()

VFB Trace Event n/a ARTI n/a

VFB Trace Event n/a ARTI n/a

VFB Trace Event n/a ARTI n/a

VFB Trace Event n/a ARTI n/a

ARTI n/a

ARTI n/a

Analysis and Design within the AUTOSAR

<span id="page-177-0"></span>**B.3 Mapping on AUTOSAR Adaptive Platform**

<span id="page-177-1"></span>**TIMEX Event TDEventServiceInstanceEvent**

<span id="page-177-2"></span>**TIMEX Event TDEventServiceInstanceEvent**

<span id="page-177-3"></span>**TIMEX Event TDEventServiceInstanceMethod**

<span id="page-177-4"></span>**TIMEX Event TDEventServiceInstanceMethod Event Type adaptiveMethodCallReceived**

Code Location invocation of the method of the service

**Event Type adaptiveMethodCalled**

**Event Type adaptiveEventSent**

(SWS\_CM\_00181)

data\_Callback\_();

Remarks The example code location refers to DDS binding

Code Location invocation of the Event::Send() method (SWS\_CM\_00162)

skeleton/event\_dispatcher.h EventDispatcher::Send();

Code Location invocation of the ServiceInterface method (SWS\_CM\_00196)

Remarks The example code location refers to SOME/IP binding

Remarks The example code location refers to SOME/IP binding

**Event Type adaptiveEventReceived**

described in Appendix A.

DltMessage n/a

DltMessage n/a

DltMessage n/a

DltMessage n/a

Example Code Location in APD

Example Code Location in APD

Example Code Location in APD

Example Code Location in APD

The following tables show how Timing Description Events of the AUTOSAR Adaptive Platform map to ara::log trace events and further to ARTI trace events, if available. The code location in APD is an example referring to the timing reference platform as

Code Location invocation of the handler registered with Event::SetReceiveHandler()

**Table B.25: Mapping of adaptiveEventReceived**

ara-api/com/include/public/ara/com/internal/

**Table B.26: Mapping of adaptiveEventSent**

ara-api/com/include/public/ara/com/internal/

vsomeip/proxy/vsomeip\_method\_impl.h ara::core::Future<> operator()()

**Table B.27: Mapping of adaptiveMethodCalled**

ara-api/com/include/public/ara/com/internal/ vsomeip/skeleton/vsomeip\_service\_impl\_base.h

void HandleCall(): UnmarshalAndCall()

**Table B.28: Mapping of adaptiveMethodCallReceived**

178 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

dds\_idl/event\_data\_reader\_listener.h

ara-api/com/include/public/ara/com/internal/

EventDataReaderListener::on\_data\_available():

Analysis and Design within the AUTOSAR

ara-api/core/core-types/include/public/ara/core/future.h

T get(): return GetResult().ValueOrThrow();

ara-api/com/include/public/ara/com/internal/ vsomeip/skeleton/vsomeip\_service\_impl\_base.h

void HandleCall(): future.GetResult()

**Table B.30: Mapping of adaptiveMethodResponseSent**

179 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Remarks Besides the Example Code Location, there are other return paths to consider.

**Table B.29: Mapping of adaptiveMethodResponseReceived**

<span id="page-178-0"></span>**TIMEX Event TDEventServiceInstanceMethod Event Type adaptiveMethodResponseReceived** Code Location return of the ServiceInterface method

<span id="page-178-1"></span>**TIMEX Event TDEventServiceInstanceMethod Event Type adaptiveMethodResponseSent** Code Location return of the method of the service

Example Code Location in APD

Example Code Location in APD

DltMessage n/a

DltMessage n/a

Analysis and Design within the AUTOSAR

<span id="page-179-0"></span>**C History of Constraints and Specification Items**

**R4.1.3**

<span id="page-179-2"></span>**C.1.1 Changed Constraints in R4.1.3**

<span id="page-179-3"></span>**C.1.2 Added Constraints in R4.1.3**

No constraints were added in this release.

<span id="page-179-4"></span>**C.1.3 Deleted Constraints in R4.1.3**

**AUTOSAR R4.1.3**

No constraints were deleted in this release.

<span id="page-179-6"></span>**C.2.1 Changed Specification Items in R4.1.3**

<span id="page-179-7"></span>**C.2.2 Added Specification Items in R4.1.3**

No specification items were added in this release.

<span id="page-179-8"></span>**C.2.3 Deleted Specification Items in R4.1.3**

No specification items were deleted in this release.

No specification items were changed in this release.

No constraints were changed in this release.

<span id="page-179-1"></span>**C.1 Constraint History of this Document related to AUTOSAR**

<span id="page-179-5"></span>**C.2 Specification Items History of this Document related to**

180 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Analysis and Design within the AUTOSAR

<span id="page-180-0"></span>**D List of figures, list of tables, and index**

[1.1 Overview of aspects for timing analysis](#page-12-1) . . . . . . . . . . . . . . . . . . 13

[steering project.](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [1.3 Software architecture of the above introduced active steering project.](#page-15-0) . . 16 [1.4 ISO 3888-2 "elk test" schematic overview](#page-15-1) . . . . . . . . . . . . . . . . . 16

[\(AUTOSAR Adaptive Platform\).](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . 17 [1.6 Software architecture of the above introduced active steering project.](#page-16-2) . . 17 [2.1 Timing Requirements Abstraction Levels and Decompositions](#page-27-0) . . . . . . 28

[V-model](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [3.2 Mapping of a function network to a component network](#page-37-0) . . . . . . . . . 38

[responding to response times](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . 39

[process](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [4.1 Functional Architecture Models and Functional Timing Models](#page-45-3) . . . . . 46 [4.2 Generic Functional Architecture Concepts](#page-46-0) . . . . . . . . . . . . . . . . . 47 [4.3 Decomposition of functions](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [4.4 Use case Diagram: Function-level](#page-52-1) . . . . . . . . . . . . . . . . . . . . . 53

[quirements for a new feature \(vehicle function\)"](#page-54-1) . . . . . . . . . . . . . . 55

[\(vehicle function\) into a Functional Architecture"](#page-55-2) . . . . . . . . . . . . . 56

[Architecture to a hardware components network"](#page-57-1) . . . . . . . . . . . . . 58

[events to observable events"](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . 60 [5.1 Use case diagram: E2E](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 62

[from End-to-End timing requirements"](#page-63-0) . . . . . . . . . . . . . . . . . . . 64

[from an existing implementation"](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . 66

[for functional interfaces based on Signals/Parameters"](#page-67-1) . . . . . . . . . . 68

[against guarantees"](#page-68-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69

[of a distributed implementation"](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . 71

[Oriented Communication \(SOC\)"](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . 73

[1.2 Set-up and end-to-end-timing requirement \(red line\) from an active](#page-14-0)

[1.5 Active steering project augmented by camera based obstacle avoidance](#page-16-1)

[3.1 Application of timing analysis in a development process according to the](#page-35-0)

[3.3 Iterative and hierarchical top down budgeting of timing requirements cor-](#page-38-1)

[3.4 SPEM Process model from AUTOSAR Methodology for system design](#page-42-0)

[4.5 SPEM process model for Function-level use case "Identify timing re-](#page-54-1)

[4.6 SPEM process model for Function-level use case "Partition a feature](#page-55-2)

[4.7 SPEM process model for Function-level use case "Map a Functional](#page-57-1)

[4.8 SPEM process model for Function-level use case "From function-level](#page-59-0)

[5.2 SPEM process model for E2E use case "Derive per-hop time budgets](#page-63-0)

[5.3 SPEM process model for E2E use case "Deriving timing requirements](#page-65-1)

[5.4 SPEM process model for E2E use case "Specify Timing Requirements](#page-67-1)

[5.5 SPEM process model for E2E use case "Verify timing requirements](#page-68-2)

[5.6 SPEM process model for E2E use case "Trace-based timing verification](#page-70-1)

[5.7 SPEM process model for E2E use-case "Introduction of Service-](#page-72-1)

181 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

**List of Figures**

Analysis and Design within the AUTOSAR

[5.8 E2E use-case "Introduction of Service-Oriented Communication" in Tim-](#page-73-0)

[6.3 SPEM process model for ECU use case "Integration of new communi-](#page-79-1)

[6.4 SPEM process model for ECU use case "Design and configuration of a](#page-83-2)

[6.5 SPEM process model for ECU use case "Remapping of an existing com-](#page-86-2)

[6.6 SPEM process model for ECU use case "Optimizing the communication](#page-88-1)

[7.3 SPEM process model for ECU use case "Create Timing Model of the](#page-95-0)

[7.4 SPEM process model for ECU use case "Create Timing Model of the](#page-95-1)

[7.5 SPEM process model for ECU use case "Collect Timing Information of](#page-97-0)

[7.6 SPEM process model for ECU use case "Derive timing properties of an](#page-99-4)

[8.1 Illustration of hierarchy between use cases, timing properties, and timing](#page-113-0)

[8.2 The interplay between different timing methods, timing properties and](#page-113-1)

[8.7 The figure illustrates the relation between the timing method, the timing](#page-122-1) [property, the constraint and qualifiers \(see text for more details\). Here,](#page-122-1)

[8.8 Illustration of the relation of the actual occupation and the load over time.](#page-127-0)

The load L(t, twindow) [is the average of the occupation over the interval](#page-127-0)

182 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[ing Reference Platform](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [6.1 Focus of this chapter: bus timing in networks](#page-75-0) . . . . . . . . . . . . . . . 76 [6.2 Use case Diagram: Timing Analysis for Network](#page-76-0) . . . . . . . . . . . . . 77

[cation"](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80

[new network"](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84

[munication link"](#page-86-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87

[timings"](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [7.1 Focus of this chapter: scheduling and code execution time inside ECUs](#page-90-0) 91 [7.2 Use case diagram: Timing Analysis for ECU](#page-92-0) . . . . . . . . . . . . . . . . 93

[entire ECU CP"](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96

[entire ECU AP"](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96

[a SWE"](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98

[executable entity"](#page-99-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [7.7 SPEM process model for ECU use-case "Verification of Timing"](#page-101-1) . . . . . 102 [7.8 SPEM process model for ECU use case "Debug Timing"](#page-103-0) . . . . . . . . . 104 [7.9 SPEM process model for ECU use-case "Optimize Timing of an ECU"](#page-106-3) . 107 [7.10 SPEM process model for ECU use-case "Integrate a new function"](#page-111-0) . . . 112

[methods \(and related sections\).](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . 114

[constraints](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [8.3 Task states and transitions as defined by AUTOSAR OS BCC](#page-114-3) . . . . . . 115 [8.4 Task states and transitions as defined by AUTOSAR OS ECC](#page-114-4) . . . . . . 115 [8.5 Timing parameters visualised in a trace \(all related to TASK B\)](#page-115-0) . . . . . 116 [8.6 Timing parameters related to TASK B \(here a non-terminating ECC task\)](#page-117-0) 118

[the actual implementation does not fulfill the requirement.](#page-122-1) . . . . . . . . 123

twindow [till the point in time](#page-127-0) t. . . . . . . . . . . . . . . . . . . . . . . . . . 128 [9.1 Overview of common elements relevant for a timing model](#page-157-2) . . . . . . . . 158 [A.1 Setup AP - AP](#page-161-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [A.2 Setup AP - CP](#page-162-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [A.3 Design of TRP on Functional Level](#page-163-0) . . . . . . . . . . . . . . . . . . . . . 164 [A.4 Design of TRP for Abstract Platform](#page-163-1) . . . . . . . . . . . . . . . . . . . . 164 [A.5 VFB View on CP - AP variant](#page-164-2) . . . . . . . . . . . . . . . . . . . . . . . . 165

Analysis and Design within the AUTOSAR

[A.6 Internal strucure of AP subscriber](#page-165-1) . . . . . . . . . . . . . . . . . . . . . 166 [A.7 Internal strucure of CP provider](#page-166-2) . . . . . . . . . . . . . . . . . . . . . . . 167 [A.8 Event chain covering an CP - AP communication](#page-167-4) . . . . . . . . . . . . . 168 [A.9 End-2-end Event Chain with Segments](#page-168-0) . . . . . . . . . . . . . . . . . . . 169

[1.1 Acronyms and Abbreviations](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 19 [1.2 Glossary of Terms](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [1.3 List of all use-cases in this document](#page-21-4) . . . . . . . . . . . . . . . . . . . . 22 [1.4 ECU Integrator](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [1.5 E/E Architect](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [1.6 Function Architect](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [1.7 Function Engineer](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [1.8 Network Data Engineer](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [1.9 Software Architect](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [1.10 Software Component Developer](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . 24 [1.11 Test Engineer](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [1.12 Timing Engineer](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.1 Functional Modeling Languages](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . 50 [4.2 List of Function-level specific use cases](#page-51-0) . . . . . . . . . . . . . . . . . . 52

[4.3 Characteristic Information of "Identify timing requirements for a new fea-](#page-52-2)

[4.4 Characteristic Information of "Partition a feature \(vehicle function\) into a](#page-54-2)

[4.5 Characteristic Information of "Map a Functional Architecture to a hard-](#page-55-3)

[4.6 Characteristic Information of "From function-level events to observable](#page-57-2)

[5.2 Characteristic Information of E2E use case "Derive per-hop time bud-](#page-62-2)

[6.3 Characteristic Information of NW UC "Design and configuration of a new](#page-80-2)

[6.4 Characteristic Information of NW UC "Remapping of an existing commu-](#page-83-3)

[6.5 Characteristic Information of NW UC "Optimizing the communication](#page-86-3)

183 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[ture \(vehicle function\)" use case](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . 54

[Functional Architecture" use case](#page-54-2) . . . . . . . . . . . . . . . . . . . . . 56

[ware components network" use case](#page-55-3) . . . . . . . . . . . . . . . . . . . 57

[events" use case](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [5.1 List of use cases related to end-to-end timing](#page-60-3) . . . . . . . . . . . . . . . 62

[gets from End-to-End time requirements"](#page-62-2) . . . . . . . . . . . . . . . . . 63 [5.3 Characteristic Information of this E2E use case](#page-64-2) . . . . . . . . . . . . . . 65 [5.4 Characteristic Information of this E2E use case](#page-65-2) . . . . . . . . . . . . . . 66 [5.5 Characteristic Information of this E2E use case](#page-67-2) . . . . . . . . . . . . . . 68 [5.6 Characteristic Information of this E2E use case](#page-69-1) . . . . . . . . . . . . . . 70 [5.7 Characteristic Information of this E2E use case](#page-71-1) . . . . . . . . . . . . . . 72 [6.1 List of network specific use cases](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . 77 [6.2 Characteristic Information of NW UC "Integration of new communication"](#page-77-1) 78

[network"](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82

[nication link"](#page-83-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85

[timings"](#page-86-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88

**List of Tables**

Analysis and Design within the AUTOSAR

[7.1 Mapping of generic terms to platform specific terms](#page-89-2) . . . . . . . . . . . 90 [7.2 List of ECU specific use cases](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . 92

[ECU"](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95

[SW Entity"](#page-96-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97

[executable entity"](#page-98-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [7.6 Characteristic Information of ECU UC "Verification of timing"](#page-99-5) . . . . . . . 101 [7.7 Characteristic Information of ECU UC "Debug Timing"](#page-102-2) . . . . . . . . . . 103 [7.8 Characteristic Information of ECU UC "Optimize Timing of an ECU"](#page-104-2) . . 106 [7.9 Characteristic Information of ECU UC "Optimize Scheduling"](#page-106-4) . . . . . . 107 [7.10 Characteristic Information of ECU UC "Optimize Code"](#page-107-2) . . . . . . . . . . 109 [7.11 Characteristic Information of ECU UC "Integrate a new function"](#page-109-1) . . . . 110 [8.1 Resource Overview](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [8.2 Allowed Schedulable](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [8.3 Method of Derivation](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [8.4 Different Types of Timing Methods and the resulting Statistical Qualifiers](#page-120-2) 121 [8.5 ConstraintType](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.6 Definition length parameter for a CAN](#page-122-4) . . . . . . . . . . . . . . . . . . . 123 [8.7 Definition general parameter for a CAN](#page-122-3) . . . . . . . . . . . . . . . . . . 124 [8.8 Relation between the general and the CAN specific parameters](#page-123-1) . . . . . 124 [8.9 Definitions of the frame activation](#page-123-2) . . . . . . . . . . . . . . . . . . . . . . 124 [8.10 Overview about Relation between UCs and Tasks](#page-124-1) . . . . . . . . . . . . 125

[7.3 Characteristic Information of ECU UC "Create Timing Model of the entire](#page-94-2)

[7.4 Characteristic Information of ECU UC "Collect Timing Information of a](#page-96-4)

[7.5 Characteristic Information of ECU UC "Derive timing properties of an](#page-98-4)

[8.11 Overview about Relation between UCs, used Properties and applied](#page-125-4)

[8.16 Different kinds of Bus Load of a CAN Segment depending on the frame](#page-128-2)

184 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

[Methods](#page-125-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [8.12 Overview about the here described Timing Properties](#page-125-3) . . . . . . . . . . 127 [8.13 Scope, Application and Relation](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . 127 [8.14 Interface](#page-126-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [8.15 Scope, Application, and Relation](#page-128-1) . . . . . . . . . . . . . . . . . . . . . . 129

[activation](#page-128-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [8.17 Scope, Application, and Relation](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . 130 [8.18 Interface](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [8.19 Scope, Application, and Relation](#page-131-1) . . . . . . . . . . . . . . . . . . . . . . 132 [8.20 Relation between the general latency and the response time](#page-131-2) . . . . . . 132 [8.21 Interface](#page-132-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [8.22 Scope, Application and Relation](#page-132-2) . . . . . . . . . . . . . . . . . . . . . . 134 [8.23 Interface](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [8.24 Scope, Application and Relation](#page-134-1) . . . . . . . . . . . . . . . . . . . . . . 135 [8.25 Interface](#page-134-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [8.26 Scope, Application, and Relation](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . 136 [8.27 Relation between the general latency and the transmission time](#page-135-2) . . . . . 136 [8.28 Interface](#page-136-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [8.29 Scope, Application, and Relation](#page-136-3) . . . . . . . . . . . . . . . . . . . . . . 137 [8.30 Interface](#page-136-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137

Analysis and Design within the AUTOSAR

[8.31 Scope, Application, and Relation](#page-136-5) . . . . . . . . . . . . . . . . . . . . . . 138 [8.32 Interface](#page-137-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [8.33 Relation](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [8.34 Relation](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [8.35 Relation](#page-141-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [8.36 Overview of regarded Methods](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . . 144 [8.37 Scope and Application](#page-143-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [8.38 Classification](#page-143-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [8.39 Relation](#page-143-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [8.40 Interface](#page-144-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [8.41 Scope and Application](#page-144-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [8.42 Classification](#page-145-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [8.43 Relation](#page-145-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [8.44 Interface](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [8.45 Scope and Application](#page-148-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 149 [8.46 Classification](#page-148-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 149 [8.47 Relation](#page-148-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 149 [8.48 Interface](#page-149-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [8.49 Scope and Application](#page-149-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [8.50 Classification](#page-150-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [8.51 Relation](#page-150-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [8.52 Interface](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [9.1 Task "Collect Timing Requirements"](#page-154-2) . . . . . . . . . . . . . . . . . . . . 155 [9.2 Task "Create Implementation"](#page-154-3) . . . . . . . . . . . . . . . . . . . . . . . . 155 [9.3 Task "Create Timing Model"](#page-154-4) . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.4 Task "Decompose"](#page-155-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.5 Task "Define Timing"](#page-155-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.6 Task "Derive Timing Properties"](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . 156 [9.7 Task "Map"](#page-155-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.8 Task "Perform Model-Based Timing Analysis"](#page-156-2) . . . . . . . . . . . . . . . 157 [9.9 Task "Perform Implementation-Based Timing Analysis"](#page-156-1) . . . . . . . . . . 157 [9.10 Task "Verify Timing"](#page-156-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [9.11 Timing-related Work Products](#page-157-1) . . . . . . . . . . . . . . . . . . . . . . . . 160 [B.1 Mapping of VariableDataPrototypeReceived](#page-170-3) . . . . . . . . . . . . . . . . 172 [B.2 Mapping of VariableDataPrototypeSent](#page-171-0) . . . . . . . . . . . . . . . . . . 172 [B.3 Mapping of OperationCalled](#page-171-1) . . . . . . . . . . . . . . . . . . . . . . . . . 172 [B.4 Mapping of OperationCallResponseReceived](#page-171-2) . . . . . . . . . . . . . . . 173 [B.5 Mapping of OperationCallReceived](#page-172-0) . . . . . . . . . . . . . . . . . . . . . 173 [B.6 Mapping of OperationCallResponseSent](#page-172-1) . . . . . . . . . . . . . . . . . . 173 [B.7 Mapping of ModeDeclarationSwitchInitiated](#page-172-2) . . . . . . . . . . . . . . . . 173 [B.8 Mapping of ModeDeclarationSwitchCompleted](#page-172-3) . . . . . . . . . . . . . . 174 [B.9 Mapping of TriggerActivated](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . . . 174 [B.10 Mapping of TriggerReleased](#page-173-1) . . . . . . . . . . . . . . . . . . . . . . . . . 174 [B.11 Mapping of RunnableEntityActivated](#page-173-2) . . . . . . . . . . . . . . . . . . . . 174 [B.12 Mapping of RunnableEntityStarted](#page-173-3) . . . . . . . . . . . . . . . . . . . . . 174 [B.13 Mapping of RunnableEntityTerminated](#page-174-0) . . . . . . . . . . . . . . . . . . . 175

185 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Analysis and Design within the AUTOSAR

[B.14 Mapping of RunnableEntityVariableAccess](#page-174-1) . . . . . . . . . . . . . . . . 175 [B.15 Mapping of BswModuleEntityActivated](#page-174-2) . . . . . . . . . . . . . . . . . . . 175 [B.16 Mapping of BswModuleEntityStarted](#page-174-3) . . . . . . . . . . . . . . . . . . . . 176 [B.17 Mapping of BswModuleEntityTerminated](#page-175-0) . . . . . . . . . . . . . . . . . . 176 [B.18 Mapping of BswMEntryCalled](#page-175-1) . . . . . . . . . . . . . . . . . . . . . . . . 176 [B.19 Mapping of BswMEntryCallReturned](#page-176-0) . . . . . . . . . . . . . . . . . . . . 177 [B.20 Mapping of ModeDeclarationRequested](#page-176-1) . . . . . . . . . . . . . . . . . . 177 [B.21 Mapping of ModeDeclarationSwitchInitiated](#page-176-2) . . . . . . . . . . . . . . . . 177 [B.22 Mapping of ModeDeclarationSwitchCompleted](#page-176-3) . . . . . . . . . . . . . . 177 [B.23 Mapping of ISignalSentToCOM](#page-176-4) . . . . . . . . . . . . . . . . . . . . . . . 177 [B.24 Mapping of ISignalAvailableForRTE](#page-176-5) . . . . . . . . . . . . . . . . . . . . 177 [B.25 Mapping of adaptiveEventReceived](#page-177-1) . . . . . . . . . . . . . . . . . . . . 178 [B.26 Mapping of adaptiveEventSent](#page-177-2) . . . . . . . . . . . . . . . . . . . . . . . 178 [B.27 Mapping of adaptiveMethodCalled](#page-177-3) . . . . . . . . . . . . . . . . . . . . . 178 [B.28 Mapping of adaptiveMethodCallReceived](#page-177-4) . . . . . . . . . . . . . . . . . 178 [B.29 Mapping of adaptiveMethodResponseReceived](#page-178-0) . . . . . . . . . . . . . . 179 [B.30 Mapping of adaptiveMethodResponseSent](#page-178-1) . . . . . . . . . . . . . . . . 179

186 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Analysis and Design within the AUTOSAR

**Index**

Accuracy, [19](#page-18-2) Analysis

> Bus load, [79,](#page-78-1) [86](#page-85-0) Compositional, [139](#page-138-1) Functional, [41](#page-40-0)

Routing time, [80,](#page-79-2) [86](#page-85-0) Scheduling, [139](#page-138-1) Static Code, [139](#page-138-1)

ECU, [94](#page-93-1)

Function Design, [41](#page-40-0) Functional Analysis, [41](#page-40-0)

Hot-spots, [88,](#page-87-1) [106,](#page-105-1) [111](#page-110-0)

Information Packages, [19](#page-18-2)

New communication, [78](#page-77-2)

ECU-level, [90](#page-89-3) Network-level, [75](#page-74-2)

Software, [90](#page-89-3) Interrupt Load, [19](#page-18-2)

Latency Property, [126](#page-125-5)

Load balancing, [105](#page-104-3)

Measurement, [143](#page-142-2) Measurements Runtime, [98](#page-97-1)

Timing, [95](#page-94-3)

BSW, [94](#page-93-1)

Object file, [94](#page-93-1) Optimization

Network Simulation, [140](#page-139-0)

Frame, [19](#page-18-2)

Gateway, [81](#page-80-3)

Inconsistencies Data, [102](#page-101-2)

Integration

LIN, [19](#page-18-2) Load, [19](#page-18-2)

Logging, [20](#page-19-0)

MARTE, [37](#page-36-1)

Model

Modules

NW, [19](#page-18-2)

187

I/O, [19](#page-18-2) ID, [19](#page-18-2)

Trade-off, [88,](#page-87-1) [106,](#page-105-1) [111](#page-110-0)

Arbitration delay, [80,](#page-79-2) [86](#page-85-0)

Architecture, [29](#page-28-2)

AUTOSAR, [18](#page-17-2)

BSW Modules, [94](#page-93-1)

Bus load analysis, [79,](#page-78-1) [86](#page-85-0)

Capacitive Property, [126](#page-125-5)

Communication matrix, [75](#page-74-2) Compositional Analysis, [139](#page-138-1)

Inconsistencies, [102](#page-101-2)

Configuration, [94](#page-93-1)

Event-triggered Frame, [19](#page-18-2) Execution Time, [19,](#page-18-2) [30](#page-29-1)

Execution, [91](#page-90-2)

ASA, [18](#page-17-2)

BSW, [18](#page-17-2)

CAN, [18](#page-17-2)

COM, [18](#page-17-2)

CPU, [18](#page-17-2)

E2E, [19](#page-18-2)

ECU, [19](#page-18-2)

Extract

DES, [18,](#page-17-2) [141](#page-140-1)

EAST-ADL, [37](#page-36-1)

Extract, [94](#page-93-1) ECU-level, [90](#page-89-3)

Data

Code

SW-C, [41,](#page-40-0) [97](#page-96-5) System, [41](#page-40-0) Task, [20](#page-19-0)

Validation, [100](#page-99-6)

Transmission Time, [30](#page-29-1)

Network, [76](#page-75-2)

V-model, [35](#page-34-2) Validation, [100](#page-99-6) VFB, [19,](#page-18-2) [94](#page-93-1)

WCET, [19,](#page-18-2) [98](#page-97-1) WCRT, [19](#page-18-2)

188 of 188 Document ID 645: AUTOSAR\_TR\_TimingAnalysis

Work Product, [21](#page-20-2) Worst case, [21](#page-20-2)

Trade-off Analysis, [88,](#page-87-1) [106,](#page-105-1) [111](#page-110-0)

End-to-End Timing, [61](#page-60-4)

Worst-Case Execution Time, [31](#page-30-2) Worst-Case Response Time, [31](#page-30-2) Worst-Case Transmission Time, [31](#page-30-2)

VFB, [41](#page-40-0) Tool chain, [97](#page-96-5) Tracing, [21,](#page-20-2) [143](#page-142-2)

UC, [19](#page-18-2) UML, [19](#page-18-2) Use-case, [21](#page-20-2) Use-cases, [21](#page-20-2) ECU, [92](#page-91-2)

Code, [108](#page-107-3)

PDU, [19](#page-18-2) Period, [20](#page-19-0) PIL, [19,](#page-18-2) [98](#page-97-1)

RE, [19](#page-18-2)

Role, [22](#page-21-5)

RTE, [19](#page-18-2) Runtime

Software

SPEM, [19](#page-18-2) Sporadic

Stuff bit, [20](#page-19-0) SW-C, [19,](#page-18-2) [97](#page-96-5) SysML, [37](#page-36-1)

TD, [19](#page-18-2)

Timing

TIMEX, [19,](#page-18-2) [36](#page-35-1)

ECU, [41](#page-40-0) Method, [20](#page-19-0)

Model, [20,](#page-19-0) [94,](#page-93-1) [95](#page-94-3) Optimization, [105](#page-104-3)

Property, [20](#page-19-0)

Scheduling, [107](#page-106-5) Timing, [105](#page-104-3)

Real-time Architecture, [29](#page-28-2) Response Time, [20,](#page-19-0) [31](#page-30-2)

Routing time analysis, [80,](#page-79-2) [86](#page-85-0)

Measurements, [98](#page-97-1)

Schedulable, [120](#page-119-2) Schedulable Entity, [20](#page-19-0)

Scheduling, [107](#page-106-5) Analysis, [139](#page-138-1) Simulation, [140](#page-139-0)

Integration, [90](#page-89-3)

System crashes, [102](#page-101-2) System Parameter, [20](#page-19-0)

> Behavior, [94](#page-93-1) BswModule, [41](#page-40-0) Constraint, [20](#page-19-0) Debugging, [102](#page-101-2)

System crashes, [102](#page-101-2) Static Code Analysis, [139](#page-138-1) Statistical Qualifier, [121](#page-120-3)

Processor-In-The-Loop Simulation, [98](#page-97-1)

Analysis and Design within the AUTOSAR