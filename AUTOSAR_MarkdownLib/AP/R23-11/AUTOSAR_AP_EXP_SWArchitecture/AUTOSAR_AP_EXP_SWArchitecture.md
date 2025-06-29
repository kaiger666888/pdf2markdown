• Extended the Use Case View and Runtime View with use cases and scenarios for the Functional Clusters Time Synchronization and Platform

• Removed Functional Cluster Identity and

Update and Configuration Management

• Added an initial version of the Use Case View that shows the main use cases for the Functional Clusters of the AUTOSAR

• Reworked the Runtime View to show a proposed internal realization of the use cases in the Use Case View by means of

• Added functional cluster Firewall

• Added Functional Clusters Vehicle

Health Management.

Access Management.

and Raw Data Stream.

Adaptive Platform.

interaction diagrams.

**Document Title** Explanation of Adaptive Platform

**Document Change History**

5

1 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 982

Software Architecture

Architecture

• Applied a more fine-grained description schema for functional clusters and interfaces in the Building Block View.

• Removed functional cluster RESTful

• Added functional cluster Adaptive Intrusion Detection System Manager

• Added section for clarification of diagnostic deployment options

Communication

• Initial release

4

2 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

Architecture

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Architecture

[1 Introduction](#page-6-0) 7

[2 Definition of Terms and Acronyms](#page-8-0) 9

[3 Related Documentation](#page-9-0) 10

[4 Overview and Goals](#page-10-0) 11

[5 Architecture Constraints](#page-13-0) 14

[6 Quality Requirements](#page-15-0) 16

[7 System Scope and Context](#page-20-0) 21

[8 Solution Strategy](#page-24-0) 25

4 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[8.1 Architectural Approach](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2 Decomposition Strategy](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[7.1 Adaptive Application](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2 Dependencies](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Crypto Provider](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.2 Operating System](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.3 Watchdog](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3 External Systems](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.1 Diagnostic Tester](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.2 Backend](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.3 AdHoc Endpoint](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.4 AUTOSAR Adaptive Platform](#page-22-3) . . . . . . . . . . . . . . . . . . 23 [7.3.5 AUTOSAR Classic Platform](#page-22-4) . . . . . . . . . . . . . . . . . . . 23 [7.3.6 Third-party Platform](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.7 Data Repository](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . 24

[5.1 Internal Interfaces](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Distributed Work](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[6.1 Quality Attributes](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [6.1.1 AUTOSAR Adaptive Platform Standard](#page-15-2) . . . . . . . . . . . . 16 [6.1.2 AUTOSAR Adaptive Platform Stack](#page-17-0) . . . . . . . . . . . . . . 18 [6.1.3 AUTOSAR Adaptive Application](#page-18-0) . . . . . . . . . . . . . . . . 19 [6.2 Quality Scenarios](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[4.1 Requirements Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Quality Goals](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3 Stakeholders](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[2.1 Acronyms and Abbreviations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Definition of Terms](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[1.1 Objectives](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Scope](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3 Document Structure](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

Architecture

[8.3 UML Profile](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.4 Technology](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.4.1 Implementation Language](#page-26-1) . . . . . . . . . . . . . . . . . . . 27 [8.4.2 Parallel Processing](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . 28 [8.5 Design Principles](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.5.1 Leveraging existing standards](#page-27-2) . . . . . . . . . . . . . . . . . 28 [8.5.2 SOLID principles](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.5.3 Acyclic Dependencies Principle](#page-28-0) . . . . . . . . . . . . . . . . 29 [8.5.4 Platform Extensions](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.6 Deployment](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.7 Verification and Validation](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . 38

[9 Building Block View](#page-38-0) 39

[10 Use-Case View](#page-144-0) 145

5 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[10.1 Runtime](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [10.1.1 Execution Management](#page-145-1) . . . . . . . . . . . . . . . . . . . . . 146 [10.1.2 State Management](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . 148 [10.2 Communication](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [10.2.1 Time Synchronization](#page-149-1) . . . . . . . . . . . . . . . . . . . . . . 150

[9.1 Overview](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [9.1.1 Description pattern](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . 39 [9.2 Runtime](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [9.2.1 Execution Management](#page-39-1) . . . . . . . . . . . . . . . . . . . . . 40 [9.2.2 State Management](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44 [9.2.3 Log and Trace](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [9.2.4 Core](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [9.2.5 Operating System Interface](#page-54-0) . . . . . . . . . . . . . . . . . . . 55 [9.3 Communication](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [9.3.1 Communication Management](#page-56-1) . . . . . . . . . . . . . . . . . . 57 [9.3.2 Raw Data Stream](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . 60 [9.3.3 Network Management](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . 63 [9.3.4 Time Synchronization](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . 65 [9.4 Storage](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.4.1 Persistency](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [9.5 Security](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [9.5.1 Cryptography](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [9.5.2 Intrusion Detection System Manager](#page-102-0) . . . . . . . . . . . . . . 103 [9.5.3 Firewall](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [9.6 Safety](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [9.6.1 Platform Health Management](#page-108-0) . . . . . . . . . . . . . . . . . . 109 [9.7 Configuration](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [9.7.1 Update and Configuration Management](#page-112-1) . . . . . . . . . . . . 113 [9.7.2 Vehicle Update and Configuration Management](#page-118-0) . . . . . . . 119 [9.7.3 Registry](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [9.8 Diagnostics](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [9.8.1 Diagnostic Management](#page-125-1) . . . . . . . . . . . . . . . . . . . . 126

Architecture

[10.3 Storage](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [10.3.1 Persistency](#page-151-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [10.4 Security](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [10.4.1 Firewall](#page-157-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [10.5 Safety](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 160 [10.5.1 Platform Health Management](#page-159-1) . . . . . . . . . . . . . . . . . . 160

[11 Runtime View](#page-162-0) 163

[12 Deployment View](#page-180-0) 181

[13 Cross-cutting Concepts](#page-183-0) 184

[14 Risks and Technical Debt](#page-195-0) 196

6 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[14.1 Risks](#page-195-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 196 [14.1.1 Risk Assessment](#page-195-2) . . . . . . . . . . . . . . . . . . . . . . . . 196 [14.1.2 Risk List](#page-196-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 197 [14.2 Technical Debt](#page-196-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 197

[12.1 Vehicle Software Deployment](#page-180-1) . . . . . . . . . . . . . . . . . . . . . . . 181 [12.2 Deployment of Software Packages on a Machine](#page-181-0) . . . . . . . . . . . . 182

[13.1 Overview of Platform Entities](#page-183-1) . . . . . . . . . . . . . . . . . . . . . . . 184 [13.2 Function Group](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 185 [13.3 Function Group State](#page-184-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 185 [13.4 Software Cluster](#page-184-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 185 [13.5 Machine](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 188 [13.6 Manifest](#page-187-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 188 [13.7 Application Design](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 189 [13.8 Execution Manifest](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 190 [13.9 Service Instance Manifest](#page-189-1) . . . . . . . . . . . . . . . . . . . . . . . . . 190 [13.10 Machine Manifest](#page-190-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 191 [13.11 Diagnostics deployment](#page-190-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 191 [13.12 Error Handling](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 193 [13.13 Trusted Platform](#page-192-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 193 [13.14 Safe Communication](#page-193-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 194 [13.15 Secure Communication](#page-194-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 195

[11.1 Runtime](#page-162-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [11.1.1 Execution Management](#page-162-2) . . . . . . . . . . . . . . . . . . . . . 163 [11.1.2 State Management](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . . 168 [11.2 Communication](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 170 [11.2.1 Time Synchronization](#page-169-1) . . . . . . . . . . . . . . . . . . . . . . 170 [11.3 Storage](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [11.3.1 Persistency](#page-171-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [11.4 Security](#page-175-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 [11.4.1 Firewall](#page-175-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 [11.5 Safety](#page-176-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 177 [11.5.1 Platform Health Management](#page-176-1) . . . . . . . . . . . . . . . . . . 177

Architecture

This explanatory document provides detailed technical description of the software architecture of the AUTOSAR Adaptive Platform standard with the main focus on the

This document is an architecture description of the AUTOSAR Adaptive Platform in

• Identify the **stakeholders** of the AUTOSAR Adaptive Platform and their **con-**

• Identify the **system scope** and provide **overview information** of the AUTOSAR

• Provide definitions for all used **architecture viewpoints** and a **mapping of all**

• Provide an **architecture view** and its **architecture models** for each architecture

• Provide **correspondence rules** and **correspondences** among the contents of

• Provide an **architecture rationale** (explanation, justification, reasoning for decisions made) on a high level. A more in-depth documentation of decisions is

• Provide a **record of known inconsistencies and gaps** among the architecture

There is some potential for ambiguity about the term "architecture". Association with this term is quite different e.g., for a mass production project in contrast with Adaptive Platform standardization. For system development of an automotive embedded computer the software architecture usually defines the details of the structural and the behavioral architecture views down to module level. In contrast the architecture of AU-TOSAR Adaptive Platform lacks such details deliberately to provide more degrees of

Beyond the specification of APIs the term "architecture" for Adaptive Platform refers to

This document describes the original architectural design of the AUTOSAR Adaptive Platform including details how the building blocks should interact with each other. It is an example how an implementation of the standard should work internally. However, a stack vendor is free to choose another design as long as it complies with the binding

7 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

guidelines how to apply the standard to concrete development projects.

accordance to [\[1,](#page-197-0) ISO/IEC 42010] and has the following main objectives:

**stakeholder concerns to those viewpoints**.

viewpoint used in this architecture description.

provided in [\[2,](#page-197-1) EXP\_SWArchitecturalDecisions].

freedom for stack vendors in their solution design.

AUTOSAR Adaptive Platform standard.

<span id="page-6-0"></span>**1 Introduction**

architecture model.

<span id="page-6-1"></span>**1.1 Objectives**

**cerns**.

Adaptive Platform.

description.

this architecture description.

Architecture

This explanatory document applies to the AUTOSAR Adaptive Platform. It is recommended to get an overview of the AUTOSAR Adaptive Platform for all members of the

This document is organized as follows. Section [4](#page-10-0) provides an overview of the main requirements for the AUTOSAR Adaptive Platform, the top quality goals of its architecture, and a list of stakeholders that are affected by it. Section [5](#page-13-0) lists requirements that constrain design and implementation decisions or decisions about the development

Section [6](#page-15-0) is the base for discovering trade-offs and sensitivity points in the architecture of the AUTOSAR Adaptive Platform by introducing a quality attribute tree followed by the most important quality scenarios. The system context in which the AUTOSAR Adaptive Platform is intended to be used is outlined in section [7.](#page-20-0) Section [8](#page-24-0) summarizes the fundamental decisions and solution strategies, that shape the architecture of the AUTOSAR Adaptive Platform such as technology decisions or architectural patterns to

Sections [9](#page-38-0) to [12](#page-180-0) explain the software architecture from different view points. First, section [9](#page-38-0) explains the decomposition of the AUTOSAR Adaptive Platform into Functional Clusters and their interdependencies. Then, section [11](#page-162-0) demonstrates how the main use cases are realized using the Functional Clusters in the AUTOSAR Adaptive Platform. Section [12](#page-180-0) shows different scenarios how applications based on the AUTOSAR

Section [13](#page-183-0) provides an overview of concepts and patterns used by the AUTOSAR Adaptive Platform. Section [14](#page-195-0) lists and rates risks associated with the architecture of

8 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

working groups, stack vendors, and application developers.

<span id="page-7-0"></span>**1.2 Scope**

process.

be used.

<span id="page-7-1"></span>**1.3 Document Structure**

Adaptive Platform may be deployed.

the AUTOSAR Adaptive Platform and technical debt.

Architecture

<span id="page-8-0"></span>**2 Definition of Terms and Acronyms**

DoIP Diagnostics over Internet Protocol POSIX Portable Operating System Interface

TLS Transport Layer Security UML Unified Modeling Language

SecOC AUTOSAR Secure Onboard Communication

This section lists terms that are specific to this document. A list of general terms for

Functional Cluster A logical group of functionality within the AUTOSAR Adaptive

Function Group A set of modeled Processes. See Section [13.2](#page-184-0) for details. Thread The smallest sequence of instructions the can be managed in-

Watchdog An external component that supervises execution of the AU-

9 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

as memory.

the AUTOSAR Adaptive Platform standard.

Platform. Functional Clusters are the second level of abstraction in the building block view (cf. Chapter [9\)](#page-38-0). They are also subject of the individual specification documents that make up

dependently by a scheduler. Multiple Threads can be executed concurrently within one Process sharing resources such

TOSAR Adaptive Platform. See Section [7.2.3](#page-21-1) for details.

<span id="page-8-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

AUTOSAR is provided in the [\[3,](#page-197-2) glossary].

**Term Description**

<span id="page-8-2"></span>**2.2 Definition of Terms**

Architecture

<span id="page-9-0"></span>**3 Related Documentation**

documented in [\[2,](#page-197-1) EXP\_SWArchitecturalDecisions].

This document provides a high-level overview of the AUTOSAR Adaptive Platform architecture. It is closely related to general requirements for AUTOSAR Adaptive Platform specified in [\[4,](#page-197-3) RS\_Main] and [\[5,](#page-197-4) RS\_General], and the architectural decisions

The individual building blocks of the architecture (Functional Clusters) are specified in separate documents. Each Functional Cluster defines one or more requirements specification(s) (RS document), one or more software specification(s) (SWS document) and one or more explanatory document(s) (EXP document). Please refer to these documents for any details on the AUTOSAR Adaptive Platform standard.

10 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

In conventional automotive systems ECUs are used to replace or augment electromechanical systems. Those resource constrained, deeply-embedded ECUs typically perform basic control functions by creating electrical output signals (e.g. for actors) based on input signals (e.g. from sensors) and information from other ECUs connected to the vehicle network. Much of the control software is specifically designed and implemented for the target vehicle and does not change significantly during vehicle lifetime. The AUTOSAR Classic Platform standard addresses the needs of these

Recent and future vehicle functions, such as highly automated driving, will introduce complex and computing resource demanding software that shall fulfill strict safety, integrity and security requirements. Such software performs for example, environment perception and behavior planning, and interacts with external backend and infrastructure systems. The software in the vehicle regularly needs to be updated during the life-cycle of the vehicle, due to evolving external systems, improved or added functionality, or security problems. The AUTOSAR Classic Platform standard cannot fulfill the needs of such systems. Therefore, AUTOSAR specifies a second software platform, the AUTOSAR Adaptive Platform. It provides high-performance computing and communication mechanisms as well as a flexible software configuration, for example, to support software update over-the-air. Features that are specifically defined for the AU-TOSAR Classic Platform, such as access to electrical signals and automotive specific bus systems, can be integrated into the AUTOSAR Adaptive Platform but is not in the

This section provides an overview of the basic requirements for the AUTOSAR Adaptive Platform that impact its architecture. The corresponding requirement identifiers are provided in square brackets. Please refer to [\[4,](#page-197-3) RS\_Main] and [\[5,](#page-197-4) RS\_General] for any

The AUTOSAR Adaptive Platform aims to support resource-intensive (memory, cpu) applications on state-of-the-art hardware. Therefore, the AUTOSAR Adaptive Platform shall support high performance computing platforms [RS\_Main\_00002] as well as virtualized environments [RS\_Main\_00511]. The AUTOSAR Adaptive Platform shall be able to run multiple applications in parallel [RS\_Main\_00049], each with concurrent

11 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

details, rationale or intended use-cases of these requirements.

<span id="page-10-0"></span>**4 Overview and Goals**

deeply-embedded systems.

focus of standardization.

<span id="page-10-1"></span>**4.1 Requirements Overview**

**Support of state-of-the-art Technology**

application internal control flows [RS\_Main\_00050].

Architecture

**Software Update and Configuration**

tion software at runtime [RS\_Main\_00503].

and secure onboard communication [RS\_Main\_00510].

[RS\_Main\_00160].

accordingly [RS\_Main\_00350].

**Reuse and Interoperability**

**Communication**

**Security**

**Safety**

The AUTOSAR Adaptive Platform shall support a flexible (configuration) data and software update. Hereby, AUTOSAR Adaptive Platform shall support up- and download of such update packages [RS\_Main\_00650] and change of communication and applica-

AUTOSAR shall provide a unified way to describe software systems deployed to Adaptive and / or Classic platforms [RS\_Main\_00161]. That kind of description shall also support the deployment and reallocation of AUTOSAR Application Software [RS\_Main\_00150], and shall provide means to describe interfaces of the entire system

The AUTOSAR Adaptive Platform shall support the development of secure systems [RS\_Main\_00514] with secure access to ECU data and services [RS\_Main\_00170],

The AUTOSAR Adaptive Platform shall support the development of safety related systems [RS\_Main\_00010] that are reliable [RS\_Main\_00011] and highly available [RS\_Main\_00012]. The AUTOSAR Adaptive Platform specifications shall be analyzable and support methods to demonstrate the achievement of safety related properties

The AUTOSAR Adaptive Platform shall support standardized interoperability with non-AUTOSAR software [RS\_Main\_00190] as well as (source code) portability for AUTOSAR Adaptive Applications across different implementations of the platform [RS\_AP\_00111]. Hereby, the AUTOSAR Adaptive Platform shall provide means to describe a component model for application software [RS\_Main\_00080], and support

The AUTOSAR Adaptive Platform shall support standardized automotive communication protocols [RS\_Main\_00280] for intra ECU communication [RS\_Main\_01001] with

12 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

bindings for different programming languages [RS\_Main\_00513].

different network topologies [RS\_Main\_00230].

Architecture

The AUTOSAR Adaptive Platform shall provide diagnostics means during runtime for

This section will list the top quality goals for the architecture whose fulfillment is of highest importance to the major stakeholders in a future version of this document.

This section lists the stakeholders of the AUTOSAR Adaptive Platform architecture and

Project Leader Overview of technical risks and technical debt in the AUTOSAR

Working Group Architecture Concise yet thorough documentation of the goals and driving

Working Group Consolidated overview of the AUTOSAR Adaptive Platform ar-

Cluster and interface design. Stack Developer Consolidated overview of the original architectural design of the

AUTOSAR Adaptive Platform. Application Developer Overview of the building blocks of the AUTOSAR Adaptive Plat-

Integrator Overview and explanation of the original architectural design of

**Table 4.1: Stakeholder table with roles and expectations**

13 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

of the AUTOSAR Adaptive Platform.

forces of the AUTOSAR Adaptive Platform. Documentation of the original architectural design of the AUTOSAR Adaptive Platform standard. Documentation of identified technical risks and

chitecture. Realization of use-cases that span multiple Functional Clusters. Usage of interfaces within the AUTOSAR Adaptive Platform. Guidelines and patterns for Functional

AUTOSAR Adaptive Platform. Realization of use-cases that span multiple Functional Clusters. Usage of interfaces within the

form and their purpose and provided functionality. Explanation of

the AUTOSAR Adaptive Platform. Overview of extension points

the concepts used in the AUTOSAR Adaptive Platform.

technical debt in the AUTOSAR Adaptive Platform.

Adaptive Platform.

Please refer to the currently un-prioritized list of Quality Attributes in Section [6.1.](#page-15-1)

production and services purposes [RS\_Main\_00260].

**Diagnostics**

<span id="page-12-0"></span>**4.2 Quality Goals**

<span id="page-12-1"></span>**4.3 Stakeholders**

their main expectations.

**Role Expectation**

Architecture

<span id="page-13-0"></span>**5 Architecture Constraints**

fine the desired level of strictness.

<span id="page-13-1"></span>**5.1 Internal Interfaces**

AUTOSAR Adaptive Platform stack vendors.

make use of such internal interfaces.

Platform stack is implemented.

below.

AUTOSAR is a worldwide development partnership of vehicle manufacturers, suppliers, service providers and companies from the automotive electronics, semiconductor and software industry. AUTOSAR standardizes the AUTOSAR Adaptive Platform automotive middleware. The AUTOSAR Adaptive Platform is not a concrete implementation. The AUTOSAR Adaptive Platform standard leaves a certain degree of freedom to implementers of the standard, as most standards do. On the one hand, more freedom enables competition among the different implementations and a broader choice of properties for users of the AUTOSAR Adaptive Platform. On the other hand, a more strict standardization makes the different implementations compatible and exchangeable (within the standardized scope). Naturally, those attributes are in conflict. It is usually a choice of the standardization organization to evaluate the attributes and de-

The AUTOSAR Classic Platform is rather strict in that sense by specifying a detailed layered software architecture imposing many constraints on its implementations. The AUTOSAR Adaptive Platform launched with a less strict approach. That less strict approach puts constraints on the AUTOSAR Adaptive Platform architecture as outlined

An important architectural constraint is that only interfaces that are intended to be used by applications or interfaces that are used to extend the functionality of the AUTOSAR Adaptive Platform shall be standardized. Internal interfaces between the building blocks of the AUTOSAR Adaptive Platform shall not be standardized. This approach leaves a lot of freedom to design and optimize the internals of an AUTOSAR Adaptive Platform stack. However, it also imposes constraints on how the AUTOSAR Adaptive Platform architecture can be defined and described in this document. Also, this means that it might not be possible to use different functional clusters from different

First, the existence of internal interfaces and their usage by other building blocks is in most cases a recommendation and reflects the original design approach of the authors of the standard. The same applies to any interactions described in this document that

Second, some quality attributes may be hard to ensure in general by the architecture of the standard. Additional measures like security or safety considerations lack well-defined inputs such as data flows or specifications of interdependencies. Consequently, a more thorough design phase is required when an AUTOSAR Adaptive

14 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

Standardization of the AUTOSAR Adaptive Platform is a worldwide distributed effort. The individual building blocks are specified by dedicated working groups in separate documents to be able to scale in that distributed setup. This impacts the way the

First, this document shows interfaces on an architectural level only. This document does not specify details of interfaces such as individual operations. This keeps redundancies and thus dependencies between this document and the documents actually specifying the individual building blocks manageable. Another consequence is that the interactions shown in this document are not based on actual operations specified in the

Second, this document aims to provide guidance for the working groups in specifying the individual building blocks by defining patterns and concepts to solve common problems. This guidance should help to build a uniform and consistent standard from

15 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR Adaptive Platform architecture is described in this document.

interfaces but rather on an architectural level as well.

<span id="page-14-0"></span>**5.2 Distributed Work**

ground up.

Architecture

<span id="page-15-0"></span>**6 Quality Requirements**

stimulus in a certain situation.

<span id="page-15-1"></span>**6.1 Quality Attributes**

their impact on the architecture more comprehensible:

of the AUTOSAR Adaptive Platform.

ture of the AUTOSAR Adaptive Platform.

of those trees are the individual quality attributes.

<span id="page-15-2"></span>**6.1.1 AUTOSAR Adaptive Platform Standard**

to the PO; see also usability below).

change requests (CRs), or concepts.

• Functional suitability

Quality requirements define the expectations of AUTOSAR Adaptive Platform stakeholders for the quality and the attributes of the AUTOSAR Adaptive Platform standard that indicate whether the quality factors are satisfied or not. Section [6.1](#page-15-1) starts by listing the quality attributes that, in the end, are used to assess whether the AUTOSAR Adaptive Platform and its software architecture satisfies the expected quality factors or not. Section [6.2](#page-19-0) then provides quality scenarios that operationalize quality attributes and turn them into measurable quantities by describing the reaction of the system to a

The AUTOSAR Adaptive Platform has many stakeholders with different concerns. Thus, this document uses the following three quality attribute categories that correspond to the three main stakeholder groups in order to make the requirements and

• **AUTOSAR Adaptive Platform Standard:** Quality requirements for the AU-TOSAR standard itself. These requirements may directly affect the architecture

• **AUTOSAR Adaptive Platform Stack:** Quality requirements for an implementation of the AUTOSAR standard as an AUTOSAR stack. These requirements may

• **AUTOSAR Adaptive Application:** Quality requirements for an application based on an AUTOSAR stack. These requirements may transitively affect the architec-

The quality attributes are organized according to the Architecture Tradeoff Analysis Method (ATAM) [\[6\]](#page-197-5) as a tree, one for each of the quality attribute categories. The leafs

**–** The software architecture shall reflect the project objectives (POs) and be the consistent source for all specifications (here: completeness with respect

**–** The standard shall not contain elements that are not traceable to POs,

16 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

indirectly affect the architecture of the AUTOSAR Adaptive Platform.

Architecture

**–** The standard shall contain at least one element derived from each PO, CR,

**–** The specification shall allow for a run-time efficient implementation. Runtime efficiency refers to all resource consumption, CPU, RAM, ROM.

**–** The standard shall retain older versions of its elements in the face of change.

**–** The standard shall be interoperable with pre-existing standards, especially the AUTOSAR Classic Platform. Pre-existing standards means network pro-

**–** The standard shall adopt new versions of pre-existing standards only after

**–** The use of the standard shall be as easy as possible for suppliers and application developers. Easy means: not much material and resources required.

**–** The holistic approach shall not be broken (avoid different approaches in one

**–** The standard shall contain documentation of the use cases for its elements.

**–** The standard shall document its decisions, consequences, and implemen-

**–** The standard shall stick to pre-existing standards, as far as no functional

**–** AUTOSAR standards shall not change disruptive but rather evolve evolution-

**–** The software architecture shall reflect the PO and be the consistent source for all specifications (here: consistency; see also functional suitability

**–** The standard shall classify its elements with respect to safety relevance (that is, functional clusters shall be marked if they participate in safety critical

17 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

tation restrictions (both for stack & apps) including their rationale.

**–** The standards elements shall be easy to use and hard to misuse.

**–** The standard shall contain application sample code for all its elements.

**–** The standard shall document the semantics of its elements.

ary (for example, backward-compatibility can be a help).

or concept.

• Performance efficiency

tocols and the like.

an impact analysis.

requirements are compromised.

operations of the platform).

**–** The standard shall be as stable as possible.

standard).

above).

• Reliability

• Compatibility

• Usability

Architecture

**–** The standard shall specify control flow restrictions between its elements in

**–** The standard shall contain use case driven argumentation for safety scenarios that can be used to build a safety case. (This should help the stack

**–** The standard shall specify data flow restrictions between its elements, and

**–** The standard shall classify its elements with respect to security sensitivity (that is, functional clusters shall be marked if they handle sensitive data.)

**–** The standard shall contain use case driven argumentation for security scenarios that can be used to build a security case. (This should help the stack

**–** It shall be possible in an efficient way to maintain AUTOSAR Adaptive Platform without preventing the introduction of new technologies (efficient in

**–** The standard shall be structured in a way that minimizes change impact.

**–** It shall be easy to add new features/needs without breaking the maintainability or the need to redesign the software architecture. Easy means quick,

**–** The process shall enforce an architectural impact analysis in a very early

**–** The process shall enforce minimizing changes, that is not adding similar

**–** Applications shall be portable between different stack implementations and

**–** It shall be possible to scale the software architecture to the given project

18 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

**–** It shall be possible to drop/deprecate elements of the standard.

with low effort, local changes only and no heavy side effects.

implementers in getting a certification, if they follow the standard.)

terms of effort on the modification of the standard).

**–** The maturity of parts of the standard shall be visible.

stage of the change process.

functionality multiple times.

different machines.

<span id="page-17-0"></span>**6.1.2 AUTOSAR Adaptive Platform Stack**

**–** The impact set of a change shall be available.

implementers in getting a certification, if they follow the standard.)

order to achieve freedom from interference.

• Security

• Maintainability

• Portability

needs.

between applications.

Architecture

**–** An AUTOSAR Adaptive Platform stack implementation shall be capable to

**–** An instance of an AUTOSAR Adaptive Platform stack implementation shall be able to co-exist with other instances on different machines, within the

**–** An AUTOSAR Adaptive Platform stack implementation shall explicitly document restrictions on the application development that go beyond the stan-

**–** An AUTOSAR Adaptive Platform stack implementation shall be traceable to

**–** An AUTOSAR Adaptive Platform stack implementation shall support multiple

**–** An AUTOSAR Adaptive Platform stack shall be portable to a different custom

**–** An AUTOSAR Adaptive Platform stack shall provide mechanisms to replace

**–** *No Goal:* An application developer shall be able to supply custom implemen-

**–** An application entirely based on AUTOSAR Adaptive Platform (i.e. without custom extensions) shall be portable to another AUTOSAR Adaptive Platform stack of the same version without modifications to the application

**–** An application shall explicitly state which parts of the standard it uses.

19 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

offer multiple versions of the same service.

• Compatibility

• Usability

dard.

• Maintainability

• Portability

• Usability

• Maintainability

• Portability

hardware.

<span id="page-18-0"></span>**6.1.3 AUTOSAR Adaptive Application**

tation for pre-defined platform functionality.

source code itself (source code compatibility).

parts.

same vehicle.

the contents of the standard.

versions of the same service.

Architecture

There are currently no quality scenarios defined for the AUTOSAR Adaptive Platform.

20 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-19-0"></span>**6.2 Quality Scenarios**

Architecture

Watchdog

«aapNativeInterf... Platform Health Management:: WatchdogInterface

«aapInternal» TCP/IP Stack

<span id="page-20-0"></span>**7 System Scope and Context**

«aapInternal» Multi-Process System Interface

<span id="page-20-5"></span><span id="page-20-1"></span>**7.1 Adaptive Application**

<span id="page-20-2"></span>**7.2 Dependencies**

<span id="page-20-3"></span>**7.2.1 Crypto Provider**

AUTOSAR Adaptive Platform

This chapter provides an overview of the AUTOSAR Adaptive Platform system context by separating the AUTOSAR Adaptive Platform and its communication partners (e.g., external systems). Considering Figure [7.1,](#page-20-4) there are three categories of communication partners for the AUTOSAR Adaptive Platform.

Adaptive Application

«aapInternal» Non-volatile Storage

<span id="page-20-4"></span>**Figure 7.1: Overview of AUTOSAR Adaptive Platform and its context**

The AUTOSAR Adaptive Platform is conceptually a middleware. AUTOSAR Adaptive Platform provides services to [Adaptive Application](#page-20-5)s beyond those available from the underlying operating system, drivers, and extensions (cf. Section [7.2\)](#page-20-2). Section [7.3](#page-21-2) describes the third category that are external systems communicating with (an

[Adaptive Application](#page-20-5)s are built on the functionality provided by the AUTOSAR Adaptive Platform. They directly use the various interfaces provided by the individual building blocks of AUTOSAR Adaptive Platform described in more detail in chapter [9.](#page-38-0)

Crypto Provider is a component that provides implementations of cryptographic

21 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«use»

«use» «use» «use» «use»

«use»

Operating System

«aapInternal» Single-Process POSIX API

[Adaptive Application](#page-20-5) via) AUTOSAR Adaptive Platform.

routines and hash functions to the AUTOSAR Adaptive Platform.

Architecture

The [Operating System](#page-21-3) is the main component that AUTOSAR Adaptive Platform uses to provide its services. The [Operating System](#page-21-3) controls processes and threads, and provides inter-process communication facilities. The [Operating Sys](#page-21-3)[tem](#page-21-3) also provides access to network interfaces, protocols like TCP/IP, and access to

The [Watchdog](#page-21-4) is a component to control the hardware watchdog of the machine an

«device» Machine

«executionEnvironment» Adaptive Platform

0..\* 1 0..\*

«aracom,ethernet»

0..\* 0..\*

0..\*

«device» ECU

0..\* «aracom,ethernet»

0..\*

0..\*

0..\*

«internet»

0..\* «ethernet,DoIP»

«executionEnviron... Classic Platform

Vehicle

«device» Machine

«ethernet»

0..\*

0..\*

**Figure 7.2: Overview of the AUTOSAR Adaptive Platform and external systems**

The AUTOSAR Adaptive Platform supports applications that are operated in heterogeneous environments. This section lists the external systems that AUTOSAR Adaptive

22 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«device» ECU

0..\*

«device» Data Repository

«executionEnvironm... Log Sink

«executionEnvironm... Security Event Sink

«executionEnviron... Third-Party Platform

«executionEnviron... Adaptive Platform

<span id="page-21-3"></span><span id="page-21-0"></span>**7.2.2 Operating System**

non-volatile storage.

<span id="page-21-4"></span><span id="page-21-1"></span>**7.2.3 Watchdog**

AUTOSAR Adaptive Platform runs on.

<span id="page-21-2"></span>**7.3 External Systems**

«device» Diagnostic Tester

«device» Backend

«device» Ad-Hoc Endpoint

Platform is intended to interface.

Architecture

A tester is considered a physical or virtual device, which is located external to the Vehicle Network. It may request diagnostic services to be handled by the AUTOSAR Adaptive Platform, for instance a UDS request that is processed by [Diagnostic Manage-](#page-125-2)

Network node or network gateway that exchanges data with the AUTOSAR Adaptive Platform usually via TCP/IP protocol suite and is reachable via a public or a private IP address. Examples include an OEM cloud service node, a node in a private, e.g. home

A node which communicates via wireless links (single hop or multi-hop connection) with an AUTOSAR Adaptive Platform instance. Therefore, availability of services is constrained to regional proximity (distance usually from few meters up to a few hundred meters). Examples include a stationary roadside infrastructure or a road side user (e.g.

<span id="page-22-5"></span>An AUTOSAR Adaptive Platform instance may need to exchange information with another [AUTOSAR Adaptive Platform](#page-22-5) instance. Examples include the communication between [Vehicle Update and Configuration Management](#page-118-1) and one or more [Update and Configuration Management](#page-112-2) instances to distribute and install

<span id="page-22-6"></span>An AUTOSAR Adaptive Platform instance may also need to exchange information with an [AUTOSAR Classic Platform](#page-22-6) instance. Examples include sending/receiving controller signals (e.g. transmitted via CAN bus) that are translated to ara::com services connected via Ethernet network by an [AUTOSAR Classic Platform](#page-22-6) in-

23 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

network, or a node connected to the public internet.

<span id="page-22-0"></span>**7.3.1 Diagnostic Tester**

[ment](#page-125-2).

<span id="page-22-1"></span>**7.3.2 Backend**

<span id="page-22-2"></span>**7.3.3 AdHoc Endpoint**

device attached to pedestrian).

<span id="page-22-3"></span>**7.3.4 AUTOSAR Adaptive Platform**

Software Packages in the vehicle.

<span id="page-22-4"></span>**7.3.5 AUTOSAR Classic Platform**

stance.

Architecture

An objective of AUTOSAR is to enable service oriented communication between an AUTOSAR Adaptive Platform instance and a 3rd-party Platform instance. Even though a gateway function to map protocol data on both endpoints has not yet been specified,

A data repository may host/store data associated with events generated within the AU-TOSAR Adaptive Platform, such as log events by [Log and Trace](#page-49-1) or security events by [Intrusion Detection System Manager](#page-102-1) functional clusters. Such a reposi-

24 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

this possibility is considered for the modelling of external actors.

tory is located external to the AUTOSAR Adaptive Platform.

<span id="page-23-0"></span>**7.3.6 Third-party Platform**

<span id="page-23-1"></span>**7.3.7 Data Repository**

Architecture

The AUTOSAR Adaptive Platform is a standard for an automotive middleware. It is not a concrete implementation. The AUTOSAR Adaptive Platform standard leaves a certain degree of freedom to its implementers by defining requirements and software

To support the complex applications, while allowing maximum flexibility and scalability in processing distribution and compute resource allocations, AUTOSAR Adaptive Platform follows the concept of a service-oriented architecture (SOA). In a serviceoriented architecture a system consists of a set of services, in which one may use another in turn, and applications that use one or more of the services depending on its needs. Often service-oriented architectures exhibit system-of-system characteristics, which AUTOSAR Adaptive Platform also has. A service, for instance, may reside on a local ECU that an application also runs, or it can be on a remote ECU, which is also running another instance of AP. The application code is the same in both cases the communication infrastructure will take care of the difference providing transparent communication. Another way to look at this architecture is that of distributed computing, communicating over some form of message passing. At large, all these represent the same concept. This message passing, communication-based architecture can also benefit from the rise of fast and high-bandwidth communication such as Ethernet.

The building blocks of the AUTOSAR Adaptive Platform architecture are refined stepby-step in this document according to the model depicted in figure [8.1.](#page-25-1) The top-level categories are chosen to give an overview from a users perspective what kind of functionality the AUTOSAR Adaptive Platform provides. A category contains one or more Functional Clusters. The Functional Clusters of the AUTOSAR Adaptive Platform are defined to group a specific coherent technical functionality. Functional Clusters themselves specify a set of interfaces and components to provide and realize that technical functionality. The building block view also contains information of the Functional Clusters interdependencies based on interfaces from other Functional Clusters they use. However, note that these interdependencies are recommendations rather than strict specifications because they would constrain implementa-

25 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

specifications that need to be fulfilled without specifying how.

<span id="page-24-0"></span>**8 Solution Strategy**

<span id="page-24-1"></span>**8.1 Architectural Approach**

<span id="page-24-2"></span>**8.2 Decomposition Strategy**

tions.

Architecture

Functional Clusters within the platform. Internal interfaces shall be realized by components that are part of the respective stack implementation (i.e., another Functional Cluster, additional middleware, drivers, or the operat-

only by Functional Clusters within the platform. Platform extension interfaces shall be realized either by third-party components (including application-level components) or components are part of the respective stack implementation (i.e., another Functional Cluster, additional middleware, drivers, or the op-

form. Such interfaces may be used by Adaptive Applications and other Functional Clus-

gramming language of the stack implemen-

**Category**

**Functional Cluster**

1..\*

<span id="page-25-1"></span>**Interface Component** 1..\* 1..\*

**Figure 8.1: Type model of building blocks**

The UML diagrams presented in this document use a UML profile to provide a more precise semantics of the elements and relationships. Table [8.1](#page-25-2) provides an overview of the stereotypes in that profile and their semantics. The names of all stereotypes that are specific to the AUTOSAR architecture are prefixed with *aap* (short for AUTOSAR Architecture Profile) to make them easily distinguishable from standard UML stereo-

aapInternal Interface Internal interfaces shall be used only by

aapPlatformExtension Interface Platform extension interfaces shall be used

aapAPI Interface An interface of the public API of the plat-

aapNativeInterface Interface An interface defined in the respective pro-

26 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

tation.

ing system).

erating system).

ters within the platform.

<span id="page-25-2"></span>**Stereotype Metaclass Semantics**

<span id="page-25-0"></span>**8.3 UML Profile**

types and keywords.

Architecture

ment in the Manifest using the Instance-Specifier pattern. Such interfaces are either defined in the respective programming language of the stack implementation or they are generated in that language by the stack tooling. The property Generated specifies if

configured in the Manifest. The tooling of the stack implementation will generate stub and skeleton implementations of these interfaces in the respective programming lan-

Denotes that the underlying relationship is configured in the Manifest using a provided

Denotes that the underlying relationship is configured in the Manifest using a required

they are generated.

guage.

tive Platform.

vice interface.

vice interface.

port.

port.

service interface.

Interface An ara::com service interface defined and

**Stereotype Metaclass Semantics**

aapAraComServiceInter-

<span id="page-26-0"></span>**8.4 Technology**

<span id="page-26-1"></span>**8.4.1 Implementation Language**

aapProvidedPort Usage, Realiza-

aapRequiredPort Usage, Realiza-

face

aapPortInterface Interface An aapPortInterface relates to an ele-

aapFunctionalCluster Component A functional cluster of the AUTOSAR Adap-

aapServiceMethod Operation A method specified as part of an ara::com

aapServiceField Attribute A field specified as part of an ara::com ser-

aapServiceEvent Attribute An event specified as part of an ara::com ser-

**Table 8.1: Overview of Stereotypes**

C++ is the programming language of choice for the AUTOSAR Adaptive Platform and [Adaptive Application](#page-20-5)s. C++ was chosen due to its safer programming model (compared to C) and availability of certified compilers that produce highly optimized machine code. Such properties are especially important for safety- and performancecritical, real-time applications (such as typical [Adaptive Application](#page-20-5)s) where C++

27 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

has become more and more popular in the software industry and academics.

aapCallbackMethod Operation A method that acts as a callback.

tion

tion

Architecture

Although the design for AUTOSAR Adaptive Platform as a service-oriented architecture inherently leverages parallel processing, the advancement of (heterogeneous) manycore processors offers additional opportunities. The AUTOSAR Adaptive Platform is designed to scale its functionality and performance as (heterogeneous) many-core technologies advance. Hardware and platform interface specifications are one part of that equation. However, advancements in operating system and hypervisor technologies as well as development tools (for example automatic parallelization) are also crucial and are to be fulfilled by AUTOSAR Adaptive Platform providers, the software

The architecture of the AUTOSAR Adaptive Platform is based on several design prin-

AUTOSAR Adaptive Platform aims to leverage existing standards and specifications wherever possible. For example, AUTOSAR Adaptive Platform ist built on the existing and open C++ standard (cf. Section [8.4.1\)](#page-26-1) to facilitate a faster development of the AUTOSAR Adaptive Platform itself and benefiting from the eco-systems of such standards. It is, therefore, a critical focus in developing the AUTOSAR Adaptive Platform specification not to casually introduce a new replacement functionality that an existing standard already offers. For instance, no new interfaces are casually introduced just because an existing standard provides the functionality required but the interface is

The SOLID principles [\[7\]](#page-197-6) are a central part of the design principles of AUTOSAR. While these five principles are all valid, only the Single-responsibility Principle, the Interface Segregation Principle and the Dependency Inversion Principle are relevant on the ab-

The single-responsibility principle (SRP,SWEBOK3) [\[7\]](#page-197-6) states that a component or class should be responsible for a single part of the overall functionality provided by the software. That responsibility should be encapsulated by the component or class. The

28 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

straction level of this document. Therefore, they are elaborated in the following.

<span id="page-27-0"></span>**8.4.2 Parallel Processing**

industry, and academics.

<span id="page-27-1"></span>**8.5 Design Principles**

ciples that are outlined below.

superficially hard to understand.

**8.5.2.1 Single-responsibility Principle**

<span id="page-27-3"></span>**8.5.2 SOLID principles**

<span id="page-27-2"></span>**8.5.1 Leveraging existing standards**

Architecture

services provided by the component or class (via its interface(s)) should be closely

The single-responsibility principle minimizes the reasons (i.e. a change to the single responsibility) that require a change to its interface. Thus, it minimizes impact on clients

The interface segregation principle (ISP) [\[7\]](#page-197-6), [\[8\]](#page-197-7) states that clients should not be forced to depend on methods that they don't use. As a consequence of the interface segre-

Similar to the single-responsibility principle, the segregation of interfaces reduce the impact of a change to an interface to the clients and suppliers of an segregated inter-

The dependency inversion principle (DIP) [\[7\]](#page-197-6), [\[8\]](#page-197-7) states that high-level building blocks should not depend on low-level building blocks. Both should depend on abstractions (e.g. interfaces). Furthermore, the dependency inversion principle states that abstractions (e.g. interfaces) should not depend on details. Details (e.g. a concrete imple-

The dependency inversion principle results in a decoupling of the implementations of building blocks. This is important to scale implementation efforts (cf. Section [5.2\)](#page-14-0) and

The acyclic dependencies principle (ADP) [\[7\]](#page-197-6), [\[8\]](#page-197-7) states that dependencies between

The acyclic dependencies principle helps to identify participating building blocks and reason about error propagation and freedom from interference. In general, it also reduces the extend of building blocks to consider during activities such as test, build and

The AUTOSAR Adaptive Platform supports extensions of its behavior by an OEM using standardized extension interfaces, so called Platform Extension Interfaces.

29 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

of such an interface and leads to a more maintainable architecture (or code).

gation principle, interfaces should be split up to reflect different roles of clients.

aligned with its responsibility.

face.

deployment.

<span id="page-28-1"></span>**8.5.4 Platform Extensions**

**8.5.2.2 Interface Segregation Principle**

**8.5.2.3 Dependency Inversion Principle**

mentation) should depend on abstractions.

<span id="page-28-0"></span>**8.5.3 Acyclic Dependencies Principle**

building blocks should form a directed acyclic graph.

to perform proper integration tests.

Architecture

The use of Platform Extension Interfaces is limited to cases in which it is easier to provide an implementation of a behavior rather than configuring a generic behavior via the Manifest. The implementation of a Platform Extension Interface is always provided by an OEM. Similar interfaces (e.g., [Callback](#page-30-0)s) that extend the behavior of the AUTOSAR Adaptive Platform but are implemented by an Adaptive Application are not considered to be Platform Extension Interfaces.

The Adaptive Platform differentiates between three types of platform extension interfaces, [Callout](#page-29-0), [Callback](#page-30-0), and [Plugin](#page-31-0). These interface types are described in the

<span id="page-29-0"></span>The Callout pattern relies on the extension providing an implementation of one or more functions or classes with a standardized name and signature. No implementation is provided for Callouts by the stack vendor but they may be used by the Adaptive Platform. The Callout becomes a part of the stack (e.g., an executable of a daemon process). If the functions or classes are not implemented, the application or Adaptive

A Callout is intended for adapting a specific mechanism in the Adaptive Platform to

The Callout pattern is applicable if exactly one such extension needs to be provided

There is no special behavior necessary to define a Callout. The registration of the

30 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Platform Extension Interface is performed statically by the linker.

Platform will not compile or fail to start due to missing dependencies.

for a given project and no runtime variability is required.

There is no special structure necessary to define a Callout.

subsequent sections.

**8.5.4.1 Callout**

**8.5.4.1.1 Purpose**

**8.5.4.1.2 Applicability**

**8.5.4.1.3 Class Structure**

**8.5.4.1.4 Behavior**

OEM needs.

Architecture

It is mandatory to provide an implementation of a Callout. This pattern adds no

<span id="page-30-0"></span>The Callback pattern relies on a dynamic registration of functionality to be invoked

The main purpose of Callbacks is to signal events e.g., asynchronous results. If the Callback is registered from higher level functionality (i.e., an Adaptive Application), the Callback is however not considered to be a Platform Extension Inter-

This pattern is applicable if the behavior extension can be realized in a single function. The pattern is also applicable if the extension should be changed during runtime and/or there should be more than one Callback registered. Parameters in a Callback may be used to transfer data from the AUTOSAR Adaptive Platform to the Callback only. Return values may be used to transfer data from the Callback back to the AUTOSAR

There are two supported patterns to realize callbacks in the Adaptive Platform:

1. By implementing a std::function in the Adaptive Application and registering (and unregistering) it at runtime with the Adaptive Platform. Registration may be optional (e.g., by a setter method) or mandatory (e.g., as parameter in the construc-

2. By implementing a skeleton and providing an implementation for a pure virtual function. The implementation is then mandatory. Additional functionality can be

31 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

runtime overhead and no registration at runtime is necessary.

• [Freshness Value Manager](#page-58-0) in [Communication Management](#page-56-2)

asynchronously by the Adaptive Platform at a later point in time.

**8.5.4.1.5 Consequences**

**8.5.4.1.6 Examples**

**8.5.4.2 Callback**

**8.5.4.2.1 Purpose**

**8.5.4.2.2 Applicability**

Adaptive Platform.

tor).

**8.5.4.2.3 Class Structure**

face.

Architecture

provided by the base class of the skeleton. In AUTOSAR, the derived class is typically addressed with an InstanceSpecifier (please refer to ara::com Skeleton

Callbacks need to be registered and unregistered at runtime by the Adaptive Applica-

Results or notifications that occurred prior to the registration or after the unregistration will get lost. The Callback pattern introduces overhead for registering and unregistering. In case of the skeleton approach, additional runtime overhead may result from

1. There are currently no such Callbacks in the Adaptive Platform that are Plat-

<span id="page-31-0"></span>The Plugin pattern relies on a dynamic registration of a class together with meta-

The Plugin pattern is intended to extend or adapt an existing framework with a larger

This pattern is applicable if any number of extensions shall provide their behavior to the Adaptive Platform an a concrete behavior needs to be chosen at runtime based on

32 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

as an example).

**8.5.4.2.5 Consequences**

using a virtual function.

**8.5.4.2.6 Examples**

**8.5.4.3 Plugin**

**8.5.4.3.1 Purpose**

number of functions.

e.g., input data.

**8.5.4.3.2 Applicability**

form Extension Interfaces.

information for selecting a Plugin at runtime.

2. [DownloadService](#page-134-0) in [Diagnostic Management](#page-125-2).

**8.5.4.2.4 Behavior**

tion.

Architecture

A Plugin is an implementation of an abstract base class. It is registered with metainformation (e.g., an identifier obtained by calling GetID() in figure [8.2\)](#page-32-0) to be able to choose the right implementation at runtime. Alternatively, a plugin may decide itself if

Adaptive Platform

Plugin Interface

+ Matches(String): boolean + Operation1(): int + Operation2(): void

<span id="page-32-0"></span>**Figure 8.2: Class Structure of a Plugin**

The Plugin needs to be registered with the Adaptive Platform. The methods of the

This pattern requires a registration of the Plugin(s) at runtime. It is recommended to register the plugins via the Manifest. This way, the AUTOSAR Adaptive Platform can ensure that the extension is initialized/deinitialized correctly. Having a fixed list of plugins defined in the Manifest also makes safety considerations easier because all possible implementations and the conditions under which they are used are known.

This pattern adds some runtime overhead to differentiate between the Plugin, usually by means of virtual functions. Using this pattern may complicate safety- and security

33 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

audits since the concrete implementation is chosen at runtime.

• [UDS transport protocols](#page-137-0) in [Diagnostic Management](#page-125-2)

• [CryptoProvider](#page-80-0) in [Cryptography](#page-78-1)

Plugin2 + Matches(String): boolean + Operation1(): int + Operation2(): void

Platform Extension 2

it can handle a certain request (e.g., by calling Matches() in figure [8.2\)](#page-32-0).

+ GetID()

Platform Extension 1

Plugin1 + Matches(String): boolean + Operation1(): int + Operation2(): void

Plugin are then called by the Adaptive Platform.

**8.5.4.3.3 Class Structure**

**8.5.4.3.4 Behavior**

**8.5.4.3.5 Consequences**

**8.5.4.3.6 Examples**

Architecture

There are three supported variants to configure Plugins in the Manifest. A variant

In this variant, the meta-class for configuring the Plugin type (XYPluginConfiguration in figure [8.3\)](#page-33-0) specifies an additional attribute (implementation in figure [8.3\)](#page-33-0) that is used to define the full qualified name of the class that implements the plugin.

> <span id="page-33-0"></span>XYPluginConfiguration + implementation: ClassNameString

**Figure 8.3: Excerpt of Meta-Model**

In the Manifest, one may then create any number of such Plugin configurations

PluginA: XYPluginConfiguration + implementation = a::b::PluginA + shortName = pluginA

PluginB: XYPluginConfiguration + implementation = c::d::PluginB + shortName = pluginB

**Figure 8.4: Example of Configuration in the Manifest**

The tooling needs to generate additional code based on the Manifest that registers an instance of the class specified in the Plugin configuration with the Adaptive Plat-

> Adaptive Platform XYPlugin + GetID(): String + Operation1(): void + Operation2(): int

Provided by OEM

**Figure 8.5: Example of Plugin Class Structure**

34 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

c::d::PluginB + GetID(): String + Operation1(): void + Operation2(): int

a::b::PluginA + GetID(): String + Operation1(): void + Operation2(): int

Referrable

+ shortName: Identifier

may be chosen based on the pros and cons listed for each variant.

and refer to the concrete classes that implement the Plugins.

form using the identifier (e.g., the shortName) of the Plugin.

**8.5.4.3.7 Configuration Patterns**

**8.5.4.3.7.1 Reference to Class**

Architecture

• High flexibility in the naming and namespace of the class that implements a Plu-

• Immediate feedback by the compiler/linker if a Plugin implementation is missing

This patterns defines Plugins in the Manifest without specifying an implementation. A header file needs to be generated that defines a class with a unique name that implements the respective Plugin (e.g., the class name and namespace of the generated class is derived from the plugin's short name path in the Manifest). An implementation needs to be provided according to the generated header file. Additional code needs to be generated that registers an instance of the generated classes with

In this variant, the meta-class for configuring the Plugin type (XYPluginConfiguration) does not specify any additional attribute that refers to the implementation of

Referrable

+ shortName: Identifier

XYPluginConfiguration

**Figure 8.6: Excerpt of Meta-Model**

In the Manifest, one may then create any number of such Plugin configurations.

+ shortName = pluginA

+ shortName = pluginB

PluginA: XYPluginConfiguration

PluginB: XYPluginConfiguration

**Figure 8.7: Example of Configuration in the Manifest**

The tooling needs to generate a class definition (i.e. a header file) for each Plugin configuration. The name of that class is derived from the full qualified name of the

35 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

• References to implementation classes in the Manifest.

the stack using the identifier (e.g., the shortName) of the Plugin.

Pros:

Cons:

the Plugin.

gin.

or malformed.

**8.5.4.3.7.2 Generated Plugin Definition**

Architecture

Plugin configuration. The tooling also needs to generate additional code based on the Manifest that registers an instance of that generated class with the Adaptive Platform using the identifier (e.g., the shortName) of the Plugin. The OEM then needs to provide an implementation of the generated class definitions similar to the

Provided by OEM

**Figure 8.8: Example of Plugin Class Structure**

• Immediate feedback by the compiler/linker if a Plugin implementation is missing

• No flexibility in the naming and namespace of the class that implements a Plu-

This patterns defines plugins in the Manifest by means of dynamic libraries that are part of a SoftwareCluster. In this variant, the meta-class for configuring the plugin type (XYPluginConfiguration) refers to exactly one DynamicLibrary. The DynamicLibrary is packaged as a separate file in the resulting Software Package.

36 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

gin. Implementations might not be directly reusable across projects.

Generated

«interface» PluginB + GetID(): String

PluginB + Operation1(): void

«interface» PluginA + GetID(): String

PluginA + Operation1(): void

• No references to implementation classes in the Manifest.

Adaptive Platform XYPlugin + GetID(): String + Operation1(): void

[Callout](#page-29-0) pattern.

Pros:

Cons:

or malformed.

**8.5.4.3.7.3 Dynamic Library**

Architecture

ARElement

Referrable + shortName: Identifier

ing system needs to support dynamic libraries.

• No code generation / tooling required.

• Cannot be used with statically linked binaries.

Pros:

Cons:

gin.

actually executed.

reduced behavioral dynamics might be:

<span id="page-36-0"></span>**8.6 Deployment**

XYPluginConfiguration DynamicLibrary

**Figure 8.9: Excerpt of Meta-Model**

In the Manifest, one may then create any number of such plugin configurations. The DynamicLibrary must contain an implementation of the plugin class which is a concrete class in this variant (i.e., the method names must be known). The registering/unregistering requires no generated code and can be done completely inside the AUTOSAR Adaptive Platform by loading the library dynamically. However, the operat-

• High flexibility in the naming and namespace of the class that implements a Plu-

• Missing or malformed Plugin implementation can only be detected at runtime.

• May complicate safety considerations because it is harder to prove which code is

The AUTOSAR Adaptive Platform supports the incremental deployment of applications, where resources and communications are managed dynamically to reduce the effort for software development and integration, enabling short iteration cycles. Incremental deployment also supports explorative software development phases. For product delivery, the AUTOSAR Adaptive Platform allows the system integrator to carefully limit dynamic behavior to reduce the risk of unwanted or adverse effects allowing safety qualification. Dynamic behavior of an application will be limited by constraints stated in the Execution Manifest (cf. Section [13.8\)](#page-189-0), for example, dynamic allocation of resources and communication paths are only possible in defined ways, within configured ranges. Implementations of an AUTOSAR Adaptive Platform may further remove dynamic capabilities from the software configuration for production use. Examples of

37 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

+library 1 Architecture

• Pre-determination of the service discovery process

• Fixed allocation of processes to CPU cores

• Execution of authenticated code only

<span id="page-37-0"></span>**8.7 Verification and Validation**

specifications.

• Access to pre-existing files in the file-system only

• Restriction of dynamic memory allocation to the startup phase only

• Constraints for AUTOSAR Adaptive Platform API usage by applications

The AUTOSAR Adaptive Platform standard uses a dedicated implementation of the standard (AUTOSAR Adaptive Platform Demonstrator) to validate the requirements and to verify the (still abstract) software design imposed by the individual software

38 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

• Fair scheduling policy in addition to priority-based scheduling

Architecture

This chapter provides an overview of the static structure of the AUTOSAR Adaptive Platform by describing the high-level building blocks and their inter-dependencies. Please note that the use of interfaces between Functional Clusters in the AU-TOSAR Adaptive Platform is currently not standardized. Some aspects, for example, access management, are also not yet fully incorporated and standardized in all Func-

Figure [9.1](#page-38-3) provides an overview of the different categories of building blocks available in the AUTOSAR Adaptive Platform. The categories are explained in more detail in the

**Figure 9.1: Overview of the AUTOSAR Adaptive Platform and its building block cate-**

The description of all building blocks (FunctionalClusters) in this section uses the same pattern. Each FunctionalCluster is described in a separate section of the document. Such a section starts with an overview of the responsibilities of the FunctionalCluster followed by a sub-section called "Defined interfaces". The subsection "Defined interfaces" lists all architectural interfaces specified in the namespace

39 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

of the FunctionalCluster. Each interface is detailed in a separate table.

Runtime Communication Storage

Security Safety Configuration

<span id="page-38-0"></span>**9 Building Block View**

tional Clusters.

<span id="page-38-1"></span>**9.1 Overview**

subsequent sections.

AUTOSAR Adaptive Platform

<span id="page-38-3"></span>Diagnostics

<span id="page-38-2"></span>**9.1.1 Description pattern**

**gories**

Architecture

The subsection "Provided interfaces" then lists all interfaces provided by the FunctionalCluster (i.e. it is fully implemented by the FunctionalCluster) to other

The last subsection "Required interfaces" lists all interfaces required by the FunctionalCluster from other FunctionalClusters and external components like

**Figure 9.2: Functional Clusters in category Runtime**

*Responsibilities:* [Execution Management](#page-39-2) is responsible to control Processes of the AUTOSAR Adaptive

mechanisms, a trusted platform can be established.

<span id="page-39-2"></span>Platform and [Adaptive Application](#page-20-5)s. That is, it starts, configures, and stops Processes as configured in Function Group States using interfaces of the [Operating System](#page-21-3). The [Operating System](#page-21-3) is responsible for runtime scheduling of those Processes. The configuration

[Execution Management](#page-39-2) is the entry point of AUTOSAR Adaptive Platform and is started by the [Operating System](#page-21-3) during system boot. [Execution Management](#page-39-2) then controls the startup and shutdown of the AUTOSAR Adaptive Platform (see use cases [Start Adaptive Platform](#page-145-2) and [Shutdown Adaptive Platform](#page-146-0) for details). [Execution Management](#page-39-2) optionally supports authenticated startup where it maintains the chain of trust when starting from a Trust Anchor. During authenticated startup [Execution Management](#page-39-2) validates the authenticity and integrity of

of Processes that [Execution Management](#page-39-2) performs includes limiting their resource consumption (CPU time, memory) using Resource Groups provided by the [Operating](#page-21-3)

Processes and shall prevent their execution if violations are detected. Through these

The interfaces of [Execution Management](#page-39-2) are categorized into interfaces for state reporting (see Section [9.2.1.1.1\)](#page-40-0) and interfaces for [State Management](#page-43-1) (see Section

40 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapFunctionalCluster» State Management

daemon-based

«aapFunctionalCluster» Log and Trace

FunctionalClusters.

the operating system.

«aapFunctionalCluster» Execution Management

«aapFunctionalCluster» Operating System Interface

*Short Name:* exec *Category:* Runtime *Daemon-based:* Yes

<span id="page-39-1"></span>**9.2.1 Execution Management**

*Name:* Execution Management

[System](#page-21-3).

**9.2.1.1 Defined interfaces**

[9.2.1.1.2\)](#page-40-1).

<span id="page-39-0"></span>**9.2 Runtime**

daemon-based

Architecture

AUTOSAR AP R23-11

«aapFunctionalCluster» Core

<span id="page-40-0"></span>**9.2.1.1.1 Interfaces for state reporting**

(cf. Figure [9.3\)](#page-40-3).

*Name:* ExecutionClient *Technology:* Native interface *Usage:* Public API

[States](#page-41-1).

[Management](#page-39-2).

<span id="page-40-1"></span>**9.2.1.1.2 Interfaces for State Management**

daemon-based

daemon-based

+ Create(function) + GetExecutionError()

«aapAPI,aapNativeInterface» StateClient

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

All processes started by [Execution Management](#page-39-2) (i.e. all processes of the AU-TOSAR Adaptive Platform and all processes of Adaptive Applications) shall report their execution state back to [Execution Management](#page-39-2) via the [ExecutionClient](#page-40-2) interface

> «aapFunctionalCluster» Execution Management

<span id="page-40-2"></span>**Figure 9.3: Interfaces for state reporting**

*Description:* This interface provides functionality for a Process to report its execution state to [Execution](#page-39-2)

The [StateClient](#page-41-0) API (cf. Figure [9.4\)](#page-40-4) provides operations to control [FunctionGroup-](#page-41-1)

«aapFunctionalCluster» State Management

«use» «use»

<span id="page-40-4"></span>«aapFunctionalCluster» Execution Management

**Figure 9.4: Interfaces for State Management**

41 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

ReportExecutionState Report the internal state of a Process to [Execution](#page-39-2) [Management](#page-39-2).

> «aapAPI,aapPortInterface» FunctionGroupState

«aapRequiredPort»

*Operations:* Create Named constructor for this interface.

«aapAPI,aapNativeInterface» ExecutionClient

«use»

Adaptive Application

+ ReportExecutionState(ExecutionState): Result

<span id="page-40-3"></span>daemon-based

+ Create()

Architecture

callback to be invoked if a FunctionGroup changes its

[FunctionGroupState,](#page-41-1) i.e. without previous request by [SetState\(\).](#page-41-2) The affected FunctionGroup is provided as

FunctionGroup to an undefined [FunctionGroupState.](#page-41-1)

state unexpectedly to an undefined

an argument to the callback.

«aapFunctionalClust... Update and Configuration Management daemon-based

«aapFunctionalClust... Time Synchronization

daemon-based

*Description:* This interface provides the functionality to request [FunctionGroupState](#page-41-1) transitions and to perform

*Description:* Represents a Function Group State (meta-class ModeDeclaration) defined in the

«aapFunctionalCluster» Execution Management

**Figure 9.5: Users of the ExecutionClient interface**

42 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapNativeInterface» ExecutionClient

«use» «use» «use» «use» «use»

«aapFunctionalClust... Diagnostic Management

daemon-based

Create Named constructor of this interface. It requires a

GetExecutionError Returns the execution error which changed the given

GetInitialMachineStateTransitionResult Retrieve the result of Machine State initial transition to Startup state.

<span id="page-41-2"></span><span id="page-41-1"></span>SetState Request a [FunctionGroupState](#page-41-1) transition for a single FunctionGroup.

<span id="page-41-0"></span>error detection and error handling.

*Name:* StateClient *Technology:* Native interface *Usage:* Public API

*Name:* FunctionGroupState *Technology:* Port interface

ModeDeclaration

«aapFunctionalClust... Platform Health Management daemon-based

Manifest.

*Generated:* No

«aapFunctionalClust... State Management

*Usage:* Public API

**9.2.1.2 Provided interfaces**

+ ReportExecutionState(ExecutionState): Result

*Meta-model interface type:*

daemon-based

+ Create()

daemon-based

*Operations:*

Architecture

«aapFunctionalCluster» Execution Management

**Figure 9.6: Users of the State Management interfaces**

[Diagnostic Management](#page-125-2) [Platform Health Management](#page-108-1)

[Update and Configuration Management](#page-112-2)

[Vehicle Update and Configuration Management](#page-118-1)

«aapInternal» Multi-Process System Interface + SetProcessConfiguration() + StartProcess() + TerminateProcess()

Operating System

[State Management](#page-43-1) [Time Synchronization](#page-64-1)

**Table 9.1: Interfaces provided by Execution Management to other Functional Clusters**

«aapFunctionalCluster» Execution Management

«aapAPI,aapPortInterface» SupervisedEntity + ReportCheckpoint()

«use» «use» «use» «aapRequiredPort»

> «aapFunctionalClust... Platform Health Management daemon-based

**Figure 9.7: Interfaces required by Execution Management**

43 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapFunctionalCluster» State Management

«use» «use»

«aapAPI,aapPortInterface» FunctionGroupState

«aapRequiredPort»

daemon-based

[FunctionGroupState](#page-41-1) [State Management](#page-43-1) [StateClient](#page-41-0) [State Management](#page-43-1)

daemon-based

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapFunctionalClust... Log and Trace

«aapAPI,aapNativeInterf... Logger

**9.2.1.3 Required interfaces**

[ExecutionClient](#page-40-2)

*Interface Requiring functional clusters*

daemon-based

+ Create(function) + GetExecutionError()

«aapAPI,aapNativeInterface» StateClient

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

Architecture

configuration of Function Groups and Processes from the

of its process(es) by [Platform Health Management](#page-108-1).

*Interface Purpose*

<span id="page-43-0"></span>**9.2.2 State Management**

*Short Name:* sm *Category:* Runtime *Daemon-based:* Yes

*Name:* State Management

**9.2.2.1 Defined interfaces**

tion [9.2.2.1.4\)](#page-46-0).

state (cf. Figure [9.8\)](#page-44-1).

States.

Adaptive Platform stack.

<span id="page-43-2"></span>**9.2.2.1.1 Interfaces for triggering state changes**

ManifestAccessor [Execution Management](#page-39-2) shall use this interface to read the

Manifest.

Multi-Process System Interface [Execution Management](#page-39-2) shall use this interface to start, configure and control os-level processes. [Log and Trace:](#page-49-1)[:Logger](#page-49-2) [Execution Management](#page-39-2) shall use this interface to log standardized messages. [Persistency:](#page-70-1)[:KeyValueStorage](#page-73-0) [Execution Management](#page-39-2) should use this interface to read/write persistent data. [Platform Health Management:](#page-108-1)[:SupervisedEntity](#page-109-0) [Execution Management](#page-39-2) shall use this interface to enable supervision

**Table 9.2: Interfaces required by Execution Management**

*Responsibilities:* [State Management](#page-43-1) determines the desired target state of the AUTOSAR Runtime for Adaptive

The interfaces of [State Management](#page-43-1) are categorized into interfaces for triggering state changes (see Section [9.2.2.1.1\)](#page-43-2), interfaces for a SMControlApplication (see Section [9.2.2.1.2\)](#page-44-0), interfaces for requesting a Power Mode (see Section [9.2.2.1.3\)](#page-45-0), and interfaces for interaction with [Update and Configuration Management](#page-112-2) (see Sec-

[State Management](#page-43-1) provides several interface blueprints to get and set its internal

44 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-43-1"></span>Applications based on various application-specific inputs. That target state is the set of active Function Group States running on the AUTOSAR Runtime for Adaptive Applications. [State](#page-43-1) [Management](#page-43-1) delegates to [Execution Management](#page-39-2) to switch the individual Function Group

[State Management](#page-43-1) is a unique component in the AUTOSAR Adaptive Platform because it is not entirely part of an AUTOSAR Adaptive Platform stack. The logic of [State Management](#page-43-1) may be implemented as application-specific code and then configured and integrated with an AUTOSAR

Architecture

«aapAraComServiceInterface,aapAPI» TriggerInOut\_{StateGroup} «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapProvidedPort»

way to inform [Adaptive Application](#page-20-5)s about

way to inform [Adaptive Application](#page-20-5)s about

changes within [State Management](#page-43-1).

changes within [State Management](#page-43-1).

+ Notifier + Trigger

project-specific way.

<span id="page-44-1"></span>«aapFunctionalCluster» State Management

<span id="page-44-3"></span>**Figure 9.8: Interfaces for triggering state changes**

*Description:* This interface is to be used by [Adaptive Application](#page-20-5)s to trigger [State Management](#page-43-1) to

*Description:* This interface is to be used by [Adaptive Application](#page-20-5)s to be informed when [State](#page-43-1)

*Fields:* Notifier To be set by [State Management](#page-43-1) in a project-specific

*Description:* This interface is to be used by [Adaptive Application](#page-20-5)s to trigger [State Management](#page-43-1) to change its internal state and to get information when it is carried out.

The [StateMachineService](#page-45-1) and [UpdateAllowedService](#page-45-2) interfaces provide a means for an [Adaptive Application](#page-20-5) (called SMControlApplication) to interact with

45 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Notifier To be set by [State Management](#page-43-1) in a project-specific

Trigger A value to be evaluated by [State Management](#page-43-1) in a

project-specific way.

<span id="page-44-5"></span><span id="page-44-4"></span>[Management](#page-43-1) has changed its internal state.

*Fields:* Trigger A value to be evaluated by [State Management](#page-43-1) in a

+ Notifier

«aapProvidedPort» «aapProvidedPort»

«aapAraComServiceInterface,aapAPI» TriggerOut\_{StateGroup} «aapAccessControlled, aapServiceFie...

«use» «aapRequiredPort»

Adaptive Application

daemon-based

*Usage:* Public API

*Usage:* Public API

*Usage:* Public API

*Fields:*

*Name:* TriggerIn\_{StateGroup} *Technology:* ara::com service interface

*Name:* TriggerOut\_{StateGroup} *Technology:* ara::com service interface

*Name:* TriggerInOut\_{StateGroup} *Technology:* ara::com service interface

<span id="page-44-2"></span>change its internal state.

<span id="page-44-0"></span>**9.2.2.1.2 Interfaces for a SMControlApplication**

[State Management](#page-43-1)'s StateMachine.

+ Trigger

«aapAraComServiceInterface,aapAPI» TriggerIn\_{StateGroup} «aapAccessControlled, aapServiceFie...

«use» «aapRequiredPort» Architecture

«aapFunctionalCluster» State Management

<span id="page-45-1"></span>**Figure 9.9: Interfaces for a SMControlApplication**

*Description:* This interface is intended to be used by a SMControlApplication to interact with [State](#page-43-1)

*Operations:* RequestState Request a state change in the referenced StateMachine.

*Description:* This interface is intended to be used by a SMControlApplication to grant an update session or

The [PowerMode](#page-46-1) interface propagates a diagnostic Power Mode request [\(Power-](#page-46-2)[Mode::message\(\)\)](#page-46-2) to all running Processes. These Processes then shall answer

46 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Fields:* UpdateAllowed Controls if an update is allowed or not.

Adaptive Application

SMControlApplication

«aapAraComServiceInterface,aapAPI» UpdateAllowedService «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapProvidedPort»

+ UpdateAllowed

daemon-based

*Name:* StateMachineService *Technology:* ara::com service interface

*Name:* UpdateAllowedService *Technology:* ara::com service interface

not.

*Usage:* Public API

*Usage:* Public API

+ RequestState()

«aapAraComServiceInterface,aapAPI» StateMachineService «aapAccessControlled, aapServiceMethod»

«use» «aapRequiredPort»

«aapProvidedPort»

<span id="page-45-2"></span>[Management](#page-43-1)'s StateMachine.

<span id="page-45-0"></span>**9.2.2.1.3 Interfaces for requesting a Power Mode**

the Power Mode request by calling [PowerMode::event\(\).](#page-46-3)

Architecture

request shall call this method to provide an answer to

«aapFunctionalCluster» State Management

«aapProvidedPort»

<span id="page-46-1"></span>**Figure 9.10: Interface for handling a Power Mode request**

<span id="page-46-3"></span>event All Processes which have received a Power Mode

Processes.

<span id="page-46-2"></span>message Sends a Power Mode request to all running

<span id="page-46-0"></span>**9.2.2.1.4 Interfaces for interaction with Update and Configuration Management**

«aapFunctionalCluster» Update and Configuration Management

«aapAraComServiceInterface,aapInte... UpdateRequest «aapAccessControlled, aapServiceMe...

«use» «aapRequiredPort»

«aapFunctionalCluster» State Management

«aapProvidedPort»

**Figure 9.11: Interface for software update handling**

47 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

daemon-based

[State Management](#page-43-1).

«aapAPI,aapAraComServiceInterfa... PowerMode «aapAccessControlled, aapService... + event(PowerModeRespMsg\*) + message(PowerModeMsg\*)

«use» «aapRequiredPort»

Adaptive Application

daemon-based

*Description:* This interface provides functionality to handle Power Mode requests.

*Name:* PowerMode

*Usage:* Public API

*Operations:*

*Technology:* ara::com service interface

Architecture

might decline this request when the Machine is not in a

reset is performed all information within the Machine

«aapPortInterface,aapAPI» RecoveryAction

«aapProvidedPort»

«use»

«aapFunctionalCluster» Platform Health Management

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

daemon-based

*Name:* UpdateRequest

**9.2.2.2 Provided interfaces**

«aapFunctionalClust... Diagnostic Management daemon-based

«aapPortInterface,aapAPI» EcuResetRequest + EnableRapidShutdown() + ExecuteReset() + Offer() + RequestReset() + StopOffer()

«use» «aapRequiredPort»

daemon-based

*Interface Requiring functional clusters* [EcuResetRequest](#page-136-0) [Diagnostic Management](#page-125-2) [RecoveryAction](#page-109-1) [Platform Health Management](#page-108-1)

[UpdateRequest](#page-47-0) [Update and Configuration Management](#page-112-2)

*Usage:* Internal

*Operations:*

*Technology:* ara::com service interface

Clusters.

*Description:* This interface is intended to be used by [Update and Configuration Management](#page-112-2) to interact

StopUpdateSession Ends an update session.

«aapFunctionalCluster» State Management

**Figure 9.12: Users of the State Management interfaces**

**Table 9.3: Interfaces provided by State Management to other Functional Clusters**

48 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapProvidedPort»

«aapAraComServiceInterface,aapInte... UpdateRequest «aapAccessControlled, aapServiceMe...

«use» «aapRequiredPort»

«aapFunctionalCluster» Update and Configuration Management

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

daemon-based

<span id="page-47-0"></span>with [State Management](#page-43-1) to perform updates (including installation and removal) of Software

PrepareRollback Prepares the affected Function Groups for a rollback. PrepareUpdate Prepares the affected Function Groups for an update. RequestUpdateSession Requests an update session. [State Management](#page-43-1)

ResetMachine Requests an orderly reset of the Machine. Before the

VerifyUpdate Verifies the affected Function Groups after an update.

state to be updated.

shall be persisted.

Architecture

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use» «aapRequiredPort»

«aapFunctionalClust... Persistency

«aapFunctionalCluster» State Management

+ GetNetworkRequestedState() + GetNetworkState()

«aapAPI,aapPortInterface» NetworkHandle

«use» «aapRequiredPort»

+ RegisterNetworkRequestedStateChangeNotifier() + RegisterNetworkStateChangeNotifier() + SetNetworkRequestedState()

+ UnregisterNetworkRequestedStateChangeNotifier() + UnregisterNetworkStateChangeNotifier()

> «aapFunctionalCluster» Network Management

**Figure 9.13: Interfaces required by State Management**

«aapFunctionalCluster» State Management

> «aapAPI,aapPortInterface» FunctionGroupState

«use» «aapRequiredPort»

«aapFunctionalCluster» Execution Management

**Figure 9.14: Interfaces of Execution Management required by State Management**

[Management](#page-43-1) process(es). [Execution Management:](#page-39-2)[:FunctionGroupState](#page-41-1) This interface shall be used to request [FunctionGroupState](#page-41-1) transitions and to check their status. [Execution Management:](#page-39-2)[:StateClient](#page-41-0) This interface shall be used to request [FunctionGroupState](#page-41-1) transitions. [Log and Trace:](#page-49-1)[:Logger](#page-49-2) [State Management](#page-43-1) shall use this interface to log standardized messages. [Network Management:](#page-62-1)[:NetworkHandle](#page-62-2) This interface shall be used to retrieve information about the network

status of a NetworkHandle. [Persistency:](#page-70-1)[:KeyValueStorageOperations](#page-73-1) This interface should be used to persist information (e.g. update session). [Persistency:](#page-70-1)[:KeyValueStorage](#page-73-0) This interface should be used to persist information (e.g. update session). [Platform Health Management:](#page-108-1)[:SupervisedEntity](#page-109-0) [State Management](#page-43-1) shall use this interface to enable supervision of its

**Table 9.4: Interfaces required by State Management**

49 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

process(es) by [Platform Health Management](#page-108-1).

[Execution Management:](#page-39-2)[:ExecutionClient](#page-40-2) This interface shall be used to report the state of the [State](#page-43-1)

**9.2.2.3 Required interfaces**

daemon-based

«aapFunctionalCluster» Platform Health Management

daemon-based

*Interface Purpose*

daemon-based

+ Create(function) + GetExecutionError()

«aapAPI,aapNativeInterface» StateClient

«use»

+ GetInitialMachineStateTransitionResult() + SetState(FunctionGroupState): Future

«aapAPI,aapPortInterface» SupervisedEntity

«use» «aapRequiredPort»

+ ReportCheckpoint()

daemon-based

Architecture

<span id="page-49-0"></span>**9.2.3 Log and Trace**

*Short Name:* log *Category:* Runtime *Daemon-based:* No

*Name:* Log and Trace

**9.2.3.1 Defined interfaces**

*Name:* Logger

*Operations:*

*Technology:* Native interface *Usage:* Public API

«aapAPI,aapNativeInterf... Log and Trace::Logger

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

[\(\).](#page-50-2)

*Responsibilities:* [Log and Trace](#page-49-1) provides functionality to build and log messages of different severity. An

example to a network, a serial bus, the console, and to non-volatile storage.

The entry point to the Log and Trace framework is the [CreateLogger\(\)](#page-50-0) operation that constructs a new [Logger](#page-49-2) context. Afterwards, new messages can be constructed using the [LogStream](#page-50-1) that is returned by the operations in [Logger,](#page-49-2) for example [LogInfo](#page-50-2)

Adaptive Application

«aapAPI,aapNativeInt... Log and Trace

«use» «use» «use»

«aapAPI,aapNativeInterface» Log and Trace::LogStream

+ Flush(): void + operator<<(): void + WithLocation(): void

+ Arg() + BinFormat() + CreateLogger(): Logger + HexFormat() + remoteClientState()

«aapFunctionalCluster» Log and Trace

<span id="page-49-2"></span>**Figure 9.15: Interfaces of Log and Trace**

*Description:* This interface represents a logger context. The logging framework defines contexts which can be

5

50 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

automatically de-registered during process shutdown phase.

seen as logger instances within one application process or process scope. A context will be automatically registered against the Logging back-end during creation phase, as well as

Log Logs a message modeled in the Manifest. LogDebug Creates a [LogStream](#page-50-1) object with Debug severity.

LogError Creates a [LogStream](#page-50-1) object with Error severity.

IsEnabled Check if the provided log level is enabled in the current configured log level.

<span id="page-49-1"></span>[Adaptive Application](#page-20-5) can be configured to forward log messages to various sinks, for

Architecture

value and an optional name and unit of the value.

are represented in 2's complement. The number of represented digits depends on the overloaded

Negatives are represented in 2's complement. The number of represented digits depends on the

message stream. Calling this operation is only necessary if the [LogStream](#page-50-1) is intended to be reused

4

*Description:* This interface provides access to the logging framework and utility operations to control the format

*Description:* This interface provides functionality to construct a single log message by appending data using

of value printed to the log output.

*Name:* LogOperations *Technology:* Native interface *Usage:* Public API

*Name:* LogStream *Technology:* Native interface *Usage:* Public API

stream operators.

*Operations:*

*Operations:*

<span id="page-50-2"></span>LogFatal Creates a [LogStream](#page-50-1) object with Fatal severity. LogInfo Creates a [LogStream](#page-50-1) object with Info severity. LogVerbose Creates a [LogStream](#page-50-1) object with Verbose severity. LogWarn Creates a [LogStream](#page-50-1) object with Warn severity. WithLevel Creates a [LogStream](#page-50-1) object with the provided log level.

Arg Create a wrapper object. The wrapper object holds a

BinFormat Conversion of an integer into a binary value. Negatives

<span id="page-50-0"></span>CreateLogger Creates a [Logger](#page-49-2) object, holding the context which is

HexFormat Conversion of an integer into a hexadecimal value.

<span id="page-50-1"></span>remoteClientState Fetches the connection state from the DLT back-end of

Flush Sends out the current log buffer and initiates a new

operator<< Writes a value into the log message. Several overloads

WithLocation Add source file location into the message.

51 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

within the same scope.

exist to control the output format.

parameter type length.

registered in the logging framework.

overloaded parameter type length.

a possibly available remote client.

Architecture

«aapAPI,aapNativeInterface» Logger

«use» «use» «use»

«aapFunctionalClust... Time Synchronization daemon-based

«aapFunctionalClust... Platform Health Management daemon-based

«aapFunctionalCluster» Intrusion Detection System Manager daemon-based

«aapFunctionalCluster» Vehicle Update and Configuration Management

«use»

daemon-based

**Figure 9.16: Users of the Log and Trace interfaces**

[Network Management](#page-62-1)

[Raw Data Stream](#page-59-1) [State Management](#page-43-1) [Time Synchronization](#page-64-1)

**Table 9.5: Interfaces provided by Log and Trace to other Functional Clusters**

52 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Persistency](#page-70-1)

[Communication Management](#page-56-2) [Diagnostic Management](#page-125-2) [Execution Management](#page-39-2)

[Platform Health Management](#page-108-1)

[Intrusion Detection System Manager](#page-102-1)

[Update and Configuration Management](#page-112-2)

[Vehicle Update and Configuration Management](#page-118-1)

«aapFunctionalClust... Network Management

«use» «use» «use»

**9.2.3.2 Provided interfaces**

«aapFunctionalClust... Diagnostic Management daemon-based

«aapFunctionalClust... State Management daemon-based

«use» «use» «use»

*Interface Requiring functional clusters*

«aapFunctionalClust... Execution Management daemon-based

«aapFunctionalClust... Log and Trace

[Logger](#page-49-2)

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

Architecture

AUTOSAR AP R23-11

«aapFunctionalClust... Persistency

«aapFunctionalCluster» Communication Management daemon-based

> «aapFunctionalCluster» Update and Configuration Management

«use»

daemon-based

«aapInternal» Non-volatile Storage

«aapFunctionalCluster» Log and Trace

**Figure 9.17: Interfaces required by LogAndTrace**

modeled messages from the Manifests.

that are associated with log messages.

non-volatile storage, e.g., a file in a filesystem.

ManifestAccessor [Log and Trace](#page-49-1) shall use this interface to read information about

Non-volatile Storage [Log and Trace](#page-49-1) should use this interface to write log messages to a

TCP/IP Stack [Log and Trace](#page-49-1) shall use this interface to write log messages to an IP-based network stream.

<span id="page-52-1"></span>**Table 9.6: Interfaces required by Log and Trace**

*Responsibilities:* [Core](#page-52-1) provides functionality for initialization and de-initialization of the AUTOSAR Runtime for Adaptive Applications as well as termination of Processes.

53 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapInternal» TCP/IP Stack

«use» «use» «use»

Operating System

[Log and Trace](#page-49-1) shall use this interface to determine the timestamps

«aapFunctionalCluster»

«aapAPI,aapPortInterface» Time Synchronization::SynchronizedTimeBaseConsumer

«aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

Time Synchronization daemon-based

*Interface Purpose*

[Time Synchronization:](#page-64-1)[:SynchronizedTimeBase](#page-67-0)

[Consumer](#page-67-0)

<span id="page-52-0"></span>**9.2.4 Core**

*Name:* Core *Short Name:* core *Category:* Runtime *Daemon-based:* No

+ GetCurrentTime() + GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

**9.2.3.3 Required interfaces**

Architecture

Adaptive Runtime for Applications. After this call, no interaction with the AUTOSAR Adaptive Runtime for

Adaptive Runtime for Applications. Prior to this call, no interaction with the AUTOSAR Adaptive Runtime for

«aapFunctionalCluster» Core

**Figure 9.18: Interfaces of Core**

The AUTOSAR Adaptive Platform for Applications needs to be initialized by an application before it is used (using [Initialize\(\)\)](#page-53-0) and de-initialized after it is no longer used

*Description:* This interface provides global initialization and shutdown functions that initialize respectively

The AUTOSAR Adaptive Platform for Applications provides an explicit abnormal termi-

54 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Description:* This interface provides operation for abnormal termination of processes.

<span id="page-53-1"></span>de-initialize data structures and threads of the AUTOSAR Runtime for Adaptive Applications. Deinitialize Destroy all data structures and threads of the AUTOSAR

<span id="page-53-0"></span>Initialize Initializes data structures and threads of the AUTOSAR

<span id="page-53-2"></span>Abort Abort the current process. This function will never return to its caller.

the previously installed one.

SetAbortHandler Set a custom global abort handler function and return

Applications is possible.

Applications is possible.

+ Abort() + SetAbortHandler()

«aapAPI,aapNativeInterface» Core

«aapAPI,aapNativeInterf... Core

+ Deinitialize() + Initialize()

**9.2.4.1.1 Interfaces for initialization and de-initialization**

**9.2.4.1 Defined interfaces**

(using [Deinitialize\(\)\)](#page-53-1).

*Operations:*

*Operations:*

*Name:* InitAndShutdown *Technology:* Native interface *Usage:* Public API

nation facility using [Abort\(\).](#page-53-2)

*Name:* ProcessTermination *Technology:* Native interface *Usage:* Public API

**9.2.4.1.2 Interfaces for process termination**

Architecture

**9.2.4.2 Provided interfaces**

**9.2.4.3 Required interfaces**

[Core](#page-52-1) currently requires no interfaces.

<span id="page-54-0"></span>**9.2.5 Operating System Interface**

*Name:* Operating System Interface

*Short Name:* n/a *Category:* Runtime *Daemon-based:* No

**9.2.5.1 Defined interfaces**

[Core](#page-52-1) currently provides no interfaces to other Functional Clusters.

*Responsibilities:* The [Operating System Interface](#page-54-1) provides functionality for implementing multi-threaded

by [Execution Management](#page-39-2) via interfaces that are implementation specific.

libraries of the programming language (e.g. Standard C++ Library).

«aapFunctionalCluster» Operating System Interface

**Figure 9.19: Interfaces defined by Operating System Interface**

55 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapNativeInterface» OperatingSystemInterface

«use»

Adaptive Application

functions are provided as well but no file system APIs.

<span id="page-54-1"></span>real-time embedded applications and corresponds to the POSIX PSE51 profile. That profile provides support to create Threads that may be executed in parallel on modern multi-core processors and to control their properties such as stack memory or their scheduling. In addition, primitives for shared resource access are provided such as Semaphores or memory locking. Asynchronous (real-time) signals and message passing enable inter-process communication. High resolution timers and clocks are provided to control real-time behavior precisely. Some input/output

POSIX PSE51 and the [Operating System Interface](#page-54-1) do not provide any means to execute and control Processes. Processes (of the AUTOSAR Adaptive Platform) are entirely controlled

Note that a typical AUTOSAR Adaptive Platform stack will not provide an actual implementation of the [Operating System Interface](#page-54-1) because all functionality is already provided by standard

Architecture

<span id="page-55-0"></span>*Name:* OperatingSystemInterface

*Description:* This interface represents the POSIX PSE51 profile API. The API is not detailed in this document.

«aapFunctionalCluster» Communication Management

daemon-based

*Interface Requiring functional clusters* [OperatingSystemInterface](#page-55-0) [Communication Management](#page-56-2)

«aapFunctionalCluster» Operating System Interface

**Figure 9.20: Users of the OperatingSystemInterface interfaces**

**Table 9.7: Interfaces provided by Operating System Interface to other Functional Clus-**

«aapFunctionalCluster» Operating System Interface

«aapInternal» Single-Process POSIX API

«use»

Operating System

**Figure 9.21: Interfaces required by Operating System Interface**

56 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapNativeInterface» OperatingSystemInterface

«use»

*Technology:* Native interface *Usage:* Public API

**9.2.5.2 Provided interfaces**

**9.2.5.3 Required interfaces**

**ters**

Architecture

functionality of the POSIX PSE51 profile, e.g. Threads. Usually the whole POSIX PSE51 profile API will already be provided by the underlying operating system. In this case, the [Operating System](#page-54-1) [Interface](#page-54-1) will not have an implementation in the Adaptive Platform

*Interface Purpose*

<span id="page-56-0"></span>**9.3 Communication**

daemon-based

*Short Name:* com

*Daemon-based:* Yes

*Category:* Communication

**9.3.1.1 Defined interfaces**

this document.

«aapFunctionalCluster» Communication Management

<span id="page-56-1"></span>**9.3.1 Communication Management**

*Name:* Communication Management

Single-Process POSIX API [Operating System Interface](#page-54-1) uses this interface to provide the

**Table 9.8: Interfaces required by Operating System Interface**

**Figure 9.22: Functional Clusters in category Communication**

*Responsibilities:* [Communication Management](#page-56-2) is responsible for all levels of service-oriented communication

The interfaces of [Communication Management](#page-56-2) are categorized into interfaces for SecOC (see Section [9.3.1.1.1\)](#page-57-0), and interfaces freshness value management (see Section [9.3.1.1.2\)](#page-58-1). Please note that a implementation of [Communication Management](#page-56-2) will generate additional interfaces for each modeled Service, e.g. a Proxy and a Skeleton interface. However, these generated interfaces are currently not covered in

57 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

providers and respective proxies for service consumers.

<span id="page-56-2"></span>between applications in a distributed real-time embedded environment. That is, intra-process communication, inter-process communication and inter-machine communication. The latter is also possible with AUTOSAR Classic Platforms and third-party platforms. Communication paths can be established at design-, start-up-, and run-time. [Communication Management](#page-56-2) consists of a generic part that handles brokering and configuration as well as generated skeletons for service

«aapFunctionalCluster» Network Management

stack.

«aapFunctionalCluster» Raw Data Stream

Architecture

AUTOSAR AP R23-11

«aapFunctionalCluster» Time Synchronization

daemon-based

«aapAraComServiceInterface,aapA... VerificationStatus «aapAccessControlled, aapServiceE...

«aapProvidedPort»

accept or to drop a message with or without performing the verification of authenticator or independent of the authenticator verification result, and to force a specific result allowing additional fault handling in the

accept or to drop a message with or without performing the verification of authenticator or independent of the authenticator verification result, and to force a specific result allowing additional fault handling in the

«use» «aapRequiredPort»

+ VerificationStatus

<span id="page-57-0"></span>**9.3.1.1.1 Interfaces for SecOC**

«aapAraComServiceInterface,aapAPI» VerificationStatusConfigurationByDataId «aapAccessControlled, aapServiceMeth...

«aapProvidedPort»

*Name:* VerificationStatusConfigurationByDataId

*Name:* VerificationStatusConfigurationByFreshnessId

*Technology:* ara::com service interface

*Technology:* ara::com service interface

«use» «aapRequiredPort»

daemon-based

*Name:* VerificationStatus *Technology:* ara::com service interface

*Usage:* Public API

*Usage:* Public API

*Usage:* Public API

+ VerifyStatusOverride()

«aapFunctionalCluster» Communication Management

**Figure 9.23: Interfaces for SecOC**

+ VerifyStatusOverride()

*Description:* This interface provides an event to informed about the verification status of messages.

*Description:* This interface provides functionality to control the verification status of messages.

*Description:* This interface provides functionality to control the verification status of messages.

*Operations:* VerifyStatusOverride This service method provides the ability to force to

58 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Events:* VerificationStatus This event is fired for each verification and holds the

*Operations:* VerifyStatusOverride This service method provides the ability to force to

verification status.

application.

application.

«aapAraComServiceInterface,aapAPI» VerificationStatusConfigurationByFreshnessId «aapAccessControlled, aapServiceMethod»

«use» «aapRequiredPort»

«aapProvidedPort»

Adaptive Application

Architecture

<span id="page-58-1"></span>**9.3.1.1.2 Interfaces for freshness value management**

*Name:* FVM

*Operations:*

*Technology:* Native interface *Usage:* Platform extension

**9.3.1.2 Provided interfaces**

tional Clusters.

«aapFunctionalCluster» Communication Management

«use»

<span id="page-58-0"></span>**Figure 9.24: Interfaces for freshness value management**

GetRxFreshness Obtain the current freshness value for received messages. GetTxFreshness Obtain the current freshness value for transmitted messages.

Initialize Initializes freshness value manager plugin

[Communication Management](#page-56-2) currently provides no interfaces to other Func-

59 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

implementation.

«aapNativeInterface,aapPlatformExtension» FVM

daemon-based

*Description:* This interface provides functionality for freshness value management.

+ GetRxFreshness() + GetTxFreshness() + Initialize()

Architecture

«aapInternal» TCP/IP Stack

Operating System

«aapFunctionalCluster» Communication Management

«use» «use» «use» «use»

Registry «aapFunctionalClust...

**Figure 9.25: Interfaces required by Communication Management**

ManifestAccessor [Communication Management](#page-56-2) shall use this interface to read service

TCP/IP Stack [Communication Management](#page-56-2) shall use this interface to establish and

[Communication Management:](#page-56-2)[:FVM](#page-58-0) [Communication Management](#page-56-2) shall use this interface to get freshness

[Cryptography:](#page-78-1)[:CryptoStack](#page-78-2) This interface may be used e.g., to establish encrypted connections and

standardized messages.

**Table 9.9: Interfaces required by Communication Management**

*Responsibilities:* [Raw Data Stream](#page-59-1) is responsible for raw communication between applications in a distributed

60 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-59-1"></span>real-time embedded environment.

values.

events. [Log and Trace:](#page-49-1)[:Logger](#page-49-2) [Communication Management](#page-56-2) shall use this interface to log

information from the Manifests.

generate / verify checksums (MAC).

control TCP/IP-based network connections.

control Threads used by the implementation.

[Communication Management](#page-56-2) may use this interface to report security

[Communication Management](#page-56-2) should use this interface to create and

Cryptography daemon-based

«aapAPI,aapNativeInterf... CryptoStack

«aapInternal,aapNativeInte... ManifestAccessor

**9.3.1.3 Required interfaces**

daemon-based

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapFunctionalClust... Log and Trace

*Interface Purpose*

[Intrusion Detection System Manager:](#page-102-1)[:Event](#page-103-0)

[Operating System Interface:](#page-54-1)[:OperatingSystem](#page-55-0)

<span id="page-59-0"></span>**9.3.2 Raw Data Stream**

*Short Name:* rds

*Daemon-based:* No

*Name:* Raw Data Stream

*Category:* Communication

[Reporter](#page-103-0)

[Interface](#page-55-0)

«aapAPI,aapNativeInterf... Logger

Architecture

«aapAPI,aapPortInterface» RawDataStreamServer

«use» «aapRequiredPort»

+ ReadData() + Shutdown() + WaitForConnection() + WriteData()

Adaptive Application

«aapFunctionalCluster» Raw Data Stream

**Figure 9.26: Interfaces for raw data streams**

*Description:* This interface provides functionality for a client reading and writing binary data streams over a

*Description:* This interface provides functionality for a server reading and writing binary data streams over a

*Operations:* ReadData Requests to read a number of bytes of data from the

5

61 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Connect Sets up a socket connection for the raw data stream

the TCP server. ReadData Requests to read a number of bytes of data from the

the instance. Shutdown Closes the socket connection for the raw data stream

down.

WriteData Requests to write of a number of bytes to the socket

instance.

the instance.

defined by the instance, and establish a connection to

socket connection for the raw data stream defined by

defined by the instance. Both, the receiving and the sending part of the socket connection shall be shut

connection for the raw data stream defined by the

socket connection for the raw data stream defined by

**9.3.2.1 Defined interfaces**

*Name:* RawDataStreamClient

*Name:* RawDataStreamServer

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

«aapAPI,aapPortInterface» RawDataStreamClient

«use» «aapRequiredPort»

+ Connect() + ReadData() + Shutdown() + WriteData()

RawDataStreamClientInterface

RawDataStreamServerInterface

network connection.

network connection.

Architecture

defined by the instance. Both the receiving and the sending part of the socket connection shall be shut

RawDataStreamServer instance for incoming

connection for the raw data stream defined by the

«aapInternal» TCP/IP Stack

Operating System

4

WaitForConnection Initializes the socket and prepare the

[Raw Data Stream](#page-59-1) currently provides no interfaces to other Functional Clus-

«aapFunctionalCluster» Raw Data Stream

«use» «use» «use» «use»

Registry «aapFunctionalClust...

ManifestAccessor [Raw Data Stream](#page-59-1) uses this interface to read information from the Manifest. TCP/IP Stack [Raw Data Stream](#page-59-1) uses this interface to establish and control TCP/

[Cryptography:](#page-78-1)[:CryptoStack](#page-78-2) This interface may be used to establish encrypted connections. [Log and Trace:](#page-49-1)[:Logger](#page-49-2) [Raw Data Stream](#page-59-1) uses this interface to log standardized messages. **Table 9.10: Interfaces required by Raw Data Stream**

**Figure 9.27: Interfaces required by Raw Data Stream**

IP-based network connections.

62 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Cryptography daemon-based

«aapAPI,aapNativeInterf... CryptoStack

**9.3.2.2 Provided interfaces**

**9.3.2.3 Required interfaces**

«aapFunctionalClust... Log and Trace

*Interface Purpose*

«aapAPI,aapNativeInterf... Logger

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

ters.

Shutdown Closes the socket connection for the raw data stream

connections. WriteData Requests to write of a number of bytes to the socket

> «aapInternal,aapNativeInte... ManifestAccessor

instance.

down.

Architecture

<span id="page-62-0"></span>**9.3.3 Network Management**

*Category:* Communication

**9.3.3.1 Defined interfaces**

*Name:* NetworkHandle *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

*Short Name:* nm

*Daemon-based:* No

*Name:* Network Management

*Responsibilities:* [Network Management](#page-62-1) provides functionality to request and query the network states for logical

«aapFunctionalCluster» State Management

«aapAPI,aapPortInterface» NetworkHandle

«use» «aapRequiredPort»

+ RegisterNetworkRequestedStateChangeNotifier() + RegisterNetworkStateChangeNotifier() + SetNetworkRequestedState()

+ UnregisterNetworkRequestedStateChangeNotifier() + UnregisterNetworkStateChangeNotifier()

> «aapFunctionalCluster» Network Management

<span id="page-62-2"></span>**Figure 9.28: Interfaces for time base providers**

*Description:* This interface provides information about network status of a NetworkHandle. This interface is

5

63 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

GetNetworkRequestedState Obtain the current network requested state, i.e. if the

or released. GetNetworkState Obtain the current network state, i.e. if the PNC / VLAN /

current registration.

PNC / VLAN / Physical Network is currently requested

Register a notifier function which is called if the current network requested state is changed (i.e. changed into FullCom or into NoCom). A maximum of one notifier can be registered. Every further registration overwrites the

Physical Network is currently active or not.

daemon-based

NetworkManagementPortInterface

RegisterNetworkRequestedState

ChangeNotifier

intended to be used by [State Management](#page-43-1) only.

+ GetNetworkRequestedState() + GetNetworkState()

<span id="page-62-1"></span>network handles, Such network handles can be mapped to physical or partial networks.

Architecture

network state is changed (i.e. changed into FullCom or

network requested state will request or release the PNC

Unregister a notifier function which is called if a current

4

«aapFunctionalCluster» State Management

«aapAPI,aapPortInterface» NetworkHandle

«use» «aapRequiredPort»

+ RegisterNetworkRequestedStateChangeNotifier() + RegisterNetworkStateChangeNotifier() + SetNetworkRequestedState()

+ UnregisterNetworkRequestedStateChangeNotifier() + UnregisterNetworkStateChangeNotifier()

> «aapFunctionalCluster» Network Management

**Figure 9.29: Users of Network Management interfaces**

**Table 9.11: Interfaces provided by Network Management to other Functional Clusters**

64 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

UnregisterNetworkRequestedState

daemon-based

*Interface Requiring functional clusters*

[NetworkHandle](#page-62-2) [State Management](#page-43-1)

+ GetNetworkRequestedState() + GetNetworkState()

ChangeNotifier

**9.3.3.2 Provided interfaces**

RegisterNetworkStateChangeNotifier Register a notifier function which is called if the current

into NoCom). SetNetworkRequestedState Set a new network requested state. Setting a new

UnregisterNetworkStateChangeNotifier Unregister a notifier function which is called if a current

/ VLAN / Physical Network.

network state is changed.

network requested state is changed.

Architecture

«aapFunctionalCluster» Network Management

«use» «use»

**Figure 9.30: Interfaces required by Network Management**

ManifestAccessor [Network Management](#page-62-1) shall use this interface to read information about

TCP/IP Stack [Network Management](#page-62-1) should use this interface to set and to determine

**Table 9.12: Interfaces required by Network Management**

[Log and Trace:](#page-49-1)[:Logger](#page-49-2) [Network Management](#page-62-1) shall use this interface to log standardized messages.

*Responsibilities:* [Time Synchronization](#page-64-1) provides synchronized time information in distributed applications.

the status of IP-based networks.

«aapAPI,aapNativeInterface» Log and Trace::Logger

«aapFunctionalCluster» Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapInternal» TCP/IP Stack

Operating System

NmNetworkHandles from the Manifests.

<span id="page-64-1"></span>Synchronized time information between different applications and/or Machines is of paramount importance when the correlation of different events across a distributed system is needed, either to

be able to track such events in time or to trigger them at an accurate point in time.

The interfaces of [Time Synchronization](#page-64-1) are categorized into interfaces for providing time information (see Section [9.3.4.1.1\)](#page-65-0) and interfaces for consuming time informa-

65 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

**9.3.3.3 Required interfaces**

*Interface Purpose*

<span id="page-64-0"></span>**9.3.4 Time Synchronization**

*Category:* Communication

**9.3.4.1 Defined interfaces**

tion (see Section [9.3.4.1.2\)](#page-66-0).

*Short Name:* tsync

*Daemon-based:* Yes

*Name:* Time Synchronization

Architecture

<span id="page-65-0"></span>**9.3.4.1.1 Interfaces for time base providers**

[Time Synchronization](#page-64-1) defines the [SynchronizedTimeBaseProvider](#page-65-1) and [Offset-](#page-66-1)[TimeBaseProvider](#page-66-1) interfaces to provide time information for a synchronized time base.

Adaptive Application

«aapPortInterface,aapAPI» Time Synchronization:: OffsetTimeBaseProvider

«use» «aapProvidedPort»

+ RegisterTimeValidationNotification()

+ UnregisterTimeValidationNotification()

+ GetCurrentTime() + GetRateCorrection() + GetUserData()

+ SetOffsetTime() + SetRateCorrection() + SetUserData()

GetCurrentTime Obtain the current time (regardless of the current sync status). GetRateCorrection Obtain the current rate deviation of the clock. GetUserData Get the user defined data of the time base.

RegisterTimeValidationNotification Used by time provider applications to receive time sync

UnregisterTimeValidationNotification Used by time provider applications to receive time sync parameters.

UpdateTime Set a new time value for the clock. The clock value is

happen in the next cycle.

<span id="page-65-2"></span>current registration. SetRateCorrection Set the rate correction that will be applied to time values. SetTime Set a new time value for the clock. Setting a new time

parameters. A maximum of one notifier can be registered. Every further registration overwrites the

only updated locally, transmission on the bus will

also triggers transmission on the bus.

«aapFunctionalCluster»

<span id="page-65-1"></span>**Figure 9.31: Interfaces for time base providers**

Time Synchronization daemon-based

SynchronizedTimeBaseProviderInterface

deviation, the current status and the received user data.

*Description:* Provides access to a synchronized time base. It allows to get the current time point, the rate

SetUserData Set the user data of the time base.

66 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» Time Synchronization:: SynchronizedTimeBaseProvider

«use» «aapProvidedPort»

+ RegisterTimeValidationNotification()

+ UnregisterTimeValidationNotification()

+ GetCurrentTime() + GetRateCorrection() + GetUserData()

+ SetRateCorrection() + SetTime() + SetUserData()

+ UpdateTime()

*Name:* SynchronizedTimeBaseProvider

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

Architecture

parameters. A maximum of one notifier can be registered. Every further registration overwrites the

time also triggers transmission on the bus.

«aapAPI,aapNativeInterface» Time Synchronization:: SynchronizedTimeBaseStatus + GetCreationTime() + GetLeapJump() + GetSynchronizationStatus() + GetUserData()

*Name:* OffsetTimeBaseProvider

<span id="page-66-1"></span>SynchronizedTimeBaseProviderInterface

current status and the received user data.

<span id="page-66-0"></span>**9.3.4.1.2 Interfaces for time base consumers**

+ GetCurrentTime() + GetRateDeviation()

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

is used to determine the status of a synchronized time base.

*Description:* Provides access to the offset time base. It allows to get the current time point, the rate deviation, the

SetUserData Set the user data of the time base.

[Time Synchronization](#page-64-1) defines the [SynchronizedTimeBaseConsumer](#page-67-0) interface to retrieve time information for a synchronized time base. [SynchronizedTimeBaseStatus](#page-67-1)

Adaptive Application

«aapRequiredPort» «use»

«aapFunctionalCluster»

**Figure 9.32: Interfaces for time base consumers**

67 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Time Synchronization daemon-based

«aapAPI,aapPortInterface» Time Synchronization:: SynchronizedTimeBaseConsumer

«use»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

GetCurrentTime Get the current time (regardless of the current sync status). GetRateCorrection Obtain the current rate deviation of the clock. GetUserData Get the user defined data of the time base.

RegisterTimeValidationNotification Used by time provider applications to receive time sync

SetOffsetTime Set a new offset time value for the clock. Setting a new

SetRateCorrection Set the rate correction that will be applied to time values.

UnregisterTimeValidationNotification Un-register the notifier to receive time sync parameters.

current registration.

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

Architecture

includes status flags, clock configuration and the actual

happened. A maximum of one notifier can be registered. Every further registration overwrites the current

Register a notifier function which is called if a new time precision snapshot is available. A maximum of one notifier can be registered. Every further registration

[Synchronization](#page-64-1) will not do any queuing. If needed

sync parameters. A maximum of one notifier can be registered. Every further registration overwrites the

flag is changed (i.e. synchronization state, time leap or

Un-register a notifier function which is called if a

Un-register a notifier function which is called if a new

is changed (i.e. synchronization state, time leap or userdata). A maximum of one notifier can be registered. Every further registration overwrites the current

Register a notifier function which is called if a synchronization state is changed. A maximum of one notifier can be registered. Every further registration

overwrites the current registration.

overwrites the current registration. [Time](#page-64-1)

it has to be done within the notifier.

synchronization state is changed.

time precision snapshot is available.

time value of the created status object.

*Name:* SynchronizedTimeBaseConsumer

Notifier

Notifier

Notifier

Notifier

*Name:* SynchronizedTimeBaseStatus

*Technology:* Native interface *Usage:* Public API

<span id="page-67-0"></span>SynchronizedTimeBaseConsumerInterface

RegisterSynchronizationStateChange

RegisterTimePrecisionMeasurement

UnregisterSynchronizationStateChange

UnregisterTimePrecisionMeasurement

*Description:* Represents a snapshot of a time point including its states.

deviation, the current status and the received user data.

*Description:* Provides access to the synchronized time base. It allows to get the current time point, the rate

<span id="page-67-2"></span>GetCurrentTime Obtain the current time (regardless of the current sync status). GetRateDeviation Obtain the current rate deviation of the clock.

GetTimeWithStatus Obtain a snapshot of the current state of the clock. This

<span id="page-67-3"></span>RegisterStatusChangeNotifier Register a notifier function which is called if a status flag

registration.

RegisterTimeLeapNotifier Register a notifier function which is called if a time leap

registration.

RegisterTimeValidationNotification Used by time consumer applications to receive time

<span id="page-67-4"></span>UnregisterStatusChangeNotifier Un-register a notifier function which is called if a status

userdata).

UnregisterTimeLeapNotifier Un-register a notifier function which is called if a time leap happened.

<span id="page-67-1"></span>UnregisterTimeValidationNotification Un-register a notifier function for receiving time sync parameters.

5

68 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

current registration.

*Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

Architecture

until the previous object creation is included.

«aapFunctionalCluster» Vehicle Update and Configuration Management

> «use» «aapRequiredPort»

daemon-based

4 GetCreationTime Obtain the creation time of this object.

> «aapFunctionalCluster» Persistency

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

daemon-based

«aapFunctionalCluster» Time Synchronization

**Figure 9.33: Users of Time Synchronization interfaces**

**Table 9.13: Interfaces provided by Time Synchronization to other Functional Clusters**

69 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Log and Trace](#page-49-1) [Persistency](#page-70-1)

[Intrusion Detection System Manager](#page-102-1)

[Update and Configuration Management](#page-112-2)

[Vehicle Update and Configuration Management](#page-118-1)

*Operations:*

**9.3.4.2 Provided interfaces**

+ GetCurrentTime() + GetRateDeviation()

+ RegisterStatusChangeNotifier()

«use» «aapRequiredPort»

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

daemon-based

«aapFunctionalCluster» Intrusion Detection System Manager

> «use» «aapRequiredPort»

*Interface Requiring functional clusters*

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

«aapFunctionalCluster» Log and Trace

daemon-based

[SynchronizedTimeBaseConsumer](#page-67-0)

GetLeapJump Determine the direction of a leap jump. Only the jump

GetSynchronizationStatus Returns the synchronization state when the object was created.

> «aapFunctionalCluster» Update and Configuration Management

> > «use» «aapRequiredPort»

GetUserData Returns the user defined data of the time base.

Architecture

«aapAPI,aapPortInterface» Persistency::KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«aapFunctionalClust... Persistency

about TimeBaseResources as well as their providers and consumers

raw ethernet packets as required by the time synchronization protocol.

supervision of its daemon process by [Platform Health Management](#page-108-1)

received timestamp to enable a faster startup.

received timestamp to enable a faster startup.

**9.3.4.3 Required interfaces**

Operating System

*Interface Purpose*

<span id="page-69-0"></span>**9.4 Storage**

«aapInternal» Raw Socket API «aapFunctionalCluster»

«use» «use» «use»

«aapAPI,aapNativeInterf... Log and Trace::Logger

«aapFunctionalClust... Log and Trace

**Figure 9.34: Interfaces required by Time Synchronization**

ManifestAccessor [Time Synchronization](#page-64-1) shall use this interface to read information

from the Manifests. Raw Socket API [Time Synchronization](#page-64-1) should use this interface to send and receive

[Execution Management:](#page-39-2)[:ExecutionClient](#page-40-2) [Time Synchronization](#page-64-1) shall use this interface to report the state of its daemon process. [Log and Trace:](#page-49-1)[:Logger](#page-49-2) [Time Synchronization](#page-64-1) shall use this interface to log standardized messages. [Persistency:](#page-70-1)[:KeyValueStorageOperations](#page-73-1) [Time Synchronization](#page-64-1) should use this interface to persist the last

[Persistency:](#page-70-1)[:KeyValueStorage](#page-73-0) [Time Synchronization](#page-64-1) should use this interface to persist the last

**Table 9.14: Interfaces required by Time Synchronization**

«aapFunctionalCluster» Persistency

**Figure 9.35: Functional Clusters in category Storage**

70 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Platform Health Management:](#page-108-1)[:SupervisedEntity](#page-109-0) [Time Synchronization](#page-64-1) should use this interface to enable

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

Time Synchronization daemon-based

Architecture

*Responsibilities:* [Persistency](#page-70-1) provides functionality to store and retrieve information to/from non-volatile storage

[Persistency](#page-70-1) provides statistics, for example, the used storage space.

The interfaces of [Persistency](#page-70-1) are categorized into interfaces for file access (see Section [9.4.1.1.1\)](#page-70-2), interfaces for a key-value-based data access (see Section [9.4.1.1.2\)](#page-72-0) and interfaces for general management of persistent data (see Section [9.4.1.1.3\)](#page-73-2).

[Persistency](#page-70-1) provides read and write access to plain files by means of a [FileStor](#page-71-0)[age](#page-71-0) (cf. Figure [9.36\)](#page-70-3). A [FileStorage](#page-71-0) has to be opened using [OpenFileStorage\(\).](#page-71-1) A

Adaptive Application

«use» «use» «use» «use»

«aapAPI,aapNativeInterface» Persistency::ReadAccessor

«aapAPI,aapNativeInterface» Persistency::ReadWriteAccessor

+ operator<<() + SetFileSize() + SyncToFile() + WriteBinary() + WriteText()

+ GetByte() + GetChar() + GetPosition() + GetSize() + IsEof() + MovePosition() + PeekByte() + PeekChar() + ReadBinary() + ReadLine() + ReadText() + SetPosition()

<span id="page-70-3"></span>«aapFunctionalCluster» Persistency

**Figure 9.36: Interfaces for file storage**

71 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[FileStorage](#page-71-0) then provides access to several files using their name.

«aapAPI,aapPortInterface» Persistency::FileStorage

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

Persistent data is always private to one Process and is persisted across boot and ignition cycles. There is no mechanism available to share data between different Processes using [Persistency](#page-70-1) to prevent a second path of data exchange besides [Communication Management](#page-56-2). However, [Persistency](#page-70-1) supports concurrent access from multiple threads of the same application running in

[Persistency](#page-70-1) offers integrity of the stored data and provides error detection and correction schemes. [Persistency](#page-70-1) also offers confidentiality of the stored data using encryption.

<span id="page-70-0"></span>**9.4.1 Persistency**

*Short Name:* per *Category:* Storage *Daemon-based:* No

*Name:* Persistency

**9.4.1.1 Defined interfaces**

«aapAPI,aapNativeInterface» Persistency + GetCurrentFileStorageSize() + OpenFileStorage(): FileStorage + RecoverAllFiles() + ResetAllFiles()

<span id="page-70-2"></span>**9.4.1.1.1 Interfaces for file storage**

<span id="page-70-1"></span>of a Machine.

the context of the same Process.

Architecture

*Name:* FileStorageOperations *Technology:* Native interface *Usage:* Public API

*Name:* FileStorage *Technology:* Port interface

*Usage:* Public API

*Name:* ReadAccessor *Technology:* Native interface *Usage:* Public API

*Generated:* No

*Operations:*

*Meta-model interface type:*

*Operations:*

*Operations:*

*Description:* This interface provides functions to open and manage [FileStorages](#page-71-0).

PersistencyFileStorageInterface

*Description:* This interface provides functions to read text and binary data from a file.

*Description:* This interface provides functions to open and manage files.

<span id="page-71-1"></span>OpenFileStorage Opens a [FileStorage.](#page-71-0)

<span id="page-71-7"></span><span id="page-71-2"></span>GetCurrentFileStorageSize Returns the space in bytes currently occupied by a [FileStorage.](#page-71-0)

RecoverAllFiles Recovers a [FileStorage](#page-71-0) including all files.

<span id="page-71-0"></span>ResetAllFiles Resets a [FileStorage](#page-71-0) including all files.

DeleteFile Deletes a file from this [FileStorage.](#page-71-0) FileExists Checks if a file exists in this [FileStorage.](#page-71-0)

GetAllFileNames Returns a list of all currently available files of this [FileStorage.](#page-71-0) GetCurrentFileSize Returns the space in bytes currently occupied by the

GetFileInfo Returns additional information on a file of this

<span id="page-71-4"></span>OpenFileReadOnly Opens a file of this [FileStorage](#page-71-0) for reading.

<span id="page-71-6"></span>OpenFileWriteOnly Opens a file of this [FileStorage](#page-71-0) for writing. RecoverFile Recovers a file of this [FileStorage.](#page-71-0)

[FileStorage.](#page-71-0)

<span id="page-71-5"></span>OpenFileReadWrite Opens a file of this [FileStorage](#page-71-0) for reading and writing.

<span id="page-71-3"></span>ResetFile Resets a file of this [FileStorage](#page-71-0) to its initial content.

GetByte Returns the byte at the current position of the file,

PeekByte Returns the byte at the current position of the file.

GetSize Returns the current size of a file in bytes. IsEof Checks if the current position is at end of file. MovePosition Moves the current position in the file relative to the origin.

5

72 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

GetChar Returns the character at the current position of the file,

GetPosition Returns the current position relative to the beginning of the file.

advancing the current position.

advancing the current position.

content of a file of this [FileStorage.](#page-71-0)

Architecture

4

*Description:* This interface provides functions to read and write text and binary data from / to a file.

WriteBinary Writes binary data to the file. WriteText Writes a string to the file.

[Persistency](#page-70-1) provides read and write access to data structured as key-value pairs by means of the [KeyValueStorage](#page-73-0) API (cf. Figure [9.37\)](#page-72-1). A [KeyValueStorage](#page-73-0) has to be created by calling [OpenKeyValueStorage\(\).](#page-73-3) A [KeyValueStorage](#page-73-0) then provides access to data stored for individual keys using the [GetValue\(\)](#page-73-4) and [SetValue\(\)](#page-73-5) operations.

Adaptive Application

«use» «use»

<span id="page-72-1"></span>«aapFunctionalCluster» Persistency

**Figure 9.37: Interfaces for key-value-based data storage**

73 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapNativeInterface» Persistency + GetCurrentKeyValueStorageSize() + OpenKeyValueStorage(): KeyValueStorage

+ RecoverKeyValueStorage() + ResetKeyValueStorage()

operator<< Writes a String to the file.

*Name:* ReadWriteAccessor *Technology:* Native interface *Usage:* Public API

<span id="page-72-0"></span>**9.4.1.1.2 Interfaces for key-value storage**

*Operations:*

PeekChar Returns the character at the current position of the file. ReadBinary Reads all remaining bytes into a Vector of Byte, starting

ReadLine Reads a complete line of characters into a String,

ReadText Reads all remaining characters into a String, starting

<span id="page-72-2"></span>SetPosition Sets the current position relative to the beginning of the file.

SetFileSize Reduces the size of the file to 'size', effectively removing

physical storage.

«aapAPI,aapPortInterface» Persistency::KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

SyncToFile Triggers flushing of the current file content to the

from the current position.

from the current position.

advancing the current position accordingly.

the current content of the file beyond this size.

Architecture

[KeyValueStorage](#page-73-0) an re-reads them from the physical

*Name:* KeyValueStorageOperations

*Description:* This interface provides functions to open and manage [KeyValueStorages](#page-73-0).

PersistencyKeyValueStorageInterface

*Description:* This interface provides functions to access values associated with keys.

<span id="page-73-2"></span>**9.4.1.1.3 Interfaces for general persistency handling**

<span id="page-73-7"></span><span id="page-73-1"></span>GetCurrentKeyValueStorageSize Returns the space in bytes currently occupied by a

<span id="page-73-0"></span>ResetKeyValueStorage Resets a [KeyValueStorage](#page-73-0) to the initial state.

DiscardPendingChanges Discards changed key-value pairs of the

<span id="page-73-4"></span>GetValue Returns the value assigned to a key of this

KeyExists Checks if a key exists in this [KeyValueStorage.](#page-73-0) RecoverKey Recovers a single key of this [KeyValueStorage.](#page-73-0) RemoveAllKeys Removes all keys and associated values from this

RemoveKey Removes a key and the associated value from this

<span id="page-73-6"></span>SyncToStorage Triggers flushing of changed key-value pairs of the

<span id="page-73-5"></span>SetValue Stores a key in this [KeyValueStorage.](#page-73-0)

[Persistency](#page-70-1) provides operations for handling and recovery of persistent data of a

74 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

storage. GetAllKeys Returns a list of all currently available keys of this

[KeyValueStorage.](#page-73-0)

[KeyValueStorage.](#page-73-0)

[KeyValueStorage.](#page-73-0)

[KeyValueStorage.](#page-73-0) ResetKey Resets a key of this [KeyValueStorage](#page-73-0) to its initial value.

[KeyValueStorage](#page-73-0) to the physical storage.

<span id="page-73-3"></span>OpenKeyValueStorage Opens a [KeyValueStorage.](#page-73-0) RecoverKeyValueStorage Recovers a [KeyValueStorage.](#page-73-0)

[KeyValueStorage.](#page-73-0)

*Technology:* Native interface *Usage:* Public API

*Name:* KeyValueStorage *Technology:* Port interface

*Generated:* No

*Usage:* Public API

Process (cf. Figure [9.38\)](#page-74-0).

*Operations:*

*Meta-model interface type:*

*Operations:*

Architecture

<span id="page-74-0"></span>«aapFunctionalCluster» Persistency

<span id="page-74-2"></span>**Figure 9.38: Interfaces for general persistency handling**

[Persistency](#page-70-1) provides functionality to manage (install/update or reset to the initial state) [KeyValueStorages](#page-73-0) and [FileStorages](#page-71-0) during the installation/update process of applications and to cleanup any unused backup data afterwards (cf. Figure [9.39\)](#page-74-1).

Adaptive Application

«aapAPI,aapNativeInterface»

«use»

+ RegisterApplicationDataUpdateCallback()

+ CleanUpPersistency()

+ ResetPersistency() + UpdatePersistency()

> «aapFunctionalCluster» Persistency

<span id="page-74-1"></span>**Figure 9.39: Interfaces for installation and update of persistent data**

5

75 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Persistency](#page-70-1).

*Operations:* RegisterRecoveryReportCallback Register a recovery reporting callback with

*Name:* PersistencyHandlingOperations

*Name:* InstallationAndUpdateOperations

*Technology:* Native interface *Usage:* Public API

*Description:* This interface provides operations to manage persistent data.

**9.4.1.1.4 Installation and Update of Persistent Data**

*Technology:* Native interface *Usage:* Public API

«aapAPI,aapNativeInterface» + RegisterRecoveryReportCallback()

«use»

Adaptive Application

Architecture

[KeyValueStorages](#page-73-0) and [FileStorages](#page-71-0).

entirely removing their content.

new manifest was installed.

Registers an application data update callback with

4

«aapFunctionalCluster» Persistency

**Figure 9.40: Users of the FileStorage interfaces**

«aapAPI,aapPortInterface» Persistency::KeyValueStorage

«aapFunctionalCluster» Persistency

**Figure 9.41: Users of the KeyValueStorage interfaces**

76 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» Persistency::FileStorage

CleanUpPersistency Removes backup data and other unused data of all

ResetPersistency Resets all [FileStorages](#page-71-0) and [KeyValueStorages](#page-73-0) by

UpdatePersistency Updates all [FileStorages](#page-71-0) and [KeyValueStorages](#page-73-0) after a

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «use» «aapRequiredPort»

«aapFunctionalCluster» State Management

«use» «aapRequiredPort»

«aapFunctionalCluster» Update and Configuration Management

> «use» «aapRequiredPort»

daemon-based

daemon-based

[Persistency](#page-70-1).

*Description:* This interface provides functions to manage [KeyValueStorages](#page-73-0) and [FileStorages](#page-71-0) during the

installation/update process of applications.

«aapFunctionalClust... Diagnostic Management daemon-based

> «use» «aapRequiredPort»

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

«aapFunctionalCluster» Time Synchronization

«use»

daemon-based

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

RegisterApplicationDataUpdate

Callback

**9.4.1.2 Provided interfaces**

«aapFunctionalCluster» Diagnostic Management

> «use» «aapRequiredPort»

+ DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

daemon-based

*Operations:*

Architecture

*Interface Requiring functional clusters* [PersistencyHandlingOperations](#page-74-2) [Diagnostic Management](#page-125-2)

[FileStorageOperations](#page-71-2)

[FileStorage](#page-71-0)

[KeyValueStorage](#page-73-0)

[ReadAccessor](#page-71-3)

[ReadWriteAccessor](#page-72-2)

[KeyValueStorageOperations](#page-73-1)

[Diagnostic Management](#page-125-2)

[Diagnostic Management](#page-125-2) [State Management](#page-43-1) [Time Synchronization](#page-64-1)

[Diagnostic Management](#page-125-2)

[Diagnostic Management](#page-125-2) [Execution Management](#page-39-2) [State Management](#page-43-1) [Time Synchronization](#page-64-1)

[Diagnostic Management](#page-125-2)

[Diagnostic Management](#page-125-2)

**Table 9.15: Interfaces provided by Persistency to other Functional Clusters**

77 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Update and Configuration Management](#page-112-2)

[Update and Configuration Management](#page-112-2)

[Update and Configuration Management](#page-112-2)

[Update and Configuration Management](#page-112-2)

[Update and Configuration Management](#page-112-2)

[Update and Configuration Management](#page-112-2)

[Vehicle Update and Configuration Management](#page-118-1)

[Vehicle Update and Configuration Management](#page-118-1)

[Vehicle Update and Configuration Management](#page-118-1)

[Vehicle Update and Configuration Management](#page-118-1)

[Vehicle Update and Configuration Management](#page-118-1)

[Vehicle Update and Configuration Management](#page-118-1)

Architecture

«aapAPI,aapPortInterface» Time Synchronization::SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

+ GetCurrentTime() + GetRateDeviation()

daemon-based

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

provided by the underlying operating system, for example, a file system.

«aapFunctionalCluster» Firewall

[Persistency](#page-70-1) should use this interface to determine timestamps included in the meta-information of files, e.g., modification timestamp.

daemon-based

«aapFunctionalCluster» Persistency

«aapAPI,aapNativeInterf... Log and Trace::Logger

«aapFunctionalClust... Log and Trace

**Figure 9.42: Interfaces required by Persistency**

information from the Manifests.

ManifestAccessor [Persistency](#page-70-1) shall use this interface to read its configuration

Non-volatile Storage [Persistency](#page-70-1) uses this interface to access the non-volatile storage

[Cryptography:](#page-78-1)[:CryptoStack](#page-78-2) This interface may be used to ensure confidentiality and integrity of the persisted data. [Log and Trace:](#page-49-1)[:Logger](#page-49-2) [Persistency](#page-70-1) shall use this interface to log standardized messages.

**Table 9.16: Interfaces required by Persistency**

«aapFunctionalCluster» Intrusion Detection System Manager

**Figure 9.43: Functional Clusters in category Security**

78 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«use» «use»

**9.4.1.3 Required interfaces**

«aapInternal» Non-volatile Storage

«use»

Operating System

«aapAPI,aapNativeInterf... Cryptography::CryptoStack

«aapFunctionalClust... Cryptography daemon-based

*Interface Purpose*

«aapFunctionalCluster» Cryptography

daemon-based

[Time Synchronization:](#page-64-1)[:SynchronizedTimeBase](#page-67-0)

[Consumer](#page-67-0)

<span id="page-77-0"></span>**9.5 Security**

Architecture

*Responsibilities:* [Cryptography](#page-78-1) provides various cryptographic routines to ensure confidentiality of data, to ensure

The main entry point for using the [Cryptography](#page-78-1) API are the factory functions [Load-](#page-79-0)[CryptoProvider\(\)](#page-79-0) for using cryptographic routines, [LoadKeyStorageProvider\(\)](#page-79-1) for ac-

Adaptive Application

«use» «use» «use» «use»

«aapFunctionalCluster» Cryptography

**Figure 9.44: Common Interfaces of Cryptography**

79 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

cess to the key store, and [LoadX509Provider\(\)](#page-79-2) for X.509 certificate handling.

«aapAPI,aapNativeInt... IOInterface + GetAllowedUsage() + GetCapacity() + GetCryptoObjectType() + GetObjectId() + GetPayloadSize() + GetPrimitiveId() + GetTypeRestriction() + IsObjectExportable() + IsObjectSession() + IsValid() + IsVolatile() + IsWritable()

<span id="page-78-1"></span>integrity of data (e.g., using hashes), and auxiliary functions for example key management and random number generation. [Cryptography](#page-78-1) is designed to support encapsulation of

security-sensitive operations and decisions in a separate component, such as a Hardware Security Module (HSM). Additional protection of keys and key usage can be provided by constraining keys to particular usages (e.g., decrypt-only), or limiting the availability of keys to individual applications. Depending on application support, [Cryptography](#page-78-1) can also be used to protect session keys and intermediate secrets when processing cryptographic protocols such as TLS and SecOC.

> «aapAPI,aapNativeInt... Serializable + ExportPublicly()

«aapAPI,aapNativeInt... VolatileTrustedContainer + GetIOInterface()

<span id="page-78-0"></span>**9.5.1 Cryptography**

*Name:* Cryptography *Short Name:* crypto *Category:* Security *Daemon-based:* Yes

<span id="page-78-2"></span>**9.5.1.1 Defined interfaces**

**9.5.1.1.1 Common interfaces**

«aapAPI,aapNativeInterface» + GenerateRandomData() + GetSecureCounter() + LoadCryptoProvider() + LoadKeyStorageProvider() + LoadX509Provider()

daemon-based

Architecture

*Name:* EntryPoint *Technology:* Native interface *Usage:* Public API

*Name:* IOInterface *Technology:* Native interface *Usage:* Public API

*Name:* Serializable *Technology:* Native interface *Usage:* Public API

*Description:* Serializable object interface.

<span id="page-79-4"></span>*Name:* VolatileTrustedContainer *Technology:* Native interface *Usage:* Public API

*Operations:* ExportPublicly Serialize itself publicly.

*Description:* Interface for saving and loading of security objects.

*Operations:*

*Operations:*

*Description:* This interface provides the main entry points for using the [Cryptography](#page-78-1) API.

GenerateRandomData Generate random data of the requested size.

GetSecureCounter Get current value of 128 bit SecureCounter supported by the Crypto Stack.

<span id="page-79-0"></span>LoadCryptoProvider Factory that creates or returns existing single instance

GetAllowedUsage Return actual allowed key/seed usage flags defined by

IsObjectExportable Return the exportable attribute of an object stored to the container. IsObjectSession Return the session (or temporary) attribute of an object as set.

GetCapacity Return capacity of the underlying resource. GetCryptoObjectType Return the type of the object referenced by this [IOInterface.](#page-79-3) GetObjectId Return an ID of an object stored to this [IOInterface.](#page-79-3) GetPayloadSize Return size of an object payload stored in the underlying buffer.

GetPrimitiveId Get vendor specific ID of the primitive. GetTypeRestriction Return content type restriction.

IsValid Get whether the underlying [KeySlot](#page-95-1) is valid. IsVolatile Return volatility of the underlying buffer.

IsWritable Get whether the underlying [KeySlot](#page-95-1) is writable.

5

80 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

of the container.

<span id="page-79-1"></span>LoadKeyStorageProvider Factory that creates or returns an existing single

<span id="page-79-3"></span><span id="page-79-2"></span>LoadX509Provider Factory that creates or returns an existing single

of a specific [CryptoProvider.](#page-80-0)

instance of the [X509Provider.](#page-97-0)

instance of the [KeyStorageProvider.](#page-95-0)

the key slot prototype for this "Actor" and current content

Architecture

objects into this container.

«aapAPI,aapNativeInterface» CryptoContext + GetCryptoPrimitiveId() + IsInitialized() + MyProvider()

4

The [CryptoProvider](#page-80-0) interface provides access to various cryptographic routines. Each

Adaptive Application

«use» «use»

«aapFunctionalCluster» Cryptography

<span id="page-80-0"></span>**Figure 9.45: General Cryptography Interfaces**

5

81 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

*Name:* CryptoProvider *Technology:* Native interface *Usage:* Public API

of those routines is managed by specializations of the [CryptoContext](#page-82-0) interface.

«aapAPI,aapNativeInterface» CryptoProvider + AllocVolatileContainer() + ConvertToAlgId() + ConvertToAlgName() + CreateAuthCipherCtx() + CreateDecryptorPrivateCtx() + CreateEncryptorPublicCtx() + CreateHashDigest() + CreateHashFunctionCtx() + CreateKeyAgreementPrivateCtx() + CreateKeyDecapsulatorPrivateCtx() + CreateKeyDerivationFunctionCtx() + CreateKeyEncapsulatorPublicCtx() + CreateMessageAuthCodeCtx() + CreateMsgRecoveryPublicCtx() + CreateRandomGeneratorCtx() + CreateSigEncodePrivateCtx() + CreateSignature() + CreateSignerPrivateCtx() + CreateStreamCipherCtx() + CreateSymmetricBlockCipherCtx() + CreateSymmetricKeyWrapperCtx() + CreateVerifierPublicCtx() + ExportPublicObject() + ExportSecuredObject() + GeneratePrivateKey() + GenerateSeed() + GenerateSymmetricKey() + GetPayloadStorageSize() + GetSerializedSize() + ImportPublicObject() + ImportSecuredObject() + LoadObject() + LoadPrivateKey() + LoadPublicKey() + LoadSecretSeed() + LoadSymmetricKey()

*Operations:* GetIOInterface Retrieve the [IOInterface](#page-79-3) used for importing/exporting

*Description:* This interface is used for buffering [Cryptography](#page-78-1) API objects in RAM.

**9.5.1.1.2 General cryptography interfaces**

Architecture

correspondent vendor specific binary algorithm ID.

correspondent common name of the crypto algorithm.

components of a digital signature/MAC or authenticated

4 *Description:* This is a "factory" interface of all supported crypto primitives and a "trusted environment" for internal

> AllocVolatileContainer Allocate a [VolatileTrustedContainer](#page-79-4) according to directly specified capacity.

ConvertToAlgId Convert a common name of crypto algorithm to a

ConvertToAlgName Convert a vendor specific binary algorithm ID to a

CreateAuthCipherCtx Create a symmetric authenticated cipher context.

CreateHashDigest Construct signature object from directly provided

CreateKeyDecapsulatorPrivateCtx Create a key-decapsulator private key context of a key

CreateKeyEncapsulatorPublicCtx Create a key-encapsulator public key context of a key

CreateMessageAuthCodeCtx Create a symmetric message authentication code context. CreateMsgRecoveryPublicCtx Create a message recovery public key context. CreateRandomGeneratorCtx Create a random number generator context. CreateSigEncodePrivateCtx Create a signature encoding private key context. CreateSignature Construct a signature object from directly provided

CreateKeyAgreementPrivateCtx Create a key-agreement private key context.

CreateKeyDerivationFunctionCtx Create a key derivation function context.

CreateSignerPrivateCtx Create a signature private key context. CreateStreamCipherCtx Create a symmetric stream cipher context. CreateSymmetricBlockCipherCtx Create a symmetric block cipher context. CreateSymmetricKeyWrapperCtx Create a symmetric key-wrap algorithm context. CreateVerifierPublicCtx Create a signature verification public key context.

ExportSecuredObject Export a crypto object in a secure manner.

GeneratePrivateKey Allocate a new private key context of correspondent type

GenerateSeed Generate a random Secret Seed object of requested algorithm. GenerateSymmetricKey Allocate a new symmetric key object and fill it by a new

GetPayloadStorageSize Return minimally required capacity of a key slot for

GetSerializedSize Return required buffer size for serialization of an object in specific format.

ImportPublicObject Import publicly serialized object to a storage location. ImportSecuredObject Import securely serialized object to the persistent or volatile storage.

LoadObject Load any crypto object from the [IOInterface](#page-79-3) provided.

5

82 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

and generates the key value randomly.

randomly generated value.

saving of the object's payload.

ExportPublicObject Export publicly an object.

components of a hash digest.

encapsulation mechanism.

encapsulation mechanism.

encryption (AE/AEAD).

CreateDecryptorPrivateCtx Create a decryption private key context. CreateEncryptorPublicCtx Create an encryption public key context.

CreateHashFunctionCtx Create a hash function context.

communications between them.

*Operations:*

Architecture

4

*Description:* A common interface of a mutable cryptographic context, i.e. that is not bound to a single crypto

«aapFunctionalCluster» Cryptography

<span id="page-82-1"></span>**Figure 9.46: BlockService and CryptoContext Interfaces**

5

83 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

CryptoContext

Adaptive Application

«use» «use»

«aapAPI,aapNativeInterface» StreamCipherCtx + CountBytesInCache() + EstimateMaxInputSize() + EstimateRequiredCapacity()

daemon-based

*Description:* Extension meta-information service for block cipher contexts.

*Name:* BlockService *Technology:* Native interface *Usage:* Public API

+ FinishBytes() + GetBlockService() + GetTransformation() + IsBytewiseMode() + IsSeekableMode() + ProcessBlocks() + ProcessBytes() + Reset() + Seek() + SetKey() + Start()

*Name:* CryptoContext *Technology:* Native interface *Usage:* Public API

*Operations:*

<span id="page-82-0"></span>object.

**9.5.1.1.3 Cryptography context interfaces**

LoadPrivateKey Load a [PrivateKey](#page-94-0) from the [IOInterface](#page-79-3) provided. LoadPublicKey Load a [PublicKey](#page-94-1) from the [IOInterface](#page-79-3) provided. LoadSecretSeed Load a [SecretSeed](#page-93-0) from the [IOInterface](#page-79-3) provided. LoadSymmetricKey Load a [SymmetricKey](#page-94-2) from the [IOInterface](#page-79-3) provided.

GetCryptoPrimitiveId Returns a [CryptoPrimitiveId](#page-93-1) instance containing

IsInitialized Check if the crypto context is already initialized and ready to use.

MyProvider Get a reference to the [CryptoProvider](#page-80-0) of this context.

instance identification.

ExtensionService

«aapAPI,aapNativeInterface» BlockService + GetActualIvBitLength() + GetBlockSize() + GetIvSize() + IsValidIvSize()

Architecture

processed for filling of an output buffer without overflow.

which is enough for saving a result of input data

aligned to the block-size boundary).

context: Encrypt or Decrypt.

block-size boundary.

to the block-size boundary).

encryption/decryption gamma.

generation (depending from the primitive).

4

*Description:* Generalized stream cipher context interface covering all modes of operation.

*Operations:*

*Operations:*

*Name:* StreamCipherCtx *Technology:* Native interface *Usage:* Public API

GetActualIvBitLength Get the actual bit-length of an initialization vector loaded to the context.

GetBlockSize Get the block (or internal buffer) size of the base algorithm. GetIvSize Get default expected size of the initialization vector or nonce.

IsValidIvSize Verify validity of specific initialization vector length.

CountBytesInCache Count number of bytes now kept in the context cache. EstimateMaxInputSize Estimate maximal number of input bytes that may be

EstimateRequiredCapacity Estimate minimal required capacity of the output buffer,

processing. FinishBytes Process the final part of message (that may be not

GetTransformation Get the kind of transformation configured for this

IsBytewiseMode Check the operation mode for the byte-wise property. IsSeekableMode Check if the seek operation is supported in the current mode. ProcessBlocks Process initial parts of message aligned to the

ProcessBytes Process a non-final part of message (that is not aligned

Seek Set the position of the next byte within the stream of the

Start Initialize the context for a new data stream processing or

SetKey Set (deploy) a key to the stream cihper algorithm context.

GetBlockService Get the [BlockService](#page-82-1) instance.

Reset Clear the crypto context.

84 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

CryptoContext

«aapAPI,aapNativeInterface» SymmetricBlockCipherCtx + GetCryptoService() + GetTransformation() + ProcessBlock() + ProcessBlocks() + Reset() + SetKey()

GetBlockSize Get block (or internal buffer) size of the base algorithm. GetMaxInputSize Get maximum expected size of the input data block.

GetMaxOutputSize Get maximum possible size of the output data block.

ProcessBlock Encrypt an input block according to the encryptor configuration.

SetKey Set (deploy) a key to the decryptor private algorithm context.

ProcessBlock Decrypt an input block according to the decryptor configuration.

SetKey Set (deploy) a key to the decryptor private algorithm context.

«aapFunctionalCluster» Cryptography

<span id="page-84-0"></span>**Figure 9.47: CryptoService and CryptoContext Interfaces**

GetCryptoService Get the [CryptoService](#page-84-0) instance.

GetCryptoService Get the [CryptoService](#page-84-0) instance.

85 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Reset Clear the crypto context.

Reset Clear the crypto context.

CryptoContext

Adaptive Application

«use» «use» «use» «use»

«aapAPI,aapNativeInterface» DecryptorPrivateCtx + GetCryptoService() + ProcessBlock() + Reset() + SetKey()

*Description:* Extension meta-information service for cryptographic contexts.

*Description:* Asymmetric decryption private key context interface.

*Description:* Asymmetric decryption private key context interface.

CryptoContext

«aapAPI,aapNativeInterface» EncryptorPrivateCtx + GetCryptoService() + ProcessBlock() + Reset() + SetKey()

daemon-based

*Operations:*

*Operations:*

*Operations:*

*Name:* CryptoService *Technology:* Native interface *Usage:* Public API

*Name:* EncryptorPrivateCtx *Technology:* Native interface *Usage:* Public API

*Name:* DecryptorPrivateCtx *Technology:* Native interface *Usage:* Public API

Architecture

AUTOSAR AP R23-11

ExtensionService

«aapAPI,aapNativeInterface» CryptoService

+ GetBlockSize() + GetMaxInputSize() + GetMaxOutputSize()

*Name:* SymmetricBlockCipherCtx

CryptoContext

«aapAPI,aapNativeInterface» AuthCipherCtx

+ UpdateAssociatedData()

*Description:* Interface of a symmetric block cipher context with padding.

GetCryptoService Get the [CryptoService](#page-84-0) instance.

Reset Clear the crypto context.

Adaptive Application

«use» «use» «use» «use»

CryptoContext

«aapAPI,aapNativeInterface» HashFunctionCtx

+ Finish() + GetDigest() + GetDigestService() + Start() + Update()

*Description:* Extension meta-information service for digest producing contexts.

«aapFunctionalCluster» Cryptography

<span id="page-85-0"></span>**Figure 9.48: DigestService and CryptoContext Interfaces**

GetDigestSize Get the output digest size.

86 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Compare Compare the calculated digest against an expected value.

IsFinished Check current status of the stream processing: finished or not.

IsStarted Check current status of the stream processing: started or not.

GetTransformation Get the kind of transformation configured for this

ProcessBlock Process (encrypt / decrypt) an input block according to the configuration. ProcessBlocks Process (encrypt / decrypt) input blocks according to the configuration.

SetKey Set (deploy) a key to the symmetric algorithm context.

«aapAPI,aapNativeInterface» MessageAuthnCodeCtx

+ Check() + Finish() + GetDigest() + GetDigestService() + Reset() + SetKey() + Start() + Update()

context: Encrypt or Decrypt.

CryptoContext

*Technology:* Native interface *Usage:* Public API

daemon-based

*Operations:*

*Name:* DigestService *Technology:* Native interface *Usage:* Public API

+ Check() + GetDigest() + GetDigestService() + GetMaxAssociatedDataSize() + GetTransformation() + ProcessConfidentialData()

+ Reset() + SetKey() + Start()

*Operations:*

Architecture

AUTOSAR AP R23-11

BlockService

«aapAPI,aapNativeInterface» DigestService

+ Compare() + GetDigestSize() + IsFinished() + IsStarted()

Check Check the calculated digest against an expected

GetDigest Retrieve the calculated digest. GetDigestService Get the [DigestService](#page-85-0) instance.

Reset Clear the crypto context.

signature object.

context: Encrypt or Decrypt.

generation (depending from the primitive).

generation (depending on the primitive).

GetMaxAssociatedDataSize Get maximal supported size of associated public data. GetTransformation Get the kind of transformation configured for this

SetKey Set (deploy) a key to the authenticated cipher symmetric algorithm context.

ProcessConfidentialData Process confidential data and return the result.

Start Initialize the context for a new data processing or

UpdateAssociatedData Update the digest calculation by the specified data.

Finish Finish the digest calculation and optionally produce the "signature" object.

Start Initialize the context for a new data stream processing or

Update Update the digest calculation context by a new part of the message.

Check Check the calculated digest against an expected

GetDigest Get requested part of calculated digest to existing memory buffer.

SetKey Set (deploy) a key to the message authn code algorithm context.

GetDigestService Get the [DigestService](#page-85-0) instance. Reset Clear the crypto context.

5

87 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

"signature" object. Finish Finish the digest calculation and optionally produce the "signature" object.

GetDigest Get requested part of calculated digest.

GetDigestService Get the [DigestService](#page-85-0) instance.

*Description:* Keyed message authentication code context interface definition (MAC/HMAC).

*Name:* AuthCipherCtx *Technology:* Native interface *Usage:* Public API

*Name:* HashFunctionCtx *Technology:* Native interface *Usage:* Public API

*Description:* Hash function interface.

*Name:* MessageAuthnCodeCtx

*Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

*Operations:*

*Description:* Generalized authenticated cipher context interface.

Architecture

generation (depending from the primitive).

CryptoContext

context this extension service is attached to.

object attributes loaded to this context).

«aapAPI,aapNativeInt... RandomGeneratorCtx + AddEntropy() + Generate() + GetExtensionService()

+ Seed() + SetKey()

4

«aapFunctionalCluster» Cryptography

<span id="page-87-0"></span>**Figure 9.49: ExtensionService and CryptoContext Interfaces (1 of 2)**

GetActualKeyBitLength Get actual bit-length of a key loaded to the context. GetActualKeyCOUID Get the CryptoObjectUid of the key deployed to the

GetMaxKeyBitLength Get maximum supported key length in bits. GetMinKeyBitLength Get minimal supported key length in bits. IsKeyAvailable Check if a key has been set to this context.

IsKeyBitLengthSupported Verify if the specific key length is supported by the context.

AddKeyingData Add the content to be encapsulated (payload) according

Encapsulate Encapsulate the last set keying-data. 5

88 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

to RFC 5990 ("keying data").

GetAllowedUsage Get allowed usages of this context (according to the key

+ Reset() + SetKey() + UnwrapConcreteKey() + UnwrapKey() + UnwrapSeed() + WrapKeyMaterial()

CryptoContext

«aapAPI,aapNativeInterf... KeyDecapsulatorPrivateCtx + DecapsulateKey() + DecapsulateSeed() + GetEncapsulatedSize() + GetExtensionService() + GetKekEntropy() + Reset() + SetKey()

*Description:* Basic meta-information service for all contexts.

*Description:* Asymmetric key encapsulation mechanism public key context interface.

CryptoContext

*Name:* ExtensionService *Technology:* Native interface *Usage:* Public API

*Name:* KeyEncapsulatorPublicCtx

*Technology:* Native interface *Usage:* Public API

«aapAPI,aapNativeInterf... KeyEncapsulatorPublicCtx + AddKeyingData() + Encapsulate() + GetEncapsulatedSize() + GetExtensionService() + GetKekEntropy() + Reset() + SetKey()

daemon-based

*Operations:*

*Operations:*

Start Initialize the context for a new data stream processing or

Update Update the digest calculation context by a new part of the message.

CryptoContext

«aapAPI,aapNativeInterface» SymmetricKeyWrapperCtx + CalculateWrappedKeySize() + GetExtensionService() + GetMaxTargetKeyLength() + GetTargetKeyGranularity()

«use» «use» «use» «use» «use»

Adaptive Application

Architecture

AUTOSAR AP R23-11

«aapAPI,aapNativeInterf... ExtensionService + GetActualKeyBitLength() + GetActualKeyCOUID() + GetAllowedUsage() + GetMaxKeyBitLength() + GetMinKeyBitLength() + IsKeyAvailable() + IsKeyBitLengthSupported()

4

Reset Clear the crypto context.

DecapsulateSeed Decapsulate key material.

Reset Clear the crypto context.

*Description:* Context of a symmetric key wrap algorithm (for AES it should be compatible with RFC3394 or

Reset Clear the crypto context.

89 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

GetExtensionService Get the [ExtensionService](#page-87-0) instance.

*Description:* Asymmetric key encapsulation mechanism private key context interface.

*Name:* KeyDecapsulatorPrivateCtx

*Name:* SymmetricKeyWrapperCtx

RFC5649).

*Technology:* Native interface *Usage:* Public API

*Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

GetExtensionService Get the [ExtensionService](#page-87-0) instance.

GetEncapsulatedSize Get fixed size of the encapsulated data block.

SetKey Set (deploy) a key to the key encapsulator public

GetKekEntropy Get entropy (bit-length) of the key encryption key (KEK) material.

DecapsulateKey Decapsulate the keying data to be used for subsequent

GetKekEntropy Get entropy (bit-length) of the key encryption key (KEK) material.

CalculateWrappedKeySize Calculate size of the wrapped key in bytes from original key length in bits.

GetMaxTargetKeyLength Get maximum length of the target key supported by the implementation. GetTargetKeyGranularity Get expected granularity of the target key (block size).

algorithm context.

BLOB and produce a key object.

BLOB and produce a [SecretSeed](#page-93-0) object.

BLOB and produce a key object of the expected type.

SetKey Set (deploy) a key to the symmetric key wrapper

UnwrapConcreteKey Execute the "key unwrap" operation for the provided

UnwrapKey Execute the "key unwrap" operation for the provided

UnwrapSeed Execute the "key unwrap" operation for the provided

WrapKeyMaterial Execute the "key wrap" operation for the provided key material.

algorithm context.

SetKey Set (deploy) a key to the key decapsulator private

GetEncapsulatedSize Get fixed size of the encapsulated data block.

GetExtensionService Get the [ExtensionService](#page-87-0) instance.

processing (e.g. secure communication).

algorithm context.

Architecture

AddEntropy Update the internal state of the RNG by mixing it with

Generate Return an allocated buffer with a generated random

Seed Set the internal state of the RNG using the provided seed.

SetKey Set the internal state of the RNG using the provided seed.

CryptoContext

«aapAPI,aapNativeInt... MsgRecoveryPublicCtx + DecodeAndVerify() + GetExtensionService() + GetMaxInputSize() + GetMaxOutputSize() + Reset() + SetKey()

Adaptive Application

«use» «use» «use» «use» «use»

GetExtensionService Get the [ExtensionService](#page-87-0) instance.

«aapFunctionalCluster» Cryptography

**Figure 9.50: ExtensionService and CryptoContext Interfaces (2 of 2)**

AddSalt Add a salt value stored in a non-secret memory region. AddSecretSalt Add a secret salt value stored in a [SecretSeed](#page-93-0) object. ConfigIterations Configure the number of iterations that will be applied by default. DeriveKey Derive a symmetric key from the provided key material

DeriveSeed Derive key material (secret seed) from the provided

GetExtensionService Get the [ExtensionService](#page-87-0) instance. 5

90 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

configuration.

and provided context configuration.

"master" key material and the provided context

the provided additional entropy.

sequence of the requested size.

CryptoContext

«aapAPI,aapNativeInt... SigEncodePrivateCtx + GetExtensionService() + GetMaxInputSize() + GetMaxOutputSize() + Reset() + SetKey() + SignAndEncode()

*Name:* RandomGeneratorCtx *Technology:* Native interface *Usage:* Public API

*Operations:*

daemon-based

*Operations:*

+ Init() + Reset()

+ AddSalt() + AddSecretSalt() + ConfigIterations() + DeriveKey() + DeriveSeed() + GetExtensionService() + GetKeyIdSize() + GetTargetAlgId() + GetTargetAllowedUsage() + GetTargetKeyBitLength()

*Description:* Interface of a random number generator context.

CryptoContext

«aapAPI,aapNativeInterf... KeyAgreementPrivateCtx

+ AgreeKey() + AgreeSeed() + GetExtensionService()

+ Reset() + SetKey()

CryptoContext

*Name:* KeyDerivationFunctionCtx

*Description:* Key derivation function interface.

*Technology:* Native interface *Usage:* Public API

«aapAPI,aapNativeInterface» KeyDerivationFunctionCtx

+ SetSourceKeyMaterial()

Architecture

AUTOSAR AP R23-11

«aapAPI,aapNativeInterf... ExtensionService + GetActualKeyBitLength() + GetActualKeyCOUID() + GetAllowedUsage() + GetMaxKeyBitLength() + GetMinKeyBitLength() + IsKeyAvailable() + IsKeyBitLengthSupported()

key-agreement algorithm between this private key.

key-agreement algorithm between this private key.

4

GetKeyIdSize Get the fixed size of the target key ID required by

GetTargetAlgId Get the symmetric algorithm ID of target key.

GetTargetKeyBitLength Get the bit-length of target (diversified) keys.

Init Initialize this context by setting at least the target key ID.

SetSourceKeyMaterial Set (deploy) key-material to the key derivation algorithm context.

AgreeKey Produce a common symmetric key via execution of the

AgreeSeed Produce a common secret seed via execution of the

SetKey Set (deploy) a key to the key agreement private

algorithm context.

DecodeAndVerify Process (encrypt / decrypt) an input block according to

GetMaxInputSize Get maximum expected size of the input data block. GetMaxOutputSize Get maximum possible size of the output data block.

SetKey Set (deploy) a key to the msg recovery public algorithm context.

GetMaxInputSize Get maximum expected size of the input data block. GetMaxOutputSize Get maximum possible size of the output data block.

the cryptor configuration.

GetExtensionService Get the [ExtensionService](#page-87-0) instance.

Reset Clear the crypto context.

*Description:* A public key context for asymmetric recovery of a short message and its signature verification

Reset Clear the crypto context.

*Description:* A private key context for asymmetric signature calculation and short message encoding (RSA-like). GetExtensionService Get the [ExtensionService](#page-87-0) instance.

> Reset Clear the crypto context. 5

91 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

GetExtensionService Get the [ExtensionService](#page-87-0) instance.

GetTargetAllowedUsage Get allowed key usage of target key.

Reset Clear the crypto context.

*Description:* Key agreement private key context interface (Diffie Hellman or conceptually similar).

*Name:* KeyAgreementPrivateCtx

*Name:* MsgRecoveryPublicCtx *Technology:* Native interface *Usage:* Public API

*Name:* SigEncodePrivateCtx *Technology:* Native interface *Usage:* Public API

(RSA-like).

*Technology:* Native interface *Usage:* Public API

*Operations:*

*Operations:*

*Operations:*

diversification algorithm.

Architecture

ExtensionService

«aapAPI,aapNativeInterface» SignatureService + GetRequiredHashAlgId() + GetRequiredHashSize() + GetSignatureSize()

4

«aapFunctionalCluster» Cryptography

<span id="page-91-0"></span>**Figure 9.51: SignatureService and CryptoContext Interfaces**

GetRequiredHashAlgId Get an ID of hash algorithm required by current

GetRequiredHashSize Get the hash size required by current signature algorithm.

GetSignatureService Get the [SignatureService](#page-91-0) instance.

92 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

SetKey Set (deploy) a key to the signer private algorithm context. Sign Sign a directly provided hash or message value.

SignPreHashed Sign a provided digest value stored in the hash-function context.

Reset Clear the crypto context.

GetSignatureSize Get size of the signature value produced and required

signature algorithm.

by the current algorithm.

«aapAPI,aapNativeInterface» VerifierPublicCtx + GetSignatureService() + Verify() + VerifyPrehashed()

«use» «use» «use»

Adaptive Application

daemon-based

*Name:* SignatureService *Technology:* Native interface *Usage:* Public API

*Name:* SignerPrivateCtx *Technology:* Native interface *Usage:* Public API

*Description:* Signature private key context interface.

*Operations:*

*Operations:*

+ Reset() + SetKey() + Sign() + SignPreHashed()

CryptoContext

*Description:* Extension meta-information service for signature contexts.

«aapAPI,aapNativeInterface» SignerPrivateCtx + GetSignatureService()

SetKey Set (deploy) a key to the sig encode private algorithm context. SignAndEncode Process (encrypt / decrypt) an input block according to

CryptoContext

the cryptor configuration.

Architecture

*Name:* VerifierPublicCtx *Technology:* Native interface *Usage:* Public API

*Operations:*

*Description:* Signature verification public key context interface.

**9.5.1.1.4 Cryptographic object interfaces**

«aapAPI,aapNativeInter... CryptoPrimitiveId + GetPrimitiveId() + GetPrimitiveName()

> «aapAPI,aapNativeInterf... SecretSeed

daemon-based

«aapAPI,aapNativeInterf... CryptoObject

«aapAPI,aapNativeInterf... RestrictedUseObject

«aapAPI,aapNativeInterf... SymmetricKey

*Name:* CryptoObject *Technology:* Native interface *Usage:* Public API

GetSignatureService Get the [SignatureService](#page-91-0) instance.

«aapFunctionalCluster» Cryptography

**Figure 9.52: Cryptographic Object Interfaces**

«aapAPI,aapNativeInterf... PrivateKey

**Figure 9.53: Taxonomy of Cryptographic Object Interfaces**

5

93 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Description:* A common interface for all cryptographic objects recognizable by the [CryptoProvider.](#page-80-0)

Adaptive Application

«use» «use» «use»

RestrictedUseObject «aapAPI,aapNativeInte... SymmetricKey

Verify Verify signature BLOB by a directly provided hash or message value.

hash-function context.

RestrictedUseObject «aapAPI,aapNativeInterf... PrivateKey + GetPublicKey()

«aapAPI,aapNativeInterf... PublicKey

«aapAPI,aapNativeInterf... Signature

«aapAPI,aapNativeInterface» Serializable

VerifyPrehashed Verify a signature by a digest value stored in the

Architecture

4

*Operations:*

*Name:* RestrictedUseObject *Technology:* Native interface *Usage:* Public API

*Name:* CryptoPrimitiveId *Technology:* Native interface *Usage:* Public API

*Name:* SecretSeed *Technology:* Native interface *Usage:* Public API

*Operations:*

disallowed values).

GetCryptoPrimitiveId Return the [CryptoPrimitiveId](#page-93-1) of this object.

GetPayloadSize Return actual size of the object's payload.

Save Save itself to provided [IOInterface](#page-79-3)

*Description:* A common interface for all objects supporting the usage restriction.

*Operations:* GetAllowedUsage Get allowed usages of this object.

*Description:* Common interface for identification of all CryptoPrimitives and their keys and parameters.

*Description:* Secret seed object contains a raw bit sequence of specific length (without any filtering of allowed/

Clone Clone this object to new session object.

Jump Set value of this seed object as a "jump" from it's current

JumpFrom Set value of this seed object as a "jump" from an initial

Next Set next value of the secret seed according to

94 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

operator ˆ= XOR value of this seed object with another one and

state to specified number of steps, according to "counting" expression defined by a cryptographic

state to specified number of steps, according to "counting" expression defined by a cryptographic

"counting" expression defined by a cryptographic

in the source argument are different then only correspondent number of leading bytes in this seed

save result to this object. If seed sizes in this object and

algorithm associated with this object.

algorithm associated with this object.

algorithm associated with this object.

object shall be updated.

<span id="page-93-1"></span><span id="page-93-0"></span>GetPrimitiveName Get a unified name of the primitive.

*Operations:* GetPrimitiveId Get vendor specific ID of the primitive.

GetObjectId Return the object's COIdentifier, which includes the object's type and UID.

HasDependence Return the COIdentifier of the object that this object depends on. IsExportable Get the exportability attribute of the crypto object. IsSession Return the session (or temporary) attribute of the object.

Architecture

<span id="page-94-2"></span>*Name:* SymmetricKey *Technology:* Native interface *Usage:* Public API

*Name:* PublicKey *Technology:* Native interface *Usage:* Public API

*Name:* PrivateKey *Technology:* Native interface *Usage:* Public API

*Name:* Signature *Technology:* Native interface *Usage:* Public API

*Operations:*

*Description:* Symmetric Key interface.

*Description:* General asymmetric public key interface.

*Description:* Generalized asymmetric private key interface.

Authentication Code (MAC/HMAC).

*Operations:* CheckKey Check the key for its correctness.

<span id="page-94-1"></span><span id="page-94-0"></span>HashPublicKey Calculate hash of the public key value.

*Operations:* GetPublicKey Get the public key correspondent to this private key.

*Description:* This interface is applicable for keeping the Digital Signature, Hash Digest, (Hash-based) Message

95 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

GetHashAlgId Get an ID of hash algorithm used for this signature

GetRequiredHashSize Get the hash size required by current signature algorithm.

object production.

Architecture

«aapAPI,aapNativeInterface» UpdatesObserver «aapCallbackMethod» + OnUpdate()

«use»

**9.5.1.1.5 Cryptographic key handling interfaces**

«aapAPI,aapNativeInterface» KeyStorageProvider + BeginTransaction() + CommitTransaction() + GetRegisteredObserver() + LoadKeySlot() + RegisterObserver() + RollbackTransaction() + UnsubscribeObserver()

«use»

daemon-based

*Name:* KeyStorageProvider *Technology:* Native interface *Usage:* Public API

*Name:* KeySlot *Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Operations:*

*Operations:*

*Description:* Key Storage Provider interface.

CryptoKeySlot

*Description:* Key slot interface enables access to a physical key-slot.

«aapFunctionalCluster» Cryptography

<span id="page-95-0"></span>**Figure 9.54: Cryptographic Key Handling Interfaces**

BeginTransaction Begin new transaction for key slots update. CommitTransaction Commit changes of the transaction to storage. GetRegisteredObserver Get the currently registered [UpdatesObserver](#page-96-0) for key slots.

RegisterObserver Register an [UpdatesObserver](#page-96-0) for key slots.

<span id="page-95-1"></span>UnsubscribeObserver Unregister an [UpdatesObserver](#page-96-0) from key slots.

Clear Clear the content of this key slot.

IsEmpty Check the slot for emptiness.

5

96 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

GetContentProps Get an actual properties of a content in the key slot. GetPrototypedProps Get the prototyped properties of the key slot.

MyProvider Retrieve the instance of the [CryptoProvider](#page-80-0) that owns this [KeySlot.](#page-95-1)

RollbackTransaction Rollback all changes executed during the transaction in storage.

«aapAPI,aapPortInterface» KeySlot

«use» «aapRequiredPort»

Adaptive Application

+ Clear() + GetContentProps() + GetPrototypedProps() + IsEmpty() + MyProvider() + Open() + SaveCopy()

LoadKeySlot Load a key slot.

Architecture

4

*Operations:* OnUpdate This method is called if the content of the specified slots

Adaptive Application

«aapFunctionalCluster» Cryptography

**Figure 9.55: X.509 Certificate Handling Interfaces**

97 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

*Name:* UpdatesObserver *Technology:* Native interface *Usage:* Public API

*Description:* Interface for observing updates on key slots.

**9.5.1.1.6 X.509 certificate handling interfaces**

«aapAPI,aapNativeInterface» X509Provider

«use»

+ BuildDn() + CheckCertStatus() + CheckCertStatusOnline() + CleanupVolatileStorage() + CountCertsInChain() + CreateCertSignRequest() + CreateEmptyDn() + CreateEmptyExtensions() + CreateOcspRequest() + DecodeDn() + FindCertByDn() + FindCertByKeyIds() + FindCertBySn() + Import() + ImportCrl() + LoadCertificate() + ParseCert() + ParseCertChain() + ParseCertSignRequest() + ParseCustomCertExtensions() + ParseOcspResponse() + Remove() + SendRequest() + SetAsRootOfTrust() + SetPendingStatus() + UpdateCrlOnline() + VerifyCert() + VerifyCertChain()

<span id="page-96-0"></span>Open Open this key slot and return an [IOInterface](#page-79-3) to its content. SaveCopy Save the content of a provided source [IOInterface](#page-79-3) to this key slot.

was changed.

«aapAPI,aapNativeInterface» X509CustomExtensionsParser

«use»

+ OnBitString() + OnBool() + OnGeneralizedTime() + OnIa5String() + OnInteger() + OnNull() + OnOctetString() + OnOid() + OnParsingEnd() + OnPrintableString() + OnSequenceEnd() + OnSequenceStart() + OnSetEnd() + OnSetStart() + OnUtcTime() + OnUtf8String()

Architecture

*Description:* X.509 Provider interface supporting two internal storage types: volatile (or session) and persistent.

<span id="page-97-0"></span>BuildDn Create completed X.500 Distinguished Name structure

CheckCertStatus Check certificate status by directly provided OCSP response. CheckCertStatusOnline Check certificate status via On-line Certificate Status Protocol (OCSP).

CountCertsInChain Count number of certificates in a serialized certificate

CreateCertSignRequest Create certification request for a private key loaded to the context. CreateEmptyDn Create an empty X.500 Distinguished Name (DN) structure. CreateEmptyExtensions Create an empty X.509 Extensions structure. CreateOcspRequest Create OCSP request for specified certificate(s). DecodeDn Decode X.500 Distinguished Name structure from the

FindCertByDn Find a certificate by the subject and issuer Distinguished Names (DN).

FindCertBySn Find a certificate by its serial number and issue DN. Import Import the certificate to volatile or persistent storage. ImportCrl Import Certificate Revocation List (CRL) or Delta CRL

LoadCertificate Load a certificate from the persistent certificate storage. ParseCert Parse a serialized representation of the certificate and create its instance. ParseCertChain Parse a serialized representation of the certificate chain

ParseCertSignRequest Parse a certificate signing request (CSR) provided by the user.

Remove Remove specified certificate from the storage (volatile or

SendRequest Send prepared certificate request to CA and save it to

UpdateCrlOnline Get Certificate Revocation List (CRL) or Delta CRL via on-line connection. VerifyCert Verify status of the provided certificate by locally stored

VerifyCertChain Verify status of the provided certification chain by locally

SetAsRootOfTrust Set specified CA certificate as a "root of trust". SetPendingStatus Set the "pending" status associated to the CSR that

CleanupVolatileStorage Cleanup the volatile certificates storage.

FindCertByKeyIds Find a certificate by its SKID & AKID.

ParseCustomCertExtensions Parse the custom X.509 extensions. ParseOcspResponse Parse serialized OCSP response and create

98 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

from the provided string representation.

chain represented by a single BLOB.

provided serialized format.

from a memory BLOB.

and create their instances.

persistent) and destroy it.

volatile or persistent storage.

CA certificates and CRLs only.

stored CA certificates and CRLs only.

means that the CSR already sent to CA.

correspondent interface instance.

*Name:* X509Provider *Technology:* Native interface *Usage:* Public API

*Operations:*

Architecture

*Name:* X509CustomExtensionsParser

*Description:* X.509 custom extensions parser. This callback interface is to be implemented by an application.

<span id="page-98-0"></span>OnBitString Called when a bit string is encountered. OnBool Called when a boolean is encountered. OnGeneralizedTime Called when a generalized time is encountered. OnIa5String Called when an IA5 string is encountered. OnInteger Called when an integer is encountered. OnNull Called when a NULL is encountered. OnOctetString Called when an octet string is encountered.

OnOid Called when an oid is encountered. OnParsingEnd Called when the parsing is completed. OnPrintableString Called when a printable string is encountered.

OnSequenceEnd Called when a sequence ends. OnSequenceStart Called when a sequence starts. OnSetEnd Called when a set ends. OnSetStart Called when a set starts.

> «aapFunctionalCluster» Cryptography

**Figure 9.56: X.509 Certificate Object Interfaces**

99 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

BasicCertInfo

Adaptive Application

«use» «use» «use» «use»

«aapAPI,aapNativeInterface» CertSignRequest + ExportASN1CertSignRequest()

+ GetSignature() + Verify() + Version()

BasicCertInfo

«aapAPI,aapPortInterface» Certificate + AuthorityKeyId() + EndTime() + GetFingerprint() + GetStatus() + IsRoot() + IssuerDn() + SerialNumber() + StartTime() + SubjectKeyId() + VerifyMe() + X509Version()

OnUtcTime Called when a UTC time is encountered.

OnUtf8String Called when an UTF8 string is encountered.

X509Object

«aapAPI,aapNativeInterface» X509DN

+ GetAttribute() + GetDnString() + SetAttribute() + SetDn()

*Technology:* Native interface *Usage:* Public API

daemon-based

*Operations:*

Architecture

AUTOSAR AP R23-11

Serializable

«aapAPI,aapNativeInterface» X509PublicKeyInfo + GetAlgorithmId() + GetPublicKey() + GetRequiredHashAlgId() + GetRequiredHashSize() + GetSignatureSize() + IsSameKey()

«aapAPI,aapNativeInt... X509Object

«aapAPI,aapNativeInt... X509DN

**Figure 9.57: Taxonomy of X.509 Certificate Object Interfaces**

*Operations:* Version Get version of the OCSP request format.

*Operations:* Version Get version of the OCSP response format.

AuthorityKeyId Get the DER encoded AuthorityKeyIdentifier of this certificate.

GetFingerprint Calculate a fingerprint from the whole certificate. GetStatus Return last verification status of the certificate. IsRoot Check whether this certificate belongs to a root CA.

SubjectKeyId Get the DER encoded SubjectKeyIdentifier of this certificate.

EndTime Get the NotAfter of the certificate.

SerialNumber Get the serial number of this certificate. StartTime Get the NotBefore of the certificate.

IssuerDn Get the issuer certificate DN.

5

100 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapNativeInt... OcspRequest

*Name:* OcspRequest *Technology:* Native interface *Usage:* Public API

*Name:* OcspResponse *Technology:* Native interface *Usage:* Public API

*Name:* Certificate *Technology:* Native interface *Usage:* Public API

*Operations:*

*Description:* X.509 Certificate interface.

«aapAPI,aapNativeInt... OcspResponse

*Description:* On-line Certificate Status Protocol Request.

*Description:* On-line Certificate Status Protocol Response.

Architecture

AUTOSAR AP R23-11

«aapAPI,aapNativeInt... BasicCertInfo

«aapAPI,aapNativeInt... X509PublicKeyInfo

«aapAPI,aapNativeInt... CertSignRequest

«aapAPI,aapPortInterf... Certificate

«aapAPI,aapNativeInt... X509Extensions

«aapAPI,aapNativeInt... Serializable

4 VerifyMe Verify signature of the certificate.

*Name:* CertSignRequest *Technology:* Native interface *Usage:* Public API

*Name:* X509Extensions *Technology:* Native interface *Usage:* Public API

*Name:* X509DN *Technology:* Native interface *Usage:* Public API

*Name:* X509PublicKeyInfo *Technology:* Native interface *Usage:* Public API

*Description:* Interface of X.509 Extensions.

*Description:* Interface of X.509 Distinguished Name (DN).

*Description:* X.509 Public Key Information interface.

*Operations:*

*Operations:*

*Operations:*

*Description:* Certificate Signing Request (CSR) object interface.

X509Version Get the X.509 version of this certificate object.

ExportASN1CertSignRequest Export this certificate signing request in DER encoded ASN1 format.

Verify Verifies self-signed signature of the certificate request.

GetDnString Get the whole Distinguished Name (DN) as a single string.

GetAlgorithmId Get the CryptoPrimitiveId instance of this class.

GetRequiredHashAlgId Get an ID of hash algorithm required by current

GetRequiredHashSize Get the hash size required by current signature algorithm. GetSignatureSize Get size of the signature value produced and required

IsSameKey Verify the sameness of the provided and kept public keys.

signature algorithm.

by the current algorithm.

GetPublicKey Get public key object of the subject.

101 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

SetDn Set whole Distinguished Name (DN) from a single string.

Version Return format version of the certificate request.

GetSignature Return signature object of the request.

*Operations:* Count Count number of elements in the sequence.

GetAttribute Get a DN attribute.

SetAttribute Set a DN attribute.

Architecture

«aapFunctionalClust... Intrusion Detection System Manager daemon-based

«aapFunctionalCluster» Raw Data Stream

«aapAPI,aapNativeInterface» CryptoStack

«use» «use» «use» «use» «use» «use» «use»

«aapFunctionalCluster» Vehicle Update and Configuration Management daemon-based

> «aapFunctionalCluster» Communication Management daemon-based

«aapFunctionalCluster» Cryptography

**Figure 9.58: Users of the Cryptography interfaces**

**Table 9.17: Interfaces provided by Cryptography to other Functional Clusters**

102 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Persistency](#page-70-1) [Raw Data Stream](#page-59-1)

[Communication Management](#page-56-2) [Diagnostic Management](#page-125-2)

[Intrusion Detection System Manager](#page-102-1)

[Update and Configuration Management](#page-112-2)

[Vehicle Update and Configuration Management](#page-118-1)

**9.5.1.2 Provided interfaces**

«aapFunctionalClust... Persistency

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «aapFunctionalClust... Diagnostic Management daemon-based

*Interface Requiring functional clusters*

daemon-based

[CryptoStack](#page-78-2)

Architecture

«aapAPI,aapNativeInterface» X509CustomExtensionsParser

+ OnBitString() + OnBool() + OnGeneralizedTime() + OnIa5String() + OnInteger() + OnNull() + OnOctetString() + OnOid() + OnParsingEnd() + OnPrintableString() + OnSequenceEnd() + OnSequenceStart() + OnSetEnd() + OnSetStart() + OnUtcTime() + OnUtf8String()

«aapFunctionalCluster» Cryptography

«aapAPI,aapNativeInterface» UpdatesObserver «aapCallbackMethod» + OnUpdate()

**Figure 9.59: Interfaces required by Cryptography**

<span id="page-102-1"></span>information from the Manifests.

ManifestAccessor [Cryptography](#page-78-1) shall use this interface to read its configuration

[Cryptography:](#page-78-1)[:UpdatesObserver](#page-96-0) [Cryptography](#page-78-1) uses this interface to notify when a key has been updated. [Cryptography:](#page-78-1)[:X509CustomExtensionsParser](#page-98-0) [Cryptography](#page-78-1) uses this interface for propagating parser events.

**Table 9.18: Interfaces required by Cryptography**

*Responsibilities:* [Intrusion Detection System Manager](#page-102-1) provides functionality to report security events.

103 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«use» «use» «use»

**9.5.1.3 Required interfaces**

daemon-based

«aapInternal,aapNativeInterf... ManifestAccessor

Registry

*Interface Purpose*

<span id="page-102-0"></span>**9.5.2 Intrusion Detection System Manager**

*Name:* Intrusion Detection System Manager

*Short Name:* idsm *Category:* Security *Daemon-based:* Yes

Architecture

The interfaces of [Intrusion Detection System Manager](#page-102-1) are categorized into interfaces for reporting security events (see Section [9.5.2.1.1\)](#page-103-1) and interfaces for pro-

> «aapFunctionalCluster» Intrusion Detection System Manager

<span id="page-103-0"></span>**Figure 9.60: Interfaces for reporting security events**

*Description:* This interface is used to report security events to the [Intrusion Detection System Manager](#page-102-1).

This section lists interfaces for providing additional data for security events, for exam-

104 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Intrusion Detection System Manager.

*Operations:* ReportEvent Create a new security event at the Adaptive

«aapPortInterface,aapAPI» EventReporter

«use»

Adaptive Application

daemon-based

+ ReportEvent()

viding additional data for security events (see Section [9.5.2.1.2\)](#page-103-2).

<span id="page-103-1"></span>**9.5.2.1.1 Interfaces for Reporting Security Events**

This section lists interfaces for reporting security events.

<span id="page-103-3"></span>SecurityEventDefinition

<span id="page-103-2"></span>**9.5.2.1.2 Interfaces for Providing Data for Security Events**

**9.5.2.1 Defined interfaces**

*Name:* EventReporter *Technology:* Port interface

*Usage:* Public API

ple, timestamps or context data.

*Generated:* No

*Meta-model interface type:* Architecture

«aapFunctionalCluster» Intrusion Detection System Manager

«use» «use»

**Figure 9.61: Interfaces for providing additional data for security events**

<span id="page-104-0"></span>*ModifyContextData* Callback to modify the original context data.

<span id="page-104-3"></span>StopOffer Disables invocations of [ModifyContextData\(\).](#page-104-0)

<span id="page-104-1"></span>*GetTimestamp* Callback function to retrieve the timestamp.

StopOffer Disables invocations of [GetTimestamp\(\).](#page-104-1)

105 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Offer Enables possible invocations of [GetTimestamp\(\)](#page-104-1) by

Offer Enables possible invocations of [ModifyContextData\(\)](#page-104-0) by

[Intrusion Detection System Manager](#page-102-1).

[Intrusion Detection System Manager](#page-102-1).

+ Offer() + StopOffer() «aapCallbackMethod» + ModifyContextData()

Adaptive Application

«aapProvidedPort» «aapProvidedPort»

«aapAPI,aapPortInterface» ContextDataProvider

daemon-based

<span id="page-104-2"></span>IdsmContextProviderInterface

*Description:* Interface for an Adaptive Application to modify the original context data.

IdsmTimestampProviderInterface

*Description:* Interface for an Adaptive Application to provide a timestamp.

*Name:* ContextDataProvider *Technology:* Port interface

*Name:* TimestampProvider *Technology:* Port interface

*Generated:* No

*Generated:* No

*Usage:* Public API

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:*

*Operations:*

+ Offer() + StopOffer() «aapCallbackMethod» + GetTimestamp()

«aapAPI,aapPortInterface» TimestampProvider

Architecture

«aapFunctionalClust... Diagnostic Management daemon-based

«aapFunctionalCluster» Intrusion Detection System Manager

**Figure 9.62: Users of the Intrusion Detection System Manager interfaces**

**Table 9.19: Interfaces provided by Intrusion Detection System Manager to other Func-**

«aapFunctionalCluster» Intrusion Detection System Manager

> «aapAPI,aapNativeInterf... Logger

«aapRequiredPort» «use» «use» «use»

«aapFunctionalClust... Log and Trace

**Figure 9.63: Interfaces required by Intrusion Detection System Manager**

106 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

[Firewall](#page-106-1)

[Communication Management](#page-56-2) [Diagnostic Management](#page-125-2)

«aapPortInterface,aapAPI» EventReporter

«use» «use» «use»

«aapFunctionalClust... Communication Management daemon-based

**9.5.2.2 Provided interfaces**

[EventReporter](#page-103-0)

**tional Clusters**

**9.5.2.3 Required interfaces**

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

daemon-based

+ GetCurrentTime() + GetRateDeviation()

daemon-based

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

daemon-based

*Interface Requiring functional clusters*

+ ReportEvent()

«aapFunctionalClust... Firewall daemon-based

Architecture

AUTOSAR AP R23-11

«aapInternal» TCP/IP Stack

«aapAPI,aapNativeInterf... CryptoStack

«aapFunctionalClust... Cryptography daemon-based

Operating System

interface to propagate qualified security events via the IDS protocol.

This interface is used to let an application modify the context data for

Adaptive Intrusion Detection System Manager shall use this

This interface is used to let an application provide a timestamp for

*Interface Purpose*

[Intrusion Detection System Manager:](#page-102-1)[:Context](#page-104-2)

[Time Synchronization:](#page-64-1)[:SynchronizedTimeBase](#page-67-0)

[Intrusion Detection System Manager:](#page-102-1)[:](#page-104-3)

[DataProvider](#page-104-2)

[Consumer](#page-67-0)

[TimestampProvider](#page-104-3)

<span id="page-106-0"></span>**9.5.3 Firewall**

*Name:* Firewall *Short Name:* fw *Category:* Security *Daemon-based:* Yes

**9.5.3.1 Defined interfaces**

TCP/IP Stack Adaptive Intrusion Detection System Manager shall use this

interface to sign security events.

interface to log standardized messages.

<span id="page-106-1"></span>system from malicious messages. To this end, the [Firewall](#page-106-1) parses the firewall rules from the Manifest and configures the underlying firewall engine accordingly. The firewall engine can be realized in different ways (e.g. on the level of the TCP/IP stack or even closer to the hardware),

Additionally, the [Firewall](#page-106-1) supports handling of different modes (e.g. driving, parking, diagnostic session) by enabling/disabling firewall rules based on the active mode. For blocked messages security events to the Adaptive Intrusion Detection System Manager will be reported to

interface to determine timestamps of security events.

[Cryptography:](#page-78-1)[:CryptoStack](#page-78-2) Adaptive Intrusion Detection System Manager uses this

security events.

security events. [Log and Trace:](#page-49-1)[:Logger](#page-49-2) Adaptive Intrusion Detection System Manager shall use this

**Table 9.20: Interfaces required by Intrusion Detection System Manager**

*Responsibilities:* The [Firewall](#page-106-1) is responsible for filtering network traffic based on firewall rules to protect the

«aapFunctionalCluster» Firewall

**Figure 9.64: Interfaces of Firewall**

107 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» FirewallStateSwitchInterface

Adaptive Application

«use» «aapRequiredPort»

daemon-based

+ SwitchFirewallState()

which is considered to be an implementation detail.

support the AUTOSAR intrusion detection system.

Architecture

*Name:* FirewallStateSwitchInterface

<span id="page-107-1"></span>FirewallStateSwitchInterface

*Operations:* SwitchFirewallState This method triggers a switch of the firewall state.

The [Firewall](#page-106-1) does not provide interfaces to other Functional Clusters.

«aapFunctionalCluster» Firewall

**Figure 9.65: Interfaces required by Firewall**

**Table 9.21: Interfaces required by Firewall**

«aapFunctionalCluster» Platform Health Management

**Figure 9.66: Functional Clusters in category Safety**

108 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

TCP/IP Stack The [Firewall](#page-106-1) uses this interface to enable/disable firewall rules.

«use» «use»

«aapInternal» TCP/IP Stack

Operating System

The [Firewall](#page-106-1) uses this interface to report standardized security events.

«aapPortInterface,aapAPI» EventReporter

«aapFunctionalCluster» Intrusion Detection System Manager

*Description:* Provides functionality to switch the firewall state.

daemon-based

+ ReportEvent()

daemon-based

*Interface Purpose*

[Intrusion Detection System Manager:](#page-102-1)[:Event](#page-103-0)

[Reporter](#page-103-0)

<span id="page-107-0"></span>**9.6 Safety**

*Technology:* Port interface

*Usage:* Public API

**9.5.3.2 Provided interfaces**

**9.5.3.3 Required interfaces**

*Generated:* No

*Meta-model interface type:* Architecture

<span id="page-108-0"></span>**9.6.1 Platform Health Management**

*Name:* Platform Health Management

[Management](#page-108-1).

*Responsibilities:* [Platform Health Management](#page-108-1) performs (aliveness, logical, and deadline) supervision of

The interfaces of [Platform Health Management](#page-108-1) are categorized into interfaces for supervision (see Section [9.6.1.1.1\)](#page-108-2), interfaces for performing recovery actions (see Section [9.6.1.1.2\)](#page-109-2), and interfaces for hardware watchdog handling (see Section

Processes that are supervised by [Platform Health Management](#page-108-1) shall report via the [SupervisedEntity](#page-109-0) interface when they have reached a certain checkpoint in their control flow (see Figure [9.67\)](#page-108-3). [Platform Health Management](#page-108-1) independently monitors that all checkpoints configured in the Manifest have been reached in time and

> <span id="page-108-3"></span>«aapFunctionalCluster» Platform Health Management

**Figure 9.67: Interfaces for supervision**

109 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» SupervisedEntity

«use» «aapProvidedPort»

Adaptive Application

daemon-based

+ ReportCheckpoint()

<span id="page-108-1"></span>Processes in safety-critical setups and reports failures to [State Management](#page-43-1). [Platform](#page-108-1) [Health Management](#page-108-1) also controls the Watchdog that in turn supervises the [Platform Health](#page-108-1)

An Alive Supervision checks that a supervised entity is not running too frequently and not too rarely. A Deadline Supervision checks that steps in a supervised entity are executed within the configured minimum and maximum time. A Logical Supervision checks that the control flow during execution matches the designed control flow. All types of supervision can be used independently and are performed based on reporting of Checkpoints by the supervised entity. [State Management](#page-43-1) and [Execution Management](#page-39-2) are the fundamental Functional Clusters of the AUTOSAR Adaptive Platform and need to run and work properly in any case. Therefore, [Platform Health Management](#page-108-1) shall always supervise the corresponding

Processes for [State Management](#page-43-1) and [Execution Management](#page-39-2). Supervision failures in these Processes shall be recovered by a reset of the Machine because the normal way of error recovery (via [State Management](#page-43-1) and [Execution Management](#page-39-2)) is no longer reliable.

*Short Name:* phm *Category:* Safety *Daemon-based:* Yes

**9.6.1.1 Defined interfaces**

<span id="page-108-2"></span>**9.6.1.1.1 Interfaces for supervision**

in the expected order (depending on the type of supervision).

[9.6.1.1.3\)](#page-110-0).

Architecture

*Name:* SupervisedEntity *Technology:* Port interface

<span id="page-109-6"></span><span id="page-109-0"></span>PhmSupervisedEntityInterface

ery action in case a supervision failed (see Figure [9.68\)](#page-109-3).

<span id="page-109-1"></span>PhmRecoveryActionInterface

the supervision and a callback to perform recovery.

*Description:* This interface provides functions to report checkpoints to [Platform Health Management](#page-108-1).

[Platform Health Management](#page-108-1) defines the [RecoveryAction](#page-109-1) API to trigger a recov-

«aapFunctionalCluster» State Management

«aapPortInterface,aapAPI» Platform Health Management:: RecoveryAction

«aapProvidedPort»

daemon-based

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

«aapFunctionalCluster» Platform Health Management

«use»

**Figure 9.68: Interfaces for recovery**

*Description:* This interface provides functions to control triggering of recovery actions, to determine the status of

110 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-109-5"></span>Offer Enables potential invocations of the callback

<span id="page-109-4"></span>*RecoveryHandler* Callback to be invoked by [Platform Health](#page-108-1)

<span id="page-109-7"></span>StopOffer Disables potential invocations of the callback

[RecoveryHandler\(\).](#page-109-4)

[RecoveryHandler\(\).](#page-109-4)

[Management](#page-108-1) upon a supervision failure. The handler invocation needs to be enabled before using [Offer\(\).](#page-109-5)

<span id="page-109-3"></span>daemon-based

*Operations:* ReportCheckpoint Reports an occurrence of a checkpoint.

*Generated:* No

*Usage:* Public API

<span id="page-109-2"></span>**9.6.1.1.2 Interfaces for recovery**

*Name:* RecoveryAction *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:* Architecture

in configurable cycle time. Note: This time might differ from the cycle time of triggering the "real" hardware watchdog. If [Platform Health Management](#page-108-1) does

[WatchdogInterface](#page-110-1) shall initiate watchdog reaction.

not report aliveness in configured time,

«aapFunctionalClust... Time Synchronization daemon-based

> «use» «aapRequiredPort»

<span id="page-110-0"></span>**9.6.1.1.3 Interfaces for watchdog handling**

*Name:* WatchdogInterface *Technology:* Native interface *Usage:* Platform extension

**9.6.1.2 Provided interfaces**

daemon-based

«aapFunctionalClust... State Management daemon-based

> «use» «aapRequiredPort»

+ ReportCheckpoint()

*Operations:*

teract with the hardware watchdog (see Figure [9.69\)](#page-110-2).

[Platform Health Management](#page-108-1) defines the [WatchdogInterface](#page-110-1) extension API to in-

Watchdog

«aapFunctionalCluster» Platform Health Management

«use»

<span id="page-110-1"></span>**Figure 9.69: Interfaces for watchdog handling**

«aapFunctionalCluster» Platform Health Management

**Figure 9.70: Users of the SupervisedEntity interface**

111 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» SupervisedEntity

«use» «aapRequiredPort»

«aapFunctionalCluster» Update and Configuration Management daemon-based

<span id="page-110-3"></span>AliveNotification Called cyclically by [Platform Health Management](#page-108-1)

<span id="page-110-4"></span>FireWatchdogReaction Initiates an error reaction of the hardware watchdog.

«aapFunctionalClust... Diagnostic Management daemon-based

> «use» «aapRequiredPort»

«aapNativeInterface,aapPlatformExtension» Platform Health Management::WatchdogInterface

<span id="page-110-2"></span>daemon-based

*Description:* This interface provides functions to control the hardware watchdog.

«aapFunctionalClust... Execution Management daemon-based

> «use» «aapRequiredPort»

+ AliveNotification() + FireWatchdogReaction() Architecture

«aapPortInterface,aapAPI» RecoveryAction

«use»

«aapFunctionalCluster» State Management

«aapProvidedPort»

daemon-based

information about [SupervisedEntities](#page-109-0) from the Manifests.

[Platform Health Management](#page-108-1) uses this interface to control the

of its daemon process to [Execution Management](#page-39-2).

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

*Interface Requiring functional clusters*

[SupervisedEntity](#page-109-0)

**9.6.1.3 Required interfaces**

daemon-based

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapAPI,aapNativeInterface» Logger

«aapFunctionalCluster» Log and Trace

*Interface Purpose*

[Platform Health Management:](#page-108-1)[:Watchdog](#page-110-1)

[Interface](#page-110-1)

**ters**

[Diagnostic Management](#page-125-2) [Execution Management](#page-39-2) [State Management](#page-43-1) [Time Synchronization](#page-64-1)

**Table 9.22: Interfaces provided by Platform Health Management to other Functional Clus-**

«aapFunctionalCluster» Platform Health Management

«aapAPI,aapNativeInterface» ExecutionClient

+ ReportExecutionState(ExecutionState): Result

«aapFunctionalCluster» Execution Management

ManifestAccessor [Platform Health Management](#page-108-1) shall use this interface to read

[Log and Trace:](#page-49-1)[:Logger](#page-49-2) [Platform Health Management](#page-108-1) shall use this interface to log

recovery.

[Execution Management:](#page-39-2)[:ExecutionClient](#page-40-2) [Platform Health Management](#page-108-1) uses this interface to report the state

standardized messages. [Platform Health Management:](#page-108-1)[:RecoveryAction](#page-109-1) [Platform Health Management](#page-108-1) uses this interface to trigger failure

> hardware watchdog. **Table 9.23: Interfaces required by Platform Health Management**

112 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

**Figure 9.71: Interfaces required by Platform Health Management**

+ Create()

«use» «use»

daemon-based

[Update and Configuration Management](#page-112-2)

Architecture

Registry «aapFunctionalCluster»

<span id="page-112-2"></span>daemon-based

«aapFunctionalCluster» Vehicle Update and Configuration Management

**Figure 9.72: Functional Clusters in category Configuration**

*Responsibilities:* [Update and Configuration Management](#page-112-2) is responsible for updating, installing, removing and

The interfaces of [Update and Configuration Management](#page-112-2) are categorized into general interfaces (see Section [9.7.1.1.1\)](#page-113-0) and interfaces for the D-PDU API (see Sec-

113 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

keeping a record of the software on an AUTOSAR Adaptive Platform in a safe and secure way.

<span id="page-112-0"></span>**9.7 Configuration**

*Short Name:* ucm

*Daemon-based:* Yes

tion [9.7.1.1.2\)](#page-114-0).

*Category:* Configuration

**9.7.1.1 Defined interfaces**

Update and Configuration Management

<span id="page-112-1"></span>**9.7.1 Update and Configuration Management**

*Name:* Update and Configuration Management

daemon-based

Architecture

«aapFunctionalCluster» Update and Configuration Management

«aapProvidedPort»

**Figure 9.73: General Interfaces of Update and Configuration Management**

*Description:* This interface provides functionality for managing and transferring Software Packages to

Activate Activates the processed components.

5

114 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Cancel Aborts an ongoing processing of a Software Package.

Finish Finishes the processing for the current set of processed

Packages. GetHistory Retrieve all actions that have been performed by

<span id="page-113-2"></span>GetId Get the [Update and Configuration Management](#page-112-2) Instance Identifier.

Software Packages. It does a cleanup of all data of the processing including the sources of the Software

[Update and Configuration Management](#page-112-2).

DeleteTransfer Delete a transferred Software Package.

Adaptive Application

Diagnostic Application

«aapAPI,aapAraComServiceInterface» PackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMethod»

daemon-based

<span id="page-113-1"></span>[Update and Configuration Management](#page-112-2).

*Name:* PackageManagement *Technology:* ara::com service interface

*Usage:* Public API

*Operations:*

+ CurrentStatus

+ GetSwClusterChangeInfo() + GetSwClusterInfo() + GetSwClusterManifestInfo() + GetSwPackages() + GetSwProcessProgress() + ProcessSwPackage() + RevertProcessedSwPackages()

«use» «aapRequiredPort»

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId()

+ Rollback() + TransferData() + TransferExit() + TransferStart()

<span id="page-113-0"></span>**9.7.1.1.1 General**

Architecture

Clusters on the Adaptive Platform. The returned list includes all Software Clusters that are to be added, updated or removed. The list of changes is extended in the course of processing Software Packages.

4

GetSwClusterChangeInfo Get a list of pending changes to the set of Software

GetSwClusterInfo Get a list of Software Clusters that are in state k Present. GetSwClusterManifestInfo Get general information of the Software Clusters

GetSwPackages Get the Software Packages that available in [Update](#page-112-2)

<span id="page-114-1"></span>GetSwProcessProgress Get the progress of the currently processed Software Package. ProcessSwPackage Process a previously transferred Software Package. RevertProcessedSwPackages Revert the changes done by processing (by calling

Packages. Rollback Rollback the system to the state before the packages were processed.

TransferExit Finish the transfer of a Software Package to [Update](#page-112-2)

[Management](#page-112-2).

TransferData Block-wise transfer of a Software Package to

TransferStart Start the transfer of a Software Package.

*Fields:* CurrentStatus The current status of [Update and Configuration](#page-112-2)

«aapFunctionalCluster» Update and Configuration Management

«aapAPI,aapNativeInterface» D-PDU API

«use»

Adaptive Application

Flashing Adapter

D-PDU API

**Figure 9.74: D-PDU-API Interfaces**

115 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

<span id="page-114-0"></span>**9.7.1.1.2 D-PDU API**

present in the platform.

[and Configuration Management](#page-112-2).

[ProcessSwPackage\(\)\)](#page-114-1) of one or several Software

[Update and Configuration Management](#page-112-2).

[and Configuration Management](#page-112-2).

Architecture

*Description:* This interface represents the Diagnostic Protocol Data Unit Application Programming Interface as specified in ISO 22900-2 . This interface is not detailed in this document.

> «aapFunctionalCluster» Vehicle Update and Configuration Management

«aapAPI,aapAraComServiceInterface» Update and Configuration Management:: PackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMethod»

daemon-based

+ CurrentStatus

+ GetSwClusterChangeInfo() + GetSwClusterInfo() + GetSwClusterManifestInfo() + GetSwPackages() + GetSwProcessProgress() + ProcessSwPackage() + RevertProcessedSwPackages()

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId()

«aapFunctionalCluster» Update and Configuration Management

«aapProvidedPort»

**Figure 9.75: Users of the Update and Configuration Management interfaces**

**Table 9.24: Interfaces provided by Update and Configuration Management to other Func-**

Figures [9.76,](#page-116-0) [9.77,](#page-116-1) and [9.78](#page-117-0) show the interfaces that are required by [Update and](#page-112-2)

116 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

[PackageManagement](#page-113-1) [Vehicle Update and Configuration Management](#page-118-1)

*Interface Requiring functional clusters*

**tional Clusters**

**9.7.1.3 Required interfaces**

[Configuration Management](#page-112-2).

+ Rollback() + TransferData() + TransferExit() + TransferStart()

*Name:* D-PDU API *Technology:* Native interface *Usage:* Public API

**9.7.1.2 Provided interfaces**

Architecture

«aapFunctionalCluster» Update and Configuration Management

> + DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

**Figure 9.76: Interfaces required by Update and Configuration Management (part 1)**

«aapFunctionalCluster» Update and Configuration Management

«use» «use»

+ Create()

daemon-based

**Figure 9.77: Interfaces required by Update and Configuration Management (part 2)**

117 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapAPI,aapPortInterface» FileStorage

«use» «aapRequiredPort»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

> «aapFunctionalCluster» Persistency

«aapAPI,aapNativeInterface» ExecutionClient

+ ReportExecutionState(ExecutionState): Result

«aapFunctionalCluster» Execution Management

daemon-based

+ GetCurrentTime() + GetRateDeviation()

daemon-based

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> <span id="page-116-0"></span>«aapFunctionalCluster» Time Synchronization

> > «aapAPI,aapNativeInterface» Logger

<span id="page-116-1"></span>«aapFunctionalCluster» Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

daemon-based

Architecture

AUTOSAR AP R23-11

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use» «aapRequiredPort»

«aapFunctionalClust... Cryptography daemon-based

read information about its configuration from the Manifests.

to store files, for example received software packages.

to store files, for example received software packages.

to store files, for example received software packages.

[Update and Configuration Management](#page-112-2) shall use this interface to

[Update and Configuration Management](#page-112-2).

Adaptive Platform during an update.

[and Configuration Management](#page-112-2) to report their execution state to

«aapFunctionalCluster» State Management

«aapProvidedPort»

«aapAraComServiceInterface,aapIn... UpdateRequest «aapAccessControlled, aapService...

«use» «aapRequiredPort»

«aapFunctionalCluster» Update and Configuration Management

**Figure 9.78: Interfaces required by Update and Configuration Management (part 3)**

ManifestAccessor [Update and Configuration Management](#page-112-2) shall use this interface to

[Cryptography:](#page-78-1)[:CryptoStack](#page-78-2) This interface may be used e.g., to verify the integrity and authenticity of Software Packages. [Execution Management:](#page-39-2)[:ExecutionClient](#page-40-2) This interface shall be used by the daemon process(es) inside [Update](#page-112-2)

[Persistency:](#page-70-1)[:FileStorage](#page-71-0) [Update and Configuration Management](#page-112-2) should use this interface

[Persistency:](#page-70-1)[:KeyValueStorage](#page-73-0) [Update and Configuration Management](#page-112-2) should use this interface to store its internal state. [Persistency:](#page-70-1)[:ReadAccessor](#page-71-3) [Update and Configuration Management](#page-112-2) should use this interface

[Persistency:](#page-70-1)[:ReadWriteAccessor](#page-72-2) This interface should be used to store files, for example downloaded packages.

[Platform Health Management:](#page-108-1)[:SupervisedEntity](#page-109-0) This interface should be used to supervise the daemon process(es) of

get latest timestamp. **Table 9.25: Interfaces required by Update and Configuration Management**

118 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[State Management:](#page-43-1)[:UpdateRequest](#page-47-0) This interface is used to interact with [State Management](#page-43-1) of the

[Execution Management](#page-39-2). [Log and Trace:](#page-49-1)[:Logger](#page-49-2) [Update and Configuration Management](#page-112-2) shall use this interface to log standardized messages. [Persistency:](#page-70-1)[:KeyValueStorageOperations](#page-73-1) [Update and Configuration Management](#page-112-2) should use this interface to store its internal state. [Persistency:](#page-70-1)[:FileStorageOperations](#page-71-2) [Update and Configuration Management](#page-112-2) should use this interface

<span id="page-117-0"></span>daemon-based

*Interface Purpose*

[Time Synchronization:](#page-64-1)[:SynchronizedTimeBase](#page-67-0)

[Consumer](#page-67-0)

+ PrepareRollback() + PrepareUpdate() + RequestUpdateSession() + ResetMachine() + StopUpdateSession() + VerifyUpdate()

daemon-based

«aapAPI,aapNativeInterf... CryptoStack

«use»

Architecture

«aapAPI,aapAraComServiceInterface» VehicleStateManager «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMeth...

+ VehicleConditions

+ SafetyState()

<span id="page-118-0"></span>**9.7.2 Vehicle Update and Configuration Management**

*Responsibilities:* [Vehicle Update and Configuration Management](#page-118-1) is responsible for updating, installing,

software and its configuration flexibly through over-the-air updates (OTA).

«aapAPI,aapAraComServiceInterface» VehicleDriverApplication «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

Adaptive Application

OTA Client Vehicle Driver Interface Vehicle State Manager

«aapAccessControlled, aapServiceMeth...

«aapFunctionalCluster»

«aapProvidedPort»

**Figure 9.79: Interfaces of Vehicle Update and Configuration Management**

*Description:* This interface provides functionality for managing and transferring Vehicle Packages and

5

119 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Operations:* AllowCampaign Allows a new campaign to start.

Software Packages to [Vehicle Update and Configuration Management](#page-118-1).

CancelCampaign Aborts an ongoing campaign processing of a Vehicle Package.

«aapProvidedPort» «aapProvidedPort»

+ ApprovalRequired + CampaignState + VehicleConditions

+ AllowCampaign() + CancelCampaign() + DriverApproval() + GetCampaignHistory() + GetSwClusterDescription() + GetSwPackageDescription() + GetSwProcessProgress() + GetSwTransferProgress()

Vehicle Update and Configuration Management daemon-based

removing and keeping a record of the software installed in an entire vehicle in a safe and secure way. Hereby, [Vehicle Update and Configuration Management](#page-118-1) enables to update the

*Name:* Vehicle Update and Configuration Management

*Short Name:* vucm *Category:* Configuration

*Daemon-based:* Yes

**9.7.2.1 Defined interfaces**

+ RequestedPackage + TransferState + VehicleConditions

+ AllowCampaign() + CancelCampaign() + DeleteTransfer() + GetCampaignHistory() + GetSwClusterInfo() + GetSwPackages() + GetVehicleUCMInfo() + SwPackageInventory() + TransferData() + TransferExit() + TransferStart() + TransferVehiclePackage()

«aapAPI,aapAraComServiceInterface» VehiclePackageManagement «aapAccessControlled, aapServiceField»

«use» «aapRequiredPort»

«aapAccessControlled, aapServiceMeth...

*Name:* VehiclePackageManagement *Technology:* ara::com service interface

*Usage:* Public API

<span id="page-118-1"></span>Architecture

[Vehicle Update and Configuration](#page-118-1)

campaign handled by [Vehicle Update and](#page-118-1)

[Management](#page-118-1) version and a list of [Update and](#page-112-2) [Configuration Management](#page-112-2) identifiers and

Vehicle Package to [Vehicle Update and](#page-118-1)

Vehicle Package to [Vehicle Update and](#page-118-1)

[Update and Configuration Management](#page-118-1).

[Update and Configuration Management](#page-118-1).

[Update and Configuration Management](#page-118-1).

[Management](#page-118-1) of the driver's notification resolution

[Vehicle Update and Configuration](#page-118-1)

Clusters present in the Adaptive Platform.

[Vehicle Update and Configuration](#page-118-1)

Packages that are part of current campaign handled by

[Configuration Management](#page-118-1).

[Configuration Management](#page-118-1).

[Configuration Management](#page-118-1).

4

DeleteTransfer Delete a transferred Software Package or Vehicle Package. GetCampaignHistory Retrieve all actions that have been performed by

[Management](#page-118-1). GetSwClusterInfo Get a list of SoftwareClusters that are in state k Present. GetSwPackages Get the Software Packages that are part of current

GetVehicleUCMInfo Get [Vehicle Update and Configuration](#page-118-1)

TransferExit Finish the transfer of a Software Package or

TransferStart Start the transfer of a Software Package to [Vehicle](#page-118-1)

TransferVehiclePackage Start the transfer of a Vehicle Package to [Vehicle](#page-118-1)

TransferState The current status of a campaign from an OTA Client perspective.

VehicleConditions A set of conditions along with their corresponding states.

CancelCampaign Aborts an ongoing campaign processing of a Vehicle Package. DriverApproval Inform [Vehicle Update and Configuration](#page-118-1)

GetCampaignHistory Retrieve all actions that have been performed by

GetSwClusterDescription Get the general information of the Software

GetSwPackageDescription Get the general information of the Software

5

120 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

(approve or reject).

[Management](#page-118-1).

[Management](#page-118-1).

GetSwProcessProgress Get the progress of the current package processing.

*Description:* This interface provides functionality to interact with the vehicle driver, for example to approve

AllowCampaign Allow a new campaign to start.

RequestedPackage Software Package to be transferred to [Vehicle](#page-118-1)

*Fields:*

*Operations:*

*Name:* VehicleDriverApplication *Technology:* ara::com service interface

updates.

*Usage:* Public API

versions. SwPackageInventory Performs an inventory of all Software Packages. TransferData Block-wise transfer of a Software Package or

Architecture

driver is required at current state based on the Vehicle

Application when safety state is changed.

4

*Fields:*

*Name:* VehicleStateManager *Technology:* ara::com service interface

vehicle.

faces to other Functional Clusters.

*Usage:* Public API

**9.7.2.2 Provided interfaces**

**9.7.2.3 Required interfaces**

chine.

CampaignState The current status of campaign.

*Description:* This interface provides functionality for a Vehicle State Manager Adaptive Application to inform

*Fields:* VehicleConditions A set of conditions along with their corresponding states.

[Vehicle Update and Configuration Management](#page-118-1) does not provide any inter-

Figures [9.80](#page-121-0) and [9.81](#page-121-1) show the interfaces that are required by [Vehicle Update](#page-118-1) [and Configuration Management](#page-118-1) from Functional Clusters on the local Ma-

121 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Operations:* SafetyState Called by the Vehicle State Manager Adaptive

GetSwTransferProgress Get the progress of the current package transfer. ApprovalRequired Flag to inform an Adaptive Application if approval from a

Package Manifest.

VehicleConditions A set of conditions along with their corresponding states.

[Vehicle Update and Configuration Management](#page-118-1) about the safety state and policy of the

Architecture

«aapAPI,aapPortInterface» FileStorage

«use» «aapRequiredPort»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

> «aapFunctionalCluster» Persistency

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

«aapFunctionalCluster» Vehicle Update and Configuration Management

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

«aapAPI,aapNativeInterface» Logger

<span id="page-121-1"></span>«aapFunctionalCluster» Log and Trace

the same service for third-party systems.

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

daemon-based

+ GetCurrentTime() + GetRateDeviation()

daemon-based

<span id="page-121-0"></span>daemon-based

**1)**

**2)**

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

+ RecoverFile() + ResetFile()

**Figure 9.80: Interfaces required by Vehicle Update and Configuration Management (part**

«aapFunctionalCluster» Vehicle Update and Configuration Management

> «aapAPI,aapNativeInterface» ExecutionClient

«use» «use» «use»

+ ReportExecutionState(ExecutionState): Result

«aapFunctionalCluster» Execution Management

**Figure 9.81: Interfaces required by Vehicle Update and Configuration Management (part**

Figure [9.82](#page-122-0) shows the interfaces that are required by [Vehicle Update and Con](#page-118-1)[figuration Management](#page-118-1) from [Update and Configuration Management](#page-112-2) instances on the local and remote Machine(s) or Flashing Adapters that provide

122 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

+ Create()

daemon-based

Architecture

AUTOSAR AP R23-11

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«aapAPI,aapNativeInterface» CryptoStack

«aapFunctionalCluster» Cryptography

daemon-based

«use» «aapRequiredPort»

«aapFunctionalCluster»

«use» «aapRequiredPort»

«aapAPI,aapAraComServiceInterface» PackageManagement

Adaptive Application «aapFunctionalCluster»

<span id="page-122-0"></span>**Figure 9.82: Interfaces required by Vehicle Update and Configuration Management (part**

ManifestAccessor [Vehicle Update and Configuration Management](#page-118-1) shall use this

[Cryptography:](#page-78-1)[:CryptoStack](#page-78-2) This interface may be used e.g., to verify the integrity and authenticity of Vehicle Packages. [Execution Management:](#page-39-2)[:ExecutionClient](#page-40-2) This interface shall be used by the daemon process(es) inside [Vehicle](#page-118-1)

[Log and Trace:](#page-49-1)[:Logger](#page-49-2) [Vehicle Update and Configuration Management](#page-118-1) shall use this

[Persistency:](#page-70-1)[:FileStorageOperations](#page-71-2) [Vehicle Update and Configuration Management](#page-118-1) should use

[Persistency:](#page-70-1)[:KeyValueStorageOperations](#page-73-1) [Vehicle Update and Configuration Management](#page-118-1) should use

[Persistency:](#page-70-1)[:FileStorage](#page-71-0) [Vehicle Update and Configuration Management](#page-118-1) should use

[Persistency:](#page-70-1)[:KeyValueStorage](#page-73-0) [Vehicle Update and Configuration Management](#page-118-1) should use

[Persistency:](#page-70-1)[:ReadAccessor](#page-71-3) [Vehicle Update and Configuration Management](#page-118-1) should use

[Persistency:](#page-70-1)[:ReadWriteAccessor](#page-72-2) [Vehicle Update and Configuration Management](#page-118-1) should use

5

123 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

state to [Execution Management](#page-39-2).

interface to log standardized messages.

this interface to store its internal state.

this interface to store its internal state.

«aapProvidedPort» «aapProvidedPort»

Update and Configuration Management

interface to read information about its configuration from the Manifests.

[Update and Configuration Management](#page-118-1) to report their execution

this interface to store files, for example received software packages.

this interface to store files, for example received software packages.

this interface to store files, for example received software packages.

this interface to store files, for example received software packages.

daemon-based

Vehicle Update and Configuration Management daemon-based

«aapAccessControlled, aapServiceField»

«aapAccessControlled, aapServiceMethod»

+ CurrentStatus

+ GetSwClusterChangeInfo() + GetSwClusterInfo() + GetSwClusterManifestInfo() + GetSwPackages() + GetSwProcessProgress() + ProcessSwPackage() + RevertProcessedSwPackages()

Flashing Adapter

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId()

+ Rollback() + TransferData() + TransferExit() + TransferStart()

*Interface Purpose*

**3)**

Architecture

[Vehicle Update and Configuration Management](#page-118-1) shall use this

This interface is used to control different [Update and Configuration](#page-112-2) [Management](#page-112-2) instances and e.g., applications implementing the same interface located within the vehicle that act as an adapter to install software packages on third-party systems. [Vehicle Update and](#page-118-1) [Configuration Management](#page-118-1) is able to differentiate between the service instances by matching the result of [GetId](#page-113-2) with an ID provided in

> «aapFunctionalCluster» Update and Configuration Management daemon-based

> > «aapFunctionalClust... Log and Trace

«use»

«aapFunctionalClust... Platform Health Management daemon-based

«use» «use»

4

a Software Package. **Table 9.26: Interfaces required by Vehicle Update and Configuration Management**

*Responsibilities:* Registry is an internal component of the AUTOSAR Adaptive Platform that provides access

«aapInternal,aapNativeInterface» ManifestAccessor

**Figure 9.83: Interfaces of Registry**

124 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«use» «use» «use»

«aapFunctionalClust... Persistency

«use»

«aapFunctionalClust... Diagnostic Management daemon-based

«use» «use»

«aapFunctionalClust... Time Synchronization daemon-based

be used by [Adaptive Application](#page-20-5)s.

«aapFunctionalClust... Network Management

information stored in the Manifest. It is not a standardized Functional Cluster intended to

«aapFunctionalClust... Execution Management daemon-based

«aapFunctionalClust... Vehicle Update and Configuration Management daemon-based

«use»

interface to get latest timestamp.

*Interface Purpose*

[Time Synchronization:](#page-64-1)[:SynchronizedTimeBase](#page-67-0)

[Update and Configuration Management:](#page-112-2)[:](#page-113-1)

[Consumer](#page-67-0)

[PackageManagement](#page-113-1)

<span id="page-123-0"></span>**9.7.3 Registry**

*Name:* Registry *Short Name:* n/a

*Daemon-based:* No

*Category:* Configuration

**9.7.3.1 Defined interfaces**

«aapFunctionalClust... Cryptography daemon-based

«aapFunctionalClust... Communication Management daemon-based

«use»

Registry

Architecture

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «aapFunctionalClust... Log and Trace

«use»

«aapFunctionalClust... Platform Health Management daemon-based

«aapFunctionalClust... Execution Management daemon-based

«use»

«aapFunctionalCluster» Vehicle Update and Configuration Management daemon-based

*Description:* This interface provides functionality to read information that was modeled in the Manifest(s). This

«aapInternal,aapNativeInterface» ManifestAccessor

**Figure 9.84: Users of the Registry interfaces**

[Communication Management](#page-56-2)

[Platform Health Management](#page-108-1)

[Update and Configuration Management](#page-112-2)

[Vehicle Update and Configuration Management](#page-118-1)

[Diagnostic Management](#page-125-2) [Execution Management](#page-39-2)

«aapFunctionalClust... Persistency

[Cryptography](#page-78-1)

[Log and Trace](#page-49-1) [Network Management](#page-62-1)

[Persistency](#page-70-1)

[Raw Data Stream](#page-59-1) [Time Synchronization](#page-64-1)

**Table 9.27: Interfaces provided by Registry to other Functional Clusters**

125 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«use»

«aapFunctionalClust... Diagnostic Management daemon-based

«aapFunctionalClust... Time Synchronization daemon-based

«use» «use»

«use» «use» «use» «use»

<span id="page-124-0"></span>interface is not detailed in this document.

«aapFunctionalClust... Network Management

«use» «use»

*Interface Requiring functional clusters*

*Name:* ManifestAccessor *Technology:* Native interface *Usage:* Internal

**9.7.3.2 Provided interfaces**

«aapFunctionalClust... Communication Management daemon-based

Registry

[ManifestAccessor](#page-124-0)

«aapFunctionalClust... Cryptography daemon-based

Architecture

Registry

«aapInternal» Non-volatile Storage

«use»

Operating System

**Figure 9.85: Interfaces required by Registry**

**Table 9.28: Interfaces required by Registry**

«aapFunctionalCluster» Diagnostic Management

**Figure 9.86: Functional Clusters in category Diagnostics**

*Responsibilities:* [Diagnostic Management](#page-125-2) is responsible for handling diagnostic events produced by the

based on the ISO 14229-1 (UDS) and ISO 13400-2 (DoIP)).

126 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

individual Processes running in an AUTOSAR Runtime for Adaptive Applications. [Diagnostic](#page-125-2) [Management](#page-125-2) stores such events and the associated data persistently according to rendition policies. [Diagnostic Management](#page-125-2) also provides access to diagnostic data for external Diagnostic Clients via standardized network protocols (ISO 14229-5 (UDSonIP) which is

<span id="page-125-2"></span>daemon-based

Non-volatile Storage Registry uses this interface to read the information from the Manifest(s).

**9.7.3.3 Required interfaces**

*Interface Purpose*

<span id="page-125-0"></span>**9.8 Diagnostics**

*Short Name:* diag *Category:* Diagnostics *Daemon-based:* Yes

<span id="page-125-1"></span>**9.8.1 Diagnostic Management**

*Name:* Diagnostic Management

Architecture

**9.8.1.1 Defined interfaces**

*Name:* Conversation *Technology:* Native interface *Usage:* Public API

*Operations:*

**9.8.1.1.1 Common interfaces**

«aapFunctionalCluster» Diagnostic Management

**Figure 9.87: Common interfaces of Diagnostic Management (1 of 2)**

GetAllConversations Get all possible conversations.

GetCurrentActiveConversations Get all currently active conversations.

GetActivityStatus Represents the status of an active conversation.

GetConversation Get one conversation based on given meta information. GetConversationIdentifier Getter for the current identification properties of the

GetDiagnosticSecurityLevel Represents the current active diagnostic Security

GetDiagnosticSecurityLevelShortName Converts the given diagnostic SecurityLevel into the ShortName. GetDiagnosticSession Represents the current active diagnostic session of an active conversation.

GetDiagnosticSessionShortName Converts the given diagnostic session into the Short Name. ResetToDefaultSession Method to reset the current session to the default session. SetActivityNotifier Register a notifier function which is called if the activity is changed. SetDiagnosticSessionNotifier Register a notifier function which is called if the Session is changed.

SetSecurityLevelNotifier Register a notifier function which is called if the

127 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

active conversation.

Level of an active conversation.

SecurityLevel is changed.

Adaptive Application

«aapAPI,aapPortInterface» DTCInformation

«use»

+ Clear() + EnableControlDtc() + GetControlDTCStatus() + GetCurrentStatus() + GetEventMemoryOverflow() + GetNumberOfStoredEntries() + SetControlDtcStatusNotifier() + SetDTCStatusChangedNotifier() + SetEventMemoryOverflowNotifier() + SetNumberOfStoredEntriesNotifier() + SetSnapshotRecordUpdatedNotifier()

«aapRequiredPort» «use»

daemon-based

«aapNativeInterface,aapAPI» Conversation

*Description:* This interface provides functionality to handle diagnostic conversations.

+ GetActivityStatus() + GetAllConversations() + GetConversation(): Conversation + GetConversationIdentifier() + GetCurrentActiveConversations() + GetDiagnosticSecurityLevel() + GetDiagnosticSecurityLevelShortName()

+ GetDiagnosticSession() + GetDiagnosticSessionShortName() + ResetToDefaultSession() + SetActivityNotifier() + SetDiagnosticSessionNotifier() + SetSecurityLevelNotifier()

Architecture

in case the monitor has some conditions or states

*Name:* DTCInformation *Technology:* Port interface

DiagnosticDTCInformationInterface

*Description:* This interface provides operations on DTC information per configured DiagnosticMemory

Clear Method for Clearing a DTC or a group of DTCs. EnableControlDtc Enforce restoring ControlDTCStatus setting to enabled

demands to do so.

DTC setting is changed.

SnapshotRecord is changed.

event memory overflow status changed.

of currently stored fault memory entries changed.

SetDTCStatusChangedNotifier Register a notifier function which is called if a UDS DTC status is changed. SetEventMemoryOverflowNotifier Register a notifier function which is called if the current

SetNumberOfStoredEntriesNotifier Register a notifier function which is called if the number

«aapAPI,aapNativeInterface» MetaInfo

SetSnapshotRecordUpdatedNotifier Register a notifier function which is called if the

+ GetContext() + GetValue()

«aapFunctionalCluster» Diagnostic Management

**Figure 9.88: Common interfaces of Diagnostic Management (2 of 2)**

*Operations:* IsCanceled Returns true in if the diagnostic service execution is

5

128 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

canceled.

Adaptive Application

«use» «use»

daemon-based

*Name:* CancellationHandler *Technology:* Native interface *Usage:* Public API

+ IsCanceled() + SetNotifier()

«aapAPI,aapNativeInterface» CancellationHandler

*Description:* This interface holds a shared state if the processing should be canceled.

GetControlDTCStatus Contains the current status of the ControlDTCStatus. GetCurrentStatus Retrieves the current UDS DTC status byte of the given DTC identifier. GetEventMemoryOverflow Contains the current event memory overflow status. GetNumberOfStoredEntries Contains the number of currently stored fault memory entries. SetControlDtcStatusNotifier Registers a notifier function which is called if the control

*Generated:* No

*Usage:* Public API

destination.

*Meta-model interface type:*

*Operations:*

Architecture

diagnostic service execution is canceled.

«aapAPI,aapPortInterface» Indicator + GetIndicator() + SetNotifier()

«use» «aapRequiredPort»

4

*Description:* This interface specifies a mechanism to provide meta information, i.e. from transport protocol layer,

«aapFunctionalCluster» Diagnostic Management

**Figure 9.89: Interfaces for request handling**

SetCondition Set the current condition.

5

129 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Adaptive Application

«aapAPI,aapPortInterface» OperationCycle + GetOperationCycle() + SetNotifier() + SetOperationCycle()

«use» «aapRequiredPort»

GetValue Get the metainfo value for a given key.

*Operations:* GetContext Get the context of the invocation.

to an interested application.

«aapAPI,aapPortInterface» Condition + GetCondition() + SetCondition()

DiagnosticConditionInterface

*Description:* This interface provides functionality for condition management. *Operations:* GetCondition Get the current condition.

«use» «aapRequiredPort»

**9.8.1.1.2 Interfaces for request handling**

daemon-based

*Name:* Condition *Technology:* Port interface

*Usage:* Public API

*Name:* OperationCycle *Technology:* Port interface

*Generated:* No

*Generated:* No

*Meta-model interface type:*

*Name:* MetaInfo *Technology:* Native interface *Usage:* Public API

SetNotifier Registers a notifier function which is called if the

Architecture

4

GetOperationCycle Get the current OperationCycle.

SetOperationCycle Set the current OperationCycle.

«aapFunctionalCluster» Diagnostic Management

<span id="page-129-0"></span>**Figure 9.90: Interfaces for request handling**

GetSeed Called for any request message. 5

130 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Adaptive Application

SetNotifier Registers a notifier function which is called if the

SetNotifier Register a notifier function which is called if the indicator is updated.

> «aapPortInterface,aapAPI» ServiceValidation + Confirmation() + Offer() + StopOffer() + Validate()

> > «use» «aapRequiredPort»

CompareKey This method is called, when a diagnostic request has

been finished, to notify about the outcome.

OperationCycle is changed.

DiagnosticOperationCycleInterface

*Description:* This interface provides functionality for handling of operation cycles.

DiagnosticIndicatorInterface

*Description:* This interface provides functionality for handling indicators. *Operations:* GetIndicator Get current Indicator.

daemon-based

DiagnosticSecurityLevelInterface

*Description:* This interface provides functionality for handling SecurityAccess requests.

«aapPortInterface,aapAPI» SecurityAccess + CompareKey() + GetSeed() + Offer() + StopOffer()

> «use» «aapRequiredPort»

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:*

*Usage:* Public API

*Name:* Indicator *Technology:* Port interface

*Usage:* Public API

*Name:* SecurityAccess *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

*Generated:* No

Architecture

4

<span id="page-130-0"></span>DiagnosticServiceValidationInterface

*Description:* This interface provides functionality for handling ServiceValidation requests.

*Name:* ServiceValidation *Technology:* Port interface

*Generated:* No

«aapPortInterface,a... Monitor

«use» «aapRequiredPort»

+ ReportMonitorAction() + StopOffer()

*Name:* Monitor *Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

+ Offer()

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

Confirmation This method is called, when a diagnostic request has

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

Validate Called for any request message.

Adaptive Application

«aapPortInterface,aap... GenericDataIdentifier

+ Offer() + Read() + StopOffer() + Write()

«aapFunctionalCluster»

**Figure 9.91: Interfaces for generic request handling**

*Description:* This interface provides functionality to report qualified and unqualified test results and to control

5

131 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Operations:* Offer Enable forwarding of request messages from

«use» «aapRequiredPort»

Diagnostic Management daemon-based

DiagnosticMonitorInterface

debouncing options.

«aapPortInterface,aapAPI» Event + GetDebouncingStatus() + GetDTCNumber() + GetEventStatus() + GetFaultDetectionCounter() + GetLatchedWIRStatus() + GetTestComplete() + SetEventStatusChangedNotifier() + SetLatchedWIRStatus()

«use» «aapRequiredPort» [Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

been finished, to notify about the outcome.

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

«aapPortInterface,aap... GenericUDSService + HandleMessage() + Offer() + StopOffer()

> «use» «aapRequiredPort»

[Diagnostic Management](#page-125-2).

Architecture

AUTOSAR AP R23-11

«aapPortInterface,aap... GenericRoutine

«use» «aapRequiredPort»

+ Offer() + RequestResults() + Start() + Stop() + StopOffer()

completed (corresponds to FDC = -128 or FDC = 127).

4

*Name:* Event *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Name:* GenericDataIdentifier *Technology:* Port interface

*Name:* GenericUDSService *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

DiagnosticEventInterface

*Description:* This interface defines functionality for diagnostic events.

*Meta-model interface type:*

*Operations:*

ReportMonitorAction Report the status information being relevant for error monitoring paths.

[Diagnostic Management](#page-125-2).

StopOffer Disable forwarding of request messages from

GetDTCNumber Returns the DTC-ID related to this event instance.

GetFaultDetectionCounter Returns the current value of Fault Detection Counter of this event.

SetEventStatusChangedNotifier Register a notifier function which is called if a diagnostic event is changed.

GetEventStatus Returns the current diagnostic event status.

GetLatchedWIRStatus Returns the current warning indicator status. GetTestComplete Get the status if the event has matured to test

GetDebouncingStatus Get the current debouncing status.

<span id="page-131-0"></span>SetLatchedWIRStatus Set the warning indicator status.

*Description:* Generic interface to handle ReadDataByIdentifier and WriteDataByIdentifier requests.

5

132 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

Read Called for a ReadDataByIdentifier request for this

<span id="page-131-1"></span>Write Called for a WriteDataByIdentifier request for this

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

DiagnosticDataIdentifier.

DiagnosticDataIdentifier.

DiagnosticDataIdentifierGenericInterface

DiagnosticGenericUdsInterface

*Description:* Generic interface to handle UDS messages.

Architecture

4 HandleMessage Handles an UDS request message.

DiagnosticRoutineGenericInterface

*Description:* Generic interface to handle RoutineControl requests.

*Operations:*

*Meta-model interface type:*

*Operations:*

*Name:* GenericRoutine *Technology:* Port interface

*Generated:* No

*Usage:* Public API

Offer Enable forwarding of request messages from

<span id="page-132-1"></span>StopOffer Disable forwarding of request messages from

Offer Enable forwarding of request messages from

RequestResults Called for RoutineControl with SubFunction

Start Called for RoutineControl with SubFunction

StopOffer Disable forwarding of request messages from

«aapFunctionalCluster»

<span id="page-132-0"></span>**Figure 9.92: Generated interfaces for request handling**

*Description:* Generated interface to handle ReadDataByIdentifier and WriteDataByIdentifier

5

133 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«use» «aapRequiredPort»

«aapPortInterface,aapAPI» DataIdentifier

Adaptive Application

+ Offer() + Read() + StopOffer() + Write()

Diagnostic Management daemon-based

DiagnosticDataIdentifierInterface

«aapPortInterface,aapAPI» Routine

> «use» «aapRequiredPort»

+ Offer() + RequestResults() + Start() + Stop() + StopOffer()

requests.

*Name:* DataIdentifier *Technology:* Port interface

*Usage:* Public API

*Generated:* Yes

*Meta-model interface type:*

Identifier. Stop Called for RoutineControl with SubFunction Stop

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

+ Offer() + Read() + StopOffer()

RoutineIdentifier.

RequestResults request for this Diagnostic

Start request for this DiagnosticRoutine

«aapPortInterface,aapAPI» DataElement

> «use» «aapRequiredPort»

request for this DiagnosticRoutineIdentifier.

Architecture

4

<span id="page-133-0"></span>DiagnosticDataElementInterface

*Description:* Generated interface to handle read requests for DataElements.

<span id="page-133-1"></span>DiagnosticRoutineInterface

*Description:* Generated interface to handle RoutineControl requests.

*Operations:*

*Name:* DataElement *Technology:* Port interface

*Usage:* Public API

*Name:* Routine *Technology:* Port interface

*Usage:* Public API

*Generated:* Yes

*Generated:* Yes

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:*

*Operations:*

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

Offer Enable forwarding of request messages from

RequestResults Called for RoutineControl with SubFunction

Start Called for RoutineControl with SubFunction

StopOffer Disable forwarding of request messages from

134 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Identifier. Stop Called for RoutineControl with SubFunction Stop

Read Called for reading a DataElement.

Read Called for a ReadDataByIdentifier request for this

Write Called for a WriteDataByIdentifier request for this

[Diagnostic Management](#page-125-2).

Diagnostic Management.

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

RoutineIdentifier.

RequestResults request for this Diagnostic

Start request for this DiagnosticRoutine

request for this DiagnosticRoutineIdentifier.

DiagnosticDataIdentifier.

DiagnosticDataIdentifier.

Architecture

**9.8.1.1.3 Interfaces for Upload and Download**

*Name:* UploadService *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Description:* Upload service interface.

*Name:* DownloadService *Technology:* Port interface

*Description:* Download service interface.

*Generated:* No

*Usage:* Public API

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:*

*Operations:*

«aapFunctionalCluster»

<span id="page-134-1"></span>**Figure 9.93: Interfaces for Upload and Download**

Offer Enable forwarding of request messages from

StopOffer Disable forwarding of request messages from

UploadData Called for TransferData following a previous

DownloadData Called for TransferData following a previous

Offer Enable forwarding of request messages from

RequestDownload Called for RequestDownload. 5

135 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

RequestUpload Called for RequestUpload.

RequestUploadExit Called for RequestTransferExit.

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

RequestUpload.

RequestDownload.

[Diagnostic Management](#page-125-2).

Adaptive Application

Diagnostic Application

«aapPortInterface,aap... UploadService

«aapProvidedPort»

«use»

+ Offer() + RequestUpload() + RequestUploadExit() + StopOffer() + UploadData()

Diagnostic Management daemon-based

«aapPortInterface,aap... DownloadService + DownloadData() + Offer() + RequestDownload() + RequestDownloadExit() + StopOffer()

«use»

DiagnosticUploadInterface

<span id="page-134-0"></span>DiagnosticDownloadInterface

«aapProvidedPort»

Architecture

4 RequestDownloadExit Called for RequestTransferExit.

**9.8.1.1.4 Interfaces for Managing Multiple Conditions, Events, and Monitors**

Adaptive Application

«use» «aapRequiredPort»

«aapFunctionalCluster» Diagnostic Management

**Figure 9.94: Interfaces for Managing Multiple Conditions, Events, and Monitors**

DiagnosticMultipleConditionInterface

DiagnosticMultipleEventInterface

*Operations:* GetCondition Get condition state of the requested condition.

*Description:* Interface to implement operations on diagnostic Events with the multiple event interfaces.

5

136 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

SetCondition Set condition state of the requested condition.

GetDTCNumber Returns the DTC-ID related to requested event. GetDebouncingStatus Get the current debouncing status of the requested event.

GetEventStatus Returns the current status of the requested event.

«aapAPI,aapPortInterface» MultipleEvent + GetDebouncingStatus() + GetDTCNumber() + GetEventStatus() + GetFaultDetectionCounter() + SetEventStatusChangedNotifier()

daemon-based

*Name:* MultipleCondition *Technology:* Port interface

*Generated:* No

*Usage:* Public API

*Name:* MultipleEvent *Technology:* Port interface

*Usage:* Public API

*Generated:* No

*Meta-model interface type:*

*Meta-model interface type:*

*Operations:*

+ GetCondition() + SetCondition()

«aapAPI,aapPortInterface» MultipleCondition

*Description:* Interface for multiple condition operations.

«use» «aapRequiredPort»

StopOffer Disable forwarding of request messages from

[Diagnostic Management](#page-125-2).

«aapAPI,aapPortInterface» MultipleMonitor

«use» «aapRequiredPort»

+ ConfigureMonitor() + Offer()

+ ReportMonitorAction() + StopOffer()

Architecture

event is changed. A consecutive call of this method will

Any overloaded ConfigureMonitor shall be only called once per monitor. The monitor can only be used after

for error monitoring paths. Calls with invalid monitor

[Diagnostic Management](#page-125-2) to this handler.

[Diagnostic Management](#page-125-2) to this handler.

overwrite the previous registered notifier.

4

DiagnosticMultipleMonitorInterface

*Description:* Interface to implement monitor operations on the multiple monitor interfaces.

*Name:* MultipleMonitor *Technology:* Port interface

*Generated:* No

*Usage:* Public API

**9.8.1.1.5 Interfaces for State Management**

*Name:* EcuResetRequest *Technology:* Port interface

*Generated:* Yes

*Meta-model interface type:*

*Operations:*

GetFaultDetectionCounter Returns the current value of Fault Detection Counter of the selected event. SetEventStatusChangedNotifier Register a notifier function which is called if a diagnostic

ConfigureMonitor Configures a monitor with counter-based debouncing.

ReportMonitorAction Function to report the status information being relevant

Offer Enable forwarding request messages from

StopOffer Disable forwarding request messages from

«aapFunctionalClust... Diagnostic Management daemon-based

«use» «aapRequiredPort»

<span id="page-136-0"></span>**Figure 9.95: Interfaces for State Management**

5

137 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapFunctionalClust... State Management daemon-based

«aapPortInterface,aapAPI» EcuResetRequest + EnableRapidShutdown() + ExecuteReset() + Offer() + RequestReset() + StopOffer()

this initialization step.

Handle are ignored.

Architecture

4

ExecuteReset Execute the requested reset.

«aapFunctionalCluster» Diagnostic Management

«use» «use»

<span id="page-137-0"></span>**Figure 9.96: Interfaces for the UDS Transportlayer API (1 of 2)**

*Description:* This interface provides functionality for general Transport Protocol handling.

Initialize Initializes the handler.

5

138 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

UDS Transportlayer Extension

*EnableRapidShutdown* Called for subfunction En-/DisableRapidShutdown.

[Diagnostic Management](#page-125-2).

En-/DisableRapidShutdown.

[Diagnostic Management](#page-125-2).

«aapNativeInterface,aapPlatformExtens... UdsTransportProtocolMgr

+ ChannelReestablished() + HandleMessage() + HandlerStopped() + IndicateMessage() + NotifyMessageFailure() + PeriodicTransmitConfirmation() + TransmitConfirmation()

GetHandlerID Return the UdsTransportProtocolHandlerID,

GetPeriodicHandler Returns the corresponding periodic Transport Protocol handler.

NotifyReestablishment Notify the [Diagnostic Management](#page-125-2) core if the given

Start Start processing the implemented UDS Transport Protocol.

construction (ctor call).

channel has been re-established.

which was given to the implementation during

Offer Enable forwarding of request messages from

RequestReset Called for any EcuReset subfunction, except

StopOffer Disable forwarding of request messages from

DiagnosticEcuResetInterface

*Description:* This interface provides functionality for EcuReset requests.

**9.8.1.1.6 Interfaces for UDS Transportlayer API**

«aapNativeInterface,aapPlatformExtens... UdsTransportProtocolHandler

daemon-based

*Name:* UdsTransportProtocolHandler

*Technology:* Native interface *Usage:* Platform extension

*Operations:*

+ GetHandlerID() + GetPeriodicHandler() + Initialize() + NotifyReestablishment()

+ Start() + Stop() + Transmit()

*Meta-model interface type:*

*Operations:*

*Usage:* Public API

Architecture

has been reestablished since the last (Re)Start from the [UdsTransportProtocolHandler](#page-137-0) to which this channel

this is only a request type) from transport layer to

closed down network connections, freed resources,

[IndicateMessage\(\)](#page-138-0) has failure and will not lead to a final

called by core [Diagnostic Management](#page-125-2) at the

4

*Description:* This interface provides functionality to manage messages and their handling.

*Name:* UdsTransportProtocolMgr

*Technology:* Native interface *Usage:* Platform extension

*Operations:*

<span id="page-138-4"></span><span id="page-138-2"></span>Stop Indicate that this instance should terminate. Transmit Transmit a UDS message via the underlying UDS

ChannelReestablished Notification call from the given transport channel, that it

<span id="page-138-1"></span>belongs. HandleMessage Hands over a valid received UDS message (currently

etc...)

NotifyMessageFailure Indicates, that the message indicated via

PeriodicTransmitConfirmation Confirmation of sent messages and number.

TransmitConfirmation Notification about the outcome of a transmit request

<span id="page-138-0"></span>IndicateMessage Indicates a message start.

UDS Transportlayer Extension

«aapFunctionalCluster» Diagnostic Management

«use» «use»

<span id="page-138-3"></span>**Figure 9.97: Interfaces for the UDS Transportlayer API (2 of 2)**

5

139 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

*Name:* UdsMessage *Technology:* Native interface *Usage:* Platform extension

+ AddMetaInfo() + GetPayload() + GetSa() + GetTa() + GetTaType()

«aapNativeInterface,aapPlatformExtensi... UdsMessage

session layer. HandlerStopped Notification from handler, that it has stopped now (e.g.

[HandleMessage\(\)](#page-138-1) call.

handler via [Transmit\(\)](#page-138-2)

«aapNativeInterface,aapPlatformExtens... UdsTransportProtocolPeriodicHandler

+ GetMaxPayloadLength() + GetNumberOfPeriodicMessages() + PeriodicTransmit()

Transport Protocol channel.

Architecture

4 *Description:* Represents an UDS message exchanged between [Diagnostic Management](#page-125-2)'s generic core (Uds

on diagnostic request reception path or diagnostic response transmission path.

*Description:* This interface provides functionality for Transport Protocol handling of periodic messages.

«aapFunctionalCluster» Diagnostic Management

<span id="page-139-0"></span>**Figure 9.98: Interfaces for the DoIP API (1 of 2)**

5

140 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

DoIP Extension

*Operations:*

*Operations:*

*Name:* UdsTransportProtocolPeriodicHandler

*Technology:* Native interface *Usage:* Platform extension

**9.8.1.1.7 Interfaces for DoIP API**

daemon-based

*Name:* DoIPGroupIdentification

*Technology:* Port interface

*Generated:* No

+ GetGidStatus() + Offer() + StopOffer()

«aapPortInterface,aapPlatformExtension» DoIPGroupIdentification

> «use» «aapRequiredPort»

TransportProtocolMgr) and a specific implementation of UdsTransportProtocolHandler

AddMetaInfo Called by the transport plugin to add channel specific meta-info. GetPayload Get the UDS message data starting with the SID (A\_ Data as per ISO).

GetSa Get the source address of the UDS message. GetTa Get the target address of the UDS message.

<span id="page-139-1"></span>GetTaType Get the target address type (phys/func) of the UDS message.

GetMaxPayloadLength Reports the maximum payload length supported for a

GetNumberOfPeriodicMessages Reports the Transport Protocol implementation and

PeriodicTransmit Sends all the messages in the list in the given order.

«aapPortInterface,aapPlatformExtension» DoIPActivationLine

> «use» «aapRequiredPort»

+ GetActivationLineState() + GetNetworkInterfaceId()

+ UpdateActivationLineState()

+ Offer() + StopOffer()

single periodic transmission on the channel.

connection specific number of periodic messages.

Architecture

4

GetGidStatus Called to get the current GID state for the DoIP protocol.

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

«aapPortInterface,aapPlatformExtension» DoIPTriggerVehicleAnnouncement + GetDoIPTriggerVehicleAnnouncement() + TriggerVehicleAnnouncement()

> «use» «aapProvidedPort»

Offer Enable forwarding of request messages from

StopOffer Disables forwarding of request messages from

GetActivationLineState Get the current activation line state.

UpdateActivationLineState Update current activation line state.

DoIP Extension

«aapFunctionalCluster» Diagnostic Management

<span id="page-140-1"></span>**Figure 9.99: Interfaces for the DoIP API (2 of 2)**

5

141 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

GetNetworkInterfaceId Get the network interface Id for which this instance is responsible.

Offer Enable provision of the activation line state to

StopOffer Disable provision of the activation line state to

DiagnosticDoIPGroupIdentificationInterface

*Description:* This interface provides functionality to get the GID state of the DoIP protocol.

<span id="page-140-0"></span>DiagnosticDoIPActivationLineInterface

*Description:* This interface provides functionality to control the DoIP activation line.

«aapPortInterface,aapPlatformExtension» DoIPPowerMode

> «use» «aapRequiredPort»

DiagnosticDoIPPowerModeInterface

+ GetDoIPPowerMode()

*Meta-model interface type:*

*Operations:*

*Meta-model interface type:*

*Operations:*

*Usage:* Platform extension

*Name:* DoIPActivationLine *Technology:* Port interface

*Usage:* Platform extension

daemon-based

*Name:* DoIPPowerMode *Technology:* Port interface

*Usage:* Platform extension

*Generated:* No

*Meta-model interface type:* + Offer() + StopOffer()

*Generated:* No

Architecture

4

DiagnosticDoIPTriggerVehicleAnnouncementInterface

*Operations:* GetDoIPTriggerVehicleAnnouncement Get the [DoIPTriggerVehicleAnnouncement](#page-141-0) interface.

[Diagnostic Management](#page-125-2) does not provide any interfaces to other Functional Clus-

«aapFunctionalCluster»

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

**Figure 9.100: Interfaces required by Diagnostic Management**

142 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapRequiredPort»

Diagnostic Management daemon-based

«aapFunctionalCluster» Persistency

«aapAPI,aapPortInterface» FileStorage

«use» «aapRequiredPort»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

*Description:* This interface provides functionality to trigger a vehicle announcement via DoIP.

GetDoIPPowerMode Called to get the current Power Mode for the DoIP protocol. Offer Enable forwarding of request messages from

<span id="page-141-0"></span>StopOffer Disable forwarding of request messages from

TriggerVehicleAnnouncement Send out vehicle announcements on the given network interface Id.

[Diagnostic Management](#page-125-2).

[Diagnostic Management](#page-125-2).

«aapAPI,aapNativeInterface» Logger

«aapFunctionalCluster» Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«use» «use»

*Description:* This interface provides functionality to control the power mode via DoIP.

*Name:* DoIPTriggerVehicleAnnouncement

*Technology:* Port interface

*Usage:* Platform extension

**9.8.1.2 Provided interfaces**

**9.8.1.3 Required interfaces**

*Generated:* No

*Operations:*

*Meta-model interface type:*

ters.

Architecture

«aapFunctionalCluster» Diagnostic Management

«use» «use»

**Figure 9.101: Security-related Interfaces required by Diagnostic Management**

«aapFunctionalClust... Diagnostic Management daemon-based

«aapPortInterface,aapAPI» EcuResetRequest + EnableRapidShutdown() + ExecuteReset() + Offer() + RequestReset() + StopOffer()

«use» «aapRequiredPort»

«aapFunctionalClust... State Management daemon-based

**Figure 9.102: Interfaces required by Diagnostic Management from State Management**

«aapFunctionalClust... Diagnostic Management daemon-based

> «aapInternal» TCP/IP Stack

«use»

Operating System

**Figure 9.103: Interfaces required by Diagnostic Management from external components**

configuration information from the Manifests.

ManifestAccessor [Diagnostic Management](#page-125-2) shall use this interface to read its

[Cryptography:](#page-78-1)[:CryptoStack](#page-78-2) This interface may be used e.g., to access keys for secure diagnostics. 5

143 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

TCP/IP Stack This interface is used for DoIP Transport Protocols.

«aapAPI,aapNativeInterface» CryptoStack

«aapFunctionalCluster» Cryptography

daemon-based

daemon-based

+ ReportEvent()

daemon-based

*Interface Purpose*

«aapPortInterface,aapAPI» EventReporter

«aapFunctionalCluster» Intrusion Detection System Manager Architecture

This interface should be used to realize UDS Service 0x28 -

This interface is used to control a DoIP Transport Layer implementation.

This interface is used to control a DoIP Transport Layer implementation.

This interface is used to access an UDS Transport Layer implementation.

This interface is used to access an UDS Transport Layer implementation.

This interface is used to access an UDS Transport Layer implementation.

[Diagnostic Management](#page-125-2) uses this interface to report standardized

supervision of its daemon process(es) by [Platform Health](#page-108-1)

4

CommunicationControl.

DataByIdentifier requests.

[Diagnostic Management:](#page-125-2)[:DataIdentifier](#page-132-0) This interface is used to handle ReadDataByIdentifier and Write

[Diagnostic Management:](#page-125-2)[:DoIPActivationLine](#page-140-0) This interface is used to control a DoIP Transport Layer implementation.

[Diagnostic Management:](#page-125-2)[:DoIPPowerMode](#page-140-1) This interface is used to control a DoIP Transport Layer implementation.

[Diagnostic Management:](#page-125-2)[:GenericDataIdentifier](#page-131-0) This interface is used to handle ReadDataByIdentifier and Write

[Diagnostic Management:](#page-125-2)[:UdsMessage](#page-138-3) This interface is used to access an UDS Transport Layer implementation.

[Diagnostic Management:](#page-125-2)[:GenericRoutine](#page-132-1) This interface is used to handle RoutineControl requests.

[Diagnostic Management:](#page-125-2)[:Routine](#page-133-1) This interface is used to handle RoutineControl requests. [Diagnostic Management:](#page-125-2)[:SecurityAccess](#page-129-0) This interface is used to handle SecurityAccess requests. [Diagnostic Management:](#page-125-2)[:ServiceValidation](#page-130-0) This interface is used to handle ServiceValidation requests.

DataByIdentifier requests.

[Management](#page-125-2) daemon process(es).

[Diagnostic Management:](#page-125-2)[:DataElement](#page-133-0) This interface is used to handle read DataElement requests.

[Diagnostic Management:](#page-125-2)[:DownloadService](#page-134-0) This interface is used to handle download requests. [Diagnostic Management:](#page-125-2)[:EcuResetRequest](#page-136-0) This interface is used to handle reset requests.

[Diagnostic Management:](#page-125-2)[:GenericUDSService](#page-131-1) This interface is used to handle UDS requests.

[Diagnostic Management:](#page-125-2)[:UploadService](#page-134-1) This interface is used to handle upload requests.

[Persistency:](#page-70-1)[:FileStorageOperations](#page-71-2) This interface is used to read and write data to files. [Persistency:](#page-70-1)[:KeyValueStorageOperations](#page-73-1) This interface should be used to persist key-value data. [Persistency:](#page-70-1)[:PersistencyHandlingOperations](#page-74-2) This interface is used for general persistency handling. [Persistency:](#page-70-1)[:FileStorage](#page-71-0) This interface is used to read and write data to files. [Persistency:](#page-70-1)[:KeyValueStorage](#page-73-0) This interface should be used to persist key-value data. [Persistency:](#page-70-1)[:ReadAccessor](#page-71-3) This interface is used to read and write data to files. [Persistency:](#page-70-1)[:ReadWriteAccessor](#page-72-2) This interface is used to read and write data to files.

[Execution Management:](#page-39-2)[:ExecutionClient](#page-40-2) This interface is used to report the status of the [Diagnostic](#page-125-2)

security events. [Log and Trace:](#page-49-1)[:Logger](#page-49-2) [Diagnostic Management](#page-125-2) shall use this interface to log standardized messages.

[Platform Health Management:](#page-108-1)[:SupervisedEntity](#page-109-0) [Diagnostic Management](#page-125-2) should use this interface to enable

[Management](#page-108-1).

**Table 9.29: Interfaces required by Diagnostic Management**

144 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Interface Purpose*

[Diagnostic Management:](#page-125-2):Communication

[Diagnostic Management:](#page-125-2)[:DoIPGroup](#page-139-0)

[Diagnostic Management:](#page-125-2)[:DoIPTriggerVehicle](#page-141-0)

[Diagnostic Management:](#page-125-2)[:UdsTransportProtocol](#page-137-0)

[Diagnostic Management:](#page-125-2)[:UdsTransportProtocol](#page-138-4)

[Diagnostic Management:](#page-125-2)[:UdsTransportProtocol](#page-139-1)

[Intrusion Detection System Manager:](#page-102-1)[:Event](#page-103-0)

Control

[Identification](#page-139-0)

[Announcement](#page-141-0)

[Handler](#page-137-0)

[Reporter](#page-103-0)

[PeriodicHandler](#page-139-1)

[Mgr](#page-138-4)

Architecture

A brief description how the actor triggers

A brief description how the actor participates the use case.

A brief description of the reason for

A brief description of the condition for

A brief description of the scenario.

including the use case.

extending this use case.

This chapter provides an overview of the use cases of the AUTOSAR Adaptive Platform. The use cases are defined on the level of the Functional Clusters in the AUTOSAR Adaptive Platform. The chapter structure corresponds to the Building Block

The use cases in this chapter are specified in a solution-neutral way. As a consequence, include and extend relationships are used sparingly to avoid "programming" with use cases. Please refer to the individual scenarios in chapter [11](#page-162-0) that provide a detailed insight how the use cases could be implemented and how they refer to each

The use cases are described using tables that are based on the template shown in Table [10.1.](#page-144-1) Some rows are optional and will be left out if empty. Each use case has one or more scenarios. The default scenarios show a successful execution of the use

*Supporting:* If yes, this use case is defined just for factoring out common behavior by

*Base use case:* The name of the use case that this use cases specializes. This row is optional.

*Preconditions:* A list of preconditions that need to be fulfilled before the use case can be

*Postconditions:* A list of postconditions that need to be fulfilled after the use case has been

**Table 10.1: Template for Use Cases**

145 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Invariants:* A list of invariants that need to be fulfilled before the use case can be

means of include or extend relationships only. The use case is not triggered directly by an actor and usually does not have own scenarios. This row is

executed, while the use case is executed, and after the use case has been

the use case.

case. Other scenarios show error or alternate cases.

The name of an actor that triggers this use case. This row

The name of an actor that participates in this use case.

The name of an use case that is included by this use case. This

The name of an use case that extends this use case. This row

This row is optional.

row is optional.

is optional.

executed.

executed.

executed. *Scenarios:* The name of the scenario. This row is optional.

*Description:* A brief description of this use case.

optional.

is optional.

<span id="page-144-1"></span>*Name:* The name of this use case

<span id="page-144-0"></span>**10 Use-Case View**

View in Section [9.](#page-38-0)

other.

*Triggering Actors:*

*Participating Actors:*

*Included use cases:*

*Extending use*

*cases:*

Architecture

Adaptive Platform

«aapParticipates» daemon-based

Operating System The [Operating System](#page-21-3) triggers this

use case by starting [Execution](#page-39-2) [Management](#page-39-2) as the first process of the AUTOSAR Adaptive Platform. The [Operating System](#page-21-3) also participates in this use case by starting processes.

This use case is included to perform the transition to the Machine Function Group State named Startup.

«aapTriggers»

**Figure 10.1: Use cases for Execution Management**

*Description:* This use case describes the start of the AUTOSAR Adaptive Platform.

*Preconditions:* • The base software, for example a operating system or a hypervisor, is

*Invariants:* • The configuration of the base software remains unchanged, in particular the

*Postconditions:* • The standardized Machine Function Group State named Startup

5

146 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Change Function Group](#page-146-1)

initialized and running.

has been entered.

processes of base software.

«aapTriggers»

«aapFunctionalCluster» State Management

«aapFunctionalCluster» Platform Health Management

daemon-based

Execution Management

«aapUseCase» Start Adaptive Platform

«aapUseCase» Change Function Group State

«include»

«aapUseCase» Shutdown Adaptive Platform

«include»

<span id="page-145-0"></span>**10.1 Runtime**

<span id="page-145-1"></span>**10.1.1 Execution Management**

Operating System (from Actors)

<span id="page-145-2"></span>**10.1.1.1 Start Adaptive Platform**

*Triggering Actors:*

*Included use cases:*

*Name:* Start Adaptive Platform

[State](#page-146-1)

Adaptive Application (from Actors)

«aapTriggers»

«aapTriggers»

«aapParticipates»

«aapParticipates»

Architecture

This is the default scenario showing the startup of the Adaptive Platform with an supervision of Adaptive Applications. It therefore includes the startup of

[Platform Health Management](#page-108-1) that performs supervision and the startup of an Adaptive Application that is supervised as part of the Startup Machine Function Group State. Additional Functional Clusters and Application processes may need to be started in addition depending on the Adaptive Platform implementation

and project-specific needs.

case by requesting the standardized Machine Function Group State

this use case by starting and stopping

This use case is included to perform the transition to the Machine Function Group State named Shutdown.

This is the default scenario showing the regular shutdown of the Adaptive Platform. It includes the shutdown of [Platform Health Management](#page-108-1) that performs supervision of applications.

named Shutdown.

4

**Table 10.2: Use-Case Start Adaptive Platform**

*Description:* This use case describes the shutdown of the AUTOSAR Adaptive Platform.

**Table 10.3: Use-Case Shutdown Adaptive Platform**

147 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

State Management [State Management](#page-43-1) triggers this use

Operating System The [Operating System](#page-21-3) participates in

processes.

*Scenarios:* [Start Adaptive Platform](#page-162-3)

<span id="page-146-0"></span>**10.1.1.2 Shutdown Adaptive Platform**

*Name:* Shutdown Adaptive Platform

[State](#page-146-1)

*Scenarios:* [Shutdown Adaptive](#page-164-0)

<span id="page-146-1"></span>**10.1.1.3 Change Function Group State**

[Platform with](#page-164-0)

[Applications](#page-164-0)

[Change Function Group](#page-146-1)

*Postconditions:* • The AUTOSAR Adaptive Platform has been shutdown.

[Supervision of Adaptive](#page-164-0)

*Triggering Actors:*

*Participating Actors:*

*Included use cases:*

*Preconditions:* None *Invariants:* None

[with Supervision of](#page-162-3) [Adaptive Applications](#page-162-3) Architecture

case by requesting a Function Group State from [Execution Management](#page-39-2).

participates in this use case by reporting its execution state to [Execution](#page-39-2)

participates in this use case by using

coordination with supervision checkpoints.

This is the default scenario showing the regular change of a Function Group

information from [Execution](#page-39-2) [Management](#page-39-2) about processes to be newly started or terminated for

this use case by starting / stopping processes as requested by [Execution](#page-39-2)

*Name:* Change Function Group State

*Triggering Actors:*

*Participating Actors:*

*Preconditions:* None

<span id="page-147-0"></span>**10.1.2 State Management**

*Scenarios:* [Change Function Group](#page-165-0) [State](#page-165-0)

Adaptive Application

«aapTriggers»

*Description:* This use case describes the change of a Function Group State. The use

See Sections [13.2](#page-184-0) and [13.3](#page-184-1) for details.

case is applicable to both, Function Group States defined by an application as well as predefined Function Group States of the AUTOSAR Adaptive Platform (i.e., Machine Function Group State).

State Management [State Management](#page-43-1) triggers this use

Operating System The [Operating System](#page-21-3) participates in

Adaptive Application The [Adaptive Application](#page-20-5)

Platform Health Management [Platform Health Management](#page-108-1)

State.

Adaptive Platform

«aapParticipates»

«aapTriggers»

«aapFunctionalCluster» Execution Management

«aapFunctionalCluster» Platform Health Management

daemon-based

daemon-based

*Invariants:* • The configuration of the base software remains unchanged, in particular the

*Postconditions:* • The requested Function Group State has been entered successfully.

**Table 10.4: Use-Case Change Function Group State**

State Management

«aapUseCase» Change System State

«aapUseCase» Recover from Supervision Failure

**Figure 10.2: Use cases for State Management**

148 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«include»

processes of base software.

[Management](#page-39-2).

[Management](#page-39-2).

Architecture

this use case by changing the value of the

field [Trigger](#page-44-2) in a [TriggerIn](#page-44-3) or [TriggerInOut](#page-44-4) service interface.

this use case by requesting a start or termination of processes from the

state change reaction by [State](#page-43-1) [Management](#page-43-1) after a change to a [TriggerIn](#page-44-3) or [TriggerInOut](#page-44-4) service

demonstrating how a change to a [TriggerIn](#page-44-3) or [TriggerInOut](#page-44-4) service interface does not lead to a state change reaction by [State Management](#page-43-1).

Operating System.

<span id="page-148-0"></span>**10.1.2.1 Change System State**

*Triggering Actors:*

*Participating Actors:*

*Scenarios:*

*Triggering Actors:*

*Included use cases:*

*Invariants:* None

*Name:* Change System State

*Description:* This use case describes the change the state of the system (i.e., the configuration and extent of the running Processes).

*Postconditions:* • The system state (i.e. the configuration and extent of running Processes)

*Preconditions:* • The system is not in Machine State Shutdown.

has changed.

<span id="page-148-1"></span>**10.1.2.2 Recover from Supervision Failure**

*Name:* Recover from Supervision Failure

Adaptive Application The [Adaptive Application](#page-20-5) triggers

Execution Management [Execution Management](#page-39-2) participates in

[Change System State](#page-167-1) This is the default scenario showing a

[Reject Trigger Input](#page-167-2) This is an alternate scenario

**Table 10.5: Use-Case Change System State**

*Description:* This use case describes the recovery from a supervision failure reported by

*Preconditions:* • [State Management](#page-43-1) needs to be registered with the [RecoveryAction](#page-109-1) interface of [Platform Health Management](#page-108-1). 5

149 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Platform Health Management [Platform Health Management](#page-108-1)

[Change System State](#page-148-0) This use case is included to perform

triggers this use case.

new system state.

recovery by requesting a transition to a

[Platform Health Management](#page-108-1).

interface.

Architecture

This is the default scenario showing a recovery from a supervision failure by switching to a new system state.

4

**Table 10.6: Use-Case Recover from Supervision Failure**

The use cases for [Time Synchronization](#page-64-1) are separated into use cases for Time Synchronization Master (see Section [10.2.1.1\)](#page-149-2) and Time Synchronization Slave (see

> Time Synchronization Adaptive Platform

> > «aapUseCase» Set Value of Time Base

«aapUseCase» Provide Measurement Data

*Invariants:* None

<span id="page-149-0"></span>**10.2 Communication**

<span id="page-149-1"></span>**10.2.1 Time Synchronization**

Section [10.2.1.2\)](#page-150-0) are described below.

<span id="page-149-2"></span>**10.2.1.1 Time Synchronization Master**

<span id="page-149-3"></span>**10.2.1.1.1 Set Value Of Time Base**

Adaptive Application (from Actors)

«aapTriggers»

**Figure 10.3: Use cases for Time Synchronization Master**

150 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapTriggers»

*Postconditions:* No postconditions defined at the moment.

*Scenarios:* [Recover from Supervision](#page-168-0) [Failure](#page-168-0)

Architecture

this use case by providing a value for the

this use case by providing detailed timing

document due to its simplicity.

update of the time base value.

*Name:* Set Value Of Time Base

**10.2.1.1.2 Provide Measurement Data**

*Name:* Provide Measurement Data

<span id="page-150-0"></span>**10.2.1.2 Time Synchronization Slave**

Adaptive Application (from Actors)

*Triggering Actors:*

*Triggering Actors:*

*Preconditions:* None *Invariants:* None *Postconditions:* None

*Preconditions:* None *Invariants:* None *Postconditions:* None

*Description:* This use case describes setting the value of a time base.

*Scenarios:* [Set Value Of Time Base](#page-169-2) This is a default scenario showing the

**Table 10.7: Use-Case Set Value Of Time Base**

*Description:* This use case describes providing measurement data such as timing details.

*Scenarios:* Provide Measurement Data This scenario is not detailed in this

«aapTriggers»

**Figure 10.4: Use cases for Time Synchronization Slave**

151 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapTriggers»

**Table 10.8: Use-Case Provide Measurement Data**

Time Synchronization Adaptive Platform

«aapUseCase» Get Value of Time Base

«aapUseCase» Receive Notification

Adaptive Application The [Adaptive Application](#page-20-5) triggers

data.

Adaptive Application The [Adaptive Application](#page-20-5) triggers

time base.

Architecture

this use case by asking for a time value.

retrieval of the time base value by an

this use case by registering status change

reception of a notification by the [Adaptive Application](#page-20-5) in case of either a change of the synchronization status or user data, or a leap jump.

[Adaptive Application](#page-20-5).

<span id="page-151-2"></span>**10.2.1.2.1 Get Value Of Time Base**

*Name:* Get Value Of Time Base

*Triggering Actors:*

*Triggering Actors:*

*Invariants:* None *Postconditions:* None

<span id="page-151-0"></span>**10.3 Storage**

<span id="page-151-1"></span>**10.3.1 Persistency**

persistent storage.

*Preconditions:* None *Invariants:* None *Postconditions:* None

<span id="page-151-3"></span>**10.2.1.2.2 Receive Notification**

*Name:* Receive Notification

*Description:* This use case describes getting the value of a time base.

*Description:* This use case describes receiving of a notification.

Synchronization Slave.

*Preconditions:* The [Adaptive Application](#page-20-5) needs to be registered with the Time

*Scenarios:* [Receive Notification](#page-170-0) This is a default scenario showing the

**Table 10.10: Use-Case Receive Notification**

The use cases for [Persistency](#page-70-1) are organized into three categories. Section [10.3.1.1](#page-152-0) lists the use cases for reading persistent data. Section [10.3.1.2](#page-154-0) lists the use cases for storing persistent data. Section [10.3.1.3](#page-156-0) lists the use cases related to monitoring of

152 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

*Scenarios:* [Get Value Of Time Base](#page-169-3) This is a default scenario showing the

**Table 10.9: Use-Case Get Value Of Time Base**

Adaptive Application The [Adaptive Application](#page-20-5) triggers

Adaptive Application The [Adaptive Application](#page-20-5) triggers

notifier.

Architecture

Adaptive Platform

«aapUseCase» Read Persistent Data with Unique ID

«aapUseCase» Read Persistent Data from File

«aapUseCase» Decrypt Persistent Data

Adaptive Application The [Adaptive Application](#page-20-5) triggers

Operating System The [Operating System](#page-21-3) participates in

[Decrypt Persistent Data](#page-153-0) [Decrypt Persistent Data](#page-153-0) extends

**Table 10.11: Use-Case Read Persistent Data from File**

153 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

this use case.

underlying storage.

Persistency

«extend»

**Figure 10.5: Use Cases for Reading Persistent Data**

«aapUseCase» Read Persistent Data

«aapUseCase» Detect and Correct Data Errors

*Description:* This use case describes reading persistent data from a file.

[Detect and Correct Data](#page-154-1)

«extend»

<span id="page-152-0"></span>**10.3.1.1 Read Persistent Data**

«aapParticipates»

<span id="page-152-1"></span>**10.3.1.1.1 Read Persistent Data from File**

*Name:* Read Persistent Data from File

*Base use case:* Read Persistent Data

[Errors](#page-154-1)

*Preconditions:* • The requested file exists.

*Scenarios:* [Read Persistent Data](#page-171-2) [from File](#page-171-2)

*Invariants:* None *Postconditions:* None

«aapTriggers»

Adaptive Application (from Actors)

Operating System (from Actors)

*Triggering Actors:*

*Participating Actors:*

*Extending use*

*cases:*

Architecture

AUTOSAR AP R23-11

«aapFunctionalCluster» Cryptography

daemon-based

this use case by providing access to the

[Detect and Correct Data Errors](#page-154-1) extends this use case if redundancy is configured in the Manifest (see

PersistencyRedundancyHandling).

this use case if encryption is configured in the Manifest (see PersistencyDeploymentToCryptoKeySlotMapping or PersistencyDeploymentElement-

This is the default scenario showing how persistent data is read from a file.

ToCryptoKeySlotMapping).

«aapParticipates»

this use case by providing access to the

[Detect and Correct Data Errors](#page-154-1) extends this use case if redundancy is configured in the Manifest (see

PersistencyRedundancyHandling).

this use case if encryption is configured in the Manifest (see PersistencyDeploymentToCryptoKeySlotMapping or PersistencyDeploymentElement-

This is the default scenario showing how data is read with a unique ID (key).

ToCryptoKeySlotMapping).

<span id="page-153-1"></span>**10.3.1.1.2 Read Persistent Data with Unique ID**

*Name:* Read Persistent Data With Unique ID

[Detect and Correct Data](#page-154-1)

(key).

*Base use case:* Read Persistent Data

[Errors](#page-154-1)

*Preconditions:* • The requested unique ID (key) exists.

[with Unique ID](#page-172-0)

*Description:* This use case describes decryption of persistent data.

*Scenarios:* [Read Persistent Data](#page-172-0)

<span id="page-153-0"></span>**10.3.1.1.3 Decrypt Persistent Data**

*Name:* Decrypt Persistent Data

*Triggering Actors:*

*Participating Actors:*

*Extending use*

*Invariants:* None *Postconditions:* None

*Supporting:* Yes

*Preconditions:* None *Invariants:* None *Postconditions:* None

*Participating Actors:*

*cases:*

*Description:* This use case describes reading persistent data associated with a unique ID

**Table 10.12: Use-Case Read Persistent Data With Unique ID**

**Table 10.13: Use-Case Decrypt Persistent Data**

154 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Adaptive Application The [Adaptive Application](#page-20-5) triggers

Operating System The Operating System participates in

[Decrypt Persistent Data](#page-153-0) [Decrypt Persistent Data](#page-153-0) extends

Cryptography [Cryptography](#page-78-1) participates in this use

case by decrypting data.

this use case.

underlying storage.

Architecture

«aapFunctionalCluster» Cryptography

daemon-based

<span id="page-154-1"></span>**10.3.1.1.4 Detect and Correct Data Errors**

*Name:* Detect and Correct Data Errors

correction.

«aapParticipates»

<span id="page-154-2"></span>**10.3.1.2.1 Store Persistent Data in File**

*Name:* Store Persistent Data in File

«aapTriggers»

*Supporting:* Yes *Preconditions:* None *Invariants:* None *Postconditions:* None

<span id="page-154-0"></span>**10.3.1.2 Store Persistent Data**

Adaptive Application (from Actors)

Operating System (from Actors)

*Triggering Actors:*

*Description:* This use case describes detection of errors in persistent data and their

**Table 10.14: Use-Case Detect and Correct Data Errors**

Persistency

**Figure 10.6: Use Cases for Storing Persistent Data**

5

155 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapUseCase» Encrypt Persistent Data

*Description:* This use case describes storing persistent data in a file.

«extend»

«aapUseCase» Store Persistent Data Adaptive Platform

«aapUseCase» Store Persistent Data with Unique ID

«aapUseCase» Store Persistent Data in File

«aapParticipates»

Adaptive Application The [Adaptive Application](#page-20-5) triggers

this use case.

Architecture

this use case by providing access to the

this use case if encryption is configured in the Manifest (see PersistencyDeploymentToCryptoKeySlotMapping or PersistencyDeploymentElement-

This is the default scenario showing how

this use case by providing access to the

this use case if encryption is configured in the Manifest (see PersistencyDeploymentToCryptoKeySlotMapping or PersistencyDeploymentElement-

This is the default scenario showing how persistent data is stored with a unique ID

ToCryptoKeySlotMapping).

ToCryptoKeySlotMapping).

persistent data is stored in a file.

4

**Table 10.15: Use-Case Store Persistent Data in File**

*Description:* This use case describes storing persistent data associated with an unique ID

Adaptive Application The [Adaptive Application](#page-20-5) triggers

Operating System The [Operating System](#page-21-3) participates in

[Encrypt Persistent Data](#page-156-1) [Encrypt Persistent Data](#page-156-1) extends

(key).

**Table 10.16: Use-Case Store Persistent Data with Unique ID**

156 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

this use case.

underlying storage.

Operating System The [Operating System](#page-21-3) participates in

[Encrypt Persistent Data](#page-156-1) [Encrypt Persistent Data](#page-156-1) extends

underlying storage.

*Participating Actors:*

*Extending use*

*Invariants:* None *Postconditions:* None

*cases:*

*Triggering Actors:*

*PArticipating Actors:*

*Extending use*

*Invariants:* None *Postconditions:* None

*cases:*

*Base use case:* Store Persistent Data

*Preconditions:* • The requested file exists.

*Scenarios:* [Store Persistent Data in](#page-173-0) [File](#page-173-0)

<span id="page-155-0"></span>**10.3.1.2.2 Store Persistent Data with Unique ID**

*Name:* Store Persistent Data with Unique ID

*Preconditions:* • The requested unique ID (key) exists.

[with Unique ID](#page-173-1)

*Scenarios:* [Store Persistent Data](#page-173-1)

(key).

*Base use case:* Store Persistent Data

Architecture

scenario by encrypting persistent data.

<span id="page-156-1"></span>**10.3.1.2.3 Encrypt Persistent Data**

*Name:* Encrypt Persistent Data

*Supporting:* Yes

*Preconditions:* None *Invariants:* None *Postconditions:* None

<span id="page-156-0"></span>**10.3.1.3 Monitoring**

<span id="page-156-2"></span>**10.3.1.3.1 Get Storage Size**

*Triggering Actors:*

*Participating Actors:*

*Name:* Get Storage Size

*Participating Actors:*

*Description:* This use case describes the encryption of persistent data.

Adaptive Application (from Actors)

Operating System (from Actors)

by persistent data.

Cryptography The [Cryptography](#page-78-1) participates in this

Adaptive Platform Persistency

«aapUseCase» Get Storage Size

**Table 10.17: Use-Case Encrypt Persistent Data**

«aapParticipates»

**Figure 10.7: Use Cases for Monitoring**

*Description:* This use case describes determining the size of the storage space occupied

5

157 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Adaptive Application The [Adaptive Application](#page-20-5) triggers

Operating System The [Operating System](#page-21-3) participates in

this use case.

from underlying storage.

this use case by providing information

«aapTriggers»

Architecture

information about occupied storage space

information about occupied storage space

«aapFunctionalCluster» Intrusion Detection System Manager

daemon-based

4

**Table 10.18: Use-Case Get Storage Size**

Firewall

«aapUseCase» Switch Firewall State

«aapUseCase» Report Security Event

«aapTriggers» «aapParticipates»

**Figure 10.8: Use cases for Firewall**

5

158 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Get FileStorage Size](#page-174-0) This scenario shows how to obtain

[Get KeyValueStorage Size](#page-175-2) This scenario shows how to obtain

Adaptive Platform

Adaptive Application The [Adaptive Application](#page-20-5) triggers

this use case.

of a [FileStorage.](#page-71-0)

of a [KeyValueStorage.](#page-73-0)

*Preconditions:* None *Invariants:* None *Postconditions:* None

*Scenarios:*

<span id="page-157-0"></span>**10.4 Security**

<span id="page-157-1"></span>**10.4.1 Firewall**

Adaptive Application (from Actors)

«aapTriggers»

«aapParticipates»

*Description:* This use case describes switching the firewall state.

Operating System (from Actors)

<span id="page-157-2"></span>**10.4.1.1 Switch Firewall State**

*Triggering Actors:*

*Name:* Switch Firewall State

Architecture

this use case by applying the firewall rules associated with the target firewall state to its TCP/IP stack or, for example, a

use case by informing the [Firewall](#page-106-1) that a message was received that matches a configured rule for blocked messages.

[Intrusion Detection System](#page-102-1) [Manager](#page-102-1) participates in this use case by handling the generated Security

reporting of a security event.

4

*Postconditions:* • The active firewall state has changed to the requested target state.

*Description:* This use case describes reporting a Security Event to [Intrusion](#page-102-1)

*Preconditions:* • A rule for blocked messages and a corresponding Security Event have

[Intrusion Detection System Manager](#page-102-1). *Scenarios:* [Report Security Event](#page-176-2) This is the default scenario showing the

**Table 10.20: Use-Case Report Security Event**

159 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

configured rule for blocked messages.

been configured in the Manifest.

*Postconditions:* • A Security Event has been generated and forwarded to the

Intrusion Detection System

Manager

*Scenarios:* [Switch Firewall State](#page-175-3) This is the default scenario showing the

**Table 10.19: Use-Case Switch Firewall State**

implementation.

Operating System The [Operating System](#page-21-3) participates in

• The configured firewall rules have been applied to the underlying firewall

[Detection System Manager](#page-102-1) if a message is received that matches a

Operating System The [Operating System](#page-21-3) triggers this

Event.

hardware firewall.

switch of the firewall state.

*Participating Actors:*

*Triggering Actors:*

*Participating Actors:*

*Invariants:* None

*Preconditions:* None *Invariants:* None

<span id="page-158-0"></span>**10.4.1.2 Report Security Event**

*Name:* Report Security Event

Architecture

«aapFunctionalClust... State Management daemon-based

case by receiving "alive" notification from the [Platform Health Management](#page-108-1)

<span id="page-159-0"></span>**10.5 Safety**

*Participating Actors:*

*Preconditions:* None

*Postconditions:* None

<span id="page-159-1"></span>**10.5.1 Platform Health Management**

Platform Health Management

«aapUseCase» Manage Watchdog

**Figure 10.9: Use case for Manage Watchdog**

*Triggering Event:* The use case is triggered by an internal event (successfull supervision cycle).

*Scenarios:* [Manage Watchdog](#page-176-3) This scenario shows managing the

Platform Health Management

«aapUseCase» Report Supervision Failure

«aapParticipates» «aapParticipates»

**Table 10.21: Use-Case Manage Watchdog**

**Figure 10.10: Use case for Report Supervision Failure**

<span id="page-159-3"></span>160 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Adaptive Platform

«aapParticipates» «aapParticipates»

*Description:* This use case describes managing the watchdog.

*Invariants:* Maximum time to reset the watchdog has not expired.

Adaptive Platform

Watchdog The [Watchdog](#page-21-4) participates in this use

periodically.

watchdog.

«aapFunctionalCluster» State Management daemon-based

**10.5.1.1 Manage Watchdog**

Watchdog (from Actors)

<span id="page-159-2"></span>*Name:* Manage Watchdog

**10.5.1.2 Report Supervision Failure**

Watchdog (from Actors)

Architecture

use case by handling recovery.

of a supervision failure.

[Management](#page-43-1).

[Management](#page-39-2).

supervision failure in [State](#page-43-1)

case if the supervision failure can not be

This scenario shows the handling of a

This scenario shows the handling of a supervision failure in [Execution](#page-39-2)

> «aapFunctionalCluster» Intrusion Detection System Manager

«aapFunctionalCluster» Time Synchronization

«aapFunctionalCluster» Cryptography daemon-based

«aapFunctionalCluster» Communication Management daemon-based

daemon-based

«aapParticipates,aapTriggers»

«aapTriggers»

«aapTriggers»

«aapTriggers»

daemon-based

*Name:* Report Supervision Failure

*Participating Actors:*

*Scenarios:*

*Invariants:* None *Postconditions:* None

**10.5.1.3 Report Checkpoint**

Adaptive Application (from Actors)

> «aapFunctionalCluster» State Management daemon-based

«aapFunctionalCluster» Execution Management

«aapTriggers»

daemon-based

«aapFunctionalCluster» Update and Configuration Management daemon-based

«aapFunctionalCluster» Diagnostic Management

daemon-based

*Description:* This use case describes reporting a supervision failure.

[\(\)](#page-109-4) by calling the method [Offer\(\).](#page-109-5)

[Critical Supervision Failure in](#page-179-0)

[Critical Supervision Failure in](#page-179-0) [Execution Management](#page-179-0)

[State Management](#page-179-0)

[Health Management](#page-108-1).

*Triggering Event:* The use case is triggered by a supervision failure detected by [Platform](#page-108-1)

*Preconditions:* • [State Management](#page-43-1) has enabled potential invocation of [RecoveryHandler](#page-109-4)

**Table 10.22: Use-Case Report Supervision Failure**

Platform Health Management Adaptive Platform

> «aapUseCase» Report Checkpoint

«aapTriggers»

«aapTriggers»

«aapTriggers»

**Figure 10.11: Use case for Report Checkpoint**

<span id="page-160-0"></span>161 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapTriggers»

[State Management](#page-43-1) [State Management](#page-43-1) participates in this

Watchdog The [Watchdog](#page-21-4) participates in this use

handled.

[Report Supervision Failure](#page-178-0) This default scenario shows the reporting

Architecture

this use case by reporting a checkpoint.

A daemon-based functional cluster triggers this use case by reporting a

[Intrusion Detection System](#page-102-1) [Manager](#page-102-1) participates in this use case if access is denied by generating a security

Adaptive Application The [Adaptive Application](#page-20-5) triggers

checkpoint.

checkpoint.

event.

*Name:* Report Checkpoint

Cluster

Manager

*Triggering Actors:*

*Participating Actors:*

*Preconditions:* None *Invariants:* None *Postconditions:* None

*Description:* This use case describes reporting a checkpoint.

Daemon-based Functional

Intrusion Detection System

*Scenarios:* [Report Checkpoint](#page-177-0) This scenario shows how to report a

**Table 10.23: Use-Case Report Checkpoint**

162 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

This chapter shows the original design approach of the AUTOSAR Adaptive Platform for implementing selected use cases. The presented use cases currently cover just a small part of the functionality of the AUTOSAR Adaptive Platform. More use cases will be added in future versions of this document. Please note that individual implementations of the AUTOSAR Adaptive Platform may always choose a different design internally. Thus, interaction partners, the type of messages, and their order may differ. All default scenarios show a successful execution of the respective use case. Other

<span id="page-162-3"></span>**11.1.1.1.1 Scenario: Start Adaptive Platform with Supervision of Adaptive Ap-**

163 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-162-0"></span>**11 Runtime View**

<span id="page-162-1"></span>**11.1 Runtime**

scenarios show error or alternate cases.

<span id="page-162-2"></span>**11.1.1 Execution Management**

**11.1.1.1 Start Adaptive Platform**

**plications**

Architecture

:Adaptive Application

Initialize()

:WatchdogInterface

:Operating System

opt

**tions**

opt

«aapFunctionalCluster» :Execution Management

main()

main()

exec()

exec()

exec()

main()

ReportExecutionState(kRunning): Result

SetState(Startup)

«aapFunctionalCluster» :State Management

enable()

ReportExecutionState(kRunning): Result

<span id="page-163-0"></span>ref Change Function Group State (Running)

GetInitialMachineStateTransitionResult()

«aapFunctionalCluster» :Platform Health Management

loop Supervision Loop

ReportExecutionState(kRunning): Result

**Figure 11.1: Scenario: Start Adaptive Platform with Supervision of Adaptive Applica-**

Figure [11.1](#page-163-0) shows the default scenario for [Start Adaptive Platform](#page-145-2) with an supervision of Adaptive Applications. It therefore includes the startup of [Platform](#page-108-1) [Health Management](#page-108-1) that performs supervision and the startup of an Adaptive Appli-

During the preceding startup of the Machine the [Operating System](#page-21-3) performs initialization steps in an implementation-specific way. These steps include starting any middleware related to the [Operating System](#page-21-3), including device-drivers and services

164 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

cation that is supervised as part of the Startup Machine Function Group State.

main()

Offer()

AliveNotification()

ReportCheckpoint()

performSupervision()

AliveNotification()

Architecture

AUTOSAR AP R23-11

«aapFunctionalCluster» :Core

handling low-level middleware. The AUTOSAR Adaptive Platform demands that the [Watchdog](#page-21-4) is enabled prior to the startup of the AUTOSAR Adaptive Platform, for example, the [Watchdog](#page-21-4) could already be enabled by the Bootloader or the [Operat-](#page-21-3)

[Execution Management](#page-39-2) is started by the [Operating System](#page-21-3) as the first process of the AUTOSAR Adaptive Platform. [Execution Management](#page-39-2) then controls the startup of the AUTOSAR Adaptive Platform by activating the standardized Function Group State called Startup of the Machine Function Group State. This triggers the start of additional processes that are configured to run in the Startup state. It is mandatory that [State Management](#page-43-1) is part of the Startup state. Other processes of the AUTOSAR Adaptive Platform, for example [Platform Health Management](#page-108-1) and application processes may also be part of the Startup state (see Figure [11.1\)](#page-163-0).

[Platform Health Management](#page-108-1) is responsible to service the [Watchdog](#page-21-4). Thus, the time between enabling the [Watchdog](#page-21-4) during the start of the Machine and the start of [Platform Health Management](#page-108-1) needs to be less than the [Watchdog](#page-21-4) timeout. The

After the Startup state has been reached, [State Management](#page-43-1) takes over control

<span id="page-164-0"></span>**11.1.1.2.1 Scenario: Shutdown Adaptive Platform with Supervision of Adaptive**

Change Function Group State (Shutdown)

SIGTERM()

SIGTERM()

exec()

SIGTERM()

<span id="page-164-1"></span>**Figure 11.2: Scenario: Shutdown Adaptive Platform with Supervision of Adaptive Appli-**

165 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapFunctionalCluster» :Platform Health Management :Operating System

shutdownApp

main()

shutdown()

SIGTERM()

[ing System](#page-21-3).

integrator needs to fulfill this constraint.

**11.1.1.2 Shutdown Adaptive Platform**

**Applications**

«aapFunctionalCluster» :State Management

ref

**cations**

to determine the desired Function Group States.

«aapFunctionalCluster» :Execution Management

StopOffer()

Architecture

Figure [11.2](#page-164-1) shows the default scenario for [Shutdown Adaptive Platform](#page-146-0) with a supervision of Adaptive Applications. It therefore includes the shutdown of [Platform](#page-108-1)

The shutdown is triggered by [State Management](#page-43-1) by requesting the standardized Machine Function Group State called Shutdown. In general, it is assumed that the only processes configured to run in the Shutdown state are [Execution Man](#page-39-2)[agement](#page-39-2), [State Management](#page-43-1), and an application that issues a shutdown request towards the [Operating System](#page-21-3) (shutdownApp in Figure [11.2\)](#page-164-1). That application is usually specific for the [Operating System](#page-21-3) and/or project and therefore not an Adaptive Application. The use of an external application that performs the shutdown keeps [Execution Management](#page-39-2) free from project-specific functionality. [Execution](#page-39-2) [Management](#page-39-2) will perform an orderly shutdown of the other running application and platform processes (including [Platform Health Management](#page-108-1)) before starting the application process that issues a shutdown request towards the [Operating Sys](#page-21-3)[tem](#page-21-3). The [Operating System](#page-21-3) terminates the remaining processes of the AUTOSAR Adaptive Platform (i.e. [State Management](#page-43-1), [Execution Management](#page-39-2)) and shuts

166 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[Health Management](#page-108-1) that performs supervision.

down the Machine in an implementation-specific way.

<span id="page-165-0"></span>**11.1.1.3.1 Scenario: Change Function Group State**

**11.1.1.3 Change Function Group State**

Architecture

«aapFunction... :Core

:Operating System «aapFunctionalClust...

Deinitialize()

old: Adaptive Application 0..\*

startStateTransition(old, new)

processTerminating(process)

new: Adaptive Application 0..\*

processStarted(process, timestamp)

Initialize()

ReportCheckpoint()

ReportExecutionState(kRunning)

SIGTERM()

determineProcessesToStart()

determineObsoleteProcesses()

exec()

or that have a different StateDependentStartupConfig.

main()

<span id="page-166-0"></span>**Figure 11.3: Scenario: Change Function Group State**

Figure [11.3](#page-166-0) shows the default scenario for [Change Function Group State](#page-146-1). The scenario is triggered by [State Management](#page-43-1). [Execution Management](#page-39-2) will terminate all processes that are not part of the requested target Function Group State

Just before terminating a process (with a SIGTERM signal), [Execution Manage](#page-39-2)[ment](#page-39-2) notifies [Platform Health Management](#page-108-1) that will stop all supervisions of the process. Consequently, [State Management](#page-43-1) will not receive any information about failed supervisions during the shutdown of the process. The shutdown is monitored by [Execution Management](#page-39-2) by means of StartupConfig.timeout configured in the

Afterwards, [Execution Management](#page-39-2) starts the processes of the target Function Group State in the order imposed by their StateDependentStartupConfig. When a processes reports its execution state as kRunning, [Execution Manage](#page-39-2)[ment](#page-39-2) notifies [Platform Health Management](#page-108-1) to start Alive Supervision for

167 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapFunctionalClust... :State Management

Manifest.

SetState(FunctionGroupState)

«aapFunctionalClust... :Execution Management

loop Terminate obsolete Processes

loop Start Processes

Architecture

AUTOSAR AP R23-11

:Platform Health Management

stopSupervision()

startAliveSupervision()

«aapFunctionalCluster» :Execution Management

that process. Other kinds of supervisions (Deadline Supervision, and Logical

«aapFunctionalCluster» :State Management

**Figure 11.4: Scenario: Change System State**

Figure [11.4](#page-167-3) shows the default scenario for [Change System State](#page-148-0). An [Adaptive](#page-20-5) [Application](#page-20-5) changes a field in the [TriggerIn](#page-44-3) service interface. Alternatively, the [TriggerInOut](#page-44-4) interface may be used (not shown). Based on the new input data, [State Management](#page-43-1) determines a new desired system state, that is a set of desired Function Group States, and requests these Function Group States from

After the new system state has been reached, [State Management](#page-43-1) updates the fields

168 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

in the [TriggerOut](#page-44-5) (and [TriggerInOut](#page-44-4), not shown) interfaces accordingly.

handleNewFGState()

SetState(desiredState)

determineDesiredFGSate(): desiredState

Supervision) are started when the first checkpoint is reported for them.

TriggerIn\_{StateGroup}::Set(value)

<span id="page-167-3"></span>TriggerOut\_{StateGroup}::notify(value)

<span id="page-167-0"></span>**11.1.2 State Management**

**11.1.2.1 Change System State**

<span id="page-167-1"></span>**11.1.2.1.1 Scenario: Change System State**

app: Adaptive Application

[Execution Management](#page-39-2) by calling [SetState\(\)](#page-41-2).

<span id="page-167-2"></span>**11.1.2.1.2 Scenario: Reject Trigger Input**

Architecture

{desiredState = currentState}

«aapFunctionalCluster» :Execution Management

Change System State

determineDesiredFGState(): desiredState

determineDesiredFGState(): desiredState

app: Adaptive Application

is taken by [State Management](#page-43-1).

**11.1.2.2 Recover from Supervision Failure**

<span id="page-168-0"></span>**11.1.2.2.1 Scenario: Recover from Supervision Failure**

«aapFunctionalCluster» :Platform Health Management

supervisionFailed()

TriggerIn\_{StateGroup}::Set(value)

«aapFunctionalCluster» :State Management

<span id="page-168-1"></span>**Figure 11.5: Scenario: Reject Trigger Input**

Figure [11.5](#page-168-1) shows an alternate scenario of [Change System State](#page-148-0). An [Adaptive](#page-20-5) [Application](#page-20-5) changes a field in the or [TriggerIn](#page-44-3) (alternatively [TriggerInOut](#page-44-4)) service interface. Despite the new input data, [State Management](#page-43-1) determines that the current system state is still the desired system state. Therefore, no further action

> «aapFunctionalCluster» :State Management

**Figure 11.6: Scenario: Recover from Supervision Failure**

Figure [11.6](#page-168-2) shows the default scenario for [Recover from Supervision Failure](#page-148-1). After a supervision failure has been detected by [Platform Health Management](#page-108-1), [Platform Health Management](#page-108-1) notifies [State Management](#page-43-1) by invoking the callback method [RecoveryHandler\(\).](#page-109-4) [State Management](#page-43-1) then determines a new desired state (which may be the same as the current state) and requests corresponding

169 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-168-2"></span>ref

Function Group State transitions from [Execution Management](#page-39-2).

handleFailedSupervision()

RecoveryHandler()

Offer()

Architecture

«aapFunctionalCluster» Slave 2: Time Synchronization

This section shows interactions for Time Synchronization Master (see Section [11.2.1.1\)](#page-169-4)

sync()

<span id="page-169-6"></span>**Figure 11.7: Scenario: Set Value Of Time Base**

Figure [11.7](#page-169-6) shows the default scenario for [Set Value Of Time Base](#page-149-3). The [Adap](#page-20-5)[tive Application](#page-20-5) sets a value for the Time Base in Time Synchronization Master by calling [SetTime\(\).](#page-65-2) Then, Time Synchronization Master distributes the updated time

«aapFunctionalCluster» Slave 1: Time Synchronization

sync()

«aapFunctionalCluster» Master: Time Synchronization

<span id="page-169-0"></span>**11.2 Communication**

<span id="page-169-1"></span>**11.2.1 Time Synchronization**

<span id="page-169-4"></span>**11.2.1.1 Time Synchronization Master**

<span id="page-169-2"></span>**11.2.1.1.1.1 Scenario: Set Value Of Time Base**

:Adaptive Application «aapFunctionalCluster»

SetTime()

value with all other connected Time Synchronization Slaves.

:Adaptive Application «aapFunctionalCluster»

<span id="page-169-7"></span>GetCurrentTime()

Slave: Time Synchronization

**Figure 11.8: Scenario: Get Value of Time Base**

170 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

sync()

<span id="page-169-5"></span>**11.2.1.2 Time Synchronization Slave**

<span id="page-169-3"></span>**11.2.1.2.1.1 Scenario: Get Value Of Time Base**

**11.2.1.2.1 Get Value of Time base**

Master: Time Synchronization

**11.2.1.1.1 Set Value of Time base**

and Time Synchronization Slave (see Section [11.2.1.2\)](#page-169-5).

Architecture

«aapFunctionalCluster» Master: Time Synchronization

Figure [11.8](#page-169-7) shows the default scenario for [Get Value of Time Base](#page-151-2). The Time Synchronization Slave already knows the current time due to a prior synchronization message from Time Synchronization Master. Once the [Adaptive Application](#page-20-5) calls the method [GetCurrentTime\(\),](#page-67-2) the Time Synchronization Slave provides the cal-

> «aapFunctionalCluster» Slave: Time Synchronization

> > handleSynchronizationStatus()

handleLeapJump()

handleUserDataChanged()

sync()

culated current time.

cases can occur:

2. A leap jump was detected.

**11.2.1.2.2 Receive Notification**

<span id="page-170-0"></span>**11.2.1.2.2.1 Scenario: Receive Notification**

Consumer: Adaptive Application

alt

[Leap Jump]

[User Data Changed]

<span id="page-170-1"></span>UnregisterStatusChangeNotifier()

**Figure 11.9: Scenario: Receive Notification**

Figure [11.9](#page-170-1) shows the default scenario for [Receive Notification](#page-151-3). A notifier must be registered with the Time Synchronization Slave by calling [RegisterSta](#page-67-3)[tusChangeNotifier\(\)](#page-67-3) as a precondition for [Adaptive Application](#page-20-5) to be able to receive a notification. The Time Synchronization Slave has the current time available thanks to the synchronization from the Time Synchronization Master. Then, one of 3

171 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

1. The synchronization status changed in Time Synchronization Slave.

3. The user data associated with the time base changed.

InvokeStatusFlagNotifier()

[Synchronization status changed]

RegisterStatusChangeNotifier()

Architecture

After the occurrence one of these 3 cases, the Time Synchronization Slave informs the [Adaptive Application](#page-20-5) about the change by invoking the call-back function. If the [Adaptive Application](#page-20-5) no longer wants to receive notifications it may unregister

> «aapFunctionalCluster» :Persistency

[Redundancy enabled in Manifest]

alt

ref

alt

ref

loop

alt

<span id="page-171-3"></span>**Figure 11.10: Scenario: Read Persistent Data from File**

Figure [11.10](#page-171-3) shows the default scenario for [Read Persistent Data from File](#page-152-1). The [Adaptive Application](#page-20-5) needs to open a [FileStorage](#page-71-0) by calling [OpenFileStor](#page-71-1)[age\(\).](#page-71-1) Afterwards, the [Adaptive Application](#page-20-5) needs to open an individual file by

172 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

:Operating System

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

Detect and Correct Data Errors

open()

Initialize Cipher

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

read()

ProcessBlock()

«aapFunctionalCluster» :Cryptography

by calling the method [UnregisterStatusChangeNotifier\(\).](#page-67-4)

<span id="page-171-2"></span>**11.3.1.1.1 Scenario: Read Persistent Data from File**

OpenFileStorage(): FileStorage

readAccessor= OpenFileReadOnly(): ReadAccessor

line= ReadLine()

**11.3.1.1 Read Persistent Data from File**

<span id="page-171-0"></span>**11.3 Storage**

<span id="page-171-1"></span>**11.3.1 Persistency**

:Adaptive Application

loop

[not readAccessor.IsEof()]

Architecture

«aapFunctionalCluster» :Cryptography

calling [OpenFileReadOnly\(\)](#page-71-4) or [OpenFileReadWrite\(\)](#page-71-5) depending if the [Adaptive Ap](#page-20-5)[plication](#page-20-5) needs to write data to the file as well. Then, the [Adaptive Applica](#page-20-5)[tion](#page-20-5) can read data via the methods provided by [ReadAccessor](#page-71-3) either as binary data

If enabled in the Manifest, [Persistency](#page-70-1) will detect and try to correct data errors when reading from a file. If the file or [FileStorage](#page-71-0) is configured to use encryption, the

:Operating System

Detect and Correct Data Errors

<span id="page-172-1"></span>**Figure 11.11: Scenario: Read Persistent Data with Unique ID**

Figure [11.11](#page-172-1) shows the default scenario for [Read Persistent Data with](#page-153-1) [Unique ID](#page-153-1). The [Adaptive Application](#page-20-5) needs to open a [KeyValueStorage](#page-73-0) by calling [OpenKeyValueStorage\(\).](#page-73-3) Then, the [Adaptive Application](#page-20-5) can read data

If enabled in the Manifest, [Persistency](#page-70-1) will detect and try to correct data errors when reading data. If the individual key or [KeyValueStorage](#page-73-0) is configured to use en-

173 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

open()

read()

[Redundancy enabled in the Manifest]

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

Initialize Cipher

ProcessBlock()

contents of the file will be transparently decrypted during read.

<span id="page-172-0"></span>**11.3.1.2.1 Scenario: Read Persistent Data with Unique ID**

ref

alt

GetValue(key)

OpenKeyValueStorage(): KeyValueStorage

alt

ref

«aapFunctionalCluster» :Persistency

**11.3.1.2 Read Persistent Data with Unique ID**

:Adaptive Application

associated to a key by calling [GetValue\(\).](#page-73-4)

cryption, data will be transparently decrypted during read.

or text data.

Architecture

«aapFunctionalCluster» :Cryptography

**11.3.1.3 Store Persistent Data in File**

:Adaptive Application

as binary data or text data.

**11.3.1.4 Store Persistent Data with Unique ID**

<span id="page-173-1"></span>**11.3.1.4.1 Scenario: Store Persistent Data with Unique ID**

<span id="page-173-0"></span>**11.3.1.3.1 Scenario: Store Persistent Data in File**

alt

OpenFileWriteOnly(): ReadWriteAccessor

OpenFileStorage(): FileStorage

ref

alt

WriteText()

«aapFunctionalCluster» :Persistency

:Operating System

Initialize Cipher

ProcessBlock()

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

open()

<span id="page-173-2"></span>[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

write()

**Figure 11.12: Scenario: Store Persistent Data in File**

Figure [11.12](#page-173-2) shows the default scenario for [Store Persistent Data in File](#page-154-2). The [Adaptive Application](#page-20-5) needs to open a [FileStorage](#page-71-0) by calling [OpenFileStor](#page-71-1)[age\(\).](#page-71-1) Afterwards, the [Adaptive Application](#page-20-5) needs to open an individual file for writing by calling [OpenFileWriteOnly\(\)](#page-71-6) or [OpenFileReadWrite\(\)](#page-71-5) depending if the [Adap](#page-20-5)[tive Application](#page-20-5) needs to read data from the file as well. Then, the [Adaptive](#page-20-5) [Application](#page-20-5) can store data via the methods provided by [ReadWriteAccessor](#page-72-2) either

If enabled in the Manifest, [Persistency](#page-70-1) stores redundant data to detect and correct errors when reading from a file later. If the file or [FileStorage](#page-71-0) is configured to use

174 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

encryption, data will be encrypted before it is written to the underlying storage.

Architecture

«aapFunctionalCluster» :Cryptography

:Adaptive Application

lying storage.

**11.3.1.5 Get Storage Size**

<span id="page-174-0"></span>**11.3.1.5.1 Scenario: Get FileStorage Size**

:Adaptive Application

«aapFunctionalCluster» :Persistency

alt

SetValue()

OpenKeyValueStorage(): KeyValueStorage

SyncToStorage()

ref

:Operating System

Initialize Cipher

ProcessBlock()

[KeySlotMapping exists in Manifest and keySlotUsage = encryption]

open()

write()

<span id="page-174-1"></span>**Figure 11.13: Scenario: Store Persistent Data with Unique ID**

Figure [11.13](#page-174-1) shows the default scenario for [Store Persistent Data with](#page-155-0) [Unique ID](#page-155-0). The [Adaptive Application](#page-20-5) needs to open a [KeyValueStorage](#page-73-0) by calling [OpenKeyValueStorage\(\).](#page-73-3) Then, the [Adaptive Application](#page-20-5) can store data associated to a key by calling [SetValue\(\).](#page-73-5) The data is updated in memory by calling [SetValue\(\)](#page-73-5) but not written to persistent storage. The [Adaptive Application](#page-20-5) needs

to call [SyncToStorage\(\)](#page-73-6) to write one or more such changes to persistent storage.

<span id="page-174-2"></span>:Operating System GetCurrentFileStorageSize()

**Figure 11.14: Scenario: Get FileStorage Size**

175 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

getSize()

If enabled in the Manifest, [Persistency](#page-70-1) stores redundant data to detect and correct errors when reading from a [KeyValueStorage](#page-73-0) later. If the key or [KeyValueStorage](#page-73-0) is configured to use encryption, data will be encrypted before it is written to the under-

> «aapFunctionalCluster» :Persistency

Architecture

«aapFunctionalCluster» :Persistency

Figure [11.14](#page-174-2) shows the scenario of the use case [Get Storage Size](#page-156-2) in case of a [FileStorage.](#page-71-0) The [Adaptive Application](#page-20-5) needs to call [GetCurrentFileStorageSize](#page-71-7)

> <span id="page-175-4"></span>:Operating System GetCurrentKeyValueStorageSize()

**Figure 11.15: Scenario: Get KeyValueStorage Size**

Figure [11.15](#page-175-4) shows the scenario of the use case [Get Storage Size](#page-156-2) in case of a [KeyValueStorage.](#page-73-0) The [Adaptive Application](#page-20-5) needs to call [GetCurrentKeyVal-](#page-73-7)

> «aapFunctionalCluster» :Firewall

<span id="page-175-5"></span>[foreach FirewallRule]

**Figure 11.16: Scenario: Switch Firewall State**

Figure [11.16](#page-175-5) shows the default scenario for [Switch Firewall State](#page-157-2). The [Adap](#page-20-5)[tive Application](#page-20-5) triggers the state switch by calling [SwitchFirewallState\(\).](#page-107-1) The [Firewall](#page-106-1) will then apply the FirewallRules configured for the request state in an

176 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

applyRule()

loop

SwitchFirewallState()

:Operating System

getSize()

[\(\)](#page-71-7) to determine the current size.

<span id="page-175-2"></span>**11.3.1.5.2 Scenario: Get KeyValueStorage Size**

:Adaptive Application

[ueStorageSize\(\)](#page-73-7) to determine the current size.

<span id="page-175-3"></span>**11.4.1.1.1 Scenario: Switch Firewall State**

:Adaptive Application

<span id="page-175-0"></span>**11.4 Security**

<span id="page-175-1"></span>**11.4.1 Firewall**

**11.4.1.1 Switch Firewall State**

Architecture

implementation-specific way (e.g., using tools provided with the TCP/IP stack of the

«aapFunctionalCluster» :Firewall

handlePacketBlocked()

packetBlocked()

<span id="page-176-4"></span>raiseSecurityEvent()

**Figure 11.17: Scenario: Report Security Event**

Figure [11.17](#page-176-4) shows the default scenario for [Report Security Event](#page-158-0). The [Op](#page-21-3)[erating System](#page-21-3) (or another component that implements the actual firewall) reports that a packet has been blocked by a specific rule to the [Firewall](#page-106-1). If a Security Event has been configured for that rule in the Manifest, the [Firewall](#page-106-1) will create a corresponding Security Event and report it to [Intrusion Detection System](#page-102-1) [Manager](#page-102-1) by calling [ReportEvent\(\).](#page-103-3) [Intrusion Detection System Manager](#page-102-1) will

177 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

ReportEvent()

«aapFunctionalCluster» :Intrusion Detection System Manager

[Operating System](#page-21-3)).

**11.4.1.2 Report Security Event**

<span id="page-176-2"></span>**11.4.1.2.1 Scenario: Report Security Event**

then handle the Security Event accordingly.

<span id="page-176-1"></span>**11.5.1 Platform Health Management**

<span id="page-176-3"></span>**11.5.1.1.1 Scenario: Manage Watchdog**

**11.5.1.1 Manage Watchdog**

<span id="page-176-0"></span>**11.5 Safety**

:Operating System

Architecture

«aapFunctionalCluster» :Platform Health Management

checkSupervisions()

<span id="page-177-1"></span>AliveNotification()

**Figure 11.18: Scenario: Manage Watchdog**

Figure [11.18](#page-177-1) shows the default scenario for [Manage Watchdog](#page-159-2). [Platform Health](#page-108-1) [Management](#page-108-1) regularly checks its supervisions. [Platform Health Management](#page-108-1) also calls the method [AliveNotification\(\)](#page-110-3) cyclically in order to report aliveness to the

:Watchdog

:Adaptive Application «aapFunctionalCluster»

ReportCheckpoint()

:Platform Health Management

**Figure 11.19: Scenario: Report Checkpoint**

Figure [11.19](#page-177-2) shows the default scenario for [Report Checkpoint](#page-160-0). The [Adaptive](#page-20-5) [Application](#page-20-5) reports a checkpoint to [Platform Health Management](#page-108-1) by calling the method [ReportCheckpoint\(\).](#page-109-6) After that, [Platform Health Management](#page-108-1) checks if the [Adaptive Application](#page-20-5) is allowed to report the checkpoint. Then, [Platform](#page-108-1) [Health Management](#page-108-1) handles the reported checkpoint internally depending on the

If access is denied, [Platform Health Management](#page-108-1) reports this event to [Intru-](#page-102-1)

178 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

[sion Detection System Manager](#page-102-1) by calling the method [ReportEvent\(\).](#page-103-3)

checkAccess()

handleReportedCheckpoint()

<span id="page-177-2"></span>ReportEvent()

«aapFunctionalCluster» :Intrusion Detection System Manager

loop

[Watchdog](#page-21-4).

**11.5.1.2 Report Checkpoint**

type of the supervision mode.

<span id="page-177-0"></span>**11.5.1.2.1 Scenario: Report Checkpoint**

alt [access granted]

[access denied]

Architecture

-

:Watchdog

 

 

 

 

 

> 

 

**11.5.1.3 Report Supervision Failure**

:Adaptive Application

ister for notifications.

to perform a restart of the Machine.

able further invocations of [RecoveryHandler\(\).](#page-109-4)

«aapFunctionalCluster» :State Management

<span id="page-178-0"></span>**11.5.1.3.1 Scenario: Report Supervision Failure**

opt [timeout]

ReportCheckpoint(wrongCheckpointId)

«aapFunctionalCluster» :Platform Health Management

«aapFunctionalCluster» :State Management

Offer()

<span id="page-178-1"></span>FireWatchdogReaction()

**Figure 11.20: Scenario: Report Supervision Failure**

Figure [11.20](#page-178-1) illustrates the default scenario for [Report Supervision Failure](#page-159-3). As a precondition, [State Management](#page-43-1) needs to call the method [Offer\(\)](#page-109-5) in order to reg-

Whenever [Platform Health Management](#page-108-1) detects a supervision failure it notifies [State Management](#page-43-1) by invoking the callback method [RecoveryHandler\(\).](#page-109-4) If the call to [State Management](#page-43-1) does not return within the timeout configured in the Manifest, [Platform Health Management](#page-108-1) needs to call the method [FireWatchdogReaction\(\)](#page-110-4)

During its shutdown [State Management](#page-43-1) needs to call the method [StopOffer\(\)](#page-109-7) to dis-

**11.5.1.3.2 Scenario: Critical Supervision Failure in State Management**

«aapFunctionalCluster» :Platform Health Management

<span id="page-178-2"></span>ReportCheckpoint(wrongCheckpointId)

:Watchdog

handleSupervisionFailure()

FireWatchdogReaction()

**Figure 11.21: Scenario: Critical Supervision Failure in State Management**

179 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

-

 

 

 

 

 

> 

 

handleSupervisionFailure()

RecoveryHandler()

StopOffer()

Architecture

-

 

 

 

 

 

> 

 

The figure [11.21](#page-178-2) shows an alternate scenario for [Report Supervision Failure](#page-159-3) that handles a critical supervision failure in [State Management](#page-43-1). Such failures are considered as critical failures because [State Management](#page-43-1) is required to recover from supervision failures. Thus, a supervision failure in [State Management](#page-43-1) results in [Platform Health Management](#page-108-1) calling the method [FireWatchdogReaction\(\)](#page-110-4) to

<span id="page-179-0"></span>**11.5.1.3.3 Scenario: Critical Supervision Failure in Execution Management**

«aapFunctionalCluster» :Platform Health Management

handleSupervisionFailure()

FireWatchdogReaction()

**Figure 11.22: Scenario: Critical Supervision Failure in Execution Management**

The figure [11.22](#page-179-1) shows an alternate scenario for [Report Supervision Failure](#page-159-3) that handles a critical supervision failure in [Execution Management](#page-39-2). Such failures are considered as critical failures because [Execution Management](#page-39-2) is required to recover from supervision failures. Thus, a supervision failure in [Execution Man](#page-39-2)[agement](#page-39-2) results in [Platform Health Management](#page-108-1) calling the method [FireWatch-](#page-110-4)

180 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«aapFunctionalCluster» :Watchdog

<span id="page-179-1"></span>ReportCheckpoint(wrongCheckpointId)

perform a restart of the Machine.

:Execution Management

[dogReaction\(\)](#page-110-4) to perform a restart of the Machine.

Architecture

This chapter provides an overview of exemplary deployment scenarios for an AU-TOSAR Adaptive Platform. Since the AUTOSAR Adaptive Platform is highly configurable in its deployment, this section rather provides constraints on supported deploy-

> «device» Vehicle

:Backend System :Diagnostic Client

«device» gateway: Machine

«executionEnvironment» :Adaptive Runtime

> «execut... Update and Configuration Management

> > «device» machine1: Machine

«execut... Vehicle Update and Configuration Management

«manifest»

«executionEnvironment» :Adaptive Runtime

> «executa... Update and Configuration Management

**Figure 12.1: Exemplary vehicle software update scenario**

[Vehicle Update and Configuration Management](#page-118-1) allows to install and update software within an entire vehicle. The vehicle packages are transferred (over-the-air) by an application OTA Client to [Vehicle Update and Configuration Manage](#page-118-1)[ment](#page-118-1). [Vehicle Update and Configuration Management](#page-118-1) then controls the update process in the vehicle and distributes individual software packages to the Ma-

181 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«manifest»

«manifest»

<span id="page-180-0"></span>**12 Deployment View**

OTA Client

ments and a selection of relevant deployment scenarios.

«execut... OTA Client Application

«manifest»

chines and ECUs within a vehicle.

«device» ecu1: ECU

«executionEnviron... :Classic Platform

<span id="page-180-1"></span>**12.1 Vehicle Software Deployment**

Architecture

AUTOSAR AP R23-11

«aapFunctionalCluster» Vehicle Update and Configuration Management

«aapFunctionalCluster» Update and Configuration Management

daemon-based

daemon-based

«aapFunctionalClust... Platform Health Management daemon-based

«aapFunctionalClust... Cryptography daemon-based

 

-

«manifest»

Watchdog

«manifest»

<span id="page-181-0"></span>**12.2 Deployment of Software Packages on a Machine**

-

 

«manifest»

Operating System

**Figure 12.2: Exemplary deployment of Software Packages on a Machine**

[Update and Configuration Management](#page-112-2) manages the software installed on a Machine using one or more Software Packages. The configuration of the contents of a Software Package is done in the Manifest by means of a Software Cluster. Software Cluster defines the enumeration attribute category with the values APPLICATION, PLATFORM, and PLATFORM\_CORE. Some rules apply on the use of the Software Cluster category and corresponding Software Packages which

For a Machine there shall exist exactly one Software Cluster with category PLATFORM\_CORE. The corresponding Platform Core Package needs to include all required core components provided by the Platform Vendor and Machine Vendor, for example the operating system, device drivers, and the required Functional Clusters of the Adaptive Platform (see Figure [12.2\)](#page-181-1). It is assumed that at least the Functional Clusters [Execution Management](#page-39-2), [State Management](#page-43-1), and [Update and Configuration Management](#page-112-2) are part of the Platform Core Package since they are required to install any additional Software Packages. However, the concrete extend of a Platform Core Package is vendor and/or project specific. A Platform Core Package cannot be removed. The Software Cluster with category PLATFORM\_CORE needs to be self-contained and therefore shall

Optional Functional Clusters of the Adaptive Platform may be distributed as part of any number of additional Software Clusters with category PLATFORM within Platform Packages. Such Software Clusters may depend on the the

182 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

«manifest»

«aapFunctionalCluster» Diagnostic Management daemon-based

«aapFunctionalCluster» Update and Configuration Management daemon-based

 -

«manifest» «manifest»

 

«device» Machine

«software package» Application Package tags

Platform

SoftwareCluster.category = APPLICATION\_LAYER

«software package» Platform Package tags

SoftwareCluster.category = PLATFORM

«software package» Platform Core Package tags

Multiplicity = \*

SoftwareCluster.category = PLATFORM\_CORE

<span id="page-181-1"></span>Bootloader / Hypervisor

are outlined in the following.

not have dependencies to other Software Clusters.

Multiplicity = 1

Multiplicity = \*

Architecture

AUTOSAR AP R23-11

user platformVendor machineVendor

**Legend**

«aapFunctionalCl... State Management daemon-based

«manifest» «manifest»

«aapFunctionalCl... Execution Management daemon-based

Software Cluster with category PLATFORM\_CORE (see Figure [12.2\)](#page-181-1). Platform

Application components should be distributed as part of additional Software Clusters with category APPLICATION within Application Packages. Such Software Clusters may depend on the on Software Clusters with any kind of category (see Figure [12.2\)](#page-181-1). Application Packages may be installed and removed

The Platform Core Package and Platform Packages shall include all required Functional Cluster daemons and their respective configuration (e.g., startup configuration). This frees applications (distributed as Application Packages) from tak-

183 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Packages may be installed and removed as needed.

ing care of the configuration of the platform.

as needed.

Architecture

<span id="page-183-0"></span>**13 Cross-cutting Concepts**

<span id="page-183-1"></span>**13.1 Overview of Platform Entities**

tions in the [\[9,](#page-197-8) manifest specification].

Software Package Software Cluster

1

+/requiredCluster 0..\*

«aapFunctionalCluster» Update and Configuration Management

daemon-based

form runs on.

- diagnosticConfig [0..1]

0..\*

- version

AUTOSAR Adaptive Platform.

This section provides an overview of cross-cutting concepts and patterns used in the

The AUTOSAR Adaptive Platform defines design entities that several Functional Clusters depend on. Figure [13.1](#page-183-2) provides an overview of these entities, their logical relationships, and the Functional Clusters that depend on them. For the sake of brevity, this overview uses simplifications and abstractions over the actual specifica-

> «aapFunctionalCluster» State Management

> > 2..\*

1 +executable

«aapFunctionalCluster» Platform Health Management

<span id="page-183-2"></span>**Figure 13.1: Overview of platform entities and their logical relationships**

A Software Package is a digitally signed package that can be installed/uninstalled via [Update and Configuration Management](#page-112-2). A Software Package contains exactly one Software Cluster (see Section [13.4](#page-184-2) for details). A Software Cluster refers to a set of Executables (and other files). The corresponding executable file then holds the executable code for the Machine that the AUTOSAR Adaptive Plat-

Additionally, a Software Cluster configuration collects a set of Processes (cf. Section [13.4\)](#page-184-2) and related entities. A Process refers to an Executable and provides different Startup Configuration values, for example parameters, a scheduling

184 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

daemon-based

Function Group

daemon-based

Executable Process

PhmSupervision Supervision Checkpoint

Function Group State

Architecture

AUTOSAR AP R23-11

«aapFunctionalCluster» Execution Management

> Startup Configuration - options - schedulingPriority

> > 0..\*

Adaptive Application

+process 1

daemon-based

+state 0..\*

+executionDependecy 0..\*

+/checkpoints

1..\*

priority, and resource constraints. A Startup Configuration of a Process applies to one or more Function Group States. Function Group States belong

During runtime, [State Management](#page-43-1) requests to enter a Function Group State from [Execution Management](#page-39-2). [Execution Management](#page-39-2) then terminates and

For safety-critical systems, [Platform Health Management](#page-108-1) performs supervision of Processes according to rules (logical sequence, deadlines) defined in PhmSupervisions. A PhmSupervision refers to a number of Supervision Checkpoints. During runtime, a process reports whenever it has reached such a checkpoint in its

A Function Group (meta-class ModeDeclarationGroup) is (logically) made up a set of modeled Processes that provide a certain functionality. For example, a Function Group could be an application, or a service. A special Function Group is the Machine State that groups the Process of the AUTOSAR Adaptive Platform itself.

A Function Group State (meta-class ModeDeclaration) defines which Processes of a Function Group with what configuration parameters shall be running or not. The Machine State (that refers to the Processes of the AUTOSAR Adaptive Platform itself) defines at least the following Function Group States: Off,

A Software Cluster configuration refers to a set of modeled Processes. Those Processes are (transitively) used by one or more Function Group(s). Hereby, a Function Group and its associated entities shall be part of only one Software Cluster. In other words, Function Groups that span several Software Clusters are invalid. A Software Cluster is packaged into one Software Package - the atomic installable/updateable unit managed by Update and Configuration Management. A Software Cluster may depend on other Software Clusters. Such dependencies are expressed by version constraints. Please note that a Software Cluster is only used to configure deployment aspects. A Software Clus-

185 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

A Function Group contains a set of Function Group States.

starts the Processes accordingly using the underlying [Operating System](#page-21-3).

to a Function Group.

<span id="page-184-0"></span>**13.2 Function Group**

<span id="page-184-1"></span>**13.3 Function Group State**

Startup, Shutdown, and Restart.

<span id="page-184-2"></span>**13.4 Software Cluster**

ter is not a runtime entity.

control flow.

Architecture

A Software Cluster may specify a diagnostic configuration (DiagnosticContributionSet). A DiagnosticContributionSet specifies a single physical diagnostic address (and any number of functional addresses). All Software Clusters referencing the same DiagnosticContributionSet belong to the same physical diagnostic address. The diagnostic configuration applies to Processes that are contained in a Software Cluster. That means, at runtime, any diagnostic event produced by those Processes will be associated with the diagnostic address. Please

An exemplary Software Cluster during application design is shown in Figure [13.2.](#page-185-0) The application Software Cluster(s) are modeled/configured in the same way as the platform Software Cluster by defining Function Groups with Function Group States and associating StartupConfigurations of Processes to them.

A Software Cluster serves as a grouping entity during application design. As a result, entities within a Software Cluster, in particular the Function Groups, do not need to have a unique (simple) name within the overall model because their path is still unique. This allows to design Software Clusters independently, for example,

refer to Section [13.11](#page-190-1) for further details on the diagnostic deployment.

a: Software Cluster

e1: Executable

executionManifest: Manifest

p1: Process

cfg1: Startup Configuration

fg1: Function Group

 -

off: Function Group State

 - - -

normal: Function Group State

degraded: Function Group State

platform: Software Cluster

<span id="page-185-0"></span>**Figure 13.2: Exemplary Software Cluster during application design**

186 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

:Manifest

b: Software Cluster

e2: Executable

executionManifest: Manifest

p2: Process

cfg2: Startup Configuration

fg2: Function Group

normal: Function Group State

off: Function Group State

EM: Process

:Startup Configuration

by external suppliers.

Architecture

e2: Executable

p2: Process

cfg2: Startup Configuration

fg2: Function Group

normal: Function Group State

 -

 

off: Function Group State

> -- -

 -

 -

From such a standardized model, an equivalent implementation-specific configuration for [Execution Management](#page-39-2) is derived that is used during runtime (see Figure [13.3\)](#page-186-0). That configuration advises [Execution Management](#page-39-2) to start and configure processes accordingly when a Function Group State is requested. Hereby, [Ex](#page-39-2)[ecution Management](#page-39-2) (logically) merges configurations contributed by all installed Software Packages. Other Functional Clusters that depend on configuration provided in the Manifests merge the configurations contributed by all installed Software Packages in the same way. Please also note that there is no corresponding

runtime entity for a Software Cluster (see Figure [13.3\)](#page-186-0).

e1: Executable

p1: Process

cfg1: Startup Configuration

fg1: Function Group

Platform EM :Execution Management

Software Clusters of category APPLICATION\_LAYER.

Configuration -

normal: Function Group State

degraded: Function Group State

 -

 

off: Function Group State

fg1 EM

fg2 EM Configuration

**Figure 13.3: Impact of exemplary Software Cluster during runtime**

All Processes related to the Functional Clusters of the AUTOSAR Adaptive Platform should be referenced only in Software Clusters of category PLAT-FORM\_CORE or PLATFORM. This allows for platform-independent development of

In case a Functional Cluster may need multiple logical instances (for example, Diagnostic Management has a logical instance per diagnostic address), an implementation of the Functional Cluster should still use a single physical (daemon)

An AUTOSAR Adaptive Platform vendor may deviate from this design guide but should provide additional countermeasures to keep [Adaptive Application](#page-20-5)s portable.

187 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-186-0"></span>Configuration

- -

 -

process.

 - Architecture

The AUTOSAR Adaptive Platform regards hardware it runs on as a Machine. The rationale behind that is to achieve a consistent platform view regardless of any virtualization technology which might be used. The Machine might be a real physical machine, a fully-virtualized machine, a para-virtualized OS, an OS-level-virtualized container or

On hardware, there can be one or more Machine, and only a single instance of AU-TOSAR Adaptive Platform runs on a machine. It is generally assumed that this hardware includes a single chip, hosting a single or multiple Machines. However, it is also possible that multiple chips form a single Machine if the AUTOSAR Adaptive Platform

A Manifest represents a piece of AUTOSAR model description that is created to support the configuration of an AUTOSAR Adaptive Platform product and which is uploaded to the AUTOSAR Adaptive Platform product, potentially in combination with other artifacts (like binary files) that contain executable code to which the Manifest applies. Please note that a typical [Adaptive Application](#page-20-5) will make use of several distinct but interrelated Manifests. Hereby, the individual Manifests contribute information to the complete application model. For example, each Software Cluster

may contribute a self-contained set of Manifests to configure its functionality.

Machines created on top of the AUTOSAR Adaptive Platform.

The usage of a Manifest is limited to the AUTOSAR Adaptive Platform. This does not mean, however, that all ARXML produced in a development project that targets the AUTOSAR Adaptive Platform is automatically considered a Manifest. In fact, the AUTOSAR Adaptive Platform is usually not exclusively used in a vehicle project. A typical vehicle will most likely be also equipped with a number of ECUs developed on the AUTOSAR Classic Platform and the system design for the entire vehicle will, therefore, have to cover both, ECUs built on top of the AUTOSAR Classic Platform and

In principle, the term Manifest could be defined such that there is conceptually just one "Manifest" and every deployment aspect would be handled in this context. This does not seem appropriate because it became apparent that Manifest-related modelelements exist that are relevant in entirely different phases of a typical development

This aspect is taken as the main motivation that next to the application design it is necessary to subdivide the definition of the term Manifest in three different partitions:

**Application Design** This kind of description specifies all design-related aspects that apply to the creation of application software for the AUTOSAR Adaptive Platform. It is not necessarily required to be deployed to the adaptive platform machine, but the application design aids the definition of the deployment of application software in the

188 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-187-0"></span>**13.5 Machine**

any other virtualized environment.

implementation allows it.

<span id="page-187-1"></span>**13.6 Manifest**

project.

Architecture

Execution Manifest and Service Instance Manifest. See Section [13.7](#page-188-0) for

**Execution Manifest** This kind of Manifest is used to specify the deployment-related information of applications running on the AUTOSAR Adaptive Platform. An Execution Manifest is bundled with the actual executable code to support the integration

**Service Instance Manifest** This kind of Manifest is used to specify how serviceoriented communication is configured in terms of the requirements of the underlying transport protocols. A Service Instance Manifest is bundled with the actual executable code that implements the respective usage of service-oriented communi-

**Machine Manifest** This kind of Manifest is supposed to describe deployment-related content that applies to the configuration of just the underlying machine (i.e. without any applications running on the machine) that runs an AUTOSAR Adaptive Platform. A Machine Manifest is bundled with the software taken to establish an instance of

The temporal division between the definition (and usage) of different kinds of Manifest leads to the conclusion that in most cases different physical files will be used to store the content of the three kinds of Manifest. In addition to the Application Design and the different kinds of Manifest, the AUTOSAR Methodology supports a System Design with the possibility to describe Software Components of both AUTOSAR Platforms that will be used in a System in one single model. The Software Components of the different AUTOSAR platforms may communicate in a service-oriented way with each other. But it is also possible to describe a mapping of Signals to Services to create a bridge between the service-oriented communication and the signal-based

The application design describes all design-related modeling that applies to the creation of application software for the AUTOSAR AP. Application Design focuses on the

• Data types used to classify information for the software design and implementa-

• Service interfaces as the pivotal element for service-oriented communication

• Definition how service-oriented communication is accessible by the application

• Persistency Interfaces as the pivotal element to access persistent data and files

189 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

• Definition how persistent storage is accessible by the application

• Definition how files are accessible by the application

of the executable code onto the machine. See Section [13.8](#page-189-0) for details.

the AUTOSAR Adaptive Platform. See Section [13.10](#page-190-0) for details.

details.

communication.

following aspects:

tion

<span id="page-188-0"></span>**13.7 Application Design**

cation. See Section [13.9](#page-189-1) for details.

Architecture

• Definition how crypto software is accessible by the application

• Definition how Time Bases are accessible by the application

• Grouping of applications in order to ease the deployment of software.

the transport on the network

different deployment scenarios.

<span id="page-189-0"></span>**13.8 Execution Manifest**

controlled, thus it is possible to

tion software per machine.

<span id="page-189-1"></span>**13.9 Service Instance Manifest**

The Execution manifest focuses on the following aspects:

to

sides.

• Description of client and server capabilities

• Definition how the Platform Health Management is accessible by the application

• Serialization properties to define the characteristics of how data is serialized for

The artifacts defined in the application design are independent of a specific deployment of the application software and thus ease the reuse of application implementations for

The purpose of the execution manifest is to provide information that is needed for the actual deployment of an application onto the AUTOSAR AP. The general idea is to keep the application software code as independent as possible from the deployment scenario to increase the odds that the application software can be reused in different deployment scenarios. With the execution manifest the instantiation of applications is

• instantiate the same application software several times on the same machine, or

• deploy the application software to several machines and instantiate the applica-

• Startup configuration to define how the application instance shall be started. The startup includes the definition of startup options and access roles. Each startup

The implementation of service-oriented communication on the network requires configuration which is specific to the used communication technology (e.g. SOME/IP). Since the communication infrastructure shall behave the same on the provider and the requesters of a service, the implementation of the service shall be compatible on both

190 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

may be dependent on machines states and/or function group states.

• Resource Management, in particular resource group assignments.

The Service Instance Manifest focuses on the following aspects:

Architecture

• Service interface deployment to define how a service shall be represented on the

• Service instance deployment to define for specific provided and required service

The machine manifest allows to configure the actual adaptive platform instance running

• Configuration of the network connection and defining the basic credentials for the network technology (e.g. for Ethernet this involves setting of a static IP address

• Configuration of the service discovery technology (e.g. for SOME/IP this involves

• Configuration of the adaptive platform functional cluster implementations (e.g.

• Documentation of available hardware resources (e.g. how much RAM is avail-

Each Software Cluster may reference a diagnostic configuration (Diagnostic-ContributionSet). Nevertheless, multiple DiagnosticContributionSets can be utilized in a Machine. Each DiagnosticContributionSet may be used in several Software Clusters. This concept provides a lot of flexibility in the assignment of diagnostic addresses to Software Clusters. For example, in one extreme this allows to use a single diagnostic address for the whole Machine (see Figure [13.4\)](#page-191-0), in

191 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

the definition of the IP port and IP multi-cast address to be used).

the operating system provides a list of OS users with specific rights).

instances the required credentials for the communication technology.

specific communication technology.

• The configuration of E2E protection

• The configuration of Log and Trace

<span id="page-190-0"></span>**13.10 Machine Manifest**

on specific hardware (machine).

or the definition of DHCP).

• Definition of the used machine states.

• Definition of the used function groups.

• The configuration of the Crypto platform Module.

• The configuration of Time Synchronization.

<span id="page-190-1"></span>**13.11 Diagnostics deployment**

• The configuration of Platform Health Management.

able; how many processor cores are available).

• The configuration of Security protection

The Machine Manifest focuses on the following aspects:

Architecture

another extreme a single diagnostic address per Software Cluster could be used (see Figure [13.5\)](#page-191-1). Deployment scenarios in between those extremes are also possible.

> app2: Software Cluster - category = APPLICATION\_LAYER

> > Platform: Software Cluster

 

app2: Software Cluster - category = APPLICATION\_LAYER

:DiagnosticContributionSet

Platform: Software Cluster

:DiagnosticContributionSet

-

 -
-

 

- category = PLATFORM - diagnosticAddress = 0x4

- diagnosticAddress = 0x02 - DID 0x4123

**Figure 13.5: Example using one diagnostic address for each Software Cluster**

In the case of a distributed DiagnosticContributionSet, each Software Cluster shall include its related diagnostic configuration objects (for example, the Data Identifier configuration). The merge of such a split DiagnosticContribution-Set is done internally by the AUTOSAR Adaptive Platform (e.g. during installation or

192 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

- diagnosticAddress = 0x04 - DID 0x1234

- 
 

-

 

 -

 

   -

 

-

 - --

 --  -

 

 

 
--

 -

  -

 

 

 

 

 

  - 

 

 

 

 

 

 --

- category = PLATFORM

**Figure 13.4: Example defining a single diagnostic address for the whole Machine**

Shared diagnostic address 0x1234

 

Diagnostic address 0x01 Diagnostic address 0x02

Dinagnostic address 0x03 Diagnostic address 0x04

 

Platform Core: Software Cluster - category = PLATFORM\_CORE

Platform Core: Software Cluster - category = PLATFORM\_CORE - diagnosticAddress = 0x3

:DiagnosticContributionSet - diagnosticAddress = 0x03 - DID 0x1234

<span id="page-191-1"></span>  -

during start up the Diagnostic Management daemon).

app1: Software Cluster - category = APPLICATION\_LAYER

:DiagnosticContributionSet - diagnosticAddress = 0x01 - DID 0x2314

shared: DiagnosticContributionSet - diagnosticAddress = 0x1234

app1: Software Cluster - category = APPLICATION\_LAYER

-

<span id="page-191-0"></span> -
-

- DID 0x2314 - DID 0x4321 Architecture

Proper handling of errors during runtime is an important aspect to build safe and secure systems. The AUTOSAR Adaptive Platform does provide means for raising and

[Platform Health Management](#page-108-1) detects errors (errors in the logical control flow, missed deadlines, and missed liveness reporting) at the level of Processes and performs recovery actions (for example, degradation) according to rules defined in the Manifest. [Execution Management](#page-39-2) detects unexpected termination of Pro-

During execution of a Process of an [Adaptive Application](#page-20-5), different abnormal conditions might be detected and need to be handled and/or reported. The following types of unsuccessful operations are distinguished within the AUTOSAR Adaptive

• An Error is the inability of an AUTOSAR Runtime for Adaptive Applications API function to fulfill its specified purpose. An Error it is often a consequence of invalid and/or unexpected input data. An Error is considered to be recoverable

• A Violation is the consequence of failed pre- or post-conditions of internal state of the AUTOSAR Runtime for Adaptive Applications. A Violation is con-

• A Corruption is the consequence of the corruption of a system resource, e.g. stack or heap overflow, or a hardware memory flaw (for example, a detected bit

• A failed default allocation is the inability of the AUTOSAR Runtime for Adaptive Applications's default memory allocation mechanism to satisfy an allo-

cation request (for example, there is not enough free memory available).

It is expected that a Violation or Corruption will not be experienced by a user of the AUTOSAR Adaptive Platform (i.e. an application developer), unless there is something seriously wrong in the overall system. For example, faulty hardware may lead to a Corruption. A Violation may occur if basic assumptions about resource requirements are violated, or the user runs the AUTOSAR Runtime for Adaptive Applications

To guarantee the correct function of the system, it is crucial to ensure that the code executed on the AUTOSAR Adaptive Platform is unaltered (integrity) and has legitimate origin (authenticity). Keeping this property allows the integrator to build a Trusted Platform. A key property of a system that implements a Trusted Platform is a Trust Anchor (also called Root of Trust). A Trust Anchor is often realized

193 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

cesses and reports to [State Management](#page-43-1) for handling of such errors.

handling of such errors on different levels in the platform.

and therefore shall be handled by applications.

in a configuration that is not supported by its vendor.

<span id="page-192-1"></span>**13.13 Trusted Platform**

flip). A Corruption is considered to be non-recoverable.

sidered to be non-recoverable.

<span id="page-192-0"></span>**13.12 Error Handling**

Platform:

Architecture

as a public key that is stored in a secure environment, e.g. in non-modifiable persistent memory or in an Hardware Security Module. A system designer is responsible to ensure that the system starts beginning with a Trust Anchor and that the chain of trust is kept until the [Execution Management](#page-39-2) is launched. Depending on the mechanism that is chosen by the system designer to establish the chain of trust, the integrity and authenticity of the entire system (including all executables) may be checked during system start-up. Alternatively, the system designer might only ensure that the already executed software has been checked regarding integrity and authenticity and [Execu](#page-39-2)[tion Management](#page-39-2) takes over responsibility on continuing the chain of trust when it takes over control of the system. In the latter case, the system integrator is responsible

Passing trust requires that a trusted entity checks (using trusted functionality) that the entity down the chain is authentic. The Trust Anchor (the first entity in the chain) is authentic by definition. An example of such a chain of trust could look like this: The Trust Anchor authenticates the bootloader before the bootloader is being started. In each subsequent step in the boot process, the to-be-started executable shall be authenticated first, for example by the executable started previously or by some external entity like an Hardware Security Module. After the relevant parts of the [Operat](#page-21-3)[ing System](#page-21-3) have been authentically started, it shall launch [Execution Manage](#page-39-2)[ment](#page-39-2) as one of its first processes in the same manner passing trust to the AUTOSAR Adaptive Platform. Then, [Execution Management](#page-39-2) takes over the responsibility of

As stated above, if authenticity is not checked by the functionality of the Trust Anchor itself, which is authentic by definition, the functionality that shall be applied to verify authenticity of an executable has to be authenticated as well before it is applied. For instance, if the Crypto Functional Cluster shall be used to verify authenticity of executables, the Crypto Functional Cluster itself shall be authenticated by

Integrity of messages can be ensured by the end-to-end protection offered by the [\[10,](#page-197-9) AUTOSAR E2E library]. End-to-end protection assumes that safety-related data exchange shall be protected at runtime against the effects of faults within the communication link. Such faults include random hardware faults (e.g. corrupt registers of a transceiver), interference (e.g. electromagnetic interference), and systematic faults in the communication stack. End-to-end protection detects faults and reports a status in addition to the data to the application. The application is responsible to handle such faults. The configuration of end-to-end-protection is done via Service Instance Manifest on level of Service events, methods, and fields (notifier, get, and set meth-

194 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

to ensure that the [Execution Management](#page-39-2) is configured accordingly.

authenticating [Adaptive Application](#page-20-5)s before launching them.

some trusted entity before it is used.

<span id="page-193-0"></span>**13.14 Safe Communication**

ods).

Architecture

<span id="page-194-0"></span>**13.15 Secure Communication**

to the application.

AUTOSAR supports different protocols that provide communication security over a network. Confidentiality and authenticity of messages can be ensured by the individual protocols (e.g. TLS, SecOC) and an appropriate configuration. Invalid messages (e.g. messages that could not be authenticated or verified) are dropped and not forwarded

195 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

<span id="page-195-0"></span>**14 Risks and Technical Debt**

• **very low** - probability is less than 1 thousandth

• **very high** - probability is more than 50 percent

The impact of a risk is categorized as follows:

• **low** - probability is between 1 thousandth and 1 percent

• **high** - probability is between 10 percent and 50 percent

• **medium** - probability is between 1 percent and 10 percent

maintainability.

<span id="page-195-1"></span>**14.1 Risks**

satisfied

satisfied

<span id="page-195-2"></span>**14.1.1 Risk Assessment**

This chapter lists and rates risks associated with the overall architecture of the AU-TOSAR Adaptive Platform in Section [14.1.](#page-195-1) These risks usually might cause that some of the quality attributes of the AUTOSAR Adaptive Platform are not (fully) meat. Section [14.2](#page-196-1) lists technical debt of the AUTOSAR Adaptive Platform that may impact its

This document categorizes risks according to their severity. The severity is a function of the probability and the impact of a risk. The probabilities are categorized as follows:

• **very low** - at most one quality scenario will take additional significant effort to be

• **low** - more than one quality scenario will take additional significant effort to be

**Probability**

• **medium** - at most one quality scenario is not satisfied with small gaps

• **very high** - more than one quality scenario is not satisfied with big gaps

**Impact** very low low medium high very high very low low (1) low (2) low (3) medium (4) medium (5) low low (2) medium (4) medium (6) high (8) high (10) medium low (3) medium (6) high (9) high (12) high (15) high medium (4) high (8) high (12) extreme (16) extreme (20) very high medium (5) high (10) high (15) extreme (20) extreme (25)

**Table 14.1: Risk Severity Matrix**

196 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

• **high** - at most one quality scenario is not satisfied with big gaps

<span id="page-195-3"></span>The final severity of a risk is then calculated according to table [14.1.](#page-195-3)

Architecture

<span id="page-196-0"></span>**14.1.2 Risk List**

<span id="page-196-1"></span>**14.2 Technical Debt**

No architectural risks were identified yet.

No technical debt has been identified yet.

197 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

Architecture

<span id="page-197-0"></span>[1] ISO 42010:2011 – Systems and software engineering – Architecture description

<span id="page-197-1"></span>[2] Explanation of Adaptive and Classic Platform Software Architectural Decisions

[https://resources.sei.cmu.edu/asset\\_files/TechnicalReport/2000\\_005\\_001\\_](https://resources.sei.cmu.edu/asset_files/TechnicalReport/2000\hskip 0em{}_005\hskip 0em{}_001\hskip 0em{}_13706.pdf)

198 of 198 Document ID 982: AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-197-7"></span><span id="page-197-6"></span>[7] Agile Software Development:Principles, Patterns, and Practices

[8] Guide to the Software Engineering Body of Knowledge, Version 3.0

<span id="page-197-9"></span>[10] Specification of SW-C End-to-End Communication Protection Library

AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

<span id="page-197-4"></span>[5] General Requirements specific to Adaptive Platform

<span id="page-197-5"></span>[6] ATAMSM:Method for Architecture Evaluation

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_CP\_SWS\_E2ELibrary

**References**

<span id="page-197-2"></span>[3] Glossary

<https://www.iso.org>

<span id="page-197-3"></span>[4] Main Requirements

[13706.pdf](https://resources.sei.cmu.edu/asset_files/TechnicalReport/2000\hskip 0em{}_005\hskip 0em{}_001\hskip 0em{}_13706.pdf)

<www.swebok.org>

<span id="page-197-8"></span>[9] Specification of Manifest

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_AP\_RS\_General

Architecture